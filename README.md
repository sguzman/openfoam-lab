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

## Scope

- Reproducible local cases and small experiments.
- Explicit units, assumptions, parameters, and validation.
- CPU-first; no GPU work or large simulations without approval.
- No GitHub Pages, web viewer, Modelica integration, or automatic remote simulations.

See [project state](STATUS.md) and [experiment ideas](docs/experiments.md).

## Environment status

OpenCFD OpenFOAM is selected via nixpkgs unstable because the package is not available on the older stable channel. The first Nix execution generates a lock file; commit it once resolved and verified. Runtime and GUI verification are pending. The lab does not claim a successful simulation until the solver and checks have actually completed.
