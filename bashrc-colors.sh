#!/usr/bin/env bash
# shellcheck shell=bash
# Terminal color helpers for cron output and interactive prompts.
# Source it from ~/.bashrc:
#   . "$HOME/dotfiles/bashrc-colors.sh"

declare -A COLOR_CODES=(
  [ink]=236
  [paper]=255
  [slate]=240
  [fog]=250
  [moss]=64
  [amber]=136
  [ember]=166
  [rust]=131
  [tide]=31
  [sky]=74
  [iris]=61
  [plum]=96
  [sand]=180
  [lime]=118
  [steel]=67
)

color_code() {
  local name=${1:-ink}
  if [ -z "${COLOR_CODES[$name]+set}" ]; then
    printf 'unknown color: %s\n' "$name" >&2
    return 1
  fi
  printf '%s' "${COLOR_CODES[$name]}"
}

fg() {
  local code
  code=$(color_code "${1:-ink}") || return 1
  printf '\033[38;5;%sm' "$code"
}

bg() {
  local code
  code=$(color_code "${1:-ink}") || return 1
  printf '\033[48;5;%sm' "$code"
}

reset_colors() {
  printf '\033[0m'
}

paint() {
  local name=${1:-ink}
  shift || true
  printf '%s%s%s\n' "$(fg "$name")" "$*" "$(reset_colors)"
}

status_line() {
  local name=${1:-moss}
  shift || true
  printf '%s[%s]%s %s\n' "$(fg "$name")" "$name" "$(reset_colors)" "$*"
}

rule() {
  local width=${1:-40}
  local name=${2:-slate}
  local line
  line=$(printf '%*s' "$width" '' | tr ' ' '-')
  paint "$name" "$line"
}

list_colors() {
  local name
  for name in "${!COLOR_CODES[@]}"; do
    printf '%s %s\n' "$name" "${COLOR_CODES[$name]}"
  done | sort
}
