#!/bin/sh
# Waybar music module: note icon when idle. Needs playerctl and jq.
{
  echo    # show the idle icon at startup
  playerctl --follow metadata --format '{{status}}|{{artist}}|{{title}}' 2>/dev/null
} | jq --unbuffered -Rc '
  split("|") as $p
  | ($p[0] // "") as $s
  | ($p[2:] | join("|")) as $title
  | if $title == "" then
      {text: "\uf001", tooltip: "Nothing playing", class: "idle"}
    else
      ([$p[1], $title] | map(select(. != "")) | join(" - ") | @html) as $label
      | {
          text: "\({Playing: "\uf04b", Paused: "\uf04c"}[$s] // "\uf04d")  \($label)",
          tooltip: $label,
          class: ($s | ascii_downcase)
        }
    end'
