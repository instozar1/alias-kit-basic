# shellcheck shell=bash
# Basic alias set for ls, grep, and git.
# Source from ~/.bashrc: . ~/.bash_aliases

# Listing helpers
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias lt='ls -alFtr'
alias lsize='ls -alFSh'
alias ldir='ls -d */'

# Grep helpers
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias gv='grep -v'
alias gcontext='grep -n -C 3'

# Git status and history
alias gs='git status --short --branch'
alias gd='git diff'
alias gds='git diff --stat'
alias gl='git log --oneline --decorate -n 20'
alias gla='git log --oneline --decorate --all -n 30'
alias gb='git branch --sort=-committerdate'

# Git staging and sync
alias ga='git add'
alias gc='git commit'
alias gcm='git commit -m'
alias gco='git checkout'
alias gp='git pull --ff-only'
alias gpush='git push'
alias gst='git stash'
alias gstp='git stash pop'

# Safety guards
alias rm='rm -I --preserve-root'
alias cp='cp -i'
alias mv='mv -i'
alias mkdir='mkdir -p'

# Archive inspection for log bundles
alias ltar='tar -tf'
alias lzip='unzip -l'
alias lgz='gzip -l'
