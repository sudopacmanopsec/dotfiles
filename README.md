# dotfiles

Personal Wayland desktop configuration, currently themed with [Lume](https://github.com/danfry1/lume).

This repository contains my MangoWM setup and supporting desktop configs. It is primarily configured around my own machines, so expect to adjust paths, applications, monitor settings and dependencies before using it.

## Screenshots

### MangoWM

![Waybar](screenshots/bar.png)

![MangoWM desktop](screenshots/full.png)

### Sway

![Sway desktop](screenshots/sway.png)

![Swaybar](screenshots/swaybar.png)

### Other components

![Mako](screenshots/mako.png)

<img src="screenshots/rofi.png" alt="Rofi" height="300">

## Repository layout

| Directory | Contents |
| --- | --- |
| `mango/` | MangoWM configuration, keybindings and autostart |
| `waybar/` | Waybar configuration, styling and scripts |
| `mako/` | Notification daemon configuration |
| `rofi/` | Rofi launcher theme and scripts |
| `firefox/` | Browser theme/customisation files |
| `screenshots/` | Desktop screenshots |

The terminal, editor and other application configurations live in their own repositories.

## Install

Clone the repository and run the installer:

```sh
git clone https://github.com/sudopacmanopsec/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer copies the `waybar/`, `mako/`, `mango/` and `rofi/` directories into `${XDG_CONFIG_HOME:-~/.config}`. Existing destination directories are backed up with a timestamp suffix before files are copied.

It also installs optional scripts from `bin/` and the `keyview` overlay when those paths exist in the repository. It does not install the Firefox files; apply those manually to the appropriate browser profile.

## Before using

These configs are personal rather than a universal setup. Check the following before relying on them:

- **Applications:** Install the programs launched by the Mango keybindings and autostart entries. Change commands to match the applications you use.
- **Monitor configuration:** Review monitor names, resolutions, refresh rates, positions and layout rules in `mango/config.conf`.
- **Autostart:** Review every command in `mango/autostart.conf`. Remove or change anything you do not use.
- **File paths:** Replace machine-specific paths, including wallpaper paths, with paths that exist on your system.
- **Waybar scripts:** Check the scripts and their dependencies. The installer marks scripts in `~/.config/waybar/scripts` executable.
- **Fonts and icons:** Install the font families and icon fonts referenced by the Waybar and Rofi stylesheets, or change the configured names to match your system.
- **Hardware-specific environment variables:** Keep only settings appropriate for your graphics driver and compositor. NVIDIA-specific variables are not required on an AMD-only system.
- **Firefox:** The files in `firefox/` are not copied by the installer. Back up your browser profile before applying browser customisations.

## Dependencies

The exact requirements depend on which parts of the repository you use. Common components include:

- MangoWM or Sway, depending on the session
- Waybar
- Mako
- Rofi
- The applications referenced by your keybindings and autostart
- The utilities referenced by Waybar modules and scripts (for example, media, audio, clipboard and screenshot tools)
- The fonts and icon fonts referenced by the stylesheets

Check the config files and scripts for the commands they call; install the corresponding packages for your distribution.

## Useful checks

```sh
waybar
rofi -show drun
notify-send "Test" "Mako is working"
fc-list | grep -iE 'nerd|iosevka|jetbrains'
```

Run these individually to check the relevant components.