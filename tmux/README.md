# tmux

Minimal tmux configuration focused on Meta/Alt no-prefix navigation.

## Install

`./install.sh` in the repository root links this folder to `~/.config/tmux`.

Reload from inside tmux with `Alt-r` or `Ctrl-a R`.

## Meta / Alt keys

The config uses tmux's `M-` key syntax for Meta/Alt bindings. On macOS, make
sure your terminal sends Option as Alt/Meta instead of inserting special
characters.

Suggested terminal-side settings:

- Ghostty: this repo sets `macos-option-as-alt = true` in `ghostty/config`.
- Alacritty: this repo sets `option_as_alt = "Both"` in `alacritty/alacritty.toml`.

`escape-time` is set to `10` to make Alt/Meta recognition more reliable for
terminals that encode Meta as `Esc` + key. If Escape feels slow in editors, try
lowering it to `5` or `0`.

## Main bindings

No prefix:

| Key | Action |
| --- | --- |
| `Alt-h/j/k/l` | Select pane left/down/up/right |
| `Alt-,` / `Alt-.` | Resize pane left/right |
| `Alt--` / `Alt-=` | Resize pane down/up |
| `Alt-p` / `Alt-n` | Previous/next window |
| `Alt-H` / `Alt-L` | Previous/next window |
| `Alt-1` … `Alt-9` | Select window 1-9 |
| `Alt-s` | Split below |
| `Alt-v` | Split right |
| `Alt-c` | New window |
| `Alt-z` | Zoom pane |
| `Alt-w` | Choose tree |
| `Alt-S` | Choose session |
| `Alt-[` | Copy mode |
| `Alt-r` | Reload config |

The prefix is `Ctrl-a`; its keys are listed in the [main README](../README.md#tmux). `Alt-h/j/k/l` also moves
through Neovim splits, using the `@pane-is-vim` option that smart-splits.nvim sets.

`TERM` is `tmux-256color` inside tmux. If a remote host does not know it, connect with
`TERM=xterm-256color ssh <host>`.

## Save and restore sessions

tmux-resurrect and tmux-continuum save every session each 5 minutes and restore them when a
new tmux server starts, so after an accidental quit just run `tmux` again.

| Key | Action |
| --- | --- |
| `Ctrl-a Ctrl-s` | Save now |
| `Ctrl-a Ctrl-r` | Restore what is missing, such as a window closed by mistake |

- **Comes back:** sessions, windows, pane layout, folders, the visible text of each pane, and
  programs such as nvim and less. Claude panes restart with `claude --continue`, the latest
  conversation of that folder.
- **Does not come back:** other running programs, and anything since the last save.
- **Only the terminal window closed?** The tmux server is still running: use `tmux attach`.
- **Start empty once:** `touch ~/tmux_no_auto_restore`, start tmux, then delete that file.
- **Where:** `~/.local/share/tmux/resurrect`, readable only by you. The saved screen text is not
  encrypted. Older saves stay for 30 days; to use one, point the `last` link in that folder at
  it and press `Ctrl-a Ctrl-r`.
