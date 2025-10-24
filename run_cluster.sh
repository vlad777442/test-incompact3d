#!/bin/bash
#
# Script to run Incompact3D on 10-node cluster
#

# Configuration
NPROCS=40               # Total processes (10 nodes × 4 cores = 40 for testing)
HOSTFILE=~/hosts
XCOMPACT3D=/users/vlad777/Incompact3d/build/bin/xcompact3d
INPUT_FILE=input.i3d
WORK_DIR=/users/vlad777/test_incompact3d

# MPI options
MCA_OPTS="--mca btl ^openib"                    # Avoid OpenIB warnings
MAP_OPTS="--map-by node"                        # Map processes by node
REPORT_OPTS="--display-map --report-bindings"   # Show process placement (optional)

# Set library path for all nodes
export LD_LIBRARY_PATH=/users/vlad777/xcompact3d-install/lib:$LD_LIBRARY_PATH
LIB_OPTS="-x LD_LIBRARY_PATH"                   # Export library path to remote nodes

# Go to working directory
cd $WORK_DIR

echo "========================================"
echo "Running Incompact3D on cluster"
echo "========================================"
echo "Nodes: 10 (node0-node9)"
echo "Total processes: $NPROCS"
echo "Input file: $INPUT_FILE"
echo "Working directory: $WORK_DIR"
echo "========================================"

# Run the simulation
mpirun $MCA_OPTS \
       --hostfile $HOSTFILE \
       $MAP_OPTS \
       $LIB_OPTS \
       -np $NPROCS \
       $XCOMPACT3D $INPUT_FILE

echo "========================================"
echo "Simulation complete!"
echo "========================================"
