#!/bin/zsh -f
# Check the dotfiles: file syntax, zsh fragments, shell start, tmux config, nvim start.
# Tests the files of this checkout; the shell and nvim checks load what ~ links to.
# It never touches a running tmux server.
#
# Usage: zsh scripts/check.zsh     Exit: 0 all passed, 1 a check failed

emulate -R zsh
setopt extended_glob
cd -- ${0:A:h:h} || exit 1

integer failed=0
typeset tmp
tmp=$(mktemp -d) || exit 1
typeset -r tmp sock=dotfiles-check-$$
tmux_test() { env -u TMUX -u TMUX_PANE tmux -L $sock "$@" }
trap 'tmux_test kill-server 2>/dev/null; rm -rf -- $tmp' EXIT

# report <name> <problems>: pass when the second argument is empty.
report() {
  if [[ -z $2 ]]; then print -r -- "PASS $1"; return; fi
  print -r -- "FAIL $1"
  print -r -- "$2" | sed 's/^/       /'
  failed=1
}

# Syntax
out=$(for f in zsh/zshrc zsh/core/* zsh/custom/*.zsh scripts/*.zsh; do zsh -n $f 2>&1; done; bash -n install.sh 2>&1)
report "syntax" "$out"

# Fragments: zshrc loads each file in custom/ once, and each says what it is for.
out=$(
  for f in zsh/custom/*.zsh; do
    n=$(grep -c "^source \"\$ZSH_CONFIG_ROOT/custom/${f:t}\"$" zsh/zshrc)
    (( n == 1 )) || print -r -- "$f: loaded $n times by zshrc, expected once"
    [[ $(head -1 $f) == '# '* ]] || print -r -- "$f: the first line is not a purpose comment"
  done
  for name in ${(f)"$(sed -nE 's|^source .*/custom/(.*)"$|\1|p' zsh/zshrc)"}; do
    [[ -f zsh/custom/$name ]] || print -r -- "zshrc loads $name, which does not exist"
  done
)
report "zsh fragments" "$out"

# Links: without them the next checks would test another copy. atuin is optional.
dirs=(zsh starship alacritty ghostty tmux nvim)
if (( ${+commands[atuin]} )); then dirs+=(atuin); else print -r -- "SKIP atuin link (atuin is not installed)"; fi
typeset -A links=(.zshrc zsh/zshrc .zshenv zsh/core/zshenv .zprofile zsh/core/zprofile)
for dir in $dirs; do links[.config/$dir]=$dir; done
out=$(
  for link target in ${(kv)links}; do
    [[ ~/$link -ef $target ]] || print -r -- "~/$link is not this checkout's $target (run ./install.sh)"
  done
)
report "links" "$out"

# Shell start: in a PTY, because fzf prints a false error without one. script echoes ^D\b\b.
for opts in "-i" "-l -i"; do
  out=$(script -q /dev/null zsh ${=opts} -c exit </dev/null 2>&1)
  out=${out//(\^D|$'\b'|$'\r')/}
  report "zsh $opts starts with no output" "$out"
done

# tmux: run the config on a private server, without plugins and session restore.
if (( ${+commands[tmux]} )); then
  sed -E -e '/@plugin|tpm\/tpm|continuum|resurrect/d' \
    -e "s#~/.config/tmux/tmux.reset.conf#'$PWD/tmux/tmux.reset.conf'#" tmux/tmux.conf > $tmp/tmux.conf
  tmux_test -f /dev/null new-session -d 'sleep 30'
  out=$(tmux_test source-file $tmp/tmux.conf 2>&1)
  report "tmux config" "$out"
else
  print -r -- "SKIP tmux config (tmux is not installed)"
fi

# nvim: a start prints nothing unless something is wrong.
if (( ${+commands[nvim]} )); then
  out=$(nvim --headless -c 'qa!' 2>&1)
  report "nvim starts with no output" "$out"
else
  print -r -- "SKIP nvim (not installed)"
fi

exit $failed
