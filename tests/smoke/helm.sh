#!/usr/bin/env bash
# Smoke test for the helm module. Renders a local chart, so it needs neither
# secrets nor a cluster. apply, destroy and diff are not covered, nor is Vault.
#
# The chart refuses to render without `domain`. That way the failing checks also
# prove that the state values arrive.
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

# expect_pass <description> <function and args...>
expect_pass() {
  local description=$1 out
  shift
  if out=$(dagger api call -m ./helm --progress plain "$@" 2>&1); then
    echo "ok: ${description}"
  else
    failed "${description}" "${out}"
  fi
}

# expect_fail <description> <needle> <function and args...>
expect_fail() {
  local description=$1 needle=$2 out
  shift 2
  if out=$(dagger api call -m ./helm --progress plain "$@" 2>&1); then
    failed "${description}: expected an error" "${out}"
  elif [[ "${out}" != *"${needle}"* ]]; then
    failed "${description}: error without '${needle}'" "${out}"
  else
    echo "ok: ${description}"
  fi
}

render=(--src tests/helm --operation template)
file=helmfile.yaml.gotmpl

expect_pass "deploy-helmfile renders with state values" \
  deploy-helmfile "${render[@]}" --helmfile-ref "${file}" --state-values domain=example.com &
expect_fail "deploy-helmfile reports a failed helmfile" "domain is missing" \
  deploy-helmfile "${render[@]}" --helmfile-ref "${file}" &
wait
expect_pass "deploy-microservices renders a list, with blanks" \
  deploy-microservices "${render[@]}" --helmfile-refs "${file}, ${file}," --state-values domain=example.com &
expect_fail "deploy-microservices stops at a missing helmfile" "missing.yaml" \
  deploy-microservices "${render[@]}" --helmfile-refs "${file},missing.yaml" --state-values domain=example.com &
wait

if [ -e "${tmp}/failed" ]; then
  echo "smoke test failed" >&2
  exit 1
fi
echo "all checks passed"
