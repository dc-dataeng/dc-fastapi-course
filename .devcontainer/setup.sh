
#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo " Setting up FastAPI development env"
echo "======================================"

# Check that the project dependencies exist
if [[ ! -f requirements.txt ]]; then
    echo "ERROR: requirements.txt not found!"
    exit 1
fi

# Identify the Python installation in the container
PYTHON=$(command -v python)

echo "Using Python: $PYTHON"
python --version

# Remove any existing virtual environment.
# The workspace persists across container rebuilds,
# so the old environment may contain stale references.
echo "Removing any existing virtual environment..."

rm -rf .venv

# Create a completely fresh virtual environment
echo "Creating Python virtual environment..."

"$PYTHON" -m venv .venv

# Upgrade pip inside the virtual environment
echo "Upgrading pip..."

.venv/bin/python -m pip install --upgrade pip

# Install project dependencies
echo "Installing project dependencies..."

.venv/bin/python -m pip install -r requirements.txt

# Verify the environment
echo "Verifying Python environment..."

.venv/bin/python -c "
import sys
print('Python executable:', sys.executable)
print('Python version:', sys.version)
print('Virtual environment:', sys.prefix)
"

echo "======================================"
echo " Development environment ready!"
echo "======================================"
