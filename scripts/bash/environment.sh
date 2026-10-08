#!/bin/sh

swaymsg 'for_window [app_id="firefox"] move to workspace 1'
swaymsg 'for_window [instance="spotify"] move to workspace 3'
swaymsg 'for_window [app_id="discord"] move to workspace 4'

firefox &
spotify &
discord &
