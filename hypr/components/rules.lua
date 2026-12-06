hl.window_rule({
	match = { class = "satty" },
	float = true,
	center = true,
	animation = "fade",
})

hl.window_rule({
	match = { class = "Rofi" },
	float = true,
	animation = "workspaces",
})

-- Picture-in-Picture / pop-out video windows across apps.
-- Float, pin to every workspace, keep above normal windows, don't steal focus.
-- (Hyprland match values are full-match RE2 regexes.)
local PIP_TITLE = "(?i)picture[ -]in[ -]picture|bild-im-bild|imagen en imagen|image dans l'image|immagine nell'immagine|pip mode"

hl.window_rule({
	name = "popout-pip",
	match = { title = PIP_TITLE },
	float = true,
	pin = true,
	no_initial_focus = true,
	animation = "fade",
})

-- Zen's other pop-outs: "Little Zen" mini windows and the URL-bar-only one.
-- Titles are "Little Zen" or "<page title> — Little Zen".
hl.window_rule({
	name = "popout-little-zen",
	match = { class = "zen", title = "Little Zen|.* — Little Zen" },
	float = true,
	pin = true,
	no_initial_focus = true,
	animation = "fade",
})

-- Safety net: if the title arrives after the window is mapped, enforce the
-- same behaviour at runtime so pop-outs still float and follow workspaces.
local function is_popout(win)
	if not win then
		return false
	end
	local title = win.title or win.initial_title or ""
	if title:match("^[Pp]icture[ %-]in[ %-][Pp]icture$") then
		return true
	end
	local lower = title:lower()
	if lower == "bild-im-bild"
		or lower == "imagen en imagen"
		or lower == "image dans l'image"
		or lower == "immagine nell'immagine"
		or lower == "pip mode" then
		return true
	end
	local class = win.class or win.initial_class
	return class == "zen" and (title == "Little Zen" or title:match(" — Little Zen$") ~= nil)
end

local function pin_popout(win)
	if not is_popout(win) then
		return
	end
	hl.dispatch(hl.dsp.window.float({ window = win, action = "enable" }))
	hl.dispatch(hl.dsp.window.pin({ window = win, action = "enable" }))
end

hl.on("window.open", pin_popout)
hl.on("window.title", pin_popout)

hl.window_rule({
	name = "neovim",
	match = { class = "nvim" },
	border_size = 0,
	scrolling_width = 1,
	rounding = 0,
	opacity = "1.0 override 1.0 override",
	immediate = true,
})

hl.window_rule({
	name = "codeoss",
	match = { class = "code%-oss" },
	scrolling_width = 1,
	opacity = "1.0 override 1.0 override",
	rounding = 0,
	immediate = true,
})

hl.window_rule({
	match = { class = "kitty" },
	scrolling_width = 0.5,
	rounding = 12,
	border_size = 0,
})

hl.window_rule({
	match = { class = "firefox%-developer%-edition" },
	scrolling_width = 0.8,
	opacity = "1.0 override 1.0 override",
})

hl.window_rule({
	match = { class = "gamescope" },
	fullscreen = true,
	border_size = 0,
	no_blur = true,
	no_shadow = true,
	no_dim = true,
	rounding = 0,
	immediate = true,
	xray = false,
	content = "game",
	no_vrr = false,
})

hl.window_rule({
	match = { class = "wlogout" },
	float = true,
	fullscreen = true,
	animation = "fade",
})

hl.window_rule({
	match = { class = "hyprlock" },
	fullscreen = true,
	animation = "fade",
})

hl.window_rule({
	match = { class = "org.gnome.polkit%-gnome%-authentication%-agent%-1" },
	float = true,
	center = true,
	stay_focused = true,
	animation = "fade",
})

hl.window_rule({
	match = { float = true },
	rounding = 10,
	border_size = 2,
})

hl.window_rule({
	match = { fullscreen = true },
	border_size = 0,
	rounding = 0,
	no_blur = true,
	no_shadow = true,
	no_dim = true,
	sync_fullscreen = true,
})

hl.window_rule({
	match = { class = "org.gnome.Nautilus" },
	float = true,
	animation = "fade",
	size = { 900, 600 },
	center = true,
})


hl.window_rule({
	match = { class = "krunner" },
	rounding = 16,
	border_size = 0,
	opacity = "0.9 override 0.85 override",
	animation = "slide top",
})
