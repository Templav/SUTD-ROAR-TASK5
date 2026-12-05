#!/usr/bin/env bash
set -euo pipefail

export HF_HOME="$HOME/sprint_dec26/hf_cache"
export MUJOCO_GL=egl
cd "$HOME/sprint_dec26/task5_policy_bench/lerobot"

echo "=== [1/2] Starting ACT (50,000 steps, pyav) at $(date) ==="
lerobot-train \
  --policy.type=act \
  --dataset.repo_id=lerobot/aloha_sim_insertion_human \
  --dataset.video_backend=pyav \
  --env.type=aloha \
  --env.task=AlohaInsertion-v0 \
  --policy.device=cuda \
  --policy.push_to_hub=false \
  --batch_size=8 \
  --steps=50000 \
  --save_freq=25000 \
  --output_dir=outputs/act_insertion

echo "=== [2/2] Starting Diffusion Policy (50,000 steps, pyav) at $(date) ==="
lerobot-train \
  --policy.type=diffusion \
  --dataset.repo_id=lerobot/aloha_sim_insertion_human \
  --dataset.video_backend=pyav \
  --env.type=aloha \
  --env.task=AlohaInsertion-v0 \
  --policy.device=cuda \
  --policy.push_to_hub=false \
  --batch_size=8 \
  --steps=50000 \
  --save_freq=25000 \
  --output_dir=outputs/diffusion_insertion

echo "=== Weekend queue finished at $(date) ==="
