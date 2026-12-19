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
					on-click="pavucontrol";
				};

				battery = {
					format = "󰂂 {capacity}%";
					format-chargin = "󰂄";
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
			}

			window#waybar {
				background: rgba(16, 16, 16, 0.96);
				color: #e5e5e5;
			}

			#workspaces,
			#window,
			#clock,
			#network,
			#pulseaudio,
			#battery,
			#tray {
				padding: 0 10px;
			}

			#workspaces button {
				color: #888888;
				padding: 0 8px;
				background: transparent;
			}

			#workspaces button.active {
				color: #ffffff;
				background: #303030;
			}

			#workspaces button:hover {
				background: #252525;
			    	box-shadow: none;
			}

			#battery.warning {
				color: #d4b782;
			}

			#battery.critical {
				color: #c98f8f;
			}

			#network.disconnected {
				color: #c98f8f;
			}

			#pulseaudio.muted {
				color: #888888;
			}

		'';
	};
}
