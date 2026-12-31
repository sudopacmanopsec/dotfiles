#!/bin/sh
# Install dotfiles into ~/.config.
# Existing config directories are backed up before installation.
# POSIX-compatible (GNU and BSD userlands).

set -e

REPO="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP=$(date +%Y%m%d-%H%M%S)

mkdir -p "$CONFIG"

for name in waybar dunst mango rofi; do
    src="$REPO/$name"
    dest="$CONFIG/$name"

    [ -d "$src" ] || {
        echo "skip $name (not in repo)"
        continue
    }

    if [ -d "$dest" ]; then
        backup="$dest.bak.$STAMP"
        cp -R "$dest" "$backup"
        echo "backed up $name -> $backup"
    fi

    mkdir -p "$dest"
    cp -R "$src/." "$dest/"
    echo "installed $name -> $dest"
done

# Ensure Waybar scripts are executable.
# Ensure the Waybar music script is executable.
if [ -f "$CONFIG/waybar/music.sh" ]; then
    chmod +x "$CONFIG/waybar/music.sh"
fi

if [ -f "$CONFIG/waybar/layout.sh" ]; then
    chmod +x "$CONFIG/waybar/layout.sh"
fi

# Ensure Dunst scripts are executable.
if [ -f "$CONFIG/dunst/firefox-music.sh" ]; then
    chmod +x "$CONFIG/dunst/firefox-music.sh"
fi

echo
echo "Done."
echo "Restart Waybar and reload MangoWM if necessary."
