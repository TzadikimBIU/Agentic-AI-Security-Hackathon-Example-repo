$ErrorActionPreference = "Stop"

if (-not (Test-Path "vm/disk.qcow2") -or -not (Test-Path "vm/seed.iso")) {
    Write-Error "vm/disk.qcow2 and vm/seed.iso are required. See README.md or .agents/skills/vm-ops/SKILL.md for setup instructions."
    exit 1
}

qemu-system-x86_64 `
  -accel whpx,kernel-irqchip=off -cpu qemu64 -m 8G -smp 4 `
  -drive file=vm/disk.qcow2,format=qcow2,if=virtio `
  -drive file=vm/seed.iso,format=raw,if=virtio `
  -netdev user,id=net0,hostfwd=tcp::2222-:22 `
  -device virtio-net-pci,netdev=net0 `
  -nographic
