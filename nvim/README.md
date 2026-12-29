# Neovim config

## Prerequisites

| Tool | Purpose |
| --- | --- |
| Neovim 0.13 | Runs this config |
| `git` | Plugin installation and Git workflows |
| `fzf`, `rg` | File and text search |
| `fd` (optional) | Faster filename search |
| `curl` or `wget` | First-time CodeDiff library download |
| `lazygit` (optional) | Floating Git UI |
| Nerd Font (optional) | File icons |

## Directory structure

```text
.
├── .fzf-lua.ignore
├── .gitignore
├── README.md
├── init.lua
└── lua/
    ├── config/
    │   ├── autocmds.lua
    │   ├── keymaps.lua
    │   └── options.lua
    └── plugins/
        ├── bufferline.lua
        ├── codediff.lua
        ├── fzf-lua.lua
        ├── kanagawa.lua
        ├── lazygit.lua
        ├── oil.lua
        ├── render-markdown.lua
        └── smart-splits.lua
```

## Editor

- Leader: `Space`. System clipboard, four-space indents, relative line numbers.
- Highlight the cursor line only in the focused window.
- Search: smart case. `Esc` / `Ctrl-[` clears highlights.
- Windows: `Ctrl-h/j/k/l` to move left/down/up/right.
- Buffers: `Shift-h/l` to switch.
- Tabs: `gT/gt` to switch, `Ctrl-Shift-h/l` to reorder, `qq` to close, `qo` to close others.

## Plugins

### Colorscheme

- plugin: `kanagawa.nvim`
- Theme: Kanagawa Wave with transparent editor, gutter, and floating windows.

### Window navigation

- plugin: `smart-splits.nvim`
- plugin: `smart-splits-backend-herdr`
- macOS only. Needed when sharing `Ctrl-h/j/k/l` with Herdr or another terminal.

### Bufferline

- plugin: `bufferline.nvim`
- Inactive buffers are transparent; the active buffer has a charcoal background. Hidden when one buffer is open.

### File search

- plugin: `fzf-lua`
- `Space f f` finds files; `Space f g` searches text. Both start from `:pwd`.
- `Ctrl-d/u` scrolls the preview. Hidden files are included; ignore rules are respected.

### File explorer

- plugin: `oil.nvim`
- plugin: `mini.icons`
- `Space e`: floating explorer with live preview on the right.
- `j/k`: move. `h/l`: parent/open. `Ctrl-d/u`: scroll preview. `qq` / `Esc`: close.
- Shows hidden files, icons, permissions, size, and modification time.

### Markdown

- plugin: `render-markdown.nvim`
- Inline headings, lists, tables, and compact code blocks.
- Toggle with `:RenderMarkdown toggle`.

### Git review

- plugin: `codediff.nvim`
- `Space d v`: review changes. `j/k` in the file list previews each diff.
- `Ctrl-n/p`: next/previous change. `Ctrl-d/u`: one line down/up. `Ctrl-h/l`: switch diff sides and align the cursor.
- `-`: stage/unstage a file. `Space h s/u`: stage/unstage a hunk. `gS`: switch staged/unstaged view.
- `Space d h`: file history. `Space d H`: repo history. `qq`: close.
- First use may download the diff library via `curl` or `wget`.

### Git commits

- plugin: `snacks.nvim`
- `;g`: open Lazygit in a float with theme-matched borders. `q`: return to Neovim.
