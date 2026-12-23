# Loader only: settings live in .zshrc.d/, loaded in filename order.
#
#   env variable  -> .zshrc.d/00-env.zsh
#   PATH entry    -> .zshrc.d/05-path.zsh
#   alias         -> .zshrc.d/50-aliases.zsh
#   new tool      -> new file, .zshrc.d/NN-name.zsh (picked up automatically)
#   secrets       -> ~/.zshrc.local (outside this repo, never committed)

for _rc in "${ZDOTDIR:-$HOME/.config/zsh}"/.zshrc.d/*.zsh(N); do
  source "$_rc"
done
unset _rc

[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local
