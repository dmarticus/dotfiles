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

# Route GitHub pushes by checkout, with an optional per-push account override.
unalias ggpush
ggpush() {
    local account branch checkout destination repo
    if (( $# > 1 )); then
        print -u2 'Usage: ggpush [github-account]'
        return 2
    fi

    branch=$(command git symbolic-ref --quiet --short HEAD) || {
        print -u2 'ggpush: check out a branch first'
        return 1
    }
    account=${1:-$(command git config --get ggpush.github-account || true)}
    if [[ -z "$account" ]]; then
        checkout=$(command git rev-parse --show-toplevel) || return
        case "${checkout:A}/" in
            "${HOME:A}/.dotfiles/"*|"${HOME:A}/github.com/dmarticus/"*)
                account=dmarticus ;;
            "${HOME:A}/github.com/overtime-ai/overtime/"*)
                account=dylan-working-overtime ;;
            *) command git push origin "$branch"; return ;;
        esac
    fi

    destination=$(command git remote get-url --push --all origin) || return
    case "$destination" in
        https://github.com/*) repo=${destination#https://github.com/} ;;
        git@github.com:*) repo=${destination#git@github.com:} ;;
        ssh://git@github.com/*) repo=${destination#ssh://git@github.com/} ;;
        *) repo='' ;;
    esac
    if [[ ! "$repo" =~ '^[A-Za-z0-9-]+/[A-Za-z0-9_.-]+$' ]]; then
        print -u2 'ggpush: a named account requires one standard github.com push URL'
        return 1
    fi

    if [[ "$account" == dylan-working-overtime ]]; then
        GIT_SSH_COMMAND='ssh -o IdentitiesOnly=yes -i ~/.ssh/id_ed25519' \
            command git push "git@github.com:$repo" "$branch"
        return
    fi

    GGPUSH_GITHUB_ACCOUNT="$account" GIT_TERMINAL_PROMPT=0 command git \
        -c credential.helper= \
        -c 'credential.https://github.com.helper=!f() {
            [ "$1" = get ] || return 0
            token=$(gh auth token --hostname github.com --user "$GGPUSH_GITHUB_ACCOUNT") || return 1
            printf "username=%s\npassword=%s\n" "$GGPUSH_GITHUB_ACCOUNT" "$token"
        }; f' \
        push "https://github.com/$repo" "$branch"
}
compdef _git ggpush=git-push

if [[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi
