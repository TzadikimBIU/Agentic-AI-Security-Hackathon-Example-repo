---
name: handoff
description: Generate a concise notes/HANDOFF.md summarizing current state, what works, what is broken, and the next 3 concrete steps for a teammate or fresh agent session.
---

# Session Handoff Skill

Use this skill at the end of a work block, before switching shifts with a teammate, or before starting a fresh Antigravity conversation so context is never lost.

## Workflow

1. **Inspect current repository state** before writing:
   * Run `git status -s` and `git log -n 5 --oneline` (if commits exist).
   * Check whether `uv run pytest`, `uv run ruff check .`, and `experiments/analysis/generate_metrics.py` currently pass.
   * Note any active QEMU VM state or running local services (e.g., SPIRE, Ollama, OPA).
2. **Write or overwrite `notes/HANDOFF.md`** with these exact sections, keeping it concise (target under 60 lines):
   * **Timestamp & Branch / Track** — Date/time, Git branch, and active hackathon track.
   * **Current State** — 2–4 bullets on what was just completed, with file paths.
   * **What Works** — Verified commands, passing tests, working demos, and generated paper artifacts.
   * **What Is Broken / Blocked** — Exact error messages, failing tests, or open questions (never gloss over failures).
   * **Next 3 Concrete Steps** — Ordered, actionable tasks with exact file paths or commands so the next person/agent can start immediately.
3. **Never include secrets, tokens, or API keys** in `notes/HANDOFF.md`.
