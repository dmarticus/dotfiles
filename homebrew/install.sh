#!/bin/sh
#
# Homebrew
#
# This installs some of the common dependencies needed (or at least desired)
# using Homebrew.
#
# Keep this in sync with the machine:
#   brew leaves --installed-on-request   # formulae to list here
#   brew list --cask                     # casks to list here
#   brew tap                             # third-party taps

# Check for Homebrew
if test ! "$(which brew)"
then
  echo "  Installing Homebrew for you."

  # Install the correct homebrew for each OS type
  if test "$(uname)" = "Darwin"
  then
    ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
  elif test "$(expr substr "$(uname -s)" 1 5)" = "Linux"
  then
    ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Linuxbrew/install/master/install)"
  fi

fi

install() {
  app=$1
  cask=${2:-}

cat << EOF

-> Installing ${app}...
EOF

  if [ "x$OS" = "xWindows" ]; then
    scoop install "${app}"
  else
    if [ -z "$cask" ]; then
      brew list "${app}" >/dev/null || brew install "${app}"
    else
      # --adopt lets brew take over an app that was installed by hand into
      # /Applications instead of failing with "already exists".
      brew list "${app}" --cask >/dev/null || brew install "${app}" --cask --adopt
    fi
  fi

cat << EOF

-> ${app} installed
EOF
}

# --- Shell + prompt ---
install starship
install zsh
install zsh-autosuggestions
install zsh-syntax-highlighting
install atuin
install direnv
install zoxide
install fzf
install fortune
install cowsay

# --- CLI replacements / utilities ---
install bat
install bottom
install dust
install eza
install fd
install procs
install ripgrep
install jq
install yq
install gum
install wget
install dekit            # mprocs fork; `mprocs`-style process runner
install posthog/tap/phrocs
install defaultbrowser
install duti
install ffmpeg
install poppler
install yt-dlp

# --- Git + GitHub ---
install git
install git-delta
install git-extras
install gh
install lazygit
install mergiraf
gh extension install seachicken/gh-poi

# --- Editors ---
install neovim
install zed yes
install visual-studio-code yes
install cursor yes

# --- Languages, runtimes, build deps ---
# node is provided by Vite+ (vp), ruby by rbenv (cocoapods needs it), and
# everything else per-project via mise (`mise use python@3.13` etc.).
install mise
install rbenv
install go
install elixir
install uv
install ruff
install oven-sh/bun/bun
install composer
install cocoapods
install cmake
install automake
install bison
install libffi
install openssl
install readline
install sqlite3
install xz
install zlib
install swiftformat
install swiftlint

# --- Cloud, infra, k8s ---
install awscli
install cloudflared
install helm
install k9s
install kubectx
install pulumi/tap/pulumi
install temporal
install dotenvx/brew/dotenvx
install k6
install oha
install ngrok yes
install orbstack yes
install flox yes
install tailscale-app yes

# --- AI / LLM tooling ---
install claude-code yes
install claude yes
install chatgpt yes
install ollama-app yes
install llama.cpp
install conductor yes
install wispr-flow yes

# --- Security ---
install 1password yes
install secretive yes
install ykman

# --- macOS apps + QoL ---
install alt-tab yes
install raycast yes
install rectangle yes
install stats yes
install iterm2 yes
install wezterm yes
install google-chrome yes
install google-drive yes
install bruno yes
install postpile yes
install screen-studio yes
install gifox yes
install granola yes
install todoist-app yes
install font-symbols-only-nerd-font yes

# --- Chat ---
install slack yes
install discord yes
install signal yes
install telegram yes
install whatsapp yes
install spotify yes

# --- Docs / linting ---
install markdownlint-cli2

# Not available as casks, install by hand: Xcode (App Store), PostHog.app,
# Talyn, Studio by Spotify Labs, Paper (the `paper` cask is a different app).

brew cleanup
rm -f -r /Library/Caches/Homebrew/*

exit 0
