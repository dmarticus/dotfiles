# Native zsh completion, including Homebrew's completion definitions.
typeset -U fpath
if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
    fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi
autoload -Uz compinit
compinit

# Compatibility helpers for the standalone Oh My Zsh Git plugin.
git_current_branch() {
    command git symbolic-ref --quiet --short HEAD 2>/dev/null ||
        command git rev-parse --short HEAD 2>/dev/null
}
clipcopy() {
    /usr/bin/pbcopy "$@"
}
source "${${(%):-%x}:A:h}/oh-my-zsh-git.plugin.zsh"

# Apply the GitHub SSH rewrite only to this push command.
alias ggpush='git -c url.git@github.com:.insteadOf=https://github.com/ push origin "$(git_current_branch)"'

if [[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi
