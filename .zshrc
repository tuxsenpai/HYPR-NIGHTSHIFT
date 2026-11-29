# ==========================================
# TUXSENPAI - ZSH CONFIGURATION
# ==========================================

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

# Completion
autoload -Uz compinit
compinit

# Keybindings
bindkey -e

# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (keep near the end)
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Starship prompt
eval "$(starship init zsh)"

# Useful aliases
alias ll='eza -lah --icons'
alias ls='eza --icons'
alias cat='bat'
alias update='checkupdates'

# Fastfetch on interactive shell startup
if [[ -o interactive ]]; then
    fastfetch
fi

# Zoxide - smart directory navigation
eval "$(zoxide init zsh)"

# FZF - fuzzy finder
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh
