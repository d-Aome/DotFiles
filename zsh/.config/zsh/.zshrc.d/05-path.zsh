# PATH. `path` is the array form of $PATH; -U drops duplicates.
typeset -U path PATH

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Searched first
path=(
  "${KREW_ROOT:-$HOME/.krew}/bin"
  "$VCPKG_ROOT"
  $path
)

# Searched last
path+=(
  "$HOME/.tmux/plugins/tmuxifier/bin"
  "$HOME/.dotnet/tools"
  "$HOME/.local/bin"
)

export PATH
