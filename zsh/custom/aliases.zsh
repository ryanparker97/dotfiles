# Aliases, loaded after Oh My Zsh so they replace its defaults.
# ll and la use eza when installed (long table, human sizes by default; la adds hidden files).
if (( ${+commands[eza]} )); then
  alias ll='eza -l'
  alias la='eza -la'
  alias l="eza -l --icons --git -a"
  alias lt="eza --tree --level=2 --long --icons --git"
else
  alias ll='ls -lh'
  alias la='ls -lah'
fi

if (( ${+commands[bat]} )); then
  alias cat='bat'
elif (( ${+commands[batcat]} )); then
  alias cat='batcat --paging=never'
fi

alias df='df -h'

# BSD diff rejects --color; probe the installed implementation first.
if (( ${+commands[diff]} )) && command diff --color=auto /dev/null /dev/null >/dev/null 2>&1; then
  alias diff='diff --color=auto'
fi

if (( ${+commands[nvim]} )); then
  alias vim='nvim'
fi

if (( ${+commands[lazygit]} )); then
  alias lg='lazygit'
fi

# alias git
alias gst="git status"
alias gd="git diff"
alias gc="git commit -m"
alias gca="git commit -a -m"
alias gp="git push origin HEAD"
alias gpu="git pull origin"
alias gst="git status"
# alias glog="git log --graph --topo-order --pretty='%w(100,0,6)%C(yellow)%h%C(bold)%C(black)%d %C(cyan)%ar %C(green)%an%n%C(bold)%C(white)%s %N' --abbrev-commit"
# Committer date: git does not record push time.
alias glog="git log --graph --all --date=format:'%Y-%m-%d %H:%M' --pretty='%C(yellow)%h%C(reset) %C(cyan)%cd%C(reset) %C(green)(%cr)%C(reset)%C(auto)%d%C(reset) %s'"
alias gco="git checkout"
alias gb='git branch'
alias gba='git branch -a'
alias gadd='git add'
alias ga='git add -p'
alias gcoall='git checkout -- .'
alias gr='git remote'
alias gre='git reset'

# terraform
alias tf="terraform"

# mac power
alias power="system_profiler SPPowerDataType"

# tldr
alias docs="tldr"

# sqllite 
alias mem="sqlite3 ~/.engram/memory.db"
