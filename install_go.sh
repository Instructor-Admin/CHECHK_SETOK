#!/usr/bin/env bash

set -e

GO_VERSION="1.24.4"

echo "[+] Installing dependencies..."
apt update
apt install -y wget tar

echo "[+] Downloading Go ${GO_VERSION}..."
cd /tmp
wget -O go.tar.gz https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz

echo "[+] Removing old Go..."
rm -rf /usr/local/go

echo "[+] Installing Go..."
tar -C /usr/local -xzf go.tar.gz

echo "[+] Configuring PATH..."
cat >/etc/profile.d/go.sh <<'EOF'
export PATH=/usr/local/go/bin:$HOME/go/bin:$PATH
EOF

chmod +x /etc/profile.d/go.sh

export PATH=/usr/local/go/bin:$HOME/go/bin:$PATH

echo "[+] Installed:"
go version

echo
echo "Run:"
echo "source /etc/profile.d/go.sh"
source /etc/profile.d/go.sh
