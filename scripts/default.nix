{ pkgs, ... }:
{
  imports = [
    ./go/scriptsGo.nix
    ./bash/scripts.nix
  ];
}
