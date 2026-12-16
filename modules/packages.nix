{ pkgs, pkgs-unstable, ... }:

{
  home.packages = [
    pkgs-unstable.neovim
    pkgs.ripgrep
    pkgs.nil
    pkgs.nixpkgs-fmt
    pkgs.gcc
    pkgs-unstable.go
    pkgs-unstable.gopls
    pkgs.spotify
    pkgs.libnotify
    pkgs.grim
    pkgs.slurp
    pkgs.wl-clipboard
    pkgs.mako
    (pkgs.nnn.overrideAttrs (oldAttrs: {
      makeFlags = (oldAttrs.makeFlas or [ ]) ++ [
        "O_NERD=1"
        "PREFIX=$(out)"
      ];
    }))
    pkgs.feh
    pkgs.zoxide
    pkgs.mpv-unwrapped
    pkgs.zathura
    pkgs.adwaita-icon-theme
    pkgs.orchis-theme
    pkgs.glib
    pkgs.catppuccin-cursors.mochaMauve
    pkgs.unzip
    pkgs-unstable.wooz
    pkgs.easyeffects
    pkgs.obsidian
    pkgs.catimg
    pkgs.gotop
    pkgs.wf-recorder
    pkgs.sops
    pkgs.ssh-to-age
    pkgs-unstable.discord
    pkgs.networkmanager_dmenu
    pkgs.dbeaver-bin
    pkgs.terraform
    pkgs-unstable.gemini-cli
    pkgs.playerctl
    pkgs.iw
    pkgs.bluez
    pkgs.gh
    pkgs.rclone
    pkgs.satty
    pkgs-unstable.opencode
  ];
}
