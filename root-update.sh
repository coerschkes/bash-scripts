#!/bin/bash

source $SCRIPT_HOME/lib/print-version.sh

TMP_FOLDER="/tmp/"
UPDATE_SCRIPTS="$SCRIPT_HOME/update-scripts"

validate_script() {
  local missing=0
  expected_functions=("load_current_version" "load_latest_version" "install_latest_version" "cleanup")

  for func in "${expected_functions[@]}"; do
    if ! declare -F "$func" >/dev/null; then
      echo "Function $func() not found in $script"
      missing=1
    fi
  done

  if [[ $missing -eq 1 ]]; then
    echo "Error: Not all expected functions are defined in $script"
    exit 1
  fi
}

unset_functions() {
  for func in "${expected_functions[@]}"; do
    unset -f "$func" 2>/dev/null || true
  done
}

call_update_scripts() {
  for script in "$UPDATE_SCRIPTS"/*.sh; do
    source $script

    validate_script

    print_update_banner $NAME

    echo "Checking current version.."

    load_current_version

    if [[ "$CURRENT_VERSION" == "none" ]]; then
      print_not_installed $NAME
    else
      print_installed_version $NAME $CURRENT_VERSION
    fi

    load_latest_version

    print_latest_version $NAME $LATEST_VERSION

    if [[ "$CURRENT_VERSION" == "$LATEST_VERSION" ]]; then
      print_up_to_date $NAME
      continue
    fi

    print_installing_latest_version $NAME $LATEST_VERSION

    install_latest_version

    print_cleanup_message

    cleanup

    print_successful_message $NAME $LATEST_VERSION

    unset_functions
  done
}

$SCRIPT_HOME/lib/simple-updates.sh
call_update_scripts
