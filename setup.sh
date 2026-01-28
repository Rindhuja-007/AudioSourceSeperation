#!/bin/bash

# Audio Source Separation - Setup Script
# This script automatically sets up the environment and installs dependencies

echo "🎵 Audio Source Separation - Setup Script"
echo "=========================================="

# Check Python version
echo "Checking Python version..."
python_version=$(python3 --version 2>&1 | awk '{print $2}')
echo "✓ Python $python_version found"

# Create virtual environment
if [ ! -d ".venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv .venv
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment already exists"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source .venv/bin/activate

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip setuptools wheel > /dev/null 2>&1

# Install requirements
echo "Installing dependencies from requirements.txt..."
pip install -r requirements.txt

# Create directories if they don't exist
echo "Creating directories..."
mkdir -p input
mkdir -p output

echo ""
echo "✅ Setup completed successfully!"
echo ""
echo "Next steps:"
echo "1. Place your audio file in the 'input/' directory"
echo "2. Run: python main.py"
echo "3. Check 'output/htdemucs/' for separated tracks"
echo ""
echo "For more information, see README.md"
