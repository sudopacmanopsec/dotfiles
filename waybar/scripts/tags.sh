#!/bin/sh
# Waybar tags module for mangowm: ONE module draws all tags so they never desync.
# Highlights ALL active tags (works with comboview!), urgent tags, and occupied tags.

exec 2>/dev/null
MON=${WAYBAR_OUTPUT_NAME:-${TAG_MONITOR:-DP-2}}
PARENT=$PPID
last=""

alive() { kill -0 "$PARENT" 2>/dev/null; }

render() {
  alive || exit 0
  out=$(mmsg get all-tags | jq -c --arg m "$MON" '
    ((.all_tags | (map(select(.monitor == $m)) | .[0]) // .[0]).tags) as $t
    | {
        text: ($t | map(
            if .is_urgent then
              "<span background=\"#43242b\" foreground=\"#c4746e\" underline=\"single\" underline_color=\"#c4746e\">  \(.index)  </span>"
            elif .is_active then
              "<span background=\"#282727\" foreground=\"#c5c9c5\" underline=\"single\" underline_color=\"#8ba4b0\">  \(.index)  </span>"
            elif .client_count > 0 then
              "<span foreground=\"#a6a69c\" underline=\"single\" underline_color=\"#737c73\">  \(.index)  </span>"
            else
              "<span foreground=\"#625e5a\">  \(.index)  </span>"
            end
          ) | join("<span foreground=\"#393836\">│</span>")),
        tooltip: ($t | map("\(.index): \(.client_count) window(s)") | join("\n")),
        class: "tags"
      }')
  [ -z "$out" ] && return
  if [ "$out" != "$last" ]; then
    last=$out
    printf '%s\n' "$out" || exit 0
  fi
}

render
while :; do
  alive || exit 0
  mmsg watch all-tags | while IFS= read -r _; do render; done
  sleep 1
  render
done

