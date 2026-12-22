{ ... }:
{
  programs.waybar = {
    enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        spacing = 8;

        modules-left = [
          "hyprland/workspaces"
          "hyprland/window"
        ];

        modules-center = [
          "clock"
        ];

        modules-right = [
          "network"
          "pulseaudio"
          "battery"
          "tray"
        ];

        "hyprland/workspaces" = {
          format = "{name}";
          on-click = "activate";
        };
        "hyprland/window" = {
          max-length = 40;
        };

        clock = {
          format = "{:%a %d %b  %H:%M:%S}";
          tooltip = false;
        };

        network = {
          format-wifi = "  {signalStrength}%";
          format-ethernet = "󰈀";
          format-disconnected = "󰖪";
          tooltip = true;
        };

        pulseaudio = {
          format = " {volume}%";
          format-muted = "";
          on-click = "pavucontrol";
        };

        battery = {
          format = "󰂂 {capacity}%";
          format-charging = "󰂄";
          format-full = "󰁹";
        };

        tray = {
          spacing = 8;
        };

      };
    };

    style = ''
      * {
          font-family: "JetBrainsMono Nerd Font";
          font-size: 14px;
          border: none;
          border-radius: 0;
          min-height: 0;
          box-shadow: none;
      }

      window#waybar {
          background: rgba(9, 9, 9, 0.96);
          color: #e5e5e5;
      }

      /* Module spacing */
      #workspaces,
      #window,
      #clock,
      #network,
      #pulseaudio,
      #battery,
      #tray {
          padding: 0 10px;
      }

      /* Workspaces */
      #workspaces button {
          color: #888888;
          padding: 0 8px;
          background: transparent;
          transition: none;
      }

      #workspaces button.active {
          color: #ffffff;
          background: #303030;
      }

      #workspaces button:hover {
          color: #e5e5e5;
          background: #181818;
      }

      /* Window title */
      #window {
          color: #888888;
      }

      /* Clock */
      #clock {
          color: #e5e5e5;
      }

      /* Network */
      #network {
          color: #aaaaaa;
      }

      #network.disconnected {
          color: #c98f8f;
      }

      /* Audio */
      #pulseaudio {
          color: #aaaaaa;
      }

      #pulseaudio.muted {
          color: #666666;
      }

      /* Battery */
      #battery {
          color: #aaaaaa;
      }

      #battery.charging {
          color: #9dbfa7;
      }

      #battery.warning {
          color: #d4b782;
      }

      #battery.critical {
          color: #c98f8f;
      }

      /* Tooltips */
      tooltip {
          background: #101010;
          color: #e5e5e5;
          border: 1px solid #444444;
      }

      tooltip label {
          color: #e5e5e5;
      }
            		'';
  };
}
