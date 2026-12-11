# Aumasson et al. (2013) — BLAKE2: Simpler, Smaller, Fast as MD5

* **BibTeX Key:** `aumasson2013blake2`
* **Venue:** ACNS 2013 (standardized later in RFC 7693)

## Problem
Existing standardized hash functions (SHA-2, SHA-3) can be slower in pure software implementations than legacy hashes like MD5, creating performance barriers for high-throughput security workloads.

## Method
Refines the SHA-3 finalist BLAKE by reducing rounds, simplifying padding, optimizing rotation constants for SIMD/64-bit CPUs, and adding native keyed-hashing (MAC) and tree-hashing modes.

## Key Results
Achieves higher software throughput than SHA-256 and SHA-512 on 64-bit CPUs while maintaining high security margins.

## Limitations
On CPUs with dedicated SHA-NI hardware instructions, hardware-accelerated SHA-256 can match or exceed software BLAKE2b throughput.

## How Our Project Differs
Our starter repository is not proposing a new hash function; it uses SHA-256 and BLAKE2b side-by-side in `src/demo_algo.py` as a fast, deterministic benchmark to demonstrate the automated experiment-to-paper pipeline.
