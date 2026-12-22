{ lib, ... }:
let
  lua = value: lib.generators.toLua { multiline = false; } value;
  lines = lib.concatStringsSep "\n";

  bind =
    key: action: options:
    let
      args = [
        (lua key)
        action
      ]
      ++ lib.optional (options != null) (lua options);
    in
    "hl.bind(${lib.concatStringsSep ", " args})";
  bind' = key: action: bind key action null;

  dsp = {
    exec_cmd = cmd: "hl.dsp.exec_cmd(${lua cmd})";
    focus = args: "hl.dsp.focus(${lua args})";
    exit = "hl.dsp.exit()";
    send_shortcut = args: "hl.dsp.send_shortcut(${lua args})";
    window = {
      close = "hl.dsp.window.close()";
      float = args: "hl.dsp.window.float(${lua args})";
      fullscreen = "hl.dsp.window.fullscreen()";
      pseudo = "hl.dsp.window.pseudo()";
      drag = "hl.dsp.window.drag()";
      resize = "hl.dsp.window.resize()";
      move = args: "hl.dsp.window.move(${lua args})";
    };
    workspace = {
      toggle_special = name: "hl.dsp.workspace.toggle_special(${lua name})";
    };
  };

  mainMod = "SUPER";

  workspaceBinds = lib.concatMap (
    i:
    let
      key = toString (lib.mod i 10);
    in
    [
      (bind' "${mainMod} + ${key}" (dsp.focus { workspace = i; }))
      (bind' "${mainMod} + SHIFT + ${key}" (dsp.window.move { workspace = i; }))
    ]
  ) (lib.range 1 10);

  terminalClasses = [
    "foot"
    "kitty"
    "Alacritty"
    "org.gnome.Terminal"
  ];

  callback = key: body: ''
    hl.bind(${lua key}, function()
    ${body}
    end)
  '';
in
{
  xdg.configFile."hypr/keybindings.lua".text = ''
    -- Applications
    ${lines [
      (bind' "${mainMod} + RETURN" (dsp.exec_cmd "foot"))
      (bind' "${mainMod} + E" (dsp.exec_cmd "thunar"))
      (bind' "${mainMod} + SPACE" (dsp.exec_cmd "fuzzel"))
    ]}

    -- Window controls
    ${lines [
      (bind' "${mainMod} + Q" dsp.window.close)
      (bind' "${mainMod} + T" (dsp.window.float { action = "toggle"; }))
      (bind' "${mainMod} + F" dsp.window.fullscreen)
      (bind' "${mainMod} + P" dsp.window.pseudo)
    ]}

    -- Focus movement
    ${lines [
      (bind' "${mainMod} + H" (dsp.focus { direction = "left"; }))
      (bind' "${mainMod} + J" (dsp.focus { direction = "down"; }))
      (bind' "${mainMod} + K" (dsp.focus { direction = "up"; }))
      (bind' "${mainMod} + L" (dsp.focus { direction = "right"; }))
    ]}

    -- Workspace switching
    ${lines workspaceBinds}

    -- Move windows with mouse
    ${bind "${mainMod} + mouse:272" dsp.window.drag { mouse = true; }}
    ${bind "${mainMod} + mouse:273" dsp.window.resize { mouse = true; }}

    -- Screenshots
    ${bind' "PRINT" (dsp.exec_cmd "grim ~/Pictures/screenshot.png")}
    ${bind' "SHIFT + PRINT" (dsp.exec_cmd ''grim -g "$(slurp)" ~/Pictures/selection.png'')}

    -- Lock screen
    ${bind' "${mainMod} + SHIFT + L" (dsp.exec_cmd "hyprlock")}

    -- Exit Hyprland
    ${bind' "${mainMod} + SHIFT + M" dsp.exit}

    -- Special workspace (scratchpad)
    ${bind' "${mainMod} + S" (dsp.workspace.toggle_special "magic")}
    ${bind' "${mainMod} + SHIFT + S" (dsp.window.move { workspace = "special:magic"; })}

    -- Clipboard history
    ${bind' "${mainMod} + SHIFT + V" (
      dsp.exec_cmd "cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"
    )}

    local terminal_classes = ${lua (lib.genAttrs terminalClasses (_: true))}

    local function is_terminal()
      local w = hl.get_active_window()
      return w ~= nil and terminal_classes[w.class] == true
    end

    local function send(mods, key)
      hl.dispatch(hl.dsp.send_shortcut({ mods = mods, key = key }))
    end

    ${callback "${mainMod} + C" ''
      if is_terminal() then
        send("CTRL SHIFT", "c")
      else
        send("CTRL", "c")
      end
    ''}

    ${callback "${mainMod} + V" ''
      if is_terminal() then
        send("CTRL SHIFT", "v")
      else
        send("CTRL", "v")
      end
    ''}

    ${callback "${mainMod} + X" ''
      if not is_terminal() then
        send("CTRL", "x")
      end
    ''}

    ${callback "${mainMod} + A" ''
      if not is_terminal() then
        send("CTRL", "a")
      end
    ''}

    -- HARDWARE CONTROLS

    -- Volume
    ${lines [
      (bind' "XF86AudioRaiseVolume" (dsp.exec_cmd "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"))
      (bind' "XF86AudioLowerVolume" (dsp.exec_cmd "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
      (bind' "XF86AudioMute" (dsp.exec_cmd "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
    ]}

    -- Microphone
    ${bind' "XF86AudioMicMute" (dsp.exec_cmd "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")}

    -- Brightness
    ${lines [
      (bind' "XF86MonBrightnessUp" (dsp.exec_cmd "brightnessctl --device=amdgpu_bl1 set 5%+"))
      (bind' "XF86MonBrightnessDown" (dsp.exec_cmd "brightnessctl --device=amdgpu_bl1 set 5%-"))
    ]}

    -- Media
    ${lines [
      (bind' "XF86AudioPlay" (dsp.exec_cmd "playerctl play-pause"))
      (bind' "XF86AudioNext" (dsp.exec_cmd "playerctl next"))
      (bind' "XF86AudioPrev" (dsp.exec_cmd "playerctl previous"))
    ]}
  '';
}
