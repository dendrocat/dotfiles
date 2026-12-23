local mod = "SUPER"

local qsIpc = "qs ipc call "

-- Base apps
hl.bind(mod .. " + Return",		hl.dsp.exec_cmd(TERMINAL),				{ description = "Open terminal" })
hl.bind(mod .. " + B",			hl.dsp.exec_cmd(BROWSER),				{ description = "Open browser" })
hl.bind(mod .. " + SHIFT + B",	hl.dsp.exec_cmd(ALT_BROWSER),			{ description = "Open alternative browser" })
hl.bind(mod .. " + E",			hl.dsp.exec_cmd(FILE_MANAGER),			{ description = "Open filemanager" })
hl.bind(mod .. " + SPACE",		hl.dsp.exec_cmd(LAUNCHER .. " drun"),	{ description = "Open application laucher" })

-- Window focus
hl.bind(mod .. " + H", hl.dsp.layout("focus l"),		{ description = "Move focus left" })
hl.bind(mod .. " + L", hl.dsp.layout("focus r"),		{ description = "Move focus right" })
hl.bind(mod .. " + K", hl.dsp.focus({direction = "u"}),	{ description = "Move focus up" })
hl.bind(mod .. " + J", hl.dsp.focus({direction = "d"}),	{ description = "Move focus down" })

-- Widnow resize
hl.bind(mod .. " + R",	hl.dsp.layout("colresize -conf"),								{ repeating = true, description = "Resize column" })
hl.bind(mod .. " + CTRL + L",	hl.dsp.window.resize({ x = 100,	 y = 0,		relative = true }),	{ repeating = true, description = "Increase window width with keyboard" })
hl.bind(mod .. " + CTRL + H",	hl.dsp.window.resize({ x = -100, y = 0,		relative = true }),	{ repeating = true, description = "Reduce window width with keyboard" })
hl.bind(mod .. " + CTRL + K",	hl.dsp.window.resize({ x = 0,	 y = 100,	relative = true }),	{ repeating = true, description = "Increase window height with keyboard" })
hl.bind(mod .. " + CTRL + J",	hl.dsp.window.resize({ x = 0,	 y = -100,	relative = true }),	{ repeating = true, description = "Reduce window height with keyboard" })

-- Window swap
hl.bind(mod .. " + SHIFT + L", hl.dsp.layout("consume_or_expel next"),	{ description = "Swap tiled window right" })
hl.bind(mod .. " + SHIFT + H", hl.dsp.layout("consume_or_expel prev"),	{ description = "Swap tiled window left" })
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "u" }), { description = "Swap tiled window up" })
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "d" }), { description = "Swap tiled window down" })

-- Switch workspace
for i = 1, 10 do
	local key = i % 10
	hl.bind(mod .. " + " .. key,		 hl.dsp.focus({ workspace = i }),		{ description = "Focus on workspace " .. i })
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end
hl.bind(mod .. " + mouse_up",	hl.dsp.focus({ workspace = "r-1" }),	{ description = "Focus on previous workspace" })
hl.bind("mouse:276",			hl.dsp.focus({ workspace = "r-1" }),	{ description = "Focus on previous workspace" })
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "r+1" }),	{ description = "Focus on next workspace" })
hl.bind("mouse:275",			hl.dsp.focus({ workspace = "r+1" }),	{ description = "Focus on next workspace" })

-- Window mods
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),	{ description = "Toggle Fullscreen" })
hl.bind(mod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),		{ description = "Toggle Maximize Window" })
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }),								{ description = "Toggle Floating" })
hl.bind(mod .. " + C", hl.dsp.window.center(),													{ description = "Center floating window" })

-- Close window
hl.bind(mod .. " + Q", hl.dsp.window.close())

-- Mouse
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),							{ mouse = true, description = "Move window with the left mouse" })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(),							{ mouse = true, description = "Resize window with the right mouse" })
hl.bind(mod .. " + mouse:274", hl.dsp.window.resize({ keep_aspect_ratio = 1 }), { mouse = true, description = "Resize with aspect ratio window with the middle mouse" })

-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(qsIpc .. "audio increment"),	{ locked = true, repeating = true, description = "Increment volume" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(qsIpc .. "audio decrement"),	{ locked = true, repeating = true, description = "Decrement volume" })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(qsIpc .. "audio mute"),			{ locked = true, repeating = true, description = "Mute audio" })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(qsIpc .. "micro mute"),			{ locked = true, repeating = true, description = "Mute microphone" })

-- Brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(qsIpc .. "brightness increment"),	{ locked = true, repeating = true, description = "Increment brightness" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(qsIpc .. "brightness decrement"),	{ locked = true, repeating = true, description = "Decrement brightness" })

-- Screenshot
hl.bind("Print", function()
	local mon = hl.get_active_monitor()
	local n = mon and mon.id or 0
	hl.exec_cmd("flameshot screen --number " .. n .. " --edit")
end, { description = "Take screenshot" })

-- Lock screen
hl.bind(mod .. " + F10", hl.dsp.exec_cmd(qsIpc .. "session lock"), { description = "Lock screen" })

-- Cliphistory
hl.bind(mod .. " + V", hl.dsp.exec_cmd(LAUNCHER .. " cliphist"), { description = "Open clipboard history" })

-- Powermenu
hl.bind(mod .. " + P", hl.dsp.exec_cmd(LAUNCHER .. " powermenu"), { description = "Open powermenu"})
