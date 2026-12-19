-- Desktop components: start only if not already running
hl.on("hyprland.start", function()
	hl.exec_cmd("pgrep -x waybar >/dev/null || waybar")
	hl.exec_cmd("pgrep -x mako >/dev/null || mako")

	-- Clipboard history watchers
	hl.exec_cmd("pgrep -f '[w]l-paste --type text' >/dev/null || wl-paste --type text --watch cliphist store")
	hl.exec_cmd("pgrep -f '[w]l-paste --type image' >/dev/null || wl-paste --type image --watch cliphist store")
end)
