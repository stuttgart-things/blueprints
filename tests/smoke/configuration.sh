#!/usr/bin/env bash
# Smoke test for the configuration module: everything that only renders. Commits,
# pull requests and applying to a cluster are not covered, they need access.
# The defaults of vsphere-vm are templates on GitHub, so it needs the internet.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

tmp=$(mktemp -d)
trap 'rm -rf "${tmp}"' EXIT

# The checks run in the background. A failed one leaves a file behind, because
# a background job cannot set a variable of this shell.
failed() {
  touch "${tmp}/failed"
  printf 'FAIL: %s\n%s\n' "$1" "$2"
}

# check <description> <pass|fail> <needle> <function and args...>
check() {
  local description=$1 want=$2 needle=$3 out got=pass
  shift 3
  out=$(dagger api call -m ./configuration --progress plain "$@" 2>&1) || got=fail
  if [[ "${got}" != "${want}" || "${out}" != *"${needle}"* ]]; then
    failed "${description}: ${got}, expected ${want} with '${needle}'" "${out}"
  else
    echo "ok: ${description}"
  fi
}

data=tests/configuration
vm="name=demo,count=4,ram=8192,template=sthings-u24,disk=64,cpu=8,firmware=bios,vm_folder=testing"
vm+=",datacenter=/LabUL,datastore=ds,resourcePool=pool,network=net,vaultSecretPath=vsphere-labul,useVault=false"

check "get-vm-size" pass "cpu=4,ram=8192,disk=96" \
  get-vm-size --config-file "${data}/vm-tshirt-sizes.yaml" --size medium
check "get-vm-size refuses an unknown size" fail "unknown VM t-shirt size" \
  get-vm-size --config-file "${data}/vm-tshirt-sizes.yaml" --size huge &
check "analyze-config-string names missing keys" fail "missing mandatory keys: disk" \
  analyze-config-string --config-string name=a --mandatory-keys name,disk &
wait
check "render-flux-kustomization passes parameters on" pass "name: smoke" \
  render-flux-kustomization --src "${data}/kcl" --config-parameters name=smoke --file-name out \
  file --path out.yaml contents &
check "create-ansible-requirement-files with local files" pass "- name: community.docker" \
  create-ansible-requirement-files --src "${data}" --template-paths requirements.yaml.tmpl \
  --data-file ansible-data.yaml file --path requirements.yaml contents &
wait
check "render-metadata merges files, parameters win" pass "# smoke" \
  render-metadata --src "${data}" --data-files vm-ansible.yaml,other-vars.yaml --config-parameters vm=smoke \
  file --path README.md contents &
check "render-metadata reads data from a URL" pass "operation: destroy" \
  render-metadata --src tests/vm --template-path execution.yaml.tmpl --config-parameters operation=destroy \
  --data-files https://raw.githubusercontent.com/stuttgart-things/blueprints/refs/heads/main/tests/vm/execution-vars.yaml \
  file --path execution.yaml contents &
wait
check "vsphere-vm refuses missing keys" fail "missing mandatory keys" \
  vsphere-vm --src "${data}" --config-parameters name=demo &
if out=$(dagger api call -m ./configuration --progress plain vsphere-vm --src "${data}" --config-parameters "${vm}" \
  export --path "${tmp}/vm" 2>&1); then
  for file in vm.tf README.md ansible/requirements.yaml execution.yaml; do
    [ -s "${tmp}/vm/${file}" ] || failed "vsphere-vm did not write ${file}" "$(find "${tmp}/vm")"
  done
  # useVault=false has to arrive as a boolean
  grep -q 'var.vsphere_server' "${tmp}/vm/vm.tf" || failed "vsphere-vm uses Vault" "$(cat "${tmp}/vm/vm.tf")"
  echo "ok: vsphere-vm with its default templates ran"
else
  failed "vsphere-vm" "${out}"
fi
wait

if [ -e "${tmp}/failed" ]; then
  echo "smoke test failed" >&2
  exit 1
fi
echo "all checks passed"
