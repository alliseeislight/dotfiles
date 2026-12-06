local colors_ok, colors = pcall(dofile, os.getenv("HOME") .. "/.config/hypr/colors.lua")
if not colors_ok then
	colors = {
		background = "rgb(1a1a2e)",
		color4 = "rgb(566872)",
		color6 = "rgb(061820)",
	}
end

_G.wallust = colors

require("components.plugins")
require("components.environments")
require("components.monitors")
require("components.general")
require("components.glass")
require("components.keyboard")
require("components.cursor")
require("components.animations")
require("components.layouts")
require("components.rules")
require("components.binds")
require("components.autostart")

-- HyprMod managed settings
require("hyprland-gui")

-- Settings app overrides (blur, rounding, gaps)
pcall(dofile, os.getenv("HOME") .. "/.config/glass/hypr-user.lua")

-- glass-files managed begin
local ok, err = pcall(require, "components.glass-files")
if not ok then print("[glass-files] config skipped: " .. tostring(err)) end
-- glass-files managed end

-- macOS-style trackpad gestures
package.path = os.getenv("HOME") .. "/.config/hypr/?.lua;" .. package.path
do
  local ok, err = pcall(function() require("shell_gestures").setup() end)
  if not ok then print("shell_gestures failed: " .. tostring(err)) end
end

-- Glass Arch runtime settings (animations, blur, monitor)
do
  package.loaded["glass_runtime"] = nil
  local ok, err = pcall(require, "glass_runtime")
  if not ok then print("glass_runtime failed: " .. tostring(err)) end
end
