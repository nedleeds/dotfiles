vim.pack.add({ "https://github.com/folke/which-key.nvim" })

local which_key = require("which-key")
which_key.setup({
  preset = "helix",
  delay = 0,
  win = { border = "rounded" },
  layout = { spacing = 1 },
  spec = {
    { "<leader>d", icon = { icon = "󰊢", hl = "WKIconGit" } },
    { "<leader>e", icon = { icon = "", hl = "WKIconExplorer" } },
    { "<leader>f", group = "Find", icon = { icon = "", hl = "WKIconFind" } },
    { "<leader>g", group = "Go to", icon = { icon = "󰒋", hl = "WKIconLSP" } },
    { "gd", icon = { icon = "󰒋", hl = "WKIconLSP" } },
    { "grr", icon = { icon = "󰒋", hl = "WKIconLSP" } },
  },
})

local function apply_highlights()
  local set = vim.api.nvim_set_hl
  set(0, "WhichKey", { link = "Keyword" })
  set(0, "WhichKeyDesc", { link = "Comment" })
  set(0, "WhichKeyGroup", { link = "Title" })
  set(0, "WhichKeySeparator", { link = "NonText" })
  set(0, "WhichKeyBorder", { link = "FloatBorder" })
  set(0, "WhichKeyNormal", { link = "NormalFloat" })
  set(0, "WKIconExplorer", { fg = "#79C0FF", bold = true })
  set(0, "WKIconFind", { fg = "#7EE787", bold = true })
  set(0, "WKIconGit", { fg = "#FF9E64", bold = true })
  set(0, "WKIconLSP", { fg = "#A371F7", bold = true })
end

apply_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("UserWhichKey", { clear = true }),
  callback = apply_highlights,
})

vim.keymap.set("n", "<leader>?", function()
  which_key.show({ expand = true })
end, { desc = "Show all Normal mode shortcuts" })
