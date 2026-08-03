{ pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    settings.main = {
      layer = "top";
      position = "top";
      modules-left = [ "sway/workspaces" ];
      modules-right = [
        "custom/spotify"
        "cpu"
        "sway/language"
        "clock"
        "network"
      ];
      "custom/spotify" = {
        format = " {}";
        max-length = 40;
        interval = 2;
        exec = "${pkgs.playerctl}/bin/playerctl -p spotify metadata --format '{{artist}} - {{title}}' 2>/dev/null";
        on-click = "${pkgs.playerctl}/bin/playerctl -p spotify play-pause";
        on-scroll-up = "${pkgs.playerctl}/bin/playerctl -p spotify next";
        on-scroll-down = "${pkgs.playerctl}/bin/playerctl -p spotify previous";
      };
      clock = {
        interval = 60;
        format = "{:%H:%M}";
        format-alt = "{:%A, %B %d, %Y (%R)} 󰃰 ";
        tooltip-format = "<tt><small>{calendar}</small></tt>";
        calendar = {
          mode = "year";
          mode-mon-col = 3;
          weeks-pos = "right";
          first-day-of-week = 1;
          on-scroll = 1;
          on-click-right = "mode";
          format = {
            months = "<span color='#ffead3'><b>{}</b></span>";
            days = "<span color='#ecc6d9'><b>{}</b></span>";
            weeks = "<span color='#99ffdd'><b>W{}</b></span>";
            weekdays = "<span color='#ffcc66'><b>{}</b></span>";
            today = "<span color='#ff6699'><b><u>{}</u></b></span>";
          };
          actions = {
            on-click-right = "mode";
            on-click-forward = "tz_up";
            on-click-backward = "tz_down";
            on-scroll-up = "shift_up";
            on-scroll-down = "shitf_down";
          };
        };
      };
      network = {
        interface = "wlp2s0";
        on-click = "networkmanager_dmenu -dmenu 'fuzzel --dmenu'";
        format = "{ifname}";
        format-wifi = "{essid} ({signalStrength}%) ";
        format-ethernet = "{ifname} ";
        format-disconnected = "";
        tooltip-format = "{ifname}";
        tooltip-format-wifi = "{essid} ({signalStrength}%) ";
        tooltip-format-ethernet = "{ifname} ";
        tooltip-format-disconnected = "Disconnected";
        max-length = 50;
      };
      cpu = {
        interval = 10;
        format = "{}% ";
        max-length = 10;
      };
      "sway/language" = {
        format = "{}";
        on-click = "swaymsg input type:keyboard xkb_switch_layout next";
      };
    };
    style = ''
      * { font-family: sans-serif;
        font-size: 11px; }
        #clock, #cpu, #language, #network, #custom-spotify {
            margin: 0 10px;
        }
        #waybar { background: #1a1b26; color: #ffffff; }

        #custom-spotify {
            color: #1DB954;
        }

        #workspaces button{
            background: transparent;
            border: none;
            box-shadow: none;
            text-shadow: none;

            padding: 0 8px;
            color: #565f89;
        }
        #workspaces button.focused {
            color: #ffffff;
            border-bottom: 2px solid #ffffff;
            font-weight: bold;
        }
        #workspaces button.urgent {
            color: yellow;
            background: #000000;
        }
    '';
  };
}
