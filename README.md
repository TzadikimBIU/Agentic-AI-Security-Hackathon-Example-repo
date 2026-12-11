# hackathon-starter-example

A reproducible starter monorepo for the **Agentic AI Security Hackathon 2026** (Tracks #1–#5), featuring **Python (`uv`)** prototype code, opt-in security dependency groups, an automated **experiment-to-paper LaTeX pipeline**, cross-platform **QEMU + cloud-init Linux VM** scripts, and reusable **Antigravity agent skills**.

All dependencies, scripts, and tooling in this template are strictly **Apache-2.0 / MIT / BSD** licensed.

## 3-Step Quickstart

### 1. Install Dependencies
Ensure [`uv`](https://docs.astral.sh/uv/) (and optionally [`just`](https://github.com/casey/just) and LaTeX/`latexmk`) are installed, then sync the base Python environment:

```bash
just setup
# or without just:
uv sync
```

### 2. Run Tests, Benchmark & Analysis
Execute unit tests, run the benchmark workload, and generate `paper/generated/throughput.pdf` and `paper/generated/metrics.tex`:

```bash
just test
just bench
just analyze
# or without just:
uv run pytest
uv run python experiments/scenarios/run_bench.py
uv run python experiments/analysis/generate_metrics.py
```

### 3. Build the Paper
Compile `paper/main.tex` (requires `latexmk` / TeX Live):

```bash
just paper
# or run the entire benchmark -> analysis -> paper pipeline:
just all
```

---

## Hackathon Tracks Guide (Python Extras, VM Scripts & Skills)

Use only the extras, VM installers, and optional skills relevant to your track so your environment stays fast and minimal:

| Track | Focus | Python Extra (`uv sync --extra ...`) | VM Setup Recipe (inside Linux VM) | Recommended Optional Skills |
| :--- | :--- | :--- | :--- | :--- |
| **Track #1** | Office Manager CTF | `uv sync --extra redteam` | `just install-ollama` | `threat-model-audit`, `red-team-eval` |
| **Track #2** | Credential Escape Room | `uv sync --extra redteam` | `just install-spire` | `threat-model-audit`, `red-team-eval` |
| **Track #3** | Need-to-Know & Hop Budgets | `uv sync --extra lineage` | `just install-ollama` | `threat-model-audit`, `red-team-eval` |
| **Track #4** | Policy Compiler | `uv sync --extra policy` | `just install-opa` | `threat-model-audit`, `red-team-eval` |
| **Track #5** | Seven Layers Deep | `uv sync --extra redteam` | `just install-ebpf` | `threat-model-audit`, `red-team-eval`, `ebpf-debug` |

### Installing Opt-In Python Dependency Groups
All optional groups live under `[project.optional-dependencies]` in `pyproject.toml` (base CI runs `uv sync --frozen` without extras):

* **`redteam`** (`httpx`, `mitmproxy`, `garak`): `uv sync --extra redteam`
* **`lineage`** (`opentelemetry-api`, `opentelemetry-sdk`, `fastmcp`, `presidio-analyzer`): `uv sync --extra lineage`
* **`policy`** (`z3-solver`): `uv sync --extra policy`

You can combine multiple extras, e.g. `uv sync --extra redteam --extra policy`.

---

## Agent Skills (`.agents/skills/` & `optional-skills/`)

### Active Skills (Enabled by Default in `.agents/skills/`)
* **`grill-me`** — Asks 3–5 sharp clarifying questions on threat model, scope, and metrics before coding a new feature or track.
* **`diagnosing-bugs`** — Enforces a `reproduce -> isolate -> minimal-fix -> verify` loop for debugging eBPF, container, or agent-loop failures.
* **`handoff`** — Generates a concise `notes/HANDOFF.md` summarizing current state, what works, what is broken, and the next 3 concrete steps.
* **`experiment-to-paper`** — Keeps benchmark CSVs, vector plots, and `paper/generated/metrics.tex` 100% synchronized.
* **`paper-writing`** — Drafts modular LaTeX sections grounded in `notes/` and `metrics.tex` without fabricated citations.
* **`lit-review-sync`** — Turns papers/notes into `notes/lit/`, `paper/references.bib`, and `notes/related_work_matrix.md`.
* **`vm-ops`** — Cross-platform QEMU + cloud-init Linux VM operations and Remote-SSH setup.
* **`hackathon-demo-check`** — End-to-end pre-submission readiness audit.

### Enabling Track-Specific Security Skills (`optional-skills/`)
Copy any skill you need from `optional-skills/` into `.agents/skills/` to activate it in Antigravity:

```bash
# Example (Linux/macOS):
cp -r optional-skills/threat-model-audit .agents/skills/
cp -r optional-skills/red-team-eval .agents/skills/
cp -r optional-skills/ebpf-debug .agents/skills/

# Example (Windows PowerShell):
Copy-Item -Recurse optional-skills\threat-model-audit .agents\skills\
```

### Optional Community Skills
For teams that want additional general-purpose workflow skills (MIT licensed), you can install Matt Pocock's community skills pack:

```bash
npx skills@latest add mattpocock/skills
```

---

## Repository Structure

```text
hackathon-starter-example/
├── AGENTS.md                         # Project rules, license policy & boundaries for AI agents
├── LICENSE                           # Apache License 2.0
├── README.md                         # Quickstart, track guide & project overview
├── justfile                          # Single-command runner (setup, test, bench, analyze, paper, install-*)
├── pyproject.toml                    # Python project, uv config & opt-in extras (redteam, lineage, policy)
├── .gitattributes                    # Enforces LF line endings across OSes
├── .gitignore                        # Ignores venvs, VM images, LaTeX aux files
├── .github/workflows/ci.yml          # Automated Python + LaTeX CI verification
├── .vscode/extensions.json           # Recommended IDE extensions
├── .agents/skills/                   # Active Antigravity agent skills
│   ├── grill-me/SKILL.md
│   ├── diagnosing-bugs/SKILL.md
│   ├── handoff/SKILL.md
│   ├── experiment-to-paper/SKILL.md
│   ├── paper-writing/SKILL.md
│   ├── lit-review-sync/SKILL.md
│   ├── vm-ops/SKILL.md
│   └── hackathon-demo-check/SKILL.md
├── optional-skills/                  # Opt-in track-specific security skills (copy into .agents/skills/)
│   ├── threat-model-audit/SKILL.md
│   ├── red-team-eval/SKILL.md
│   └── ebpf-debug/SKILL.md
├── src/                              # Core prototype code
├── tests/                            # pytest unit tests
├── experiments/
│   ├── scenarios/run_bench.py        # Reproducible throughput benchmark -> experiments/data/results.csv
│   ├── data/results.csv              # Benchmark measurements
│   └── analysis/generate_metrics.py  # Generates paper/generated/throughput.pdf & metrics.tex
├── notes/                            # Literature matrix, threat model & handoff notes
├── paper/                            # Modular LaTeX paper consuming paper/generated/
└── vm/
    ├── cloud-init/                   # Automated Ubuntu 24.04 provisioning
    ├── scripts/                      # Opt-in Linux VM installers (install-ebpf, install-spire, install-opa, install-ollama)
    ├── start-linux.sh                # QEMU launch script for Linux (KVM)
    ├── start-macos.sh                # QEMU launch script for macOS (Apple Silicon / Intel HVF)
    └── start-windows.ps1             # QEMU launch script for Windows (WHPX)
```

---

## Cross-Platform Linux VM (QEMU + Cloud-Init)

When your track requires a real Linux kernel (e.g., eBPF, Landlock, namespaces, SPIRE, or reproducible Linux benchmarking):

1. Download the Ubuntu 24.04 LTS Cloud Image into `vm/base.img` (`noble-server-cloudimg-amd64.img` for x86_64, or `noble-server-cloudimg-arm64.img` for Apple Silicon) and create a copy-on-write disk:
   ```bash
   qemu-img create -f qcow2 -F qcow2 -b base.img vm/disk.qcow2 40G
   ```
2. Replace `<INSERT_USER_SSH_PUBLIC_KEY>` in `vm/cloud-init/user-data` with your `~/.ssh/id_ed25519.pub` key and build `vm/seed.iso`:
   * **Linux:** `cloud-localds vm/seed.iso vm/cloud-init/user-data vm/cloud-init/meta-data`
   * **macOS:** `mkisofs -output vm/seed.iso -volid cidata -joliet -rock vm/cloud-init/user-data vm/cloud-init/meta-data`
   * **Windows:** Use `oscdimg` or generate via WSL/Python (`pycdlib`).
3. Launch the VM for your host OS:
   * **Linux:** `./vm/start-linux.sh` (or `just vm-linux`)
   * **macOS:** `./vm/start-macos.sh` (or `just vm-macos`)
   * **Windows:** `powershell -File vm/start-windows.ps1` (or `just vm-windows`)
4. Connect via **Antigravity IDE → Remote-SSH: Connect to Host → `hackathon-vm`** using `~/.ssh/config`:
   ```sshconfig
   Host hackathon-vm
       HostName 127.0.0.1
       Port 2222
       User dev
       IdentityFile ~/.ssh/id_ed25519
       StrictHostKeyChecking no
   ```
5. Inside the VM, run only the opt-in installers your track needs (`just install-ebpf`, `just install-spire`, `just install-opa`, or `just install-ollama`).

## License

Licensed under the [Apache License, Version 2.0](LICENSE). Replace `[yyyy]` and `[name of copyright owner]` in `LICENSE` with your team's details before submitting.
