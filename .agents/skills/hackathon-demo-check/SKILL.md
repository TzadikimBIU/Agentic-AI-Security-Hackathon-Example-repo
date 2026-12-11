---
name: hackathon-demo-check
description: Run an end-to-end pre-submission readiness audit before hackathon judging or paper deadlines.
---

# Hackathon Demo & Submission Readiness Check

Use this skill before hackathon judging, final commits, or paper submission to catch broken pipelines, leftover placeholders, missing licenses, or leaked secrets.

## Verification Steps

1. **Run the full code & paper pipeline end-to-end:**
   * `just test` (or `uv run pytest`)
   * `just bench` (or `uv run python experiments/scenarios/run_bench.py`)
   * `just analyze` (or `uv run python experiments/analysis/generate_metrics.py`)
   * `just paper` (or `cd paper && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`) — note clearly if LaTeX is not installed locally.
2. **Scan `paper/sections/` and `paper/main.tex` for unfinished markers:**
   * Search for `TODO`, `TBD`, `FIXME`, `XXX`, or `??` (undefined citations/references in `.tex` or `.log` files).
   * Verify no hardcoded numeric results were left in `paper/sections/*.tex`.
3. **Verify `LICENSE` at the repository root:**
   * Confirm an Apache License 2.0 `LICENSE` file exists at the repo root.
   * Check whether the copyright line has the team's actual year and name filled in (flag if `[yyyy]` or `[name of copyright owner]` placeholders are still present before final submission).
4. **Verify `README.md` Quickstart:**
   * Confirm `README.md` contains a clear, working 3-step Quickstart that judges or teammates can follow.
5. **Check Git hygiene and secrets:**
   * Run `git status` and `git diff --cached` (or `git diff`).
   * Verify no secrets, API keys, `.env` files, or large VM images (`*.qcow2`, `*.img`, `*.iso`) are tracked or staged.

## Output Format

Return a concise **Pass / Fail / Warn Readiness Report** with a table covering each check above and exact next actions for any failing or warning items.
