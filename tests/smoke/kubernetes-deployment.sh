#!/usr/bin/env bash
# Smoke test for the kubernetes-deployment module. In CI it applies to a kind cluster
# that it creates and deletes. Elsewhere it only checks that errors are reported.
MODULE=kubernetes-deployment
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

echo 'apiVersion: v1' >"${tmp}/none"
none=(--kube-config "file://${tmp}/none")
mkdir "${tmp}/kcl"
cat >"${tmp}/kcl/main.k" <<'K'
items = [{
    apiVersion = "v1"
    kind = "ConfigMap"
    metadata.name = option("name")
}]
K
url=https://raw.githubusercontent.com/kubernetes/website/main/content/en/examples/configmap/configmap-multikeys.yaml

check "deploy-kcl reports a failed apply" fail "error validating" \
  deploy-kcl --source "${tmp}/kcl" --parameters name=smoke "${none[@]}" &
check "apply-manifests reports a failed apply" fail "error validating" \
  apply-manifests --source-urls "${url}" "${none[@]}" &
wait

in_ci
start_cluster
access=(--kube-config "file://${tmp}/kubeconfig")

deploy=(deploy-kcl --source "${tmp}/kcl" --parameters name=smoke "${access[@]}")
check "deploy-kcl applies" pass "configmap/smoke created" "${deploy[@]}"
kube delete configmap smoke >/dev/null
check "deploy-kcl applies again with the same arguments" pass "configmap/smoke created" "${deploy[@]}"
check "deploy-kcl deletes" pass 'configmap "smoke" deleted' "${deploy[@]}" --operation delete &
check "apply-manifests applies a URL" pass "configmap/special-config created" \
  apply-manifests --source-urls "${url}" "${access[@]}" &
check "install-custom-resource-definitions applies a URL" pass "serverside-applied" \
  install-custom-resource-definitions "${access[@]}" --source-urls \
  https://raw.githubusercontent.com/kubernetes-csi/external-snapshotter/v8.2.0/client/config/crd/snapshot.storage.k8s.io_volumesnapshots.yaml &

finish
