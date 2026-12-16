#!/bin/zsh

set -e
# Run from the repo root, since stow takes its packages from the current directory
cd "${0:A:h}"

stow --no-folding claude -t "$HOME"
stow git inputrc ripgrep tmux zsh -t "$HOME"
mkdir -p "$HOME/.config/nvim"
stow nvim -t "$HOME/.config/nvim"
