#!/bin/bash
# layout="/home/xiro/.config/umbriel/cfg/layout.toml"
#
# if grep -q 'mode = "stacking"' "$layout"; then
#   #stacking -> scrolling
#   sed -i 's/mode = "stacking"/mode = "scrolling"/g' "$layout"
#   sed -i 's|files = \["./keybinds_stacking.toml"\]|files = ["./keybinds_scrolling.toml"]|g' "$layout"
#   noctalia msg dock-hide
#   noctalia msg bar-hide bar_stacking
#   noctalia msg bar-show bar_scrolling
# else
#   #scrolling -> stacking
#   sed -i 's/mode = "scrolling"/mode = "stacking"/g' "$layout"
#   sed -i 's|files = \["./keybinds_scrolling.toml"\]|files = ["./keybinds_stacking.toml"]|g' "$layout"
#   # sed -i 's/files = ["./keybinds_scrolling.toml"]/files = ["./keybinds_stacking.toml"]/g' "$layout"
#   # noctalia msg dock-show
#   noctalia msg bar-hide bar_scrolling
#   noctalia msg bar-show bar_stacking
# fi
layout="/home/xiro/.config/umbriel/cfg/layout.toml"

set_scrolling() {
  sed -i 's/mode = "stacking"/mode = "scrolling"/g' "$layout"
  sed -i 's|files = \["./keybinds_stacking.toml"\]|files = ["./keybinds_scrolling.toml"]|g' "$layout"
  # noctalia msg dock-hide
  noctalia msg bar-hide bar_stacking
  noctalia msg bar-show bar_scrolling
}

set_stacking() {
  sed -i 's/mode = "scrolling"/mode = "stacking"/g' "$layout"
  sed -i 's|files = \["./keybinds_scrolling.toml"\]|files = ["./keybinds_stacking.toml"]|g' "$layout"
  # noctalia msg dock-show
  noctalia msg bar-hide bar_scrolling
  noctalia msg bar-show bar_stacking
}

case "$1" in
scrolling)
  set_scrolling
  ;;
stacking)
  set_stacking
  ;;
"")
  # Поведение по умолчанию (если скрипт запущен без аргументов)
  if grep -q 'mode = "stacking"' "$layout"; then
    set_scrolling
  else
    set_stacking
  fi
  ;;
*)
  echo "Неизвестный аргумент: $1. Используйте: $0 [scrolling|stacking]" >&2
  exit 1
  ;;
esac
