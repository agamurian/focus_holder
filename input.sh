#!/bin/bash

TASK=$(echo "" | dmenu -p "current focus:" -fn "Julia Mono:size=15:Medium" -nb black -nf white -sb "#935333" -sf white)
[ -z "$TASK" ] && exit 0
DIR="$(dirname "$0")"
echo "$TASK" > "$DIR/current_task.txt"
echo "$(date '+%Y-%m-%d %H:%M:%S') — $TASK" >> "$DIR/all_tasks.txt"

#"$DIR/bar.sh" &
