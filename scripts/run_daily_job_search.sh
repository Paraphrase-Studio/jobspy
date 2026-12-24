#!/bin/sh
# Invoked by the user crontab; no interactive shell or uv cache is required.
set -eu
task_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
task_output="$task_root/output/ya-gao-daily"
mkdir -p "$task_output"
export TZ=Europe/Helsinki
printf '\nDaily Ya Gao search started: %s\n' "$(date -Iseconds)"
/usr/bin/timeout --kill-after=30s 240m \
  "$task_root/.venv/bin/python" "$task_root/scripts/daily_job_search.py" \
  --config "$task_root/config/ya-gao-daily.json" --run
