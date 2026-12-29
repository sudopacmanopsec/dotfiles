#!/usr/bin/env bash

playerctl -p firefox --follow metadata --format '{{title}}|{{artist}}|{{mpris:artUrl}}' | while IFS='|' read -r title artist art; do
    [ -z "$title" ] && continue

    icon="${art#file://}"
    status=$(playerctl -p firefox status 2>/dev/null)
    loop=$(playerctl -p firefox loop 2>/dev/null || echo "None")

    (
        action=$(notify-send -a "FirefoxMusic" \
            -i "${icon:-firefox}" \
            -h string:x-dunst-stack-tag:firefox-music \
            --action="toggle=⏯ Play / Pause" \
            --action="next=⏭ Skip Track" \
            --action="repeat=🔁 Toggle Repeat ($loop)" \
            "$title" "${artist:-Firefox} • $status")

        case "$action" in
            toggle)
                playerctl -p firefox play-pause
                ;;
            next)
                playerctl -p firefox next
                ;;
            repeat)
                if [ "$loop" = "Track" ]; then
                    playerctl -p firefox loop None
                else
                    playerctl -p firefox loop Track
                fi
                ;;
        esac
    ) &
done
