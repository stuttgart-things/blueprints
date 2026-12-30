#!/usr/bin/env bash
# Smoke test for the secrets module. Runs its test module, which covers
# generate-cluster-secrets with a Vault of its own, and the functions that one
# does not call. All keys are made for this run, so no secrets are needed.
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

# check <description> <pass|fail> <needle> <module> <function and args...>
check() {
  local description=$1 want=$2 needle=$3 module=$4 out got=pass
  shift 4
  out=$(dagger api call -m "./${module}" --progress plain "$@" 2>&1) || got=fail
  if [[ "${got}" != "${want}" || "${out}" != *"${needle}"* ]]; then
    failed "${description}: ${got}, expected ${want} with '${needle}'" "${out}"
  else
    echo "ok: ${description}"
  fi
}

# export_file <path> <function and args...>
export_file() {
  local path=$1 out
  shift
  out=$(dagger api call -m ./secrets --progress plain "$@" export --path "${path}" 2>&1) || failed "$1" "${out}"
}

# Two key pairs, printed as private and public key in turn.
docker run --rm alpine:3.23 sh -c \
  'apk add -q age && for i in 1 2; do age-keygen 2>/dev/null | grep -v created; done' >"${tmp}/keys"
mapfile -t private < <(grep '^AGE-SECRET-KEY' "${tmp}/keys")
mapfile -t public < <(sed -n 's/^# public key: //p' "${tmp}/keys")
export KEY=${private[0]} PUB=${public[0]} OTHER_PUB=${public[1]}

check "test module: cluster secrets with Vault" pass \
  "PASS create-kubernetes-secret keeps metadata readable for flux" secrets/tests all

check "validate-age-key-pair accepts a pair" pass "AGE key pair valid: ${PUB}" secrets \
  validate-age-key-pair --sops-age-key env://KEY --age-public-key env://PUB &
check "validate-age-key-pair refuses a foreign key" fail "MISMATCH" secrets \
  validate-age-key-pair --sops-age-key env://KEY --age-public-key env://OTHER_PUB &
wait

echo 'vsphere_server: vc.example.com' >"${tmp}/data.yaml"
echo '{"SERVER": "{{ .vsphere_server }}"}' >"${tmp}/template.json.tmpl"
echo '{"SERVER": "{{ .missing }}"}' >"${tmp}/broken.json.tmpl"
export_file "${tmp}/data.enc.yaml" \
  create-kubernetes-secret --name app --namespace apps --key-values user=admin --age-public-key env://PUB &
dagger api call -m ./secrets encrypt-file --age-public-key env://PUB --plaintext-file "${tmp}/data.yaml" \
  >"${tmp}/plain.enc.yaml" 2>"${tmp}/log" || failed "encrypt-file" "$(cat "${tmp}/log")"
wait
render=(render-template --age-key env://KEY --encrypted-data-file "${tmp}/plain.enc.yaml")

check "decrypt reads a secret made by create-kubernetes-secret" pass "user: YWRtaW4=" secrets \
  decrypt --sops-key env://KEY --encrypted-file "${tmp}/data.enc.yaml" &
check "render-template without encryption" pass '{"SERVER": "vc.example.com"}' secrets \
  "${render[@]}" --template-file "${tmp}/template.json.tmpl" --encrypt=false contents &
wait
check "render-template refuses a missing value" fail "missing" secrets \
  "${render[@]}" --template-file "${tmp}/broken.json.tmpl" --encrypt=false contents &
check "render-template encrypts by default" pass "ENC[AES256_GCM" secrets \
  "${render[@]}" --template-file "${tmp}/template.json.tmpl" --age-recipient env://OTHER_PUB contents &
wait

if [ -e "${tmp}/failed" ]; then
  echo "smoke test failed" >&2
  exit 1
fi
echo "all checks passed"
