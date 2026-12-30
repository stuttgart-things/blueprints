#!/usr/bin/env bash
# Smoke test for the kubernetes-microservice module. Images are only pushed to a
# registry that the test starts itself.
MODULE=kubernetes-microservice
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

src=tests/kubernetes-microservice

# There is no cluster, so the query fails. The model has to hear about it.
start_model
mkdir "${tmp}/helmfile"
echo 'releases: []' >"${tmp}/helmfile/helmfile.yaml"
echo 'apiVersion: v1' >"${tmp}/kubeconfig"
check "analyze-helmfile plans, queries and analyzes" pass \
  "ANALYSIS of SCOPE: check nodes, ## Context file, was refused" \
  analyze-helmfile --src "${tmp}/helmfile" --kube-config "file://${tmp}/kubeconfig" --model gpt-test contents

start registry:3
check "stage-image copies an image" pass "/smoke:1@sha256:" \
  stage-image --source alpine:3.23 --target "${ip}:5000/smoke:1" --insecure &
check "scan-image returns the report" pass '"ArtifactName": "alpine:3.23"' \
  scan-image --image-ref alpine:3.23 contents &
wait

check "run-static-stage lints and scans" pass '"totalDuration"' \
  run-static-stage --src "${src}" contents &
printf 'FROM alpine\nRUN cd /tmp\n' >"${tmp}/helmfile/Dockerfile"
check "lint-dockerfile passes the threshold on" fail "DL3006" \
  lint-dockerfile --src "${tmp}/helmfile" --threshold info &

finish
