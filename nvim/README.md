# Neovim config

## Setup

- Required: Neovim 0.13, `git`, `fzf`, `rg`.
- Optional: `fd`, `lazygit`, Nerd Font.
- CodeDiff needs `curl` or `wget` on first use.
- Config path (`:echo stdpath('config')`):
  - macOS/Linux: `~/.config/nvim`
  - Windows: `%LOCALAPPDATA%\nvim`
- Start Neovim to install plugins. Check with `nvim --headless +qa`.

## Step 1. Editor basics

- Leader: `Space`. System clipboard, four-space indents, relative line numbers.
- Pause after a key prefix such as `Space` or `g` to see available shortcuts. `Space ?` lists global and buffer-local Normal-mode shortcuts. Scroll with `Ctrl-d/u`.
- Cursor line follows focus or the Quickfix preview.
- Smart-case search. `Esc` / `Ctrl-[`: clear search highlights.

## Step 2. Window and tab navigation

- `h/j/k/l`: move the cursor. `Ctrl-h/j/k/l`: move between windows.
- `H` / `L`: previous/next buffer. `J` / `K`: Neovim defaults.
- `gT` / `gt`: switch tabs. `Ctrl-Shift-h/l`: reorder tabs.
- `qq`: close current buffer or quickfix window. `qo`: close other buffers.
- `q{register}`: record a macro. `:tabclose` / `:tabonly`: close tabs.

#### macOS only

- **`smart-splits.nvim`:** stop at the outer edge.
- **`smart-splits-backend-herdr`:** use the same window keys across panes inside Herdr.

## Step 3. File search

### `fzf-lua`

- `Space f f`: find files. `Space f g`: search text from `:pwd`.
- `Space f d`: search diagnostics in the current file.
- `Ctrl-d/u`: scroll preview. Icons off.
- Text search includes hidden files. Both searches use `.fzf-lua.ignore`.

## Step 4. File explorer

### `oil.nvim`

- `Space e`: floating explorer with a right-hand preview.
- Show hidden files, permissions, size, and modification time.
- `j/k`: move. `h/l`: parent/open. `Ctrl-d/u`: scroll preview.
- `qq` / `Esc`: close.

### `mini.icons`

- File icons for Oil and Bufferline.

## Step 5. Markdown and syntax

### `render-markdown.nvim`

- Color-coded H1–H6, custom bullets, fixed sign column.
- Compact code blocks. Apricot inline code on dark gray.
- `:RenderMarkdown toggle`: toggle rendering.

### Built-in Tree-sitter

- Installed parsers start automatically. Lua and Markdown are bundled.
- JSONC and JSONL reuse `json`.
- [Sample fences](scripts/fixtures/treesitter.md): check highlighting with `:Inspect`.

### `nvim-treesitter` (optional installer)

- Requires CLI 0.26.1+, a C compiler, `curl`, and `tar`.
- [Installer setup](https://github.com/nvim-treesitter/nvim-treesitter/tree/main)

| OS | Build tools |
| --- | --- |
| macOS | `xcode-select --install`, `brew install tree-sitter-cli` |
| Linux | `tree-sitter-cli` and GCC or Clang |
| Windows x64 | `scoop install tree-sitter mingw`; set `$env:CC = 'gcc'` |

```vim
:TSInstall python rust powershell bash toml json javascript typescript tsx html css go
:TSInstall yaml dockerfile make sql ini git_config gitignore gitcommit
```

- Prebuilt parsers need no build tools. Match OS, CPU, and parser ABI.
- Use `stdpath('data') .. '/site'`: binaries in `parser/`, queries in `queries/<language>/`.
- Native Windows and WSL need separate builds.

## Step 6. Git review

### `codediff.nvim`

- `Space d v`: review changes. `j/k`: preview files.
- `Space d i`: review the current file inline against `HEAD`.
- `Ctrl-n/p`: next/previous hunk. `Ctrl-d/u`: move one line.
- `Ctrl-h/l`: switch diff sides and align the cursor.
- `-`: stage/unstage file. `Space h s/u`: stage/unstage hunk. `gS`: switch views.
- `Space d h`: file history. `Space d H`: repo history. `qq`: close review.

## Step 7. Git commits

### `snacks.nvim` — Lazygit

- `;g`: open Lazygit in a float. `q`: return to Neovim.
- Borders match the editor theme.

## Step 8. UI

### `kanagawa.nvim`

- Wave theme. Transparent editor, gutter, and floats.
- Lua properties and YAML keys use the base text color.

### `bufferline.nvim`

- Active buffer on charcoal; other buffers transparent.
- Apricot `●` marks unsaved buffers.
- Hidden for one buffer.

### `lualine.nvim`

- One transparent statusline: mode, Git branch, line and column.
- Only the mode label has a charcoal background.
- Shows the unsaved dot when Bufferline is hidden.

### `snacks.nvim` — Indent, Notifier, and Picker

- Muted indent guides appear only in the cursor's current scope.

- `vim.notify()` opens a popup. `;n`: search notification history.
- `;m`: search native `:messages`. `:` stays native.
- `Ctrl-l` / `Enter`: focus preview. `Ctrl-h`: return to list.
- `v` / `V`, then `y`: copy preview text.

## Step 9. Language servers

### `nvim-lspconfig`

On macOS, Mason installs the Lua, Rust, Python (Pyright and Ruff), TypeScript/JavaScript, JSON, and C/C++ servers on startup. Use `:Mason` to see installation status. Neovim prefers Mason's binaries and can use servers already on `PATH` while packages install.

#### Manual installation

On other platforms, Neovim uses servers available on `PATH`. The same tools can also be installed manually on macOS.

- Lua: install `lua-language-server` (macOS: `brew install lua-language-server`).
- Rust: install `rust-analyzer` (`rustup component add rust-analyzer`).
- Python: `uv tool install "pyright[nodejs]"` (types) and `uv tool install ruff` (lint).
- TypeScript / JavaScript (including TSX / JSX): `npm install -g typescript typescript-language-server`.
- JSON / JSONC: `npm install -g vscode-langservers-extracted`.
- C / C++: install `clangd`. On macOS, run `brew install llvm` and add `$(brew --prefix llvm)/bin` to `PATH`.
  Use `compile_commands.json` for project flags and includes.
- Check active servers with `:checkhealth vim.lsp`.

| Key | Action |
| --- | --- |
| `K` | Hover |
| `gd` / `Space g d` | Jump to a definition or preview multiple results in Quickfix |
| `grr` / `Space g r` | Preview references; prefer the current line if listed |
| `grn` / `gra` | Rename / code action |
| `Ctrl-n/p` | Browse Quickfix previews or completion items |
| `[d` / `]d` | Previous / next diagnostic |
| `gl` | Show current-line diagnostics in a rounded, transparent popup |
| `Ctrl-y` | Accept completion |

Ruff reports unused imports and variables. Tree-sitter handles syntax colors. No format on save.

### LSP smoke test

Manual fixtures: `scripts/fixtures/lsp/`. Errors are intentional. Try `]d` and `gl` on errors, and `K`, `gd`, and `grr` on marked calls.

```sh
nvim --headless -u NONE -i NONE -l scripts/lsp-smoke.lua
```

Run from `nvim/`. Tests use temporary Lua, Rust, and Python projects. They cover LSP navigation, Quickfix previews, completion settings, and Python diagnostics.
Missing servers are skipped. Append `lua`, `rust`, or `python` to test one language.
