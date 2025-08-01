#!/bin/bash
clear
echo "🚀 Installing AiGod-CoreLite..."

# Update system
pkg update -y && pkg upgrade -y

# Install essentials
pkg install git curl wget unzip nano -y
pkg install proot python nodejs tsu openssh php clang -y

# Optional metasploit install (skip if no data)
echo "[*] Skipping metasploit (manual install later if needed)"

# Create AiGod directory
mkdir -p ~/AiGod-CoreLite/modules
cd ~/AiGod-CoreLite

# Download core modules
echo "[+] Fetching core files..."
wget -q https://raw.githubusercontent.com/Angelo0147/aigod-corelite/main/aigod.sh -O aigod.sh
chmod +x aigod.sh

# Optional: setup auto-launch
echo '[ -f ~/AiGod-CoreLite/aigod.sh ] && bash ~/AiGod-CoreLite/aigod.sh' >> ~/.bashrc

echo "✅ AiGod-CoreLite installed. Type: bash ~/AiGod-CoreLite/aigod.sh"
