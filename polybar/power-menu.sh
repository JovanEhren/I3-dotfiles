#!/bin/sh
# Right-click menu for the battery: pick a power mode.
cur=$(powerprofilesctl get 2>/dev/null)
mark() { [ "$cur" = "$1" ] && echo "  ✓" ; }
choice=$(printf '%s\n' \
  "󰌪  Power saver$(mark power-saver)" \
  "󰾅  Balanced$(mark balanced)" \
  "󰓅  Performance$(mark performance)" |
  rofi -dmenu -i -p "Power mode" -no-custom -theme "$HOME/.config/rofi/main_without_icons.rasi" -theme-str "listview { lines: 3; }")
case "$choice" in
  *"Power saver"*) powerprofilesctl set power-saver ;;
  *Balanced*)      powerprofilesctl set balanced ;;
  *Performance*)   powerprofilesctl set performance ;;
esac
