# shellcheck shell=bash
[[ $- == *i* ]] || return

export CLICOLOR=YES
if _command_exists dircolors; then
    eval "$(dircolors --bourne-shell ~/.dir_colors/dircolors.ansi-universal)"
fi
