---
name: qa-swarm
description: Review a local diff or GitHub PR from multiple independent perspectives.
argument-hint: "[PR number, PR URL, or local base ref]"
---

# Multi-perspective review

1. For a supplied PR number or URL, retrieve its diff with `gh pr diff`. For a local base ref, gather `git diff <base>...HEAD` and identify any uncommitted changes separately. If the scope is ambiguous, ask which changes to review.
2. Give independent reviewers the diff and relevant project context. Use `code-reviewer` for correctness and regressions, `unit-test-writer` for missing test coverage (ask for findings without editing), and `xp-reviewer` for design and maintainability.
3. Verify findings against the affected code, remove duplicates, and rank them by severity. Include a file and line, the observed problem, and an actionable fix for each finding.
4. Present the review to the user. Ask for explicit approval before posting any comments.
