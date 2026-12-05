#!/usr/bin/env bash
set -euo pipefail
# Must follow blockMesh, before solver. Do not mutate checked-in initial fields.
command -v setFields >/dev/null || { echo 'Missing setFields' >&2; exit 1; }
setFields 2>&1 | tee log.setFields
grep -Eq '^End[[:space:]]*$' log.setFields
