return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",

  opts = function(_, opts)
    local function lsp()
      local names = {}

      for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        if client.name ~= "null-ls" then
          names[#names + 1] = client.name
        end
      end

      return #names > 0
        and " " .. table.concat(names, ", ")
        or ""
    end

    local modes = {
      NORMAL = " NORMAL",
      INSERT = " INSERT",
      VISUAL = "󰈈 VISUAL",
      COMMAND = " COMMAND",
      REPLACE = "󰛔 REPLACE",
    }

    opts.options = {
      theme = "base16",
      globalstatus = true,

      section_separators = {
        left = "",
        right = "",
      },

      component_separators = {
        left = "",
        right = "",
      },

      disabled_filetypes = {
        statusline = {
          "dashboard",
          "snacks_dashboard",
          "alpha",
          "starter",
        },
      },
    }

    opts.sections = {
      lualine_a = {
        {
          "mode",
          fmt = function(mode)
            return modes[mode] or mode
          end,
          separator = {
            left = "",
            right = "",
          },
        },
      },

      lualine_b = {
        {
          "branch",
          icon = "",
        },
        {
          "diff",
          symbols = {
            added = " ",
            modified = " ",
            removed = " ",
          },
        },
      },

      lualine_c = {
        {
          "filename",
          path = 1,
          symbols = {
            modified = " ●",
            readonly = " ",
            unnamed = "[Untitled]",
          },
        },
      },

      lualine_x = {
        {
          "diagnostics",
          symbols = {
            error = " ",
            warn = " ",
            info = " ",
            hint = "󰌵 ",
          },
        },
        {
          lsp,
          cond = function()
            return vim.o.columns > 100
          end,
        },
        {
          "filetype",
          icon_only = true,
        },
        {
          "encoding",
          cond = function()
            return vim.bo.fileencoding ~= "utf-8"
          end,
        },
      },

      lualine_y = {
        "progress",
      },

      lualine_z = {
        {
          "location",
          separator = {
            left = "",
            right = "",
          },
        },
      },
    }

    opts.extensions = {
      "lazy",
      "mason",
      "quickfix",
      "trouble",
      "neo-tree",
    }

    return opts
  end,
}
