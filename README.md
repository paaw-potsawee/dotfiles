# Dotfiles

These are my personal dotfiles for shell and Neovim. This document lists all CLI tools and plugins used, with links and install tips, for easy reinstallation or migration to a new machine.

- **Dotfiles manager**: [GNU Stow](https://www.gnu.org/software/stow/) — the whole repo is one package: `cd ~/dotfiles && stow .`

## Table of Contents

- [Shell Environment: Zsh](#shell-environment-zsh)
- [CLI Tools](#cli-tools)
- [Neovim Setup](#neovim-setup)
- [Other Tools & Themes](#other-tools--themes)
- [Installation](#installation)
- [References](#references)

---

## Shell Environment: Zsh

- **Oh My Zsh**
  - Framework for managing Zsh config.
  - Plugins: `git`
  - Theme: `refined` (changeable)
  - Custom plugins:
    - zsh-autosuggestions
    - zsh-syntax-highlighting

- **Path customizations** (see `.zshrc`):
  - Go: `/usr/local/go/bin`
  - Rust: `$HOME/.cargo/bin`
  - Neovim: `$HOME/.local/bin` (prepended via `~/.local/bin/env`, shadows apt's `/usr/bin/nvim`)
- **Editor**: Neovim (`$HOME/.local/bin/nvim`, see Neovim Setup below)
- **File Manager Integration**: [yazi](https://github.com/sxyazi/yazi) (CLI & Neovim, see below)

## CLI Tools

- **git** – version control
- **stow** – dotfiles symlink manager (`stow .`)
- **yazi** – terminal file manager
- **pnpm** – fast JS package manager
- **go** – Go language support
- **cargo** – Rust package manager
- **nvim** – Neovim text editor (latest stable, installed user-locally — see below)
- **tree-sitter CLI** – required by nvim-treesitter's `main` branch to build parsers
- **ripgrep** – required for Telescope `live_grep`
- **make + a C compiler** – required to build `telescope-fzf-native` and treesitter parsers

> This Neovim setup intentionally has **no LSP, no completion engine, and no formatter** — no language servers or formatters need to be installed for it.

## Neovim Setup

Based on [kickstart-modular.nvim](https://github.com/dam9000/kickstart-modular.nvim), adapted to keep **[lazy.nvim](https://github.com/folke/lazy.nvim)** as the plugin manager (upstream now uses built-in `vim.pack`). It is deliberately lightweight: theme + searching + syntax highlighting only.

Layout (mirrors kickstart-modular):

```
.config/nvim/
├── init.lua                  # requires options / keymaps / config.lazy / autocmds
└── lua/
    ├── options.lua           # editor options (leader = Space)
    ├── keymaps.lua           # window/tab/split maps, diagnostic config
    ├── autocmds.lua          # trim trailing whitespace, highlight-on-yank
    ├── plugins.lua           # plugin load order
    ├── config/lazy.lua       # lazy.nvim bootstrap
    └── kickstart/plugins/
        ├── tokyonight.lua    # theme (+ custom tabline, orange hint / red error)
        ├── which-key.lua     # keymap hints
        ├── telescope.lua     # fuzzy search (ivy theme, <leader>f* maps, git pickers)
        ├── treesitter.lua    # syntax highlighting (main branch API, auto-install parsers)
        └── yazi.lua          # Yazi integration (<leader>cf / <leader>cc)
```

### Plugins

Managed using `lazy.nvim` (versions pinned in `lazy-lock.json`):

- `folke/tokyonight.nvim` – theme (night style)
- `folke/which-key.nvim` – keymap hints
- `nvim-telescope/telescope.nvim` + `telescope-fzf-native.nvim` – fuzzy finding/searching
- `nvim-treesitter/nvim-treesitter` – syntax highlighting
- `mikavilpas/yazi.nvim` (+ `folke/snacks.nvim` dependency) – Yazi file-manager integration

Explicitly **not** used: LSP servers (`nvim-lspconfig`/`mason`), completion (`nvim-cmp`/`blink.cmp`), formatters (`conform.nvim`), file trees, git signs.

Keybindings: `<leader>ff` find files, `<leader>fg` live grep, `<leader>fb` buffers, `<leader>fs` word under cursor, `<leader>gs/gb/gc` git pickers, `<leader>cf` Yazi at current file, `<leader>cc` Yazi in cwd, `ss/sv` splits, `sh/sk/sj/sl` and `<C-hjkl>` window focus, `<leader>tn/tq` tabs.

## Other Tools & Themes

- **Everforest Medium flavor for Yazi**:
  - Theme: [everforest-medium.yazi](https://github.com/Chromium-3-Oxide/everforest-medium)
  - Install: `ya pack -a Chromium-3-Oxide/everforest-medium`

## Installation

Below are the install commands for the main tools (run these on a fresh system):

```sh
# Zsh
sudo apt install zsh

# Oh My Zsh
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Plugins for Zsh
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting

# Dotfiles (GNU Stow, then deploy)
sudo apt install stow
git clone https://github.com/paaw-potsawee/dotfiles.git ~/dotfiles
# Oh My Zsh installer creates a default ~/.zshrc, which Stow refuses to overwrite — back it up first
[ -f ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.bak
cd ~/dotfiles && stow .

# Neovim (latest stable, user-local — apt's neovim is too old for this config)
mkdir -p ~/.local/share/nvim-stable ~/.local/bin
curl -fsSL -o /tmp/nvim.tar.gz https://github.com/neovim/neovim/releases/download/stable/nvim-linux-x86_64.tar.gz
tar -xzf /tmp/nvim.tar.gz -C ~/.local/share/nvim-stable --strip-components=1
ln -sf ~/.local/share/nvim-stable/bin/nvim ~/.local/bin/nvim
# ~/.zshrc sets EDITOR="$HOME/.local/bin/nvim" and ~/.local/bin/env prepends ~/.local/bin to PATH

# tree-sitter CLI (required by nvim-treesitter main branch)
curl -fsSL -o /tmp/tree-sitter.gz https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-x64.gz
gunzip -f /tmp/tree-sitter.gz && install -m 0755 /tmp/tree-sitter ~/.local/bin/tree-sitter

# Telescope / treesitter build tools (Ubuntu/Debian: fd package is fd-find, binary is fdfind)
sudo apt install ripgrep fd-find make gcc
ln -sf /usr/bin/fdfind ~/.local/bin/fd

# Lazy.nvim (auto-installed on first launch via lua/config/lazy.lua)
nvim --headless "+Lazy sync" +qa

# Yazi (file manager) — repo config targets Yazi 26.x; fetcher schema changed in 26.x (25.x rejects it)
cargo install --locked yazi-fm yazi-cli

# pnpm
curl -fsSL https://get.pnpm.io/install.sh | sh -
```

> For more plugin install steps, see each plugin’s GitHub page or check your Neovim config.

## References

- [Neovim Plugins](https://github.com/paaw-potsawee/dotfiles/tree/main/.config/nvim/lua/kickstart/plugins)
- [Zsh Config](https://github.com/paaw-potsawee/dotfiles/blob/main/.zshrc)
- [Yazi Config](https://github.com/paaw-potsawee/dotfiles/tree/main/.config/yazi)
- [Code Search (see full repo)](https://github.com/paaw-potsawee/dotfiles/search)

---
