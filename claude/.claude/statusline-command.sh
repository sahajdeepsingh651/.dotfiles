#!/bin/bash
# Claude Code status line — EVA readout (tokens: ~/.config/alacritty/eva.toml)
#   [ MODEL ] ~/path ⎇ branch  CTX ▮▮▮▮▮▮▮▮▮▮ 42% (unlit segments dim)  5H 23%  EFFORT HIGH
# The context gauge runs mint -> amber -> vermilion as the window fills.
# (Previous version: plain green user@host:blue cwd.)
input=$(cat)

IFS=$'\x1f' read -r model cwd pct rl5 effort < <(jq -r '[
    (.model.display_name // ""),
    (.cwd // ""),
    (.context_window.used_percentage // "" | tostring),
    (.rate_limits.five_hour.used_percentage // "" | tostring),
    (.effort.level // "")
] | join("\u001f")' <<<"$input")

c() { printf '\033[38;2;%sm' "$1"; }
AMBER='240;135;36' MINT='94;227;155' ALERT='227;28;24' MUTED='153;145;138' DIM='110;95;85' SOFT='62;35;12'
R=$'\033[0m'
level() {  # colour for a 0-100 reading: mint < 50 <= amber < 80 <= vermilion
    local p=${1%.*}
    if [ "${p:-0}" -ge 80 ]; then echo "$ALERT"; elif [ "${p:-0}" -ge 50 ]; then echo "$AMBER"; else echo "$MINT"; fi
}

out=$(printf '\033[1;38;2;6;4;5;48;2;%sm %s %s' "$AMBER" "${model^^}" "$R")

path=${cwd/#$HOME/\~}
out+=" $(c "$MUTED")${path}${R}"

branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short HEAD 2>/dev/null)
[ -n "$branch" ] && out+=" $(c "$DIM")⎇ $(c "$MINT")${branch}${R}"

if [ -n "$pct" ]; then
    p=${pct%.*}; filled=$(( (p + 5) / 10 )); [ "$filled" -gt 10 ] && filled=10
    col=$(level "$p")
    gauge="$(c "$col")"; for ((i = 0; i < filled; i++)); do gauge+='▮'; done
    gauge+="$(c "$SOFT")"; for ((i = filled; i < 10; i++)); do gauge+='▮'; done  # unlit segments, dim
    out+="  $(c "$DIM")CTX ${gauge} $(c "$col")${p}%${R}"
fi

[ -n "$rl5" ] && out+="  $(c "$DIM")5H $(c "$(level "$rl5")")${rl5%.*}%${R}"
[ -n "$effort" ] && out+="  $(c "$DIM")EFFORT ${effort^^}${R}"

printf '%s' "$out"
