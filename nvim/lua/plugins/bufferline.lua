return {
  "akinsho/bufferline.nvim",

  opts = {
    options = {
      mode = "buffers",
      style_preset = 0,

      separator_style = "thin",
      indicator = {
        style = "underline",
      },

      diagnostics = "nvim_lsp",

      show_buffer_close_icons = false,
      show_close_icon = false,
      show_buffer_icons = true,
      show_duplicate_prefix = true,
      show_tab_indicators = true,

      always_show_bufferline = false,
      color_icons = true,

      modified_icon = "●",
      buffer_close_icon = "󰅖",
      close_icon = "󰅖",

      max_name_length = 25,
      truncate_names = true,
      tab_size = 18,
    },
  },
}
