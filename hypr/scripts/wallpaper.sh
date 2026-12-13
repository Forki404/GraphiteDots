#!/usr/bin/env bash

WALLPAPER_DIR="/home/mikhail/Изображения/Wallpapers"
THEME="$HOME/.config/rofi/wallpaper.rasi"

selected=$(
    while IFS= read -r -d '' file; do
        name="${file#"$WALLPAPER_DIR"/}"

        printf '%s\0icon\x1f%s\n' "$name" "$file"

    done < <(
        find "$WALLPAPER_DIR" -type f \
            \( -iname '*.png' \
            -o -iname '*.jpg' \
            -o -iname '*.jpeg' \
            -o -iname '*.webp' \) \
            -print0 | sort -z
    ) |
    rofi -dmenu \
        -i \
        -show-icons \
        -p "Wallpapers" \
        -theme "$THEME"
) || exit 0

[[ -z "$selected" ]] && exit 0

awww img \
    --transition-type grow \
    --transition-duration 1.2 \
    "$WALLPAPER_DIR/$selected"
