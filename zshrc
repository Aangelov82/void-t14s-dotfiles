# Пътища
export PATH="$HOME/.local/bin:$PATH"

# История (удобно търсене със стрелки нагоре/надолу)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Автоматично дописване (Tab)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Търсене в историята с началните букви (напр. пишеш ytbg + стрелка нагоре)
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search

# Чист двуредов Prompt (щадящ очите, без излишни икони)
setopt PROMPT_SUBST
PROMPT=$'\n%F{#61afef}%~%f\n%(?.%F{#98c379}.%F{#e06c75})❯%f '

# Полезни съкращения
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias grep='grep --color=auto'

# Плъгини (пътища за Void Linux)
if [ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5c6370'
fi

if [ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
elif [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Съкращения за Void Linux (XBPS и почистване)
alias update='sudo xbps-install -Su'
alias install='sudo xbps-install -S'
alias search='xbps-query -Rs'
alias remove='sudo xbps-remove -Ro'
alias clean='sudo xbps-remove -Oo && sudo vkpurge rm all'
alias dotsync='~/void-t14s-dotfiles/sync.sh'
alias dotsync='~/void-t14s-dotfiles/sync.sh'
