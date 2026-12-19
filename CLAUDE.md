# dotfiles

## Project
Personal macOS dev environment config: zsh (Oh My Zsh + Starship), alacritty, ghostty,
tmux, nvim, yabai, skhd, atuin. Live: files are symlinked into $HOME and ~/.config, so
an edit takes effect in the next shell.

Note: README.md documents `./install.sh`, but that file is missing from the repo root.

## Rules
- zsh fragments live in zsh/custom/*.zsh, one purpose per file, loaded after Oh My Zsh.
- Guard tool-specific aliases with `(( ${+commands[tool]} ))` so a missing tool never
  breaks the shell.
- Do not set ZDOTDIR (see zsh/README.md).
- When a keymap changes, update the keymap tables in README.md too.

## Done means
1. `zsh -n <file>` passes for every edited .zsh file.
2. A fresh shell loads with no errors: `zsh -i -c exit`.
3. The changed command or alias was run once and its output checked.
