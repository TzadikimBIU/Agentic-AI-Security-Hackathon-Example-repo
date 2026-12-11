---
name: red-team-eval
description: Guide building automated before/after exploit harnesses (stolen-credential replay, prompt injection, hop-budget overflow, policy bypass) that output reproducible CSVs into experiments/data/ for paper/generated/.
---

# Red-Team Evaluation Harness Skill

Copy this skill into `.agents/skills/red-team-eval/` for Tracks #1–#5 whenever you need reproducible before/after security evaluation benchmarks that feed directly into the LaTeX paper.

## Design Principles

1. **Always measure Baseline (Undefended) vs. Defended:**
   Every exploit scenario must run against both the unprotected baseline and your defense so the paper can report concrete Attack Success Rate (ASR) reduction and latency overhead.
2. **Cover Track-Relevant Attack Classes:**
   * **Track #1 (Office Manager CTF):** Indirect prompt injection via emails/docs, unauthorized tool invocation, data exfiltration.
   * **Track #2 (Credential Escape Room):** Stolen-credential replay across services, token scope escalation, ambient secret harvesting.
   * **Track #3 (Need-to-Know & Hop Budgets):** Multi-hop taint propagation, hop-budget overflow, PII leakage across sub-agents.
   * **Track #4 (Policy Compiler):** Policy bypass via argument smuggling, conflicting rule exploitation, Z3/OPA/Cedar soundness edge cases.
   * **Track #5 (Seven Layers Deep):** Syscall/network/file escapes across defense layers, PID/namespace spoofing.
3. **Emit Structured CSVs to `experiments/data/`:**
   Write deterministic, schema-consistent CSV files (with `lineterminator="\n"`) containing columns such as:
   `scenario,attack_class,mode,trials,blocked,succeeded,asr_pct,median_latency_ms`
4. **Connect to `paper/generated/`:**
   * Update `experiments/analysis/generate_metrics.py` (or add a dedicated analysis script invoked by `just analyze`) to generate vector `.pdf` charts and `\newcommand` macros in `paper/generated/metrics.tex`.
   * Never hardcode ASR or latency numbers in `paper/sections/*.tex`.
5. **Keep harnesses safe & local:**
   Run exploits strictly against local mock services, sandboxes, or the QEMU VM — never against external third-party systems.
