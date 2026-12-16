#!/bin/zsh
# Re-stow every package, so that files added to or removed from the repo are
# linked or unlinked. On a new machine, run bootstrap.sh instead.

set -e
# Run from the repo root, wherever this is called from: the guard below compares
# against $PWD.
# $0 is this script; :A makes it absolute, resolving symlinks; :h drops the
# file name.
cd "${0:A:h}"

zshrc=~/.zshrc
if [[ ! -L $zshrc || ${zshrc:A} != "$PWD"/* ]]; then
  echo "~/.zshrc is not stowed from this repo, so this looks like a new machine." >&2
  echo "Run ./bootstrap.sh instead." >&2
  exit 1
fi

./bootstrap.sh
