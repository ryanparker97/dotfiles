# Oh My Zsh: update mode, plugin settings and list, theme, then the framework itself.
zstyle ':omz:update' mode disabled

# Order rule: zsh-syntax-highlighting stays last so it wraps the widgets that
# earlier plugins install.
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=200
plugins=(
  dotenv
  zsh-autosuggestions
  zsh-syntax-highlighting
)

ZSH_THEME=''

if [[ -r $ZSH/oh-my-zsh.sh ]]; then
  source "$ZSH/oh-my-zsh.sh"
else
  print -u2 "zshrc: oh-my-zsh not found at $ZSH; install: sh -c \"\$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\" \"\" --unattended"
fi
