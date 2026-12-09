#!/bin/bash
# Wrapper so cron can capture full output to the log without tripping exec preflight.
cd /root/.openclaw/workspace/projects/icechaser/backend || exit 1
{
  echo "=== IceChaser odds run: $(date -u '+%Y-%m-%d %H:%M:%S UTC') ==="
  python3 generate_data_v3.py
  echo "=== exit code: $? ==="
} >> /tmp/icechaser_cron.log 2>&1
