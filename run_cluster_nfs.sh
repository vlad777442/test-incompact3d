#!/bin/bash
#
# Alternative: Run Incompact3D using --prefix to specify paths
# This approach works if files are only on node0 but nodes can access them
#

# Configuration
NPROCS=320              # Total processes (10 nodes × 32 cores = 320)
HOSTFILE=~/hosts
XCOMPACT3D=/users/vlad777/Incompact3d/build/bin/xcompact3d
INPUT_FILE=input_cluster.i3d
WORK_DIR=/users/vlad777/test_incompact3d

# MPI options
MCA_OPTS="--mca btl ^openib"
MAP_OPTS="--map-by core --bind-to core"

# Add path to ensure remote nodes can find the executable
# If /users/vlad777 is NFS mounted, this should work
PREFIX_OPTS="--prefix /usr"

cd $WORK_DIR

echo "========================================"
echo "Running Incompact3D on cluster"
echo "========================================"
echo "Nodes: 10 (node0-node9)"
echo "Total processes: $NPROCS"
echo "Input file: $INPUT_FILE"
echo "Working directory: $WORK_DIR"
echo "========================================"
echo ""
echo "Note: This assumes /users/vlad777 is accessible"
echo "      from all nodes (e.g., via NFS)"
echo ""

# Run with absolute paths
mpirun $MCA_OPTS \
       $PREFIX_OPTS \
       --hostfile $HOSTFILE \
       --wdir $WORK_DIR \
       $MAP_OPTS \
       -np $NPROCS \
       $XCOMPACT3D $INPUT_FILE

echo ""
echo "========================================"
echo "Simulation complete!"
echo "Output files in: $WORK_DIR"
echo "========================================"
