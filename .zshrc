# History
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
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

bindkey -e

# Optional Zsh plugins
for plugin in \
    /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
    /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
    "$HOME/.local/share/zsh-autosuggestions/zsh-autosuggestions.zsh"; do
    if [[ -r "$plugin" ]]; then
        source "$plugin"
        break
    fi
done

# Prompt
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi

# Aliases
if (( $+commands[eza] )); then
    alias ls='eza --icons'
    alias ll='eza -lah --icons'
fi

if (( $+commands[bat] )); then
    alias cat='bat'
fi

# Interactive shell tools
if [[ -o interactive ]] && (( $+commands[fastfetch] )); then
    fastfetch
fi

if (( $+commands[zoxide] )); then
    eval "$(zoxide init zsh)"
fi

# FZF (when installed in the standard shared-data location)
[[ -r /usr/share/fzf/key-bindings.zsh ]] && source /usr/share/fzf/key-bindings.zsh
[[ -r /usr/share/fzf/completion.zsh ]] && source /usr/share/fzf/completion.zsh

# Syntax highlighting belongs near the end
for plugin in \
    /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
    /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
    "$HOME/.local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"; do
    if [[ -r "$plugin" ]]; then
        source "$plugin"
        break
    fi
done
