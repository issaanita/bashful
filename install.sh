#!/bin/bash
# Symlinks bashful into your home directory.
# An existing file in the way is kept as <file>.bak (or numbered if one exists).
set -eu
cd "$(dirname "$0")"
repo=$PWD

link() {    # link <source> <target>
    mkdir -p "$(dirname "$2")"
    if [ -e "$2" ] && [ ! -L "$2" ]; then
        mv --backup=numbered "$2" "$2.bak"
    fi
    ln -sfn "$1" "$2"
    echo "linked $2"
}

# commands/ -> ~/.bashrc.d/
for f in commands/*.sh; do
    link "$repo/$f" ~/.bashrc.d/"$(basename "$f")"
done

# home/ -> ~ (same paths, one link per file)
find home -type f | while read -r f; do
    link "$repo/$f" ~/"${f#home/}"
done

grep -qs bashrc.d ~/.bashrc || echo "warning: ~/.bashrc doesn't source ~/.bashrc.d, add that loop or nothing will load"
echo "done, open a new terminal or run: source ~/.bashrc"
