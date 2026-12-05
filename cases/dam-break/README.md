# E03 — Dam break with obstacle

Authorized 2026-12-05. A column of water initially at rest is released into air, falls under gravity, strikes a fixed rectangular obstacle, and moves toward the right wall. No prescribed wave trajectory. This is a side-view 2D free-surface demonstration, not a calibrated engineering prediction.

## Geometry and physics

- Tank 0.60 m long × 0.60 m tall, modeled span 0.01 m. Water initially fills x=0..0.15 m, y=0..0.30 m. Obstacle x=0.30..0.35 m, y=0..0.075 m; solid region excluded from mesh. Top is open to atmosphere, other walls no-slip; front/back empty.
- 5 mm square cells, 14250 hexahedra, five conforming blocks. Initial water volume 0.00045 m³ (0.45 L per modeled span), fluid domain volume 0.0035625 m³, initial water fraction 0.1263157895.
- interFoam solves incompressible water and air using volume-of-fluid (VOF). Each cell stores water fraction alpha.water: 0 air, 1 water, intermediate values interface. Gravity -9.81 m/s² in y; densities 998.2 and 1.2 kg/m³, kinematic viscosities 1e-6 and 1.5e-5 m²/s, surface tension 0.072 N/m.
- Laminar model, 2D, no explicit turbulence or resolved droplets below cell size. Initial column geometry is idealized; no moving gate. No contact-angle calibration. Fixed open top may let water escape, in which case volume-loss screen reports failure rather than assuming perfect conservation.
- Euler time stepping, MULES phase limiting, adjustable dt, max Co target 0.35, interface target 0.25. Full 2 s physical time, 200 post-initial saved frames; smoke 0.05 s, five frames. CPU-only, no new dependencies. Runtime and disk use unknown.
- Reference: https://www.openfoam.com/documentation/tutorial-guide/4-multiphase-flow/4.1-breaking-of-a-dam . This is our own geometry/configuration, informed by the OpenCFD interFoam tutorial. v2512 execution unverified.

## Run locally

```sh
nix develop -c bash scripts/lab run dam-break smoke
```

After smoke passes:
```sh
nix develop -c bash scripts/lab run dam-break full
nix develop -c bash scripts/lab view dam-break
```

Runner builds/checks mesh, then calls setFields to initialize alpha.water on the mesh before interFoam. It never edits tracked inputs.

## See just the water (ParaView)

1. Click case.foam in the left Pipeline Browser. In Properties ensure alpha.water is checked under Cell Arrays; uncheck Skip Zero Time if you want the exact initial column. Click green Apply.
2. In the toolbar row below playback, choose alpha.water in the dropdown displaying p/p_rgh or Solid Color, to see water and air fractions.
3. To isolate water: select case.foam in the left Pipeline Browser. Press Ctrl+Space (quick-launch search), type Threshold, select Threshold, press Enter. In its Properties choose alpha.water, set lower threshold 0.5 and upper threshold 1 (or 1.0001), then Apply. If the original colored rectangle remains, click the eye next to case.foam in Pipeline Browser to hide it. Threshold displays mostly-water cells; it approximates the interface rather than interpolating it.
4. Choose Solid Color in the coloring dropdown for the selected Threshold. The water body is now separate from air. Camera: click +Z/-Z view button (hover for tooltip) for side view. Use Reset Camera if needed.
5. Top Time box: type 0.01, press Enter; press green Play. Or step to 0.2, 0.4, 0.8, 1.5 seconds. This is playback of saved fields, not a live solver.
6. Optional smoother interface: use Cell Data to Point Data on original case and Contour at alpha.water=0.5. In 2D this yields an interface line; Threshold is the simpler filled-water view.

## Acceptance

Mesh OK, initialization succeeded, full solver End, final U/p_rgh/alpha.water fields exist. Log screening compares water fraction with analytic initial volume across all reported steps (<=1% relative drift), phase fraction within [-1e-4,1+1e-4], max Co <=0.6 and max interface Co <=0.5. Requires phase/Courant log records; missing or unknown log formatting fails explicitly. These are screening criteria, not proof of mesh convergence. Verify that water falls, strikes obstacle, and moves downstream visually. No full run until smoke passes. No higher resolution or 3D without user choice.
