$hyprlockDir = $HOME/.config/hyprlock

$hyprlockDir/scripts/listner.sh &
LISTENER_PID=$!


hyprlock

kill $LISTENER_PID
