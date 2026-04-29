#!/bin/bash

DIR="$(dirname "$0")"

pkill dzen2

TASK=$(cat "$DIR/current_task.txt" 2>/dev/null || echo "")
HEIGHT=15
SCREEN_W=$(xdpyinfo | grep dimensions | awk '{print $2}' | cut -d'x' -f1)
SCREEN_H = $(xdpyinfo | grep dimensions | awk '{print $2}' | cut -d'x' -f2)

echo " * $TASK" | dzen2 \
  -p \
  -fn "Fira Code Medium:size=9" \
  -bg black \
  -fg "#fdce7a" \
  -h $HEIGHT \
  -w "$(( $SCREEN_W / 3 ))" \
  -x "$(( ($SCREEN_W / 3) * 2 ))" \
  -y $(( $SCREEN_H - $HEIGHT )) \
  -ta l &
