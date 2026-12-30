#!/usr/bin/env bash
# Smoke test for the presentations module. Themes and one slide come from the internet.
MODULE=presentations
# shellcheck source=tests/smoke/lib.sh
. "$(dirname "$0")/lib.sh"

data=tests/presentations

check "init renders the configuration" pass 'title = "IDP"' \
  init --name smoke --variables-file "${data}/variables.yaml" file --path hugo.toml contents &
check "init uses the current name of the language key" pass 'locale = "en-us"' \
  init --name smoke file --path hugo.toml contents &
check "add-content writes one file per slide" pass "02-filler.md" \
  add-content --src "${data}" --presentation-file "${data}/presentation.yaml" entries &
wait
check "serve refuses an invalid port" fail 'invalid port "http"' \
  serve --content "${data}/example-site" --port http up

dagger api call -m "./${MODULE}" --progress plain \
  serve --content "${data}/example-site" --port 4146 up >"${tmp}/serve.log" 2>&1 &
server=$!
page=
for _ in $(seq 150); do
  page=$(curl -fsS --max-time 5 http://localhost:4146/ 2>/dev/null) && break
  kill -0 "${server}" 2>/dev/null || break
  sleep 2
done
kill "${server}" 2>/dev/null || true
if [[ "${page}" == *reveal* ]]; then
  echo "ok: serve answers with the presentation"
else
  failed "serve" "$(cat "${tmp}/serve.log")"
fi
wait "${server}" 2>/dev/null || true

finish
