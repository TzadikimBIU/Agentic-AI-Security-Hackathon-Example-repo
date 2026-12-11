"""Minimal hashing prototype used by the starter benchmark pipeline.

Provides deterministic payload generation and two streaming cryptographic hash
implementations (SHA-256 and BLAKE2b) so the experiment-to-paper pipeline can
measure and plot real throughput across input sizes.
"""

from __future__ import annotations

import hashlib


def generate_payload(size_bytes: int, seed: int = 42) -> bytes:
    """Generate a deterministic byte payload of ``size_bytes`` length."""
    if size_bytes < 0:
        raise ValueError("size_bytes must be non-negative")
    if size_bytes == 0:
        return b""
    pattern = bytes((seed + i) % 256 for i in range(256))
    repeats, remainder = divmod(size_bytes, len(pattern))
    return (pattern * repeats) + pattern[:remainder]


def hash_sha256(data: bytes, chunk_size: int = 65_536) -> str:
    """Compute the hex SHA-256 digest of ``data`` in fixed-size chunks."""
    if chunk_size <= 0:
        raise ValueError("chunk_size must be positive")
    digest = hashlib.sha256()
    view = memoryview(data)
    for offset in range(0, len(view), chunk_size):
        digest.update(view[offset : offset + chunk_size])
    return digest.hexdigest()


def hash_blake2b(data: bytes, chunk_size: int = 65_536) -> str:
    """Compute the hex BLAKE2b (256-bit) digest of ``data`` in fixed-size chunks."""
    if chunk_size <= 0:
        raise ValueError("chunk_size must be positive")
    digest = hashlib.blake2b(digest_size=32)
    view = memoryview(data)
    for offset in range(0, len(view), chunk_size):
        digest.update(view[offset : offset + chunk_size])
    return digest.hexdigest()
