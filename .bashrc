#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# Helper function to grab the current Git branch
parse_git_branch() {
    git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}

# Set the PS1 prompt (Blue directory, Yellow git branch, Green/Red status arrow)
export PS1='\[\e[1;34m\]\w\[\e[33m\]$(parse_git_branch)\[\e[0m\]\n$(if [ $? -eq 0 ]; then echo "\[\e[1;32m\]"; else echo "\[\e[1;31m\]"; fi)❯ \[\e[0m\]'

