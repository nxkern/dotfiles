{ pkgs, ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        terminal = "${pkgs.kitty}/bin/kitty -e";
        font = "Maple Mono NL NF:size=10";
        prompt = "\"  \"";
        fields = "filename,name,generic,exec";
        layer = "overlay";
      };
      colors = {
        background = "1E1E2EAA";
        text = "CDD6F4FF";
        prompt = "FFFFFFFF";
        input = "CDD6F4FF";
        match = "1E1E2EFF";
        selection = "F5E0DCFF";
        border = "CBA6F7FF";
      };
      border = {
        width = 1;
        radius = 5;
        selection-radius = 5;
      };
    };
  };
}
