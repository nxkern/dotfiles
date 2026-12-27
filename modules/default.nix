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
    ./fuzzel.nix
    ./sops.nix
    ./waybar.nix
    ./gnupg.nix
    ./vscode.nix
    ./macht.nix
  ];
}
