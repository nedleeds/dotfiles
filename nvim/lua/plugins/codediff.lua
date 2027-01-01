vim.pack.add({ "https://github.com/esmuellert/codediff.nvim" })

local codediff = require("codediff")
local horizontal = require("config.keymaps")

codediff.setup({
  explorer = { auto_open_on_cursor = true },
  keymaps = {
    view = {
      focus_explorer = false,
      quit = "qq",
      next_hunk = "<C-n>",
      prev_hunk = "<C-p>",
    },
  },
})

local function aligned_line(changes, from, to, line, last_line)
  local shift = 0
  for _, change in ipairs(changes) do
    local source, target = change[from], change[to]
    local anchor = math.min(source.start_line, last_line)
    if line < anchor then
      break
    end
    if line < source.end_line or (source.start_line == source.end_line and line == anchor) then
      local offset = math.min(line - anchor, math.max(0, target.end_line - target.start_line - 1))
      return target.start_line + offset
    end
    shift = target.end_line - source.end_line
  end
  return line + shift
end

vim.api.nvim_create_autocmd("User", {
  group = vim.api.nvim_create_augroup("CodeDiffNavigation", { clear = true }),
  pattern = "CodeDiffOpen",
  callback = function(event)
    local tab = event.data.tabpage
    for _, key in ipairs({ "h", "l" }) do
      codediff.set_keymap(tab, "n", "<C-" .. key .. ">", function()
        local session = codediff.get_session(tab)
        local win = vim.api.nvim_get_current_win()
        local line = vim.api.nvim_win_get_cursor(win)[1]
        horizontal[key]()

        if not session or session.layout ~= "side-by-side" then
          return
        end
        local from = win == session.original.winid and "original" or win == session.modified.winid and "modified"
        local to = from == "original" and "modified" or "original"
        local peer = session[to].winid
        if from and peer and peer ~= win and vim.api.nvim_get_current_win() == peer then
          local target = aligned_line(session.changes, from, to, line, vim.api.nvim_buf_line_count(session[from].bufnr))
          local last_line = vim.api.nvim_buf_line_count(session[to].bufnr)
          vim.api.nvim_win_set_cursor(peer, { math.max(1, math.min(target, last_line)), 0 })
        end
      end, { desc = "Focus window and align diff cursor" })
    end

    for _, motion in ipairs({
      { "<C-d>", "j", "Move down one line" },
      { "<C-u>", "k", "Move up one line" },
    }) do
      codediff.set_keymap(tab, "n", motion[1], function()
        local session = codediff.get_session(tab)
        local target = vim.tbl_get(session or {}, "modified", "winid")
        if not target or not vim.api.nvim_win_is_valid(target) then
          return
        end

        local current = vim.api.nvim_get_current_win()
        if current ~= target
          and current ~= vim.tbl_get(session, "original", "winid")
          and current ~= vim.tbl_get(session, "result", "winid")
        then
          vim.api.nvim_set_current_win(target)
        end
        vim.cmd.normal({ args = { vim.v.count1 .. motion[2] }, bang = true })
      end, { desc = motion[3] })
    end
  end,
})

vim.keymap.set("n", "<leader>dv", "<Cmd>CodeDiff<CR>", { desc = "Review Git changes" })
vim.keymap.set("n", "<leader>di", function()
  local session = codediff.get_session()
  if not session then
    vim.cmd("CodeDiff file HEAD --inline")
  elseif session.mode == "standalone" and session.layout == "inline" then
    vim.cmd.CodeDiff()
  else
    require("codediff.ui.view").toggle_layout(session.tabpage)
  end
end, { desc = "Toggle inline Git diff" })
vim.keymap.set("n", "<leader>dh", "<Cmd>CodeDiff history %<CR>", { desc = "Review file history" })
vim.keymap.set("n", "<leader>dH", "<Cmd>CodeDiff history<CR>", { desc = "Review repository history" })
