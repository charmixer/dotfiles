-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

local act = wezterm.action

local theme = "Solarized (dark) (terminal.sexy)"
-- local defaultColor = wezterm.color.get_builtin_schemes()[theme]
local backgroundDefault = "1C1C2D"

-- This is where you actually apply your config choices.

config.color_scheme = theme
config.colors = {
	background = backgroundDefault,
}

config.use_fancy_tab_bar = true

-- or, changing the font size and color scheme.
config.font = wezterm.font("Fira Code", { weight = "Medium", stretch = "Normal", style = "Normal" })
config.font_size = 14

config.send_composed_key_when_left_alt_is_pressed = true
config.window_background_opacity = 0.9
config.macos_window_background_blur = 20

wezterm.on("toggle-opacity", function(window, pane)
	local overrides = window:get_config_overrides() or {}
	if not overrides.window_background_opacity then
		-- if no override is setup, override the default opacity value
		overrides.window_background_opacity = 1.0
	else
		-- if there is an override, make it nil so the opacity goes back to the default
		overrides.window_background_opacity = nil
	end
	window:set_config_overrides(overrides)
end)

wezterm.on("default-bg", function(window, pane)
	window:set_config_overrides({
		colors = {
			background = backgroundDefault,
		},
	})
end)

wezterm.on("dev-bg", function(window, pane)
	window:set_config_overrides({
		colors = {
			background = "081F0A",
		},
	})
end)

wezterm.on("prod-bg", function(window, pane)
	window:set_config_overrides({
		colors = {
			background = "3A110D",
		},
	})
end)

config.keys = {
	{ key = "h", mods = "CMD|SHIFT", action = act.MoveTabRelative(-1) },
	{ key = "l", mods = "CMD|SHIFT", action = act.MoveTabRelative(1) },
	{ key = "h", mods = "CMD", action = act.ActivateTabRelative(-1) },
	{ key = "l", mods = "CMD", action = act.ActivateTabRelative(1) },
	{ key = "1", mods = "META", action = wezterm.action.EmitEvent("default-bg") },
	{ key = "2", mods = "META", action = wezterm.action.EmitEvent("dev-bg") },
	{ key = "3", mods = "META", action = wezterm.action.EmitEvent("prod-bg") },
	{ key = "4", mods = "META", action = wezterm.action.EmitEvent("toggle-opacity") },
}

-- Finally, return the configuration to wezterm:
return config
