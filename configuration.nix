{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  sops-nix,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    sops-nix.nixosModules.sops
  ];

  hardware.graphics = {
    enable = true;
    extraPackages = [
      pkgs.intel-media-driver
      pkgs.libvdpau-va-gl
      pkgs.intel-vaapi-driver
    ];
  };
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  security.pam.services = {
      ly.enableGnomeKeyring = true;
      login.enableGnomeKeyring = true;
  };
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.efi.efiSysMountPoint = "/boot";
  boot.loader.grub.device = "nodev";
  boot.loader.grub.useOSProber = true;
  boot.kernelPackages = pkgs-unstable.linuxPackages_latest;

  networking = {
    hostName = "nxvoid";
    firewall.allowedTCPPorts = [ 3000 ];
    firewall.checkReversePath = false;
  };
  services.cloudflare-warp.enable = true;

  sops = {
    defaultSopsFile = ./secrets/secrets.yaml;
    age.keyFile = "/home/nxus/.config/sops/age/keys.txt";
    secrets.memos_api = { };
    secrets.mac_homelab = { };
    secrets.ip_homelab = { };

    secrets.cf_access_client_id = {
      owner = config.users.users.nxus.name;
    };

    secrets.cf_access_client_secret = {
      owner = config.users.users.nxus.name;
    };
  };
  networking.networkmanager = {
    enable = true;
    wifi.powersave = false;
    dispatcherScripts = [
      {
        source = pkgs.writeText "fix-homelab-arp" ''
          #!/bin/sh
          IFACE=$1
          ACTION=$2
          echo "NM-ARP-Fix: Interface $IFACE run action $ACTION" | logger -t nm-dispatcher-arp
          if [ "$IFACE" = "wlp2s0" ] && { [ "$ACTION" = "up" ] || [ "$ACTION" = "connectivity-change" ]; }; then
            IP=$(cat ${config.sops.secrets.ip_homelab.path})
            MAC=$(cat ${config.sops.secrets.mac_homelab.path})
            echo "NM-ARP-Fix: Exec static ARP ($IP -> $MAC)" | logger -t nm-dispatcher-arp
            ${pkgs.iproute2}/bin/ip neighbor replace "$IP" lladdr "$MAC"  dev wlp2s0 nud permanent
          fi
        '';
      }
    ];
  };

  time.timeZone = "America/Caracas";
  # services.xserver.enable = true;
  # services.xserver = {
  #   enable = true;
  #   autoRepeatDelay = 200;
  #   autoRepeatInterval = 35;
  #   windowManager.qtile.enable = true;
  # };
  services.displayManager.ly.enable = true;
  services.blueman.enable = true;

  users.users.nxus = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "libvirtd"
      "docker"
    ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
    shell = pkgs.zsh;
  };
  virtualisation.docker.enable = true;
  programs.firefox.enable = true;
  programs.zsh.enable = true;

  environment.systemPackages = [
    pkgs.vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    pkgs.wget
    pkgs.git
    pkgs.kitty
    pkgs.pavucontrol
    pkgs.qemu
    pkgs.dive
    pkgs.podman-tui
    pkgs.podman-compose
    pkgs.cloudflared
    pkgs.pcmanfm
    pkgs.netcat-openbsd
    (lib.hiPrio pkgs.procps)
  ];
  virtualisation = {
    libvirtd = {
      enable = true;
    };
    podman = {
      enable = true;
      dockerCompat = false;
      defaultNetwork.settings.dns_enabled = true;
    };
  };
  programs.virt-manager = {
    enable = true;
  };
  programs.direnv = {
    enable = true;
    silent = true;
    nix-direnv.enable = true;
    settings = {
      global = {
        hide_env_diff = true;
      };
    };
  };
  environment.sessionVariables = {
    GOPATH = "$HOME/go";
    PATH = [ "$HOME/go/bin" ];
  };

  programs.zsh.interactiveShellInit = ''
    export PATH="$PATH:$HOME/go/bin"
  '';

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "spotify"
      "obsidian"
      "symbola"
      "discord"
      "cloudflare-warp"
      "terraform"
      "vscode"
    ];
  services.gnome.gnome-keyring.enable = true;
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };
  fonts.packages = [
    pkgs.maple-mono.NL-NF-unhinted
    pkgs.noto-fonts
    pkgs.noto-fonts-cjk-sans
    pkgs.symbola
    pkgs.noto-fonts-color-emoji
  ];
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [
        "Maple Mono NL NF"
        "Noto Sans Symbols"
        "Symbola"
      ];
      sansSerif = [
        "Maple Mono NL NF"
        "Noto Sans"
        "Symbola"
      ];
      serif = [
        "Maple Mono NL NF"
        "Noto Serif"
        "Symbola"
      ];
    };
  };
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.package = pkgs-unstable.nix;

  services.xserver.xkb = {
    layout = "us,es";
    variant = "";
    options = "grp:win_space_toggle";
  };

  programs.hyprlock.enable = true;
  documentation.man.enable = true;

  documentation.dev.enable = true;
  system.stateVersion = "25.11";
}
