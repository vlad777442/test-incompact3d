#!/bin/bash
#
# Copy Incompact3D executable and working directory to all cluster nodes
#

HOSTFILE=~/hosts
SOURCE_EXEC=/users/vlad777/Incompact3d/build/bin/xcompact3d
SOURCE_DIR=/users/vlad777/test_incompact3d
DEST_BASE=/users/vlad777

echo "========================================"
echo "Deploying Incompact3D to cluster nodes"
echo "========================================"

# Extract node names from hostfile
NODES=$(grep -v "^#" $HOSTFILE | awk '{print $1}' | grep -v "^$")

for node in $NODES; do
    if [ "$node" = "node0" ]; then
        echo "Skipping node0 (local node)"
        continue
    fi
    
    echo ""
    echo "Deploying to $node..."
    
    # Create directories
    echo "  - Creating directory structure..."
    ssh $node "mkdir -p $DEST_BASE/Incompact3d/build/bin"
    ssh $node "mkdir -p $DEST_BASE/test_incompact3d"
    
    # Copy executable
    echo "  - Copying executable..."
    scp $SOURCE_EXEC $node:$DEST_BASE/Incompact3d/build/bin/
    
    # Copy input files and configuration
    echo "  - Copying input files..."
    scp $SOURCE_DIR/*.i3d $node:$DEST_BASE/test_incompact3d/
    scp $SOURCE_DIR/*.xml $node:$DEST_BASE/test_incompact3d/
    scp $SOURCE_DIR/*.sh $node:$DEST_BASE/test_incompact3d/ 2>/dev/null
    
    echo "  ✓ $node complete"
done

echo ""
echo "========================================"
echo "Deployment complete!"
echo "Run ./test_cluster_setup.sh to verify"
echo "========================================"
