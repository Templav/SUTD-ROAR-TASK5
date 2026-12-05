#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LEROBOT_DIR="${REPO_ROOT}/lerobot"
LOG_DIR="${REPO_ROOT}/logs"

export HF_HOME="${HF_HOME:-${HOME}/sprint_dec26/hf_cache}"
export MUJOCO_GL="${MUJOCO_GL:-egl}"

RUN_ACT=false
[[ "${1:-}" == "--include-act" ]] && RUN_ACT=true

mkdir -p "$LOG_DIR" "$HF_HOME"

python3 -c "import diffusers" 2>/dev/null || {
  echo "[ERROR] 'diffusers' missing. Run: pip install -e \"${LEROBOT_DIR}[diffusion]\""
  exit 1
}

FREE_GB="$(df -BG "$HF_HOME" | awk 'NR==2 {gsub(/G/,"",$4); print $4}')"
echo "[PREFLIGHT] Free disk at ${HF_HOME}: ${FREE_GB} GB"
[[ "$FREE_GB" -lt 10 ]] && { echo "[ERROR] Less than 10 GB free."; exit 1; }

nvidia-smi --query-gpu=timestamp,memory.used,memory.total,utilization.gpu --format=csv -l 30 > "${LOG_DIR}/vram_task5.csv" 2>/dev/null &
VRAM_PID=$!
trap 'kill "$VRAM_PID" 2>/dev/null || true' EXIT INT TERM

cd "$LEROBOT_DIR"

if [[ "$RUN_ACT" == true ]]; then
  echo "=== [ACT] Starting 50,000 steps ==="
  lerobot-train --policy.type=act --dataset.repo_id=lerobot/aloha_sim_insertion_human --dataset.video_backend=pyav --env.type=aloha --env.task=AlohaInsertion-v0 --policy.device=cuda --policy.push_to_hub=false --batch_size=8 --steps=50000 --save_freq=25000 --output_dir=outputs/act_insertion
else
  echo "=== [ACT] Skipping (already completed 50k steps) ==="
fi

echo "=== [DIFFUSION] Starting 50,000 steps ==="
lerobot-train --policy.type=diffusion --dataset.repo_id=lerobot/aloha_sim_insertion_human --dataset.video_backend=pyav --env.type=aloha --env.task=AlohaInsertion-v0 --policy.device=cuda --policy.push_to_hub=false --batch_size=8 --steps=50000 --save_freq=25000 --output_dir=outputs/diffusion_insertion

echo "=== [DONE] Task 5 ALOHA queue finished ==="
