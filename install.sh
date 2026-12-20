#!/usr/bin/env bash
# Links this repo into $HOME. Anything already in the way is moved to
# ~/.cache/dotfiles-backup/<time>/ first, so nothing is lost.
#   ./install.sh       do it
#   ./install.sh -n    only show what would happen
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
REPO=$PWD
DRY=0; [ "${1:-}" = "-n" ] && DRY=1
BACKUP="$HOME/.cache/dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

run() { if [ $DRY = 1 ]; then echo "  would: $*"; else "$@"; fi; }

# move whatever is at $1 out of the way (unless it already points into the repo)
clear_target() {
    local dst=$1
    [ -L "$dst" ] && [[ "$(readlink -f "$dst")" == "$REPO"/* ]] && { run rm "$dst"; return; }
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        run mkdir -p "$BACKUP/$(dirname "${dst#$HOME/}")"
        run mv "$dst" "$BACKUP/${dst#$HOME/}"
        echo "  backed up $dst"
    fi
}

link() {  # link repo path $1 to $HOME path $2
    clear_target "$2"
    run mkdir -p "$(dirname "$2")"
    run ln -s "$REPO/$1" "$2"
    echo "linked  ~/${2#$HOME/}"
}

copy() {  # copy repo file $1 to $2, fixing /home/yui -> your $HOME
    clear_target "$2"
    run mkdir -p "$(dirname "$2")"
    if [ $DRY = 1 ]; then echo "  would: copy $1"; else
        sed "s#/home/yui#$HOME#g" "$REPO/$1" > "$2"
        chmod --reference="$REPO/$1" "$2"
    fi
    echo "copied  ~/${2#$HOME/}"
}

# apps: each folder -> ~/.config/<name>
for d in i3 polybar rofi picom dunst kitty btop fastfetch; do
    link "$d" "$HOME/.config/$d"
done

# theme
for d in gtk-4.0 qt6ct fontconfig; do
    link "theme/$d" "$HOME/.config/$d"
done
link theme/gtk-3.0/settings.ini "$HOME/.config/gtk-3.0/settings.ini"
for f in theme/color-schemes/*; do   # copied: the wallpaper script rewrites it
    copy "$f" "$HOME/.local/share/color-schemes/${f##*/}"
done

# wallpaper, notification icons, scripts
link wallpaper "$HOME/.local/share/wallpaper"
link icons     "$HOME/.local/share/keyitdev/icons"
for f in scripts/*; do link "$f" "$HOME/.local/bin/${f##*/}"; done

[ $DRY = 1 ] && exit 0

# qt6ct needs an absolute path to its colour file
[ "$HOME" != /home/yui ] && sed -i "s#/home/yui#$HOME#g" theme/qt6ct/qt6ct.conf

[ -d "$BACKUP" ] && echo "old files are in $BACKUP"
echo "done. log out and back in (or Win+Shift+R to reload i3)."
