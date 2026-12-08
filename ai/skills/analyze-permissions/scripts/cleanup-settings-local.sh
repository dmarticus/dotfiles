#!/bin/sh
set -eu

local_settings=.claude/settings.local.json
global_settings="$HOME/.claude/settings.json"
[ -f "$local_settings" ] || exit 0
if [ -L "$local_settings" ]; then
    printf 'Review symlinked settings manually: %s\n' "$local_settings" >&2
    exit 1
fi

global_allow='[]'
if [ -f "$global_settings" ]; then
    global_allow=$(jq -c '.permissions.allow // []' "$global_settings")
fi
temp=$(mktemp .claude/settings.local.XXXXXX)
trap 'rm -f "$temp"' EXIT
jq --argjson global "$global_allow" '
    if (.permissions.allow | type) == "array" then
        .permissions.allow |= reduce .[] as $rule ([];
            if (index($rule) != null or ($global | index($rule)) != null) then .
            else . + [$rule] end)
    else . end
' "$local_settings" > "$temp"
if [ "$(jq -c . "$local_settings")" = "$(jq -c . "$temp")" ]; then
    exit 0
fi

backup=$(mktemp .claude/settings.local.backup.XXXXXX)
cp "$local_settings" "$backup"
mv -f "$temp" "$local_settings"
printf 'Updated %s. Backup: %s\n' "$local_settings" "$backup"
