#!/usr/bin/env bash

gnupg_home="${GNUPGHOME:-$HOME/.gnupg}"
gpg_agent_conf="$gnupg_home/gpg-agent.conf"

if ! command -v pinentry-mac >/dev/null 2>&1; then
  log_progress "Installing pinentry-mac"
  install_pkg pinentry-mac
else
  log_status "pinentry-mac is already installed"
fi

if command -v pinentry-mac >/dev/null 2>&1 && command -v gpg >/dev/null 2>&1; then
  if grep -qs "pinentry-mac" "$gpg_agent_conf"; then
    log_status "gpg-agent already uses pinentry-mac, skipping"
  else
    log_progress "Setting up gpg-agent with pinentry-mac and a 24 hour passphrase cache"
    mkdir -p "$gnupg_home"
    chmod 700 "$gnupg_home"
    cat >"$gpg_agent_conf" <<EOF
pinentry-program $(command -v pinentry-mac)
default-cache-ttl 86400
max-cache-ttl 86400
EOF
    log_progress "Restarting gpg-agent"
    gpgconf --kill gpg-agent
  fi

  log_warn "Commits are signed with the SSH keys, GPG only asks for a passphrase when you encrypt or decrypt: tick 'Save in Keychain' the first time"
fi
