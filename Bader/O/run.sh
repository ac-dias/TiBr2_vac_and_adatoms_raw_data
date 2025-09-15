#!/bin/bash
#PBS -N  Bader-TiBr2O-t
#PBS -e  job.err
#PBS -o  job.o
#PBS -q  workq 
#PBS -l nodes=salpeter-06:ppn=32

module load vasp-6.4.2

ulimit -s unlimited

export OMP_NUM_THREADS=1
export I_MPI_FABRICS=shm
export I_MPI_HYDRA_TOPOLIB=ipl

cd $PBS_O_WORKDIR

mpirun -hostfile $PBS_NODEFILE -np $NCPUS vasp_std > log6.out

#mpirun -np $NCPUS vasp_std > log6.out





