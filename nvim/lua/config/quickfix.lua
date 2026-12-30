local M = {}
local previews = {}

function M.clear_preview(win)
  local preview = previews[win]
  previews[win] = nil
  if preview and vim.api.nvim_win_is_valid(preview) then
    vim.wo[preview][0].cursorline = false
  end
end

function M.preview(index)
  local win = vim.api.nvim_get_current_win()
  local location = vim.fn.getwininfo(win)[1].loclist == 1
  vim.cmd(location and ("ll " .. index) or ("cc " .. index))
  local preview = vim.api.nvim_get_current_win()
  if preview ~= win then
    vim.api.nvim_set_current_win(win)
    -- Returning to the list disables CursorLine in the editor via WinLeave.
    vim.wo[preview][0].cursorline = true
    previews[win] = preview
  end
end

function M.open_preview(index)
  vim.cmd("botright copen")
  M.preview(index or 1)
end

local function jump(direction)
  local win = vim.api.nvim_get_current_win()
  local location = vim.fn.getwininfo(win)[1].loclist == 1
  local list = location and vim.fn.getloclist(win, { size = 0 }) or vim.fn.getqflist({ size = 0 })
  if list.size == 0 then
    return
  end

  local row = vim.api.nvim_win_get_cursor(win)[1]
  M.preview(math.max(1, math.min(list.size, row + direction)))
end

local group = vim.api.nvim_create_augroup("QuickfixPreview", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "qf",
  callback = function(event)
    vim.opt_local.winhighlight:append("CursorLine:Normal")
    vim.keymap.set("n", "<C-n>", function() jump(1) end, { buffer = event.buf, desc = "Preview next result" })
    vim.keymap.set("n", "<C-p>", function() jump(-1) end, { buffer = event.buf, desc = "Preview previous result" })
  end,
})
vim.api.nvim_create_autocmd("WinLeave", {
  group = group,
  callback = function()
    M.clear_preview(vim.api.nvim_get_current_win())
  end,
})

return M
