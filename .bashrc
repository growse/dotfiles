# shellcheck shell=bash
# The configuration is split up in ~/.bashrc.d, and loaded in name order.
# Files that only matter in interactive shells skip themselves otherwise.
for _bashrc_file in ~/.bashrc.d/*.sh; do
    [[ -r "$_bashrc_file" ]] && . "$_bashrc_file"
done
unset _bashrc_file
