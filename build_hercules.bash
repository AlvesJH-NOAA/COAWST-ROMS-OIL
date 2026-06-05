#!/bin/bash
#::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
# MSU Hercules HPC Build Script for COAWST/ROMS-OIL                    :::
#::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

# Set the application name (this should match a .h file in your Project directory)
export   COAWST_APPLICATION=INLET_TEST
export   ROMS_APPLICATION=${COAWST_APPLICATION}

# Set the root directory of the COAWST source code
export   MY_ROOT_DIR=$(pwd)
export   MY_PROJECT_DIR=${MY_ROOT_DIR}
export   MY_ROMS_SRC=${MY_ROOT_DIR}/

# Load necessary modules for Hercules
# Note: Module names might vary slightly depending on the current Spack stack
# Use 'module avail' to check available versions
module purge
module load intel
module load openmpi
module load netcdf-c
module load netcdf-fortran

# Workaround for separate NetCDF-C and NetCDF-Fortran on Hercules
# Create a unified NetCDF directory using symbolic links
if [ -z "$NETCDF_C_ROOT" ] || [ -z "$NETCDF_FORTRAN_ROOT" ]; then
    echo "Error: NETCDF_C_ROOT or NETCDF_FORTRAN_ROOT not set. Check loaded modules."
    exit 1
fi
export NETCDF_LOCAL_DIR=${MY_ROOT_DIR}/netcdf_hercules
mkdir -p ${NETCDF_LOCAL_DIR}
cp -rs ${NETCDF_C_ROOT}/* ${NETCDF_LOCAL_DIR}/ 2>/dev/null
cp -rs ${NETCDF_FORTRAN_ROOT}/* ${NETCDF_LOCAL_DIR}/ 2>/dev/null

# Set NetCDF environment variables for ROMS/COAWST build system
export NETCDF_CONFIG=${NETCDF_LOCAL_DIR}/bin/nc-config
export NF_CONFIG=${NETCDF_LOCAL_DIR}/bin/nf-config
export NETCDF_INCDIR=${NETCDF_LOCAL_DIR}/include
export NETCDF_LIBDIR=${NETCDF_LOCAL_DIR}/lib

# Compiler selections
export USE_MPI=on
export USE_MPIF90=on
export which_MPI=openmpi
export FORT=ifort

# Application Header and Analytical Directories
export MY_HEADER_DIR=${MY_PROJECT_DIR}/Projects/Inlet_test/Coupled
export MY_ANALYTICAL_DIR=${MY_PROJECT_DIR}/Projects/Inlet_test/Coupled

# Other settings
export USE_NETCDF4=on
export BINDIR=${MY_ROOT_DIR}
export SCRATCH_DIR=${MY_ROOT_DIR}/Build

# Clean previous build if requested
clean=1
if [ "$1" == "-noclean" ]; then
  clean=0
fi

if [ $clean -eq 1 ]; then
  make clean
fi

# Compile
# Adjust -j to use multiple cores for faster compilation
make -j 8
