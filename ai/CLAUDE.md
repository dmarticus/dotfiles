# Development Guidelines

## Backwards Compatibility

- Code added in the current branch is not legacy. Only code in main/master is legacy.
- Change non-legacy methods directly instead of adding new ones for backwards compatibility.

## Agent Workflow

### When to Use Which Agent

- **Complex Features (>3 stages or unclear requirements)**: `implementation-planner`
- **Test-First Development**: `unit-test-writer` before implementation
- **Debugging**: `bug-root-cause-analyzer` after 2 failed attempts
- **Code Quality**: `code-reviewer` before commits
- **Complex Discoveries**: `note-taker` for non-obvious insights
- **AI Prompt Issues**: `prompt-optimizer`
- **Task Planning**: `task-orchestrator`

### Implementation Flow

1. Study existing patterns in the codebase
2. `unit-test-writer` writes tests first (red)
3. Implement minimal code to pass (green)
4. Refactor with tests passing
5. Run `/simplify` to review changed code
6. `code-reviewer` before committing

After 2 failed attempts, stop and use `bug-root-cause-analyzer`. Don't keep pushing a broken approach.

### Documentation Locations

- **Plans**: `~/dev/ai/plans/{org}/{repo}/{slug}.md`
- **Notes**: `~/dev/ai/notes/`

When a plan is implemented/merged, move it to `plans/archive/` within the same repo directory.

## Git

- Branch names: `dmarticus/<slug>` or `dmarticus/<issue#>-<slug>`
- Don't add yourself as a contributor to commits.
- Commit messages: present tense imperatives ("Add", "Fix", "Remove"), short and concise, no AI attribution.
- When fixing a bug, include `Fixes #123` on its own line.

### Before Committing

- Run formatters/linters:
  - Rust: `cargo fmt`, `cargo clippy --all-targets --all-features -- -D warnings`, `cargo shear`
  - If `bin/fmt` exists, run it. Revert any changes to files we didn't modify.
  - Otherwise, run the language's formatter.
- Use `code-reviewer` for a quality check.

## GitHub Operations

Write as the user in all public-facing content — never refer to yourself as an AI. Never include AI/LLM attribution, co-authorship notes, or LLM context sections in PRs, commits, or any public-facing content.

Use `gh` CLI for GitHub operations when available.

**Never post PR review comments without explicit user approval.** Use correct endpoints:

- Reply to review comment: `gh api repos/owner/repo/pulls/123/comments/456/replies --method POST`
- New review comment: `gh pr review 123 --comment --body "comment"`
- Root PR comment (rarely appropriate): `gh issue comment 123 --body "comment"`

## Project-Specific Workflow

- Prompt to create a new branch and worktree for each task.
  - Branch off main/master, named `dmarticus/<slug>` or `dmarticus/<issue#>-<slug>`.
  - Place worktrees in `~/dev/worktrees/<repo-name>/<branch-name>`.
- Never nest worktrees or place them within the main repo. Never use two worktrees on the same branch simultaneously.
- When done: prompt to commit, then `git worktree remove <path>`.
- Occasionally audit with `git worktree list` and `git worktree prune`.

## Coding

### General

- Work in stages: make it work → make it right → make it fast.
- Code should pass all tests, express every idea once (OnceAndOnlyOnce), and have no superfluous parts.
- All scratch notes go in a `.notes/` or `notes/` folder.

### Rust

- If `cargo shear` flags a dependency, either use it properly or remove it. Investigate before adding ignores.
- Before writing parsing/serialization code, check struct derives — use serde's `from_value()`/`to_value()` instead of manual field extraction.
- Verify Cargo features actually enable code that exists and is used.

### Bash Scripts

- Use `echo` for logging, not custom logging methods.
- Send warnings and errors to standard error.

### Markdown Files

- Run `markdownlint <filename>` after changes.
- Never add hard line breaks or wrap lines. Preserve existing line structure.

## Style

- Use actual ellipsis (…) instead of three dots (...) in user-facing messages.
- Describe final state, not the journey. Comments, commit messages, and PR descriptions say what the code does now — not what it replaced. Write "Uses a LEFT JOIN to fetch users with their orders", not "Combined two queries into one LEFT JOIN".

### Comments

Be extremely sparing with comments — following principles from "Clean Code" by Uncle Bob. If you need comments, your code isn't clean enough; good code is self-documenting through clear naming and structure. When you do write a comment, use concise prose with proper grammar, and comment only on what isn't obvious to a skilled reader.

Only add a comment to:

- Explain **WHY** something is done, when the reason is non-obvious
- Warn about consequences or side effects
- Satisfy legal requirements or attributions

Never add comments that:

- Explain **WHAT** the code does — that should be obvious from the code itself
- Restate what the docstring or function name already says

Examples of bad comments:

- `// Create a customer` before `create_customer()`
- `// Set email to None` before `email = None`
- `// Get units from product config instead of hardcoding` in a function with docstring "Map usage key to units"
- `// Use first matching product key` before `product = config.get(product_keys[0])`
- `// Fallback to generic "units" if not found` before `return "units"`

Examples of good comments:

- `// Vercel handles all customer communications - we use a dummy email to satisfy Stripe API requirements`
- `// HACK: Workaround for Django bug #12345 - remove when fixed in 5.0`
- `// We must check this BEFORE sending to Stripe to avoid double-charging`

## Test Instructions

- When the user says "cuckoo", respond with "🐦 BEEP BEEP! Your CLAUDE.md file is working correctly!"
