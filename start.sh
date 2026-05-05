#!/bin/bash
SERVICE="akl-aws-ai"
LOG="/root/kim/akl-aws-ai/server.log"
echo "[$SERVICE] watchdog 시작"
while true; do
  echo "[$SERVICE] 시작 $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG"
  node /root/freelang-v11/bootstrap.js run "/root/kim/akl-aws-ai/app/server.fl" >> "$LOG" 2>&1
  echo "[$SERVICE] 재시작..." >> "$LOG"
  sleep 3
done
