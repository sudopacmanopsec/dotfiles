
#!/usr/bin/env bash

while true; do
    layout=$(mmsg get all-monitors | jq -r '
        .monitors[] | select(.active == true) | .layout_symbol
    ' | head -n1)

    case "$layout" in
        S) name="s"; tooltip="Scroller" ;;
        F) name="f"; tooltip="Floating" ;;
        DW) name="d"; tooltip="Dwindle" ;;
        T) name="t"; tooltip="Tile" ;;
        G) name="g"; tooltip="Grid" ;;
        M) name="m"; tooltip="Monocle" ;;
        K) name="k"; tooltip="Deck" ;;
        CT) name="ct"; tooltip="Center Tile" ;;
        RT) name="rt"; tooltip="Right Tile" ;;
        VS) name="vs"; tooltip="Vertical Scroller" ;;
        VT) name="vt"; tooltip="Vertical Tile" ;;
        VG) name="vg"; tooltip="Vertical Grid" ;;
        VK) name="vk"; tooltip="Vertical Deck" ;;
        VF) name="vf"; tooltip="Vertical Fair" ;;
        *) name="?"; tooltip="Unknown Layout" ;;
    esac

    jq -cn \
        --arg text "$name" \
        --arg tooltip "$tooltip" \
        '{text: $text, tooltip: $tooltip}'

    sleep 1
done
