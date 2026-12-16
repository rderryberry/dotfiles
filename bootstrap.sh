#!/bin/zsh

set -e
# Run from the repo root, since stow takes its packages from the current directory
cd "${0:A:h}"

if ! stow --no-folding claude -t "$HOME"; then
  echo "Could not link the claude package, so bootstrap.sh stopped before linking the others." >&2
  echo "If stow lists existing files above, move or delete them, then rerun ./bootstrap.sh." >&2
  exit 1
fi
stow git inputrc ripgrep tmux zsh -t "$HOME"
mkdir -p "$HOME/.config/nvim"
stow nvim -t "$HOME/.config/nvim"
