# shellcheck shell=bash
[[ $- == *i* ]] || return

bind 'set enable-bracketed-paste on'

eval "$(starship init bash)"
export ATUIN_NOBIND="true"
eval "$(atuin init bash)"
bind -x '"\C-r": __atuin_history'
