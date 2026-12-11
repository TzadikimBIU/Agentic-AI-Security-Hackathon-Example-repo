#!/usr/bin/env bash
# Opt-in setup for Track #5 (Seven Layers Deep): Linux eBPF & Rust aya toolchain
# Licenses: clang/llvm (Apache-2.0 w/ LLVM-exception), libbpf (BSD-2-Clause/LGPL-2.1),
#           bpftrace (Apache-2.0), Rust & aya (MIT OR Apache-2.0).
set -euo pipefail

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "Error: install-ebpf.sh must be run inside the Linux VM (detected: $(uname -s))." >&2
  exit 1
fi

echo "==> Installing eBPF compiler, headers, bpftool, libbpf-dev, and bpftrace..."
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  clang \
  llvm \
  libbpf-dev \
  bpftrace \
  pkg-config \
  libelf-dev \
  zlib1g-dev \
  linux-tools-common \
  "linux-tools-$(uname -r)" || sudo apt-get install -y --no-install-recommends bpftool

if ! command -v rustup >/dev/null 2>&1; then
  echo "==> Installing Rust toolchain (MIT/Apache-2.0) for aya eBPF development..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable
  # shellcheck source=/dev/null
  source "$HOME/.cargo/env"
fi

echo "==> Ensuring nightly toolchain and rust-src for aya-ebpf..."
rustup toolchain install nightly --component rust-src

if ! command -v bpf-linker >/dev/null 2>&1; then
  echo "==> Installing bpf-linker (MIT/Apache-2.0)..."
  cargo install bpf-linker
fi

echo "==> Verifying installations:"
clang --version | head -n 1
bpftrace --version
bpftool version || true
rustc --version
echo "Done. You are ready for eBPF / aya development."
