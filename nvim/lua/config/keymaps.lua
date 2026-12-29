local splits = vim.fn.has("mac") == 1 and require("smart-splits")

local horizontal = {
  h = splits and splits.move_cursor_left or function() vim.cmd.wincmd("h") end,
  l = splits and splits.move_cursor_right or function() vim.cmd.wincmd("l") end,
}

vim.keymap.set("n", "<C-h>", horizontal.h, { desc = "Focus window to the left" })
vim.keymap.set("n", "<C-j>", splits and splits.move_cursor_down or "<Cmd>wincmd j<CR>", { desc = "Focus window below" })
vim.keymap.set("n", "<C-k>", splits and splits.move_cursor_up or "<Cmd>wincmd k<CR>", { desc = "Focus window above" })
vim.keymap.set("n", "<C-l>", horizontal.l, { desc = "Focus window to the right" })

vim.keymap.set("n", "H", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "L", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<C-S-h>", "<Cmd>tabmove -1<CR>", { desc = "Move tab left" })
vim.keymap.set("n", "<C-S-l>", "<Cmd>tabmove +1<CR>", { desc = "Move tab right" })

vim.keymap.set("n", "qq", "<Cmd>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "qo", "<Cmd>tabonly<CR>", { desc = "Close other tabs" })

vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
vim.keymap.set("n", "<C-[>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

return horizontal
