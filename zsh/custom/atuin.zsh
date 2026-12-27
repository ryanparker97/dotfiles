# atuin (https://github.com/atuinsh/atuin): Ctrl-R searches history kept in atuin's local SQLite store.
# Skipped when atuin is not installed. The init also takes the up arrow; pass
# --disable-up-arrow to keep zsh's up-line-or-beginning-search there. Its AI
# assistant is off in atuin/config.toml ([ai] enabled = false).
if (( ${+commands[atuin]} )); then
  _zsh_cached_init atuin init zsh
fi
