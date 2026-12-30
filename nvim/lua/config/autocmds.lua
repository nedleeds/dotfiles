local cursorline = vim.api.nvim_create_augroup("ActiveCursorLine", { clear = true })

vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
  group = cursorline,
  command = "setlocal cursorline",
})

vim.api.nvim_create_autocmd("WinLeave", {
  group = cursorline,
  command = "setlocal nocursorline",
})

for ft, lang in pairs({
  automake = "make",
  confini = "ini",
  dosini = "ini",
  gitconfig = "git_config",
  jsonc = "json",
  jsonl = "json",
  ps1 = "powershell",
  sh = "bash",
  typescriptreact = "tsx",
}) do
  vim.treesitter.language.register(lang, ft)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
