#!/bin/bash
layout="/home/xiro/.config/umbriel/layout.toml"

if grep -q 'mode = "stacking"' "$layout"; then
  #stacking -> scrolling
  sed -i 's/mode = "stacking"/mode = "scrolling"/g' "$layout"
  noctalia msg dock-hide
  noctalia msg bar-hide bar_stacking
  noctalia msg bar-show bar_scrolling
else
  #scrolling -> stacking
  sed -i 's/mode = "scrolling"/mode = "stacking"/g' "$layout"
  noctalia msg dock-show
  noctalia msg bar-hide bar_scrolling
  noctalia msg bar-show bar_stacking
fi
