#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Setup AndCLI process started!"
echo

# Optionally pass a local account name from `ente account list`.
account_args=()
if [[ $# -gt 0 ]]; then
    account_args=(--account "$1")
fi

otps=$(ente auth export --plaintext --output - "${account_args[@]}")

read -r -s -p "Type the password for the vault: " password
echo

cd "$SCRIPT_DIR"
python -m venv .venv
source .venv/bin/activate
pip install pykeepass
python setup.py "$password" "$otps"

echo "completed!"
