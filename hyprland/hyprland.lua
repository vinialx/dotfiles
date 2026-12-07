--monitors.
hl.monitor({
  output = "DP-1",
  mode = "1920x1080@144",
  position = "1920x0",
  scale = 1,
})

hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@165",
  position = "0x0",
  scale = 1,
})

--env variables.
hl.env("GTK_IM_MODULE", "simple")

--input.
hl.config({
  input = {
    kb_layout = "br,us",
    kb_variant = "abnt2,",
  },
})

--binds.
local mod = "SUPER"

--apps.
hl.bind(mod .. " + T", hl.dsp.exec_cmd("ghostty"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + Q", hl.dsp.exec_cmd("hyprctl dispatch forcekillactive"))
hl.bind(mod .. " + SHIFT + E", hl.dsp.exec_cmd("ghostty -e superfile"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("dfiles show"))

--floating.
hl.bind(mod .. " + C", function()
  hl.dispatch(
    hl.dsp.window.float({
      action = "toggle",
    })
  )

  hl.dispatch(
    hl.dsp.window.resize({
      x = 1152,
      y = 648,
    })
  )

  hl.dispatch(hl.dsp.window.center())
end)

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

--gesture
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

--launcher.
hl.bind(
  mod .. " + RETURN",
  hl.dsp.exec_cmd("dms ipc call launcher toggle")
)

--fullscreen.
hl.bind(
  mod .. " + F",
  hl.dsp.window.fullscreen()
)

--keyboard layout.
hl.bind(
  mod .. " + SPACE",
  hl.dsp.exec_cmd("hyprctl switchxkblayout all next")
)

--move windows.
hl.bind(
  mod .. " + SHIFT + h",
  hl.dsp.window.move({
    direction = "left",
  })
)

hl.bind(
  mod .. " + SHIFT + l",
  hl.dsp.window.move({
    direction = "right",
  })
)

hl.bind(
  mod .. " + SHIFT + k",
  hl.dsp.window.move({
    direction = "up",
  })
)

hl.bind(
  mod .. " + SHIFT + j",
  hl.dsp.window.move({
    direction = "down",
  })
)

--window focus.
hl.bind(
  mod .. " + h",
  hl.dsp.focus({
    direction = "left",
  })
)

hl.bind(
  mod .. " + l",
  hl.dsp.focus({
    direction = "right",
  })
)

hl.bind(
  mod .. " + k",
  hl.dsp.focus({
    direction = "up",
  })
)

hl.bind(
  mod .. " + j",
  hl.dsp.focus({
    direction = "down",
  })
)

--screenshot (quick capture plugin).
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

--workspaces.
hl.bind(
  mod .. " + ALT + h",
  hl.dsp.focus({
    workspace = "-1",
  })
)

hl.bind(
  mod .. " + ALT + l",
  hl.dsp.focus({
    workspace = "+1",
  })
)

hl.bind(
  mod .. " + SHIFT + LEFT",
  hl.dsp.window.move({
    workspace = "-1",
  })
)

hl.bind(
  mod .. " + SHIFT + RIGHT",
  hl.dsp.window.move({
    workspace = "+1",
  })
)

--special workspace.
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

--power menu.
hl.bind(
  mod .. " + X",
  hl.dsp.exec_cmd("dms ipc call powermenu toggle")
)

--clipboard.
hl.bind(
  mod .. " + V",
  hl.dsp.exec_cmd("dms ipc call clipboard toggle")
)

--notifications.
hl.bind(
  mod .. " + N",
  hl.dsp.exec_cmd("dms ipc call notifications toggle")
)

--control center.
hl.bind(
  mod .. " + SHIFT + N",
  hl.dsp.exec_cmd("dms ipc call control-center toggle")
)

--settings.
hl.bind(
  mod .. " + SHIFT + D",
  hl.dsp.exec_cmd("dms ipc call settings toggle")
)

--file search.
hl.bind(
  mod .. " + SHIFT + RETURN",
  hl.dsp.exec_cmd("dms ipc call launcher toggleWith files")
)

--task manager.
hl.bind(
  "CTRL + SHIFT + ESCAPE",
  hl.dsp.exec_cmd("dms ipc call processlist toggle")
)

--lock screen.
hl.bind(
  mod .. " + SHIFT + X",
  hl.dsp.exec_cmd("dms ipc call lock lock")
)

--nix helpers (previously the bar's nix button).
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

--wallpaper cycling.
hl.bind(
  mod .. " + ALT + RIGHT",
  hl.dsp.exec_cmd("dms ipc call wallpaper next")
)

hl.bind(
  mod .. " + ALT + LEFT",
  hl.dsp.exec_cmd("dms ipc call wallpaper prev")
)

--window resizing.
hl.bind(
  mod .. " + CONTROL + l",
  hl.dsp.window.resize({
    x = 20,
    y = 0,
    relative = true,
  }),
  {
    repeating = true,
  }
)

hl.bind(
  mod .. " + CONTROL + h",
  hl.dsp.window.resize({
    x = -20,
    y = 0,
    relative = true,
  }),
  {
    repeating = true,
  }
)

hl.bind(
  mod .. " + CONTROL + k",
  hl.dsp.window.resize({
    x = 0,
    y = -20,
    relative = true,
  }),
  {
    repeating = true,
  }
)

hl.bind(
  mod .. " + CONTROL + j",
  hl.dsp.window.resize({
    x = 0,
    y = 20,
    relative = true,
  }),
  {
    repeating = true,
  }
)

--window switcher.
hl.bind(
  "ALT + Tab",
  hl.dsp.exec_cmd("dms ipc call launcher toggleQuery '!'")
)

--brightness & volume.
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

hl.bind(
  "XF86MonBrightnessUp",
  hl.dsp.exec_cmd("dms ipc call brightness increment 5 \"\""),
  {
    repeating = true,
    locked = true,
  }
)

hl.bind(
  "XF86MonBrightnessDown",
  hl.dsp.exec_cmd("dms ipc call brightness decrement 5 \"\""),
  {
    repeating = true,
    locked = true,
  }
)

--animations.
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
  speed = 2,
  bezier = "smoothIn",
})

hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 2.5,
  bezier = "easeOutExpo",
  style = "slide",
})

hl.animation({
  leaf = "specialWorkspace",
  enabled = true,
  speed = 2.5,
  bezier = "easeOutExpo",
  style = "slidevert",
})

--general.
-- border colors, gaps and rounding come from the dux shell (hypr/dms/*.lua,
-- required below), so windows follow the wallpaper theme and the shell frame.
hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 6,
    border_size = 2,
    layout = "dwindle",
    resize_on_border = true,
  },
})

--decoration.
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

--dux generated config (colors, gaps, layer and window rules).
pcall(require, "dms.colors")
pcall(require, "dms.layout")
pcall(require, "dms.windowrules")

--dwindle layout.
hl.config({
  dwindle = {
    preserve_split = true,
    smart_resizing = true,
  },
})

--floating windows.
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
