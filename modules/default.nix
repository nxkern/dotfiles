{
  pkgs,
  pkgs-unstable,
  config,
  ...
}:

{
  imports = [
    ./packages.nix
    ./symlinks.nix
    ./git.nix
    ./zsh.nix
    ./zoxide.nix
    ./appearance.nix
    ./firefox.nix
    ./swaylock.nix
    ./obs.nix
    ./fuzzel.nix
  ];
}
