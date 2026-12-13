# nvim

My Neovim configuration for C, C++, Rust, Lua, and assembly development. Minimum abstractions and dependencies. Written in Lua, uses built-in package management and LSP configuration and locally compiled Tree-sitter parsers.

## Configuration

- Native LSP setup for `clangd`, `lua-language-server`, and `rust-analyzer`. Includes diagnostics, references, rename, code actions, inlay hints, and Rust macro expansion.
- Bundled grammars and queries for C, C++, Lua, Rust, NASM, and Python.
- Telescope file and text search; Blink completion with documentation and signature help.

### Plugins

Managed by `vim.pack`; definitions are in [lua/pkgs/specs.lua](lua/pkgs/specs.lua).

| Plugin | Purpose | Version selection |
| --- | --- | --- |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | File, text, and symbol search | `v0.2.1` |
| [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Native fuzzy sorter | Default branch |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Telescope dependency | Default branch |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion | `1.*` |
| [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | Colorscheme | Default branch |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding help | Default branch |

## Requirements

The parser Makefile supports **macOS and Linux**.

| Tool | Used for |
| --- | --- |
| [Neovim 0.12+](https://neovim.io/news/release-0.12/) | Built-in `vim.pack` |
| Git | Configuration and plugin downloads |
| C compiler, Make, CMake | Parser and Telescope native builds |
| Rust toolchain with Cargo | Building Blink's fuzzy matcher |
| Tree-sitter CLI 0.25+ and Node.js | Generating and compiling the bundled grammars |
| ripgrep (`rg`) and fd-find(`fd`) | Telescope file search and grep |

Install the language servers you use: `clangd`, `lua-language-server`, and `rust-analyzer`. For Rust managed by rustup:

```sh
rustup component add rust-analyzer rust-src
```

A clipboard provider is needed for system clipboard access.

A Nerd Font is needed to display the completion icons correctly.

## Installation

### 1. Clone

Back up any existing Neovim configuration.

```sh
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
git clone https://github.com/pleskunov/nvim "$config_dir"
cd "$config_dir"
```

### 2. Adjust the configuration

- **clangd:** [lua/langs/clangd.lua](lua/langs/clangd.lua) uses `/opt/homebrew/opt/llvm/bin/clangd` and a Homebrew `--query-driver` path. Adjust these to match your installation, or replace the `cmd` table with `cmd = { 'clangd' }` to use `PATH` without a custom query driver.
- Python LSP definitions for Ruff and ty are included but both LSPs are disabled by default. Install their executables and uncomment their entries in [lua/langs/init.lua](lua/langs/init.lua) to enable them.

### 3. Build parsers and launch

Run from the configuration directory:

```sh
make all
nvim
```

`make` detects Neovim's Tree-sitter ABI and builds all six parsers into `parser/`.

On first launch, plugins are downloaded automatically. Installation hooks build Telescope's native sorter with CMake and Blink's matcher with Cargo. Blink's automatic prebuilt binary downloads are disabled.

Run `:checkhealth` after installation. For C/C++ projects, provide `compile_commands.json` or a suitable `.clangd` configuration.

## Keybindings

Leader is **Space**. Bindings below use Normal mode unless stated otherwise. LSP bindings become available when a server attaches.

| Keys | Action |
| --- | --- |
| `Shift-h` / `Shift-l` | Previous / next buffer |
| `<leader>sv` / `<leader>sh` | Vertical / horizontal split |
| `<leader>sf` / `<leader>sg` | Find files / live grep |
| `<leader>sw` / `<leader>sW` | Search word / WORD under cursor |
| `<leader>fb` / `<leader>fh` | Find buffers / help tags |
| `Alt-p` | Toggle Telescope preview inside a picker |
| `K` / `Ctrl-k` | LSP hover / signature help |
| `gd` / `gD` / `gI` | Definition / declaration / implementation |
| `gr` / `<leader>D` | References / type definition |
| `<leader>rn` / `<leader>ca` | Rename / code action |
| `<leader>ds` / `<leader>ws` | Document / workspace symbols |
| `<leader>df` / `<leader>ih` | Diagnostic popup / toggle supported inlay hints |
| `<leader>me` | Expand Rust macro in a vertical split |
| `<leader>th` / `<leader>tu` | Hide / show context header |
| `Alt-j` / `Alt-k` | Move line or Visual selection down / up |
| `<leader>d` | Delete without replacing the yank register; Normal or Visual mode |
| `<leader>p` | Paste without replacing the yank register; Visual mode |
| `<leader>mm` | Run `:make` in the current directory |
| `<leader>?` | Show buffer-local keybindings |

Completion uses Blink's default preset: `Ctrl-Space` opens the menu, `Ctrl-n` / `Ctrl-p` selects items, `Ctrl-y` accepts, and `Ctrl-e` closes it.

## Maintenance

Update plugins with `:lua vim.pack.update()`. Review the changes, use `:write` to apply, then restart Neovim. Native build hooks run on updates too.

| Command | Action |
| --- | --- |
| `make info` | Show compiler, platform, ABI, and grammars |
| `make rebuild` | Rebuild all parsers |
| `make CC=clang` | Build using Clang |
| `make clean` | Remove compiled parsers and ABI stamps |
| `make purge` | Also remove generated parser sources; retain grammars and scanners |

`NVIM`, `TS`, and `ABI` can also be overridden on the Make command line. Rebuild parsers after a Neovim ABI change.

## Layout

| Path | Contents |
| --- | --- |
| `init.lua` | Startup sequence |
| `lua/core/` | Options, keybindings, autocommands, caches |
| `lua/pkgs/` | Plugin list and native build hooks |
| `lua/langs/` | LSP definitions and bindings |
| `lua/ts/` | Tree-sitter activation |
| `lua/line/` | Local statusline |
| `lua/lib/` | Small filesystem, keymap, and command helpers |
| `after/plugin/` | Plugin settings and context header |
| `grammars/`, `queries/` | Grammar sources and Tree-sitter queries |
| `parser/` | Generated parser libraries; ignored by Git |

The statusline comes from [justline.nvim](https://github.com/pleskunov/justline.nvim). The context header is adapted from [Tony's configuration](https://github.com/tonybanters/nvim). Grammar sources retain their upstream metadata in each `tree-sitter.json`.
