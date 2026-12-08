# Optional Claude Code files

From the repository root:

```sh
brew install gh jq        # For GitHub and JSON helpers
./ai/install.sh
```

The installer links instructions, agents, skills, language contexts, and a Git helper under `~/.claude`. It skips existing destinations and leaves hook, MCP, and permission settings alone. Authenticate `gh` against your chosen GitHub account before running the PR and CI skills.

For on-demand language guidance, use `./ai/bin/lang-context path/to/file.py`. For a local settings report, use `./ai/validate-settings.sh`.
