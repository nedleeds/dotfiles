vim.pack.add({ "https://github.com/rebelot/kanagawa.nvim" })

local text = "#E4E1D5"

vim.opt.termguicolors = true
require("kanagawa").setup({
  transparent = true,
  colors = {
    theme = {
      all = {
        ui = {
          fg = text,
          bg_gutter = "none",
          float = { fg = text, bg = "none", fg_border = text, bg_border = "none" },
        },
      },
    },
  },
})
vim.cmd.colorscheme("kanagawa-wave")
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1C1D22" })
vim.api.nvim_set_hl(0, "FloatTitle", { fg = text, bold = true })
vim.api.nvim_set_hl(0, "FloatFooter", { fg = text })
