#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EXTENSIONS_FILE="${ROOT_DIR}/config/vscode/extensions.json"

if ! command -v code >/dev/null 2>&1; then
    echo "VS Code CLI ('code') not available. Skipping extension install."
    exit 0
fi

if [[ ! -f "${EXTENSIONS_FILE}" ]]; then
    echo "Missing extensions file: ${EXTENSIONS_FILE}"
    exit 1
fi

echo "Installing VS Code extensions..."
while IFS= read -r extension; do
    [[ -z "${extension}" ]] && continue
    code --install-extension "${extension}" --force
done < <(jq -r '.recommendations[]' "${EXTENSIONS_FILE}")

echo "VS Code extensions installed."