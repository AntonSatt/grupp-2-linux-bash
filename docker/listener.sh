#!/usr/bin/env bash
set -euo pipefail

PORT=8000
DATA_DIR="/data"
LOG_FILE="$DATA_DIR/messages.log"

mkdir -p "$DATA_DIR"

echo "Listening on TCP port $PORT..."

while true; do
  nc -l -p "$PORT" >> "$LOG_FILE"
done



# nc -l -p 8000 → open TCP socket
# >> → append data to file
# /data → will mount from host (data will not be lost)
# while true → keep server running
# test