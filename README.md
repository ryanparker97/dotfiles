# dotfiles

Personal macOS configuration for zsh (Oh My Zsh + Starship), alacritty, ghostty, tmux, nvim and atuin.

| Folder | What it configures |
| --- | --- |
| [`zsh/`](zsh/README.md) | Shell: fragments, plugins, keys |
| `starship/` | Prompt |
| `alacritty/`, `ghostty/` | Terminals |
| [`tmux/`](tmux/README.md) | tmux: keys, plugins, session restore |
| `nvim/` | Neovim |
| `atuin/` | History search (optional) |

## Install

1. Install the tools: `brew bundle`. Homebrew no longer installs Alacritty (the app does not pass macOS's Gatekeeper check), so take the `.dmg` from its [releases page](https://github.com/alacritty/alacritty/releases).
2. Install [Oh My Zsh](https://ohmyz.sh/) and tmux's plugin manager:

   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
   git clone git@github.com:tmux-plugins/tpm.git ~/.tmux/plugins/tpm
   ```

3. Link the configs. Preview with `--dry-run` first:

   ```sh
   ./install.sh --dry-run
   ./install.sh
   ```

   It is safe to run again: correct links stay, and anything else in the way is moved to `<path>.bak.<timestamp>`.
4. Open a new terminal, start tmux and press `prefix I` to install its plugins. Neovim installs its own on first start.

The links are live, so an edit here takes effect in the next shell. Do not set `ZDOTDIR`; see `zsh/README.md`.

## Check

```sh
zsh scripts/check.zsh
```

Checks syntax, the links, a clean shell start, the tmux config and a clean nvim start.

## Keymaps

### zsh

| Key | Action |
| --- | --- |
| `Tab` | completion menu |
| `Ctrl-R` | history search |
| `Ctrl-T` / `Ctrl-F` | fzf file picker, with / without hidden files |
| `Ctrl-G` | fzf cd widget |
| `Alt-,` | insert last word |
| `Home` / `End` | beginning / end of line |

Emacs keybindings are on (`bindkey -e`).

### tmux

Prefix is `Ctrl-A`. `M-` is Alt/Option and needs no prefix.

| Key | Action |
| --- | --- |
| `M-h/j/k/l` | move between panes (passes through to vim) |
| `M-,` `M-.` `M--` `M-=` | resize pane left / right / down / up |
| `M-p` / `M-n`, `M-H` / `M-L` | previous / next window |
| `M-1` … `M-9` | select window 1-9 |
| `M-w` / `M-S` | choose tree / choose session |
| `M-c` | new window (current path) |
| `M-s` / `M-v` | split horizontal / vertical (current path) |
| `M-z` | zoom pane |
| `M-r` | reload tmux config |
| `M-[` | enter copy mode (`v` begins selection) |
| `prefix h/j/l` | select pane left / down / right (up: `M-k`) |
| `prefix s` / `prefix v` | split below / right (current path) |
| `prefix ,` `.` `-` `=` | resize pane left / right / down / up (repeatable) |
| `prefix H` / `prefix L` | previous / next window |
| `prefix c` | new window in `$HOME` |
| `prefix k` / `prefix x` | kill pane, without asking / swap pane down |
| `prefix z` | zoom pane |
| `prefix r` | rename window |
| `prefix R` | reload tmux config |
| `prefix Ctrl-A` | last window |
| `prefix w` / `prefix Ctrl-W` / `prefix "` | list / choose windows |
| `prefix S` | choose session |
| `prefix d` | detach |
| `prefix Ctrl-X` | lock server |
| `prefix *` | synchronize panes |
| `prefix T` | set the pane title |
| `prefix K` | clear screen |
| `prefix :` | command prompt |
| `prefix o` | sessionx session switcher |
| `prefix p` / `prefix P` | floax floating pane / its menu |
| `prefix Space` | which-key menu |
| `prefix Ctrl-S` / `prefix Ctrl-R` | save / restore sessions (automatic, see `tmux/README.md`) |

### Neovim

Leader is `<Space>`.

#### General

| Key | Action |
| --- | --- |
| `<Esc>` | clear search highlight |
| `<leader>w` / `<leader>q` | save / quit window |
| `<leader>bd` / `<leader>bo` | close buffer / close other buffers |
| `<S-h>` / `<S-l>` | previous / next buffer |
| `<leader>W` | `<C-w>` window commands (which-key proxy) |
| `<leader>ur` | redraw / clear highlights |
| `<leader>uu` | undo tree (built-in) |
| `<leader>un` | notification history |
| `<leader>uc` | toggle code context |
| `<leader>Ss`, `<leader>Sl`, `<leader>Sd` | session: restore / last / don't save |
| `<C-\>`, `<leader>\` | toggle floating terminal |
| `<Esc><Esc>` | exit terminal mode (terminal) |
| `<C-a>` / `<C-e>` | start / end of line (insert) |

#### Editing

| Key | Action |
| --- | --- |
| `<` / `>` | outdent / indent, keep selection (visual) |
| `J` / `K` | move selection down / up (visual) |
| `<leader>p` | paste without clobbering register (visual) |
| `<C-d>`, `<C-u>`, `n`, `N` | centered half page / search jumps |
| `sa`, `saa`, `sA`, `sAA` | add surround (normal) |
| `sa`, `sA` | add surround / linewise (visual) |
| `sd`, `sr`, `sR` | delete / replace / replace linewise surround |

#### Find

| Key | Action |
| --- | --- |
| `<leader>e` | file explorer |
| `-` | parent directory (oil) |
| `<leader>ff`, `<leader>fg`, `<leader>fb`, `<leader>fh` | find files / live grep / buffers / help |
| `<leader>fr`, `<leader>fd`, `<leader>fs`, `<leader>fw` | recent files / diagnostics / document symbols / grep word |
| `<leader>ft` | todos |
| `<leader>/` | fuzzy find in current buffer |
| `<leader>j` / `<leader>J` | flash jump / treesitter jump (n, x, o) |
| `<leader>sr` | search and replace with grug-far (n: word, x: selection) |

#### Code / LSP

| Key | Action |
| --- | --- |
| `gd`, `gD` | definition, declaration |
| `<leader>ca` | LSP code action |
| `K`, `grr`, `gri`, `grn`, `gra`, `grt`, `grx`, `gO` | hover, references, implementation, rename, code action, type definition, run codelens, symbols (Neovim built-ins) |
| `<C-s>` | signature help (insert, built-in) |
| `<leader>cf` | format buffer/range |
| `<leader>cd` / `<leader>cl` | line diagnostics / diagnostic loclist |
| `<leader>cr` | refactoring (0.12.5+) |
| `<leader>cy` | yank YAML key path (YAML files) |
| `<leader>mp` | toggle markdown preview in browser, renders mermaid (markdown files) |
| `]d` / `[d` | next / previous diagnostic (built-in, opens float) |
| `]t` / `[t` | next / previous todo comment |

#### Diagnostics (trouble)

| Key | Action |
| --- | --- |
| `<leader>xx` / `<leader>xX` | workspace / buffer diagnostics |
| `<leader>xs` | symbols |
| `<leader>xr` | LSP references |
| `<leader>xq` | quickfix list |

#### Git

| Key | Action |
| --- | --- |
| `]h` / `[h` | next / previous git hunk |
| `<leader>gs`, `<leader>gr`, `<leader>gS` | stage / reset hunk / stage buffer |
| `<leader>gp`, `<leader>gb`, `<leader>gB` | preview hunk / blame line / toggle line blame |
| `<leader>gd` / `<leader>gh` | diffview / file history |
| `<leader>gg` | lazygit |

#### Debug

| Key | Action |
| --- | --- |
| `<leader>Db`, `<leader>Dc`, `<leader>Di`, `<leader>Do`, `<leader>DO`, `<leader>Dr`, `<leader>Dt`, `<leader>Du` | breakpoint / continue / step into / step over / step out / REPL / terminate / DAP UI |

#### Test

| Key | Action |
| --- | --- |
| `<leader>tt`, `<leader>tf`, `<leader>td`, `<leader>ts`, `<leader>to`, `<leader>tl` | run nearest / run file / debug nearest / summary / output / run last |

#### Tasks

| Key | Action |
| --- | --- |
| `<leader>or` / `<leader>ot` | run task / task list (overseer) |

#### Data

| Key | Action |
| --- | --- |
| `<leader>dr`, `<leader>dt`, `<leader>db`, `<leader>dc`, `<leader>dD` | dbt run/test/build/compile/debug when `dbt` exists |
| `<leader>du` | database UI |

#### Panes

| Key | Action |
| --- | --- |
| `<M-h/j/k/l>` | move between splits, then tmux panes (smart-splits) |

