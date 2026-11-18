{ pkgs, ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        terminal = "${pkgs.kitty}/bin/kitty";
        font = "JetBrainsMono Nerd Font:size=12";
        prompt = "\"  \"";
        icon-theme = "Papirus-Dark";
        icons-enabled = "yes";
        fields = "name,generic,exec";
        lines = 8;
        width = 40;
        horizontal-pad = 20;
        vertical-pad = 15;
        inner-pad = 12;
        layer = "overlay";
      };
      colors = {
        background = "1a1b26f2";
        text = "c0caf5ff";
        prompt = "7aa2f7ff";
        input = "c0caf5ff";
        match = "9ece6aff";
        selection = "3d59a1ff";
        selection-text = "ffffffff";
        border = "7aa2f7ff";
      };
      border = {
        width = 2;
        radius = 16;
      };
    };
  };
}
