#!/data/data/com.termux/files/usr/bin/bash

BASE="$HOME/vrsc"
PIDFILE="$BASE/miner.pid"
LOG="$BASE/logs/miner.out"

WALLET=$(cat $BASE/config/wallet.txt)
POOL="stratum+tcp://sg.vipor.net:5040"
CPU=8

echo "[VRSC] Golden Master v3 (proot-debian)"
echo "Wallet : $WALLET"
echo "Pool   : $POOL"
echo "CPU    : $CPU"
echo "----------------------------------"

# กันซ้อน
if [ -f "$PIDFILE" ] && kill -0 $(cat "$PIDFILE") 2>/dev/null; then
  echo "[INFO] Miner already running"
  exit 0
fi

# รัน miner แบบ background
proot-distro login debian \
  --bind $BASE:/vrsc \
  -- bash --noprofile --norc -c "
    /vrsc/bin/ccminer -a verus -o $POOL -u $WALLET -p x -t $CPU
  " >> "$LOG" 2>&1 &

echo $! > "$PIDFILE"
echo "[INFO] Miner started, PID $(cat $PIDFILE)"
