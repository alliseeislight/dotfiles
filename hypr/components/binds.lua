local M = "SUPER"

-- Toggle float: when entering float mode, resize to 3/4 and center
hl.bind(M .. " + RETURN", function()
	os.execute(os.getenv("HOME") .. "/.config/hypr/scripts/toggle_float.sh >/tmp/toggle_float_exec.log 2>&1 &")
end)
hl.bind(M .. " + B", hl.dsp.exec_cmd("zen-browser"))
hl.bind(M .. " + E", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/glass-files-open"))
hl.bind(M .. " + W", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/cycle_wall.sh"))

hl.bind(M .. " + Q", hl.dsp.window.close(), { repeating = true })
hl.bind(M .. " + SHIFT + Q", hl.dsp.exec_cmd("hyprctl activewindow | grep pid | tr -d 'pid:' | xargs kill"))
hl.bind(M .. " + CTRL + R", hl.dsp.exec_cmd("hyprctl reload"))

hl.bind(M .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind(M .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(M .. " + T", hl.dsp.exec_cmd("kitty"))

-- Handy speech-to-text (toggle): works cross-app via Hyprland global bind
hl.bind(M .. " + H", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/handy-toggle"))
hl.bind(M .. " + P", hl.dsp.window.pin())

hl.bind(M .. " + left", hl.dsp.focus({ direction = "left" }), { repeating = true })
hl.bind(M .. " + right", hl.dsp.focus({ direction = "right" }), { repeating = true })
hl.bind(M .. " + up", hl.dsp.focus({ direction = "up" }), { repeating = true })
hl.bind(M .. " + down", hl.dsp.focus({ direction = "down" }), { repeating = true })

hl.bind(M .. " + SHIFT + right", hl.dsp.layout("colresize +0.05"), { repeating = true })
hl.bind(M .. " + SHIFT + left", hl.dsp.layout("colresize -0.05"), { repeating = true })

hl.bind(M .. " + ALT + left", hl.dsp.layout("swapcol l"), { repeating = true })
hl.bind(M .. " + ALT + right", hl.dsp.layout("swapcol r"), { repeating = true })

hl.bind(M .. " + CTRL + left", hl.dsp.layout("move -col"), { repeating = true })
hl.bind(M .. " + CTRL + right", hl.dsp.layout("move +col"), { repeating = true })

hl.bind(M .. " + CTRL + C", hl.dsp.layout("center"))
hl.bind(M .. " + CTRL + F", hl.dsp.layout("fit active"))
hl.bind(M .. " + CTRL + A", hl.dsp.layout("fit all"))
hl.bind(M .. " + CTRL + V", hl.dsp.layout("fit visible"))
hl.bind(M .. " + CTRL + E", hl.dsp.layout("fit expand"))

hl.bind(M .. " + bracketleft", hl.dsp.layout("colresize -conf"), { repeating = true })
hl.bind(M .. " + bracketright", hl.dsp.layout("colresize +conf"), { repeating = true })

hl.bind(M .. " + J", hl.dsp.layout("swapcol l"))
hl.bind(M .. " + K", hl.dsp.layout("consume_or_expel prev"))

hl.bind(M .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(M .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(M .. " + D", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/popouts/popup.sh launcher"))
hl.bind(M .. " + N", hl.dsp.exec_cmd("swaync-client -t -sw"))

hl.bind("XF86PowerOff", hl.dsp.exec_cmd("wlogout -b 3 -T 300 -B 300"))
hl.bind("XF86ScreenSaver", hl.dsp.exec_cmd("glass-lock-qs"))

-- hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -q s +10%"), { repeating = true })
-- hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -q s 10%-"), { repeating = true })
hl.bind("code:238", hl.dsp.exec_cmd("brightnessctl -d smc::kbd_backlight s +10"))
hl.bind("code:237", hl.dsp.exec_cmd("brightnessctl -d smc::kbd_backlight s 10-"))

-- hl.bind(
-- 	"XF86AudioRaiseVolume",
-- 	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
-- 	{ repeating = true, locked = true }
-- )
-- hl.bind(
-- 	"XF86AudioLowerVolume",
-- 	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
-- 	{ repeating = true, locked = true }
-- )
-- hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true })

for i = 1, 9 do
	hl.bind(M .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(M .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i, silent = true }))
	hl.bind(M .. " + ALT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(M .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(M .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10, silent = true }))
hl.bind(M .. " + ALT + 0", hl.dsp.window.move({ workspace = 10 }))

hl.bind(M .. " + S", hl.dsp.workspace.toggle_special("scratch"))
hl.bind(M .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:scratch" }))

-- Window switcher (Glass Arch)
hl.bind("ALT + TAB", hl.dsp.exec_cmd([[gapplication action local.glass.daemon toggle "'switcher 0'"]]), { description = "Window switcher" })
hl.bind("SUPER + TAB", function()
	hl.plugin.scrolloverview.overview("toggle all")
end)


hl.bind("ALT + F7", hl.dsp.exec_cmd([[sh -c "pkill -x wlogout || wlogout -p layer-shell -b 5"]]))

hl.bind("SUPER + C", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/share/glass-notepad/toggle.sh"))

-- Lucent: frosted-glass launcher
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("lucent toggle"))
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("lucent hide"))

hl.bind("SUPER + V", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/popouts/popup.sh clipboard"))
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/popouts/popup.sh notes"))

hl.bind("SUPER + I", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/popouts/popup.sh settings"))

-- volume / brightness overlay (glass popup daemon)
local glass_popup = os.getenv("HOME") .. "/.config/hypr/scripts/popouts/popup.sh"
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(glass_popup .. " osd volume up"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(glass_popup .. " osd volume down"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(glass_popup .. " osd volume mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(glass_popup .. " osd brightness up"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(glass_popup .. " osd brightness down"), { repeating = true })

-- capture: screenshots + screen recording
hl.bind("Print", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/shot-full"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/shot-region"))
hl.bind(M .. " + R", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/rec-toggle"))
