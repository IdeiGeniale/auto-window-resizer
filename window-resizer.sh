#!/usr/bin/env bash

WINDOW_TITLE="PROGRAM_NAME"
WIDTH=1440
HEIGHT=900
X=100
Y=100

echo "Waiting for PROGRAM_NAME..."

while true; do
    WINDOW_ID=$(wmctrl -l | grep -F "$WINDOW_TITLE" | awk 'NR==1 {print $1}')

    if [[ -n "$WINDOW_ID" ]]; then
        break
    fi

    sleep 2
done

echo "PROGRAM_NAME detected: $WINDOW_ID"

sleep 3
wmctrl -ir "$WINDOW_ID" -b remove,fullscreen
sleep 1
wmctrl -ir "$WINDOW_ID" -e "0,$X,$Y,$WIDTH,$HEIGHT"

echo "PROGRAM_NAME resized to ${WIDTH}x${HEIGHT}!"
