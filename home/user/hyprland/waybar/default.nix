{ ... }:

{
  programs.waybar = {
    enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 36;
        spacing = 8;

        modules-left = [
          "hyprland/workspaces"
          "hyprland/window"
        ];

        modules-center = [
          "clock"
        ];

        modules-right = [
          "pulseaudio"
          "network"
          "bluetooth"
          "battery"
          "memory"
          "cpu"
          "tray"
        ];

        "hyprland/workspaces" = {
          disable-scroll = true;
          all-outputs = true;
          format = "{name}";
          on-click = "activate";
        };

        "hyprland/window" = {
          max-length = 50;
          separate-outputs = true;
        };

        clock = {
          format = "󰥔  {:%H:%M    %d/%m/%Y}";
          tooltip = true;
          format-alt = "{:%A, %B %d, %Y}";
        };

        pulseaudio = {
          format = "{icon} {volume}%";
          format-muted = "󰝟 muted";
          format-icons = {
            default = [ "󰕿" "󰖀" "󰕾" ];
          };
          on-click = "pavucontrol";
        };

        network = {
          format-wifi = "󰤨 {essid}";
          format-ethernet = "󰈀 Connected";
          format-disconnected = "󰤭 Disconnected";
          tooltip = true;
        };

        bluetooth = {
          format = "󰂯 {status}";
          format-disabled = "󰂲";
          on-click = "blueman-manager";
        };

        battery = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "{icon} {capacity}%";
          format-charging = "󰂄 {capacity}%";
          format-icons = [
            "󰂎"
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
        };

        memory = {
          format = "󰍛 {percentage}%";
          tooltip = true;
        };

        cpu = {
          format = "󰻠 {usage}%";
          tooltip = true;
        };

        tray = {
          spacing = 10;
        };
      };
    };

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 12px;
        min-height: 0;
      }

      window#waybar {
        background: rgba(30, 30, 46, 0.90);
        color: #cdd6f4;
      }

      #workspaces,
      #window,
      #clock,
      #pulseaudio,
      #network,
      #bluetooth,
      #battery,
      #memory,
      #cpu,
      #tray {
        background: #313244;
        padding: 0 12px;
        margin: 5px 3px;
        border-radius: 10px;
      }

      #workspaces button {
        color: #bac2de;
        padding: 0 7px;
        border-radius: 8px;
      }

      #workspaces button.active {
        color: #1e1e2e;
        background: #cba6f7;
      }

      #workspaces button:hover {
        background: #45475a;
        box-shadow: none;
      }

      #clock {
        color: #cba6f7;
        font-weight: bold;
      }

      #battery.warning {
        color: #f9e2af;
      }

      #battery.critical {
        color: #f38ba8;
      }

      #pulseaudio.muted {
        color: #6c7086;
      }

      tooltip {
        background: #1e1e2e;
        border: 1px solid #cba6f7;
        border-radius: 8px;
      }
    '';
  };
}

