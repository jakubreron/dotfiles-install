#!/usr/bin/env bash

log_progress "Updating software packages"
sudo softwareupdate -ia --background

# Homebrew disabled alacritty and chromium (they fail Gatekeeper), so their casks live in the pkglists repo as the local tap local/casks
log_progress "Linking the local casks tap"
mkdir -p "$(brew --repository)/Library/Taps/local"
ln -sfn "$DI_PKGLISTS_DIR/homebrew-casks" "$(brew --repository)/Library/Taps/local/homebrew-casks"

log_progress "Installing dotfiles packages"
brew bundle install --file "$DI_PKGLISTS_DIR/$DI_PKG_TYPE/Brewfile"

# These apps are unsigned, so Gatekeeper blocks them while they carry the quarantine flag; clearing it is the "Open Anyway" step
log_progress "Clearing the quarantine flag of the unsigned apps"
for app in Alacritty Chromium; do
  [[ -d "/Applications/$app.app" ]] && xattr -dr com.apple.quarantine "/Applications/$app.app"
done
