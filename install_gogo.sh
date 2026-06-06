#!/usr/bin/env bash

set -euo pipefail

echo "[+] Checking Go..."
go version

echo "[+] Cloning gogo..."
rm -rf /opt/gogo
git clone --recurse-submodules https://github.com/chainreactors/gogo.git /opt/gogo

cd /opt/gogo/v2

echo "[+] Generating templates..."
go generate

echo "[+] Building..."
go build .

echo "[+] Installing..."
install -m 755 gogo /usr/local/bin/gogo

echo "[+] Verifying installation..."
which gogo
gogo -h || true

echo "[+] Done."
