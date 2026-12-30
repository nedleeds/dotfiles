vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

local search_flags = " --no-require-git --ignore-file "
  .. vim.fn.shellescape(vim.fn.stdpath("config") .. "/.fzf-lua.ignore")

require("fzf-lua").setup({
  defaults = { file_icons = false },
  keymap = {
    builtin = {
      true,
      ["<C-u>"] = "preview-page-up",
      ["<C-d>"] = "preview-page-down",
    },
  },
  files = {
    fd_opts = "--color=never --type f --type l" .. search_flags,
    rg_opts = "--color=never --files" .. search_flags,
  },
  grep = {
    rg_opts = "--column --line-number --no-heading --color=always --smart-case --hidden --max-columns=4096"
      .. search_flags .. " -e",
  },
})

vim.keymap.set("n", "<leader>ff", "<Cmd>FzfLua files<CR>", { desc = "Find workspace files" })
vim.keymap.set("n", "<leader>fg", "<Cmd>FzfLua live_grep<CR>", { desc = "Search workspace text" })
vim.keymap.set("n", "<leader>fd", "<Cmd>FzfLua diagnostics_document<CR>", { desc = "Find diagnostics in current file" })
