# Neovim config

## Prerequisites

| Tool | Purpose |
| --- | --- |
| Neovim 0.13.0 | Target version for this config |
| Git (`git`) | Installs and updates plugins through `vim.pack` |
| `fd` | Finds files by name |
| ripgrep (`rg`) | Searches file contents |
| Nerd Font (optional) | Renders icons in the terminal |

## Directory structure

```text
.
├── README.md
├── init.lua
└── lua/
    └── config/
        └── options.lua
```

`init.lua` loads `config.options` on startup. When adding a step, update this tree to reflect any configuration files or directories added, moved, or removed.

## Step 1. Editor basics

- Use `Space` as the leader key.
- Enable smart indentation for new lines.
- Use `clipboard=unnamedplus` so `y` and `p` use the macOS system clipboard.

