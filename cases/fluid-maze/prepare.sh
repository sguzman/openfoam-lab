#!/usr/bin/env bash
set -euo pipefail
case "${LAB_PROFILE:-full}" in
  smoke)
    sed -i -E 's/^endTime[[:space:]]+120;/endTime 1;/' system/controlDict
    grep -Eq '^endTime[[:space:]]+1;' system/controlDict
    ;;
  full) ;;
  *) echo 'Invalid fluid maze profile' >&2; exit 1 ;;
esac
