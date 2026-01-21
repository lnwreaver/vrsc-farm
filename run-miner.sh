#!/data/data/com.termux/files/usr/bin/bash

BASE="$HOME/vrsc"
LOG="$BASE/logs/miner.log"

source "$BASE/conf/web.conf"
source "$BASE/conf/worker.conf"

[ -z "$WALLET" ] && echo "WALLET not set" && exit 1
[ -z "$POOL" ] && echo "POOL not set" && exit 1
[ -z "$WORKER" ] && echo "WORKER not set" && exit 1

cd "$BASE/bin" || exit 1

echo "▶ Wallet  : $WALLET"
echo "▶ Worker  : $WORKER"
echo "▶ Pool    : $POOL"
echo "▶ Threads : $THREADS"
echo "--------------------------------"

exec ./ccminer \
  -a verus \
  -o "$POOL" \
  -u "$WALLET.$WORKER" \
  -p "$PASSWORD" \
  -t "$THREADS" \
  --cpu-priority "$CPU_PRIORITY" \
  >> "$LOG" 2>&1
