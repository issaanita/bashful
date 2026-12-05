#!/bin/bash

# documentation and menu

## @doc commands menu list full
zxf() {
    # the folder this file lives in, even when it was sourced through a symlink
    local dir
    dir="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

    echo "description"
    echo "commands"
    echo

    grep -hA1 -E '^##[[:space:]]+@doc[[:space:]]+' "$dir"/*.sh |
    grep -v '^--$' |
    sed -E '
        s/^##[[:space:]]+@doc[[:space:]]+//
        s/^([a-zA-Z0-9_+.-]+)[[:space:]]*\(\).*/    \1\n/
    '
}
