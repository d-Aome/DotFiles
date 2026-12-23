# Shell integrations
command -v tmuxifier >/dev/null && eval "$(tmuxifier init -)"
command -v fzf >/dev/null && eval "$(fzf --zsh)"
if [ -n "$CONTAINER_ID" ]; then
    eval "$(zoxide init zsh)"
else 
    eval "$(zoxide init --cmd cd zsh)"
fi 
