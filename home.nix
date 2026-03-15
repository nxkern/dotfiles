{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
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
  programs.git = {
    enable = true;
    settings = {
      user.name = "Nxus";
      user.email = "150361945+DumbNoxx@users.noreply.github.com";

    };
  };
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
      theme = "wedisagree";
    };
    initContent = ''
      PROMPT=" $PROMPT"
    '';
  };
  home.sessionVariables = {
    KITTY_ENABLE_WAYLAND = "1";
    MOZ_ENABLE_WAYLAND = "1";
    CC = "clang";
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
    pkgs.gcc
    pkgs.go
    pkgs.spotify
    pkgs.libnotify
    pkgs.grim
    pkgs.slurp
    pkgs.wl-clipboard
    pkgs.mako
    pkgs.hyprlock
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
    pkgs.fastfetch
    pkgs.go-task
    pkgs-unstable.wooz
  ];
  gtk = {
    enable = true;
    theme = {
      name = "Orchis-dark";
      package = pkgs.orchis-theme;
    };
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
  home.pointerCursor = {
    x11.enable = true;
    package = pkgs.catppuccin-cursors.mochaMauve;
    name = "catppuccin-mocha-mauve-cursors";
    size = 16;
  };
  programs.zoxide.enable = true;
}
