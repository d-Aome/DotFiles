# Completion. Order matters: fpath, then compinit, then fzf-tab.
fpath=("${ZDOTDIR:-$HOME/.config/zsh}/.zfunc" $fpath)

autoload -Uz compinit && compinit
source ~/fzf-tab/fzf-tab.plugin.zsh
zinit cdreplay -q

# Load fzf-tab (MUST be after compinit)
zinit light Aloxaf/fzf-tab

# Styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu show
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'
