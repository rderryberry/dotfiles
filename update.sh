#!/bin/zsh
# Re-stow the claude package, so that files added to a skill are linked into
# ~/.claude. On a new machine, run bootstrap.sh instead.

set -e
# Run from the repo root, wherever this is called from: stow takes its packages
# from the current directory, and the guard below compares against $PWD.
# $0 is this script; :A makes it absolute, resolving symlinks; :h drops the
# file name.
cd "${0:A:h}"

zshrc=~/.zshrc
if [[ ! -L $zshrc || ${zshrc:A} != "$PWD"/* ]]; then
  echo "~/.zshrc is not stowed from this repo, so this looks like a new machine." >&2
  echo "Run ./bootstrap.sh instead." >&2
  exit 1
fi

stow -R --no-folding claude -t "$HOME"
