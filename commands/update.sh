#!/bin/bash

## @doc update and clean system packages
up() {

    sudo dnf upgrade --refresh -y

    flatpak update -y

    sudo dnf autoremove -y

    sudo dnf clean packages

}

## @doc update dnf packages
ups() {
    sudo dnf update
}

## @doc update flatpak packages
upf() {
    flatpak update -y
}