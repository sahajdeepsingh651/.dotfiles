# EVA prompt + fzf colours — tokens from ~/.config/alacritty/eva.toml
# Sourced from ~/.bashrc. Remove that one line to get the old prompt back.
# No kanji here: CJK is double-width in a mono terminal and breaks prompt alignment.

# truecolor escapes (\[ \] keep readline's width count right)
__eva_amber_plate='\[\e[1;38;2;6;4;5;48;2;240;135;36m\]'
__eva_alert_plate='\[\e[1;38;2;6;4;5;48;2;227;28;24m\]'
__eva_mint='\[\e[38;2;94;227;155m\]'
__eva_amber='\[\e[38;2;240;135;36m\]'
__eva_dim='\[\e[38;2;110;95;85m\]'
__eva_reset='\[\e[0m\]'

PROMPT_DIRTRIM=3

__eva_ps1() {
    local ec=$? branch title=''
    branch=$(git --no-optional-locks symbolic-ref --short HEAD 2>/dev/null ||
             git --no-optional-locks rev-parse --short HEAD 2>/dev/null)
    case "$TERM" in xterm* | rxvt* | alacritty* | tmux*) title='\[\e]0;\u@\h: \w\a\]' ;; esac

    PS1="${title}${__eva_amber_plate} \w ${__eva_reset}"
    [ -n "$branch" ] && PS1+=" ${__eva_dim}⎇ ${__eva_mint}${branch}${__eva_reset}"
    [ "$ec" -ne 0 ] && PS1+=" ${__eva_alert_plate} EXIT ${ec} ${__eva_reset}"
    PS1+=" ${__eva_amber}❯${__eva_reset} "
    return $ec
}
# run first so $? is still the last command's exit code
PROMPT_COMMAND="__eva_ps1${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

# fzf: amber = live/selected, mint = marked, dim chrome, sharp border
export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS }\
--color=fg:#c9bdb1,bg:-1,hl:#f08724,fg+:#f4e8dc,bg+:#12090a,hl+:#ffa64d,gutter:-1 \
--color=info:#6e5f55,prompt:#f08724,pointer:#f08724,marker:#5ee39b,spinner:#f08724,header:#6e5f55 \
--color=border:#7b4514,label:#f08724,query:#f4e8dc,separator:#3e230c,scrollbar:#7b4514 \
--border=sharp --prompt='▍ ' --pointer='▶' --marker='■'"
