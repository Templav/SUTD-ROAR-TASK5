# Task 5: Robot Manipulation Policy Benchmark

Benchmarks **ACT**, **Diffusion Policy**, **SmolVLA**, and **pi0.5 (LoRA)** on **ALOHA** (`AlohaInsertion-v0`) and **LIBERO** using an **RTX 4090**.

## 1. Policies
- **ACT:** Transformer + CVAE action chunking on `AlohaInsertion-v0`.
- **Diffusion Policy:** Conditional U-Net / DDPM trajectory denoising on `AlohaInsertion-v0`.
- **SmolVLA & pi0.5 (LoRA):** Language-conditioned VLAs on **LIBERO** (`openpi` / `lerobot`).

## 2. Key Decisions & Fixes
- **Separate Conda envs:** Isolates `lerobot` and `openpi` dependencies.
- **HF_HOME & MUJOCO_GL=egl:** Keeps cache off tight paths and renders headless over AnyDesk/SSH.
- **pyav backend:** Fixes `torchcodec` packet-decoding crash at step 18,383.

## 3. Structure & Quickstart
- `configs/`, `docs/logs/`, `assets/videos/`: Reproducibility configs, logs, sample video.
- `scripts/`: `run_aloha_queue.sh`, `task5_auto_logger.sh`, `summarize_vram.py`.
- **VRAM check:** `python3 scripts/summarize_vram.py logs/vram_task5.csv`
