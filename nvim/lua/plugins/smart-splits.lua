if vim.fn.has("mac") == 1 then
  vim.pack.add({
    "https://github.com/smart-splits-nvim/smart-splits.nvim",
    "https://github.com/adriankarlen/smart-splits-backend-herdr",
  })

  require("smart-splits").setup({
    move = { at_edge = "stop" },
    mux = { backend = vim.env.HERDR_ENV == "1" and "smart-splits-backend-herdr" or nil },
  })
end
