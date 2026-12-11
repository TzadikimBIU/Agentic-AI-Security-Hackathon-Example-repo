#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f vm/disk.qcow2 || ! -f vm/seed.iso ]]; then
  echo "Error: vm/disk.qcow2 and vm/seed.iso are required." >&2
  echo "See README.md or .agents/skills/vm-ops/SKILL.md for setup instructions." >&2
  exit 1
fi

ARCH="$(uname -m)"
if [[ "$ARCH" == "arm64" ]]; then
  exec qemu-system-aarch64 \
    -M virt -accel hvf -cpu host -m 8G -smp 4 \
    -bios "$(brew --prefix qemu)/share/qemu/edk2-aarch64-code.fd" \
    -drive file=vm/disk.qcow2,format=qcow2,if=virtio \
    -drive file=vm/seed.iso,format=raw,if=virtio \
    -netdev user,id=net0,hostfwd=tcp::2222-:22 \
    -device virtio-net-pci,netdev=net0 \
    -nographic
else
  # Intel Mac fallback (x86_64 with HVF)
  exec qemu-system-x86_64 \
    -accel hvf -cpu host -m 8G -smp 4 \
    -drive file=vm/disk.qcow2,format=qcow2,if=virtio \
    -drive file=vm/seed.iso,format=raw,if=virtio \
    -netdev user,id=net0,hostfwd=tcp::2222-:22 \
    -device virtio-net-pci,netdev=net0 \
    -nographic
fi
