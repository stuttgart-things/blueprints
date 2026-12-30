#!/usr/bin/env bash
# Smoke test for the AI functions of kubernetes-microservice. The model is a fake in a
# container on the Docker bridge, which the Dagger engine reaches. So it needs no
# API key, and says nothing about the quality of real replies.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

MODULE=kubernetes-microservice
tmp=$(mktemp -d)
model=
cleanup() {
  [ -z "${model}" ] || docker rm -f "${model}" >/dev/null
  rm -rf "${tmp}"
}
trap cleanup EXIT

model=$(docker run -d -v "${PWD}/tests/llm:/llm:ro" python:3.14-alpine python /llm/fake.py)
ip=$(docker inspect "${model}" --format '{{.NetworkSettings.Networks.bridge.IPAddress}}')
export OPENAI_BASE_URL="http://${ip}:8080/v1" OPENAI_API_KEY=unused # pragma: allowlist secret

# check <description> <pass|fail> <needle> <function and args...>
check() {
  local description=$1 want=$2 needle=$3 out got=pass
  shift 3
  out=$(dagger api call -m "./${MODULE}" --progress plain "$@" 2>&1) || got=fail
  if [[ "${got}" != "${want}" || "${out}" != *"${needle}"* ]]; then
    printf 'FAIL: %s: %s, expected %s with %s\n%s\n' "${description}" "${got}" "${want}" "${needle}" "${out}"
    exit 1
  fi
  echo "ok: ${description}"
}

# There is no cluster, so the query fails. The model has to hear about it.
echo 'releases: []' >"${tmp}/helmfile.yaml"
echo 'apiVersion: v1' >"${tmp}/kubeconfig"
check "analyze-helmfile plans, queries and analyzes" pass \
  "ANALYSIS of SCOPE: check nodes, ## Context file, Error querying nodes" \
  analyze-helmfile --src "${tmp}" --kube-config "file://${tmp}/kubeconfig" --model gpt-test contents

echo "all checks passed"
