if pgrep -x "waybar" > /dev/null
then
    killall waybar
    notify-send "Game Mode - Enable" "Waybar OFF" -i controller
else
    waybar & disown
    notify-send "Game Mode - Disable" "Waybar ON." -i display
fi