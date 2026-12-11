---
name: vm-ops
description: Boot, provision, connect to, and troubleshoot the cross-platform QEMU + cloud-init Ubuntu 24.04 Linux VM.
---

# Cross-Platform QEMU VM Operations Skill

Use this skill when setting up, launching, modifying dependencies in, or troubleshooting the Ubuntu 24.04 LTS QEMU VM under `vm/`.

## Rules

1. **Detect the user's host OS first** (`Linux`, `macOS (Apple Silicon vs. Intel)`, or `Windows`) before giving install, ISO-creation, or launch commands.
2. **Never commit VM images or ISOs to Git.**
   Always verify `.gitignore` blocks `*.qcow2`, `*.img`, and `*.iso` (`vm/base.img`, `vm/disk.qcow2`, `vm/seed.iso`).
3. **Keep provisioning reproducible.**
   Whenever adding new Linux system dependencies (e.g., eBPF tools, `bpftool`, Docker, Rust, LaTeX packages), add them to `vm/cloud-init/user-data` so all teammates receive the exact same environment on VM rebuild.

## Host-Specific Setup Reference

* **Prerequisites:**
  * **Linux (Ubuntu/Debian):** `sudo apt install qemu-system-x86 qemu-utils cloud-image-utils` (ensure user is in the `kvm` group).
  * **macOS:** `brew install qemu cdrtools` (uses native `hvf`).
  * **Windows:** `winget install SoftwareFreedomConservancy.QEMU` and enable **Windows Hypervisor Platform** in Windows Features.

* **Create Overlay Disk:**
  ```bash
  qemu-img create -f qcow2 -F qcow2 -b base.img vm/disk.qcow2 40G
  ```

* **Build `cloud-init` Seed ISO** (after replacing `<INSERT_USER_SSH_PUBLIC_KEY>` in `vm/cloud-init/user-data`):
  * **Linux:** `cloud-localds vm/seed.iso vm/cloud-init/user-data vm/cloud-init/meta-data`
  * **macOS:** `mkisofs -output vm/seed.iso -volid cidata -joliet -rock vm/cloud-init/user-data vm/cloud-init/meta-data`
  * **Windows:** Use `oscdimg` or generate via WSL or Python (`pycdlib`).

* **Launch VM:**
  * **Linux:** `just vm-linux` (or `bash vm/start-linux.sh`)
  * **macOS:** `just vm-macos` (or `bash vm/start-macos.sh`)
  * **Windows:** `just vm-windows` (or `powershell -File vm/start-windows.ps1`)

## Antigravity Remote-SSH Configuration

Provide the user this exact `~/.ssh/config` snippet to connect to the VM on `127.0.0.1:2222`:

```sshconfig
Host hackathon-vm
    HostName 127.0.0.1
    Port 2222
    User dev
    IdentityFile ~/.ssh/id_ed25519
    StrictHostKeyChecking no
```

Then open **Antigravity IDE** -> **Remote-SSH: Connect to Host** -> `hackathon-vm`.
