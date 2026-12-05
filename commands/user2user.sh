#!/bin/bash

## @doc user to user file transfer menu
u2u() {
    echo "1) Move a directory                mvd"
    echo "2) Copy a directory                cpd"
    echo "3) Move contents of a directory    mvc"
    echo "4) Copy contents of a directory    cpc"
    echo "5) Move a file                     mvf"
    echo "6) Copy a file                     cpf"
    read -rp "Enter choice [1-6]: " choice

    case "$choice" in
        1) mvd ;;
        2) cpd ;;
        3) mvc ;;
        4) cpc ;;
        5) mvf ;;
        6) cpf ;;
        *) echo "Invalid choice" ;;
    esac
}

# Bash uses dynamic scoping that lets _u2u helper prompt and fill SRC, DEST, TARGET without leaking into the shell
_u2u() {
    read -rp "Source path: " SRC
    read -rp "Destination directory: " DEST
    read -rp "Target username: " TARGET

    if [[ -z "$SRC" || -z "$DEST" || -z "$TARGET" ]]; then
        echo "source, destination, username are all required"
        return 1
    fi

    if ! id "$TARGET" >/dev/null 2>&1; then
        echo "user '$TARGET' does not exist"
        return 1
    fi
}

## @doc move a directory to another user
mvd() {
    local SRC DEST TARGET
    _u2u || return 1
    sudo mv "$SRC" "$DEST"/ &&
    sudo chown -R "$TARGET":"$TARGET" "$DEST/$(basename "$SRC")"
}

## @doc copy a directory to another user
cpd() {
    local SRC DEST TARGET
    _u2u || return 1
    sudo cp -r "$SRC" "$DEST"/ &&
    sudo chown -R "$TARGET":"$TARGET" "$DEST/$(basename "$SRC")"
}

## @doc move contents of a directory to another user
mvc() {
    local SRC DEST TARGET
    _u2u || return 1
    sudo mv "$SRC"/* "$DEST"/ &&
    sudo chown -R "$TARGET":"$TARGET" "$DEST"
}

## @doc copy contents of a directory to another user
cpc() {
    local SRC DEST TARGET
    _u2u || return 1
    sudo cp -r "$SRC"/* "$DEST"/ &&
    sudo chown -R "$TARGET":"$TARGET" "$DEST"
}

## @doc move a file to another user
mvf() {
    local SRC DEST TARGET
    _u2u || return 1
    sudo mv "$SRC" "$DEST"/ &&
    sudo chown "$TARGET":"$TARGET" "$DEST/$(basename "$SRC")"
}

## @doc copy a file to another user
cpf() {
    local SRC DEST TARGET
    _u2u || return 1
    sudo cp "$SRC" "$DEST"/ &&
    sudo chown "$TARGET":"$TARGET" "$DEST/$(basename "$SRC")"
}
