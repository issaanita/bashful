#!/bin/bash

## only for interactive shells, `bind` complains everywhere else
[[ $- == *i* ]] || return

## history stuff
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

HISTSIZE=5000
HISTFILESIZE=10000
HISTCONTROL=ignoredups:erasedups

## auto correct spelling and auto cd stuff
shopt -s cdspell
shopt -s autocd

## colored terminal
PS1='\[\e[1;35m\]\u@\h \[\e[3m\]\w\[\e[0m\]\$ '