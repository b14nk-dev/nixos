{ ... }:
let
  theme = import ../theme;
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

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
          background: #${theme.bg}f5;
          color: #${theme.text};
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
          color: #${theme.textMuted};
          padding: 0 8px;
          background: transparent;
          transition: none;
      }

      #workspaces button.active {
          color: #${theme.text};
          background: #${theme.surfaceSelected};
      }

      #workspaces button:hover {
          color: #${theme.text};
          background: #${theme.surfaceElevated};
      }

      /* Window title */
      #window {
          color: #${theme.textMuted};
      }

      /* Clock */
      #clock {
          color: #${theme.text};
      }

      /* Network */
      #network {
          color: #${theme.textSecondary};
      }

      #network.disconnected {
          color: #${theme.error};
      }

      /* Audio */
      #pulseaudio {
          color: #${theme.textSecondary};
      }

      #pulseaudio.muted {
          color: #${theme.textDisabled};
      }

      /* Battery */
      #battery {
          color: #${theme.textSecondary};
      }

      #battery.charging {
          color: #${theme.success};
      }

      #battery.warning {
          color: #${theme.warning};
      }

      #battery.critical {
          color: #${theme.error};
      }

      /* Tooltips */
      tooltip {
          background: #${theme.surface};
          color: #${theme.text};
          border: 1px solid #${theme.border};
      }

      tooltip label {
          color: #${theme.text};
      }
    '';
  };
}
