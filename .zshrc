# zmodload zsh/zprof

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
plugins=(
	zsh-autosuggestions # https://github.com/zsh-users/zsh-autosuggestions/blob/master/INSTALL.md#oh-my-zsh
	zsh-syntax-highlighting # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/INSTALL.md#oh-my-zsh
	git
	terraform
	kubectl
	kube-ps1
)

source $ZSH/oh-my-zsh.sh

export LANG=en_US.UTF-8

# EDITOR
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='vim'
fi

# ALIASES

alias bat='batcat'
alias k='kubectl'
compdef k='kubectl'

# COMPLETIONS
source <(kubectl completion zsh)


PROMPT='$(kube_ps1)'$PROMPT
KUBE_PS1_SYMBOL_CUSTOM=k8s

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# HISTORY
HISTTIMEFORMAT="%F %T "
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt EXTENDED_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# GO
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

# zprof
