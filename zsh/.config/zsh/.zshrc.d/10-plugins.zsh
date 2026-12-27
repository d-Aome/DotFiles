# Zinit and plugins

# Pick emacs keys first: EDITOR=nvim contains "vi", so zsh would default to vi
# mode and plugin/completion shortcuts would land in the wrong keymap.
bindkey -e

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# Zsh Plugins (Syntax, Completions, etc.)
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-autosuggestions

# Snippets (OMZ functionality) in background
zinit wait'1' lucid for \
     OMZL::git.zsh \
     OMZP::git \
     OMZP::sudo \
     OMZP::archlinux \
     OMZP::aws \
     OMZP::kubectl \
     OMZP::kubectx \
     OMZP::command-not-found
