#!/usr/bin/env bash
set -euo pipefail
case "${LAB_PROFILE:-full}" in
  smoke)
    sed -i -E 's/^endTime[[:space:]]+2;/endTime 0.05;/' system/controlDict
    grep -Eq '^endTime[[:space:]]+0\.05;' system/controlDict
    ;;
  full) ;;
  *) echo 'Invalid dam-break profile' >&2; exit 1 ;;
esac
