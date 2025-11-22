#!/bin/bash

# Function to check if it's between 06:00 and 17:00
function is_between_0530_and_1630() {
    current_time=$(date +"%H%M")
    if [ "$current_time" -ge "0530" ] && [ "$current_time" -lt "1630" ]; then
        return 0
    else
        return 1
    fi
}

# Get the current GTK theme using gsettings
current_theme=$(gsettings get org.gnome.desktop.interface gtk-theme)

# Remove surrounding single quotes from the theme name
current_theme=$(sed -e "s/^'//" -e "s/'$//" <<<"$current_theme")

# Check if the theme is not "Adwaita" and it's between 06:00 and 17:00
if [ "$current_theme" == "Adwaita" ] && is_between_0530_and_1630; then
    /home/bvgross/.local/bin/themeSwitcherLight.sh
    echo "Theme is already correct!"
elif [ "$current_theme" != "Adwaita" ] && is_between_0530_and_1630; then
    /home/bvgross/.local/bin/themeSwitcherLight.sh
    echo "Changing to light theme!"
elif [ "$current_theme" == "Adwaita" ] && ! is_between_0530_and_1630; then
    /home/bvgross/.local/bin/themeSwitcherDark.sh
    echo "Changing to dark theme!"
else
    /home/bvgross/.local/bin/themeSwitcherDark.sh
    echo "Theme is already correct!"
fi

