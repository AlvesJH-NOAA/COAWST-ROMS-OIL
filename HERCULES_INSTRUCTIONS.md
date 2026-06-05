# Building and Running COAWST on MSU Hercules HPC

This guide provides instructions for building and running the COAWST (ROMS-OIL) model on the MSU Hercules HPC environment.

## Prerequisites

1.  **MSU Account:** Ensure you have an active MSU HPC account and Duo MFA set up.
2.  **Hercules Access:** You should be able to SSH into `hercules-login.hpc.msstate.edu`.

## Build Instructions

1.  **Clone or Copy Source:** Navigate to your project directory on Hercules (preferably in `/work/noaa/<project_name>/`).
2.  **Configure Application:** Edit `build_hercules.bash` to set your specific `COAWST_APPLICATION` and directory paths if different from the default.
3.  **Run Build Script:**
    ```bash
    chmod +x build_hercules.bash
    ./build_hercules.bash
    ```
    *This script will:*
    - Load the necessary `intel`, `openmpi`, and `netcdf` modules.
    - Create a unified NetCDF directory (`netcdf_hercules`) to workaround separate C and Fortran installs.
    - Compile the code using 8 cores.

4.  **Verification:** Upon successful compilation, you should see the executable (e.g., `coawstM`) in the current directory.

## Running the Model

1.  **Prepare Slurm Script:** Edit `run_hercules.slurm` and update the `#SBATCH --account` directive with your Hercules project account.
2.  **Adjust Resources:** Modify `#SBATCH --ntasks` and `#SBATCH --nodes` as needed for your application. Hercules compute nodes have 80 cores each.
3.  **Submit Job:**
    ```bash
    sbatch run_hercules.slurm
    ```

## Troubleshooting on Hercules

-   **Stack Size:** Hercules has a default stack size limit. `run_hercules.slurm` includes `ulimit -s unlimited` to prevent segmentation faults.
-   **Modules:** If `module load` fails, check `module avail` for the latest version names of `intel`, `openmpi`, and `netcdf`.
-   **NetCDF:** If the build system cannot find NetCDF, ensure `NETCDF_C_ROOT` and `NETCDF_FORTRAN_ROOT` are set after loading the modules. The build script uses these to create a unified symlinked directory.

For more information, refer to the [MSU-HPC User Guide](https://docs.rdhpcs.noaa.gov/systems/MSU-HPC_user_guide.html).
