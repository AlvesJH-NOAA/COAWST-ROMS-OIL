#!/bin/bash
#SBATCH --job-name=coawst_hercules
#SBATCH --partition=hercules
#SBATCH --account=YOUR_ACCOUNT_HERE
#SBATCH --ntasks=80
#SBATCH --nodes=1
#SBATCH --time=01:00:00
#SBATCH --output=coawst_%j.out
#SBATCH --error=coawst_%j.err

# Load the same modules used during compilation
module purge
module load intel
module load openmpi
module load netcdf-c
module load netcdf-fortran

# Setup unified NetCDF directory (ensure this matches what was used in build_hercules.bash)
export MY_ROOT_DIR=$(pwd)
export NETCDF_LOCAL_DIR=${MY_ROOT_DIR}/netcdf_hercules

# Update library paths
export LD_LIBRARY_PATH=${NETCDF_LOCAL_DIR}/lib:${LD_LIBRARY_PATH}

# Increase stack size - recommended for Hercules
ulimit -s unlimited

# Optional: define MPI buffer size for Intel MPI if used (though we set openmpi)
# export I_MPI_SHM_HEAP_VSIZE=8192

# Run the executable
# The name of the binary (coawstM, coawstS, etc.) depends on your build options
srun ./coawstM
