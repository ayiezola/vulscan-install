#!/bin/bash
set -e

# === CONFIG ===
REPO_URL="https://github.com/scipag/vulscan.git"
TMP_DIR="/tmp/vulscan"

echo "[*] Vulscan Installer & Updater"
echo "================================"

# --- Root check ---
if [[ $EUID -ne 0 ]]; then
  echo "[!] Please run as root: sudo $0"
  exit 1
fi

# --- Check dependencies ---
for cmd in git nmap; do
  if ! command -v $cmd &>/dev/null; then
    echo "[!] Missing dependency: $cmd"
    exit 1
  fi
done

# --- Detect Nmap script directory ---
NMAP_SCRIPT_DIR=$(nmap --datadir 2>/dev/null)/scripts

if [[ ! -d "$NMAP_SCRIPT_DIR" ]]; then
  echo "[!] Nmap script directory not found"
  exit 1
fi

echo "[*] Nmap script directory: $NMAP_SCRIPT_DIR"

# --- Clone or update repo ---
if [[ -d "$NMAP_SCRIPT_DIR/vulscan/.git" ]]; then
  echo "[*] Vulscan already installed, updating..."
  cd "$NMAP_SCRIPT_DIR/vulscan"
  git pull
else
  echo "[*] Fresh installation..."
  rm -rf "$TMP_DIR"
  git clone "$REPO_URL" "$TMP_DIR"
  cp -r "$TMP_DIR/vulscan" "$NMAP_SCRIPT_DIR/"
fi

# --- Update Vulscan databases ---
echo "[*] Updating Vulscan vulnerability databases..."
cd "$NMAP_SCRIPT_DIR/vulscan"
chmod +x update.sh
./update.sh

# --- Update Nmap script DB ---
echo "[*] Updating Nmap script database..."
nmap --script-updatedb

echo
echo "[✓] Vulscan installation/update completed successfully!"
echo "[✓] Example usage:"
echo "    nmap -sV --script vulscan <target>"
