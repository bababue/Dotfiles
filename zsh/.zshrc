#Delete duplicate path entries
typeset -U path fpath

if [[ $OSTYPE == darwin* ]]; then
  # Homebrew
  eval "$(/opt/homebrew/bin/brew shellenv)"

  # Load java into path
  [[ -d $HOMEBREW_PREFIX/opt/openjdk/bin ]] && path=("$HOMEBREW_PREFIX/opt/openjdk/bin" $path)
fi

#Load go into path
[[ -d $HOME/go/bin ]] && path=("$HOME/go/bin" $path)

#Load custom scripts into path
path=("$HOME/.local/bin" $path)

# re-assign so typeset -U also dedupes what brew shellenv added via `export PATH`
path=($path) fpath=($fpath)   
export PATH

# zinit (plugin manager): clone on first run, then load
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
[[ -d $ZINIT_HOME ]] || git clone --depth 1 https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "$ZINIT_HOME/zinit.zsh"

#Install starship zsh prompt
eval "$(starship init zsh)"

#ZSH Plugins
zinit light zsh-users/zsh-completions
autoload -Uz compinit && compinit
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting

#ZSH history settings
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'

# FZF Shell integrations
eval "$(fzf --zsh)"


export LEDGER_FILE="$HOME/finances/journals/main.journal"

alias gs='git status'
alias gl='git log --oneline'
alias gc='git commit -m'

alias gca='git commit -a -m'
alias ga='git add'
alias gd='git diff'
alias gp='git pull'
gupload() {
  if (( $# == 0 )); then
    echo "Bitte eine Commit-Nachricht angeben."
    return 1
  fi
  git add . && git commit -m "$*" && git push origin master
}


alias hla="hledger add"
alias hlb="hledger balancesheet --cost --tree"
alias hli="hledger incomestatement --tree"
alias hlw="hledger-web --serve"
alias hlt="hledger-textual"
alias hle="nvim $LEDGER_FILE"
alias ta="tmux attach"

alias v=nvim
alias ts=trash
alias ..="cd .."
alias ...="cd ../.."
alias c="clear"

alias ls='eza'
alias la='eza -lahg'
alias grep="rg"
alias cat="bat"
alias man="man -P bat"
eval "$(zoxide init zsh)"
alias cd='z'

alias c_nvim="(cd ~/.config/nvim/lua/bababue ; nvim .)"
alias c_zsh="(cd ; nvim ~/.zshrc)"
alias c_tmux="(cd ; nvim ~/.tmux.conf)"
alias c_ghostty="(cd ~/.config/ghostty/ ; nvim config)"
alias claude='SHELL=/bin/bash claude'

alias l_zsh='exec zsh'

alias dlv='yt-dlp -S "ext" -S "height:1080"'
alias dla="yt-dlp --extract-audio --audio-format mp3"

alias vnew='python3 -m venv .venv && source .venv/bin/activate && whereis python'
alias vinstall='pip install -r requirements.txt'
alias vactivate='source .venv/bin/activate'
alias pwf='readlink -f '


export EDITOR=nvim
export VISUAL=nvim

#Emacs keybinds
bindkey -e
