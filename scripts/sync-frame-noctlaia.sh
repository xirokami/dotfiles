#!/usr/bin/env bash

CONFIG_FILE="$HOME/.config/frame-rust/settings.json"
MONITOR="DP-3" # <-- Укажите ваш выход монитора

sync_colors() {
  # Вытаскиваем путь до обоев (подходит для JSON и TOML вида key = "/path/..." или "key": "/path/...")
  WALL_PATH=$(grep -oP '"wallpaper_path"\s*:\s*"\K[^"]+' "$CONFIG_FILE" | head -n 1)
  if [ -z "$WALL_PATH" ] || [ ! -e "$WALL_PATH" ]; then
    return
  fi

  # Если путь указывает на папку со сценой/обоями, ищем в ней preview.*
  if [ -d "$WALL_PATH" ]; then
    IMG=$(find "$WALL_PATH" -maxdepth 1 -iname "preview.*" | head -n 1)
  # Если путь указывает на файл (например, scene.pkg или video.mp4), ищем preview.* рядом в той же папке
  else
    WALL_DIR=$(dirname "$WALL_PATH")
    IMG=$(find "$WALL_DIR" -maxdepth 1 -iname "preview.*" | head -n 1)
    # Если превью нет, но сам файл является картинкой — берем его
    if [ -z "$IMG" ] && [[ "$WALL_PATH" =~ \.(jpg|jpeg|png|webp)$ ]]; then
      IMG="$WALL_PATH"
    fi
  fi

  # Передаем картинку в Noctalia для генерации палитры
  if [ -n "$IMG" ] && [ -f "$IMG" ]; then
    noctalia msg wallpaper-set "$MONITOR" "$IMG"
    # Если у вас версия Noctalia на Quickshell, закомментируйте строку выше и раскомментируйте эту:
    # qs -c noctalia-shell ipc call wallpaper set "$IMG" "$MONITOR"
  fi
}

# Выполняем один раз при запуске скрипта
sync_colors

# Следим за перезаписью файла настроек (close_write и moved_to, т.к. программы часто сохраняют конфиг через временный файл)
inotifywait -m -e close_write -e moved_to "$(dirname "$CONFIG_FILE")" | while read -r dir events filename; do
  if [ "$filename" = "$(basename "$CONFIG_FILE")" ]; then
    sync_colors
  fi
done
