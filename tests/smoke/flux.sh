#!/usr/bin/env bash
# Smoke test for the flux module. Nothing is committed. In CI it bootstraps Flux
# in a kind cluster and removes it again, elsewhere it only renders.
MODULE=flux
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

age_keys
echo 'apiVersion: v1' >"${tmp}/none"

check "render-config renders the instance" pass "kind: FluxInstance" \
  render-config --config-parameters name=flux,namespace=flux-system,version=2.9.6 &
check "render-infra writes the enabled components" pass "infra/cert-manager-install.yaml" \
  render-infra --values-file flux/examples/infra-values.yaml glob --pattern '**' &
wait
check "render-cluster-apps generates the secrets" pass "flux/cluster-secrets/.sourceignore" \
  render-cluster-apps --cluster-apps flux/examples/apps/inline.yaml --master-age-key env://KEY glob --pattern '**' &
check "bootstrap refuses a foreign key" fail "MISMATCH" \
  bootstrap --kube-config "file://${tmp}/none" --sops-age-key env://KEY --age-public-key env://OTHER_PUB &
wait
check "apply-config reports a failed apply" fail "error validating" \
  apply-config --config-content 'apiVersion: v1' --kube-config "file://${tmp}/none"

in_ci
start_cluster
access=(--kube-config "file://${tmp}/kubeconfig")
helmfile=(--helmfile-ref "git::https://github.com/stuttgart-things/helm.git@cicd/flux-operator.yaml.gotmpl")
export NAME=smoke
check "bootstrap installs Flux" pass "Phase 8: Flux check passed" \
  bootstrap "${access[@]}" "${helmfile[@]}" --apply-config --render-secrets \
  --git-username env://NAME --git-password env://NAME --sops-age-key env://KEY --age-public-key env://PUB
kube -n flux-system get secret sops-age >/dev/null || failed "bootstrap" "the secret sops-age is missing"
check "destroy removes Flux" pass "Phase 3: Namespace flux-system deleted" destroy "${access[@]}" "${helmfile[@]}"
if kube get namespace flux-system >/dev/null 2>&1; then
  failed "destroy" "the namespace flux-system is still there"
fi

finish
