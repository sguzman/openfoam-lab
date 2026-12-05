# OpenFOAM Lab

A local-first playground for computational fluid dynamics. OpenFOAM computes the physics; ParaView provides interactive desktop visualization. No website, custom renderer, or Domitra integration.

## Start here

From the repository root (Linux x86_64, Nix with flakes enabled):

```sh
nix develop -c bash scripts/lab doctor
nix develop -c bash scripts/lab run cavity
nix develop -c bash scripts/lab view cavity
```

The first invocation resolves Nix dependencies and may build or download substantial packages. Headless computation without ParaView or Gmsh: `nix develop .#headless -c bash scripts/lab run cavity`.

The cavity is a small 2D incompressible-flow smoke case, not a research campaign. Its immutable input is under `cases/cavity`; every execution gets a fresh local directory under `runs/cavity/`. Logs are streamed and saved. To view a specific run, pass its timestamp directory name after the case name. In ParaView, click Apply, select U (velocity), and press Play; use the p field for kinematic pressure.

`scripts/lab list` lists available cases (run with bash). No generated mesh, solver outputs, or logs belong in Git. Delete unwanted runs manually.

## Visualization on non-NixOS Linux

The Nix ParaView 6.0.1 build failed to initialize GLX/EGL on the EndeavourOS desktop, despite a successful solver run. The viewer now defaults to a process-local Nix Mesa/llvmpipe wrapper on non-NixOS (requires a working X11/XWayland display). The user verified successful launch and pressure-field rendering on the EndeavourOS desktop. It changes no system drivers and does not require rerunning simulations.

After pulling the patch, run `nix develop -c bash scripts/lab view cavity` to reopen the existing completed run. A first launch may fetch Mesa dependencies. On NixOS the default remains native rendering. Override with `nix develop -c env LAB_RENDERER=native bash scripts/lab view cavity` or `LAB_RENDERER=software` in the same position. A host-installed ParaView can also be used outside Nix with `bash scripts/lab view cavity`.

Reference: [Nixpkgs OpenGL notes](https://github.com/NixOS/nixpkgs/blob/master/doc/packages/opengl.section.md).

## Experiments — project parked

[E03 dam break](cases/dam-break/README.md): implemented, parked before local smoke test at user request. No action required. If resumed, use `nix develop -c bash scripts/lab run dam-break smoke` first; do not start full baseline until smoke passes.

[E02 fluid maze](cases/fluid-maze/README.md): completed exploration; smoke diagnostics passed, full diagnostics and dye bounds not reviewed.

[E01 cylinder wake](cases/cylinder-wake/README.md): completed exploration; strict period stability remains inconclusive, parked.

## Scope

- Reproducible local cases and small experiments.
- Explicit units, assumptions, parameters, and validation.
- CPU-first; no GPU work or large simulations without approval.
- No GitHub Pages, web viewer, Modelica integration, or automatic remote simulations.

See [project state](STATUS.md) and [experiment ideas](docs/experiments.md).

## Environment status

The committed lock selects nixpkgs revision c555305170f8bdcc9d420912c04cdf3d6d61d08c. User-provided logs verify OpenFOAM v2512, 400-cell mesh generation, checkMesh, all 100 time steps through 0.5 s, and final-field smoke checks. ParaView startup and pressure-field rendering verified by user screenshots with the software wrapper. Velocity magnitude rendering also verified by user screenshot. Visible playback verified for cylinder wake; hardware acceleration remains unverified. No mesh-convergence or scientific benchmark claim is made.
