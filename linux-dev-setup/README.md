# Linux Development Environment Setup

One-command Linux bootstrap for Next.js, Firebase, Google Apps Script, GitHub Copilot, VS Code extensions, and MCP server configuration.

## One Copy/Paste Script (Steps 1-8, Then Clone + Continue)

Update `REPO_URL` first, then run this in a fresh Debian/Ubuntu terminal.

```bash
set -euo pipefail

REPO_URL="https://github.com/nomnompewpew/LinuxDev/linux-dev-setup.git"
REPO_DIR="$HOME/Projects/linux-dev-setup"

if ! command -v apt >/dev/null 2>&1; then
   echo "This bootstrap currently supports Debian/Ubuntu (apt)."
   exit 1
fi

echo "Step 1/8: Install curl"
sudo apt update
sudo apt install -y curl

echo "Step 2/8: Install nvm + Node 24"
if [ ! -d "$HOME/.nvm" ]; then
   curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash
fi
export NVM_DIR="$HOME/.nvm"
. "$NVM_DIR/nvm.sh"
nvm install 24
nvm alias default 24
nvm use 24

echo "Step 3/8: Install Copilot CLI"
npm install -g @github/copilot

echo "Step 4/8: Install GitHub CLI (+ git)"
sudo apt install -y git
if ! command -v gh >/dev/null 2>&1; then
   (type -p wget >/dev/null || sudo apt install -y wget) \
      && sudo mkdir -p -m 755 /etc/apt/keyrings \
      && out=$(mktemp) && wget -nv -O"$out" https://cli.github.com/packages/githubcli-archive-keyring.gpg \
      && cat "$out" | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null \
      && sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
      && sudo mkdir -p -m 755 /etc/apt/sources.list.d \
      && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
         | sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null
   sudo apt update
   sudo apt install -y gh
fi

echo "Step 5/8: Install Google Cloud CLI"
if ! command -v gcloud >/dev/null 2>&1; then
   curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg \
      | sudo gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg
   echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" \
      | sudo tee /etc/apt/sources.list.d/google-cloud-sdk.list >/dev/null
   sudo apt update
   sudo apt install -y google-cloud-cli
fi

echo "Step 6/8: Install Firebase CLI"
npm install -g firebase-tools

echo "Step 7/8: Install VS Code"
if ! command -v code >/dev/null 2>&1; then
   sudo apt install -y wget gpg
   wget -qO- https://packages.microsoft.com/keys/microsoft.asc \
      | gpg --dearmor > microsoft.gpg
   sudo install -D -o root -g root -m 644 microsoft.gpg /etc/apt/keyrings/microsoft.gpg
   rm -f microsoft.gpg
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/microsoft.gpg] https://packages.microsoft.com/repos/code stable main" \
      | sudo tee /etc/apt/sources.list.d/vscode.list >/dev/null
   sudo apt update
   sudo apt install -y code
fi

echo "Step 8/8: Create Projects folder"
mkdir -p "$HOME/Projects"

echo "Clone repo + continue setup"
if [ ! -d "$REPO_DIR/.git" ]; then
   git clone "$REPO_URL" "$REPO_DIR"
fi

cd "$REPO_DIR"
bash scripts/setup.sh

echo "Done. Next commands:"
echo "  gh auth login"
echo "  gcloud init"
echo "  firebase login"
```

## What `scripts/setup.sh` Does

1. Installs/upgrades required apt packages.
2. Installs Next.js tooling.
3. Installs Firebase tooling.
4. Installs Google Apps tooling.
5. Installs recommended VS Code extensions.
6. Prepares local MCP config.

## Project Structure

```text
linux-dev-setup
├── scripts/
├── config/
│   ├── mcp/
│   ├── shell/
│   └── vscode/
├── .env.example
├── .gitignore
└── README.md
```

## Post-Install

```bash
gh auth login
gcloud init
firebase login
```

Validate your machine state:

```bash
bash scripts/verify_setup.sh
```

Optional:

```bash
source config/shell/aliases.sh
```
