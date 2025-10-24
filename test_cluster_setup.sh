#!/bin/bash
#
# Quick test to verify cluster setup before running Incompact3D
#

HOSTFILE=~/hosts
XCOMPACT3D=/users/vlad777/Incompact3d/build/bin/xcompact3d
WORK_DIR=/users/vlad777/test_incompact3d

echo "========================================"
echo "Cluster Setup Verification"
echo "========================================"

echo ""
echo "1. Testing hostname on each node (1 process per node):"
mpirun --mca btl ^openib --hostfile $HOSTFILE --map-by ppr:1:node -np 10 hostname

echo ""
echo "2. Checking if executable exists on all nodes:"
mpirun --mca btl ^openib --hostfile $HOSTFILE --map-by ppr:1:node -np 10 \
       bash -c "if [ -x $XCOMPACT3D ]; then echo \$(hostname): OK; else echo \$(hostname): MISSING; fi"

echo ""
echo "3. Checking if working directory is accessible:"
mpirun --mca btl ^openib --hostfile $HOSTFILE --map-by ppr:1:node -np 10 \
       bash -c "if [ -d $WORK_DIR ]; then echo \$(hostname): OK; else echo \$(hostname): NOT ACCESSIBLE; fi"

echo ""
echo "4. Testing MPI communication (4 processes per node):"
mpirun --mca btl ^openib --hostfile $HOSTFILE --map-by ppr:4:node -np 40 \
       bash -c 'echo "Rank $OMPI_COMM_WORLD_RANK on $(hostname)"' | head -20

echo ""
echo "========================================"
echo "Setup verification complete!"
echo "========================================"
