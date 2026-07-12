#!/usr/bin/env bash
# Print one block per palette entry so the terminal can be eyeballed.
set -u

here=$(cd -- "$(dirname -- "$0")/.." && pwd)
# shellcheck source=../bashrc-colors.sh
. "$here/bashrc-colors.sh"

block() {
  local name=$1
  printf '  %s%-9s%s %3s  ' "$(fg "$name")" "$name" "$(reset_colors)" "${COLOR_CODES[$name]}"
  printf '%s%s%s' "$(bg "$name")" "$(fg ink)" " sample "
  printf '%s\n' "$(reset_colors)"
}

main() {
  local name
  printf 'palette swatch (%s entries)\n\n' "${#COLOR_CODES[@]}"
  for name in $(printf '%s\n' "${!COLOR_CODES[@]}" | sort); do
    block "$name"
  done
  printf '\n'
  paint moss "ok"
  paint amber "warn"
  paint ember "fail"
}

main "$@"
