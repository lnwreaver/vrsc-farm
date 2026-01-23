#!/data/data/com.termux/files/usr/bin/bash

BASE="$HOME/vrsc"
LOG="$BASE/logs/watchdog.log"
PIDFILE="$BASE/miner.pid"
START="$BASE/run-miner.sh"

mkdir -p "$BASE/logs"

echo "[WD] $(date) Watchdog started" >> "$LOG"

while true; do
    # 1) ไม่มี PID file
    if [ ! -f "$PIDFILE" ]; then
        echo "[WD] $(date) PID missing -> start miner" >> "$LOG"
        nohup "$START" >> "$LOG" 2>&1 &
        sleep 30
        continue
    fi

    PID=$(cat "$PIDFILE")

    # 2) PID ตาย
    if ! ps -p "$PID" > /dev/null 2>&1; then
        echo "[WD] $(date) PID dead ($PID) -> restart" >> "$LOG"
        rm -f "$PIDFILE"
        nohup "$START" >> "$LOG" 2>&1 &
        sleep 30
        continue
    fi

    # 3) ccminer ไม่อยู่จริง (ใน proot)
    if ! ps aux | grep "/vrsc/bin/ccminer" | grep -v grep > /dev/null; then
        echo "[WD] $(date) ccminer missing -> restart" >> "$LOG"
        pkill -f ccminer
        rm -f "$PIDFILE"
        nohup "$START" >> "$LOG" 2>&1 &
        sleep 30
        continue
    fi

    # 4) ตรวจ hashrate = 0 (ขุดหลอก)
    ZERO_HASH=$(tail -n 20 "$BASE/logs/miner.log" | grep -E "0.00 kH/s|0.00 MH/s")
    if [ -n "$ZERO_HASH" ]; then
        echo "[WD] $(date) Hashrate ZERO -> restart" >> "$LOG"
        pkill -f ccminer
        rm -f "$PIDFILE"
        nohup "$START" >> "$LOG" 2>&1 &
        sleep 30
        continue
    fi

    echo "[WD] $(date) OK pid=$PID" >> "$LOG"
    sleep 60
done
