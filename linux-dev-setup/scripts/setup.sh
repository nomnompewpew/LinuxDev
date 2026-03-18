#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v apt >/dev/null 2>&1; then
	echo "This script currently supports Debian/Ubuntu (apt)."
	exit 1
fi

echo "Installing core packages..."
sudo apt update
sudo apt install -y \
	ca-certificates \
	curl \
	git \
	jq \
	unzip \
	wget \
	xz-utils

if [[ ! -s "${HOME}/.nvm/nvm.sh" ]]; then
	echo "nvm not found; install nvm first using the README bootstrap script."
	exit 1
fi

# Load nvm in non-interactive script sessions.
export NVM_DIR="${HOME}/.nvm"
source "${NVM_DIR}/nvm.sh"
nvm use 24 >/dev/null 2>&1 || nvm install 24

echo "Running tooling installers..."
bash "${ROOT_DIR}/scripts/install_nextjs_tooling.sh"
bash "${ROOT_DIR}/scripts/install_firebase_tooling.sh"
bash "${ROOT_DIR}/scripts/install_google_apps_tooling.sh"
bash "${ROOT_DIR}/scripts/install_vscode_extensions.sh"
bash "${ROOT_DIR}/scripts/setup_mcp_servers.sh"

echo "Linux dev environment repo setup complete."