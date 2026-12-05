#!/bin/bash
# Removes the symlinks install.sh made and puts back any <file>.bak.
set -eu
cd "$(dirname "$0")"
repo=$PWD

unlink() {    # unlink <source> <target>
    [ "$(readlink "$2")" = "$1" ] || return 0    # not ours, leave it alone
    rm "$2"
    echo "removed $2"
    if [ -e "$2.bak" ]; then
        mv "$2.bak" "$2"
        echo "restored $2"
    fi
}

for f in commands/*.sh; do
    unlink "$repo/$f" ~/.bashrc.d/"$(basename "$f")"
done

find home -type f | while read -r f; do
    unlink "$repo/$f" ~/"${f#home/}"
done
