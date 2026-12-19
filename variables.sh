#!/usr/bin/env bash

declare -x OS
OS="$(uname -s)"

declare -xr DI_AUR_HELPER="paru"
declare -xr DI_NPM_HELPER="npm"

declare -xr DI_DOTFILES_DIR="$HOME/.config/dotfiles"
declare -xr DI_SCRIPT_STATE_DIR="$HOME/.cache/dotfiles-scripts-state"
declare -xr DI_LOG_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/dotfiles-install"

declare -xr DI_NVIM_DIR="$HOME/.config/nvim"
declare -xr DI_NVIM_REPO="https://github.com/jakubreron/kickstart.nvim.git"

declare -xr DI_VOIDRICE_DIR="$DI_DOTFILES_DIR/voidrice"
declare -xr DI_VOIDRICE_REPO="https://github.com/jakubreron/voidrice.git"

declare -xr DI_MACOS_ONLY_PATH_NAME="Library"

declare -xr DI_PKGLISTS_DIR="$DI_DOTFILES_DIR/pkglists"
declare -xr DI_PKGLISTS_REPO="https://github.com/jakubreron/pkglists.git"

declare -xr DI_NOTES_DIR="$DI_DOTFILES_DIR/notes"
declare -xr DI_NOTES_REPO="https://ghe.rakuten-it.com/jakub-reron/notes.git"

declare -xr DI_UNIVERSAL_DIR="$DI_DOTFILES_DIR/universal"
declare -xr DI_UNIVERSAL_REPO="https://github.com/jakubreron/universal.git"

declare -xr DI_GIT_CLONE_PATH="$HOME/Downloads/git-clone"

declare -xr DI_LOCK_DIR="$DI_LOG_DIR/install.lock"
declare -xr DI_NETWORK_TIMEOUT_SECONDS=10
declare -xr DI_GIT_STALLED_TRANSFER_BYTES_PER_SECOND=1000
declare -xr DI_GIT_STALLED_TRANSFER_SECONDS=60
declare -xr DI_GIT_CLONE_ATTEMPTS=3
declare -a DI_SUBMODULE_PIDS=()
declare -xr DI_DOWNLOAD_RETRIES=3
declare -xr DI_DOWNLOAD_MAX_SECONDS=120
declare -xr DI_HOMEBREW_INSTALLER_URL="https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh"
declare -xr DI_MIN_FREE_GB_LINUX=10
declare -xr DI_MIN_FREE_GB_MACOS=5

case "$OS" in
Linux)
  declare -x DI_PKG_TYPE="${DI_PKG_TYPE:-personal}"
  ;;
Darwin)
  declare -xr DI_PKG_TYPE="work"
  ;;
esac
