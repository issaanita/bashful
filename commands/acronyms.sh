#!/bin/bash

# one letter acronyms

## @doc history
h() {
    history
}

## @doc reload bashrc
r() {
    . ~/.bashrc
}

## @doc edit bashrc
e() {
    nano ~/.bashrc
}

## @doc open nautilus
n() { 
    xdg-open .
}

## @doc clear terminal
c() { 
    clear
}

## @doc exit terminal
x() {
    exit
}

## @doc open spotify
s() {
    flatpak run com.spotify.Client >/dev/null 2>&1 &
    sleep 2 && playerctl --player=spotify play
}

# two+ letters acronyms

## @doc play spotify and exit term
sx() {
    s
	exit
}

## @doc open nautilus and spotify
ns() {
	xdg-open .
    s
    x
}

# git stuff

## @doc git version
gv() {
    git --version
}

## @doc git status
gs() {
    git status
}

## @doc git add all
ga() {
    git add .
}

## @doc git commit message
gcm() {
    git commit -m "$*"
}

## @doc git push
gp() {
    git push
}

## @doc git pull
gpl() {
    git pull
}

## @doc git check if current dir is repo
grepo() {
    git branch --show-current
}

## @doc add a task to the TODO list
+todo() {
    echo "$(date): $*" >> ~/DOITNOW.txt
}

## @doc display the TODO list
todo() {
    cat ~/DOITNOW.txt
}

## @doc critical system journal errors
jerr() { journalctl -p 3 -xb; }