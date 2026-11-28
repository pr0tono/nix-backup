#!/usr/bin/env bash
# this is a lil wrapper script for https://github.com/billmal071/lobster using rofi
set -euo pipefail

Lobster="/etc/nixos/scripts/lobster"

q=$(rofi -dmenu -i -p "Search for Movies")
[[ -n "$q" ]] || exit 0

r=$("$Lobster" find "$q" --limit 30)
row=$(jq -r '.results[] | "\(.idx)\t\(.title) (\(.year)) [\(.type)]"' <<<"$r" |
  rofi -dmenu -i -p "Choose")
[[ -n "$row" ]] || exit 0

i=${row%%$'\t'*}
item=$(jq -c --argjson i "$i" '.results[] | select(.idx == $i)' <<<"$r")
ref=$(jq -r '.ref' <<<"$item")
title=$(jq -r '.title' <<<"$item")
type=$(jq -r '.type' <<<"$item")

args=(play --ref "$ref")

if [[ "$type" == tv ]]; then
  seasons=$("$Lobster" episodes --ref "$ref")
  season=$(jq -r '.seasons[]' <<<"$seasons" | rofi -dmenu -p "Choose season")
  [[ -n "$season" ]] || exit 0

  episodes=$("$Lobster" episodes --ref "$ref" --season "$season")
  row=$(jq -r '.episodes[] | "\(.number)\tE\(.number) \(.title)"' <<<"$episodes" |
    rofi -dmenu -p "Choose episode")
  [[ -n "$row" ]] || exit 0

  episode=${row%%$'\t'*}
  args+=(--season "$season" --episode "$episode" --autoplay=false)
  title="$title S${season}E${episode}"
fi

confirm=$(printf 'No\nYes\n' | rofi -dmenu -p "Play $title?")
[[ "$confirm" == Yes ]] || exit 0

exec kitty "$Lobster" "${args[@]}"
