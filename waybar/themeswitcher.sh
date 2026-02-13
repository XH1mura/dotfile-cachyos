#!/bin/bash
THEMES_DIR="$HOME/.config/waybar/themes"
THEME_LINK="$HOME/.config/waybar/theme.css"

themes=($(ls $THEMES_DIR/*.css))
current_theme=$(readlink -f $THEME_LINK)

next_index=0
for i in "${!themes[@]}"; do
   if [[ "${themes[$i]}" == "$current_theme" ]]; then
       next_index=$(( (i + 1) % ${#themes[@]} ))
       break
   fi
done

ln -sf "${themes[$next_index]}" "$THEME_LINK"
pkill -USR2 waybar