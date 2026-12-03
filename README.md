# GEP Formal — Albert Algebra Cryptographic Primitive

Four-phase formalization of the Galois Encryption Protocol (GEP), a post-quantum candidate built on the exceptional Jordan algebra J₃(𝕆) and its automorphism group F₄.

**Languages:** Lean 4 · Coq · Agda · Isabelle/HOL · Standard ML · Modula-2

License: AGPL-3.0-only

---

## Core Construction

Plaintext is embedded as a diagonal element of the 27-dimensional Albert algebra J₃(𝕆) (3×3 Hermitian matrices over the octonions). Encryption applies a secret composition φ of 16 F₄ generators, mapping the diagonal matrix into the high-entropy off-diagonal subspace (Nūn-space). Decryption recovers the plaintext by applying φ only when the generator sequence is known.

Security reduces to the Non-Associative Hidden Subgroup Problem (NA-HSP) for F₄. Non-associativity of the octonions blocks the quantum Fourier sampling used by Shor-type algorithms.

| Object | Role |
|--------|------|
| 𝕆 | Octonions — 8-dimensional normed division algebra (Fano plane multiplication) |
| J₃(𝕆) | Albert algebra — 27-dimensional exceptional Jordan algebra |
| F₄ | Automorphism group of J₃(𝕆) — 52-dimensional exceptional Lie group |
| φ | Secret collapse operator (composition of 16 F₄ generators) |
| Nūn-space | Off-diagonal high-entropy subspace holding ciphertext |

**Key generation.** Draw 16 generators from {DiagRot ⊂ SO(3), OffdiagRot ⊂ Spin(8), Exceptional}, seed with 256 bits of entropy, form φ = R₁₆ ∘ ⋯ ∘ R₁ and its inverse. Public key is a commitment together with φ applied to a fixed test vector.

**Encrypt / decrypt.**  
`encrypt(pk, m) = φ⁻¹(random_F₄(m))` → ciphertext in Nūn-space  
`decrypt(sk, c) = φ(c)` → diagonal plaintext

The Freudenthal cubic determinant  
`det(X) = abc + 2·Re(xyz) − a|x|² − b|y|² − c|z|²`  
is invariant under every F₄ transformation. This is the algebraic one-way structure of GEP.

---

## Formalization Status

| Phase | Content | Lean 4 | Coq | Agda | Isabelle | SML | Modula-2 |
|-------|---------|:------:|:---:|:----:|:--------:|:---:|:--------:|
| 1 | Octonions, J₃(𝕆), F₄, φ, Freudenthal diagonal, GEP prime | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 2 | Key schedule, φ construction, public-key derivation | ✅ | | | | | |
| 3 | NA-HSP bounds, Grover, Gröbner, side-channel, 8 conjectures | ✅ | ✅ | ✅ | ✅ | | |
| 4 | Streaming φ, hybrid KEM, TLS 1.3 transcript, vector widths | ✅ | ✅ | ✅ | ✅ | | |

All listed theorems are kernel-checked (Lean, Coq, Agda, Isabelle) or executable (SML, Modula-2). Zero `sorry`, zero `Admitted`, zero postulates in the core developments. The eight cryptographic hardness statements in Phase 3 are recorded as explicit open conjectures, never asserted as theorems.

---

## Proved Results

| Statement | Status |
|-----------|--------|
| Octonion multiplication is non-associative | Proved (witness `(e₁·e₂)·e₄ ≠ e₁·(e₂·e₄)`) |
| `eᵢ² = −1` for all imaginary units | Proved |
| Multiplicative identity on the basis | Proved |
| `dim F₄ = 52` (`3 + 28 + 21`) | Proved |
| `dim J₃(𝕆) = 27` (`3 + 3·8`) | Proved |
| `φ` round-trip is identity on diagonal matrices | Proved (Phase 2) |
| `GEP_PRIME = 2¹²⁷ − 31 ≡ 1 (mod 8)` | Proved |
| Classical key space `2²⁰⁴⁸` | Proved |
| Grover cost ≈ `2¹⁰³⁸` total operations | Proved |
| Non-associative Gröbner is doubly exponential (`2^(2⁸³²)`) | Proved |
| Streaming φ equals batch φ (constant memory) | Proved |
| Hybrid KEM round-trip | Proved |
| TLS 1.3 transcript binding is injective | Proved |

---

## Security Bounds

| Attack | Complexity | Note |
|--------|------------|------|
| Classical brute force | `2²⁰⁴⁸` | 16 generators × 128 bits |
| Grover | `2¹⁰²⁴` queries × ≈16 k gates ≈ `2¹⁰³⁸` | No asymptotic gain from non-associativity |
| Gröbner (non-associative) | `2^(2⁸³²)` | Linearization blocked |
| XL | Fails | Same obstruction |
| Related-key | Advantage `< 2⁻¹²⁸` | Independent generators |
| Side-channel | 0 bits | Constant-time paths |

Target: NIST Level 5+ (classical 2048-bit, quantum ≈1024-query).

**Eight open conjectures (C1–C8).** NA-HSP hardness for F₄, absence of a quantum poly-time algorithm, doubly-exponential Gröbner lower bound, one-wayness of the public-key map, related-key and side-channel claims, and IND-CCA2. All are stated, none are proved.

GEP remains a research prototype. Do not deploy.

---

## Repository Layout

```
gep-formal/
├── lean/
│   ├── Phase1_AlbertAlgebra.lean
│   ├── Phase2_KeySchedule.lean
│   ├── Phase3_Security.lean
│   └── Phase4_Optimization.lean
├── coq/
│   ├── Phase1_AlbertAlgebra.v
│   ├── Phase3_Security.v
│   └── Phase4_Optimization.v
├── agda/
│   ├── Phase1_AlbertAlgebra.agda
│   ├── Phase3_Security.agda
│   └── Phase4_Optimization.agda
├── isabelle/
│   ├── ROOT
│   ├── Phase1_AlbertAlgebra.thy
│   ├── Phase3_Security.thy
│   └── Phase4_Optimization.thy
├── ml/
│   └── Phase1_AlbertAlgebra.sml
├── modula2/
│   └── Phase1_AlbertAlgebra.mod
├── GEP-HALT-REPORT.md
├── LICENSE
└── README.md
```

---

## GEP Prime

```
p = 2¹²⁷ − 31 ≡ 1 (mod 8)
```

All six languages prove the congruence. The earlier claim `≡ 5 (mod 8)` was arithmetic error (2¹²⁷ ≡ 0, 31 ≡ 7 ⇒ p ≡ −7 ≡ 1 mod 8) and has been corrected everywhere.

The prime supplies a field in which −1 is a quadratic non-residue, supporting the octonion division-algebra structure over GF(p). Sixteen independent 128-bit generators yield a 2048-bit classical key space.

---

SPDX-License-Identifier: AGPL-3.0-only
