# Task 5: Robot Manipulation Policy Benchmark

Benchmarks **ACT**, **Diffusion Policy**, **SmolVLA**, and **pi0.5 (LoRA)** on **ALOHA** (`AlohaInsertion-v0`) and **LIBERO** using an **RTX 4090**.

## 1. Snapshot
- **ACT:** 50k steps, ~2.09 GB VRAM, ~25.1 step/s, `loss: 0.058` at 50k (22.0% success at step 40k).
- **Diffusion Policy:** 50k steps, ~8.57 GB VRAM, ~12.1 step/s, 263M params (`pyav` backend).
- **SmolVLA & pi0.5 (LoRA):** Planned on **LIBERO** (`lerobot` and `openpi` environments).

## 2. Policies & Key Decisions
- **ACT vs. Diffusion Policy:** Transformer + CVAE action chunking vs. conditional U-Net / DDPM trajectory denoising on `AlohaInsertion-v0`.
- **Separate Conda envs:** Isolates `lerobot` and `openpi` dependencies.
- **HF_HOME & MUJOCO_GL=egl:** Routes cache to `~/sprint_dec26/hf_cache` and enables offscreen GPU rendering over AnyDesk/SSH.
- **pyav & tmux:** Fixes `torchcodec` step-18,383 decode crashes and keeps long jobs alive across disconnects.

## 3. Repository Structure & Quickstart
- `configs/`, `docs/logs/`, `assets/videos/`: ACT 50k configs, logs, and sample rollout clip.
- `scripts/`: `run_aloha_queue.sh`, `task5_auto_logger.sh`, `summarize_vram.py`.
- **VRAM summary:** `python3 scripts/summarize_vram.py logs/vram_task5.csv`
