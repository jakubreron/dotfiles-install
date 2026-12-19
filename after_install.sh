#!/usr/bin/env bash

if [[ ${#DI_SUBMODULE_PIDS[@]} -gt 0 ]]; then
  wait "${DI_SUBMODULE_PIDS[@]}"
  log_status "Submodule updates finished"
fi

for repo_dir in "$DI_VOIDRICE_DIR" "$DI_UNIVERSAL_DIR" "$DI_PKGLISTS_DIR" "$DI_NVIM_DIR"; do
  log_progress "Stashing local changes in $repo_dir"
  git -C "$repo_dir" stash push -u -m "dotfiles-install backup"
done
[[ -d "$DI_NOTES_DIR/.git" ]] && git -C "$DI_NOTES_DIR" stash push -u -m "dotfiles-install backup"

log_progress "Stowing again to ensure no unwanted overrides"
stow_dotfiles voidrice universal

ensure_firefox_profile

log_progress "Updating symlinks with global script (to ensure firefox config)"
command "$XDG_BIN_HOME/dotfiles/update-symlinks-all"

if [ -f "$DI_SCRIPT_STATE_DIR/.firefox-setup-completed" ]; then
  log_status "Firefox setup already completed, skipping..."
else
  if [ -f "$DI_VOIDRICE_DIR/.config/firefox/betterfox/user.js" ]; then
    log_progress "Restarting firefox to enforce custom config"
    if killall firefox 2>/dev/null; then
      sleep 5
    else
      log_status "Firefox is not running, nothing to restart"
    fi

    log_progress "Opening Firefox Add-on pages for manual installation"
    declare -a addon_urls=(
      "https://addons.mozilla.org/en-US/firefox/addon/ublock-origin/"
      "https://addons.mozilla.org/en-US/firefox/addon/bitwarden-password-manager/"
      "https://addons.mozilla.org/en-US/firefox/addon/vimium-ff/"
      "https://addons.mozilla.org/en-US/firefox/addon/youtube-recommended-videos/"
      "https://addons.mozilla.org/en-US/firefox/addon/sponsorblock/"
      "https://addons.mozilla.org/en-US/firefox/addon/yomitan/"
    )
    case "$OS" in
      Linux)
        open_command="firefox"
        ;;
      Darwin)
        open_command="open -a Firefox"
        ;;
    esac
    for url in "${addon_urls[@]}"; do
      log_progress "Opening $url"
      $open_command "$url" &
      sleep 1 # Small delay to give Firefox a moment to open each tab/window
    done

    touch "$DI_SCRIPT_STATE_DIR/.firefox-setup-completed"
  else 
    log_error "betterfox/user.js not found, config not sourced"
  fi
fi

log_progress "Building bat cache"
if command -v bat >/dev/null 2>&1; then
  bat cache --build
else
  log_warn "bat is not installed, skipping the cache build"
fi

log_progress "Cleaning up the clone folder $DI_GIT_CLONE_PATH"
rm -rf "$DI_GIT_CLONE_PATH"

print_failure_summary

log_status "Install finished, manual steps left"
log_warn "1. If an SSH key is still missing, restore it from Bitwarden (SSH: ~/.ssh/id_ed25519 and ~/.ssh/id_ed25519_work, on macOS they also sign git commits and must be in the ssh-agent: ssh-add --apple-use-keychain <key>)"
log_warn "2. Import Yomitan settings from $DI_VOIDRICE_DIR/.config/yomitan and dictionaries from your Google Drive backup"
log_warn "3. Restore uBlock Origin settings from $DI_VOIDRICE_DIR/.config/ublock"
log_warn "4. In Firefox, download Chinese, Japanese and Korean for offline translation (Settings > General > Translations > Download languages)"
if [[ "$OS" = "Darwin" ]]; then
  log_warn "5. In System Settings > Privacy & Security > Accessibility, allow Alacritty, Karabiner-Console-User-Server and Karabiner-Core-Service (the close-notification keybind presses a notification button through them), and enable Karabiner-Elements Privileged Daemons v3 under Login Items & Extensions"
fi

log_progress "Last steps that need you, everything above ran unattended"
enroll_fingerprints
fetch_keys_from_bitwarden
