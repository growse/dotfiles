# shellcheck shell=bash
[[ $- == *i* ]] || return

alias ls='ls -lah --color'
alias ll='ls -laht'
alias pip_upgrade='pip freeze --local | grep -v "^-e" | cut -d = -f 1 | xargs pip install -U'
alias dmesg='dmesg -T'
alias tail='tail -f -n500'
alias s='systemctl'
alias j='journalctl'
alias n='networkctl'
# Single quotes, so that $PWD is the directory it's run in.
alias dr='docker run --rm -it --entrypoint /bin/sh --net=host -v "$PWD":/local'
alias wb='git-workbench'

# OSX
if [[ $(uname) == "Darwin" ]]; then
    if _command_exists gfind; then alias find='gfind'; fi
    alias locate='mdfind'
fi

if _command_exists hub; then
    hub alias -s bash
fi
