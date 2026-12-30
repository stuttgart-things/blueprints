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
cleanup() {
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

finish() {
  wait
  if [ -e "${tmp}/failed" ]; then
    echo "smoke test failed" >&2
    exit 1
  fi
  echo "all checks passed"
}
