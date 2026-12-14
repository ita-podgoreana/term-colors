#!/usr/bin/env bash
# Unknown names must fail loudly instead of printing an empty escape.
set -u

root=$(cd -- "$(dirname -- "$0")/.." && pwd)
# shellcheck source=../bashrc-colors.sh
. "$root/bashrc-colors.sh"

if fg no-such-color >/dev/null 2>&1; then
  printf 'fail: unknown color accepted\n' >&2
  exit 1
fi

printf 'ok: unknown color rejected\n'
