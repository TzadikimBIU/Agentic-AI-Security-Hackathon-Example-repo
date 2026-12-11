#!/usr/bin/env bash
# Opt-in setup for Track #4 (Policy Compiler): Open Policy Agent (Apache-2.0) & AWS Cedar CLI (Apache-2.0)
set -euo pipefail

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "Error: install-opa.sh must be run inside Linux (detected: $(uname -s))." >&2
  exit 1
fi

OPA_VERSION="${OPA_VERSION:-v1.1.0}"
ARCH_RAW="$(uname -m)"
case "$ARCH_RAW" in
  x86_64)  OPA_BIN="opa_linux_amd64_static" ;;
  aarch64) OPA_BIN="opa_linux_arm64_static" ;;
  *)
    echo "Unsupported architecture: $ARCH_RAW" >&2
    exit 1
    ;;
esac

echo "==> Installing Open Policy Agent (${OPA_VERSION}, Apache-2.0)..."
TMP_OPA="$(mktemp)"
trap 'rm -f "$TMP_OPA"' EXIT
curl -fsSL "https://openpolicyagent.org/downloads/${OPA_VERSION}/${OPA_BIN}" -o "$TMP_OPA"
sudo install -m 0755 "$TMP_OPA" /usr/local/bin/opa

echo "==> Installing AWS Cedar CLI (cedar-policy-cli, Apache-2.0)..."
if ! command -v cargo >/dev/null 2>&1; then
  echo "Rust/Cargo not found; installing rustup (MIT/Apache-2.0) to build cedar-policy-cli..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable
  # shellcheck source=/dev/null
  source "$HOME/.cargo/env"
fi
cargo install --locked cedar-policy-cli

echo "==> Verifying installations:"
opa version
cedar --version
echo "Done. OPA and Cedar CLIs are ready."
