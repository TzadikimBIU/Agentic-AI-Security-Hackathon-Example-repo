---
name: diagnosing-bugs
description: Enforce a disciplined reproduce -> isolate -> minimal-fix -> verify loop for debugging kernel/eBPF, container, or agent-loop failures instead of speculative edits.
---

# Disciplined Bug Diagnosis Skill

Use this skill whenever debugging failing tests, broken agent tool loops, proxy/credential failures, container issues, or Linux kernel/eBPF verifier errors.

## Mandatory 4-Step Loop

Never apply speculative "try this and hope" edits. Follow these four stages in order:

### 1. Reproduce
* Capture the **exact command**, input payload, environment (host vs. QEMU VM), and **verbatim error output** or stack trace.
* Confirm the failure reproduces deterministically before touching source files.

### 2. Isolate
* Narrow the failure to the smallest failing component or boundary:
  * **Agent / MCP / Proxy loops:** Inspect raw HTTP/JSON-RPC payloads, tool call traces, and environment variables (`uv run pytest -vv -s`).
  * **Containers / Namespaces:** Check PID/mount/network namespace visibility, UID/GID mappings, and container logs.
  * **Kernel / eBPF:** Check `dmesg`, `bpftool prog load` verifier log, kernel version (`uname -r`), and BTF availability (`/sys/kernel/btf/vmlinux`).
* State a clear **root-cause hypothesis** backed by observed evidence (file, line, log message) before editing code.

### 3. Minimal Fix
* Make the smallest, targeted change that addresses the root cause without unrelated refactoring.
* If the fix reveals a missing edge case, add a focused regression test in `tests/` (or a minimal reproduction script in `experiments/scenarios/`).

### 4. Verify
* Re-run the exact failing reproduction command and confirm it now passes.
* Run `just test` (`uv run pytest`) and `just lint` (`uv run ruff check .`) to ensure no regressions were introduced.
* Summarize the root cause, the fix, and the verification output concisely.
