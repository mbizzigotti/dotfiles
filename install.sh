#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
: "${HOME:?Set HOME to the installation directory}"

files=(
    .bashrc
    .gitconfig
    .hushlogin
    .profile
    .tmux.conf
    .vimrc
    .config/fish/config.fish
)

if [[ $(hostname) == system76-pc ]]; then
    files+=(.config/fish/functions/fish_prompt.fish)
fi

status=0
for file in "${files[@]}"; do
    source_file="$repo_dir/$file"
    destination="$HOME/$file"

    if [[ ! -f "$source_file" ]]; then
        printf 'Missing source: %s\n' "$source_file" >&2
        status=1
    elif [[ -L "$destination" && "$destination" -ef "$source_file" ]]; then
        printf 'Already linked: %s\n' "$destination"
    elif [[ -e "$destination" || -L "$destination" ]]; then
        printf 'Skipped existing path: %s\n' "$destination" >&2
        status=1
    elif mkdir -p -- "${destination%/*}" && ln -sT -- "$source_file" "$destination"; then
        printf 'Linked: %s\n' "$destination"
    else
        status=1
    fi
done

exit "$status"
