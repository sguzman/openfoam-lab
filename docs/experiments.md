# Experiment registry

| Idea | What to observe | Validation target |
| --- | --- | --- |
| [Cylinder wake (E01 completed exploration)](proposals/E01-cylinder-wake.md) | Alternating vortices, drag, lift | Strouhal number versus Reynolds number and published benchmark |
| [Dam break (E03 parked before smoke test)](../cases/dam-break/README.md) | Water/air interface, splashing | Liquid volume conservation and front position |
| Venturi tube | Pressure drop and acceleration | Continuity and Bernoulli limits |
| Natural convection | Buoyancy and temperature fields | Nusselt number and energy balance |
| Mixing two inlet streams | Advection and diffusion | Scalar mass balance |
| [Flow through a maze (E02 completed exploration)](../cases/fluid-maze/README.md) | Recirculation, pressure losses | Flow conservation and mesh sensitivity |

Unnumbered entries are candidates, not authorized campaigns. Choose the next case with the user. Start with coarse meshes; increase resolution only when needed. Record geometry, mesh size, material properties, boundary conditions, solver, time step, expected behavior, and validation before declaring results physically meaningful.

References: [OpenCFD documentation](https://www.openfoam.com/documentation), [ParaView documentation](https://docs.paraview.org/).
