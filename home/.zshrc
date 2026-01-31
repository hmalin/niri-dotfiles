eval "$(starship init zsh)"

# history setup
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify
source /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

export PATH="$HOME/.local/bin:$PATH"

eval "$(zoxide init zsh)"

# Initialize zsh completion system
autoload -Uz compinit
compinit
#zoxide cd
alias cd="z"
#ls eza
alias ls="eza --icons"
# Long listing with icons and git info
alias ll="eza -l --git --icons"
# Tree view
alias lt="eza --tree --level=2 --icons"
# List all (including dotfiles)
alias la="eza -la --icons"
# Flux CLI completion
if command -v flux >/dev/null 2>&1; then
  source <(flux completion zsh)
  compdef _flux flux
fi

fastfetch