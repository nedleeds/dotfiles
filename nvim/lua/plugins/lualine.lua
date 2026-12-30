vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })

local text = ("#%06x"):format(vim.api.nvim_get_hl(0, { name = "Normal" }).fg)
local accent = ("#%06x"):format(vim.api.nvim_get_hl(0, { name = "CursorLine" }).bg)
local plain = { fg = text, bg = "NONE" }

require("lualine").setup({
  options = {
    theme = {
      normal = { a = plain, b = plain, c = plain },
      inactive = { a = plain, b = plain, c = plain },
    },
    globalstatus = true,
    component_separators = "",
    section_separators = "",
  },
  sections = {
    lualine_a = { { "mode", color = { fg = text, bg = accent, gui = "bold" } } },
    lualine_b = { "branch" },
    lualine_c = {
      {
        function() return "●" end,
        cond = function() return vim.o.showtabline == 0 and vim.bo.modified end,
        color = "BufferLineModified",
      },
    },
    lualine_x = {},
    lualine_y = {},
    lualine_z = { "location" },
  },
})
