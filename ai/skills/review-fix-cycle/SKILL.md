---
name: review-fix-cycle
description: Review the current changes, fix actionable findings, and verify the result.
argument-hint: "[base ref]"
---

# Review and fix

1. Resolve the review scope from the supplied base ref. If omitted, review the current working diff and branch changes against the repository's default branch. Ask for a base if it is ambiguous.
2. Give the changed files, diff, and task context to the `code-reviewer` agent. Ask for findings with severity, file, line, and reasoning. For large changes, review related groups independently.
3. Validate each finding against the code. Fix confirmed bugs and regressions. Report findings that require a product decision or wider scope.
4. Run the checks relevant to the fixes and review the resulting diff. Repeat the review if fixes introduced substantial changes.
5. Summarize fixed and deferred findings and report the checks run. Ask before committing or posting review comments.
