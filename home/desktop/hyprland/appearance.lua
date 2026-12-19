
-- LOOK AND FEEL

hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 1,

        col = {
            active_border = {
                colors = {"rgba(33ccffee)", "rgba(00ff99ee)"},
                angle = 45,
            },
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 2,
        rounding_power = 2,
        active_opacity = 0.7,
        inactive_opacity = 0.8,

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- ANIMATION CURVES

-- Fast, responsive animations

hl.curve("easeOutQuint", {
    type = "bezier",
    points = { {0.22, 1}, {0.36, 1} }
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = { {0.65, 0.05}, {0.36, 1} }
})

hl.curve("linear", {
    type = "bezier",
    points = { {0, 0}, {1, 1} }
})

hl.curve("quick", {
    type = "bezier",
    points = { {0.25, 0}, {0.5, 1} }
})

-- Global animation speed
hl.animation({
    leaf = "global",
    enabled = true,
    speed = 7,
    bezier = "default"
})

-- Window animations
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint"
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
    style = "slide"
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 2,
    bezier = "linear",
    style = "fade"
})

-- Borders and fading
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint"
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 2,
    bezier = "quick"
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 2,
    bezier = "quick"
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2,
    bezier = "quick"
})

-- Layers
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint"
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 2,
    bezier = "easeOutQuint",
    style = "fade"
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 2,
    bezier = "linear",
    style = "fade"
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 2,
    bezier = "quick"
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 2,
    bezier = "quick"
})

-- Workspace switching
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
    style = "slide"
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
    style = "slide"
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 3,
    bezier = "easeOutQuint",
    style = "slide"
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 4,
    bezier = "quick"
})

-- LAYOUTS

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

-- MISCELLANEOUS

hl.config({
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },
})

-- LAYERS

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

