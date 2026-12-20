#!/bin/sh
# Polybar power-mode module (Keyitdev colours).
#   no args : print the mode now, then again every time it changes
#   --next  : cycle saver -> balanced -> performance
show() {
  case "$(powerprofilesctl get 2>/dev/null)" in
    power-saver) echo "%{F#999f63}󰌪%{F-} Saver" ;;
    balanced)    echo "%{F#6c90a8}󰾅%{F-} Balanced" ;;
    performance) echo "%{F#cb5760}󰓅%{F-} Performance" ;;
    *)           echo "󰂑 n/a" ;;
  esac
}
if [ "$1" = "--next" ]; then
  case "$(powerprofilesctl get)" in
    power-saver) powerprofilesctl set balanced ;;
    balanced)    powerprofilesctl set performance ;;
    *)           powerprofilesctl set power-saver ;;
  esac
  exit 0
fi
show
gdbus monitor --system --dest org.freedesktop.UPower.PowerProfiles --object-path /org/freedesktop/UPower/PowerProfiles 2>/dev/null |
while read -r line; do
  case "$line" in *ActiveProfile*) show ;; esac
done
