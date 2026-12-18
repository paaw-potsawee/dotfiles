# Oh My Zsh setup
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="refined"  # Or change to "agnoster", "bira", etc.

# Essential plugins
plugins=(git)

source $ZSH/oh-my-zsh.sh

# Enable auto-suggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# Enable syntax highlighting
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# History
HISTSIZE=1000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt  appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Better completion
autoload -Uz compinit && compinit
autoload -Uz promptinit && promptinit

# Keybindings
bindkey -e

export PATH=$PATH:/usr/local/go/bin
export PATH="$HOME/.cargo/bin:$PATH"
export PATH=$PATH:$(go env GOPATH)/bin
export PATH="$PATH:$HOME/.dotnet/tools"

# change editory for yazi
# Neovim is installed user-locally (see README) and must shadow apt's /usr/bin/nvim (0.9.5,
# too old for current plugins). Prepend ~/.local/bin here too, not just via ~/.local/bin/env
# sourced below, and alias nvim explicitly: a long-running shell may have hashed the old
# /usr/bin/nvim path (fix in such a shell: `hash -r`).
case ":$PATH:" in
	*":$HOME/.local/bin:"*) ;;
	*) export PATH="$HOME/.local/bin:$PATH" ;;
esac
alias nvim="$HOME/.local/bin/nvim"
export EDITOR="$HOME/.local/bin/nvim"

# config for yazi
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# fnm https://github.com/Schniz/fnm.git
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"

# custom local command and config
mkdc () {
	mkdir -p "$1" && cd "$1"
}

[ -s "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# bun completions
[ -s "/home/potsawee/.bun/_bun" ] && source "/home/potsawee/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# antigravity
alias agy='/mnt/c/Users/potsawee/AppData/Local/Programs/Antigravity\ IDE/bin/antigravity-ide'

# Vite+ bin (https://viteplus.dev)
[ -s "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"
