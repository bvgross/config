player_status=$(playerctl status 2> /dev/null)

if [ "$player_status" = "Playing" ]; then
    title="$(playerctl metadata artist) - $(playerctl metadata title)"
    if [ "${#title}" -gt 48 ]; then
        echo ${title:0:48}...
    else
        echo $title
    fi
elif [ "$player_status" = "Paused" ]; then
    title="$(playerctl metadata artist) - $(playerctl metadata title)"
    if [ "${#title}" -gt 48 ]; then
        echo ${title:0:48}...
    else
        echo $title
    fi
else
    echo ""
fi
