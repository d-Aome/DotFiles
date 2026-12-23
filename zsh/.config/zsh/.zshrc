# Loader only: settings live in rc.d/, loaded in filename order.
#
#   env variable  -> rc.d/00-env.zsh
#   PATH entry    -> rc.d/05-path.zsh
#   alias         -> rc.d/50-aliases.zsh
#   new tool      -> new file, rc.d/NN-name.zsh (picked up automatically)
#   secrets       -> ~/.zshrc.local (outside this repo, never committed)

for _rc in "${ZDOTDIR:-$HOME/.config/zsh}"/rc.d/*.zsh(N); do
  source "$_rc"
done
unset _rc

[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local
