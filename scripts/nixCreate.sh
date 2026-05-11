nix-create() { 
    local pkg="$1" 
    shift
    nix-shell -p "$pkg" --run "$*"
}
