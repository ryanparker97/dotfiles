# zsh

[Oh My Zsh](https://ohmyz.sh/) plus one-purpose fragments. `zshrc` only sources the files in `custom/`, in order; the reason for each position is in the comment above its line. Install steps are in the [main README](../README.md#install).

Do not set `ZDOTDIR`: zsh would then look for its startup files in another directory and miss the links in `$HOME`.

## Files

| File | Purpose |
| --- | --- |
| `zshrc` | Interactive shells: the ordered list of fragments |
| `core/zshenv` | Every shell: XDG directories, `LANG`, `EDITOR`, Homebrew and Python tools on `PATH`, `JAVA_HOME` |
| `core/zprofile` | Login shells: Homebrew's `shellenv` |
| `custom/state.zsh` | State and cache directories, readable only by you |
| `custom/history.zsh` | History file, size and options |
| `custom/options.zsh` | Shell options and a private place for temp files |
| `custom/completion.zsh` | Completion styles and cache |
| `custom/cache.zsh` | `_zsh_cached_init`, which caches a tool's init output |
| `custom/fzf.zsh` | fzf commands, options and the `Ctrl-F` widget |
| `custom/omz.zsh` | Oh My Zsh and its plugins |
| `custom/aliases.zsh` | Aliases; they replace Oh My Zsh's |
| `custom/keys.zsh` | Key bindings (emacs keymap) |
| `custom/compinit-fallback.zsh` | Completion when Oh My Zsh is missing |
| `custom/zoxide.zsh` | zoxide |
| `custom/atuin.zsh` | atuin history search |
| `custom/prompt.zsh` | Starship; always last |

History is in `~/.local/state/zsh`, caches are in `~/.cache/zsh`.

## Plugins

All three come with Oh My Zsh, so there is nothing to clone.

| Plugin | What it does |
| --- | --- |
| `dotenv` | On `cd` into a folder with a `.env` file, asks whether to load it |
| `zsh-autosuggestions` | Grey suggestions from history; the right arrow accepts one |
| `zsh-syntax-highlighting` | Colours the command line; stays last in the list |

Oh My Zsh never updates by itself here. To update it: `git -C ~/.oh-my-zsh pull --ff-only`.

## Keys

| Key | What it does |
| --- | --- |
| `Tab` | Completion menu; move with the arrow keys |
| `Ctrl-R` | History search (atuin's when it is installed) |
| `Ctrl-T` | fzf file picker with preview, hidden files included |
| `Ctrl-F` | fzf file picker without hidden files |
| `Ctrl-G`, `Alt-C` | fzf folder picker (tmux takes `Alt-C`) |
| `Alt-,` | Insert the last word of the previous command |
| `Ctrl-X Ctrl-E` | Edit the command line in `$EDITOR` |
| Up arrow | Earlier commands that start with what you typed (atuin's search when it is installed) |

## Good to know

- **Changes need a new shell.** Open shells keep what they loaded.
- **Missing tools are skipped.** eza, bat, fd, fzf, zoxide, atuin, lazygit and Starship are all optional.
- **`cat` is `bat`** when bat is installed. For the real one, use `command cat`.
- **Init caches refresh themselves** when a tool is upgraded. To force it, delete `~/.cache/zsh/init-<tool>.zsh`.
- **A leading space keeps a command out of history.** Use it for any command that contains a secret: neither zsh's history file nor atuin's database is encrypted.

## Add something

- **An alias:** `custom/aliases.zsh`, inside `if (( ${+commands[tool]} ))` when it needs a tool.
- **A key:** `custom/keys.zsh`, as `bindkey -M emacs '<key>' <widget>`.
- **A variable every shell needs:** `core/zshenv`. For one tool only: that tool's fragment.
- **A new tool:** create `custom/<tool>.zsh` with a purpose comment on its first line, load its init with `_zsh_cached_init <tool> <args>`, and add one `source` line to `zshrc`: after `cache.zsh`, after `omz.zsh` if it needs completion, and before `prompt.zsh`.

Then run `zsh scripts/check.zsh` from the repository root.
