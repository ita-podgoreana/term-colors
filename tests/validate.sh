#!/usr/bin/env bash
# Validate the palette: syntax, name agreement, swatch output.
set -u

root=$(cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root" || exit 1

status=0
bad() { printf 'fail: %s\n' "$*" >&2; status=1; }

for script in bashrc-colors.sh bin/swatch.sh tests/validate.sh; do
  [ -f "$script" ] || { bad "missing $script"; continue; }
  bash -n "$script" || bad "syntax error in $script"
done

yaml_names=$(awk '
  /^colors:/ { inside = 1; next }
  /^[a-z]+:/ { inside = 0; next }
  inside && /^  [a-z][a-z0-9-]*: *$/ {
    sub(/^  /, "")
    sub(/: *$/, "")
    print
  }
' colors.yml | sort)

if [ -z "$yaml_names" ]; then
  bad "no colors found in colors.yml"
fi

module_names=$(bash -c '. ./bashrc-colors.sh && printf "%s\\n" "${!COLOR_CODES[@]}"' | sort)

if [ "$yaml_names" != "$module_names" ]; then
  bad "colors.yml and bashrc-colors.sh disagree"
  diff <(printf '%s\n' "$yaml_names") <(printf '%s\n' "$module_names") >&2 || true
fi

bad_codes=$(awk '
  /^  [a-z][a-z0-9-]*:$/ { name = $1 }
  /^    code: / { if ($2 !~ /^[0-9]+$/) print name }
' colors.yml)

if [ -n "$bad_codes" ]; then
  bad "bad code values: $bad_codes"
fi

lines=$(bin/swatch.sh | wc -l)
if [ "$lines" -lt 10 ]; then
  bad "swatch output too short"
fi

if [ "$status" -eq 0 ]; then
  printf 'ok: %s colors validated\n' "$(printf '%s\n' "$yaml_names" | wc -l | tr -d ' ')"
fi
exit "$status"
