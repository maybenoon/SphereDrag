#!/bin/bash
#SBATCH -J ML1R3                  # Job name
#SBATCH -N 1                      # Number of nodes
#SBATCH -n 8                      # Number of MPI ranks (cores)
#SBATCH -t 100:00:00               # Walltime (hh:mm:ss)
#SBATCH -p batch                  # Partition/queue
#SBATCH -o log.%x.%j.out          # Stdout log
#SBATCH -e log.%x.%j.err          # Stderr log

# --- Move to case directory ---
cd $SLURM_SUBMIT_DIR

# --- Creates Mesh ---

of7 blockMesh > blockMesh.log

of7 snappyHexMesh -overwrite > snappyHexMesh.log

of7 renumberMesh -noFields -overwrite > renumberMesh.log

of7 checkMesh > checkMesh.log

of7 setFields > log.setFields

# --- Run olaFlow in parallel ---
of7 decomposePar -force > decomposePar.log

of7 mpirun -np 8 olaFlow -parallel > olaFlow.log

of7 reconstructPar > reconstructPar.log

# Optional: clean up processor folders to save space
# rm -rf processor*
