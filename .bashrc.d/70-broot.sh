# shellcheck shell=bash
[[ $- == *i* ]] || return

[[ -f ~/.config/broot/launcher/bash/br ]] && source ~/.config/broot/launcher/bash/br
