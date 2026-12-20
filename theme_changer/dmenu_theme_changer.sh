#!/bin/bash

theme_changer_path="$HOME/.config/theme_changer"
theme=$(printf "wallpaper\n" | dmenu -i -p "Select theme:")


if [ -z "$theme" ]; then
  echo "aborted"
  exit 0
elif [ "$theme" = "wallpaper" ]; then
  matugen image "$theme_changer_path"/current_wallpaper
  cp $HOME/.config/matugen/output/kitty.conf $HOME/.config/kitty/colors.conf
  cp $HOME/.config/matugen/output/waybar.css $HOME/.config/waybar/colors.css
  export dmenu_colors_source="$HOME/.config/matugen/output/dmenu.sh"
  # todo niri
else
  cp "$theme_changer_path"/themes/"$theme"/kitty.conf $HOME/.config/kitty/colors.conf
  cp "$theme_changer_path"/themes/"$theme"/waybar.css $HOME/.config/waybar/colors.css
  export dmenu_colors_source="$theme_changer_path"/themes/"$theme"/dmenu.sh
  # todo niri
fi

echo "done"
