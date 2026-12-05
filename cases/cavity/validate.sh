#!/usr/bin/env bash
set -euo pipefail
test -s 0.5/U
test -s 0.5/p
if grep -Eiq '(^|[^[:alnum:]_])(nan|inf)([^[:alnum:]_]|$)' 0.5/U 0.5/p; then
  echo 'Non-finite field value detected' >&2
  exit 1
fi
echo 'Cavity smoke check: final fields exist, no textual NaN/Inf found.'
