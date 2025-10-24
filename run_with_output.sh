#!/bin/bash
# Script to run Incompact3d with output for Q-criterion postprocessing

echo "Setting up test run with output enabled..."

# Modify input file to enable output every 10 steps
cp input.i3d input.i3d.bak
sed -i 's/ioutput = .*/ioutput = 10/' input.i3d
sed -i 's/ilast = .*/ilast = 50/' input.i3d

echo "Running simulation..."
mpirun -np 4 ~/Incompact3d/build/bin/xcompact3d

echo ""
echo "Simulation complete! Checking output files..."
ls -lh data/

echo ""
echo "To compute Q-criterion, activate the Python environment and run:"
echo "  source ~/py4x3d_env/bin/activate"
echo "  cd ~/test_incompact3d"
echo "  python3 compute_qcrit.py"
