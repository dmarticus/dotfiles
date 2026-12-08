# Sourced by the default and optional installers.
link_config() {
    local source=$1 destination=$2
    if [ -L "$destination" ] && [ "$(readlink "$destination")" = "$source" ]; then
        return
    fi
    if [ -e "$destination" ] || [ -L "$destination" ]; then
        printf 'Kept existing %s (review alongside %s)\n' "$destination" "$source" >&2
        return
    fi
    mkdir -p -- "$(dirname -- "$destination")"
    # BSD ln -h avoids traversing a symlink that appears at the destination.
    ln -sh -- "$source" "$destination"
    printf 'Linked %s\n' "$destination"
}
