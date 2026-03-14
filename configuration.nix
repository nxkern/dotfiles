{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  hardware.graphics = {
      enable = true;
      extraPackages = [
          pkgs.intel-media-driver
          pkgs.libvdpau-va-gl
          pkgs.intel-vaapi-driver
      ];
  };
  boot.loader.systemd-boot.enable = true;

  networking.hostName = "nxvoid";

  networking.networkmanager.enable = true;

  time.timeZone = "America/Caracas";
  # services.xserver.enable = true;
  # services.xserver = {
  #   enable = true;
  #   autoRepeatDelay = 200;
  #   autoRepeatInterval = 35;
  #   windowManager.qtile.enable = true;
  # };
  services.displayManager.ly.enable = true;

  users.users.nxus = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
    shell = pkgs.zsh;
  };

  programs.firefox.enable = true;
  programs.zsh.enable = true;

  environment.systemPackages = [
    pkgs.vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    pkgs.wget
    pkgs.git
    pkgs.kitty
    pkgs.grim
    pkgs.slurp
    pkgs.wl-clipboard
    pkgs.mako
    pkgs.hyprlock
  ];
  environment.sessionVariables = {
    GOPATH = "$HOME/go";
    PATH = [ "$HOME/go/bin" ];
  };

  programs.zsh.interactiveShellInit = ''
    export PATH="$PATH:$HOME/go/bin"
  '';
  nixpkgs.config.allowUnfree = true;

  services.gnome.gnome-keyring.enable = true;
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };
  fonts.packages = with pkgs; [
    maple-mono.NL-NF-unhinted
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "25.11";
}
