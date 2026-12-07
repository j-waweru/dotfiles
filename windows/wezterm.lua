
local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- =========================================================
-- FONT
-- =========================================================
config.font = wezterm.font_with_fallback({
"MesloLGS Nerd Font Mono",
    "JetBrainsMono Nerd Font Mono",
   -- "Segoe UI Emoji",
})

config.font_size = 16.0
config.line_height = 1.0

-- =========================================================
-- COLOR SCHEME — AYU
-- =========================================================
config.color_scheme = "Ayu"

-- =========================================================
-- BACKGROUND IMAGE
-- =========================================================
-- Change this to your actual Windows wallpaper path.
config.window_background_image = "C:\\Users\\maggie\\Pictures\\Wallpapers\\desktopblur.jpg"

config.window_background_image_hsb = {
    brightness = 0.10,
    hue = 1.0,
    saturation = 0.9,
}

config.window_background_opacity = 0.95
config.text_background_opacity = 1.0

-- =========================================================
-- WINDOW
-- =========================================================
config.initial_cols = 120
config.initial_rows = 40

config.window_padding = {
    left = 10,
    right = 10,
    top = 10,
    bottom = 10,
}

config.window_decorations = "TITLE | RESIZE"
config.window_close_confirmation = "NeverPrompt"
config.enable_tab_bar = true

-- =========================================================
-- CURSOR
-- =========================================================
config.default_cursor_style = "BlinkingBar"
config.cursor_blink_rate = 500
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"

-- =========================================================
-- TAB BAR
-- =========================================================
config.tab_bar_at_bottom = false
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.tab_max_width = 40

config.colors = {
    foreground = "#e6e1cf",
    background = "#0f1419",

    cursor_bg = "#e6b450",
    cursor_fg = "#0f1419",
    cursor_border = "#e6b450",

    selection_bg = "#33404d",
    selection_fg = "#e6e1cf",

    scrollbar_thumb = "#3e4b59",

    split = "#3e4b59",

    ansi = {
        "#0f1419",
        "#f07178",
        "#aad94c",
        "#e6b450",
        "#59c2ff",
        "#d2a6ff",
        "#95e6cb",
        "#e6e1cf",
    },

    brights = {
        "#5c6773",
        "#f07178",
        "#aad94c",
        "#ffb454",
        "#59c2ff",
        "#d2a6ff",
        "#95e6cb",
        "#ffffff",
    },

    tab_bar = {
        background = "#0f1419",

        active_tab = {
            bg_color = "#e6b450",
            fg_color = "#0f1419",
            intensity = "Bold",
        },

        inactive_tab = {
            bg_color = "#1a222b",
            fg_color = "#a6b0bd",
        },

        inactive_tab_hover = {
            bg_color = "#2d3743",
            fg_color = "#e6e1cf",
        },

        new_tab = {
            bg_color = "#0f1419",
            fg_color = "#e6b450",
        },

        new_tab_hover = {
            bg_color = "#1a222b",
            fg_color = "#ffb454",
        },
    },
}

-- Custom minimal tab bar
wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
    local title = tab.tab_title

    if title and title ~= "" then
        title = title
    else
        title = tab.active_pane.title
    end

    title = wezterm.truncate_right(title, max_width - 4)

    if tab.is_active then
        return {
            { Background = { Color = "#e6b450" } },
            { Foreground = { Color = "#0f1419" } },
            { Attribute = { Intensity = "Bold" } },
            { Text = "  " .. title .. "  " },
        }
    else
        return {
            { Background = { Color = "#1a222b" } },
            { Foreground = { Color = "#a6b0bd" } },
            { Text = "  " .. title .. "  " },
        }
    end
end)

-- =========================================================
-- PERFORMANCE
-- =========================================================
config.max_fps = 60
config.animation_fps = 60
config.front_end = "WebGpu"

-- =========================================================
-- BELL
-- =========================================================
config.audible_bell = "Disabled"

-- =========================================================
-- MOUSE
-- =========================================================
config.hide_mouse_cursor_when_typing = true

-- =========================================================
-- SCROLLBACK
-- =========================================================
config.scrollback_lines = 10000

-- =========================================================
-- SHELL
-- =========================================================
-- Windows default shell is used automatically.
config.default_prog = {
    "pwsh.exe",
    "-NoLogo",
}

-- =========================================================
-- KEYBINDINGS
-- =========================================================
config.keys = {
    -- Ctrl+Backspace sends Ctrl+W (delete previous word in shell)
    {
        key = "Backspace",
        mods = "CTRL",
        action = wezterm.action.SendString("\x17"),
    },

    -- New OS window
    {
        key = "Enter",
        mods = "CTRL|SHIFT",
        action = wezterm.action.SpawnWindow,
    },

    -- New tab
    {
        key = "t",
        mods = "CTRL|SHIFT",
        action = wezterm.action.SpawnTab("CurrentPaneDomain"),
    },

    -- Vertical split (side by side)
    {
        key = "v",
        mods = "CTRL|ALT",
        action = wezterm.action.SplitVertical({
            domain = "CurrentPaneDomain",
        }),
    },

    -- Horizontal split (stacked)
    {
        key = "h",
        mods = "CTRL|ALT",
        action = wezterm.action.SplitHorizontal({
            domain = "CurrentPaneDomain",
        }),
    },

    -- Pane navigation
    {
        key = "h",
        mods = "CTRL|SHIFT",
        action = wezterm.action.ActivatePaneDirection("Left"),
    },

    {
        key = "l",
        mods = "CTRL|SHIFT",
        action = wezterm.action.ActivatePaneDirection("Right"),
    },

    {
        key = "k",
        mods = "CTRL|SHIFT",
        action = wezterm.action.ActivatePaneDirection("Up"),
    },

    {
        key = "j",
        mods = "CTRL|SHIFT",
        action = wezterm.action.ActivatePaneDirection("Down"),
    },

    -- Font size
    {
        key = "=",
        mods = "CTRL",
        action = wezterm.action.IncreaseFontSize,
    },

    {
        key = "-",
        mods = "CTRL",
        action = wezterm.action.DecreaseFontSize,
    },

    -- Reset font size
    {
        key = "0",
        mods = "CTRL",
        action = wezterm.action.ResetFontSize,
    },
}

-- =========================================================
-- FINAL
-- =========================================================
return config
