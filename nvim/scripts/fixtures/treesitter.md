# Tree-sitter fenced code test

Open this file in Neovim. Put the cursor on a token inside a fence and run `:Inspect`; the Treesitter section should show a capture for the embedded language. The inline code `git status` is a separate Markdown color check.

## Lua

`key`, `enabled`, and `label` should use the Lua property override; `true` and the string should keep their own colors.

```lua
local config = { key = { enabled = true, label = "sample" } }
print(config.key.label)
```

## Python

```python
def greet(name: str) -> str:
    return f"Hello, {name}!"
```

## Rust

```rust
fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}
```

## PowerShell

```powershell
param([string]$Name = 'World')
Write-Output "Hello, $Name!"
```

## Bash

```bash
name=${1:-world}
printf 'Hello, %s!\n' "$name"
```

## TOML

```toml
[editor]
theme = "kanagawa"
line_numbers = true
```

## JSON

```json
{"editor": "neovim", "enabled": true, "count": 2}
```

## JSONC

```jsonc
{
  // Comments should be highlighted as JSON comments.
  "enabled": true
}
```

## JSONL

```jsonl
{"event":"start","ok":true}
{"event":"stop","ok":false}
```

## JavaScript

```javascript
const names = ["Ada", "Grace"];
console.log(names.map((name) => `Hello, ${name}!`));
```

## TypeScript

```typescript
type Settings = { enabled: boolean };
const settings: Settings = { enabled: true };
```

## TSX

```tsx
type Props = { name: string };
export const Greeting = ({ name }: Props) => <strong>Hello, {name}!</strong>;
```

## HTML

```html
<main class="greeting"><p>Hello, world!</p></main>
```

## CSS

```css
.greeting > p:hover {
  color: #e7a678;
  font-weight: 600;
}
```

## Go

```go
package main

import "fmt"

func main() {
    fmt.Println("Hello, world!")
}
```

## YAML

```yaml
editor:
  theme: kanagawa
  line_numbers: true
```

## Dockerfile

```dockerfile
FROM alpine:3.22
WORKDIR /app
CMD ["echo", "Hello, world!"]
```

## Make

```make
.PHONY: hello
hello:
	@printf 'Hello, world!\n'
```

## SQL

```sql
SELECT name, COUNT(*) AS total
FROM events
WHERE active = TRUE
GROUP BY name;
```

## INI

```ini
[editor]
theme=kanagawa
line_numbers=true
```

## Git config

```git_config
[core]
    editor = nvim
[alias]
    st = status --short
```

## Git ignore

```gitignore
# Ignore build output, but keep the placeholder.
/build/*
!/build/.gitkeep
*.log
```

## Git commit message

```gitcommit
Add a Tree-sitter highlighting fixture

Check language injections in Markdown code fences.

# Please enter the commit message for your changes.
```
