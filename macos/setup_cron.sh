#!/usr/bin/env bash

log_progress "Installing notes autocommit cron job"
if crontab -l 2>/dev/null | grep -qF "notes-autocommit"; then
  log_status "Notes autocommit cron job already installed, skipping"
else
  log_progress "Adding the notes autocommit entry to the crontab (daily at 18:40)"
  { crontab -l 2>/dev/null; echo '40 18 * * * /bin/zsh -l -c notes-autocommit'; } | crontab -
  log_warn "Grant /usr/sbin/cron Full Disk Access manually (System Settings, Privacy & Security)"
fi
