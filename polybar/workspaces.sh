#!/bin/bash
# Always show workspaces 1–5 (Chinese numerals); show 6+ only while they exist.
# Colours match the Keyitdev theme.
WP_C1="#e0def4"; WP_DIM="#908caa"
[ -r ~/.local/share/wallpaper/colors.zsh ] && . ~/.local/share/wallpaper/colors.zsh
GREEN="$WP_C1"; RED="#eb6f92"; FG="$WP_DIM"; DIM="#504d62"
roman=("" "I" "II" "III" "IV" "V" "VI" "VII" "VIII" "IX" "X")

render() {
  local data out="" num foc urg label col
  data=$(i3-msg -t get_workspaces | jq -r '.[] | "\(.num) \(.focused) \(.urgent)"')
  declare -A F U E
  while read -r num foc urg; do
    [ -z "$num" ] && continue
    E[$num]=1; F[$num]=$foc; U[$num]=$urg
  done <<< "$data"
  nums=$( { printf "%s\n" 1 2 3 4 5; printf '%s\n' "${!E[@]}"; } | sort -n | uniq)
  for num in $nums; do
    [ "$num" -lt 1 ] && continue
    label=${roman[$num]:-$num}
    if [ "${F[$num]}" = "true" ]; then
      out+="%{A1:i3-msg -q workspace number $num:}%{F$GREEN}%{u$GREEN}%{+u} $label %{-u}%{F-}%{A}"
    elif [ "${U[$num]}" = "true" ]; then
      out+="%{A1:i3-msg -q workspace number $num:}%{F$RED} $label %{F-}%{A}"
    elif [ -n "${E[$num]}" ]; then
      out+="%{A1:i3-msg -q workspace number $num:}%{F$FG} $label %{F-}%{A}"
    else
      out+="%{A1:i3-msg -q workspace number $num:}%{F$DIM} $label %{F-}%{A}"
    fi
  done
  echo "$out"
}

render
i3-msg -t subscribe -m '["workspace"]' | while read -r _; do render; done
