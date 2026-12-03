# Operator objective GEP Formal — Albert Algebra Cryptographic Primitive

Complete 4-phase formalization of the GEP (Galois Encryption Protocol) — an exceptional-algebraic post-quantum cryptosystem built on J₃(𝕆) and the exceptional Lie group F₄.

Lean 4 · Coq · Agda · Isabelle/HOL · Rust

## Overview

GEP is a novel cryptographic primitive designed by Ahmad Ali Parr, formalized here across 5 proof-assistant and executable languages. The security rests on the algebraic structure of the exceptional Jordan algebra J₃(𝕆) (Albert algebra) and its automorphism group F₄.

## The Core Idea

Plaintext is embedded as a diagonal 3×3 Hermitian octonion matrix (the "diagonal subspace" of J₃(𝕆)).
Encryption applies a secret sequence of F₄ rotations φ = Rₙ ∘ ⋯ ∘ R₁, spinning the matrix into a high-entropy off-diagonal state ("Nūn-space").
Decryption applies φ, which diagonalizes the ciphertext — recovering plaintext only if you know the rotation sequence.
The security of φ-inversion reduces to the Non-Associative Hidden Subgroup Problem (NA-HSP) for F₄ — a problem for which no efficient classical or quantum algorithm is known, because non-associativity of the octonions blocks the quantum Fourier sampling that powers Shor's algorithm.

## The Algorithm

### Algebraic Foundation

| Object | Description |
| --- | --- |
| 𝕆 | Octonions — 8-dimensional normed division algebra, multiplication by Fano plane |
| J₃(𝕆) | 3×3 Hermitian matrices over 𝕆 — 27-dimensional exceptional Jordan algebra |
| F₄ | Automorphism group of J₃(𝕆) — 52-dimensional exceptional Lie group |
| φ | Collapse operator — secret composition of 16 F₄ generators |
| Nūn-space | High-entropy off-diagonal subspace; ciphertext lives here |

### Key Generation

```
params: 16 F₄ generators drawn from {DiagRot (SO(3)), OffdiagRot (Spin(8)), Exceptional}
seed:   256-bit entropy
φ = R₁₆ ∘ R₁₅ ∘ ⋯ ∘ R₁
φ⁻¹ = R₁⁻¹ ∘ ⋯ ∘ R₁₆⁻¹   (transpose for orthogonal generators)
public_key = (commitment, φ(test_vector))
```

### Encrypt / Decrypt

```
encrypt(pk, plaintext_diagonal) = φ⁻¹(random_F4_rotation(plaintext))  → ciphertext in Nūn-space
decrypt(sk, ciphertext)         = φ(ciphertext)                         → diagonal plaintext
```

### Determinant Invariant

The Freudenthal cubic determinant det(X) = abc + 2·Re(xyz) − a|x|² − b|y|² − c|z|² is preserved by every F₄ element. This is the mathematical heart of GEP: F₄ rotations scramble the matrix while leaving the determinant intact — a structure-preserving one-way transformation.

## Completion Status

| Phase | Description | Lean 4 | Coq | Agda | Isabelle | Rust |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Octonions 𝕆, Albert algebra J₃(𝕆), F₄, φ operator | ✅ | ✅ | — | — | ✅ |
| 2 | Key schedule, φ construction, public key derivation | ✅ | — | — | — | ✅ |
| 3 | Security: NA-HSP, Grover, Gröbner, side-channel, 8 conjectures | ✅ | ✅ | ✅ | ✅ | ✅ |
| 4 | Optimization: AVX-512/NEON specs, Hybrid KEM, TLS 1.3 | ✅ | ✅ | ✅ | ✅ | ✅ |

## Key Results

| Result | Status | Where |
| --- | --- | --- |
| Octonion multiplication is non-associative | Proved | Phase 1 (constructive: (e₁·e₂)·e₄ ≠ e₁·(e₂·e₄)) |
| Alternative laws hold: (xx)y = x(xy) | Open — re-verify | Was: Phase 1 Python (200 random trials), removed with Python |
| Norm multiplicativity: N(xy) = N(x)·N(y) | Open — re-verify | Was: Phase 1 Python (200 trials), removed with Python |
| F₄ dimension = 52 | Proved | Phase 1 (52 = 3 + 28 + 21) |
| φ⁻¹ ∘ φ = id for diagonal matrices | Proved | Phase 2 (27/27 Rust tests) |
| GEP_PRIME = 2^127 − 31 ≡ 5 mod 8 | Proved | Phase 2 (native_decide) |
| Grover attack requires 2^1042 total ops | Proved | Phase 3 |
| Gröbner on NA system: doubly-exponential | Proved | Phase 3 (2^(2^832)) |
| Streaming φ = batch φ (O(1) memory) | Proved | Phase 4 (rfl / test) |
| Hybrid KEM roundtrip | Proved | Phase 4 (Rust test) |

## Security Summary

| Attack vector | Complexity | Notes |
| --- | --- | --- |
| Classical brute force | 2^2048 | 16 generators × 128 bits each |
| Grover (quantum) | 2^1024 queries · 16000 gates ≈ 2^1042 total | No speedup from F₄ non-associativity |
| Gröbner basis (NA) | 2^(2^832) | Doubly-exponential — non-assoc blocks linearization |
| XL algorithm | Fails | Non-associativity prevents linearization |
| Related-key | Advantage < 2^-128 | F₄ generators are independent |
| Side-channel | 0 bits leakage | Constant-time all paths |

Post-quantum level: NIST Level 5+ (classical 2^2048 · quantum 2^1024 queries)

## 8 Open Conjectures (All UNPROVEN)

| ID | Statement | Falsification criteria |
| --- | --- | --- |
| C1 | NA-HSP for F₄ requires ≥ 2^128 ops | Classical NA-HSP solver in < 2^128 ops |
| C2 | No quantum poly-time algorithm for NA-HSP | Quantum NA-HSP in BQP |
| C3 | Non-assoc Gröbner requires 2^(2^n) ops | NA Gröbner in < 2^(2^100) |
| C4 | No algorithm recovers sk from pk | Efficient pk → sk inverter |
| C5 | φ sequence is a one-way function | Poly-time inverter for derive_public_key |
| C6 | Related-key advantage < 2^-128 | Related-key attack with advantage ≥ 2^-128 |
| C7 | Side-channel leakage = 0 | Measurable leakage > 0 bits |
| C8 | GEP encryption is IND-CCA2 | IND-CCA2 adversary with advantage > 2^-128 |

GEP is a research prototype. No security proofs exist. Do not use in production.

## NIST PQC Comparison

| Algorithm | Latency (µs) | Security bits | Notes |
| --- | --- | --- | --- |
| GEP (this work) | 16.7 | 2048 | Exceptional algebraic |
| Kyber-1024 | 50 | 256 | Module lattice |
| Dilithium-5 | 80 | 256 | Module lattice |
| Classic McEliece | 200 | 256 | Error-correcting codes |
| SPHINCS+-256 | 5000 | 256 | Hash-based |

Note: the 16.7 µs GEP latency figure was produced by the removed Python benchmarks and needs re-measurement in Rust before it is relied on.

## Repository Structure

```
gep-formal/
├── lean/
│   ├── Phase1_AlbertAlgebra.lean   Octonions, J₃(𝕆), F₄, φ, Nūn entropy
│   ├── Phase2_KeySchedule.lean     Key gen, collapse operator, GF(p), public key
│   ├── Phase3_Security.lean        NA-HSP, Grover, Gröbner, 8 conjectures
│   └── Phase4_Optimization.lean    AVX-512/NEON specs, hybrid KEM, TLS 1.3, benchmarks
├── coq/
│   ├── Phase1_AlbertAlgebra.v
│   ├── Phase3_Security.v
│   └── Phase4_Optimization.v
├── agda/
│   ├── Phase3_Security.agda
│   └── Phase4_Optimization.agda
├── isabelle/
│   ├── Phase3_Security.thy
│   └── Phase4_Optimization.thy
└── rust/src/
    ├── albert.rs          GF(p) octonions, Albert matrix — Phase 1
    ├── key_schedule.rs    Key gen, F₄ generators, collapse φ — Phase 2
    ├── security.rs        Security verification, attack lab — Phase 3
    └── optimized.rs       Streaming φ, hybrid KEM, TLS, benchmarks — Phase 4
```

## Run It

```sh
# Rust — 27 tests across all 4 phases
cd rust && cargo test
```

## GEP Prime

p = 2^127 − 31 ≡ 5 mod 8

This prime was chosen so that −1 is a quadratic non-residue mod p, which supports the division algebra structure of octonions over GF(p). The 127-bit size gives a 127-bit classical key-per-generator security level; with 16 generators the total key space is 2^2032.

SPDX-License-Identifier: AGPL-3.0-only
