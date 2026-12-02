return {
  "folke/snacks.nvim",

  opts = {
    dashboard = {
      enabled = true,
      width = 50,

      preset = {
        header = [[
███╗   ██╗██╗   ██╗██╗███╗   ███╗
████╗  ██║██║   ██║██║████╗ ████║
██╔██╗ ██║██║   ██║██║██╔████╔██║
██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝
]],

        keys = {
          {
            icon = "󰈞 ",
            key = "f",
            desc = "Find file",
            action = ":lua Snacks.dashboard.pick('files')",
          },
          {
            icon = " ",
            key = "n",
            desc = "New file",
            action = ":ene | startinsert",
          },
          {
            icon = "󰈢 ",
            key = "r",
            desc = "Recent files",
            action = ":lua Snacks.dashboard.pick('oldfiles')",
          },
          {
            icon = "󰈬 ",
            key = "g",
            desc = "Find text",
            action = ":lua Snacks.dashboard.pick('live_grep')",
          },
          {
            icon = "󰉋 ",
            key = "p",
            desc = "Projects",
            action = ":lua Snacks.picker.projects()",
          },
          {
            icon = " ",
            key = "c",
            desc = "Configuration",
            action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
          },
          {
            icon = "󰒲 ",
            key = "l",
            desc = "Plugins",
            action = ":Lazy",
          },
          {
            icon = "󰗼 ",
            key = "q",
            desc = "Quit",
            action = ":qa",
          },
        },
      },

      sections = {
        { section = "header", padding = 2 },
        { section = "keys", gap = 1, padding = 2 },
        { section = "startup" },
      },
    },
  },
}
