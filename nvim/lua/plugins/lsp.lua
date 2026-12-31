vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

local config_dir = vim.uv.fs_realpath(vim.fn.stdpath("config"))
vim.lsp.config("lua_ls", {
  before_init = function(_, config)
    if config_dir and config.root_dir and vim.uv.fs_realpath(config.root_dir) == config_dir then
      config.settings = vim.tbl_deep_extend("force", config.settings or {}, {
        Lua = { workspace = { library = { vim.env.VIMRUNTIME } } },
      })
    end
  end,
})

vim.lsp.config("pyright", {
  settings = {
    pyright = { disableOrganizeImports = true },
    python = {
      analysis = {
        diagnosticSeverityOverrides = {
          reportUnusedImport = "none",
          reportUnusedVariable = "none",
        },
      },
    },
  },
})

vim.opt.pumborder = "rounded"
vim.opt.pumheight = 8
vim.opt.pummaxwidth = 64

vim.diagnostic.config({
  float = {
    border = "rounded",
    title = { { " Diagnostics ", "LspHoverTitle" } },
    title_pos = "left",
    header = "",
  },
})

local group = vim.api.nvim_create_augroup("UserLsp", { clear = true })

vim.api.nvim_create_autocmd("WinNew", {
  group = group,
  callback = function()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local title = vim.api.nvim_win_get_config(win).title
      if type(title) == "table" and title[1] and title[1][2] == "LspHoverTitle" then
        vim.wo[win].winhighlight = "NormalFloat:Pmenu,FloatBorder:PmenuBorder"
      end
    end
  end,
})

local function style_completion_preview()
  local win = vim.fn.complete_info({ "selected" }).preview_winid
  if not win or not vim.api.nvim_win_is_valid(win) then
    return false
  end

  local config = vim.api.nvim_win_get_config(win)
  if not config.title then
    vim.api.nvim_win_set_config(win, {
      border = "rounded",
      title = { { " Preview ", "LspHoverTitle" } },
      title_pos = "left",
    })
  end
  local wo = vim.wo[win]
  wo.winhighlight = "NormalFloat:Pmenu,FloatBorder:PmenuBorder,EndOfBuffer:"
  wo.signcolumn = "no"
  wo.wrap = true
  wo.linebreak = true
  return true
end

local preview_request = 0
vim.api.nvim_create_autocmd("CompleteChanged", {
  group = group,
  callback = function()
    preview_request = preview_request + 1
    if vim.fn.complete_info({ "selected" }).selected < 0 then
      return
    end

    local request = preview_request
    -- LSP documentation can arrive after the selection event.
    local function update(attempt)
      if request ~= preview_request or vim.fn.pumvisible() == 0 then
        return
      end
      if not style_completion_preview() and attempt < 15 then
        vim.defer_fn(function() update(attempt + 1) end, 80)
      end
    end
    vim.schedule(function() update(0) end)
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = group,
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if not client then
      return
    end

    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end

    -- Keep the existing Tree-sitter and Kanagawa colors.
    vim.lsp.semantic_tokens.enable(false, { bufnr = event.buf, client_id = client.id })

    if client:supports_method("textDocument/completion") then
      local bo = vim.bo[event.buf]
      bo.omnifunc = "v:lua.vim.lsp.omnifunc"
      bo.complete = "o,."
      bo.completeopt = "menu,menuone,noselect,popup"
      bo.autocomplete = true
      vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
    end

    if client:supports_method("textDocument/hover") then
      vim.keymap.set("n", "K", function()
        vim.lsp.buf.hover({
          border = "rounded",
          title = { { " Hover ", "LspHoverTitle" } },
          max_width = 96,
          max_height = 16,
        })
      end, { buffer = event.buf, desc = "Show hover documentation" })
    end

    if client:supports_method("textDocument/definition") then
      local function goto_definition()
        local win = vim.api.nvim_get_current_win()
        local from = vim.fn.getpos(".")
        from[1] = vim.api.nvim_get_current_buf()
        local tagname = vim.fn.expand("<cword>")
        vim.lsp.buf.definition({
          on_list = function(list)
            vim.fn.setqflist({}, " ", list)
            if #list.items == 1 then
              if vim.api.nvim_win_is_valid(win) then
                vim.fn.settagstack(win, { items = { { tagname = tagname, from = from } } }, "t")
              end
              vim.cmd.cfirst()
            else
              require("config.quickfix").open_preview()
            end
          end,
        })
      end
      local opts = { buffer = event.buf, desc = "Go to definition" }
      vim.keymap.set("n", "gd", goto_definition, opts)
      vim.keymap.set("n", "<leader>gd", goto_definition, opts)
    end

    if client:supports_method("textDocument/references") then
      local function preview_references()
        local bufnr = vim.api.nvim_get_current_buf()
        local line = vim.api.nvim_win_get_cursor(0)[1]
        vim.lsp.buf.references(nil, {
          on_list = function(list)
            vim.fn.setqflist({}, " ", list)
            local index = 1
            for i, item in ipairs(vim.fn.getqflist()) do
              if item.bufnr == bufnr and item.lnum == line then
                index = i
                break
              end
            end
            require("config.quickfix").open_preview(index)
          end,
        })
      end
      local opts = { buffer = event.buf, desc = "Show and preview references" }
      vim.keymap.set("n", "grr", preview_references, opts)
      vim.keymap.set("n", "<leader>gr", preview_references, opts)
    end
  end,
})

local servers = {
  { "lua_ls", "lua-language-server" },
  { "rust_analyzer", "rust-analyzer" },
  { "pyright", "pyright-langserver" },
  { "ruff", "ruff" },
  { "ts_ls", "typescript-language-server" },
  { "jsonls", "vscode-json-language-server" },
  { "clangd", "clangd" },
}

if vim.fn.has("mac") == 1 then
  vim.pack.add({
    "https://github.com/mason-org/mason.nvim.git",
    "https://github.com/mason-org/mason-lspconfig.nvim.git",
  })
  require("mason").setup()

  local server_names = vim.tbl_map(function(server) return server[1] end, servers)
  require("mason-lspconfig").setup({
    ensure_installed = server_names,
    automatic_enable = server_names,
  })
end

for _, server in ipairs(servers) do
  if vim.fn.executable(server[2]) == 1 then
    vim.lsp.enable(server[1])
  end
end
