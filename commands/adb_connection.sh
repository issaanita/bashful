#!/bin/bash

## @doc launch scrcpy presentation mode over wifi
sm() {
    if ! command -v adb; then
        echo "adb is not installed"
        return 1
    fi

    if ! command -v scrcpy; then
        echo "scrcpy is not installed"
        return 1
    fi

    adb disconnect
    clear

    echo "presentation mode:"
    echo

    read -rp "check your phone ip in wifi details, view more 'IP address' and type ip here: " ip

    if [[ -z "$ip" ]]; then
        echo "please enter the ip"
        return 1
    fi

    echo
    echo "connecting to $ip:5555 ..."

    if ! adb connect "$ip:5555" 2>&1 | tee /dev/stdout | grep -q "connected to"; then
        echo "adb connection failed"
        return 1
    fi

    echo
    read -rp "launch in fullscreen? (y/n): " fullscreen

    echo
    echo "launching scrcpy ..."

    if [[ "$fullscreen" =~ ^[Yy]$ ]]; then
        scrcpy --fullscreen --stay-awake
    else
        scrcpy --stay-awake
    fi
}