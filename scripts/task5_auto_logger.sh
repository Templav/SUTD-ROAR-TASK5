#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_DIR="${REPO_ROOT}/logs"
TASK5_LOG="${LOG_DIR}/task5_auto.log"
INTERVAL="${1:-60}"

mkdir -p "$LOG_DIR"
ts() { date '+%Y-%m-%d %H:%M:%S %z'; }
is_active() { pgrep -f "task5_policy_bench.*(lerobot-train|lerobot-eval|run_aloha_queue\.sh)" >/dev/null 2>&1; }

echo "[$(ts)] [TASK5-LOGGER] Started (poll=${INTERVAL}s)" | tee -a "$TASK5_LOG"
saw_job=false
idle=0
last=""

while true; do
  ckpts="$(find "${REPO_ROOT}/lerobot/outputs" -name "pretrained_model" 2>/dev/null | wc -l | tr -d ' ')"
  mp4s="$(find "${REPO_ROOT}/lerobot/outputs" -name "*.mp4" 2>/dev/null | wc -l | tr -d ' ')"
  line="$(grep -E "step:|pc_success|End of training|Starting|Error|Traceback" "${LOG_DIR}/diffusion_50k.log" 2>/dev/null | tail -n 1 | tr -d '\r' || true)"
  snap="ckpts=${ckpts} videos=${mp4s} | ${line:-waiting}"

  if is_active; then
    saw_job=true
    idle=0
    if [[ "$snap" != "$last" ]]; then
      echo "[$(ts)] [TASK5-LOGGER] ACTIVE | ${snap}" | tee -a "$TASK5_LOG"
      last="$snap"
    fi
  else
    idle=$((idle + 1))
    if [[ "$saw_job" == true ]]; then
      echo "[$(ts)] [TASK5-LOGGER] COMPLETED | Experiment finished (${snap}). Exiting." | tee -a "$TASK5_LOG"
      exit 0
    fi
    if [[ "$idle" -ge 5 ]]; then
      echo "[$(ts)] [TASK5-LOGGER] STOPPED | No active Task 5 job after ${idle} checks. Exiting." | tee -a "$TASK5_LOG"
      exit 0
    fi
  fi
  sleep "$INTERVAL"
done
