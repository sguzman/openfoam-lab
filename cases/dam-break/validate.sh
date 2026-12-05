#!/usr/bin/env bash
set -euo pipefail
end=2
[[ "${LAB_PROFILE:-full}" != smoke ]] || end=0.05
for field in U p_rgh alpha.water; do
    test -s "$end/$field" || { echo "Missing final $field" >&2; exit 1; }
done
awk -v expected=0.126315789474 -f analyze.awk log.solver | tee metrics.txt
echo "Completed dam-break numerical screening; interface accuracy and visual behavior remain separate."
