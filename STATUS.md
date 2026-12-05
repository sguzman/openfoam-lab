# Project state

- 2026-12-05: Bootstrap initiated; repository scope is local CFD experimentation only.
- Added Nix environments, runner, and a self-contained lid-driven cavity smoke case.
- Pending: resolve/commit flake.lock, verify installed executables, run cavity, inspect mesh and numerical output, and test ParaView locally.
- User will propose the first substantive experiment. No research campaign has been authorized; see docs/experiments.md for optional ideas.
- The cavity is infrastructure verification only. Do not spend time expanding its physics unless asked.
- Do not add a web viewer, site, Domitra integration, or heavy dependencies beyond those needed for local CFD.
- Keep generated data local in runs/. Report actual evidence and limitations; distinguish numerical smoke checks from scientific validation.
