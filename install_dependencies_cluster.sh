#!/bin/bash
#
# Install required packages on all cluster nodes
#

HOSTFILE=~/hosts

echo "========================================"
echo "Installing packages on all nodes"
echo "========================================"

# Extract node names
NODES=$(grep -v "^#" $HOSTFILE | awk '{print $1}' | grep -v "^$")

for node in $NODES; do
    echo ""
    echo "Installing on $node..."
    ssh $node "sudo apt-get update && sudo apt-get install -y libzmq5 libblosc1 libhdf5-openmpi-103" &
done

# Wait for all installations to complete
wait

echo ""
echo "========================================"
echo "Installation complete on all nodes!"
echo "========================================"
