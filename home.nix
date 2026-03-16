{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  imports = [
    ./modules
  ];
  home.username = "nxus";
  home.homeDirectory = "/home/nxus";
  home.stateVersion = "25.11";
  home.sessionVariables = {
    KITTY_ENABLE_WAYLAND = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };
}
