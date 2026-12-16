#!/bin/zsh

set -e
# Run from the repo root, since stow takes its packages from the current directory
cd "${0:A:h}"

# Run stow with the given arguments, saying what to do next if it fails. -R also
# removes links to files that are no longer in the repo.
link() {
  if ! stow -R "$@"; then
    echo "Could not link everything, so bootstrap.sh stopped at: stow -R $*" >&2
    echo "If stow lists existing files above, move or delete them, then rerun ./bootstrap.sh." >&2
    exit 1
  fi
}

link --no-folding claude -t "$HOME"
link git inputrc ripgrep tmux zsh -t "$HOME"
mkdir -p "$HOME/.config/nvim"
link nvim -t "$HOME/.config/nvim"
