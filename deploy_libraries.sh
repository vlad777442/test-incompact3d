#!/bin/bash
#
# Deploy ADIOS2 and other shared libraries to all cluster nodes
#

HOSTFILE=~/hosts
LIB_SOURCE=/users/vlad777/xcompact3d-install/lib
DEST_BASE=/users/vlad777

echo "========================================"
echo "Deploying shared libraries to cluster"
echo "========================================"

# Extract node names
NODES=$(grep -v "^#" $HOSTFILE | awk '{print $1}' | grep -v "^$")

for node in $NODES; do
    if [ "$node" = "node0" ]; then
        echo "Skipping node0 (local node)"
        continue
    fi
    
    echo ""
    echo "Deploying libraries to $node..."
    
    # Create lib directory
    ssh $node "mkdir -p $DEST_BASE/xcompact3d-install/lib"
    
    # Copy all libraries
    echo "  - Copying shared libraries..."
    scp -r $LIB_SOURCE/* $node:$DEST_BASE/xcompact3d-install/lib/
    
    echo "  ✓ $node complete"
done

echo ""
echo "========================================"
echo "Library deployment complete!"
echo "========================================"
