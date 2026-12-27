# Read by every zsh, including scripts, so keep it minimal.
# Interactive settings go in $ZDOTDIR/.zshrc.d/.

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}"

export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship/starship.toml"

if [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then . "$HOME/.nix-profile/etc/profile.d/nix.sh"; fi # added by Nix installer
