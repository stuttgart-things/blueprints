#!/usr/bin/env bash
# Smoke test for the vm module. Terraform creates nothing real and the machine
# that Ansible configures is its own container, so it needs neither secrets nor
# hosts. The checks with a cluster only run in CI, with a fake KubeVirt.
#
# Not covered: SSH, Vault, remote states, the default requirements and everything
# that writes to GitHub.
set -euo pipefail

# shellcheck disable=SC2034
MODULE=vm
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

src=tests/vm/smoke
age_keys

# --- Ansible

host="127.0.0.1"
play=(--src "${src}" --playbooks play.yaml --requirements "${src}/requirements.yaml" --hosts "${host}")

check "execute-ansible merges file and flags, with types" pass true \
  execute-ansible "${play[@]}" --parameters-file "${src}/parameters.yaml" --parameters answer=42 &
check "execute-ansible reports a failed play" fail "Assertion failed" \
  execute-ansible "${play[@]}" --parameters answer=1 &
check "execute-ansible-with-export returns the file" pass "answer: 42" \
  execute-ansible-with-export "${play[@]}" --parameters answer=42 --export-paths /tmp/export.yaml \
  file --path export.yaml contents &
wait

# --- Terraform

mkdir "${tmp}/tf"
cp "${src}/main.tf" "${tmp}/tf"
echo '{"name": "encrypted", "VAULT_ADDR": "https://vault.example.com"}' >"${tmp}/one.json"
echo '{"token": "geheim"}' >"${tmp}/two.json"
echo '{"name": "bake", "vm_ssh_user": "smoke", "vm_ssh_password": "unused"}' >"${tmp}/bake.json" # pragma: allowlist secret
encrypt "${tmp}/one.json" "${tmp}/tf/terraform.tfvars.sops.json" --file-extension json &
encrypt "${tmp}/two.json" "${tmp}/tf/token.auto.tfvars.sops.json" --file-extension json &
encrypt "${tmp}/bake.json" "${tmp}/bake.enc.json" --file-extension json &
wait

sum=$(printf geheim | sha256sum | cut -d' ' -f1)
check "execute-terraform decrypts every file" pass "" \
  execute-terraform --terraform-dir "${tmp}/tf" --sops-age-key env://KEY \
  --encrypted-files "terraform.tfvars.sops.json, token.auto.tfvars.sops.json" export --path "${tmp}/applied" &
check "execute-terraform reports a failed run" fail "Value for undeclared variable" \
  execute-terraform --terraform-dir "${src}" --variables unknown=1 &
wait
check "output-terraform-run reads the state" pass "encrypted:${sum}" \
  output-terraform-run --terraform-dir "${tmp}/applied" &

# --- Bake

export SMOKE_ENV='SMOKE_SECRET=geheim' # pragma: allowlist secret
bake=(bake-local --terraform-dir "${src}" --ansible-wait-timeout 0)
check "bake-local without playbooks stops after Terraform" pass '{"vm_ips":["127.0.0.1"]}' \
  "${bake[@]}" --variables name=smoke file --path outputs.json contents &
wait
check "bake-local plans without Ansible" pass plan.txt \
  "${bake[@]}" --variables name=smoke --operation plan --ansible-playbooks play.yaml entries &
check "bake-local encrypts the exports" pass "" \
  "${bake[@]}" --encrypted-file "${tmp}/bake.enc.json" --sops-key env://KEY \
  --ansible-playbooks play.yaml --ansible-parameters answer=42 --ansible-requirements-file "${src}/requirements.yaml" \
  --export-paths /tmp/export.yaml --export-target-names result.yaml --age-public-key env://PUB \
  export --path "${tmp}/baked" &
wait
MODULE=secrets check "the SSH user from the encrypted file reaches Ansible" pass "user: smoke" \
  decrypt --sops-key env://KEY --encrypted-file "${tmp}/baked/encrypted-exports/result.yaml" &
check "bake-local-by-profile runs a cluster inventory" pass "[initial_master_node]" \
  bake-local-by-profile --src "${src}" --profile-file "${src}/profile.yaml" --env-secrets env://SMOKE_ENV \
  file --path inventory.yaml contents &
check "bake-local-by-profile names a missing secret" fail "profile requires ansibleEnv SMOKE_SECRET" \
  bake-local-by-profile --src "${src}" --profile-file "${src}/profile.yaml" &
wait

# --- Harvester

cat >"${tmp}/nowhere" <<'YAML'
apiVersion: v1
kind: Config
current-context: nowhere
clusters: [{name: nowhere, cluster: {server: "https://127.0.0.1:1"}}]
contexts: [{name: nowhere, context: {cluster: nowhere, user: nobody}}]
users: [{name: nobody, user: {token: unused}}]
YAML

check "render-harvester-vm names the disk after the VM" pass "smoke-disk-0" \
  render-harvester-vm --kcl-parameters-file "${src}/harvester.yaml" --kcl-parameters vmName=smoke contents &
check "wait-for-vm-ip gives up on an unreachable cluster" fail "the cluster is not reachable" \
  wait-for-vm-ip --kube-config "file://${tmp}/nowhere" --vm-name smoke &
wait

in_ci
start_cluster
kube apply -f "${src}/kubevirt.yaml" >/dev/null
kube wait --for condition=established --timeout 60s crd/virtualmachines.kubevirt.io \
  crd/virtualmachineinstances.kubevirt.io >/dev/null
kube create secret generic smoke --from-literal token=geheim >/dev/null

check "execute-terraform reads a variable from a cluster secret" pass "" \
  execute-terraform --terraform-dir "${src}" --variables name=cluster --kube-config "file://${tmp}/kubeconfig" \
  --kube-secret-name smoke --kube-secret-namespace default --kube-secret-jsonpath .data.token \
  --kube-secret-tf-var token export --path "${tmp}/cluster" &
check "wait-for-vm-ip gives up on a VM that never appears" fail "did not appear within 5s" \
  wait-for-vm-ip --kube-config "file://${tmp}/kubeconfig" --vm-name missing --vmi-appear-timeout 5 --wait-interval 2 &

# The address appears while bake-harvester is waiting.
(
  until kube get vm -n smoke smoke >/dev/null 2>&1; do sleep 2; done
  sleep 10
  kube apply -f - >/dev/null <<'YAML'
apiVersion: kubevirt.io/v1
kind: VirtualMachineInstance
metadata: {name: smoke, namespace: smoke}
status: {phase: Running, interfaces: [{name: default, ipAddress: 127.0.0.1}]}
YAML
) &
appear=$!
harvester=(bake-harvester --kube-config "file://${tmp}/kubeconfig" --vm-name smoke --namespace smoke
  --kcl-parameters-file "${src}/harvester.yaml" --wait-timeout 300 --vmi-appear-timeout 0 --wait-interval 3)
check "bake-harvester applies, waits and reports the address" pass '{"vm_ips":["127.0.0.1"]}' \
  "${harvester[@]}" file --path outputs.json contents
kill "${appear}" 2>/dev/null || true
wait
check "output-terraform-run shows the value from the cluster" pass "cluster:${sum}" \
  output-terraform-run --terraform-dir "${tmp}/cluster" &

# The same input again, after somebody deleted the VM.
kube delete vm -n smoke smoke >/dev/null
check "bake-harvester applies again and names a failed play" fail "missing.yaml could not be found" \
  "${harvester[@]}" --ansible-playbooks missing.yaml --ansible-wait-timeout 0 \
  --ansible-requirements-file "${src}/requirements.yaml" &
wait
kube get vm -n smoke smoke >/dev/null || failed "the VM was not created again" ""

finish
