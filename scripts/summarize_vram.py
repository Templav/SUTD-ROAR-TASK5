#!/usr/bin/env python3
import csv, sys
from pathlib import Path
p = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("logs/vram_task5.csv")
mem, util = [], []
for r in csv.reader(p.open()):
    if len(r) >= 4 and "MiB" in r[1] and "memory.used" not in r[1]:
        mem.append(float(r[1].replace("MiB", "").strip()))
        util.append(float(r[3].replace("%", "").strip()))
print(f"Samples: {len(mem)} | Peak: {max(mem)/1024:.2f} GB | Mean: {sum(mem)/len(mem)/1024:.2f} GB | Util: {sum(util)/len(util):.1f}%") if mem else print("No rows")
