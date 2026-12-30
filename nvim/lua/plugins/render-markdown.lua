vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })

require("render-markdown").setup({
  ignore = function(buf)
    for _, win in ipairs(vim.fn.win_findbuf(buf)) do
      if vim.w[win]["textDocument/hover"] then
        return true
      end
    end
    return false
  end,
  win_options = {
    signcolumn = { default = "yes:1", rendered = "yes:1" },
  },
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

vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { fg = "#E7A678", bg = "#232323" })
