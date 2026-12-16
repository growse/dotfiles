# shellcheck shell=bash
[[ $- == *i* ]] || return

## rbenv
if _command_exists rbenv; then
    eval "$(rbenv init -)"
fi

## NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion

[[ -f ~/.cargo/env ]] && source "$HOME/.cargo/env"

[[ -d ~/Android/Sdk ]] && export ANDROID_HOME=~/Android/Sdk && export ANDROID_SDK_ROOT=~/Android/Sdk

[[ -f ~/.sdkman/bin/sdkman-init.sh ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

[[ -f ~/.poetry/env ]] && source ~/.poetry/env
