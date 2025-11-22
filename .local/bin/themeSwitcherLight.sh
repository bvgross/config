#!/bin/bash

gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3' && gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
dconf write /org/gnome/shell/extensions/search-light/background-color "(0.99, 0.99, 0.99, 1.0)"
# cp /home/bvgross/.config/kitty/kitty.conf.light /home/bvgross/.config/kitty/kitty.conf
# cp /home/bvgross/.config/waybar/style.css.light /home/bvgross/.config/waybar/style.css
cp /home/bvgross/.config/dunst/dunstrc.light /home/bvgross/.config/dunst/dunstrc
cp /home/bvgross/.config/nvim/lua/plugins/astrocore.lua.light /home/bvgross/.config/nvim/lua/plugins/astrocore.lua
cp /home/bvgross/.config/nvim/lua/plugins/astroui.lua.light /home/bvgross/.config/nvim/lua/plugins/astroui.lua
cp /home/bvgross/.config/tmux/.tmux.conf.light /home/bvgross/.tmux.conf
cp /home/bvgross/.config/bat/config.light /home/bvgross/.config/bat/config
kitty +kitten themes --reload-in=all "claro"
# swaybg -i /home/bvgross/Pictures/Wallpapers/ArnoldBocklinDieToteninsel2.jpg &

if [[ "$XDG_CURRENT_DESKTOP" == "Hyprland" ]]; then
  cp /home/bvgross/.config/rofi/config.rasi.light /home/bvgross/.config/rofi/config.rasi
  hyprctl hyprpaper unload all
  hyprctl hyprpaper preload "/home/bvgross/Pictures/Wallpapers/light.png"
  hyprctl hyprpaper preload "/home/bvgross/Pictures/Wallpapers/light2.png"
  hyprctl hyprpaper wallpaper "DP-1, /home/bvgross/Pictures/Wallpapers/light.png"
  hyprctl hyprpaper wallpaper "HDMI-A-1, /home/bvgross/Pictures/Wallpapers/light2.png"
  pidof dunst && killall dunst
  dunst &
fi

if tmux ls &>/dev/null; then
  tmux source-file ~/.tmux.conf
fi
