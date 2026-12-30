#!/usr/bin/env bash
# Smoke test for the go-microservice module. Nothing is pushed.
MODULE=go-microservice
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

src=tests/go-microservice/calculator

# The calculator has lint findings on purpose.
check "run-static-stage reports lint findings" pass '"has_failures": true' \
  run-static-stage --src "${src}" --test=false contents
check "run-static-stage tolerates lint findings" pass '"has_failures": false' \
  run-static-stage --src "${src}" --lint-can-fail contents &
check "run-static-stage passes the test argument on" pass '"has_failures": true' \
  run-static-stage --src "${src}" --lint-enabled=false --test-arg ./missing contents &
check "run-build-stage builds a binary and an image" pass "@sha256:" \
  run-build-stage --src "${src}" file --path build-report.txt contents &
wait

finish
