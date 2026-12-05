#!/bin/zsh
# Re-stow the claude package, so that files added to a skill are linked into
# ~/.claude. On a new machine, run bootstrap.sh instead.

set -e
cd "${0:A:h}"

zshrc=~/.zshrc
if [[ ! -L $zshrc || ${zshrc:A} != "$PWD"/* ]]; then
  echo "~/.zshrc is not stowed from this repo, so this looks like a new machine." >&2
  echo "Run ./bootstrap.sh instead." >&2
  exit 1
fi

stow -R --no-folding claude -t "$HOME"
