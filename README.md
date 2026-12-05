# Task 5: Robot Policy Fine-Tuning & Evaluation Benchmark

Comparative benchmarking of visuomotor and Vision-Language-Action (VLA) policies across ALOHA bimanual manipulation and LIBERO language-conditioned tasks on an NVIDIA RTX 4090 workstation.

## Repository Map
- `SETUP.md` — Environment configuration, Conda isolation (`lerobot` vs. `openpi`), and pinned versions.
- `RUNBOOK.md` — Verified training and 50-episode evaluation commands.
- `RESULTS.md` — Quantitative success rates, step speeds, and peak VRAM usage.
- `KNOWN_ISSUES.md` — Workarounds for video backends, CLI flags, and shared workstation constraints.
- `PROGRESS_LOG.md` — Chronological sprint log.
- `scripts/` — Automation scripts for multi-run training queues.
