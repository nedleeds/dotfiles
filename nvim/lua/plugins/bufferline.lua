vim.pack.add({ "https://github.com/akinsho/bufferline.nvim" })

require("mini.icons").mock_nvim_web_devicons()

local active_bg = { highlight = "CursorLine", attribute = "bg" }
local modified = "#E7A678"

require("bufferline").setup({
  highlights = {
    fill = { bg = "NONE" },
    background = { bg = "NONE" },
    buffer_visible = { bg = "NONE" },
    buffer_selected = { bg = active_bg, bold = true },
    indicator_selected = { bg = active_bg },
    modified = { fg = modified, bg = "NONE" },
    modified_visible = { fg = modified, bg = "NONE" },
    modified_selected = { fg = modified, bg = active_bg },
  },
  options = {
    mode = "buffers",
    show_tab_indicators = false,
    indicator = { style = "none" },
    separator_style = { "", "" },
    modified_icon = "●",
    show_buffer_close_icons = false,
    show_close_icon = false,
    show_duplicate_prefix = false,
    truncate_names = false,
    always_show_bufferline = false,
  },
})
