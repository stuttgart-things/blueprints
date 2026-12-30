# shellcheck shell=bash
# Helpers for the smoke tests. Source it after setting MODULE, end the test with
# `finish`.
#
# Checks may run in the background, wait for them before going on. A failed one
# leaves a file behind, because a background job cannot set a variable of the
# script.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

tmp=$(mktemp -d)
containers=()
cluster=
cleanup() {
  [ -z "${cluster}" ] || kind delete cluster --name "${cluster}" >/dev/null 2>&1
  [ ${#containers[@]} -eq 0 ] || docker rm -fv "${containers[@]}" >/dev/null
  rm -rf "${tmp}"
}
trap cleanup EXIT

failed() {
  touch "${tmp}/failed"
  printf 'FAIL: %s\n%s\n' "$1" "$2"
}

# check <description> <pass|fail> <needle> <function and args...>
check() {
  local description=$1 want=$2 needle=$3 out got=pass
  shift 3
  out=$(dagger api call -m "./${MODULE}" --progress plain "$@" 2>&1) || got=fail
  if [[ "${got}" != "${want}" || "${out}" != *"${needle}"* ]]; then
    failed "${description}: ${got}, expected ${want} with '${needle}'" "${out}"
  else
    echo "ok: ${description}"
  fi
}

# start <docker run args...> starts a container on the Docker bridge, which the
# Dagger engine reaches, and sets ip to its address.
start() {
  containers+=("$(docker run -d "$@")")
  # shellcheck disable=SC2034
  ip=$(docker inspect "${containers[-1]}" --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
}

# start_model starts a fake model, so the AI functions need no API key. This says
# nothing about the quality of real replies.
start_model() {
  start -v "${PWD}/tests/llm:/llm:ro" python:3.14-alpine python /llm/fake.py
  export OPENAI_BASE_URL="http://${ip}:8080/v1" OPENAI_API_KEY=unused # pragma: allowlist secret
}

# start_cluster creates a kind cluster that the Dagger engine reaches, and writes
# its kubeconfig to ${tmp}/kubeconfig. Only for CI, see in_ci.
start_cluster() {
  local address
  cluster="smoke-${MODULE}"
  kind create cluster --name "${cluster}" --wait 120s --kubeconfig "${tmp}/admin" >/dev/null 2>&1
  # The engine is on the default bridge, so the cluster has to be there too. Its
  # certificate does not know that address.
  docker network connect bridge "${cluster}-control-plane"
  address=$(docker inspect "${cluster}-control-plane" --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
  cp "${tmp}/admin" "${tmp}/kubeconfig"
  kubectl config --kubeconfig "${tmp}/kubeconfig" unset "clusters.kind-${cluster}.certificate-authority-data" >/dev/null
  kubectl config --kubeconfig "${tmp}/kubeconfig" set-cluster "kind-${cluster}" \
    --server "https://${address}:6443" --insecure-skip-tls-verify=true >/dev/null
}

kube() { kubectl --kubeconfig "${tmp}/admin" "$@"; }

# in_ci ends the test outside CI.
in_ci() {
  if [ "${CI:-}" != true ]; then
    echo "skipped: checks with a cluster, they only run in CI"
    finish
    exit
  fi
}

# age_keys sets KEY and PUB to a new key pair and OTHER_PUB to a foreign public key.
age_keys() {
  local keys
  keys=$(docker run --rm alpine:3.23 sh -c 'apk add -q age && for i in 1 2; do age-keygen 2>/dev/null; done')
  KEY=$(grep -m1 '^AGE-SECRET-KEY' <<<"${keys}")
  PUB=$(sed -n 's/^# public key: //p' <<<"${keys}" | sed -n 1p)
  OTHER_PUB=$(sed -n 's/^# public key: //p' <<<"${keys}" | sed -n 2p)
  export KEY PUB OTHER_PUB
}

# encrypt <plain file> <encrypted file> [args...] encrypts a file for PUB, YAML
# unless --file-extension says otherwise.
encrypt() {
  dagger api call -m ./secrets --progress plain encrypt-file --age-public-key env://PUB --plaintext-file "$1" "${@:3}" \
    >"$2" 2>"${tmp}/encrypt.log" || failed "encrypt" "$(cat "${tmp}/encrypt.log")"
}

finish() {
  wait
  if [ -e "${tmp}/failed" ]; then
    echo "smoke test failed" >&2
    exit 1
  fi
  echo "all checks passed"
}
