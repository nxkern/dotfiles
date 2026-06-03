#!/usr/bin/env bash

if [ -z "$1" ]; then
    echo "Use: nixCreate <package> <command>"
    exit 1
fi

pkg="$1" 
shift
nix-shell -p "$pkg" --run "$*"
