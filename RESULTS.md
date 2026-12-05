# Experimental Results & Hardware Telemetry

| Policy | Task | Steps | Batch | Backend | Peak VRAM | Throughput | Status / Metrics |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **ACT (Sanity)** | `AlohaInsertion-v0` | 200 | 8 | `pyav` | `2.09 GB` | `16.07 step/s` | Completed |
| **ACT (Full)** | `AlohaInsertion-v0` | 50,000 | 8 | `pyav` | `~2.09 GB` | `~25.09 step/s` | Completed (`loss: 0.058` at 50K; step-40k eval `22.0%` success across 50 eps) |
| **Diffusion Policy** | `AlohaInsertion-v0` | 50,000 | 8 | `pyav` | TBD | TBD | Ready (`diffusers` installed) |
| **SmolVLA** | LIBERO | TBD | TBD | `pyav` | TBD | TBD | Planned |
| **$\pi_{0.5}$ (LoRA)** | LIBERO | TBD | TBD | — | TBD | TBD | Planned (`openpi` env) |
