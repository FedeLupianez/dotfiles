-- Your keybinds. dms setup never overwrites this file.
-- Loaded after binds.lua: binding a stock key here replaces it, hl.unbind("SUPER + X") frees it.
-- Saving in the DMS keybind editor rewrites this file and keeps only hl.bind/hl.unbind lines.

hl.unbind("ALT + space")
hl.bind("ALT + space", hl.dsp.exec_cmd("dms ipc call spotlight toggle"), { description = "Default Launcher: Toggle" })
hl.unbind("Print")
hl.bind("Print", hl.dsp.exec_cmd("dms ipc call screenCaptureToolbar toggle"), { description = "Run Screenshot" })
hl.unbind("CTRL + SHIFT + T")
hl.bind(
	"CTRL + SHIFT + T",
	hl.dsp.exec_cmd("dms ipc call workspace-rename open"),
	{ description = "dms ipc call workspace-rename open" }
)
hl.unbind("ALT + B")
hl.bind("ALT + B", hl.dsp.exec_cmd("brave-origin"), { description = "brave" })
hl.unbind("ALT + C")
hl.bind("ALT + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.unbind("ALT + D")
hl.bind("ALT + D", hl.dsp.exec_cmd("rofi -show drun"))
hl.unbind("ALT + E")
hl.bind("ALT + E", hl.dsp.exec_cmd("nautilus"))
hl.unbind("ALT + G")
hl.bind("ALT + G", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.unbind("ALT + SHIFT + C")
hl.bind("ALT + SHIFT + C", hl.dsp.exec_cmd("~/.config/hypr/scripts/reload_hypr.sh"))
hl.unbind("ALT + SHIFT + Z")
hl.bind("ALT + SHIFT + Z", hl.dsp.exec_cmd("systemctl poweroff"))
hl.unbind("ALT + P")
hl.bind("ALT + P", hl.dsp.layout("pseudo"))
hl.unbind("CTRL + Ntilde")
hl.unbind("CTRL + SHIFT + R")
