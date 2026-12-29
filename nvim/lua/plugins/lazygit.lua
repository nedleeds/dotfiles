vim.pack.add({ "https://github.com/folke/snacks.nvim" })

local snacks = require("snacks")
vim.fn.mkdir(vim.fn.stdpath("cache"), "p")

snacks.setup({
  lazygit = {
    theme = {
      activeBorderColor = { fg = "FloatBorder", bold = true },
      inactiveBorderColor = { fg = "FloatBorder" },
      searchingActiveBorderColor = { fg = "FloatBorder", bold = true },
    },
  },
})

vim.keymap.set("n", ";g", snacks.lazygit.open, { desc = "Open Lazygit" })
