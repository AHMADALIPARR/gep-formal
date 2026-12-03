# GEP Formal — Albert Algebra Cryptographic Primitive

This repository contains a multi-language formalization of the Galois Encryption Protocol (GEP). GEP is a research cryptographic construction whose hardness is intended to rest on the non-associative structure of the exceptional Jordan algebra J₃(𝕆) and the exceptional Lie group F₄.

The work is organized into four phases. Phase 1 builds the algebraic foundation (octonions, the Albert algebra, the F₄ generators, and the basic invariants). Phase 2 constructs the key schedule and the collapse operator φ. Phase 3 records concrete attack-cost calculations and states eight open hardness conjectures. Phase 4 specifies streaming evaluation, a hybrid KEM sketch, and TLS 1.3 transcript binding.

The same core facts appear in several proof assistants and in two executable languages. No language is claimed to be complete for every phase; the files that exist are listed below with a short description of what each one actually contains.

License: AGPL-3.0-only

---

## Algebraic idea (short)

A plaintext is encoded as a diagonal element of the 27-dimensional Albert algebra J₃(𝕆) — the algebra of 3×3 Hermitian matrices whose off-diagonal entries are octonions. Encryption applies a secret sequence of sixteen F₄ automorphisms (the operator φ). The result is a matrix that lives far from the diagonal subspace; that high-entropy region is called Nūn-space. Decryption applies the same sequence in reverse and recovers the original diagonal matrix only when the generator list is known.

The Freudenthal cubic determinant is preserved by every F₄ element. Consequently the algebraic structure is scrambled while a single numeric invariant remains unchanged. The security claim is that recovering the secret sequence from a public commitment is an instance of the Non-Associative Hidden Subgroup Problem for F₄, a problem for which neither classical nor quantum polynomial-time algorithms are known.

The field characteristic is the prime

```
p = 2^127 − 31
```

which satisfies p ≡ 1 (mod 8). Every language in this repository proves the congruence. An earlier claim that the residue was 5 was an arithmetic mistake and has been corrected everywhere.

---

## Repository contents

### lean/

Lean 4 developments. No Mathlib dependency. All theorems are kernel-checked; there are no `sorry`s.

- `lean/Phase1_AlbertAlgebra.lean`  
  Defines the octonion multiplication table from the Fano plane, proves the concrete non-associativity witness `(e₁·e₂)·e₄ ≠ e₁·(e₂·e₄)`, the seven imaginary squares `eᵢ² = −1`, the left and right identity laws on the basis, the dimensions `dim F₄ = 52` and `dim J₃(𝕆) = 27`, the correct residue of the GEP prime modulo 8, the generator count 16, and the Freudenthal determinant on a pure diagonal matrix.

- `lean/Phase2_KeySchedule.lean`  
  Re-states the GEP prime and its residue, defines the sixteen-generator index space, proves that every index is less than 16, records the 2048-bit total key length, models the diagonal subspace and the φ round-trip as the identity on triples, and constructs a simple public-key pair (commitment, φ(test vector)).

- `lean/Phase3_Security.lean`  
  Calculates classical brute-force cost (2^2048), the Grover exponent (approximately 2^1038), the doubly-exponential Gröbner exponent 2^(2^832), related-key advantage bound, and zero side-channel leakage. The eight cryptographic hardness claims C1–C8 are declared as propositions and are never asserted as theorems.

- `lean/Phase4_Optimization.lean`  
  Shows that a streaming evaluation of φ is definitionally equal to the batch evaluation, that the streaming state is a constant-size triple, that a toy hybrid KEM satisfies the round-trip equation, that the TLS 1.3 transcript map is injective on the pair of randoms, and that the vector widths for AVX-512 and NEON are the expected constants.

### coq/

Coq 8.18 developments. No axioms, no `Admitted`.

- `coq/Phase1_AlbertAlgebra.v`  
  The same octonion table, non-associativity witness, imaginary squares, F₄ and Albert dimensions, GEP-prime residue (using the binary type `N`), and Freudenthal diagonal determinant.

- `coq/Phase3_Security.v`  
  Parallel calculations of brute-force bits, Grover gate count, Gröbner exponent, related-key and leakage bounds, together with the eight open conjectures stated as `Prop` definitions.

- `coq/Phase4_Optimization.v`  
  Streaming-versus-batch equality, constant-size streaming state, hybrid-KEM round-trip, injective TLS transcript, and the two SIMD widths.

### agda/

Agda 2.6 developments written under `--safe` with only the built-in modules (no standard library).

- `agda/Phase1_AlbertAlgebra.agda`  
  Octonion table, non-associativity, squares, dimensions, GEP-prime residue via a hand-written power and modulus, generator count, and Freudenthal determinant. The empty type is defined locally because `Agda.Builtin.Empty` is not available in the target install.

- `agda/Phase3_Security.agda`  
  Brute-force, Grover, related-key, leakage and XL-failure constants, together with a Boolean flag recording that the conjectures remain open.

- `agda/Phase4_Optimization.agda`  
  Streaming equality, constant state size, hybrid-KEM round-trip, and the AVX-512 / NEON / octonion-lane widths.

### isabelle/

Isabelle/HOL session. Zero `sorry`, zero `oops`.

- `isabelle/ROOT`  
  Session declaration that loads the three theory files below.

- `isabelle/Phase1_AlbertAlgebra.thy`  
  Octonion multiplication defined by an exhaustive if-chain, non-associativity witness, imaginary squares, the three dimension theorems, the corrected GEP-prime residue, generator count, and the Freudenthal diagonal formula.

- `isabelle/Phase3_Security.thy`  
  Brute-force, Grover, related-key, leakage and XL constants, plus the eight open conjectures recorded as Boolean definitions.

- `isabelle/Phase4_Optimization.thy`  
  Streaming-versus-batch, constant state size, hybrid-KEM round-trip, injective TLS transcript, and the SIMD widths.

### ml/

Standard ML (MLton). Executable checks that print PASS/FAIL and exit non-zero on any failure.

- `ml/Phase1_AlbertAlgebra.sml`  
  The identical Phase-1 facts expressed as Boolean values and run by a small driver: non-associativity, seven squares, identity laws, dimensions, GEP-prime residue (via `IntInf`), generator count, and the Freudenthal test on (1,1,1).

### modula2/

Pure Modula-2 (gm2). Executable checks that print PASS/FAIL and halt on failure.

- `modula2/Phase1_AlbertAlgebra.mod`  
  The same Phase-1 facts. The GEP-prime residue is obtained with a modular exponentiation routine that never leaves the `CARDINAL` range. The driver reports the number of passed checks and aborts if any check fails.

### Other files

- `GEP-HALT-REPORT.md`  
  Record of an earlier fail-closed halt that occurred before a git remote existed. Kept for audit trail.

- `LICENSE`  
  Full text of the GNU Affero General Public License version 3.

---

## What is deliberately absent

- No Rust sources.
- No C sources.
- No Phase-2, Phase-3 or Phase-4 developments in Standard ML or Modula-2.
- No Python or other scripting languages.
- No external mathematics libraries; every formalization is self-contained.

---

## Security posture

The concrete numeric bounds (2^2048 classical, roughly 2^1038 Grover, doubly-exponential Gröbner) are proved. The eight hardness claims that would turn those numbers into a security reduction remain open conjectures. GEP is a research prototype and must not be used in production systems.

---

SPDX-License-Identifier: AGPL-3.0-only
