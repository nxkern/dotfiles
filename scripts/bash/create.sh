#!/usr/bin/env bash
cmd="$1"

if [[ -z "$cmd" ]]; then
  echo "Use: create <action> [args...]"
  exit 1
fi
shift  
case "$cmd" in
  nix)
    name="$1"
    if [[ -z "$name" || "$name" == "--" ]]; then
        echo "error: project name is missing"
        echo "Use: create nix <name> <pkgs> [pkgs2...] -- <command> [args...]"
        exit 1
    fi
    shift
    pkgs=()

    while [[ $# -gt 0 && "$1" != "--" ]]; do
      pkgs+=("$1")
      shift
    done
    if [[ "$1" == "--" ]]; then
      shift
    fi

    if [[ ${#pkgs[@]} -eq 0 || $# -eq 0 ]]; then
      echo "Syntax error"
      echo "Use: create nix <pkg> [pkg2...] -- <command> [args...]"
      exit 1
    fi

    mkdir -p "$name"
    cd "$name" || exit 1
    nix-shell -p "${pkgs[@]}" --run "$*"
    cat > flake.nix <<EOF
        {
            description = "$name";
             inputs = {
                nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
                flake-utils.url = "github:numtide/flake-utils";
              };

            outputs =
            {
              nixpkgs,
              flake-utils,
              ...
            }:
            flake-utils.lib.eachDefaultSystem (
              system:
              let
                pkgs = import nixpkgs {
                inherit system;
            };
            packages = [
              pkgs.lefthook
            ];
            in
            {
                devShells.default = pkgs.mkShell {
                inherit packages;
                shellHook = ''
                  lefthook install
                  echo -e "\\033[1;32m✔ $name environment active.\\033[0m"
                '';
              };
            }
        );
    }
EOF

    cat > .envrc <<EOF
     use flake
EOF

    cat > .envrc.template <<EOF
     use flake
EOF
    git init
    git branch -m main
    git add flake.nix .envrc.template
    direnv allow
    ;;

  *)
    echo "Unknown command: $cmd"
    echo "Available commands: nix"
    exit 1
    ;;
esac
