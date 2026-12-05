# E02 — Fluid maze

Authorized 2026-12-05. A viscous fluid enters on the left, divides around two main paths and a connecting branch, then exits on the right. Some corridors are dead ends. Virtual dye enters continuously to make transport visible: 0 = undyed, 1 = fully dyed. Dye does not affect the momentum equations.

## Geometry

```text
 #####.#####.#####
 #####.#####.#####
 ###.....##....###
 ###.###.##.##.###
 ###.###....##.###
I......#######....O
 ###.#..#....#.###
 ###.##.#.##.#.###
 ###......##...###
 #####.###########
 #####.###########
```
Dots are fluid corridors, # is solid, I/O indicate inlet/outlet. Each tile is 0.1 m square. Extent 1.7 m × 1.1 m; thickness 0.01 m. 57 fluid tiles, 8208 hexahedral cells (12×12 per tile, one layer). The inlet and outlet each have area 0.001 m². Maze walls are impermeable and no-slip.

## Run

```sh
nix develop -c bash scripts/lab run fluid-maze smoke
```
Check the one-second test before running the full experiment:
```sh
nix develop -c bash scripts/lab run fluid-maze full
nix develop -c bash scripts/lab view fluid-maze
```

Full run: 120 physical seconds, 480 post-initial frames at 0.25 s intervals. CPU only. Estimated disk budget below 1 GiB, actual runtime/size unmeasured. No new dependencies.

## What to look at

- Click Apply on the left if green. In the toolbar directly beneath playback, click the dropdown showing p or Solid Color and select **dye**. Its colors show concentration of virtual dye (not speed or temperature). Use Rescale to Custom Range 0 to 1 for consistent colors across frames.
- Use the **+Z or -Z** camera orientation button (hover for tooltip) to see the maze flat from above. If needed zoom with the mouse wheel.
- In the top Time box, enter 0.25 and press Enter; click the green right-pointing triangle to play. Alternatively enter 10, 30, 60, 90, or 120 and inspect the saved snapshots.
- Switch the coloring dropdown to **U**, then the adjacent dropdown to **Magnitude** to see speed. Slow zones and dead ends should be visible.
- For rotation choose **vorticity**, then **Z** in the adjacent dropdown; signed values distinguish opposite rotation. Pressure p represents kinematic pressure (pressure divided by density).

## Physical and numerical model

Laminar incompressible pimpleFoam, U inlet 0.1 m/s, kinematic viscosity 1e-4 m²/s (Re=100 based on corridor width), initial fluid at rest, outlet p=0. Dye diffusivity 1e-5 m²/s, inlet dye=1, initial dye=0, zero normal dye gradient on walls. Euler/upwind scalar transport prioritizes boundedness and introduces numerical diffusion; not a sharp-front or chemically realistic tracer model. Momentum settings reused from passing E01. Adaptive step max Co target 0.5, max step 0.025 s. Nominal fluid volume 0.0057 m³ and inlet volume flow 0.0001 m³/s give 57 s nominal residence time, not a prediction of actual path transit time.

## Acceptance and limits

- Static geometry check: all 57 tiles connected from inlet, no corner-only contacts, every block face either shared by exactly two blocks or explicitly assigned a boundary patch. Actual OpenFOAM mesh check pending.
- Smoke must complete, write U/p/dye/vorticity, report maximum Courant <=0.6, and produce finite time-matched surface histories with inlet flux within 0.5% of nominal and inlet/outlet imbalance <=0.5%.
- Full run repeats checks; inspect dye extrema in dyeRange output (target [0,1] within 1e-6 tolerance) and verify visible split/rejoin and delayed filling of dead ends. Pressure loss recorded, not compared to a benchmark. No mesh-convergence claim; do not assert that the fluid solves a shortest-path problem.
- scalarTransport and surfaceFieldValue are new function objects in this lab; v2512 runtime behavior is unverified until smoke passes.

References: https://api.openfoam.com/2506/classFoam_1_1functionObjects_1_1scalarTransport.html and https://doc.openfoam.com/2312/tools/post-processing/function-objects/field/surfaceFieldValue/.
