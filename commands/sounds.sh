#!/bin/bash

## @doc test system sound with terminal beep
beep() {
    printf '\a'
}

## @doc toggle system audio mute
shh() {
    pactl set-sink-mute @DEFAULT_SINK@ toggle
}

## @doc increase audio volume by 5%
+s() {
    pactl set-sink-volume @DEFAULT_SINK@ +5%
}

## @doc decrease audio volume by 5%
-s() {
    pactl set-sink-volume @DEFAULT_SINK@ -5%
}

## @doc increase audio volume by 10%
++s() {
    pactl set-sink-volume @DEFAULT_SINK@ +10%
}

## @doc decrease audio volume by 10%
--s() {
    pactl set-sink-volume @DEFAULT_SINK@ -10%
}