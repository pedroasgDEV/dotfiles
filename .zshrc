# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="heapbytes"

plugins=(
    git
    git-flow
    archlinux
    zsh-autosuggestions
    zsh-syntax-highlighting
    pyenv
    thefuck
    zsh-navigation-tools
    asdf
    python
    docker
    docker-compose
    tmux
    tmuxinator
    httpie
    procs
)

source $ZSH/oh-my-zsh.sh

# Check archlinux plugin commands here
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/archlinux

# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos

# fastfetch. Will be disabled if above colorscript was chosen to install
#fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up icons for files/folders in terminal
alias ls='eza -a --icons'
alias ll='eza -al --icons'
alias lt='eza -a --tree --level=1 --icons'

# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

export PATH="$HOME/.local/bin:$PATH"
export CM_CACHE="$HOME/.cache/clipmenu"
export TERMINAL="wezterm"
export PAGER="less -R"
export GPG_TTY=$(tty)

# Created by `pipx` on 2026-01-25 13:59:34
export PATH="$PATH:/home/pedro/.local/bin"
[ -f "$HOME/.ghcup/env" ] && source "$HOME/.ghcup/env"
export PATH="$HOME/.ghcup/bin:$PATH"
export PATH="<CAMINHO_BIN>:$PATH"
export PATH="/home/pedro/R/x86_64-pc-linux-gnu-library/4.6/irace/bin:$PATH"
