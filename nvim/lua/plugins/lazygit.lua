vim.pack.add({ "https://github.com/folke/snacks.nvim" })

local snacks = require("snacks")

snacks.setup({
  lazygit = { configure = false },
})

vim.keymap.set("n", ";g", snacks.lazygit.open, { desc = "Open Lazygit" })
