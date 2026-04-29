# taskbar

simple current-task display for i3 + dzen2.

## files

```
taskbar/
  input.sh         ← triggered by keybind, opens dmenu prompt
  bar.sh           ← kills old dzen2, spawns new one with current task
  current_task.txt ← last inputed task (auto created)
  all_tasks.txt    ← full log with timestamps (auto created)
```

## setup

1. make scripts executable:
   ```
   chmod +x ~/taskbar/input.sh ~/taskbar/bar.sh
   ```

2. add to your i3 config:
   ```
# Start the bottom panel when i3 launches
    exec ~/gits/focus_holder/bar.sh
# Win+M triggers the input window
    bindsym $mod+m exec ~/gits/focus_holder/input.sh
   ```

## dependencies

```
sudo apt install dzen2 dmenu x11-utils
```
(`xdpyinfo` is in `x11-utils`)
