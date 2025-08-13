#/bin/bash

set -e

NAME="Golang"

INPUT_VERSION_REGEX='[0-9\.]+'
CHECK_VERSION_REGEX='go[0-9\.]+'
DOWNLOAD_ADDR=https://go.dev/dl/
VERSION_FILE_POSTFIX=.linux-amd64.tar.gz

load_current_version() {
  CURRENT_VERSION=$(go version | grep -oP $CHECK_VERSION_REGEX || echo "none")
}

load_latest_version() {
  LATEST_VERSION=$(curl -s https://go.dev/dl/?mode=json | jq -r '.[0].version')
}

install_latest_version() {
  VERSION_FILE=$LATEST_VERSION$VERSION_FILE_POSTFIX

  if [[ "$LATEST_VERSION" =~ $INPUT_VERSION_REGEX ]]; then
    curl -s -L -o "$TMP_FOLDER$VERSION_FILE" "$DOWNLOAD_ADDR$VERSION_FILE"
    echo "removing old version.."
    sudo rm -rf /usr/local/go
    echo "installing new version.."
    sudo tar -C /usr/local -xzf $TMP_FOLDER$VERSION_FILE
  else
    echo "entered version is not a go version"
  fi
}

cleanup() {
  rm $TMP_FOLDER$VERSION_FILE
}
