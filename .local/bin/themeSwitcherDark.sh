#!/bin/bash

gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark' && gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
dconf write /org/gnome/shell/extensions/search-light/background-color "(0.26666668057441711, 0.26666668057441711, 0.26666668057441711, 1.0)"
# cp /home/bvgross/.config/kitty/kitty.conf.dark /home/bvgross/.config/kitty/kitty.conf
# cp /home/bvgross/.config/waybar/style.css.dark /home/bvgross/.config/waybar/style.css
cp /home/bvgross/.config/dunst/dunstrc.dark /home/bvgross/.config/dunst/dunstrc
cp /home/bvgross/.config/nvim/lua/plugins/astrocore.lua.dark /home/bvgross/.config/nvim/lua/plugins/astrocore.lua
cp /home/bvgross/.config/nvim/lua/plugins/astroui.lua.dark /home/bvgross/.config/nvim/lua/plugins/astroui.lua
cp /home/bvgross/.config/tmux/.tmux.conf.dark /home/bvgross/.tmux.conf
cp /home/bvgross/.config/bat/config.dark /home/bvgross/.config/bat/config
kitty +kitten themes --reload-in=all "Gruvbox Dark Hard"
# swaybg -i /home/bvgross/Pictures/Wallpapers/ArnoldBocklinDieToteninsel1.jpg &

if [[ "$XDG_CURRENT_DESKTOP" == "Hyprland" ]]; then
  cp /home/bvgross/.config/rofi/config.rasi.dark /home/bvgross/.config/rofi/config.rasi
  hyprctl hyprpaper unload all
  hyprctl hyprpaper preload "/home/bvgross/Pictures/Wallpapers/dark.png"
  hyprctl hyprpaper preload "/home/bvgross/Pictures/Wallpapers/dark2.png"
  hyprctl hyprpaper wallpaper "DP-1, /home/bvgross/Pictures/Wallpapers/dark.png"
  hyprctl hyprpaper wallpaper "HDMI-A-1, /home/bvgross/Pictures/Wallpapers/dark2.png"
  pidof dunst && killall dunst
  dunst &
fi

if tmux ls &>/dev/null; then
  tmux source-file ~/.tmux.conf
fi

