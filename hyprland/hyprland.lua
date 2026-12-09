-- Monitor profiles.
local path = os.getenv("HOME") .. "/.local/state/hypr-profile"
local file = io.open(path, "r")
local profile = file and file:read("*l") or "home"

if file then
  file:close()
end

local home = profile == "home"

local external = home and "DP-1" or "HDMI-A-2"
local primary = home and external or "eDP-1"
local secondary = home and "eDP-1" or external

-- Monitors.
hl.monitor({
  output = external,
  mode = home and "1920x1080@144" or "preferred",
  position = home and "1920x0" or "0x0",
  scale = 1,
})

hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@165",
  position = home and "0x0" or "1920x0",
  scale = 1,
})

-- Workspace rules.
for i = 1, 10 do
  hl.workspace_rule({
    workspace = tostring(i),
    monitor = i == 1 and secondary or primary,
    default = i <= 2,
  })
end

-- Redistribute workspaces on reload.
hl.on("config.reloaded", function()
  for i = 1, 10 do
    local monitor = i == 1 and secondary or primary

    if hl.get_workspace(tostring(i)) and hl.get_monitor(monitor) then
      hl.dispatch(hl.dsp.workspace.move({
        workspace = tostring(i),
        monitor = monitor,
      }))
    end
  end
end)

-- Environment variables.
hl.env("GTK_IM_MODULE", "simple")

-- Input.
hl.config({
  input = {
    kb_layout = "br,us",
    kb_variant = "abnt2,",
  },
})

-- Keybinds.
local mod = "SUPER"

local directions = {
  h = { direction = "left",  x = -20, y = 0 },
  j = { direction = "down",  x = 0,   y = 20 },
  k = { direction = "up",    x = 0,   y = -20 },
  l = { direction = "right", x = 20,  y = 0 },
}

-- Applications.
hl.bind(mod .. " + T", hl.dsp.exec_cmd("ghostty"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("dfiles show"))
hl.bind(mod .. " + SHIFT + E", hl.dsp.exec_cmd("ghostty -e superfile"))

-- Window management.
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + Q", hl.dsp.window.kill())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())

-- Window navigation, movement and resizing.
for key, data in pairs(directions) do
  hl.bind(
    mod .. " + " .. key,
    hl.dsp.focus({
      direction = data.direction,
    })
  )

  hl.bind(
    mod .. " + SHIFT + " .. key,
    hl.dsp.window.move({
      direction = data.direction,
    })
  )

  hl.bind(
    mod .. " + CONTROL + " .. key,
    hl.dsp.window.resize({
      x = data.x,
      y = data.y,
      relative = true,
    }),
    {
      repeating = true,
    }
  )
end

-- Floating windows.
hl.bind(mod .. " + C", function()
  hl.dispatch(hl.dsp.window.float({
    action = "toggle",
  }))

  hl.dispatch(hl.dsp.window.resize({
    x = 1152,
    y = 648,
  }))

  hl.dispatch(hl.dsp.window.center())
end)

-- Mouse window management.
hl.bind(
  mod .. " + mouse:272",
  hl.dsp.window.drag(),
  {
    mouse = true,
  }
)

hl.bind(
  mod .. " + mouse:273",
  hl.dsp.window.resize(),
  {
    mouse = true,
  }
)

-- Relative workspace navigation.
for key, offset in pairs({ h = "-1", l = "+1" }) do
  hl.bind(
    mod .. " + ALT + " .. key,
    hl.dsp.focus({
      workspace = offset,
    })
  )

  hl.bind(
    mod .. " + ALT + SHIFT + " .. key,
    hl.dsp.window.move({
      workspace = offset,
      follow = true,
    })
  )
end

-- Absolute workspace navigation.
for i = 1, 10 do
  local key = tostring(i % 10)
  local workspace = tostring(i)

  hl.bind(
    mod .. " + " .. key,
    hl.dsp.focus({
      workspace = workspace,
    })
  )

  hl.bind(
    mod .. " + SHIFT + " .. key,
    hl.dsp.window.move({
      workspace = workspace,
      follow = true,
    })
  )
end

-- Special workspace.
hl.bind(
  mod .. " + M",
  hl.dsp.window.move({
    workspace = "special",
    follow = false,
  })
)

hl.bind(
  mod .. " + SHIFT + M",
  hl.dsp.workspace.toggle_special("")
)

-- Gestures.
hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})

-- Launchers.
hl.bind(
  mod .. " + RETURN",
  hl.dsp.exec_cmd("dms ipc call launcher toggle")
)

hl.bind(
  mod .. " + SHIFT + RETURN",
  hl.dsp.exec_cmd("dms ipc call launcher toggleWith files")
)

-- Window switcher.
hl.bind(
  "ALT + Tab",
  hl.dsp.exec_cmd("dms ipc call launcher toggleQuery '!'")
)

-- Keyboard layout.
hl.bind(
  mod .. " + SPACE",
  hl.dsp.exec_cmd("hyprctl switchxkblayout all next")
)

-- Screenshots.
hl.bind(
  "Print",
  hl.dsp.exec_cmd("dms ipc call quickCapture screenshot region edit")
)

hl.bind(
  "SHIFT + Print",
  hl.dsp.exec_cmd("dms ipc call quickCapture screenshot full copyAndSave")
)

hl.bind(
  "CTRL + Print",
  hl.dsp.exec_cmd("dms ipc call quickCapture toggle")
)

-- Dux controls.
hl.bind(
  mod .. " + X",
  hl.dsp.exec_cmd("dms ipc call powermenu toggle")
)

hl.bind(
  mod .. " + V",
  hl.dsp.exec_cmd("dms ipc call clipboard toggle")
)

hl.bind(
  mod .. " + N",
  hl.dsp.exec_cmd("dms ipc call notifications toggle")
)

hl.bind(
  mod .. " + SHIFT + N",
  hl.dsp.exec_cmd("dms ipc call control-center toggle")
)

hl.bind(
  mod .. " + SHIFT + D",
  hl.dsp.exec_cmd("dms ipc call settings toggle")
)

hl.bind(
  "CTRL + SHIFT + ESCAPE",
  hl.dsp.exec_cmd("dms ipc call processlist toggle")
)

hl.bind(
  mod .. " + SHIFT + X",
  hl.dsp.exec_cmd("dms ipc call lock lock")
)

-- Nix helpers.
hl.bind(
  mod .. " + ALT + C",
  hl.dsp.exec_cmd("ghostty -e zsh -ic nxcfg")
)

hl.bind(
  mod .. " + ALT + G",
  hl.dsp.exec_cmd("ghostty -e zsh -ic nxclrd")
)

hl.bind(
  mod .. " + ALT + U",
  hl.dsp.exec_cmd("ghostty -e zsh -ic nxupd")
)

-- Wallpaper cycling.
hl.bind(
  mod .. " + ALT + RIGHT",
  hl.dsp.exec_cmd("dms ipc call wallpaper next")
)

hl.bind(
  mod .. " + ALT + LEFT",
  hl.dsp.exec_cmd("dms ipc call wallpaper prev")
)

-- Audio.
hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("dms ipc call audio increment 5"),
  {
    repeating = true,
    locked = true,
  }
)

hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("dms ipc call audio decrement 5"),
  {
    repeating = true,
    locked = true,
  }
)

hl.bind(
  "XF86AudioMute",
  hl.dsp.exec_cmd("dms ipc call audio mute"),
  {
    repeating = false,
    locked = true,
  }
)

-- Brightness.
hl.bind(
  "XF86MonBrightnessUp",
  hl.dsp.exec_cmd('dms ipc call brightness increment 5 ""'),
  {
    repeating = true,
    locked = true,
  }
)

hl.bind(
  "XF86MonBrightnessDown",
  hl.dsp.exec_cmd('dms ipc call brightness decrement 5 ""'),
  {
    repeating = true,
    locked = true,
  }
)

-- Animations.
hl.config({
  animations = {
    enabled = true,
  },
})

hl.curve("easeOutExpo", {
  type = "bezier",
  points = {
    { 0.16, 1 },
    { 0.3, 1 },
  },
})

hl.curve("easeInOutCubic", {
  type = "bezier",
  points = {
    { 0.65, 0.05 },
    { 0.36, 1 },
  },
})

hl.curve("overshot", {
  type = "bezier",
  points = {
    { 0.05, 0.9 },
    { 0.1, 1.05 },
  },
})

hl.curve("smoothIn", {
  type = "bezier",
  points = {
    { 0.25, 0.1 },
    { 0.25, 1 },
  },
})

hl.animation({
  leaf = "windows",
  enabled = true,
  speed = 2.2,
  bezier = "easeOutExpo",
  style = "popin 94%",
})

hl.animation({
  leaf = "windowsOut",
  enabled = true,
  speed = 2,
  bezier = "easeInOutCubic",
  style = "popin 94%",
})

hl.animation({
  leaf = "windowsMove",
  enabled = true,
  speed = 2.2,
  bezier = "easeOutExpo",
})

hl.animation({
  leaf = "border",
  enabled = true,
  speed = 4,
  bezier = "default",
})

hl.animation({
  leaf = "fade",
  enabled = true,
  speed = 2.5,
  bezier = "smoothIn",
})

hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 2.5,
  bezier = "easeInOutCubic",
  style = "slide",
})

hl.animation({
  leaf = "specialWorkspace",
  enabled = true,
  speed = 2.5,
  bezier = "easeInOutCubic",
  style = "slidevert",
})

-- General.
hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 6,
    border_size = 2,
    layout = "dwindle",
    resize_on_border = true,
  },
})

-- Decoration.
hl.config({
  decoration = {
    rounding = 14,
    active_opacity = 1.0,
    inactive_opacity = 0.92,

    shadow = {
      enabled = true,
      range = 12,
      render_power = 3,
      color = "rgba(00000066)",
    },

    blur = {
      enabled = true,
      size = 5,
      passes = 2,
      new_optimizations = true,
      vibrancy = 0.1,
    },
  },
})

-- Dux generated configuration.
pcall(require, "dms.colors")
pcall(require, "dms.layout")
pcall(require, "dms.windowrules")

-- Dwindle layout.
hl.config({
  dwindle = {
    preserve_split = true,
    smart_resizing = true,
  },
})

-- Floating window rules.
hl.window_rule({
  match = {
    float = true,
  },

  size = {
    "60%",
    "60%",
  },

  center = true,
})
