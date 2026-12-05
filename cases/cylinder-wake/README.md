# E01 — Cylinder wake

Authorized 2026-12-05. Fluid flows left to right around a fixed cylinder. Red/blue vorticity (Z component) means opposite rotation, not heat. Velocity magnitude means speed. See [design](../../docs/proposals/E01-cylinder-wake.md).

## Run locally

From the repo root:
```sh
nix develop -c bash scripts/lab run cylinder-wake smoke
```
Smoke computes 1 s (five frames). Do not launch the full run until mesh, solver and force checks pass.
```sh
nix develop -c bash scripts/lab run cylinder-wake full
nix develop -c bash scripts/lab view cylinder-wake
```
Full run: 120 simulated seconds, 600 saved frames, CPU only. Budget roughly 1–2 GiB local disk for binary fields/fluxes and logs; actual disk size not measured; baseline wall time 1095 s. The latest successful run is selected by view. Smoke and full runs are separately retained. No remote execution.

## How to see it

1. In ParaView, select case.foam in the left Pipeline Browser; press green Apply if enabled.
2. In toolbar row immediately under playback, click the dropdown currently showing p or Solid Color (left of vector-component dropdown and Surface). Choose vorticity.
3. In the dropdown immediately to its right choose Z, not Magnitude; the signs identify opposite rotation. For speed instead, choose U and Magnitude.
4. Use the camera toolbar's +Z/-Z view (look for tooltip) to look directly down the thin domain, and Reset Camera if needed. Zoom into the cylinder and downstream wake with the mouse wheel. The cylinder is a hole in the fluid mesh.
5. The top Time field and next-frame button (triangle with vertical bar) let you inspect snapshots. Select a late time around 90 s, then step forward. Play renders saved frames, not real-time physics; playback speed is separate from solver speed. If the field range needs adjustment use Rescale to Data Range or manually set a symmetric range for vorticity.

## Numerical design

24768 hexahedral cells; 12 blocks, 128 cylinder circumferential cells; one 0.01 m thick layer. Domain x=-1.5..3.5 m, y=-1.5..1.5 m. Refined near cylinder and graded outward. Initial transverse perturbation 0.001 m/s, inlet purely horizontal thereafter. Laminar pimpleFoam, second-order backward time scheme, linearUpwind convection; max Co 0.5, max dt 0.02 s. Force coefficients normalized with D=0.1 m and span=0.01 m (Aref=0.001 m²). Arbitrary constant density 1 kg/m³ cancels from normalized incompressible coefficients.

Generated block topology checked algebraically before commit (positive corner polygons, matching shared edges/cell counts/grading); actual curved mesh quality and solver compatibility verified by local smoke and full execution. Frequency screening uses upward mean crossings after 60 s, requires at least 8 complete cycles and period spread <=10%; not a mesh-convergence result. Binary field checks verify existence, not every value. Arithmetic sample means are not exact time-weighted means under adaptive stepping. Full convergence/domain sensitivity remains pending.

## Baseline result (2026-12-05)

| Metric | Observed |
|---|---:|
| Physical end time | 120 s |
| Wall time | 1095 s |
| Force samples | 11209 |
| Maximum Courant | 0.51504743 |
| Mean sampled Cd | 1.3088878 |
| Lift peak-to-peak | 0.66913332 |
| Complete candidate cycles | 8 |
| Frequency | 0.16228443 Hz |
| Strouhal | 0.16228443 |
| Period spread fraction | 0.10439708 |

Numerical checks passed; frequency lies within proposed screening band, but period spread exceeds 0.10, so frequency_status=inconclusive_period_variation. User confirms playback of 600 available frames; early pressure screenshots do not independently demonstrate a fully developed vortex street. Next: inspect existing force history, not rerun blindly. Mesh/time-step/domain convergence remains unverified.
