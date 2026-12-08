---
name: go
description: Plan, implement, and review a task end to end.
argument-hint: "<task description> [--skip-planner]"
---

# Implement and review

1. Identify the task and agree on an observable completion check. If no task was supplied, use the current branch changes when their intent is clear.
2. Use `implementation-planner` to plan the change unless `--skip-planner` was supplied. Implement the change and run its completion check.
3. Use `review-fix-cycle` to review and verify the changes.
4. If the user requests a commit or draft PR, use `commit` or `create-pr` and confirm before publishing.
5. Report the completion check, remaining findings, and any commit or PR created with approval.
