-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")
---------------------
---- KEYBINDINGS ----
---------------------

local terminal = "kitty"
local fileManager = "nautilus"

o.bind("SUPER + E", "File manager", { omarchy = fileManager })
-- o.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("omarchy-launch-browser"))
--
o.bind("SUPER + SHIFT + Y", "YouTube", { webapp = "https://youtube.com/" })

hl.unbind("SUPER + CTRL + W")
o.rebind("SUPER + W", "Network", "omarchy-shell shell toggle omarchy.network")
hl.unbind("SUPER + K")
hl.unbind("SUPER + H")
hl.unbind("SUPER + L")
hl.unbind("SUPER + J")
hl.unbind("SUPER + F")
hl.unbind("SUPER + ALT + F")

-- o.bind("SUPER + Q", hl.dsp.window.close())
-- o.bind("SUPER + SHIFT + K", hl.dsp.exec_cmd("omarchy-menu-keybindings"))
--
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
--
o.rebind("SUPER + SHIFT + SPACE", "Omarchy menu", "omarchy-menu toggle")
o.bind_toggle("SUPER + SHIFT + M", "Toggle top bar", "bar")

o.bind("XF86AudioRaiseVolume", "Volume up", "omarchy-audio-output-volume raise", { locked = false, repeating = true })
o.bind("XF86AudioLowerVolume", "Volume down", "omarchy-audio-output-volume lower", { locked = false, repeating = true })


--
-- o.bind("SUPER + SUPER_L", hl.dsp.window.drag(), { mouse = true })
-- o.bind("SUPER + ALT_L", hl.dsp.window.resize(), { mouse = true })
--
-- o.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("fullscreen, 0"))

-- o.gesture({
-- 	fingers = 2,
-- 	direction = "pinch",
-- 	action = "cursorZoom",
-- 	zoom_level = 2,
-- 	mode = "live",
-- 	disable_inhibit = true,
-- })
--
-- o.gesture({ fingers = 2, direction = "pinchin", action = "cursorZoom", zoom_level = 2.0, mode = "mult" })
-- o.gesture({ fingers = 2, direction = "pinchout", action = "cursorZoom", zoom_level = 1, mode = "live" })

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = 'flea --gui' })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
-- flea --default: end.

-- flea --picker: begin. Written by `flea --picker`; `flea --picker off` removes the block whole.
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.
