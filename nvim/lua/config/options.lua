vim.g.ftplugin_sql_omni_key_left = ""
vim.g.ftplugin_sql_omni_key_right = ""
vim.opt.pumblend = 0
vim.opt.winblend = 0

local opt = vim.opt

-- Interface
opt.termguicolors = true
opt.winborder = "rounded"
opt.laststatus = 3
opt.showmode = false
opt.cmdheight = 0

-- Editor
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.cursorlineopt = "both"
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.pumheight = 12

-- Decorations
opt.fillchars:append({
  eob = " ",
  fold = " ",
  foldopen = "",
  foldclose = "",
  foldsep = " ",
  diff = "╱",
})

-- Diagnostics
vim.diagnostic.config({
  virtual_text = {
    spacing = 4,
    prefix = "●",
  },

  severity_sort = true,
  underline = true,

  float = {
    border = "rounded",
    source = true,
  },
})
