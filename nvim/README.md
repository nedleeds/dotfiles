# Neovim config

## Prerequisites

| Tool | Purpose |
| --- | --- |
| Neovim 0.13.0 | Target version for this config |
| Git (`git`) | Installs and updates plugins through `vim.pack` |
| `fzf` | Filters file and text search results |
| `lazygit` (optional) | Opens the Git UI for staging and commits |
| `fd` | Finds files by name |
| ripgrep (`rg`) | Searches file contents |
| Nerd Font (optional) | Renders icons in the terminal |


## Directory structure

```text
.
├── .fzf-lua.ignore
├── .gitignore
├── README.md
├── init.lua
└── lua/
    ├── config/
    │   ├── keymaps.lua
    │   └── options.lua
    └── plugins/
        ├── bufferline.lua
        ├── codediff.lua
        ├── fzf-lua.lua
        ├── lazygit.lua
        ├── oil.lua
        └── render-markdown.lua
```

| File | Purpose |
| --- | --- |
| `.fzf-lua.ignore` | Lists default exclusions for file and text searches. |
| `.gitignore` | Keeps the local plugin lockfile out of Git. |
| `README.md` | Documents prerequisites, settings, and plugins. |
| `init.lua` | Loads editor options, keymaps, and plugins. |
| `lua/config/keymaps.lua` | Defines global window and tab navigation keymaps. |
| `lua/config/options.lua` | Defines the leader key and editor options. |
| `lua/plugins/bufferline.lua` | Shows tab titles with file icons and names. |
| `lua/plugins/codediff.lua` | Opens side-by-side Git diffs and history. |
| `lua/plugins/fzf-lua.lua` | Sets up fzf-lua and search keymaps. |
| `lua/plugins/lazygit.lua` | Opens Lazygit in a floating terminal via snacks.nvim. |
| `lua/plugins/oil.lua` | Sets up the Oil file explorer and its shortcut. |
| `lua/plugins/render-markdown.lua` | Adds inline Markdown rendering. |


## Configuration

### Editor Options

- Use `Space` as the leader key.
- Show relative line numbers, with the current line numbered normally.
- Highlight the line under the cursor.
- Enable smart indentation for new lines.
- Use four-space indentation and display tabs four columns wide.
- Use `clipboard=unnamedplus` so `y` and `p` use the macOS system clipboard.
- Ignore case in searches unless the pattern contains uppercase letters.
- Press `Esc` or `Ctrl-[` in Normal mode to clear search highlights without clearing the search pattern.

### Window and Tab Navigation

- In Normal mode, use `Ctrl-h` / `Ctrl-j` / `Ctrl-k` / `Ctrl-l` to focus the window to the left / below / above / right.
- `smart-splits.nvim` is macOS-only and is only needed when sharing `Ctrl-h/j/k/l` with Herdr or another terminal.
- Use `Shift-h` / `Shift-l` to switch to the previous / next tab.
- Use `Ctrl-Shift-h` / `Ctrl-Shift-l` to move the current tab left / right.
- Use `qq` to close the current tab and `qo` to close all other tabs.

## Plugins

### Tabline - bufferline.nvim

- Show Neovim tabs (not buffers) with only a file icon and filename in each tab title.
- Hide the tabline when only one tab is open.

### File Search - fzf-lua

- Use `Space f f` to find files and `Space f g` to search their contents.
- Scroll the preview with `Ctrl-U` and `Ctrl-D`.
- Search from the current Neovim working directory (`:pwd`).
- Include hidden files, respect project ignore rules, and skip caches, dependencies, Python bytecode, and common binary artifacts.

### Explorer - oil.nvim

- Use `Space e` to open a rounded floating explorer with a live preview on the right. Oil gives both panes equal width.
- Use `j` / `k` to move, `h` to go up, and `l` to open an entry.
- Scroll the preview from the file list with `Ctrl-d` / `Ctrl-u`.
- Close the floating explorer with `qq`, `Esc`, or `Ctrl-[`.
- Show hidden files and directories by default.
- Show file icons via `mini.icons`, alongside permissions, size, and modification time.

### Markdown Rendering - render-markdown.nvim

- Render headings, lists, tables, and code blocks in Markdown buffers.
- Use bar-style headings, nested bullet markers, and compact code blocks.
- Hide code fence lines in the rendered view.
- Toggle rendering with `:RenderMarkdown toggle`.

### Git Review - codediff.nvim

- Use `Space d v` to review staged and unstaged changes side by side.
- Move through the file list with `j` / `k` to preview each diff automatically.
- Use `Ctrl-n` / `Ctrl-p` for the next / previous change, `Ctrl-d` / `Ctrl-u` to move one line down / up in the diff, and `qq` to close the diff tab. Line movement from the file list enters the modified pane first.
- Use `Ctrl-h` / `Ctrl-l` between the two diff panes to land on the corresponding line or change boundary.
- Use `Space d h` for the current file’s history or `Space d H` for repository history.
- On first use, CodeDiff may download its native diff library; this requires `curl` or `wget`.

### Git Commits - snacks.nvim

- Press `;g` in Normal mode to open Lazygit in a floating terminal.
- Press `q` in Lazygit to return to Neovim.
