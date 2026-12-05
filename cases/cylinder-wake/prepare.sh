#!/usr/bin/env bash
set -euo pipefail
case "${LAB_PROFILE:-full}" in
  smoke)
    # Avoid the Nix foamDictionary wrapper treating the first path as shell input.
    sed -i -E 's/^endTime[[:space:]]+120;/endTime 1;/' system/controlDict
    grep -Eq '^endTime[[:space:]]+1;' system/controlDict
    ;;
  full) ;;
  *) echo 'Invalid cylinder wake profile (use smoke or full)' >&2; exit 1 ;;
esac
