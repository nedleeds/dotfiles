vim.pack.add({
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/echasnovski/mini.icons",
})

require("mini.icons").setup()

require("oil").setup({
  columns = {
    "icon",
    { "permissions", highlight = "Type" },
    { "size", highlight = "String" },
    { "mtime", highlight = "Keyword" },
  },
  keymaps = {
    ["<C-h>"] = false,
    ["<C-l>"] = false,
    h = { "actions.parent", mode = "n" },
    l = { "actions.select", mode = "n" },
    qq = { "actions.close", mode = "n" },
    ["<Esc>"] = { "actions.close", mode = "n" },
    ["<C-[>"] = { "actions.close", mode = "n" },
    ["<C-d>"] = { "actions.preview_scroll_down", mode = "n" },
    ["<C-u>"] = { "actions.preview_scroll_up", mode = "n" },
  },
  view_options = {
    show_hidden = true,
  },
  float = {
    border = "rounded",
    max_width = 200,
    preview_split = "right",
  },
  preview_win = {
    preview_method = "scratch",
  },
})

vim.keymap.set("n", "<leader>e", "<Cmd>Oil --float --preview<CR>", { desc = "Explore current directory" })
