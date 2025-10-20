#!/bin/bash

GITHUB_BASE_URL="git@github.com:coerschkes"

set -e

if [ $# -lt 1 ]; then
  echo "Usage: $0 <repository-name>"
  echo
  echo "Example:"
  echo "  $0 repository-x"
  exit 1
fi

REPOSITORY_NAME=$1

git init .
touch .gitignore
git add .gitignore
git commit -m "feat: (cli) Add empty .gitignore."
gh repo create $REPOSITORY_NAME --private
git remote add origin "$GITHUB_BASE_URL/$REPOSITORY_NAME.git"
git branch -M master
git push -u origin master
