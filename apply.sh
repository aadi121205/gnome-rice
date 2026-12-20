#!/bin/sh
# Apply the look. Install the extensions in the README first. Overwrites those settings.
set -eu
cd "$(dirname "$0")"
dest="$HOME/.local/share/gnome-shell/extensions"
mkdir -p "$dest"
cp -r extensions/* "$dest/"
for f in settings/*.ini; do
    name=$(basename "$f" .ini)
    case $name in
        interface) path=/org/gnome/desktop/interface/ ;;
        *) path=/org/gnome/shell/extensions/$name/ ;;
    esac
    dconf load "$path" < "$f"
done
echo "Log out and back in, then enable maximize-gaps@local and disable-unredirect@local."
