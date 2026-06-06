#!/usr/bin/env bash

pkgs=()

while [[ $# -gt 0 && "$1" != "--" ]]; do
    pkgs+=("$1")
    shift
done

if [[ "$1" == "--" ]]; then
    shift
fi

if [ ${#pkgs[@]} -eq 0 ] || [ $# -eq 0 ]; then
    echo "Error: syntax error"
    echo "Use: nixCreate <pkg> [pkg2...] -- <command> [args...]"
    exit 1
fi

nix-shell -p "${pkgs[@]}" --run "$*"
