# shellcheck shell=bash
[[ $- == *i* ]] || return

# Show the fortune while we set up other things
if _command_exists fortune && [ "$TERM_PROGRAM" != "DTerm" ]; then
    fortune
    echo
fi
