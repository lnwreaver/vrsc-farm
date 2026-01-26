#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "=============================="
echo " VRSC FARM ONE-CLICK INSTALL "
echo "=============================="

# 1) Ask worker name
read -p "Enter WORKER name (example: Y9-001): " WORKER
if [ -z "$WORKER" ]; then
  echo "❌ Worker name is required"
  exit 1
fi

# 2) Prepare Termux
echo "[1/6] Preparing Termux..."
pkg update -y >/dev/null
pkg install -y curl tar proot-distro >/dev/null

# 3) Setup storage
if [ ! -d "$HOME/storage" ]; then
  termux-setup-storage
  echo "👉 กรุณา Allow storage แล้วรันคำสั่งซ้ำอีกครั้ง"
  exit 0
fi

# 4) Download Golden Master
echo "[2/6] Downloading Golden Master..."
cd $HOME
curl -L -o vrsc.tar.gz https://raw.githubusercontent.com/lnwreaver/vrsc-farm/main/golden/VRSC_FARM_TEMPLATE_GOLDEN_MASTER_V3.tar.gz

# 5) Extract
echo "[3/6] Extracting..."
rm -rf vrsc
tar -xzf vrsc.tar.gz

# 6) Configure worker
echo "[4/6] Configuring worker..."
sed -i "s/WORKER_NAME_REPLACE/$WORKER/g" vrsc/config/miner.conf

# 7) Permission
chmod +x vrsc/*.sh
chmod +x vrsc/bin/*

# 8) Done
echo "=============================="
echo " ✅ INSTALL COMPLETED"
echo " Worker : $WORKER"
echo "=============================="
echo ""
echo "Start mining with:"
echo "  cd ~/vrsc && ./run-miner.sh"
