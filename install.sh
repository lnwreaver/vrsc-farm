#!/data/data/com.termux/files/usr/bin/bash
set -e

LOG="$HOME/vrsc_install.log"
exec > >(tee -a "$LOG") 2>&1

echo "[1/8] Fixing Termux repository"
termux-change-repo || true

echo "[2/8] Updating base system"
pkg update -y || true
pkg upgrade -y || true

echo "[3/8] Installing base tools"
pkg install -y git wget curl openssl proot-distro || true

echo "[4/8] Setup storage"
termux-setup-storage || true

echo "[5/8] Asking worker name"
read -p "Enter WORKER name (example: Y9-001): " WORKER
[ -z "$WORKER" ] && echo "❌ Worker name required" && exit 1

echo "[6/8] Cloning VRSC farm repo"
rm -rf ~/vrsc
git clone https://github.com/lnwreaver/vrsc-farm.git ~/vrsc

echo "[7/8] Applying worker config"
sed -i "s/WORKER_NAME=.*/WORKER_NAME=$WORKER/" ~/vrsc/config/miner.conf

chmod +x ~/vrsc/*.sh

echo "[8/8] Installation complete"
echo "--------------------------------------"
echo "✅ VRSC FARM INSTALLED"
echo "Worker : $WORKER"
echo "Run     : cd ~/vrsc && ./run-miner.sh"
echo "Log     : $LOG"
echo "--------------------------------------"
