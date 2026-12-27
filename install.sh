#!/usr/bin/env bash
# Symlink the dotfiles into $HOME and ${XDG_CONFIG_HOME:-~/.config}. Safe to run again:
# correct links are left alone, and anything else in the way is moved to
# <path>.bak.<timestamp> first.
#
# Usage: ./install.sh [--dry-run]
set -euo pipefail

usage() { echo "usage: ./install.sh [-n|--dry-run]"; }

dry_run=0
case "${1-}" in
  "") ;;
  -n | --dry-run) dry_run=1 ;;
  -h | --help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
config="${XDG_CONFIG_HOME:-$HOME/.config}"
stamp="$(date +%Y%m%d%H%M%S)"

# Print the command in a dry run, otherwise run it.
run() {
  if ((dry_run)); then echo "  would run: $*"; else "$@"; fi
}

link() {
  local src="$repo/$1" dst=$2
  [[ -e $src ]] || { echo "missing in the repo: $src" >&2; return 1; }
  # -ef: the same file, also when the link gets there by another path.
  if [[ -L $dst && $dst -ef $src ]]; then
    echo "ok: $dst"
    return 0
  fi
  # Reached through a linked parent folder: moving it would move the repo's own files.
  if [[ $dst -ef $src ]]; then
    echo "stop: $dst already is the repo's own $1; is a parent folder a link?" >&2
    return 1
  fi
  echo "link: $dst -> $src"
  run mkdir -p "$(dirname "$dst")"
  if [[ -e $dst || -L $dst ]]; then
    run mv "$dst" "$dst.bak.$stamp"
  fi
  run ln -s "$src" "$dst"
}

link zsh/core/zshenv   "$HOME/.zshenv"
link zsh/core/zprofile "$HOME/.zprofile"
link zsh/zshrc         "$HOME/.zshrc"
for dir in zsh starship alacritty ghostty tmux nvim atuin; do
  link "$dir" "$config/$dir"
done
