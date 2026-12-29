# Neovim config

## Prerequisites

| Tool | Purpose |
| --- | --- |
| Neovim 0.13.0 | Target version for this config |
| Git (`git`) | Installs and updates plugins through `vim.pack` |
| `fzf` | Filters file and text search results |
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
    │   └── options.lua
    └── plugins/
        ├── fzf-lua.lua
        ├── oil.lua
        └── render-markdown.lua
```

| File | Purpose |
| --- | --- |
| `.fzf-lua.ignore` | Lists default exclusions for file and text searches. |
| `.gitignore` | Keeps the local plugin lockfile out of Git. |
| `README.md` | Documents prerequisites, settings, and plugins. |
| `init.lua` | Loads editor options and plugins. |
| `lua/config/options.lua` | Defines the leader key and editor options. |
| `lua/plugins/fzf-lua.lua` | Sets up fzf-lua and search keymaps. |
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

## Plugins

### File Search - fzf-lua

- Use `Space f f` to find files and `Space f g` to search their contents.
- Scroll the preview with `Ctrl-U` and `Ctrl-D`.
- Search from the current Neovim working directory (`:pwd`).
- Include hidden files, respect project ignore rules, and skip caches, dependencies, Python bytecode, and common binary artifacts.

### Explorer - oil.nvim

- Use `Space e` to open the current file’s directory in a floating Oil window with a live preview on the right.
- Use `j` / `k` to move, `h` to go up, and `l` to open an entry.
- Close with `q` or `Esc` (`Ctrl-[`).
- Show hidden files and directories by default.
- Show file icons via `mini.icons`, alongside permissions, size, and modification time.
- Use a rounded border and cap the floating layout at 200 columns.

### Markdown Rendering - render-markdown.nvim

- Render headings, lists, tables, and code blocks in Markdown buffers.
- Use bar-style headings, nested bullet markers, and compact code blocks.
- Hide code fence lines in the rendered view.
- Toggle rendering with `:RenderMarkdown toggle`.
