# Project state

- 2026-12-05: Bootstrap initiated; repository scope is local CFD experimentation only.
- Added Nix environments, runner, and a self-contained lid-driven cavity smoke case.
- User pushed flake.lock; verified in repository (nixpkgs c555305170f8bdcc9d420912c04cdf3d6d61d08c).
- User logs: OpenFOAM v2512 installed; blockMesh created 400 hexahedra; checkMesh reported Mesh OK; icoFoam reached 0.5 s, final U/p smoke check passed and run was marked completed. Final maximum Courant number 0.85213395; solver reported 0.03 s execution time. Not a scientific benchmark.
- ParaView 6.0.1 crashed during GLX/EGL initialization on non-NixOS host. Added process-local Nix Mesa/llvmpipe viewer wrapper (auto on non-NixOS, native override), preserving flake.lock. Verified 2026-12-05 by user launch log and screenshots: ParaView opened the existing case and rendered the pressure field at t=0.1 s. Software viewer fix passes local display smoke test. Subsequent user screenshot confirms U Magnitude rendering; playback was not visibly distinguishable to the user (five saved frames). Bootstrap complete; await user-selected first experiment.
- Modernized blockMesh scale keyword, without changing geometry. This small change has not been rerun.
- User will propose the first substantive experiment. No research campaign has been authorized. Proposed first experiment: docs/proposals/E01-cylinder-wake.md. Await user choice; no case implementation or compute started.
- The cavity is infrastructure verification only. Do not spend time expanding its physics unless asked.
- Do not add a web viewer, site, Domitra integration, or heavy dependencies beyond those needed for local CFD.
- Keep generated data local in runs/. Report actual evidence and limitations; distinguish numerical smoke checks from scientific validation.
