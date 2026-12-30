#!/usr/bin/env bash
# Smoke test for the vmtemplate module. Packer builds nothing, the test VM is the
# container of Ansible, and vCenter is a simulator, so it needs no secrets.
#
# Not covered: a real build, Vault, remote states and everything that writes to
# GitHub.
set -euo pipefail

# shellcheck disable=SC2034
MODULE=vmtemplate
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

src=tests/vmtemplate

# --- Rendering and building

render=(--templates-dir "${src}/render/templates" --templates config.yaml.tmpl --build-dir "${src}/render/build")
check "render-build-config lets the build and the flags win" pass $'cpus: 16\nram: 8192' \
  render-build-config "${render[@]}" --env-dir "${src}/render" --variables-files "env.yaml,build-vars.yaml" \
  --overrides cpus=16 file --path config.yaml contents &
check "render-build-config reports a missing variable" fail datacenter \
  render-build-config "${render[@]}" --variables-files build-vars.yaml entries &
check "bake builds" pass "" bake --packer-config-dir "${src}/hello" --packer-config hello.pkr.hcl &
wait

# --- The workflow, with a simulated vCenter that has a template "Null", the name
# Packer reports, and a golden one

start vmware/vcsim:v0.56.2 -l 0.0.0.0:8989
export VC="https://${ip}:8989/sdk" VC_USER=user VC_PASSWORD=pass # pragma: allowlist secret
govc() {
  docker run --rm -e GOVC_URL="${VC}" -e GOVC_USERNAME=user -e GOVC_PASSWORD=pass -e GOVC_INSECURE=1 vmware/govc:v0.56.2 /govc "$@"
}
for _ in $(seq 30); do govc about >/dev/null 2>&1 && break; sleep 1; done
govc vm.change -vm DC0_H0_VM0 -name Null
govc vm.change -vm DC0_H0_VM1 -name golden

workflow=(run-vsphere-workflow --packer-templates-dir "${src}/smoke/packer" --packer-templates build.pkr.hcl.tmpl
  --packer-config build.pkr.hcl --build-dir "${src}/smoke/build" --variables-files vars.yaml)
vm=(--test-vm --test-vm-templates-dir "${src}/smoke/test-vm" --test-vm-templates "main.tf.tmpl,play.yaml.tmpl"
  --test-playbooks play.yaml --test-requirements tests/vm/smoke/requirements.yaml --ansible-wait-timeout 0
  --vault-addr https://vault.example.com)
promote=(--promote-template --vcenter env://VC --vcenter-username env://VC_USER --vcenter-password env://VC_PASSWORD)

check "run-vsphere-workflow wants the name of the golden template first" fail "goldenTemplateName is required" \
  "${workflow[@]}" "${promote[@]}" &
check "run-vsphere-workflow does not promote after a failed build" fail "packer build failed" \
  "${workflow[@]}" --overrides exitCode=1 "${promote[@]}" --golden-template-name golden &
wait
check "run-vsphere-workflow does not promote a broken image" fail "the image is broken" \
  "${workflow[@]}" "${vm[@]}" --ansible-parameters image=broken "${promote[@]}" --golden-template-name golden
vms=$(govc find / -type m)
[[ "${vms}" == */Null* ]] || failed "the template was promoted too early" "${vms}"

new=$(govc find -i / -type m -name Null)
check "run-vsphere-workflow tests and promotes the template" pass Null \
  "${workflow[@]}" "${vm[@]}" "${promote[@]}" --golden-template-name golden
vms=$(govc find / -type m)
if [[ "${vms}" == *Null* || "${vms}" == *golden-old* || "${vms}" != *golden* ]]; then
  failed "the golden template was not replaced" "${vms}"
fi
golden=$(govc find -i / -type m -name golden)
[ "${golden}" = "${new}" ] || failed "the golden template is not the new one" "${golden}, expected ${new}"

finish
