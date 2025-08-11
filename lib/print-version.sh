#!/bin/bash

print_red() {
  local version="$1"
  echo -e "\e[35m$version\e[0m"
}

print_green() {
  local version="$1"
  echo -e "\e[32m$version\e[0m"
}

print_purple() {
  local version="$1"
  echo -e "\e[38;5;129m$version\e[0m"
}

print_blue() {
  local version="$1"
  echo -e "\033[38;5;33m$version\033[0m"
}

print_cyan() {
  local version="$1"
  echo -e "\033[36m$version\033[0m"
}

print_update_banner() {
  local name="$1"
  local text="$name"

  local box_width=30
  local text_length=${#text}
  local padding_left=$(((box_width - text_length) / 2))
  local padding_right=$((box_width - text_length - padding_left))

  local left_pad=$(printf '%*s' "$padding_left" '')
  local right_pad=$(printf '%*s' "$padding_right" '')

  echo ""
  echo "╭$(printf '─%.0s' $(seq 1 $box_width))╮"
  printf "│%s%s%s│\n" "$left_pad" "$text" "$right_pad"
  echo "╰$(printf '─%.0s' $(seq 1 $box_width))╯"
  echo ""
}

print_installed_version() {
  local name="$1"
  local version="$2"
  echo "🧠 Installed $name version: $(print_cyan $version)"
}

print_not_installed() {
  local name="$1"
  echo "❌ $name not currently installed."
}

print_latest_version() {
  local name="$1"
  local version="$2"
  echo "🌐 Latest $name version: $(print_cyan $version)"
}

print_up_to_date() {
  local name="$1"
  echo "✅ $name is already up to date."
}

print_installing_latest_version() {
  local name="$1"
  local version="$2"
  echo "⬇️ Installing $name $(print_purple $version)..."
}

print_cleanup_message() {
  echo "🧹 Cleaning up temporary files.."
}

print_successful_message() {
  local name="$1"
  local version="$2"
  echo "🎉 $name $(print_green $version) installed successfully!"
}
