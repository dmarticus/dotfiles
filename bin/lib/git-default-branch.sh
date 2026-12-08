#!/bin/bash
set -eu

if ref=$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD); then
    printf '%s\n' "${ref#origin/}"
    exit
fi

for branch in main master; do
    if git show-ref --verify --quiet "refs/remotes/origin/$branch"; then
        printf '%s\n' "$branch"
        exit
    fi
done

printf 'Cannot determine the default branch. Set origin/HEAD or choose an explicit base.\n' >&2
exit 1
