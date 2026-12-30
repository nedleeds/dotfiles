local script = debug.getinfo(1, "S").source:sub(2)
local root = vim.fn.fnamemodify(script, ":p:h:h")
local tmp = vim.fn.tempname()
local cases = {
  {
    name = "lua", server = "lua_ls", executable = "lua-language-server",
    files = {
      [".luarc.json"] = "{}",
      ["main.lua"] = "local function greet() return 'hello' end\nlocal first = greet()\nlocal second = greet()",
    },
    source = "main.lua", definition = 1, first = 2, second = 3,
  },
  {
    name = "rust", server = "rust_analyzer", executable = "rust-analyzer",
    files = {
      ["Cargo.toml"] = '[package]\nname = "lsp_smoke"\nversion = "0.1.0"\nedition = "2021"',
      ["src/main.rs"] = 'fn greet() -> i32 { 1 }\nfn main() {\n    let _first = greet();\n    let _second = greet();\n}',
    },
    source = "src/main.rs", definition = 1, first = 3, second = 4,
  },
  {
    name = "python", server = "pyright", executable = "pyright-langserver",
    files = {
      ["pyproject.toml"] = "[tool.pyright]",
      ["main.py"] = 'import os\n\ndef greet(name: str) -> str:\n    return name\n\nfirst = greet("hello")\nsecond = greet(42)',
    },
    source = "main.py", definition = 3, first = 6, second = 7,
  },
}

local function wait_for(message, predicate)
  assert(vim.wait(20000, predicate, 25), message)
end

local function press(keys)
  vim.fn.feedkeys(vim.keycode(keys), "xt")
end

local function run(case)
  local dir = tmp .. "/" .. case.name
  for path, content in pairs(case.files) do
    local filename = dir .. "/" .. path
    vim.fn.mkdir(vim.fs.dirname(filename), "p")
    assert(vim.fn.writefile(vim.split(content, "\n", { plain = true }), filename) == 0)
  end
  vim.cmd.edit(vim.fn.fnameescape(dir .. "/" .. case.source))
  local buf = vim.api.nvim_get_current_buf()
  local editor = vim.api.nvim_get_current_win()
  local function row() return vim.api.nvim_win_get_cursor(editor)[1] end
  local function focus_call()
    local line = vim.api.nvim_buf_get_lines(buf, case.first - 1, case.first, false)[1]
    vim.api.nvim_win_set_cursor(editor, { case.first, assert(line:find("greet", 1, true)) - 1 })
  end
  local function client(name)
    return vim.lsp.get_clients({ bufnr = buf, name = name })[1]
  end

  wait_for(case.server .. " did not attach", function() return client(case.server) end)
  assert(vim.bo[buf].omnifunc == "v:lua.vim.lsp.omnifunc" and vim.bo[buf].autocomplete,
    case.name .. ": completion options were not enabled")

  focus_call()
  local lsp = client(case.server)
  local params = vim.lsp.util.make_position_params(editor, lsp.offset_encoding)
  local ready, pending = false, false
  wait_for(case.name .. ": server did not finish indexing", function()
    if not ready and not pending then
      pending = lsp:request("textDocument/hover", params, function(err, result)
        ready = not err and result ~= nil
        pending = false
      end, buf)
    end
    return ready
  end)
  press("K")
  local hover
  wait_for(case.name .. ": K did not open hover", function()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local title = vim.api.nvim_win_get_config(win).title
      if type(title) == "table" and title[1] and title[1][2] == "LspHoverTitle" then
        hover = win
        return true
      end
    end
  end)
  vim.api.nvim_win_close(hover, true)

  press("gd")
  wait_for(case.name .. ": gd did not reach the definition", function() return row() == case.definition end)

  focus_call()
  press("grr")
  wait_for(case.name .. ": grr did not open Quickfix", function() return vim.bo.buftype == "quickfix" end)
  local qf = vim.api.nvim_get_current_win()
  local function check_preview(line)
    local list = vim.fn.getqflist({ idx = 0, items = 0 })
    local selected = list.items[list.idx]
    assert(vim.api.nvim_get_current_win() == qf and selected and selected.bufnr == buf
      and selected.lnum == line and row() == line and vim.wo[editor][0].cursorline,
      case.name .. ": expected Quickfix to preview line " .. line)
  end
  check_preview(case.first)
  press("<C-n>")
  check_preview(case.second)
  press("<C-p>")
  check_preview(case.first)
  vim.cmd.cclose()

  if case.name == "lua" then
    -- Exercise the multi-definition path even though this fixture has one real definition.
    local request_all = vim.lsp.buf_request_all
    vim.lsp.buf_request_all = function(bufnr, method, params, handler)
      if method ~= "textDocument/definition" then
        return request_all(bufnr, method, params, handler)
      end
      local function location(line)
        local pos = { line = line - 1, character = 0 }
        return { uri = vim.uri_from_bufnr(buf), range = { start = pos, ["end"] = pos } }
      end
      vim.schedule(function()
        handler({ [lsp.id] = { result = { location(case.definition), location(case.second) } } })
      end)
    end
    focus_call()
    press("gd")
    vim.lsp.buf_request_all = request_all
    wait_for("gd with multiple definitions did not open Quickfix", function() return vim.bo.buftype == "quickfix" end)
    qf = vim.api.nvim_get_current_win()
    check_preview(case.definition)
    press("<C-n>")
    check_preview(case.second)
    press("<C-p>")
    check_preview(case.definition)
    vim.cmd.cclose()
  end

  if case.name == "python" then
    local function has_diagnostic(source, severity, line, code)
      for _, diagnostic in ipairs(vim.diagnostic.get(buf, { severity = severity, lnum = line - 1 })) do
        if (diagnostic.source or ""):lower() == source and diagnostic.code == code then
          return true
        end
      end
      return false
    end
    wait_for("Pyright did not report the wrong argument type", function()
      return has_diagnostic("pyright", vim.diagnostic.severity.ERROR, case.second, "reportArgumentType")
    end)
    if vim.fn.executable("ruff") == 1 then
      wait_for("Ruff did not report the unused import", function()
        return has_diagnostic("ruff", vim.diagnostic.severity.WARN, 1, "F401")
      end)
    else
      print("SKIP Ruff diagnostics (ruff not on PATH)")
    end
  end
  vim.cmd.bwipeout({ args = { tostring(buf) }, bang = true })
end

local ok, err = xpcall(function()
  vim.opt.runtimepath:prepend(root)
  vim.cmd("filetype plugin on")
  vim.env.CARGO_NET_OFFLINE = "true"
  require("config.autocmds")
  require("config.quickfix")
  require("plugins.lsp")

  local passed = 0
  for _, case in ipairs(cases) do
    if not arg[1] or arg[1] == case.name then
      if vim.fn.executable(case.executable) == 1 then
        run(case)
        print("PASS " .. case.name)
        passed = passed + 1
      else
        print("SKIP " .. case.name .. " (" .. case.executable .. " not on PATH)")
      end
    end
  end
  assert(passed > 0, "No language servers were tested")
end, debug.traceback)
for _, client in ipairs(vim.lsp.get_clients()) do client:stop(true) end
vim.fn.delete(tmp, "rf")
if not ok then error(err, 0) end
