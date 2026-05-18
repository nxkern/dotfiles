#!/usr/bin/env bash

check_cancel() {
    if [ -z "$1" ]; then exit 1; fi
}

VIDEOS_DIR="$HOME/Videos"
TEMP_FILE="$VIDEOS_DIR/recording_temporal.mp4"

if pkill -x "wf-recorder"; then
    if [ -f "$TEMP_FILE" ]; then
        VIDEO_FILE=""$VIDEOS_DIR/recording_$(date +%Y%m%d_%H%M%S).mp4""
        mv "$TEMP_FILE" "$VIDEO_FILE"
        notify-send -a "wf-recorder" "Recorder" "Video save in $(basename $VIDEO_FILE)"
    else
        notify-send -a "wf-recorder" "Recorder" "Recording finish..." 
    fi
    exit 0
else
    mkdir -p "$VIDEOS_DIR"

    SCREEN=$(wf-recorder --list-output| fuzzel -d -w 80 -p "Screen: " | awk '{print $3}'); check_cancel "$SCREEN"
    AUDIO=$(pactl list sources | grep Name | awk '{print $2}' | fuzzel -d -w 80 -p "Audio: "); check_cancel "$AUDIO"

    notify-send -a "wf-recorder" "Recorder" "Recording..."

wf-recorder \
      -c h264_vaapi \
      -d /dev/dri/renderD128 \
      -r 30 \
      -R 48000 \
      --audio="$AUDIO" \
      -o "$SCREEN" \
      -f "$TEMP_FILE"
fi

