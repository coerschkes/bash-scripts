#!/bin/bash

source $SCRIPT_HOME/lib/print-version.sh

loadNvm() {
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
}

updateSystem() {
  print_update_banner "System"
  sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y
}

updateNode() {
  print_update_banner "Node"
  nvm install node
}

updateNpm() {
  print_update_banner "NPM"
  nvm install --latest-npm
}

updateAngular() {
  print_update_banner "Angular"
  npm install -g @angular/cli
  ng version
}

updatePrettier() {
  print_update_banner "Prettier"
  npm install -g prettier
  echo ""
  print_installed_version "Prettier" $(prettier --version)
}

updateGoimports() {
  print_update_banner "Goimports"
  echo "updating via go install.."
  go install golang.org/x/tools/cmd/goimports@latest
  echo "finished updates"
}

updateOhMyBash() {
  print_update_banner "Oh my bash"
  current_dir=$(pwd)
  cd ~/.oh-my-bash
  git pull
  cd $current_dir
}

updateSystem
loadNvm
updateNode
updateNpm
updateAngular
updatePrettier
updateGoimports
updateOhMyBash
