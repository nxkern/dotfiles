{ pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    settings.main = {
      layer = "top";
      position = "top";
      height = 40;
      margin = "8 12 0 12";
      spacing = 8;
      
      modules-left = [ "group/workspaces" ];
      modules-center = [ "group/media" ];
      modules-right = [ "group/system" ];

      "group/workspaces" = {
        orientation = "horizontal";
        modules = [ "sway/workspaces" ];
      };
      
      "sway/workspaces" = {
        disable-scroll = true;
        format = "{name}";
      };

      "group/media" = {
        orientation = "horizontal";
        modules = [ "custom/media" ];
      };

      "custom/media" = {
        format = "{}";
        max-length = 40;
        interval = 5;
        exec = ''
          ${pkgs.playerctl}/bin/playerctl -p spotify status > /dev/null 2>&1
          if [ $? -eq 0 ]; then
            ${pkgs.playerctl}/bin/playerctl -p spotify metadata --format '<span color="#1DB954">  {{artist}} - {{title}}</span>'
          else
            df -h / | awk 'NR==2 {printf "󰋊  %s/%s", $3, $2}'
          fi
        '';
        on-click = "${pkgs.playerctl}/bin/playerctl -p spotify play-pause";
      };

      "group/system" = {
        orientation = "horizontal";
        modules = [ "cpu" "memory" "pulseaudio" "network" "sway/language" "clock" ];
      };

      clock = {
        interval = 60;
        format = "  {:%H:%M}";
        format-alt = "  {:%A, %B %d, %Y}";
        tooltip-format = "<tt><small>{calendar}</small></tt>";
        calendar = {
          mode = "month";
          mode-mon-col = 3;
          weeks-pos = "right";
          on-scroll = 1;
          format = {
            months = "<span color='#ffead3'><b>{}</b></span>";
            today = "<span color='#ff6699'><b><u>{}</u></b></span>";
          };
        };
      };

      network = {
        format-wifi = "  {essid}";
        format-ethernet = "󰈀  Eth";
        format-disconnected = "󰌙  Off";
        tooltip-format-wifi = "{essid} ({signalStrength}%)";
        tooltip-format-ethernet = "Ethernet 󰈀\nIP: {ipaddr}";
        tooltip-format-disconnected = "Disconnected";
        on-click = "${pkgs.networkmanager_dmenu}/bin/networkmanager_dmenu";
      };

      cpu = {
        interval = 10;
        format = "  {usage}%";
      };
      
      memory = {
        interval = 30;
        format = "  {percentage}%";
      };
      
      pulseaudio = {
        format = "{icon}  {volume}%";
        format-muted = "  Muted";
        format-icons = {
            default = ["" "" ""];
        };
        on-click = "pavucontrol";
      };

      "sway/language" = {
        format = "  {}";
        tooltip = true;
        tooltip-format = "Layout actual: {long}";
        on-click = "swaymsg input type:keyboard xkb_switch_layout next && ${pkgs.libnotify}/bin/notify-send -u low -i $HOME/nixos-dotfiles/config/images/wired-keyboard.png 'Keyboard Layout' 'Switched to next layout' -t 1500";
      };
    };
    style = ''
      * {
        font-family: 'JetBrainsMono Nerd Font', Roboto, Helvetica, Arial, sans-serif;
        font-size: 14px;
        border: none;
        box-shadow: none;
      }

      window#waybar {
        background: transparent;
      }

      .modules-left, .modules-center, .modules-right {
        background: rgba(30, 31, 41, 0.8);
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 15px;
        padding: 0 10px;
      }

      #workspaces button {
        padding: 0 8px;
        color: #565f89;
        font-weight: 500;
        border-radius: 6px;
        transition: all 0.3s ease;
        background: transparent;
      }

      #workspaces button:hover {
        color: #7aa2f7;
        background: rgba(122, 162, 247, 0.05);
      }

      #workspaces button.focused {
        color: #ffffff;
        background: rgba(122, 162, 247, 0.1);
        border-bottom: 2px solid #7aa2f7;
        border-radius: 0;
      }

      #custom-media {
        color: #c0caf5;
        padding: 0 10px;
      }
      
      #cpu, #memory, #pulseaudio, #network, #language, #clock {
        padding: 0 10px;
        color: #c0caf5;
      }
      
      #clock {
        color: #e0af68;
        font-weight: bold;
      }
      
      #network {
        color: #9ece6a;
      }
      
      #pulseaudio {
        color: #f7768e;
      }
    '';
  };
}
