#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_FILE="${ROOT_DIR}/config/mcp/servers.json"
LOCAL_FILE="${ROOT_DIR}/config/mcp/servers.local.json"

if [[ ! -f "${SOURCE_FILE}" ]]; then
    echo "Missing MCP config template: ${SOURCE_FILE}"
    exit 1
fi

if [[ -f "${LOCAL_FILE}" ]]; then
    echo "MCP local config already exists: ${LOCAL_FILE}"
else
    cp "${SOURCE_FILE}" "${LOCAL_FILE}"
    echo "Created MCP local config: ${LOCAL_FILE}"
fi

echo "MCP server setup complete. Populate required tokens in ${LOCAL_FILE} or your shell env."