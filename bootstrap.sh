#!/bin/zsh

stow claude git inputrc ripgrep tmux zsh -t "$HOME"
mkdir -p "$HOME/.config/nvim"
stow nvim -t "$HOME/.config/nvim"
