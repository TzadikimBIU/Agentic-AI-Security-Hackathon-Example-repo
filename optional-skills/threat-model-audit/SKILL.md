---
name: threat-model-audit
description: Maintain notes/threat_model.md (trust boundaries, attacker assumptions, bypass paths aligned with OWASP Agentic AI and MITRE ATLAS) and audit the repo for hardcoded secrets or unsafe subprocess calls.
---

# Threat Model & Security Audit Skill

Copy this skill into `.agents/skills/threat-model-audit/` when working on any Agentic AI Security Hackathon 2026 track that needs a living threat model and continuous code-security hygiene.

## 1. Maintain `notes/threat_model.md`

Create or update `notes/threat_model.md` with the following structured sections:

1. **System Architecture & Assets:** Components (LLM/agent runtime, MCP servers, credential broker, policy engine, sandbox/VM) and what must be protected (secrets, data confidentiality, tool integrity, host kernel).
2. **Trust Boundaries:** Explicit boundary list (e.g., Untrusted Web/Email Content -> Agent Context; Agent Process -> Tool Proxy; Container -> Host Kernel).
3. **Attacker Assumptions & Capabilities:** What the adversary controls (indirect prompt injection, compromised tool output, leaked short-lived token, malicious sub-agent, container root).
4. **Threat & Bypass Matrix (OWASP Agentic AI / MITRE ATLAS):**
   Map each threat to:
   * Threat ID / Category (e.g., OWASP Agentic Top 10 / MITRE ATLAS technique)
   * Attack Vector / Bypass Path
   * Mitigation & Enforcement Layer
   * Verification Test (`tests/` or `experiments/scenarios/`)
5. **Residual Risks & Non-Goals:** Explicitly document what the prototype does *not* defend against.

## 2. Static Repository Security Audit

When asked to audit the repository, scan `src/`, `experiments/`, `vm/`, and `.github/` for:
* **Hardcoded secrets:** API keys, bearer tokens, private keys, passwords, or `.env` files accidentally staged.
* **Unsafe subprocess / shell execution:** `subprocess.*(..., shell=True)`, `os.system(...)`, unvalidated command interpolation, `eval(...)`, `exec(...)`, or unsafe `pickle.loads(...)` / `yaml.load(...)` without `SafeLoader`.
* **Overly broad permissions:** Wildcard IAM/Cedar/OPA policies, `NOPASSWD` outside isolated dev VMs, or exposed `0.0.0.0` listeners without authentication.
* **License compliance:** Confirm no BSL, ELv2, AGPL, or GPL-2.0-only dependencies were added (repo is Apache-2.0).

Report findings with exact file paths, line numbers, severity, and concrete remediation steps.
