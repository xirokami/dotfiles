#!/bin/bash

FILE_PATH="/home/xiro/.config/umbriel/layout.toml"

# Проверяем, есть ли в файле строка "floating"
if grep -q 'mode = "stacking"' "$FILE_PATH"; then
  # Если есть, меняем floating на scrolling
  sed -i 's/mode = "stacking"/mode = "scrolling"/g' "$FILE_PATH"
else
  # Если нет, меняем scrolling на floating
  sed -i 's/mode = "scrolling"/mode = "stacking"/g' "$FILE_PATH"
fi
