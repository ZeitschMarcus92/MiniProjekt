#!/usr/bin/env python3
import json, sys
from pathlib import Path

INPUT = Path("data.json")
if INPUT.exists():
    pass
elif Path("data/data.json").exists():
    INPUT = Path("data/data.json")
OUTPUT = Path("sorted.json")
KEY = sys.argv[1] if len(sys.argv) > 1 else "name"

with INPUT.open("r", encoding="utf-8") as f:
    data = json.load(f)
    if not isinstance(data, list):
        raise ValueError("data.json muss ein Array von Objekten sein")

data_sorted = sorted(data, key=lambda x: (x.get(KEY) is None, x.get(KEY)))

with OUTPUT.open("w", encoding="utf-8") as f:
    json.dump(data_sorted, f, ensure_ascii=False, indent=2)

print(f"Sortiert nach '{KEY}' → {OUTPUT}")
