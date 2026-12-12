#!/bin/bash
# $mod+i: open the EVA HUD in a floating alacritty, or close it if it's already open.
if i3-msg -t get_tree | grep -q '"class":"eva-hud"'; then
    i3-msg -q '[class="eva-hud"] kill'
else
    exec alacritty --class eva-hud -o window.opacity=0.94 -e "$HOME/.local/bin/eva-hud"
fi
