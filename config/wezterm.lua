local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

-- appearance
config.font = wezterm.font_with_fallback({
	-- "GohuFont 14 Nerd Font Mono", -- font
	"0xProto Nerd Font Mono", -- font
	"Jetbrains Mono", -- fallback
	"Noto Color Emoji", -- icons
	"Symbols Nerd Font Mono", -- sumbols
})
config.font_size = 15

config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.initial_cols = 90
config.initial_rows = 25

-- colors
config.color_scheme = "Everforest Dark (Gogh)"

-- Hotkeys
config.keys = {
	-- { key = "Home", action = act.SendKey({ key = "a", mods = "CTRL" }) },
	-- { key = "End", action = act.SendKey({ key = "e", mods = "CTRL" }) },
	{ key = "PageUp", mods = "SHIFT", action = act.ScrollByPage(-0.5) },
	{ key = "PageDown", mods = "SHIFT", action = act.ScrollByPage(0.5) },
}

-- startup
wezterm.on("gui-startup", function()
	-- wezterm.window.set_position(400, 400)
end)
return config
