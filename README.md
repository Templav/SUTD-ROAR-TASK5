# Task 5: Robot Manipulation Policy Benchmark

> **SUTD-ROAR Research Internship** — Benchmarking **ACT**, **Diffusion Policy**, **SmolVLA**, and **pi0.5 (LoRA)** across **ALOHA** and **LIBERO** on an **NVIDIA RTX 4090 (24 GB)**.

## 1. Introduction & Objectives
This benchmark compares task-specific visuomotor policies against fine-tuned Vision-Language-Action (VLA) models under controlled hardware and evaluation rules.

### Core Questions
1. **ALOHA Bimanual Precision:** How do **ACT** and **Diffusion Policy** compare in VRAM, speed, and peg-insertion success?
2. **LIBERO Language Guidance:** How does compact **SmolVLA** compare to **pi0.5 (LoRA)** within a 24 GB VRAM ceiling?
3. **Workstation Reproducibility:** What environment, storage, and telemetry practices prevent multi-hour run failures?

### Policy Comparison Matrix
| Policy | Core Mechanism | Params | Target Suite | Conda Env |
| :--- | :--- | :---: | :--- | :---: |
| **ACT** | Transformer + **CVAE** action chunking | ~51M | ALOHA (`AlohaInsertion-v0`) | `lerobot` |
| **Diffusion Policy** | Conditional U-Net + **DDPM** denoising | 263M | ALOHA (`AlohaInsertion-v0`) | `lerobot` |
| **SmolVLA** | Compact Vision-Language-Action policy | ~450M | LIBERO (language-guided) | `lerobot` |
| **pi0.5 (LoRA)** | Pre-trained generalist VLA + **LoRA** | ~3B+ | LIBERO (language-guided) | `openpi` |

## 2. Experimental Process & Workstation Setup
- **Compute:** NVIDIA RTX 4090 (24 GB VRAM) accessed remotely via AnyDesk/SSH.
- **Storage (`HF_HOME`):** Routed to `~/sprint_dec26/hf_cache` (120 GB) to protect the root filesystem.
- **Headless MuJoCo (`MUJOCO_GL=egl`):** Enables offscreen GPU rendering without X11.
- **Persistence (`tmux`):** Isolates long training runs in `task5_train` alongside `task5_auto_logger.sh`.

### Controlled Benchmark Protocol
| Setting | ALOHA (`ACT` vs. `Diffusion`) | LIBERO (`SmolVLA` vs. `pi0.5 LoRA`) |
| :--- | :--- | :--- |
| **Dataset / Task** | `lerobot/aloha_sim_insertion_human` (50 eps) | LIBERO spatial / object / goal / 10 |
| **Training Steps** | `50,000` steps (`batch_size=8`) | Standardized budget per suite |
| **Checkpoints** | `--save_freq=25000` (`025000`, `050000`) | Intermediate + final checkpoints |
| **Evaluation** | `50` episodes (`--eval.batch_size=10`) | Fixed-seed multi-task rollouts |

### Systems Engineering & Resolved Issues
| Issue | Root Cause | Fix Applied |
| :--- | :--- | :--- |
| **Package Conflicts** | Incompatible `lerobot` vs. `openpi` pins | Separate Conda envs (`lerobot` / `openpi`) |
| **Step-18,383 Crash** | `torchcodec` MP4 packet decode error | `--dataset.video_backend=pyav` |
| **`--eval_freq=0` Error** | Deprecated CLI flag in `lerobot-train` | Removed flag; run `lerobot-eval` post-hoc |
| **Missing `diffusers`** | Required by Diffusion U-Net scheduler | Installed `diffusers` + preflight check |

## 3. Benchmark Results & Telemetry
| Policy | Suite | Steps | Peak VRAM | Throughput | Metrics / Rollout Result | Status |
| :--- | :--- | :---: | :---: | :---: | :--- | :---: |
| **ACT** | `AlohaInsertion-v0` | 50,000 | `2.09 GB` | `~25.1 step/s` | `loss: 0.058` at 50K; `22.0%` (`11/50`) at 40K | Done |
| **Diffusion Policy** | `AlohaInsertion-v0` | 50,000 | `6.29 GB` (`11.80 GB` sys peak) | `7.75 step/s` | 263M params, `pyav` backend, `--num_workers=0` (`12.0%` 50-ep success) | Completed |
| **SmolVLA** | LIBERO | Planned | TBD | TBD | Queued after ALOHA runs | Queued |
| **pi0.5 (LoRA)** | LIBERO | Planned | TBD | TBD | Queued in `openpi` env | Queued |

## 4. Evaluation *(Post-Completion)*
- **ALOHA 50-Episode Comparison:** Success rate (`%`), mean reward, and insertion latency for **ACT (50K)** vs. **Diffusion Policy (50K)**.
- **LIBERO Suite Breakdown:** Task success across spatial, object, and goal benchmarks for **SmolVLA** vs. **pi0.5 (LoRA)**.

## 5. Key Findings *(Post-Completion)*
- **Compute vs. Accuracy:** Comparing ACT's `2.09 GB` efficiency against Diffusion Policy's `8.57 GB` iterative denoising.
- **VLA Adaptation:** Evaluating LoRA parameter efficiency on `pi0.5` within 24 GB VRAM.

## 6. Conclusion *(Post-Completion)*
- Deployment guidelines for single-GPU robotics workstations and handover notes for future SUTD-ROAR tasks.

## 7. Repository Structure & Quickstart
- `README.md`, `RESULTS.md`, `KNOWN_ISSUES.md`: Write-up, metrics, and incident log.
- `configs/act_insertion_050000/`: Saved `config.json` and `train_config.json`.
- `docs/logs/` & `assets/videos/`: Curated logs and step-40k rollout video.
- `scripts/`: `run_aloha_queue.sh`, `task5_auto_logger.sh`, `summarize_vram.py`.
- **VRAM Summary:** `python3 scripts/summarize_vram.py logs/vram_task5.csv`
