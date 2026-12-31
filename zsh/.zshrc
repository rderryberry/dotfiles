# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# No theme: the prompt is set in ~/.zsh_prompt
ZSH_THEME=""

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
plugins=(
  1password
  alias-finder
  brew
  colored-man-pages
  colorize
  command-not-found
  copybuffer
  copyfile
  copypath
  dircycle
  dotenv
  fzf
  gh
  git
  gitfast
  history
  jsontools
  macos
  pip
  poetry
  python
  rsync
  tmux
  zsh-interactive-cd
)

source $ZSH/oh-my-zsh.sh

# User configuration

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Custom aliases
[[ -r ~/.zsh_aliases ]] && source ~/.zsh_aliases

# Custom prompt
[[ -r ~/.zsh_prompt ]] && source ~/.zsh_prompt

setopt noincappendhistory
setopt nosharehistory

################################################################################################

# ~/.zsh_mamba: create with `mamba shell init --shell zsh --rc-file ~/.zsh_mamba`
[[ -r ~/.zsh_mamba ]] && source ~/.zsh_mamba

re-source () {
  cur_dir=$(pwd)
	echo "Re-sourcing zshrc from $cur_dir...\n"
	source ~/.zshrc
	echo "Returning to $cur_dir...\n"
	cd $cur_dir
}

alias nproc="sysctl -n hw.logicalcpu"

################################################################################
# Environment Variables
################################################################################

# ripgrep only reads its config file when this is set
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"

# System CXX compilers
export CC=$(xcrun --find clang)
export CXX=$(xcrun --find clang++)
        
################################################################################
# Available Projects
################################################################################

# Each ~/.projects/<name>.yaml holds env vars that __tmux_init exports
# in a tmux session named <name>.
list-projects () {
  local f
  local -a files=(~/.projects/*.yaml(N.))
  echo "Available projects:\n"
  if (( ! $#files )); then
    echo "\t(none)"
    return
  fi
  for f in $files; do
    echo "\t$f:t:r"
  done
}

# Tmux initialisation
[[ -r ~/.zsh_tmux ]] && source ~/.zsh_tmux

# ~/.zsh_paths: this machine's folders, such as GIT_REPO_DIR. Not in the repo; see README.md.
[[ -r ~/.zsh_paths ]] && source ~/.zsh_paths

# Sandboxed coding agents: jail-claude, jail-codex, jail-box
[[ -n $GIT_REPO_DIR && -r $GIT_REPO_DIR/AgentJail/agentjail.zsh ]] &&
  source $GIT_REPO_DIR/AgentJail/agentjail.zsh
