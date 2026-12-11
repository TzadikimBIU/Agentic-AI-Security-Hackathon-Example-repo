---
name: ebpf-debug
description: Assist with Linux eBPF verifier errors, bpftool inspection, and PID/container namespace tracing inside the QEMU Linux VM (Track #5).
---

# Linux eBPF Debugging Skill (Track #5)

Copy this skill into `.agents/skills/ebpf-debug/` when developing or debugging eBPF programs (C/libbpf, `bpftrace`, or Rust `aya`) for Track #5 (Seven Layers Deep).

## Environment Pre-Flight

Always confirm you are running inside the Linux VM (`uname -r`) and have the required kernel features before debugging program logic:
```bash
uname -r
ls -la /sys/kernel/btf/vmlinux
bpftool feature probe kernel | head -n 40
```

## Debugging Workflow

1. **Verifier Rejections (`BPF_PROG_LOAD` / `R1 invalid mem access` / `unbounded min value`):**
   * Capture the full verifier log (`bpftool -d prog load ...` or `aya` verifier output) — never guess from a truncated tail.
   * Common fixes:
     * Add explicit bounds checks (`if (ptr + sizeof(...) > data_end) return ...;`) right before dereferencing packet/buffer pointers.
     * Clamp loop bounds with `#pragma unroll` or `bpf_loop` / bounded `for` loops.
     * Initialize stack structs with `= {0}` or `__builtin_memset` before passing pointers to helpers.
     * Avoid variable-offset stack reads; mask indices (`idx &= (MAX - 1)`).
2. **Inspecting Live Programs & Maps (`bpftool`):**
   ```bash
   sudo bpftool prog list
   sudo bpftool map list
   sudo bpftool map dump id <MAP_ID>
   sudo bpftool prog tracelog
   ```
3. **PID & Container Namespace Tracing:**
   * Remember that `bpf_get_current_pid_tgid()` returns the **host/root PID namespace** TGID (`>> 32`) and PID (`& 0xffffffff`), not the container-local PID.
   * For container isolation checks, correlate via `bpf_get_current_cgroup_id()` (cgroup v2) or `task_struct->nsproxy->pid_ns_for_children` using CO-RE (`BPF_CORE_READ`).
   * Verify cgroup v2 mount: `mount | grep cgroup2`.
4. **License Compliance:**
   * Keep eBPF tooling and libraries Apache-2.0 / MIT / BSD / dual-licensed (`aya` MIT/Apache-2.0, `bpftrace` Apache-2.0, `libbpf` LGPL-2.1/BSD-2-Clause).
   * Note: Linux kernel eBPF programs calling GPL-only kernel helpers must declare an appropriate kernel license string if required by the kernel verifier; prefer non-GPL-only helpers when distributing Apache-2.0 userspace+BPF code, and document any kernel helper constraints clearly.
