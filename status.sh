#!/data/data/com.termux/files/usr/bin/bash

BASE="$HOME/vrsc"

echo "========== VRSC STATUS =========="
date
echo

# ccminer
if ps aux | grep "/vrsc/bin/ccminer" | grep -v grep >/dev/null; then
  echo "[OK] ccminer running"
else
  echo "[FAIL] ccminer NOT running"
fi

# watchdog
if ps aux | grep "watchdog.sh" | grep -v grep >/dev/null; then
  echo "[OK] watchdog running"
else
  echo "[FAIL] watchdog NOT running"
fi

# pid
if [ -f "$BASE/miner.pid" ]; then
  PID=$(cat "$BASE/miner.pid")
  echo "[INFO] miner.pid = $PID"
else
  echo "[WARN] miner.pid missing"
fi

# last hash
if [ -f "$BASE/logs/miner.out" ]; then
  echo
  echo "----- Last Hash -----"
  tail -n 3 "$BASE/logs/miner.out"
fi

echo "==============================="
