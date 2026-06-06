HISTFILE=~/.zshhistory
HISTSIZE=1000
SAVEHIST=1000
setopt appendhistory

alias zshrc="code ~/.zshrc"

# Source common configurations (NVM, Bun, SDKMAN, Nala, Aliases, etc.)
if [ -f ~/.dotfiles/.commonrc ]; then
    source ~/.dotfiles/.commonrc
fi

fastfetch

# Oh My Posh
eval "$(oh-my-posh init zsh --config ~/.dotfiles/oh-my-posh/themes/onedark.omp.json)"


# Added by Antigravity CLI installer
export PATH="/home/johannes/.local/bin:$PATH"
