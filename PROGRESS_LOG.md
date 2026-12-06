# Task 5 Progress Log

- **2026-12-05 17:04** — Completed 200-step ACT sanity test on ALOHA (mem_gb=2.09); verified lerobot 0.7.1
- **2026-12-05 17:22** — Configured HTTPS remotes and verified dual-repo logging
- **2026-12-05 17:22** — Configured HTTPS remotes (personal=Templav, group=YeetusChungus) and verified dual-repo logging
- **2026-12-05 17:26** — Started weekend_queue.sh (ACT + Diffusion 50k steps each) in tmux task5_weekend with VRAM logging
- **2026-12-06 06:32** — Verified 200-step ACT with --dataset.video_backend=pyav (mem_gb=2.09); launched weekend_queue.sh in tmux task5_weekend
- **2026-12-06 06:57** — ACT 50k run at ~70% (~35k steps), running faster than expected with pyav
- **2026-12-06 06:59** — ACT 50k training reached rollout evaluation (400-step episode cap); moving toward Diffusion Policy
- **2026-12-06 07:29** — Install diffusers, add run_aloha_queue.sh and task5_auto_logger.sh, update logs and README
- **2026-12-06 07:39** — Add ACT 50k configs, curated incident logs, and sample rollout video to portfolio
- [2026-12-06] Completed Diffusion Policy 50K training on AlohaInsertion-v0 (1:47:35, 7.75 step/s, final loss 0.112, 6.29 GB PyTorch VRAM / 11.80 GB sys peak) and 50-episode evaluation (12.0% success [6/50], avg_sum_reward 158.94, avg_max_reward 1.68).
