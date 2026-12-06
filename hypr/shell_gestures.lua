-- macOS-style trackpad gestures for Glass Arch
local M = {}

-- works with 3 or 4 fingers (Apple does both depending on version)
local FINGER_SETS = { 3 }
-- commands for gestures that need your shell; left empty until we wire them
local LAUNCHER_CMD = ""
local OVERVIEW_CMD = [[hyprctl dispatch 'hl.plugin.scrolloverview.overview("toggle all")']]

local function notify(text)
  pcall(function()
    hl.notification.create({ text = text, timeout = 3000 })
  end)
end

local function add(spec)
  local ok, err = pcall(hl.gesture, spec)
  if not ok then
    print("shell_gestures: could not add " .. tostring(spec.direction) .. " x" .. tostring(spec.fingers) .. ": " .. tostring(err))
  end
end

local function run(cmd)
  return function()
    local ok = pcall(hl.exec_cmd, cmd)
    if not ok then
      notify("Gesture command failed")
    end
  end
end

local function show_desktop()
  local ok, err = pcall(function()
    hl.dispatch(hl.dsp.workspace.toggle_special("desktop"))
  end)
  if not ok then
    notify("Show desktop failed: " .. tostring(err))
  end
end

function M.setup()
  for _, f in ipairs(FINGER_SETS) do
    -- swipe between desktops, follows your fingers
    add({ fingers = f, direction = "horizontal", action = "workspace" })
    -- show desktop: swipe down
    add({ fingers = f, direction = "down", action = show_desktop })
    -- mission control: swipe up
    if OVERVIEW_CMD ~= "" then
      add({ fingers = f, direction = "up", action = run(OVERVIEW_CMD) })
    end
    -- launchpad: pinch in
    if LAUNCHER_CMD ~= "" then
      add({ fingers = f, direction = "pinchin", action = run(LAUNCHER_CMD) })
    end
  end
end

return M
