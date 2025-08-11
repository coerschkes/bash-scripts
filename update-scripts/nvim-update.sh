#!/bin/bash

set -e

NAME="Neovim"

INSTALL_DIR="/opt/nvim"
ARCHIVE="nvim-linux-x86_64.tar.gz"
LATEST_URL="https://github.com/neovim/neovim/releases/latest/download/${ARCHIVE}"
LATEST_VERSION_URL="https://api.github.com/repos/neovim/neovim/releases/latest"

load_current_version() {
  if command -v nvim &>/dev/null; then
    CURRENT_VERSION=$(nvim --version | head -n1 | grep -oP '\d+\.\d+\.\d+')
  else
    CURRENT_VERSION="none"
  fi
}

load_latest_version() {
  LATEST_VERSION=$(curl -s $LATEST_VERSION_URL | jq -r '.tag_name' | cut -d'-' -f1)
  LATEST_VERSION=${LATEST_VERSION#v}
}

install_latest_version() {
  curl -s -L -o "$TMP_FOLDER$ARCHIVE" "$LATEST_URL"
  sudo rm -rf "$INSTALL_DIR"
  sudo tar -C /opt -xzf "$TMP_FOLDER$ARCHIVE"
}

cleanup() {
  rm "$TMP_FOLDER$ARCHIVE"
}
