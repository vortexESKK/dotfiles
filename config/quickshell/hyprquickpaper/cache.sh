#!/usr/bin/env bash
set -euo pipefail

CONFIG="$1/config.json"
wallpaper_path="$(jq -r '.wallpaper_path' "$CONFIG" | envsubst)"
cache_path="$(jq -r '.cache_path' "$CONFIG" | envsubst)"
wallpaper_path="${wallpaper_path%/}"
cache_path="${cache_path%/}"

mkdir -p "$cache_path"

exec 9>"$cache_path/.cache.lock"
flock 9

if [[ "${FORCE_CACHE:-0}" == "1" ]]; then
    find "$cache_path" -type f -name '*.jpg' -delete
fi

find "$wallpaper_path" -type f \( \
    -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
    -o -iname '*.webp' -o -iname '*.bmp' \
    -o -iname '*.gif' -o -iname '*.mp4' \
    -o -iname '*.webm' -o -iname '*.mkv' \
    -o -iname '*.mov' -o -iname '*.avi' \
\) -print0 |
while IFS= read -r -d '' input_file; do
    relative="${input_file#"$wallpaper_path"/}"
    output_file="$cache_path/$relative.jpg"

    [[ -s "$output_file" ]] && continue

    mkdir -p "$(dirname "$output_file")"
    temp_file="${output_file}.tmp.jpg"
    extension="${input_file##*.}"
    extension="${extension,,}"

    echo "Gerando miniatura: $relative"

    case "$extension" in
        jpg|jpeg|png|webp|bmp)
            magick "$input_file" \
                -thumbnail '1000x1000>' \
                -background black -alpha remove -alpha off \
                -strip "$temp_file" 2>/dev/null || true
            ;;
        gif|mp4|webm|mkv|mov|avi)
            ffmpeg -y -hide_banner -loglevel error \
                -ss 1 -i "$input_file" \
                -frames:v 1 \
                -vf "scale=1000:1000:force_original_aspect_ratio=decrease" \
                -q:v 3 "$temp_file" 2>/dev/null ||
            ffmpeg -y -hide_banner -loglevel error \
                -i "$input_file" \
                -frames:v 1 \
                -vf "scale=1000:1000:force_original_aspect_ratio=decrease" \
                -q:v 3 "$temp_file" 2>/dev/null || true
            ;;
    esac

    if [[ -s "$temp_file" ]]; then
        mv "$temp_file" "$output_file"
    else
        rm -f "$temp_file"
        echo "Falha na miniatura: $relative"
    fi
done

echo "Cache de wallpapers concluído."
