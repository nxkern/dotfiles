{ pkgs, ... }:
{
  imports = [
    ./go/scripts.nix
    ./bash/scripts.nix
  ];
}
