export LANG=en_US.UTF-8

# sensible PATH prepending (avoid duplicate entries)
prepend_path() {
  case ":$PATH:" in
    *":$1:"*) ;; # already present
    *) PATH="$1:$PATH" ;;
  esac
}
prepend_path "/opt/homebrew/opt/libpq/bin"
prepend_path "$HOME/.local/bin"
prepend_path "$HOME/bin"
export PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Preferred editor
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='nvim'
else
  export EDITOR='vim'
fi

ZSH_THEME="awesomepanda"
zstyle ':omz:update' mode auto      # update automatically without asking
zstyle ':omz:plugins:alias-finder' autoload yes # disabled by default
zstyle ':omz:plugins:alias-finder' longer yes # disabled by default
zstyle ':omz:plugins:alias-finder' exact yes # disabled by default
zstyle ':omz:plugins:alias-finder' cheaper yes # disabled by default
ENABLE_CORRECTION="true"

# Plugins
plugins=(1password aliases alias-finder brew colorize git zsh-autosuggestions zsh-syntax-highlighting)

# Preferred editor for local and remote sessions
 if [[ -n $SSH_CONNECTION ]]; then
   export EDITOR='nvim'
 else
   export EDITOR='vim'
 fi

source $ZSH/oh-my-zsh.sh

# Aliases
alias zshconfig="~/.zshrc"
alias ohmyzsh="~/.oh-my-zsh"
alias ll="ls -la"

