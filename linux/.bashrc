# If not running interactively, don't do anything
case $- in
	*i*) ;;
	*) return;;
esac

# history
HISTCONTROL=ignoreboth
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s histappend
shopt -s checkwinsize

# less for binaries
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# color & ls aliases
if [ -x /usr/bin/dircolors ]; then
	test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
	alias ls='ls --color=auto'
	alias grep='grep --color=auto'
	alias fgrep='fgrep --color=auto'
	alias egrep='egrep --color=auto'
elif [ "$(uname -s)" = Darwin ]; then
	export CLICOLOR=1
	export BASH_SILENCE_DEPRECATION_WARNING=1
	alias grep='grep --color=auto'
fi
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# extension hook
if [ -f ~/.bash_aliases ]; then
	. ~/.bash_aliases
fi

# bash completion
if ! shopt -oq posix; then
	if [ -f /usr/share/bash-completion/bash_completion ]; then
		. /usr/share/bash-completion/bash_completion
	elif [ -f /etc/bash_completion ]; then
		. /etc/bash_completion
	elif [ -f /usr/local/etc/bash_completion.d/git-completion.bash ]; then
		. /usr/local/etc/bash_completion.d/git-completion.bash
	fi
fi

# prompt
export PS1="[\[\033[32m\]\u@\h \[\033[00m\]\t \[\033[33m\]\w\[\033[00m\]]\n\$ "

# user
alias vimrc='vim ~/.vimrc'
alias vi='vim'
complete -cf sudo

# prepend sbin dirs once (nested shells re-source this file)
case ":$PATH:" in
	*:/usr/local/sbin:*) ;;
	*) export PATH=/sbin:/usr/sbin:/usr/local/sbin:$PATH ;;
esac

# locale: set LANG only, here (login and non-login shells both read this file)
export LANG=en_US.UTF-8

# machine-local overrides (not tracked)
[ -f ~/.local_bashrc ] && . ~/.local_bashrc
