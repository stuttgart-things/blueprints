#!/usr/bin/env bash
# Smoke test for the crossplane-configuration module. Nothing is deployed.
MODULE=crossplane-configuration
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

data=tests/crossplane-configuration
create=(create --name openebs --defaults-file "${data}/defaults.yaml" --variables-file "${data}/openebs-variables.yaml")

check "create writes the package" pass "crossplane.yaml" "${create[@]}" glob --pattern '**' &
check "create refuses variables that are not YAML" fail "parse variables YAML" \
  create --name openebs --variables-file README.md &
wait

echo 'apiVersion: v1' >"${tmp}/kubeconfig"
add=(add-cluster --cluster-name smoke --kubeconfig-cluster "file://${tmp}/kubeconfig" --deploy-to-cluster=false)
if out=$(dagger api call -m "./${MODULE}" --progress plain "${add[@]}" export --path "${tmp}/all.yaml" 2>&1); then
  # One secret and one config per provider, each its own document.
  python3 - "${tmp}/all.yaml" <<'P' || failed "add-cluster merges" "$(cat "${tmp}/all.yaml")"
import re
import sys

docs = [d for d in re.split(r"^---\s*$", open(sys.argv[1]).read(), flags=re.M) if "kind:" in d]
kinds = [re.findall(r"^kind: (\S+)", d, flags=re.M) for d in docs]
print("ok: add-cluster returns", kinds)
sys.exit(not (all(len(k) == 1 for k in kinds) and kinds[0] == ["Secret"] and len(kinds) >= 3))
P
else
  failed "add-cluster" "${out}"
fi

PUB=$(docker run --rm alpine:3.23 sh -c 'apk add -q age && age-keygen 2>/dev/null' | sed -n 's/^# public key: //p')
export PUB
check "add-cluster encrypts with SOPS" pass "ENC[AES256_GCM" \
  "${add[@]}" --encrypt-with-sops --age-public-key env://PUB contents &
check "add-cluster reports a failed deployment" fail "error validating" \
  add-cluster --cluster-name smoke --kubeconfig-cluster "file://${tmp}/kubeconfig" \
  --kubeconfig-crossplane-cluster "file://${tmp}/kubeconfig" &

finish
