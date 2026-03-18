#!/usr/bin/env bash
set -euo pipefail

echo "Installing Google Apps tooling..."

if command -v gcloud >/dev/null 2>&1; then
    echo "Google Cloud CLI detected."
else
    echo "Google Cloud CLI is not installed yet. Install it via the README bootstrap script."
fi

npm install -g @google/clasp @google/gemini-cli

echo "Google Apps tooling installation complete."