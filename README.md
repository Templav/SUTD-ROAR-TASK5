# Task 5: Benchmarking Robot Manipulation Policies

This repository documents **Task 5** of `roar_onboarding`: benchmarking **ACT**, **Diffusion Policy**, **SmolVLA**, and **$\pi_{0.5}$ (LoRA)** across **ALOHA** (`AlohaInsertion-v0`) and **LIBERO** on an **NVIDIA RTX 4090** workstation.

## 1. Plain-English Overview
- **ACT (Action Chunking with Transformers):** Predicts a sequence ("chunk") of future actions at once using a Transformer + CVAE on `AlohaInsertion-v0` (two-arm peg insertion).
- **Diffusion Policy:** Iteratively denoises noisy action trajectories via a conditional U-Net and DDPM on `AlohaInsertion-v0`, compared directly against ACT.
- **SmolVLA:** Compact Vision-Language-Action (VLA) model combining camera images and natural-language instructions on **LIBERO**.
- **$\pi_{0.5}$ (LoRA):** Larger generalist VLA fine-tuned with Low-Rank Adaptation (`openpi`) to stay within 24 GB VRAM on **LIBERO**.

## 2. Why Key Technical Decisions Were Made
- **Consistent ALOHA settings:** ACT and Diffusion Policy both use `lerobot/aloha_sim_insertion_human`, `batch_size=8`, `50,000` steps, and `--save_freq=25000` for a fair comparison.
- **Separate Conda envs (`lerobot` vs `openpi`):** Isolates package versions so installing `diffusers` or framework updates cannot break another policy.
- **`HF_HOME=~/sprint_dec26/hf_cache`:** Keeps datasets and model weights out of small default system paths.
- **`MUJOCO_GL=egl` & `--dataset.video_backend=pyav`:** Enables headless GPU rendering over AnyDesk/SSH and prevents `torchcodec` packet-decoding crashes.
- **200-step sanity runs + `tmux`:** Catches setup issues in seconds and keeps long training jobs alive if remote connections drop.
- **Local Git identity (`Templav`):** Scopes commits to `Templav` without changing global workstation settings.

## 3. Step-by-Step Guide
1. **Activate & verify:** `conda activate lerobot && export HF_HOME=~/sprint_dec26/hf_cache && export MUJOCO_GL=egl`
2. **Run Diffusion Policy in `tmux`:** `tmux new -s task5_train` then `bash scripts/run_aloha_queue.sh 2>&1 | tee logs/diffusion_50k.log` (detach with `Ctrl+b`, then `d`).
3. **Start auto-logger:** `tmux new -d -s task5_auto_logger 'bash ~/sprint_dec26/task5_policy_bench/scripts/task5_auto_logger.sh 60'`
4. **Evaluate checkpoints:** Run `lerobot-eval --policy.path=outputs/act_insertion/checkpoints/050000/pretrained_model --env.type=aloha --env.task=AlohaInsertion-v0 --eval.n_episodes=50 --eval.batch_size=10 --policy.device=cuda`
