vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })

require("render-markdown").setup({
  heading = {
    position = "inline",
    icons = { "┃ ", "┃ ", "┃ ", "┃ ", "┃ ", "┃ " },
    signs = { "H1", "H2", "H3", "H4", "H5", "H6" },
    backgrounds = {},
  },
  bullet = {
    icons = { "· ", "◦ ", "• ", "∙ " },
  },
  code = {
    width = "block",
    border = "hide",
    style = "normal",
    left_pad = 0,
    right_pad = 0,
    disable_background = true,
  },
})
