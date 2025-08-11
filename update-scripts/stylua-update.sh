#!/usr/bin/env bash

set -e

NAME="StyLua"

INSTALL_PATH="/usr/local/bin/stylua"
ARCHIVE="stylua.zip"
GITHUB_API="https://api.github.com/repos/JohnnyMorganz/StyLua/releases/latest"
DOWNLOAD_BASE_URL="https://github.com/JohnnyMorganz/StyLua/releases/download"

load_current_version() {
  if command -v stylua &>/dev/null; then
    CURRENT_VERSION=$(stylua --version | grep -oP '\d+\.\d+\.\d+')
  else
    CURRENT_VERSION="none"
  fi
}

load_latest_version() {
  LATEST_VERSION=$(curl -s "$GITHUB_API" | jq -r '.tag_name')
  LATEST_VERSION=${LATEST_VERSION#v}
}

install_latest_version() {
  DOWNLOAD_URL="$DOWNLOAD_BASE_URL/v$LATEST_VERSION/stylua-linux-x86_64.zip"
  curl -L "$DOWNLOAD_URL" -o "$TMP_FOLDER$ARCHIVE"
  unzip -q "$TMP_FOLDER$ARCHIVE" -d "${TMP_FOLDER}stylua"
  sudo mv "${TMP_FOLDER}stylua/stylua" "$INSTALL_PATH"
  sudo chmod +x "$INSTALL_PATH"
}

cleanup() {
  rm -rf "$TMP_FOLDER$ARCHIVE"
  rm -rf "${TMP_FOLDER}stylua"
}
