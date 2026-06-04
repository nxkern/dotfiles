{ config,... }:

{
  programs.firefox = {
    enable = true;
    profiles.default = {
      settings = {
        "browser.display.use_document_fonts" = 0;

        "font.name.serif.x-western" = "Maple Mono NL NF";
        "font.name.sans-serif.x-western" = "Maple Mono NL NF";
        "font.name.monospace.x-western" = "Maple Mono NL NF";
        "font.size.variable.x-western" = 16;
        "font.size.monospace.x-western" = 12;

        "font.name.serif.x-unicode" = "Maple Mono NL NF";
        "font.name.sans-serif.x-unicode" = "Maple Mono NL NF";
        "font.name.monospace.x-unicode" = "Maple Mono NL NF";
        "font.size.variable.x-unicode" = 16;
        "font.size.monospace.x-unicode" = 12;

        "font.name-list.emoji" =
          "Maple Mono NL NF, Noto Color Emoji, Twemoji Mozilla, Symbola, Noto Sans Symbols";
      };
    };
    configPath = "${config.xdg.configHome}/mozilla/firefox";
  };

}
