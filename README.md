# Dotfiles

These are my personal dotfiles for shell and Neovim. This document lists all CLI tools and plugins used, with links and install tips, for easy reinstallation or migration to a new machine.

## Table of Contents

- [Shell Environment: Zsh](#shell-environment-zsh)
- [CLI Tools](#cli-tools)
- [Neovim Plugins and Tools](#neovim-plugins-and-tools)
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
  - pnpm: `$HOME/.local/share/pnpm`
- **Editor**: Neovim (`nvim`)
- **File Manager Integration**: [yazi](https://github.com/sxyazi/yazi) (CLI & Neovim, see below)

### .zshrc Excerpt

```sh
plugins=(git)
source $ZSH/oh-my-zsh.sh
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export PATH="$HOME/.cargo/bin:$PATH"
export EDITOR=/usr/local/bin/nvim
```

## CLI Tools

- **git** – version control
- **yazi** – terminal file manager
- **pnpm** – fast JS package manager
- **go** – Go language support
- **cargo** – Rust package manager
- **nvim** – Neovim text editor

LSP/formatter servers (installed for Neovim, but also usable from CLI):

- `typescript-language-server`
- `pyright`
- `gopls`
- `clangd`
- `jsonls`
- `html-lsp` (html)
- `css-lsp` (css)
- `bash-language-server`
- `lua-language-server`
- `prettier`
- `black`
- `gofmt`
- `clang-format`
- `stylua`

## Neovim Plugins and Tools

Managed using [`lazy.nvim`](https://github.com/folke/lazy.nvim).

### Core Plugins (see `.config/nvim/lua/plugins/init.lua`)

- `williamboman/mason.nvim` (LSP/DAP installer)
- `williamboman/mason-lspconfig.nvim`
- `neovim/nvim-lspconfig`
- `hrsh7th/nvim-cmp` (completion)
- `L3MON4D3/LuaSnip` (snippets)
- `saadparwaiz1/cmp_luasnip`
- `stevearc/conform.nvim` (formatter)
- `folke/tokyonight.nvim` (theme)
- `folke/which-key.nvim`
- `nvim-telescope/telescope.nvim`
- `nvim-telescope/telescope-fzf-native.nvim`
- `nvim-treesitter/nvim-treesitter`
- `mikavilpas/yazi.nvim` (Yazi file manager integration)
- `folke/snacks.nvim` (dependency of yazi.nvim)

### Notable Config Snippets

- Keymappings, custom telescope commands, and Treesitter languages are set in the corresponding `.config/nvim/lua/config/*.lua` files.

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

# Neovim
sudo apt install neovim

# Lazy.nvim (auto-installed via config)
# See .config/nvim/lua/config/lazy.lua

# Yazi (file manager)
cargo install --locked yazi-fm

# pnpm
curl -fsSL https://get.pnpm.io/install.sh | sh -

# Language servers (example for npm-based ones)
npm i -g typescript-language-server pyright bash-language-server vscode-langservers-extracted

# Formatters
npm i -g prettier
pip install black
cargo install stylua
go install golang.org/x/tools/cmd/gofmt@latest
sudo apt install clang-format
```

> For more plugin install steps, see each plugin’s GitHub page or check your Neovim config.

## References

- [Neovim Plugins](https://github.com/paaw-potsawee/dotfiles/tree/main/.config/nvim/lua/plugins)
- [Zsh Config](https://github.com/paaw-potsawee/dotfiles/blob/main/.zshrc)
- [Yazi Config](https://github.com/paaw-potsawee/dotfiles/tree/main/.config/yazi)
- [Code Search (see full repo)](https://github.com/paaw-potsawee/dotfiles/search)

---

