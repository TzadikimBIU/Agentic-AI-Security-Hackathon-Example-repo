---
name: grill-me
description: Before writing code for a new feature or hackathon track, ask 3–5 sharp clarifying questions about threat model, scope, and success metrics to avoid building the wrong architecture.
---

# Grill-Me Architecture & Threat Model Interview

Use this skill **before** writing code for a new hackathon track, major feature, or security defense mechanism so the team aligns on the real problem before burning hours on the wrong design.

## Rules

1. **Ask 3–5 sharp, concrete questions — no more, no fluff.**
   Tailor the questions to the active Agentic AI Security Hackathon 2026 track (Track #1 Office Manager CTF, Track #2 Credential Escape Room, Track #3 Need-to-Know & Hop Budgets, Track #4 Policy Compiler, or Track #5 Seven Layers Deep).
2. **Cover these 4 dimensions across your questions:**
   * **Threat Model & Attacker Goal:** What exact attack (e.g., prompt injection, stolen token replay, hop-budget overflow, policy bypass, container escape) are we stopping, and what does the attacker already control?
   * **Trust Boundaries & Enforcement Point:** Where is the defense enforced (agent prompt/SDK, MCP/proxy boundary, identity/SPIRE layer, policy engine, or Linux kernel/eBPF), and why can't a compromised agent simply skip it?
   * **MVP Scope vs. Non-Goals:** What is the smallest end-to-end demo that proves the defense works before judging, and what are we explicitly cutting?
   * **Quantitative Success Metrics:** What before/after numbers (e.g., attack success rate, blocked bypasses, added latency, policy verification time) will `experiments/scenarios/` measure for `paper/generated/metrics.tex`?
3. **Wait for answers before writing implementation code.**
4. **Record the agreed decisions** briefly in `notes/` (or update `AGENTS.md` scope) once the user responds, then proceed to implementation.
