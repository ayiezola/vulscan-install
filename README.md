# Vulscan Installer & Updater for Nmap

A simple, idempotent Bash script to **install or update Vulscan** for Nmap, including vulnerability databases.

## ✨ Features
- ✅ Safe to re-run (idempotent)
- 🔄 Auto-update Vulscan repository
- 📊 Updates Vulscan CSV databases (CVE, ExploitDB, etc.)
- 🔍 Automatically detects Nmap script directory
- 🐧 Tested on Ubuntu / Debian

## 📦 Requirements
- `nmap`
- `git`
- Root privileges

## 🚀 Installation

```bash
git clone https://github.com/<your-username>/vulscan-installer.git
cd vulscan-installer
chmod +x vulscan-install.sh
sudo ./vulscan-install.sh
