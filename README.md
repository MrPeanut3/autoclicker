# autoclicker

A small autoclicker for Wayland: a GTK window and a terminal command. A side project of my
[dotfiles](https://github.com/MrPeanut3/dotfiles).

> [!WARNING]
> **This project is AI-made.** The code and docs were written by an AI (Claude, through Claude Code) at the
> direction of the repo's owner. It has had no independent code review. Use it at your own risk, and check the
> rules of a game or service before using an autoclicker there.

## Needs

- [ydotool](https://github.com/ReimuNotMoe/ydotool) 1.x with its daemon running
- For the window: Python, PyGObject, GTK 4, libadwaita
- For the F8 hotkey: Hyprland with a Lua config

On Arch:

```bash
sudo pacman -S --needed ydotool python-gobject gtk4 libadwaita libnotify
systemctl --user enable --now ydotool
```

## Install

```bash
git clone https://github.com/MrPeanut3/autoclicker ~/autoclicker
~/autoclicker/install.sh
```

## Use

**Window:** run `autoclick-gui` or open *Autoclicker* from your launcher. Pick the speed (1 to 100 clicks per
second) and the button, press Start, and move the mouse to the target within 3 seconds. While the window is open,
F8 starts and stops clicking from anywhere (Hyprland only). The F8 bind is removed when you close it.

**Terminal:** run it once to start and again to stop.

```bash
autoclick              # 20 left clicks per second
autoclick 50 right     # 50 right clicks per second
```

## Licence

[MIT](LICENSE)
