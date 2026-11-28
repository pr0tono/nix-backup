#!/usr/bin/env bash
# this is a lil wrapper script for https://github.com/billmal071/lobster using rofi
set -euo pipefail

query=$(rofi -dmenu -i -p "Search for movies")
[[ -n "$query" ]] || exit 0

results=$(/etc/nixos/scripts/lobster find "$query" --limit 30) || exit 1

choice=$(
  jq -r '.results[] |
    "\(.idx)\t\(.title)\(if .year != "" then " (\(.year))" else "" end) [\(.type)]"' \
    <<< "$results" |
  rofi -dmenu -i -p "Choose"
)
[[ -n "$choice" ]] || exit 0

idx=${choice%%$'\t'*}
ref=$(jq -r --argjson idx "$idx" '.results[] | select(.idx == $idx) | .ref' <<< "$results")
[[ -n "$ref" && "$ref" != "null" ]] || exit 1

exec /etc/nixos/scripts/lobster play --ref "$ref"

