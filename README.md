# dotfiles

Personal Wayland desktop configuration themed with [Lume](https://github.com/danfry1/lume).

This repository contains my MangoWM setup and supporting desktop configurations. It is tailored to my machines, so review the application commands, monitor settings, file paths and dependencies before using it.

## Repository layout

| Directory | Contents |
| --- | --- |
| `mango/` | MangoWM configuration, keybindings and autostart |
| `waybar/` | Waybar configuration, styling and scripts |
| `mako/` | Notification daemon configuration |
| `rofi/` | Rofi launcher theme and wallpaper script |
| `firefox/` | Firefox theme customisation files |

The terminal and editor configurations are maintained in separate repositories.

## Install

Clone the repository and run the installer:

```sh
git clone https://github.com/sudopacmanopsec/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer copies the `mango/`, `mako/`, `rofi/` and `waybar/` directories into `${XDG_CONFIG_HOME:-~/.config}`. Existing destination directories are backed up with a timestamp suffix before the files are copied.

The Firefox files are not installed automatically. Apply them manually to the appropriate browser profile.

## Before using

These configurations are personal rather than a universal setup. Review the following:

- **Applications:** Install the applications launched by the Mango keybindings, Waybar modules and autostart entries. Change commands to match your setup.
- **Monitors and sensors:** Update the monitor names, resolutions, refresh rates and positions in `mango/config.conf`. The Waybar temperature module also uses a machine-specific hwmon path.
- **Autostart and wallpaper:** Review `mango/autostart.conf` and replace the wallpaper path with one that exists on your system.
- **External screenshot helper:** The Mango keybindings call `~/.local/bin/screenshot`, which is not included in this repository.
- **Waybar scripts:** The installer marks scripts in `waybar/scripts/` executable. Their external command dependencies are listed below.
- **Fonts and icons:** The styles reference JetBrainsMono Nerd Font Propo, Iosevka Nerd Font Propo and the Papirus icon theme. MangoWM also specifies the Bibata-Modern-Classic cursor theme.
- **Firefox:** The files in `firefox/` are not copied by the installer. Back up your browser profile before applying them.

## Dependencies

Install the components you use; some are only needed for particular keybindings, modules or scripts.

**Desktop components**
- MangoWM
- Waybar
- Mako
- Rofi

**Applications and utilities referenced by the configs**
- `alacritty` — MangoWM terminal keybinding
- `foot` — terminal launched by Waybar actions
- `librewolf` — browser keybinding
- `thunar` — file-manager keybinding
- `cliphist` and `wl-clipboard` — clipboard history and `wl-copy`/`wl-paste`
- `rofimoji` — emoji selector
- `swaybg` — wallpaper
- `playerctl` — Waybar media controls
- `jq` — Waybar tag scripts
- `pavucontrol`, `pactl` and `wpctl` — audio controls
- `btop` — system monitor opened from Waybar
- `nmtui` — network manager interface opened from Waybar
- `notify-send` — notifications used by the wallpaper script
- `mmsg` — MangoWM IPC commands used by Waybar scripts

The screenshot helper invoked by the keybindings is external and must be supplied separately if you want those bindings to work.

**Fonts, icons and cursor**
- JetBrainsMono Nerd Font Propo
- Iosevka Nerd Font Propo
- Papirus icon theme
- Bibata-Modern-Classic cursor theme

Some commands, such as `pkill`, `ls`, `grep`, `sed`, `tr` and `sleep`, are standard system utilities rather than project-specific dependencies. Package names may differ between distributions.

## Useful checks

Run these individually to check the relevant components:

```sh
waybar
rofi -show drun
notify-send "Test" "Mako is working"
fc-list | grep -iE 'nerd|iosevka|jetbrains'
```
