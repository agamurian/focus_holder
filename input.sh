#!/bin/bash

TASK=$(echo "" | dmenu -p "current focus:" -fn "Fira Code Medium:size=9" -nb black -nf white -sb "#333333" -sf white -b)

[ -z "$TASK" ] && exit 0

DIR="$(dirname "$0")"

echo "$TASK" > "$DIR/current_task.txt"

echo "$(date '+%Y-%m-%d %H:%M:%S') — $TASK" >> "$DIR/all_tasks.txt"

"$DIR/bar.sh" &
