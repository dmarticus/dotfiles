---
name: analyze-permissions
description: Review Claude Code permission entries for duplicates and excessive scope.
argument-hint: "[analyze|cleanup]"
disable-model-invocation: true
---

# Review Claude Code permissions

Compare the permission arrays in the current project's `.claude/settings.local.json` and `~/.claude/settings.json`. Report duplicate entries, project-specific entries in global settings, and permissions that grant more access than the commands actually needed. Redact sensitive arguments in the report.

For `cleanup`, show the proposed removals and ask for approval. Run the helper from the project root to remove exact duplicates from the project's allow list. It writes a backup and leaves global settings alone.

```sh
~/.claude/skills/analyze-permissions/scripts/cleanup-settings-local.sh
```
