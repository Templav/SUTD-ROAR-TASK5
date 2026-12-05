# Known Issues & Fixes

1. **Video Decoding Crash (`torchcodec`):** Crashed at step `18,383 / 50,000` with `decode_av_frame` packet error. **Fix:** `--dataset.video_backend=pyav`.
2. **Invalid `--eval_freq=0` Flag:** `lerobot` `0.7.1` uses `env_eval_freq`. **Fix:** Removed `--eval_freq=0`.
3. **Missing `diffusers` Package:** Diffusion Policy failed on init after ACT finished. **Fix:** `pip install -e ".[diffusion]"`.
4. **Shared Workstation Disk & Git Isolation:** Routed `HF_HOME=~/sprint_dec26/hf_cache`, saved every `25,000` steps, and configured local Git identity as `Templav`.
