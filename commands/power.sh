#!/bin/bash

## @doc power off system
yeet() {
    systemctl poweroff
}

## @doc reboot system
fresh() {
    systemctl reboot
}

## @doc terminate current session
out() {
    loginctl terminate-session "$XDG_SESSION_ID"
}

## @doc suspend system
nap() {
    systemctl suspend
}

## @doc lock current session
brb() {
    loginctl lock-session
}