#!/bin/bash

theme_changer_path="$HOME/.config/theme_changer"
theme=$(printf "wallpaper\ncatppuccin-macchiato\n" | dmenu_custom dmenu-wl -i -p "Select theme:")


if [ -z "$theme" ]; then
  echo "aborted"
  exit 0
elif [ "$theme" = "wallpaper" ]; then
  matugen image $(cat "$theme_changer_path"/current_wallpaper)
  cp $HOME/.config/matugen/output/kitty.conf $HOME/.config/kitty/colors.conf
  cp $HOME/.config/matugen/output/waybar.css $HOME/.config/waybar/colors.css
  pkill waybar
  nohup waybar > /dev/null 2>&1 &
  cp $HOME/.config/matugen/output/dmenu.sh "$theme_changer_path"/dmenu/dmenu.sh
  cp $HOME/.config/matugen/output/niri.kdl $HOME/.config/niri/colors.kdl
  cp $HOME/.config/matugen/output/dunstrc $HOME/.config/dunst/dunstrc
else
  cp "$theme_changer_path"/themes/"$theme"/kitty.conf $HOME/.config/kitty/colors.conf
  cp "$theme_changer_path"/themes/"$theme"/waybar.css $HOME/.config/waybar/colors.css
  pkill waybar
  nohup waybar > /dev/null 2>&1 & 
  cp "$theme_changer_path"/themes/"$theme"/dmenu.sh "$theme_changer_path"/dmenu/dmenu.sh
  cp "$theme_changer_path"/themes/"$theme"/niri.kdl $HOME/.config/niri/colors.kdl
  cp "$theme_changer_path"/themes/"$theme"/dunstrc $HOME/.config/dunst/dunstrc
fi

echo "$theme" > "$theme_changer_path"/current_theme

echo "done"
