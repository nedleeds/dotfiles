vim.pack.add({ "https://github.com/rebelot/kanagawa.nvim" })

vim.opt.termguicolors = true
require("kanagawa").setup({
  transparent = true,
  colors = {
    theme = {
      all = {
        ui = {
          fg = "#E4E1D5",
          bg_gutter = "none",
          float = { bg = "none", bg_border = "none" },
        },
      },
    },
  },
})
vim.cmd.colorscheme("kanagawa-wave")
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1C1D22" })
