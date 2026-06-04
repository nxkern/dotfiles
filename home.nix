{
  config,
  pkgs,
  pkgs-unstable,
  sops-nix,
  ...
}:
{
  imports = [
    sops-nix.homeManagerModules.sops
    ./modules
    ./scripts
  ];
  home.username = "nxus";
  home.homeDirectory = "/home/nxus";
  home.stateVersion = "25.11";
  home.sessionVariables = {
    KITTY_ENABLE_WAYLAND = "1";
    MOZ_ENABLE_WAYLAND = "1";
    SOPS_AGE_SSH_PRIVATE_KEY_FILE = "${config.home.homeDirectory}/.ssh/id_sops_nixos";
    SERVER_WEBSOCKET = "${config.sops.secrets.server_websocket.path}";
    SERVER_VALIDATE_WEBSOCKET_PATH = "${config.sops.secrets.validate_websocket.path}";
  };
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = false;
  };
}
