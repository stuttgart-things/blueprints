#!/usr/bin/env bash
# Smoke test for the AI functions of repository-linting. The model is a fake in a
# container on the Docker bridge, which the Dagger engine reaches. So it needs no
# API key, and says nothing about the quality of real replies.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

MODULE=repository-linting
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

echo 'REPORT line 1: $x is not defined' >"${tmp}/report.txt"
check "analyze-report passes the report to the model" pass "ANALYSIS of REPORT" \
  analyze-report --report-file "${tmp}/report.txt" --model gpt-test contents

# Stops before GitHub is contacted.
export UNUSED_TOKEN=unused
check "create-issue refuses a reply without JSON" fail "no JSON object in the reply" \
  create-issue --content NOJSON --repository example/example --token env://UNUSED_TOKEN --model gpt-test

echo "all checks passed"
