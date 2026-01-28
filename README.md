This folder is a case file to run a simulation of a sphere interrupting the flow of a steady stream through Openfoam and Olaflow.
This is a laminar version of the problem.
The solver is olaFlow, a custom solver made to specialize in multiphase air-water problems
Bounding box is from (0,-0.5,0) to (0.12,0.5,0.15) and the free surface is at z=0.1
The free surface can be adjusted in setFields and the flow velocity must be adjusted by changing the outlet velocity in 0/U, the wave generation velocity in waveDict, and volVectorFieldValue U in setFields
The mesh size is (56 20 70) and should be adjusted as the scale in either direction is adjusted
The case can be ran by doing the command cp -r 0.org 0 followed by sbatch all.slurm
The run time for this case is around 48 hours and increases as domain length (x) is increased
