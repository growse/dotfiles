# shellcheck shell=bash
[[ $- == *i* ]] || return

if _command_exists stern; then source <(stern --completion=bash); fi
if _command_exists helm; then source <(helm completion bash); fi
if _command_exists gh; then source <(gh completion -s bash); fi
if _command_exists flux; then source <(flux completion bash); fi
if _command_exists kubectl; then source <(kubectl completion bash); fi
if _command_exists glab; then source <(glab completion); fi
if type brew &>/dev/null; then
    HOMEBREW_PREFIX="$(brew --prefix)"
    if [[ -r "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh" ]]; then
        # shellcheck source=/dev/null
        source "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh"
    else
        for COMPLETION in "${HOMEBREW_PREFIX}/etc/bash_completion.d/"*; do
            [[ -r "${COMPLETION}" ]] && source "${COMPLETION}"
        done
    fi
fi

if [ -f /usr/local/etc/bash_completion ]; then
    . /usr/local/etc/bash_completion
elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
elif [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
fi

## awscli complete
complete -C aws_completer aws

complete -C /usr/bin/mcli mcli
