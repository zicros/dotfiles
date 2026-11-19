# Don't override any aliases that were set by the profiles
alias_no_override() {
    local name="$1"
    local alias_to="$2"
    alias "$name" > /dev/null 2>&1 || alias "$name=$alias_to"
}

alias_no_override ls 'ls --color=auto'
alias_no_override ll 'ls -l'
alias_no_override la 'll -a'

# The -2 option makes tmux assume the outer shell is 256 color capable
alias_no_override tmux 'tmux -2'

# The dev service should outlive everything in the user session
alias_no_override tmuxd 'systemctl --user start --quiet tmux@dev; tmux new -A -s dev'

