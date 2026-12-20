#!/bin/bash
# Right-click menu for the volume module: pick output (speaker/headset) or mic.
pretty() {  # $1=name $2=description $3=kind(out|in)
  case "$1" in
    *pci-*) [ "$3" = out ] && echo "Laptop speakers" || echo "Laptop mic" ;;
    *) echo "$2" | sed -E 's/ (Analog Stereo|Mono|Digital Stereo.*|Multichannel.*)$//' ;;
  esac
}
icon() {    # $1=name $2=kind
  case "$1" in
    *usb*|*bluez*) [ "$2" = out ] && echo "󰋋" || echo "󰍬" ;;
    *)             [ "$2" = out ] && echo "󰓃" || echo "󰍬" ;;
  esac
}
def_sink=$(pactl get-default-sink); def_src=$(pactl get-default-source)
names=(); kinds=(); lines=()
while IFS='|' read -r n d; do
  names+=("$n"); kinds+=(out)
  mark=""; [ "$n" = "$def_sink" ] && mark="  ✓"
  lines+=("$(icon "$n" out)  Output: $(pretty "$n" "$d" out)$mark")
done < <(pactl -f json list sinks | jq -r '.[] | "\(.name)|\(.description)"')
while IFS='|' read -r n d; do
  names+=("$n"); kinds+=(in)
  mark=""; [ "$n" = "$def_src" ] && mark="  ✓"
  lines+=("$(icon "$n" in)  Input: $(pretty "$n" "$d" in)$mark")
done < <(pactl -f json list sources | jq -r '.[] | select((.name|endswith(".monitor"))|not) | "\(.name)|\(.description)"')
names+=(""); kinds+=(settings); lines+=("󰒓  Sound settings…")

i=$(printf '%s\n' "${lines[@]}" | rofi -dmenu -i -p "Audio" -no-custom -format i \
     -theme "$HOME/.config/rofi/main_without_icons.rasi" -theme-str "listview { lines: ${#lines[@]}; }")
[ -z "$i" ] && exit 0
case "${kinds[$i]}" in
  out) pactl set-default-sink "${names[$i]}"
       for s in $(pactl list short sink-inputs | cut -f1); do pactl move-sink-input "$s" "${names[$i]}"; done ;;
  in)  pactl set-default-source "${names[$i]}"
       for s in $(pactl list short source-outputs | cut -f1); do pactl move-source-output "$s" "${names[$i]}"; done ;;
  settings) pavucontrol & ;;
esac
