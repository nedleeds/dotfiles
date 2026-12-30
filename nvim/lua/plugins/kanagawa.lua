vim.pack.add({ "https://github.com/rebelot/kanagawa.nvim" })

local text = "#E4E1D5"

vim.opt.termguicolors = true
require("kanagawa").setup({
  transparent = true,
  overrides = function(colors)
    local p = colors.palette
    local hl = {
      Pmenu = { fg = text, bg = "NONE" },
      PmenuSel = { fg = p.springGreen, bg = "NONE", bold = true },
      PmenuBorder = { fg = p.sumiInk6, bg = "NONE" },
      PmenuKind = { fg = p.springViolet1, bg = "NONE" },
      PmenuKindSel = { fg = p.fujiWhite, bg = "NONE" },
      PmenuExtra = { fg = p.fujiGray, bg = "NONE" },
      PmenuExtraSel = { fg = p.springViolet1, bg = "NONE" },
      PmenuMatch = { fg = p.waveAqua2, bg = "NONE" },
      PmenuMatchSel = { fg = p.springGreen, bg = "NONE", bold = true },
      PmenuSbar = { bg = "NONE" },
      PmenuThumb = { bg = p.sumiInk6 },
      LspHoverTitle = { fg = p.springGreen, bg = "NONE", bold = true },
      QuickFixLine = { bg = p.sumiInk4 },
      SnacksIndent = { fg = p.sumiInk5 },
      SnacksIndentScope = { fg = p.sumiInk6 },
      ["@property.lua"] = { fg = text },
      ["@property.yaml"] = { fg = text },
    }
    -- Light and deep greens at constant OKLCH chroma.
    local headings = {
      "#9BF3AB",
      "#7EE0A0",
      "#66B56D",
      "#54AD6B",
      "#60CD96",
      "#3DA46A",
    }
    for level, fg in ipairs(headings) do
      hl[("@markup.heading.%d.markdown"):format(level)] = { fg = fg, bold = true }
    end
    return hl
  end,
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
vim.api.nvim_set_hl(0, "StatusLine", { fg = text })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1C1D22" })
vim.api.nvim_set_hl(0, "FloatTitle", { fg = text, bold = true })
vim.api.nvim_set_hl(0, "FloatFooter", { fg = text })
