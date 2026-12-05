#!/usr/bin/env bash
set -euo pipefail
profile="${LAB_PROFILE:-full}"
end=120
[[ "$profile" != smoke ]] || end=1
for field in U p vorticity; do
    test -s "$end/$field" || { echo "Missing final $field" >&2; exit 1; }
done
# Binary field data is not text-grepped. Solver log and force history are separate checks.
awk '
/Courant Number mean:/ {
    for(i=1;i<NF;i++) if($i=="max:") {
        v=$(i+1); if(v !~ /^[0-9.+eE-]+$/) bad=1;
        if(v+0>max) max=v+0; n++
    }
}
END {printf "Courant samples=%d max=%.8g\n",n,max; if(!n || bad || max>0.6) exit 1}
' log.solver
coeff="postProcessing/coefficients/0/coefficient.dat"
if [[ ! -s "$coeff" ]]; then
    coeff="postProcessing/coefficients/0/forceCoeffs.dat"
fi
test -s "$coeff" || { echo 'Missing force coefficient history' >&2; exit 1; }
awk -v end="$end" -f analyze.awk "$coeff" | tee metrics.txt
echo "Completed $profile numerical checks. See metrics.txt; scientific validation is separate."
