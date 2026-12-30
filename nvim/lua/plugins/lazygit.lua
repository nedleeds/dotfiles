vim.pack.add({ "https://github.com/folke/snacks.nvim" })

local snacks = require("snacks")
vim.fn.mkdir(vim.fn.stdpath("cache"), "p")

snacks.setup({
  indent = { enabled = true, indent = { only_scope = true } },
  notifier = { enabled = true },
  picker = { enabled = true },
  lazygit = {
    theme = {
      activeBorderColor = { fg = "FloatBorder", bold = true },
      inactiveBorderColor = { fg = "FloatBorder" },
      searchingActiveBorderColor = { fg = "FloatBorder", bold = true },
    },
  },
})

vim.keymap.set("n", ";g", snacks.lazygit.open, { desc = "Open Lazygit" })

local history_windows = {
  input = { keys = { ["<C-l>"] = { "focus_preview", mode = { "n", "i" } } } },
  list = { keys = { ["<C-l>"] = "focus_preview" } },
  preview = { keys = { ["<C-h>"] = "focus_list" } },
}

vim.keymap.set("n", ";n", function()
  snacks.picker.notifications({ confirm = "focus_preview", win = history_windows })
end, { desc = "Search notification history" })

vim.keymap.set("n", ";m", function()
  local output = vim.api.nvim_exec2("messages", { output = true }).output
  local lines = vim.split(output, "\n", { plain = true })
  local preview = { text = output }
  local items = {}
  for lnum = #lines, 1, -1 do
    if lines[lnum]:find("%S") then
      items[#items + 1] = { text = lines[lnum], pos = { lnum, 0 }, preview = preview }
    end
  end
  snacks.picker.pick({
    title = "Messages",
    items = items,
    format = "text",
    preview = "preview",
    confirm = "focus_preview",
    win = history_windows,
  })
end, { desc = "Search Neovim messages" })
