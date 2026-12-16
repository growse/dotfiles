# shellcheck shell=bash
[[ $- == *i* ]] || return

# Machine-specific settings
[[ -f ~/.bashrc.local ]] && . ~/.bashrc.local
