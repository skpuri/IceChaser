#!/bin/bash
python3 /root/.openclaw/workspace/projects/icechaser/backend/generate_data_v3.py >> /tmp/icechaser_cron.log 2>&1
echo "exit=$?" >> /tmp/icechaser_cron.log
