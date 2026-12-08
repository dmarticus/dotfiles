#!/bin/bash
set -eu

root=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
claude_dir="$HOME/.claude"
source "$root/script/link-config.sh"

link_config "$root/ai/CLAUDE.md" "$claude_dir/CLAUDE.md"
link_config "$root/ai/contexts" "$claude_dir/contexts"
link_config "$root/bin/lib/git-default-branch.sh" "$claude_dir/bin/git-default-branch.sh"
for agent in "$root"/ai/agents/*.md; do
    link_config "$agent" "$claude_dir/agents/${agent##*/}"
done
for skill in "$root"/ai/skills/*; do
    [ -f "$skill/SKILL.md" ] || continue
    link_config "$skill" "$claude_dir/skills/${skill##*/}"
done
