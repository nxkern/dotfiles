{ config, pkgs, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    qtile = "qtile";
    nvim = "nvim";
    kitty = "kitty";
    sway = "sway";
    mako = "mako";
  };
in
{
  home.username = "nxus";
  home.homeDirectory = "/home/nxus";
  programs.git.enable = true;
  home.stateVersion = "25.11";
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      btw = "echo I use NixOS, btw";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nxvoid";
      v = "nvim";
      unfetch = "unfetch -pkg=nix";
    };
    history.size = 10000;
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "robbyrussell";
    };
  };
  home.sessionVariables = {
    KITTY_ENABLE_WAYLAND = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };
  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;

  xdg.userDirs = {
      enable = true;
      createDirectories = true;
  };

  home.packages = [
    pkgs.neovim
    pkgs.ripgrep
    pkgs.nil
    pkgs.nixpkgs-fmt
    pkgs.nodejs
    pkgs.clang
    pkgs.go
    pkgs.spotify
    pkgs.libnotify
  ];
}
