#!/usr/bin/env bash
# this is a lil wrapper script for https://github.com/billmal071/lobster using rofi
set -euo pipefail

LOBSTER="/etc/nixos/scripts/lobster"

query=$(rofi -dmenu -i -p "Search movies/shows")
[[ -n "$query" ]] || exit 0

if ! results=$("$LOBSTER" find "$query" --limit 20); then
  message=$(jq -r '.error.message // "Search failed"' <<<"$results" 2>/dev/null || echo "Search failed")
  rofi -e "$message"
  exit 1
fi

count=$(jq '.results | length' <<<"$results")
if (( count == 0 )); then
  rofi -e "No matches found"
  exit 0
fi

choices=$(jq -r '
  .results | to_entries[] |
  "\(.key): \(.value.title) (\(.value.year // "?")) [\(.value.type)]"
' <<<"$results")

choice=$(printf '%s\n' "$choices" | rofi -dmenu -i -p "Choose a result")
[[ -n "$choice" ]] || exit 0

index=${choice%%:*}
title=$(jq -r --argjson i "$index" '.results[$i].title' <<<"$results")
ref=$(jq -r --argjson i "$index" '.results[$i].ref' <<<"$results")

answer=$(printf 'Cancel\nPlay\n' | rofi -dmenu -i -p "Play \"$title\"?")
[[ "$answer" == "Play" ]] || exit 0

exec kitty -e "$LOBSTER" play --ref "$ref" --detach
