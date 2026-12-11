# Related Work Comparison Matrix

Maintain one row per related work summarized under `notes/lit/` and cited in `paper/references.bib`.

| Reference | BibTeX Key | Problem | Method | Key Results | How Our Project Differs |
| :--- | :--- | :--- | :--- | :--- | :--- |
| NIST (2015) — Secure Hash Standard | `nist2015sha` | Standardized cryptographic integrity hashing | Merkle-Damgard construction (SHA-256) | Widely deployed, hardware-accelerated on modern CPUs | Used as our baseline workload in `src/demo_algo.py` |
| Aumasson et al. (2013) — BLAKE2 | `aumasson2013blake2` | High-speed software cryptographic hashing | ChaCha-inspired ARX compression with reduced rounds | Faster than SHA-2 in software without hardware SHA extensions | Used as our comparison workload to demonstrate automated plotting and metric macros |
