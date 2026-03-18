#!/usr/bin/env bash
set -euo pipefail

echo "Installing Firebase tooling..."
npm install -g firebase-tools

if command -v java >/dev/null 2>&1; then
	echo "Java found; Firebase emulators are ready."
else
	echo "Java is not installed. Install Java if you plan to run Firebase emulators locally."
fi

echo "Firebase tooling installation complete."