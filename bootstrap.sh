#!/bin/zsh

set -e

stow --no-folding claude -t "$HOME"
stow git inputrc ripgrep tmux zsh -t "$HOME"
mkdir -p "$HOME/.config/nvim"
stow nvim -t "$HOME/.config/nvim"
