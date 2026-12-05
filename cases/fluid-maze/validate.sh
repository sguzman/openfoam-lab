#!/usr/bin/env bash
set -euo pipefail
end=120
[[ "${LAB_PROFILE:-full}" != smoke ]] || end=1
for field in U p dye vorticity; do
    test -s "$end/$field" || { echo "Missing final $field" >&2; exit 1; }
done
awk '
/Courant Number mean:/ {for(i=1;i<NF;i++) if($i=="max:") {
    v=$(i+1); if(v !~ /^[0-9.+eE-]+$/) bad=1; if(v+0>max) max=v+0; n++
}}
END {printf "Courant samples=%d max=%.8g\n",n,max; if(!n || bad || max>0.6) exit 1}
' log.solver | tee metrics.txt
# All four surface histories must be present, finite and cover the final time.
files=()
for obj in inletFlux outletFlux inletPressure outletPressure; do
    file="postProcessing/$obj/0/surfaceFieldValue.dat"
    test -s "$file" || { echo "Missing $obj history" >&2; exit 1; }
    files+=("$file")
done
awk -v end="$end" -f analyze.awk "${files[@]}" | tee -a metrics.txt
echo "Completed maze numerical checks. Inspect dyeRange history and visualization separately."
