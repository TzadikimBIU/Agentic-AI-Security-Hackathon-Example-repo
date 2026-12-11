# AGENTS.md — hackathon-starter-example

This file defines the project boundaries, conventions, license policy, and workflows for AI coding agents working in this repository (**Agentic AI Security Hackathon 2026**).

## Project Goal & Scope

**Project:** `hackathon-starter-example` — A reproducible hackathon starter monorepo for the **Agentic AI Security Hackathon 2026** (Tracks #1–#5: *Office Manager CTF*, *Credential Escape Room*, *Need-to-Know & Hop Budgets*, *Policy Compiler*, *Seven Layers Deep*), combining Python (`uv`) prototype code, automated benchmarks, an experiment-to-paper LaTeX pipeline, cross-platform QEMU Linux VM scripts, and reusable Antigravity agent skills.

* **In Scope:**
  * Prototype implementation in `src/` with unit tests in `tests/`.
  * Reproducible benchmark and red-team evaluation harnesses in `experiments/scenarios/` writing structured CSV/JSON outputs to `experiments/data/`.
  * Automated plotting and LaTeX metric macro generation in `experiments/analysis/`.
  * Modular LaTeX research paper in `paper/` that consumes auto-generated figures and metric macros.
  * Cross-platform QEMU + cloud-init Linux VM scripts in `vm/` and modular opt-in installers in `vm/scripts/`.
* **Out of Scope:**
  * Committing VM disk images (`*.qcow2`, `*.img`, `*.iso`), secrets, API keys, or compiled LaTeX build artifacts.
  * Hardcoding benchmark numbers directly inside `paper/sections/*.tex`.
  * Adding dependencies or tools with incompatible licenses (see License Policy below).

## Strict License Policy (Apache-2.0)

This repository is licensed under **Apache-2.0**. Agents and contributors **must not** add any dependency, binary, or install script with a conflicting license:
* **Allowed:** Apache-2.0, MIT, BSD-2/3-Clause, ISC, or permissive dual-licensed tools.
* **Forbidden:** BSL (e.g., HashiCorp Vault), ELv2 (e.g., Arize Phoenix), AGPL, or GPL-2.0-only.

## Directory Ownership & Rules

| Path | Purpose | Agent Rules |
| :--- | :--- | :--- |
| `src/` | Core Python application / prototype code | Keep functions pure, typed, and unit-tested. |
| `tests/` | `pytest` unit and integration tests | Run `just test` (or `uv run pytest`) after modifying `src/`. |
| `experiments/scenarios/` | Reproducible benchmark & red-team scripts | Write structured LF CSV/JSON outputs to `experiments/data/`. |
| `experiments/data/` | Raw benchmark outputs (CSV/JSON) | Never commit large binary/raw datasets; keep sample `results.csv` small. |
| `experiments/analysis/` | Plot and LaTeX macro generators | Single source of truth for `paper/generated/`. |
| `notes/` | Literature notes, threat model, handoff | Obsidian-compatible Markdown (`related_work_matrix.md`, `threat_model.md`, `HANDOFF.md`). |
| `paper/sections/` | Modular LaTeX sections | Reference metrics exclusively via macros from `paper/generated/metrics.tex`. |
| `paper/generated/` | Auto-generated figures & `metrics.tex` | **NEVER manually edit.** Regenerate via `just analyze`. |
| `vm/` & `vm/scripts/` | Cross-platform QEMU VM & opt-in installers | Keep scripts LF-only; add base Linux deps to `vm/cloud-init/user-data`. |
| `.agents/skills/` | Active Antigravity agent skills | Follow each skill's `SKILL.md` when performing its workflow. |
| `optional-skills/` | Opt-in track-specific security skills | Copy needed skills into `.agents/skills/` to activate them. |

## Coding & Writing Standards

* **Python Package Manager:** Use [`uv`](https://docs.astral.sh/uv/) (`uv sync`, `uv sync --extra <group>`, `uv run ...`). Do not use bare `pip install`.
* **Optional Python Extras:** Install track-specific extras on demand: `redteam`, `lineage`, `policy` (kept out of default CI to keep base builds fast).
* **Formatting & Linting:** Use `ruff` (`uv run ruff check .` / `uv run ruff format .`).
* **Task Runner:** Prefer `just` recipes (`just setup`, `just test`, `just bench`, `just analyze`, `just paper`, `just all`, and `just install-*` inside the Linux VM).
* **Citations:** Always add real, verified BibTeX entries to `paper/references.bib`. Never fabricate citation keys; if a citation is not yet verified, insert a `% TODO: cite <topic>` placeholder.
* **Figures:** Save all figures as vector `.pdf` files in `paper/generated/` using readable fonts ($\ge 10\text{pt}$) and colorblind-safe palettes.

## Active Agent Skills (`.agents/skills/`)

1. `grill-me` — Ask 3–5 sharp clarifying questions on threat model, scope, and metrics before coding a new feature or track.
2. `diagnosing-bugs` — Enforce a disciplined `reproduce -> isolate -> minimal-fix -> verify` debugging loop.
3. `handoff` — Generate a concise `notes/HANDOFF.md` for teammates or fresh agent sessions.
4. `experiment-to-paper` — Synchronize benchmarks, vector plots, and LaTeX metric macros.
5. `paper-writing` — Draft modular LaTeX sections without hallucinated metrics or citations.
6. `lit-review-sync` — Summarize related work into `notes/lit/`, `paper/references.bib`, and `notes/related_work_matrix.md`.
7. `vm-ops` — Boot, provision, and troubleshoot the QEMU Linux VM across OSes.
8. `hackathon-demo-check` — End-to-end pre-submission verification checklist.

## Opt-In Track Skills (`optional-skills/`)

Copy only the skills your track needs into `.agents/skills/`:
* `optional-skills/threat-model-audit/` — Maintains `notes/threat_model.md` (OWASP Agentic AI / MITRE ATLAS) and audits code for secrets or unsafe subprocess calls.
* `optional-skills/red-team-eval/` — Guides building automated before/after exploit harnesses outputting CSVs to `experiments/data/`.
* `optional-skills/ebpf-debug/` — Assists with Linux eBPF verifier errors, `bpftool`, and PID/container namespace tracing (Track #5).
