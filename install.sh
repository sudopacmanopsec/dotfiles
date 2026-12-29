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
if [ -d "$CONFIG/waybar/scripts" ]; then
    for script in "$CONFIG/waybar/scripts/"*; do
        [ -f "$script" ] || continue
        chmod +x "$script"
    done
fi

# Ensure Dunst scripts are executable.
if [ -f "$CONFIG/dunst/firefox-music.sh" ]; then
    chmod +x "$CONFIG/dunst/firefox-music.sh"
fi

echo
echo "Done."
echo "Restart Waybar and reload MangoWM if necessary."
