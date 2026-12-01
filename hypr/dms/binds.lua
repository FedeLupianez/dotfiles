-- DMS default keybinds (Hyprland 0.55+ Lua)

-- === Application Launchers ===
hl.bind("ALT + Less", hl.dsp.exec_cmd("alacritty"))
hl.bind("ALT + space", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind("ALT + space", hl.dsp.exec_cmd("dms ipc call spotlight-bar toggle"))
hl.bind("ALT + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind("ALT + M", hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))
hl.bind("ALT + comma", hl.dsp.exec_cmd("dms ipc call settings focusOrToggle"))
hl.bind("ALT + N", hl.dsp.exec_cmd("dms ipc call notifications toggle"))
hl.bind("ALT + SHIFT + N", hl.dsp.exec_cmd("dms ipc call notepad toggle"))
hl.bind("ALT + Y", hl.dsp.exec_cmd("dms ipc call dash toggle wallpaper"))
hl.bind("ALT + TAB", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))
hl.bind("ALT + O", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))
hl.bind("ALT + X", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

-- === Cheat sheet
hl.bind("ALT + SHIFT + Slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))

-- === Security ===
hl.bind("ALT + CTRL + L", hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind("ALT + SHIFT + E", hl.dsp.exit())
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))

-- === Audio Controls ===
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("dms ipc call audio increment 3"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("dms ipc call audio decrement 3"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("dms ipc call audio mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("dms ipc call audio micmute"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("dms ipc call mpris previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("dms ipc call mpris next"), { locked = true })
hl.bind(
	"CTRL + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("dms ipc call mpris increment 3"),
	{ locked = true, repeating = true }
)
hl.bind(
	"CTRL + XF86AudioLowerVolume",
	hl.dsp.exec_cmd("dms ipc call mpris decrement 3"),
	{ locked = true, repeating = true }
)

-- === Brightness Controls ===
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd([[dms ipc call brightness increment 5 ""]]),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd([[dms ipc call brightness decrement 5 ""]]),
	{ locked = true, repeating = true }
)

-- === Window Management ===
hl.bind("ALT + Q", hl.dsp.window.close())
hl.bind("ALT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind("ALT + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("ALT + SHIFT + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind("ALT + W", hl.dsp.group.toggle())
hl.bind("ALT + SHIFT + W", hl.dsp.exec_cmd("dms ipc call window-rules toggle"))

-- === Focus Navigation ===
hl.bind("ALT + left", hl.dsp.focus({ direction = "l" }))
hl.bind("ALT + down", hl.dsp.focus({ direction = "d" }))
hl.bind("ALT + up", hl.dsp.focus({ direction = "u" }))
hl.bind("ALT + right", hl.dsp.focus({ direction = "r" }))
hl.bind("ALT + H", hl.dsp.focus({ direction = "l" }))
hl.bind("ALT + J", hl.dsp.focus({ direction = "d" }))
hl.bind("ALT + K", hl.dsp.focus({ direction = "u" }))
hl.bind("ALT + L", hl.dsp.focus({ direction = "r" }))

-- === Window Movement ===
hl.bind("ALT + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind("ALT + SHIFT + down", hl.dsp.window.move({ direction = "d" }))
hl.bind("ALT + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind("ALT + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind("ALT + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind("ALT + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind("ALT + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind("ALT + SHIFT + L", hl.dsp.window.move({ direction = "r" }))

-- === Column Navigation ===
hl.bind("ALT + Home", hl.dsp.focus({ window = "first" }))
hl.bind("ALT + End", hl.dsp.focus({ window = "last" }))

-- === Monitor Navigation ===
hl.bind("ALT + CTRL + left", hl.dsp.focus({ monitor = "l" }))
hl.bind("ALT + CTRL + right", hl.dsp.focus({ monitor = "r" }))
hl.bind("ALT + CTRL + H", hl.dsp.focus({ monitor = "l" }))
hl.bind("ALT + CTRL + J", hl.dsp.focus({ monitor = "d" }))
hl.bind("ALT + CTRL + K", hl.dsp.focus({ monitor = "u" }))
hl.bind("ALT + CTRL + L", hl.dsp.focus({ monitor = "r" }))

-- === Move to Monitor ===
hl.bind("ALT + SHIFT + CTRL + left", hl.dsp.window.move({ monitor = "l" }))
hl.bind("ALT + SHIFT + CTRL + down", hl.dsp.window.move({ monitor = "d" }))
hl.bind("ALT + SHIFT + CTRL + up", hl.dsp.window.move({ monitor = "u" }))
hl.bind("ALT + SHIFT + CTRL + right", hl.dsp.window.move({ monitor = "r" }))
hl.bind("ALT + SHIFT + CTRL + H", hl.dsp.window.move({ monitor = "l" }))
hl.bind("ALT + SHIFT + CTRL + J", hl.dsp.window.move({ monitor = "d" }))
hl.bind("ALT + SHIFT + CTRL + K", hl.dsp.window.move({ monitor = "u" }))
hl.bind("ALT + SHIFT + CTRL + L", hl.dsp.window.move({ monitor = "r" }))

-- === Workspace Navigation ===
hl.bind("ALT + Page_Down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("ALT + Page_Up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("ALT + U", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("ALT + I", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("ALT + CTRL + down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("ALT + CTRL + up", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("ALT + CTRL + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("ALT + CTRL + I", hl.dsp.window.move({ workspace = "e-1" }))

-- === Workspace Management ===
hl.bind("CTRL + SHIFT + R", hl.dsp.exec_cmd("dms ipc call workspace-rename open"))

-- === Move Workspaces ===
hl.bind("ALT + SHIFT + Page_Down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("ALT + SHIFT + Page_Up", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("ALT + SHIFT + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("ALT + SHIFT + I", hl.dsp.window.move({ workspace = "e-1" }))

-- === Mouse Wheel Navigation ===
hl.bind("ALT + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("ALT + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("ALT + CTRL + mouse_down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("ALT + CTRL + mouse_up", hl.dsp.window.move({ workspace = "e-1" }))

-- === Touchpad Gestures ===
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- === Numbered Workspaces ===
hl.bind("ALT + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind("ALT + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind("ALT + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind("ALT + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind("ALT + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind("ALT + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind("ALT + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind("ALT + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind("ALT + 9", hl.dsp.focus({ workspace = "9" }))

-- === Move to Numbered Workspaces ===
hl.bind("ALT + SHIFT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind("ALT + SHIFT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind("ALT + SHIFT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind("ALT + SHIFT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind("ALT + SHIFT + 5", hl.dsp.window.move({ workspace = "5" }))
hl.bind("ALT + SHIFT + 6", hl.dsp.window.move({ workspace = "6" }))
hl.bind("ALT + SHIFT + 7", hl.dsp.window.move({ workspace = "7" }))
hl.bind("ALT + SHIFT + 8", hl.dsp.window.move({ workspace = "8" }))
hl.bind("ALT + SHIFT + 9", hl.dsp.window.move({ workspace = "9" }))

-- === Column Management ===
hl.bind("ALT + bracketleft", hl.dsp.layout("preselect l"))
hl.bind("ALT + bracketright", hl.dsp.layout("preselect r"))

-- === Sizing & Layout ===
hl.bind("ALT + R", hl.dsp.layout("togglesplit"))
hl.bind("ALT + CTRL + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "set" }))

-- === Move/resize windows with mainMod + LMB/RMB and dragging ===
hl.bind("ALT + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
hl.bind("ALT + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

hl.bind(
	"ALT + code:20",
	hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
	{ description = "Expand window left" }
)
hl.bind(
	"ALT + code:21",
	hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
	{ description = "Shrink window left" }
)

-- === Manual Sizing ===
hl.bind("ALT + minus", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })
hl.bind("ALT + equal", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
hl.bind("ALT + SHIFT + minus", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind("ALT + SHIFT + equal", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })

-- === Screenshots ===
hl.bind("Print", hl.dsp.exec_cmd("dms screenshot"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("dms screenshot full"))
hl.bind("ALT + Print", hl.dsp.exec_cmd("dms screenshot window"))

-- === Display Profiles ===
hl.bind("ALT + P", hl.dsp.exec_cmd("dms ipc outputs cycleProfile"))

-- === System Controls ===
hl.bind("ALT + SHIFT + P", hl.dsp.dpms({ action = "toggle" }))
