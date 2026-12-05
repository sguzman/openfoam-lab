#!/usr/bin/env bash
set -euo pipefail
case "${LAB_PROFILE:-full}" in
  smoke)
    foamDictionary system/controlDict -entry endTime -set 1
    ;;
  full) ;;
  *) echo 'Invalid cylinder wake profile (use smoke or full)' >&2; exit 1 ;;
esac
