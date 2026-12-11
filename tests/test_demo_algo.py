"""Unit tests for src/demo_algo.py."""

from __future__ import annotations

import hashlib

import pytest

from src.demo_algo import generate_payload, hash_blake2b, hash_sha256


def test_generate_payload_deterministic() -> None:
    p1 = generate_payload(1024, seed=7)
    p2 = generate_payload(1024, seed=7)
    assert len(p1) == 1024
    assert p1 == p2


def test_generate_payload_empty_and_invalid() -> None:
    assert generate_payload(0) == b""
    with pytest.raises(ValueError, match="non-negative"):
        generate_payload(-1)


def test_hash_sha256_matches_stdlib() -> None:
    payload = generate_payload(100_000)
    expected = hashlib.sha256(payload).hexdigest()
    assert hash_sha256(payload, chunk_size=16_384) == expected
    assert len(expected) == 64


def test_hash_blake2b_matches_stdlib() -> None:
    payload = generate_payload(100_000)
    expected = hashlib.blake2b(payload, digest_size=32).hexdigest()
    assert hash_blake2b(payload, chunk_size=16_384) == expected
    assert len(expected) == 64


def test_invalid_chunk_size_raises() -> None:
    with pytest.raises(ValueError, match="positive"):
        hash_sha256(b"abc", chunk_size=0)
    with pytest.raises(ValueError, match="positive"):
        hash_blake2b(b"abc", chunk_size=-8)
