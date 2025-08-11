#!/usr/bin/env bash

set -e

NAME="LazyGit"
INSTALL_PATH="/usr/local/bin/lazygit"
ARCHIVE="$TMP_DIR/lazygit.tar.gz"
GITHUB_API="https://api.github.com/repos/jesseduffield/lazygit/releases/latest"
DOWNLOAD_BASE_URL="https://github.com/jesseduffield/lazygit/releases/download"

load_current_version() {
  if command -v lazygit &>/dev/null; then
    CURRENT_VERSION=$(lazygit --version | grep -oP '(?<=, version=)[0-9]+\.[0-9]+\.[0-9]+')
  else
    CURRENT_VERSION="none"
  fi
}

load_latest_version() {
  LATEST_VERSION=$(curl -s "$GITHUB_API" | jq -r '.tag_name')
  LATEST_VERSION=${LATEST_VERSION#v}
}

install_latest_version() {
  DOWNLOAD_URL="$DOWNLOAD_BASE_URL/v$LATEST_VERSION/lazygit_${LATEST_VERSION}_Linux_x86_64.tar.gz"
  curl -s -L "$DOWNLOAD_URL" -o "$TMP_FOLDER$ARCHIVE"
  tar -xzf "$TMP_FOLDER$ARCHIVE" -C "$TMP_FOLDER"
  sudo mv "$TMP_FOLDER/lazygit" "$INSTALL_PATH"
  sudo chmod +x "$INSTALL_PATH"
}

cleanup() {
  rm -rf "$TMP_FOLDER$ARCHIVE"
  rm -rf "$TMP_FOLDER/lazygit"
}
