-- WINDOW RULES

-- Float common utility dialogs
hl.window_rule({
    name = "float-dialogs",
    match = {
        title = "^(Open|Save|Preferences|Settings|File Upload|File Download).*",
    },
    float = true,
    center = true,
})

-- Float picture-in-picture windows
hl.window_rule({
    name = "picture-in-picture",
    match = {
        title = "^Picture-in-Picture$",
    },
    float = true,
    pin = true,
    keep_aspect_ratio = true,
})

-- Keep floating windows centered
hl.window_rule({
    name = "center-floating-windows",
    match = {
        float = true,
        title = "^(.+)$",
    },
    center = true,
    persistent_size = true,
})

-- Disable blur for floating windows
hl.window_rule({
    name = "no-blur-floating",
    match = {
        float = true,
    },
    no_blur = true,
})
