# the dmarticus dotfiles

Your dotfiles are how you personalize your system. These are mine.

They're so personal I copied basically all of them from [haacked's dotfiles](https://github.com/haacked/dotfiles), including the approach to install them.

## Install

On an Apple Silicon Mac, install [Homebrew](https://brew.sh/) if `/opt/homebrew/bin/brew` is absent. Its installer may prompt to install the Xcode Command Line Tools.

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

For a fresh checkout, run this:

```sh
git clone https://github.com/dmarticus/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./script/install
exec /bin/zsh -l
```

If you've already cloned the repo, run the last two commands from your checkout.

This will symlink the appropriate files in `~/.dotfiles` to your home directory. The main file to tweak is still `zsh/zshrc.symlink`. Put any machine-specific shell setup in `${ZDOTDIR:-$HOME}/.zshrc.local`.

The installer uses Homebrew for Zed, Starship, zsh-autosuggestions, zsh-syntax-highlighting, and Atuin. It uses macOS zsh and Git. It links the existing Zed settings and keymap, Starship config, zsh startup files, and generic Git preferences and aliases. Zed uses the already-installed Berkeley Mono. Atuin handles **Ctrl-R** and the **Up arrow** browses native zsh history.

The standard install also makes Zed the default for opening common source files, scripts, configs, Markdown, and plain text in Finder or with `open`. To apply just these associations, run `./macos/set-zed-defaults.swift`. It skips types that already open in Zed and reports ambiguous formats, including `.ts` on Macs that identify it as MPEG video. HTML uses your default web browser. For files Finder classifies as generic data, use the Zed CLI, for example `zed ./Dockerfile`. The `--config-only` install skips file associations.

Use `./script/install --config-only` to link configs without invoking Homebrew. The installer reports existing files, directories, or other symlinks and leaves them in place. Review and merge those files by hand, or move each to a unique backup path and rerun the installer. Links point into this checkout, so keep it in a stable location. If a previous install already linked to the same checkout, edits to the source files take effect through those links. zsh uses `${ZDOTDIR:-$HOME}` and Starship and Zed use `${XDG_CONFIG_HOME:-$HOME/.config}`.

Configure identity in the included machine-local file with your own values:

```sh
git config --file "$HOME/.gitconfig.local" user.name 'Your Name'
git config --file "$HOME/.gitconfig.local" user.email 'your-personal-email@example.com'
```

If you kept a pre-existing `~/.gitconfig`, merge the generic preferences and include `~/.gitconfig.local` yourself. If `~/.gitconfig.local` points back into your checkout from a previous install, move that configuration outside the checkout before setting identity. Keep signing and SSH configuration local too. For a manually installed Zed, enable its CLI via **Install CLI** in the Zed command palette if `command -v zed` fails.

## macOS preferences

Run explicitly from this checkout:

```sh
./macos/set-defaults.sh
```

This applies Finder list view, external and removable volumes on the desktop, hidden files and the Library folder, and fast keyboard repeat. Relaunch Finder or sign out and back in if needed. The previous AirDrop and WebKit overrides are omitted. Existing override values from earlier runs can be reviewed separately.

## Tab completion

Type `git che` or `cd Dow` and press **Tab**. zsh completes commands, options, and paths. When several matches are available, use the arrow keys to choose one. Matching falls back to ignoring case. Atuin handles history search on **Ctrl-R**.

For extra command-specific definitions, run `brew install zsh-completions` and open a new shell. The repo's zsh config picks up the extra definitions when installed.

As you type, zsh-autosuggestions shows a gray suggestion from your command history. Press **Right Arrow** at the end of the line to accept it.

## Optional components

Choose individual commands after starting the new shell, or use `/opt/homebrew/bin/brew` in the current shell.

| Component | Install |
| --- | --- |
| Nerd Font icon fallback | `brew install --cask font-symbols-only-nerd-font` |
| Vite+ | `brew tap voidzero-dev/vite-plus https://github.com/voidzero-dev/vite-plus` then `brew install voidzero-dev/vite-plus/vp` |
| mise | `brew install mise` |
| rbenv | `brew install rbenv` |
| direnv | `brew install direnv` |
| OrbStack | `brew install --cask orbstack` |
| Secretive | `brew install --cask secretive` |
| Rectangle | `brew install --cask rectangle`, then import `macos/rectangle.json` in Rectangle |
| Claude Code | `brew install --cask claude-code`, then `./ai/install.sh` for the [optional repo files](ai/README.md) |

For runtime managers and shell integrations, add just the lines for your choices to `${ZDOTDIR:-$HOME}/.zshrc.local`. Vite+ is available on Homebrew's PATH. If migrating an older script install, review the [Vite+ setup guide](https://viteplus.dev/guide/) for its environment management.

```zsh
(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[rbenv] )) && eval "$(rbenv init - zsh)"
(( $+commands[direnv] )) && eval "$(direnv hook zsh)"
[[ ! -r "$HOME/.orbstack/shell/init.zsh" ]] || source "$HOME/.orbstack/shell/init.zsh"

secretive_socket="$HOME/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh"
[[ ! -S "$secretive_socket" ]] || export SSH_AUTH_SOCK="$secretive_socket"
unset secretive_socket
```

Open OrbStack and Secretive once to finish setup. Enable just one manager for a given runtime, and review each project's `.envrc` before running `direnv allow`.

### Optional Git integrations

If you load `zsh/completion.zsh`, `ggpush` selects the GitHub account by checkout location:

- `~/.dotfiles` and repos under `~/github.com/dmarticus/` use `dmarticus` over HTTPS. Sign in once with `gh auth login --hostname github.com --git-protocol https --web` and choose the personal account.
- The checkout at `~/github.com/overtime-ai/overtime` and any repos beneath it use the Overtime SSH key at `~/.ssh/id_ed25519`.
- Other checkouts use their normal Git push configuration.

Use `ggpush ACCOUNT_NAME` to override the folder rule for one push, or `git config --local ggpush.github-account ACCOUNT_NAME` to override it for a checkout. These rules apply to `ggpush`. The active `gh` login, saved Git remotes, and commit authorship use their own settings.


```sh
# GitHub HTTPS credentials for your personal account
brew install gh
gh auth login --hostname github.com
gh auth setup-git --hostname github.com

# Git LFS for a repository that needs it
brew install git-lfs
cd /path/to/repository
git lfs install --local

# Mergiraf for a repository that needs it (run in that repository)
brew install mergiraf
git config --local merge.mergiraf.name Mergiraf
git config --local merge.mergiraf.driver 'mergiraf merge --git %O %A %B -s %S -x %X -y %Y -p %P -l %L'
```

To enable the Mergiraf driver for selected files, add a line like `*.rs merge=mergiraf` to the file reported by `git rev-parse --git-path info/attributes`, preserving existing entries.

### On-demand utilities

```sh
./bin/check-disk-space
./bin/disk-cleanup --dry-run
./bin/tree-me --help
./bin/convert-to-blobless.sh --dry-run /path/to/repository
brew install tmux           # Only for claude-session
./bin/claude-session --help
```

See [disk maintenance](.notes/DISK_MAINTENANCE.md) and [tree-me](bin/README-tree-me.md). For legacy shell extras kept for review, inspect `zsh/aliases.zsh` (`pytest-changes` expects `snob`), the Claude and Graphite completions in `zsh/`, and `git/completion.zsh` before sourcing them manually. Prefer the completion shipped with your installed tool when available. The locally added `zsh/completion.zsh` bundle, standalone Oh My Zsh Git plugin, and license are retained for review. To try the bundle from this checkout, run `source "$PWD/zsh/completion.zsh"` in zsh. The separate `xp-reviewer.skill` archive is retained for review alongside the unpacked Claude skill. Also review the existing Zed agent auto-allow and custom network hosts, and the legacy Git aliases that reference a `drafts` remote or special cleanup exclusions.

## Review an older installation

Earlier installations may have left pieces outside this checkout. Review these locations locally:

- Homebrew taps and installed formulae for the former employer tap and `phrocs`.
- zsh startup files and private shell includes for the AI gateway export, old secret-file sourcing, Oh My Zsh, and optional environment hooks.
- Global and repo-local Git configs, global attributes, Git credential helpers, SSH config, and Keychain for old identity, signing, maintenance registration, and credential settings.
- `~/.claude.json`, `~/.claude/settings*.json`, `~/.claude/{agents,skills,commands}`, and project `.mcp.json` and `.claude/settings*.json` for old MCP registrations, hooks, permissions, and links. Check other clients' MCP settings if you installed the Grafana, database, or hosted integrations there.
- `~/.local/bin`, `~/Library/LaunchAgents`, and old work checkouts for copied helpers or scheduled jobs. The old `review-code`, review loop wrappers, `qa-team`, and `paul-reviewer` are no longer required by the retained review skills.
