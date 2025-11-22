#!/bin/bash

# Get the current state of Caffeine
caffeine_state=$(gsettings --schemadir ~/.local/share/gnome-shell/extensions/caffeine@patapon.info/schemas/ get org.gnome.shell.extensions.caffeine toggle-state)
estou_ocupado=$(cat /home/bvgross/.config/estou-ocupado/state)

# Check if the state is true
if [ "$caffeine_state" = "false" ] && [ "$estou_ocupado" = "false" ]; then
    # If true, execute your command here
    mpv ~/Temp/FAZER.jpg
fi
