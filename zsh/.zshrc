# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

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
for file in ~/.zsh_aliases; do
    [[ -r "$file" && -f "$file" ]] && source "$file"
done

# Custom prompt
for file in ~/.zsh_prompt; do
    [[ -r "$file" && -f "$file" ]] && source "$file"
done

setopt noincappendhistory
setopt nosharehistory

################################################################################################

# ~/.zsh_mamba: create with `mamba shell init --shell zsh --rc-file ~/.zsh_mamba`
for file in ~/.zsh_mamba; do
    [[ -r "$file" && -f "$file" ]] && source "$file"
done

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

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

################################################################################
# Tmux Initialisation
################################################################################

__tmux_init () {
	echo "Running tmux initialisation check...\n"
  if [ -n "${TMUX}" ]; then
  	tmux_session=$(tmux list-panes -F '#{session_name}' | head -n1)
		echo "\tIn tmux session: $tmux_session"

    PROJECT_YAML=~/.projects/$tmux_session.yaml
    if [[ -f "$PROJECT_YAML" ]]; then
      while IFS= read -r line; do
        export "$line"
      done < <(yq eval 'to_entries | .[] | .key + "=" + .value' $PROJECT_YAML)
    fi

    if [[ -n "$CONDA_NAME" ]]; then
      if [[ -n "$CONDA_VERSION" ]]; then
        conda_venv="$CONDA_NAME.$CONDA_VERSION"
      else
        conda_venv="$CONDA_NAME"
      fi
      echo "\tActivating mamba environment: $conda_venv"
      mamba activate $conda_venv
    else
      echo "\tActivating mamba environment: work (default)\n"
      mamba activate work
    fi

    if [[ -n "$SQL_USER" ]]; then
      echo "\tSQL User: $SQL_USER\n"
    fi

    if [[ -n "$PYTHONPATH" ]]; then
      echo "\tSet PYTHONPATH=$PYTHONPATH\n"
    fi

  else
  	echo "\tNot in tmux session\n"
    echo "\tActivating mamba environment: work (default)\n"
    mamba activate work
  fi
}

__tmux_init

for file in ~/.zsh_paths; do
    [[ -r "$file" && -f "$file" ]] && source "$file"
done
