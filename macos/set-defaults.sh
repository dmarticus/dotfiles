#!/bin/sh
set -eu

defaults write com.apple.finder FXPreferredViewStyle -string Nlsv
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
chflags nohidden "$HOME/Library"

defaults write NSGlobalDomain KeyRepeat -int 1
