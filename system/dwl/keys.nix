{ bins }:
let
  b = mods: key: action: arg: "	{ ${mods}, XKB_KEY_${key}, ${action}, ${arg} },";
  spawn = cmd: ''SHCMD("${cmd}")'';
  qs = args: "${bins.quickshell} ipc call ${args}";
in
''
  /* Applications */
  ${b "MODKEY" "Return" "spawn" (spawn bins.st)}
  ${b "MODKEY" "grave" "togglequake" "{0}"}
  ${b "MODKEY" "e" "spawn" (spawn bins.thunar)}
  ${b "MODKEY" "space" "spawn" (spawn (qs "launcher toggle"))}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "v" "spawn" (spawn (qs "launcher clipboard"))}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "p" "spawn" (spawn (qs "launcher projects"))}
  ${b "MODKEY" "b" "spawn" (spawn bins.browser)}
  ${b "MODKEY" "x" "spawn" (spawn (qs "power toggle"))}
  ${b "MODKEY" "w" "spawn" (spawn (qs "wallpaper toggle"))}
  ${b "MODKEY" "n" "spawn" (spawn (qs "notifications toggle"))}

  /* VIM modes */
  ${b "MODKEY" "Escape" "spawn" (spawn (qs "bar setMode normal"))}
  ${b "MODKEY" "i" "spawn" (spawn (qs "bar setMode insert"))}
  ${b "MODKEY" "semicolon" "spawn" (spawn (qs "bar setMode command"))}

  /* Window controls */
  ${b "MODKEY" "q" "killclient" "{0}"}
  ${b "MODKEY" "t" "togglefloating" "{0}"}
  ${b "MODKEY" "f" "togglefullscreen" "{0}"}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "Return" "zoom" "{0}"}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "space" "setlayout" "{.ui = 0}"}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "f" "setlayout" "{.ui = 1}"}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "m" "setlayout" "{.ui = 2}"}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "s" "setlayout" "{.ui = 3}"}
  ${b "MODKEY" "comma" "focusstack" "{.i = -1}"}
  ${b "MODKEY" "period" "focusstack" "{.i = +1}"}

  /* Focus movement (focusdir patch) */
  ${b "MODKEY" "h" "focusdir" "{.ui = 0}"}
  ${b "MODKEY" "l" "focusdir" "{.ui = 1}"}
  ${b "MODKEY" "k" "focusdir" "{.ui = 2}"}
  ${b "MODKEY" "j" "focusdir" "{.ui = 3}"}

  /* Tags: Super+1..9 view, Super+Shift+1..9 move */
  TAGKEYS( XKB_KEY_1, 0),
  TAGKEYS( XKB_KEY_2, 1),
  TAGKEYS( XKB_KEY_3, 2),
  TAGKEYS( XKB_KEY_4, 3),
  TAGKEYS( XKB_KEY_5, 4),
  TAGKEYS( XKB_KEY_6, 5),
  TAGKEYS( XKB_KEY_7, 6),
  TAGKEYS( XKB_KEY_8, 7),
  TAGKEYS( XKB_KEY_9, 8),

  /* Actions */
  ${b "0" "Print" "spawn" (spawn "mkdir -p ~/Pictures && grim ~/Pictures/screenshot.png")}
  ${b "WLR_MODIFIER_SHIFT" "Print" "spawn" (spawn "mkdir -p ~/Pictures && grim -g \\\"$(slurp)\\\" ~/Pictures/selection.png")}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "l" "spawn" (spawn (qs "lock lock"))}
  ${b "MODKEY|WLR_MODIFIER_SHIFT" "m" "quit" "{0}"}
  ${b "WLR_MODIFIER_CTRL|WLR_MODIFIER_ALT" "BackSpace" "quit" "{0}"}

  /* Hardware keys */
  ${b "0" "XF86AudioRaiseVolume" "spawn" (spawn "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+")}
  ${b "0" "XF86AudioLowerVolume" "spawn" (spawn "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")}
  ${b "0" "XF86AudioMute" "spawn" (spawn "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")}
  ${b "0" "XF86AudioMicMute" "spawn" (spawn "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")}
  ${b "0" "XF86MonBrightnessUp" "spawn" (spawn "brightnessctl set 5%+")}
  ${b "0" "XF86MonBrightnessDown" "spawn" (spawn "brightnessctl set 5%-")}
  ${b "0" "XF86AudioPlay" "spawn" (spawn "playerctl play-pause")}
  ${b "0" "XF86AudioNext" "spawn" (spawn "playerctl next")}
  ${b "0" "XF86AudioPrev" "spawn" (spawn "playerctl previous")}
''
