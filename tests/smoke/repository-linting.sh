#!/usr/bin/env bash
# Smoke test for the repository-linting module. No issue is created.
MODULE=repository-linting
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

start_model
# shellcheck disable=SC2016
echo 'REPORT line 1: $x is not defined' >"${tmp}/report.txt"
check "analyze-report passes the report to the model" pass "ANALYSIS of REPORT" \
  analyze-report --report-file "${tmp}/report.txt" --model gpt-test contents &
# Stops before GitHub is contacted.
export UNUSED_TOKEN=unused
check "create-issue refuses a reply without JSON" fail "no JSON object in the reply" \
  create-issue --content NOJSON --repository example/example --token env://UNUSED_TOKEN --model gpt-test &
wait

validate=(validate-multiple-technologies --src tests/repository-linting/test-repo)
check "validate merges the reports" pass "=== Markdown Linting Results ===" "${validate[@]}" contents
check "validate fails for findings" fail "produced findings (failOn=markdown)" \
  "${validate[@]}" --fail-on markdown contents &
check "validate refuses an unknown policy" fail 'unsupported failOn value: "all"' \
  "${validate[@]}" --fail-on all contents &
check "scan-secrets returns its report" pass '"results": {}' \
  scan-secrets --src tests/repository-linting/test-repo contents &
wait

# hook <name> <command> creates a repository with one local pre-commit hook.
hook() {
  mkdir "${tmp}/$1"
  git -C "${tmp}/$1" init -q
  cat >"${tmp}/$1/.pre-commit-config.yaml" <<Y
repos:
  - repo: local
    hooks: [{id: test, name: test, language: system, entry: "$2", pass_filenames: false}]
Y
  git -C "${tmp}/$1" add -A
}
hook clean true
hook dirty false
hook broken true
echo 'repos: 1' >"${tmp}/broken/.pre-commit-config.yaml"
precommit=(validate-multiple-technologies --enable-yaml=false --enable-markdown=false --enable-pre-commit --fail-on any)
check "validate accepts passed hooks" pass "Passed" "${precommit[@]}" --src "${tmp}/clean" contents
check "validate fails for a failed hook" fail "(failOn=any)" "${precommit[@]}" --src "${tmp}/dirty" contents &
check "validate fails if a linter cannot run" fail "pre-commit failed with exit code" \
  "${precommit[@]}" --fail-on none --src "${tmp}/broken" contents &

finish
