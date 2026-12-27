# Greeting, skipped inside tmux
if [[ -z "$TMUX" && $- == *i* ]]; then
    fastfetch
fi 
