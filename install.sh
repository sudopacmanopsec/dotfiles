#!/bin/sh
<<<<<<< Updated upstream
# Install dotfiles from this repository into ~/.config.
# Existing config directories are backed up before installation.
# Portable across GNU and BSD userlands.
=======
# Install dotfiles into ~/.config.
# Existing config directories are backed up before installation.
# POSIX-compatible (GNU and BSD userlands).
>>>>>>> Stashed changes

set -e

REPO="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP=$(date +%Y%m%d-%H%M%S)

mkdir -p "$CONFIG"

for name in waybar mako mango rofi; do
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

<<<<<<< Updated upstream
# Optional helper scripts.
if [ -d "$REPO/bin" ]; then
    mkdir -p "$BINDIR"
    for f in "$REPO"/bin/*; do
        [ -f "$f" ] || continue
        cp "$f" "$BINDIR/"
        chmod +x "$BINDIR/$(basename "$f")"
        echo "installed $(basename "$f") -> $BINDIR"
    done
fi

# Optional keyview overlay.
if [ -f "$REPO/keyview/keyview" ]; then
    mkdir -p "$BINDIR"
    cp "$REPO/keyview/keyview" "$BINDIR/keyview"
    chmod +x "$BINDIR/keyview"
    echo "installed keyview -> $BINDIR"
    echo "  needs gtk4-layer-shell and your user in the 'input' group"
fi

# Ensure Waybar scripts are executable.
if [ -d "$CONFIG/waybar/scripts" ]; then
    for script in "$CONFIG/waybar/scripts/"*; do
        [ -f "$script" ] || continue
        chmod +x "$script"
    done
fi

echo
echo "Done. Make sure ~/.local/bin is in your PATH, then restart Waybar and reload MangoWM."
=======
# Ensure Waybar scripts are executable.
if [ -d "$CONFIG/waybar/scripts" ]; then
    for script in "$CONFIG/waybar/scripts/"*; do
        [ -f "$script" ] || continue
        chmod +x "$script"
    done
fi

echo
echo "Done."
echo "Restart Waybar and reload MangoWM if necessary."
>>>>>>> Stashed changes
