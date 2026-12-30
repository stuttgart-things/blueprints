#!/usr/bin/env bash
# Smoke test for the argocd module. Nothing is committed. In CI it uses a kind
# cluster and a Vault that it starts itself, elsewhere it only checks what needs
# neither.
MODULE=argocd
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

age_keys
echo 'apiVersion: v1' >"${tmp}/none"
encrypt "${tmp}/none" "${tmp}/none.enc.yaml"

register=(bootstrap-clusterbook-cluster --name philly --network-key 10.31.101)
check "bootstrap renders the registration" pass "networkKey: " \
  "${register[@]}" --cluster-labels '{"env":"lab"}' contents &
check "bootstrap refuses to commit without a repository" fail "commit-to-git=true requires --repository" \
  "${register[@]}" --commit-to-git contents &
check "render-kubeconfig-secret returns an encrypted secret" pass "ENC[AES256_GCM" \
  render-kubeconfig-secret --source-file "${tmp}/none.enc.yaml" --sops-key env://KEY --name philly \
  --age-public-key env://PUB contents &
wait
printf 'apiVersion: v1\nkind: ConfigMap\nmetadata:\n  name: smoke\n' >"${tmp}/config.yaml"
check "apply-config reports a failed apply" fail "error validating" \
  apply-config --config-file "${tmp}/config.yaml" --kube-config "file://${tmp}/none" &
check "create-vault-kubernetes-auth needs policies" fail "token-policies must be a non-empty" \
  create-vault-kubernetes-auth --cluster-name smoke --kubeconfig-source-file "${tmp}/none.enc.yaml" \
  --vault-env-file "${tmp}/none.enc.yaml" --sops-key env://KEY --token-policies , &
wait

in_ci
start_cluster
access=(--kube-config "file://${tmp}/kubeconfig")
start -e VAULT_DEV_ROOT_TOKEN_ID=root -e SKIP_SETCAP=1 hashicorp/vault:1.21 server -dev
vault=${containers[-1]}
printf 'vaultAddr: http://%s:8200\nvaultToken: root\nvaultCaBundle: Y2E=\n' "${ip}" >"${tmp}/vault"
encrypt "${tmp}/vault" "${tmp}/vault.enc.yaml"
encrypt "${tmp}/kubeconfig" "${tmp}/kubeconfig.enc.yaml"
target=(--cluster-name smoke --kubeconfig-source-file "${tmp}/kubeconfig.enc.yaml" --vault-env-file "${tmp}/vault.enc.yaml" --sops-key env://KEY)

check "detect-network-key finds the network" pass "172." detect-network-key "${access[@]}" &
check "apply-config applies" pass "Config applied to cluster (namespace=smoke)" \
  apply-config --config-file "${tmp}/config.yaml" --namespace smoke "${access[@]}" &
check "create-vault-issuer places the secrets" pass "secret/vault-pki-ca serverside-applied" \
  create-vault-issuer "${target[@]}" &
wait
kube get namespace smoke >/dev/null || failed "apply-config" "namespace smoke is missing"

auth=(create-vault-kubernetes-auth "${target[@]}" --token-policies default)
check "create-vault-kubernetes-auth sets up the auth" pass "vault k8s auth smoke-eso/eso ready" "${auth[@]}"
docker exec -e VAULT_ADDR=http://127.0.0.1:8200 -e VAULT_TOKEN=root "${vault}" vault auth disable smoke-eso >/dev/null
check "create-vault-kubernetes-auth runs again with the same arguments" pass "vault k8s auth smoke-eso/eso ready" "${auth[@]}"
docker exec -e VAULT_ADDR=http://127.0.0.1:8200 -e VAULT_TOKEN=root "${vault}" \
  vault read auth/smoke-eso/role/eso >/dev/null || failed "second run" "the role is missing in Vault"

finish
