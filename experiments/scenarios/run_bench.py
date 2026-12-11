"""Reproducible hashing throughput benchmark.

Measures SHA-256 and BLAKE2b throughput across input sizes and writes the
aggregated measurements to ``experiments/data/results.csv``.
"""

from __future__ import annotations

import csv
import statistics
import sys
import time
from collections.abc import Callable
from pathlib import Path

# Allow running directly via `uv run python experiments/scenarios/run_bench.py`
REPO_ROOT = Path(__file__).resolve().parents[2]
if str(REPO_ROOT) not in sys.path:
    sys.path.insert(0, str(REPO_ROOT))

from src.demo_algo import generate_payload, hash_blake2b, hash_sha256

INPUT_SIZES_KB = [64, 256, 1024, 4096, 16384]
TRIALS = 10
WARMUP_TRIALS = 2

ALGORITHMS: dict[str, Callable[[bytes], str]] = {
    "sha256": hash_sha256,
    "blake2b": hash_blake2b,
}


def benchmark_algorithm(fn: Callable[[bytes], str], payload: bytes, trials: int) -> tuple[float, float]:
    """Return (median_ms, throughput_mb_s) over ``trials`` runs."""
    for _ in range(WARMUP_TRIALS):
        fn(payload)

    durations_s: list[float] = []
    for _ in range(trials):
        start = time.perf_counter()
        fn(payload)
        durations_s.append(time.perf_counter() - start)

    median_s = statistics.median(durations_s)
    median_ms = median_s * 1_000.0
    size_mb = len(payload) / (1024.0 * 1024.0)
    throughput_mb_s = size_mb / median_s if median_s > 0 else 0.0
    return median_ms, throughput_mb_s


def main() -> None:
    out_path = REPO_ROOT / "experiments" / "data" / "results.csv"
    out_path.parent.mkdir(parents=True, exist_ok=True)

    rows: list[dict[str, str | int | float]] = []
    for size_kb in INPUT_SIZES_KB:
        payload = generate_payload(size_kb * 1024)
        for algo_name, algo_fn in ALGORITHMS.items():
            median_ms, throughput_mb_s = benchmark_algorithm(algo_fn, payload, TRIALS)
            rows.append(
                {
                    "algorithm": algo_name,
                    "input_size_kb": size_kb,
                    "trials": TRIALS,
                    "median_latency_ms": round(median_ms, 4),
                    "throughput_mb_s": round(throughput_mb_s, 2),
                }
            )

    fieldnames = [
        "algorithm",
        "input_size_kb",
        "trials",
        "median_latency_ms",
        "throughput_mb_s",
    ]
    with out_path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)

    print(f"Wrote {len(rows)} benchmark rows to {out_path.relative_to(REPO_ROOT)}")


if __name__ == "__main__":
    main()
