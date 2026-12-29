local cursorline = vim.api.nvim_create_augroup("ActiveCursorLine", { clear = true })

vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
  group = cursorline,
  command = "setlocal cursorline",
})

vim.api.nvim_create_autocmd("WinLeave", {
  group = cursorline,
  command = "setlocal nocursorline",
})
