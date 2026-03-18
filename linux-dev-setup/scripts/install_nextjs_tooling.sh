#!/usr/bin/env bash
set -euo pipefail

echo "Installing Next.js and frontend tooling..."
npm install -g \
	create-next-app \
	next \
	typescript \
	eslint \
	prettier \
	pnpm

echo "Next.js tooling installation complete."