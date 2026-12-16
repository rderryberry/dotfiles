# dotfiles
Personal dotfile setup

## Setup

On a new machine, run `./bootstrap.sh` from the repo root. It stows each
package into `$HOME` (and `nvim` into `~/.config/nvim`).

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
the package. `update.sh` refuses to run on a new machine (when `~/.zshrc` isn't
already stowed from this repo) and points you to `bootstrap.sh`.

## External tools

Some config here relies on tools that aren't installed by `bootstrap.sh`:

- [cppman](https://github.com/aitjcize/cppman), for the `:Cppman` command and
  `<Leader>k` in C++ buffers in Neovim, which open the cppreference.com page for
  a name (default: the word under the cursor) in a split. Install it and point
  it at cppreference with:

  ```sh
  brew install cppman
  cppman -s cppreference.com
  cppman -c   # optional: cache every page for offline use (slow)
  ```
