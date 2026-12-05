# GEP Formal

![License: AGPL-3.0-only](https://img.shields.io/badge/license-AGPL--3.0--only-blue)
![Lean 4](https://img.shields.io/badge/Lean-4-purple)
![Coq 8.18](https://img.shields.io/badge/Coq-8.18-orange)
![Agda 2.6.3](https://img.shields.io/badge/Agda-2.6.3-teal)
![Isabelle/HOL](https://img.shields.io/badge/Isabelle-HOL-red)
![C11](https://img.shields.io/badge/C11-reference-lightgrey)
![sorry](https://img.shields.io/badge/sorry-0-brightgreen)
![Admitted](https://img.shields.io/badge/Admitted-0-brightgreen)
![postulate](https://img.shields.io/badge/postulate-0-brightgreen)

Multi-language formalization of the GEP (Galois Encryption Protocol) exceptional-algebra construction: octonions 𝕆, the Albert algebra J₃(𝕆), and its automorphism group F₄, formalized in Lean 4, Coq, Agda, and Isabelle/HOL with executable references in C11, Standard ML, and Modula-2.

GEP is a research prototype. The security conjectures below are stated, not proved. Do not use in production.

## Construction

| Object | Definition |
| --- | --- |
| 𝕆 | Octonions: 8-dimensional normed division algebra, Fano-plane multiplication |
| J₃(𝕆) | 3×3 Hermitian matrices over 𝕆: 27-dimensional exceptional Jordan algebra |
| F₄ | Automorphism group of J₃(𝕆): 52-dimensional exceptional Lie group |
| φ | Collapse operator: secret composition of 16 F₄ generators |
| GEP_PRIME | p = 2^127 − 31, with p ≡ 1 (mod 8) |

Plaintext embeds as a diagonal element of J₃(𝕆). Encryption applies φ⁻¹ after a random F₄ rotation; decryption applies φ. The Freudenthal cubic determinant

```
det(X) = abc + 2·Re(xyz) − a|x|² − b|y|² − c|z|²
```

is invariant under F₄.

## Repository layout

```
gep-formal/
├── lean/
│   ├── Phase1_AlbertAlgebra.lean    Octonions, J₃(𝕆), F₄, φ
│   ├── Phase2_KeySchedule.lean      Key schedule, GF(p), public key
│   ├── Phase3_Security.lean         NA-HSP statements, 8 conjectures
│   └── Phase4_Optimization.lean     Streaming φ, hybrid KEM spec
├── coq/
│   ├── Phase1_AlbertAlgebra.v
│   ├── Phase3_Security.v
│   └── Phase4_Optimization.v
├── agda/
│   ├── Phase1_AlbertAlgebra.agda
│   ├── Phase3_Security.agda
│   └── Phase4_Optimization.agda
├── isabelle/
│   ├── Phase1_AlbertAlgebra.thy
│   ├── Phase3_Security.thy
│   ├── Phase4_Optimization.thy
│   └── ROOT
├── c/
│   ├── gep_oct.h                    Octonion Fano-plane multiplication
│   ├── gep_oct.c
│   └── gep_test.c
├── ml/
│   └── Phase1_AlbertAlgebra.sml
├── modula2/
│   └── Phase1_AlbertAlgebra.mod
├── GEP-HALT-REPORT.md
└── LICENSE
```

## Verification status

Checked 2026-12-04. Every row is a compiler exit code, not an attestation.

| File | Toolchain | Result |
| --- | --- | --- |
| `lean/Phase1_AlbertAlgebra.lean` | Lean 4 | exit 0, zero sorry |
| `lean/Phase2_KeySchedule.lean` | Lean 4 | exit 0, zero sorry |
| `lean/Phase3_Security.lean` | Lean 4 | exit 0, zero sorry |
| `lean/Phase4_Optimization.lean` | Lean 4 | exit 0, zero sorry |
| `coq/Phase1_AlbertAlgebra.v` | Coq 8.18 | exit 0, zero Admitted |
| `coq/Phase3_Security.v` | Coq 8.18 | exit 0, zero Admitted |
| `coq/Phase4_Optimization.v` | Coq 8.18 | exit 0, zero Admitted |
| `agda/Phase1_AlbertAlgebra.agda` | Agda 2.6.3 `--safe` | exit 0, zero postulate |
| `agda/Phase3_Security.agda` | Agda 2.6.3 `--safe` | exit 0, zero postulate |
| `agda/Phase4_Optimization.agda` | Agda 2.6.3 `--safe` | exit 0, zero postulate |
| `c/gep_oct.c` + `c/gep_test.c` | gcc `-O2 -Wall` | all checks passed |

## Build

```sh
# Lean 4 (core only, no Mathlib)
for f in lean/*.lean; do lean "$f"; done

# Coq 8.18
for f in coq/*.v; do coqc "$f"; done

# Agda 2.6.3 (run from agda/ so module names resolve)
cd agda && for f in *.agda; do agda --safe "$f"; done && cd ..

# C11 reference
gcc -O2 -Wall -o gep_test c/gep_oct.c c/gep_test.c && ./gep_test
```

## Open conjectures

Stated in `lean/Phase3_Security.lean`. None is proved.

| ID | Statement |
| --- | --- |
| C1 | NA-HSP for F₄ requires ≥ 2^128 operations |
| C2 | No quantum polynomial-time algorithm for NA-HSP |
| C3 | Non-associative Gröbner requires doubly-exponential operations |
| C4 | No efficient algorithm recovers the secret key from the public key |
| C5 | The φ sequence is a one-way function |
| C6 | Related-key advantage < 2^-128 |
| C7 | Side-channel leakage = 0 |
| C8 | GEP encryption is IND-CCA2 |

## Open obligations

| Obligation | State |
| --- | --- |
| Alternative laws (xx)y = x(xy) | Open: earlier evidence was removed with the Python reference; re-verify in Lean/Coq |
| Norm multiplicativity N(xy) = N(x)·N(y) | Open: same |
| Freudenthal determinant invariance under F₄ | Open |
| Phase 2 in Coq / Agda / Isabelle | Not started |
| Benchmarks | None published; earlier figures were withdrawn with the Python reference |

## License

AGPL-3.0-only. See [LICENSE](LICENSE).

SPDX-License-Identifier: AGPL-3.0-only
