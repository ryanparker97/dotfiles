# dotfiles

## Project
Personal macOS dev environment config: zsh (Oh My Zsh + Starship), alacritty, ghostty,
tmux, nvim, atuin. Live: files are symlinked into $HOME and ~/.config, so
an edit takes effect in the next shell.

`./install.sh` creates the links; `--dry-run` only shows them.

## Rules
- zsh fragments live in zsh/custom/*.zsh, one purpose per file, loaded in the order
  set in zsh/zshrc.
- Guard tool-specific aliases with `(( ${+commands[tool]} ))` so a missing tool never
  breaks the shell.
- Do not set ZDOTDIR (see zsh/README.md).
- When a keymap changes, update the keymap tables in README.md too.

## Done means
1. `zsh scripts/check.zsh` passes (syntax, links, clean shell start, tmux, nvim).
2. The changed command or alias was run once and its output checked.
