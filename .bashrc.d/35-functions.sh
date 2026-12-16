# shellcheck shell=bash
[[ $- == *i* ]] || return

# AWS CLI shortcuts
aws_truncate_log_group() {
    local group=$1 stream
    if [[ -z $group ]]; then
        echo "usage: aws_truncate_log_group <log group>" >&2
        return 1
    fi
    echo "Truncating log group $group"
    aws logs describe-log-streams --log-group-name "$group" \
        --query 'logStreams[*].logStreamName' --output json |
        jq -r '.[]' |
        while IFS= read -r stream; do
            echo "$stream"
            # </dev/null, or aws would read the rest of the stream names
            aws logs delete-log-stream --log-group-name "$group" \
                --log-stream-name "$stream" </dev/null
        done
}

mkcd() {
    local dir="$*"
    mkdir -p "$dir" && cd "$dir" || return
}
extract() {
    if [ -f "$1" ]; then
        case $1 in
        *.tar.bz2) tar xjf "$1" ;;
        *.tar.gz) tar xzf "$1" ;;
        *.bz2) bunzip2 "$1" ;;
        *.rar) rar x "$1" ;;
        *.gz) gunzip "$1" ;;
        *.tar) tar xf "$1" ;;
        *.tbz2) tar xjf "$1" ;;
        *.tgz) tar xzf "$1" ;;
        *.zip) unzip "$1" ;;
        *.Z) uncompress "$1" ;;
        *) echo "'$1' cannot be extracted via extract()" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}
