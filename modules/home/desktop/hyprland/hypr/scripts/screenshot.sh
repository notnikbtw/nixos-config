#!/usr/bin/env bash

set -u

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

grimblast --freeze copysave area "$file" >/dev/null || exit 0

action=$(notify-send -a Screenshot -i "$file" -t 10000 \
    -A default=Edit \
    "Screenshot" "Copied and saved. Click to edit.")

if [ "$action" = "default" ]; then
    # Satty's settings (save folder, scrolling) are in satty.nix
    mkdir -p "$dir/Edited"
    satty --filename "$file"
fi
