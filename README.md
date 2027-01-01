# dotfiles
Personal dotfile setup

## Setup

On a new machine, install the [external tools](#external-tools), then run
`./bootstrap.sh`. It stows each package into `$HOME` (and `nvim` into
`~/.config/nvim`).

After pulling changes, run `./update.sh` to link new files and remove links to
deleted ones.

## Folders on this machine

`.zshrc` loads `~/.zsh_paths` if it exists. That file isn't in this repo, so the
location of your folders stays private. Create it on each machine, with at least:

```sh
export GIT_REPO_DIR=...  # the folder that holds your Git repos
export DOTFILES_DIR=...  # this repo
```

The `jail-*` commands need them. Without `GIT_REPO_DIR`, they aren't defined.

## The `claude` package

`claude` holds Claude Code skills, linked into `~/.claude/skills/`, and the global
instructions in `~/.claude/CLAUDE.md`. It is stowed with `--no-folding`, so stow
creates real directories and links each file on its own. Without it, stow folds
any directory that doesn't exist yet into a single symlink into this repo. On a
new machine that would be all of `~/.claude`, and Claude Code's credentials and
session transcripts would end up here as untracked
files.

The trade-off is that new files aren't picked up automatically. Edits to a file
that is already linked show up straight away, but a new file in a skill, or a new
skill, only shows up in `~/.claude` after running `./update.sh`, which re-stows
every package. `update.sh` refuses to run on a new machine (when `~/.zshrc`
isn't already stowed from this repo) and points you to `bootstrap.sh`.

## External tools

`bootstrap.sh` doesn't install the tools this config relies on. Install most of
them with [Homebrew](https://brew.sh), from the repo root:

```sh
brew bundle
```

Install these separately:

- [oh-my-zsh](https://ohmyz.sh), in `~/.oh-my-zsh`. Delete the `~/.zshrc` it
  creates, which would block `bootstrap.sh`.
- [Miniforge](https://github.com/conda-forge/miniforge), for `mamba`. Then run
  `mamba shell init --shell zsh --rc-file ~/.zsh_mamba`, and create an
  environment named `work`, which new shells activate by default.
- [ruff](https://docs.astral.sh/ruff/), in each environment you edit Python in:
  `mamba install -c conda-forge ruff`.
- `clangd`, which comes with the Xcode command line tools
  (`xcode-select --install`).

[cppman](https://github.com/aitjcize/cppman) is used by the `:Cppman` command and
`<Leader>k` in C++ buffers in Neovim, which open the cppreference.com page for a
name (default: the word under the cursor) in a split. Point it at cppreference
with:

```sh
cppman -s cppreference.com
cppman -c   # optional: cache every page for offline use (slow)
```
