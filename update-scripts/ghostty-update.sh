#!/bin/bash
set -e

NAME="Ghostty"
DEB_SUFFIX="_amd64_25.04.deb"
GITHUB_LATEST_RELEASE_URL="https://api.github.com/repos/mkasberg/ghostty-ubuntu/releases/latest"

load_current_version() {
  if command -v ghostty &>/dev/null; then
    CURRENT_VERSION=$(ghostty --version | grep -oPm1 '\d+\.\d+\.\d+')
  else
    CURRENT_VERSION="none"
  fi
}

load_latest_version() {
  LATEST_GITHUB_API_RESPONSE=$(curl -s $GITHUB_LATEST_RELEASE_URL)
  LATEST_VERSION=$(echo $LATEST_GITHUB_API_RESPONSE | jq -r '.tag_name' | cut -d'-' -f1)
  LATEST_DOWNLOAD_URL=$(echo $LATEST_GITHUB_API_RESPONSE | jq -r --arg search "$DEB_SUFFIX" '.assets[] | select(.name | contains($search)) | .browser_download_url')
}

install_latest_version() {
  curl -s -L -o "$TMP_FOLDER$NAME.deb" "$LATEST_DOWNLOAD_URL"
  echo "Installing apt package silently.."
  sudo apt install -y "$TMP_FOLDER$NAME.deb" >/dev/null
  cp -f $SCRIPT_HOME/assets/catppuccin-frappe.conf ~/.config/ghostty/themes/catppuccin-frappe.conf
}

cleanup() {
  rm "$TMP_FOLDER$NAME.deb"
}
