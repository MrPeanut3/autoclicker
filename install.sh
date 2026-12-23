#!/usr/bin/env bash
# Link the autoclicker into ~/.local/bin and add it to the app launcher. Run again after moving the folder.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$HOME/.local/bin" "$apps"
ln -sf "$here/autoclick" "$here/autoclick-gui" "$HOME/.local/bin/"
# launchers don't always have ~/.local/bin on PATH, so write the full path
sed "s|^Exec=.*|Exec=$HOME/.local/bin/autoclick-gui|" "$here/autoclicker.desktop" > "$apps/autoclicker.desktop"
echo "Installed. Run autoclick-gui, or autoclick [clicks-per-second] [left|right|middle]."
