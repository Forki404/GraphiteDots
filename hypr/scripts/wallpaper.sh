#!/usr/bin/env bash

WALLPAPER_DIR="/home/mikhail/Изображения/Wallpapers"

mapfile -t wallpapers < <(
    find "$WALLPAPER_DIR" -type f \
        \( -iname '*.png' -o \
           -iname '*.jpg' -o \
           -iname '*.jpeg' -o \
           -iname '*.webp' -o \
           -iname '*.gif' \) \
        -printf '%P\n' | sort
)

if ((${#wallpapers[@]} == 0)); then
    notify-send "Wallpapers" "No wallpapers found"
    exit 1
fi

selected=$(printf '%s\n' "${wallpapers[@]}" |
    wofi --dmenu --prompt "Select wallpaper")

[[ -z "$selected" ]] && exit 0

awww img \
    --transition-type grow \
    --transition-duration 1.2 \
    "$WALLPAPER_DIR/$selected"
