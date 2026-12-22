#!/bin/sh

set -eu

PPROFILE='/sys/class/platform-profile/platform-profile-0'
DEVICE='/dev/input/event0'
SAVED_PROFILE=""

# Check the system is supported
if [ ! -d "$PPROFILE" ] || [ "$(cat "$PPROFILE"/name)" != 'alienware-wmi' ]; then
  printf '%s: device unsupported\n' "$0"
  exit 1
fi
if [ ! -r "$PPROFILE"/profile ] \
  || [ ! -w "$PPROFILE"/profile ] \
  || [ ! -r "$DEVICE" ]
then
  printf '%s: Permission denied, run as root\n' "$0"
  exit 1
fi
if ! command -v evtest >/dev/null 2>&1; then
  printf '%s: evtest is required to run\n' "$0"
  exit 1
fi

get_profile() {
  cat "$PPROFILE"/profile
}
set_profile() {
  printf '%s' "$1" > "$PPROFILE"/profile
}

toggle_performance() {
  current_profile="$(get_profile)"

  case "$current_profile" in
    'performance')
      set_profile "${SAVED_PROFILE:='balanced'}"
      ;;
    *)
      SAVED_PROFILE="$current_profile"
      set_profile 'performance'
      ;;
  esac
  unset current_profile
}

# --- Main ---
SAVED_PROFILE="$(get_profile)"

evtest "$DEVICE" |
while IFS= read -r line; do
  case "$line" in
    *"KEY_F17"*"value 1"*)
      printf 'G-key detected, toggling performance profile\n'
      toggle_performance || printf 'failed to toggle performance\n' >&2
      ;;
  esac
done
