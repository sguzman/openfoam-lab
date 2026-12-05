# E01 — Cylinder wake (approved design)

## Aim

Show alternating vortices arising naturally as an incompressible fluid passes a circular obstacle. Introduce the user to local CFD visualization without assuming prior ParaView experience.

## Proposed baseline

- 2D laminar incompressible case, CPU-only, OpenCFD OpenFOAM v2512, existing lock.
- Diameter D = 0.1 m, inlet speed U = 0.1 m/s, kinematic viscosity nu = 0.0001 m²/s. Re = UD/nu = 100. This is an idealized viscous fluid, not ordinary water.
- Preliminary domain: x/D = -15 to 35, y/D = -15 to 15, cylinder at origin. Inlet fixed velocity, outlet reference pressure and suitable velocity outlet condition, lateral far-field slip, cylinder no-slip, front/back empty.
- Body-fitted mesh, one layer in z, refined around cylinder and wake. Initial target 10k–30k cells; assess quality and numerical sensitivity before increasing cost.
- Introduce small documented transverse perturbation to break exact numerical symmetry; no prescribed periodic forcing.
- Transient solver compatible with installed OpenFOAM, adaptive time step with max Courant target 0.5; verify discretization and force calculation in implementation.
- 120 s physical time, output every 0.2 s (600 post-initial frames). Estimate output size before full run; keep it local, use binary output if reader compatibility confirmed.
- At Re=100 expected St about 0.16–0.17; expected shedding frequency f=St U/D about 0.16–0.17 Hz (period about 6 s). The 120 s run is roughly 20 cycles if shedding develops promptly. Discard startup transient; require at least 8 settled cycles for frequency estimate or extend with authorization.

## Acceptance plan

1. Smoke run on coarse mesh: mesh OK, finite fields, solver reaches end, acceptable continuity and Courant values.
2. Full baseline: record lift/drag histories, estimate settled lift frequency, compare with reference St. Initial screening band 0.15–0.18; not a substitute for mesh/time-step/domain convergence. Report deviations, don't tune blindly.
3. Local ParaView: document exact clicks, show vorticity (curl of velocity; sign distinguishes opposite rotations) and velocity magnitude. Prefer a saved view preset or scripted local setup if supported, with manual fallback. Provide slow playback or frame stepping; no web viewer.
4. Record evidence and limitations; one mesh/time-step comparison if needed and within approved compute budget. No claim of actual results until observed.

## References

- Caelus validation: https://caelus-cml.readthedocs.io/en/latest/Validation/2_Incompressible_laminar.html (Re=100 experimental St about 0.16–0.17).
- Qu et al., Quantitative numerical analysis of flow past a circular cylinder at Reynolds number between 50 and 200: https://doi.org/10.1016/j.jfluidstructs.2013.02.007 (domain, grid and time-step sensitivity).

## Scope gate

Authorized 2026-12-05. Implemented baseline and smoke profile under cases/cylinder-wake. Execute smoke first; full run only after smoke succeeds. No actual solver result yet. No website, Domitra, remote simulations, or GPU dependency.
