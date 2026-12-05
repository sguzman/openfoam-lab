# Lid-driven cavity

Smoke-test case for OpenCFD's icoFoam solver. Square cavity, side 0.1 m, 20 x 20 x 1 cells, empty front/back. The lid moves at 1 m/s; all other walls are stationary. Kinematic viscosity 0.01 m²/s gives Re = 10. Pressure is kinematic (m²/s²). Time step 0.005 s; end time 0.5 s. This deliberately inexpensive test is not a mesh-converged benchmark.

Validation checks mesh quality, solver termination, and final U/p output. Later quantitative benchmark comparisons must be performed separately.
