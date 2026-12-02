return {
  {
    "folke/snacks.nvim",

    opts = {
      indent = {
        enabled = true,

        indent = {
          char = "│",
          only_current = false,
          hl = "SnacksIndent",
        },

        scope = {
          enabled = true,
          char = "│",
          hl = "SnacksIndentScope",
        },

        animate = {
          enabled = false,
        },
      },

      notifier = {
        enabled = true,
        timeout = 3000,
        style = "compact",
      },

      input = {
        enabled = true,
      },

      styles = {
        input = {
          border = "rounded",
        },
        notification = {
          border = "rounded",
        },
        lazygit = {
          border = "rounded",
        },
      },
    },
  },

  {
    "folke/noice.nvim",

    opts = {
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },

      views = {
        cmdline_popup = {
          border = {
            style = "rounded",
          },
        },

        popupmenu = {
          border = {
            style = "rounded",
          },
        },
      },
    },
  },

  {
    "saghen/blink.cmp",

    opts = {
      completion = {
        menu = {
          border = "rounded",
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "kind" },
            },
          },
        },

        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,

          window = {
            border = "rounded",
          },
        },

        ghost_text = {
          enabled = false,
        },
      },

      signature = {
        enabled = true,
        window = {
          border = "rounded",
        },
      },
    },
  },
}
