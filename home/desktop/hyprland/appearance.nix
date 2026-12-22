{ lib, ... }:
let
  theme = import ../../theme;
  lua = value: lib.generators.toLua { } value;
  config = args: "hl.config(${lua args})";
  curve = name: args: "hl.curve(${builtins.toJSON name}, ${lua args})";
  animation = args: "hl.animation(${lua args})";

  animations = [
    # Global animation speed
    {
      leaf = "global";
      enabled = true;
      speed = 7;
      bezier = "default";
    }
    # Window animations
    {
      leaf = "windows";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
    }
    {
      leaf = "windowsIn";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
      style = "slide";
    }
    {
      leaf = "windowsOut";
      enabled = true;
      speed = 2;
      bezier = "linear";
      style = "slide";
    }
    # Borders and fading
    {
      leaf = "border";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
    }
    {
      leaf = "fadeIn";
      enabled = true;
      speed = 2;
      bezier = "quick";
    }
    {
      leaf = "fadeOut";
      enabled = true;
      speed = 2;
      bezier = "quick";
    }
    {
      leaf = "fade";
      enabled = true;
      speed = 2;
      bezier = "quick";
    }
    # Layers
    {
      leaf = "layers";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
    }
    {
      leaf = "layersIn";
      enabled = true;
      speed = 2;
      bezier = "easeOutQuint";
      style = "fade";
    }
    {
      leaf = "layersOut";
      enabled = true;
      speed = 2;
      bezier = "linear";
      style = "fade";
    }
    {
      leaf = "fadeLayersIn";
      enabled = true;
      speed = 2;
      bezier = "quick";
    }
    {
      leaf = "fadeLayersOut";
      enabled = true;
      speed = 2;
      bezier = "quick";
    }
    # Workspace switching
    {
      leaf = "workspaces";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
      style = "slide";
    }
    {
      leaf = "workspacesIn";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
      style = "slide";
    }
    {
      leaf = "workspacesOut";
      enabled = true;
      speed = 3;
      bezier = "easeOutQuint";
      style = "slide";
    }
    {
      leaf = "zoomFactor";
      enabled = true;
      speed = 4;
      bezier = "quick";
    }
  ];
in
{
  xdg.configFile."hypr/appearance.lua".text = ''
    -- LOOK AND FEEL

    ${config {
      general = {
        gaps_in = 0;
        gaps_out = 0;
        border_size = 1;
        col = {
          active_border = "rgba(${theme.text}ff)";
          inactive_border = "rgba(${theme.border}aa)";
        };
        resize_on_border = true;
        allow_tearing = false;
        layout = "dwindle";
      };
      decoration = {
        rounding = 2;
        rounding_power = 2;
        active_opacity = 1;
        inactive_opacity = 1;
        shadow = {
          enabled = false;
          range = 4;
          render_power = 3;
          color = lib.generators.mkLuaInline "0xee${theme.bg}";
        };
        blur = {
          enabled = false;
          size = 3;
          passes = 1;
          vibrancy = 0.1696;
        };
      };
      animations.enabled = true;
    }}

    -- ANIMATION CURVES

    ${curve "easeOutQuint" {
      type = "bezier";
      points = [
        [
          0.22
          1
        ]
        [
          0.36
          1
        ]
      ];
    }}

    ${curve "easeInOutCubic" {
      type = "bezier";
      points = [
        [
          0.65
          0.05
        ]
        [
          0.36
          1
        ]
      ];
    }}

    ${curve "linear" {
      type = "bezier";
      points = [
        [
          0
          0
        ]
        [
          1
          1
        ]
      ];
    }}

    ${curve "quick" {
      type = "bezier";
      points = [
        [
          0.25
          0
        ]
        [
          0.5
          1
        ]
      ];
    }}

    ${lib.concatMapStringsSep "\n" animation animations}

    -- LAYOUTS

    ${config { dwindle.preserve_split = true; }}

    ${config { master.new_status = "master"; }}

    ${config { scrolling.fullscreen_on_one_column = true; }}

    -- MISCELLANEOUS

    ${config {
      misc = {
        force_default_wallpaper = -1;
        disable_hyprland_logo = false;
      };
    }}

    -- LAYERS

    ${config {
      layers.allow_new_top_layers_over_existing_fullscreen = true;
    }}
  '';
}
