#!/usr/bin/env bash

#   Enter        copy the entry (paste it yourself with Ctrl+V)
#   Alt+Delete   remove the selected entry and keep the list open
#   First row    clear the whole history

clear_label="󰆴  Clear History"

# Image entries get a thumbnail. The cache lives in RAM and is gone at logout.
thumbs="${XDG_RUNTIME_DIR:-/tmp}/cliphist-thumbs"
mkdir -p "$thumbs"
# cliphist lists images as: 123<TAB>[[ binary data 2 MiB png 1920x1080 ]]
image_re='^([0-9]+)[[:space:]]+\[\[ binary data .* (png|jpe?g|webp|bmp) '

with_thumbs() {
    local line file
    while IFS= read -r line; do
        if [[ $line =~ $image_re ]]; then
            file="$thumbs/${BASH_REMATCH[1]}.${BASH_REMATCH[2]}"
            [ -e "$file" ] || printf '%s' "$line" | cliphist decode > "$file"
            printf '%s\0icon\x1f%s\n' "$line" "$file"
        else
            printf '%s\n' "$line"
        fi
    done
}

confirm_clear() {
    local answer
    answer="$(printf '%s\n' "No" "Yes, clear everything" | rofi -dmenu -i -p "Clear clipboard history?")"
    if [ "$answer" = "Yes, clear everything" ]; then
        cliphist wipe
        rm -rf "$thumbs"
        notify-send -a "Clipboard" -i edit-clear "Clipboard" "History cleared" 2>/dev/null || true
    fi
}

while true; do
    history="$(cliphist list)"

    if [ -z "$history" ]; then
        notify-send -a "Clipboard" -i edit-paste "Clipboard" "History is empty" 2>/dev/null || true
        exit 0
    fi

    choice="$({ printf '%s\n' "$clear_label"; printf '%s\n' "$history" | with_thumbs; } \
        | rofi -dmenu -i -show-icons -p "Clipboard" \
            -theme-str 'element-icon { size: 32px; }' \
            -kb-custom-1 "Alt+Delete")"
    code=$?

    case "$code" in
        0)
            if [ "$choice" = "$clear_label" ]; then
                confirm_clear
            else
                printf '%s' "$choice" | cliphist decode | wl-copy
            fi
            exit 0
            ;;
        10)
            # Alt+Delete: drop the entry, then show the list again
            [ "$choice" != "$clear_label" ] && printf '%s' "$choice" | cliphist delete
            ;;
        *)
            exit 0
            ;;
    esac
done
