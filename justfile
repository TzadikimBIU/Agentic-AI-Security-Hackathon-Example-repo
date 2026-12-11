# Cross-platform task runner for hackathon-starter-example
# Install just: https://github.com/casey/just

set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show available recipes
default:
    @just --list

# Install base Python dependencies via uv
setup:
    uv sync

# Run unit tests
test:
    uv run pytest

# Run linter and formatter check
lint:
    uv run ruff check .

# Execute reproducible benchmark workload -> experiments/data/results.csv
bench:
    uv run python experiments/scenarios/run_bench.py

# Generate matplotlib figures and LaTeX metric macros in paper/generated/
analyze:
    uv run python experiments/analysis/generate_metrics.py

# Compile paper/main.tex into paper/main.pdf
paper:
    cd paper && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

# Run the full experiment-to-paper pipeline end-to-end
all: bench analyze paper

# Launch the QEMU Linux VM on Linux (KVM)
vm-linux:
    bash vm/start-linux.sh

# Launch the QEMU Linux VM on macOS (Apple Silicon / HVF)
vm-macos:
    bash vm/start-macos.sh

# Launch the QEMU Linux VM on Windows (WHPX)
vm-windows:
    powershell.exe -ExecutionPolicy Bypass -File vm/start-windows.ps1

# --- Opt-in VM setup scripts (run inside the Ubuntu Linux VM) ---

# Install eBPF toolchain (clang, llvm, bpftool, libbpf-dev, bpftrace, Rust/aya) — Track #5
install-ebpf:
    bash vm/scripts/install-ebpf.sh

# Install SPIRE server & agent (Apache-2.0) with local trust-domain starter config — Track #2
install-spire:
    bash vm/scripts/install-spire.sh

# Install Open Policy Agent (Apache-2.0) and AWS Cedar CLI (Apache-2.0) — Track #4
install-opa:
    bash vm/scripts/install-opa.sh

# Install Ollama (MIT) for local model testing — Tracks #1-#5
install-ollama:
    bash vm/scripts/install-ollama.sh
