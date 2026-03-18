#!/usr/bin/env bash
set -euo pipefail

check_cmd() {
  local name="$1"
  local cmd="$2"
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] ${name}"
    return 0
  fi
  echo "[MISSING] ${name}"
  return 1
}

echo "Verifying Linux dev environment..."
echo

status=0

check_cmd "curl" curl || status=1
check_cmd "git" git || status=1
check_cmd "gh" gh || status=1
check_cmd "node" node || status=1
check_cmd "npm" npm || status=1
check_cmd "firebase" firebase || status=1
check_cmd "gcloud" gcloud || status=1
check_cmd "clasp" clasp || status=1
check_cmd "code" code || status=1

echo
echo "Version snapshot:"
command -v node >/dev/null 2>&1 && node -v
command -v npm >/dev/null 2>&1 && npm -v
command -v gh >/dev/null 2>&1 && gh --version | head -n 1
command -v firebase >/dev/null 2>&1 && firebase --version
command -v gcloud >/dev/null 2>&1 && gcloud --version | head -n 1
command -v clasp >/dev/null 2>&1 && clasp --version
command -v code >/dev/null 2>&1 && code --version | head -n 1

echo
if [[ "$status" -eq 0 ]]; then
  echo "Verification passed."
else
  echo "Verification failed. Install missing tools and re-run this script."
fi

exit "$status"