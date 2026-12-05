#!/bin/bash

## @doc total disk space
space() {
    df -h --total
}

## @doc disk usage
disks() {
    df -h
}

## @doc total size of curr dir
duh() {
    du -sh .
}