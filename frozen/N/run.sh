#!/bin/bash
#PBS -N  frozen-TiBr2-N
#PBS -e  job.err
#PBS -o  job.o
#PBS -q  workq 
#PBS -l nodes=salpeter-01:ppn=16

module load vasp-6.4.2

ulimit -s unlimited

export OMP_NUM_THREADS=1
export I_MPI_FABRICS=shm
#export I_MPI_HYDRA_TOPOLIB=ipl

cd $PBS_O_WORKDIR

mpirun -hostfile $PBS_NODEFILE -np $NCPUS vasp_std > log6.out

#mpirun -np $NCPUS vasp_std > log6.out





