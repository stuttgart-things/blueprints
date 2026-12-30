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

if [ "${CI:-}" != true ]; then
  echo "skipped: checks with a cluster, they only run in CI"
  finish
  exit
fi

cluster=smoke-kubernetes-deployment
trap 'kind delete cluster --name "${cluster}" >/dev/null 2>&1; cleanup' EXIT
kind create cluster --name "${cluster}" --wait 120s --kubeconfig "${tmp}/admin" >/dev/null 2>&1

# The engine is on the default bridge, so the cluster has to be there too. Its
# certificate does not know that address.
docker network connect bridge "${cluster}-control-plane"
ip=$(docker inspect "${cluster}-control-plane" --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
cp "${tmp}/admin" "${tmp}/kubeconfig"
kubectl config --kubeconfig "${tmp}/kubeconfig" unset "clusters.kind-${cluster}.certificate-authority-data" >/dev/null
kubectl config --kubeconfig "${tmp}/kubeconfig" set-cluster "kind-${cluster}" \
  --server "https://${ip}:6443" --insecure-skip-tls-verify=true >/dev/null
access=(--kube-config "file://${tmp}/kubeconfig")
kube() { kubectl --kubeconfig "${tmp}/admin" "$@"; }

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
