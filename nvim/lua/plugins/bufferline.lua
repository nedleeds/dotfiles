vim.pack.add({ "https://github.com/akinsho/bufferline.nvim" })

require("mini.icons").mock_nvim_web_devicons()

require("bufferline").setup({
  options = {
    mode = "tabs",
    indicator = { style = "none" },
    separator_style = { "", "" },
    modified_icon = "",
    show_buffer_close_icons = false,
    show_close_icon = false,
    show_duplicate_prefix = false,
    truncate_names = false,
    always_show_bufferline = false,
  },
})
