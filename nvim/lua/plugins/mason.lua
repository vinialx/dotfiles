return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = {}
      opts.PATH = "append"
    end,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    enabled = false,
  },

  {
    "jay-babu/mason-nvim-dap.nvim",
    enabled = false,
  },

  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      for _, server in pairs(opts.servers or {}) do
        if type(server) == "table" then
          server.mason = false
        end
      end
    end,
  },
}
