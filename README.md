# GEP Formal

[![CI](https://github.com/AHMADALIPARR/gep-formal/actions/workflows/main.yml/badge.svg)](https://github.com/AHMADALIPARR/gep-formal/actions/workflows/main.yml)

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

## Mathematical background

The octonions $\mathbb{O}$ are the largest normed division algebra. By the Hurwitz theorem the only normed division algebras over $\mathbb{R}$ are $\mathbb{R}$, $\mathbb{C}$, $\mathbb{H}$, and $\mathbb{O}$, of dimensions $1$, $2$, $4$, and $8$. Each step in the Cayley–Dickson construction surrenders a property: $\mathbb{C}$ loses order, $\mathbb{H}$ loses commutativity, and $\mathbb{O}$ loses associativity. What remains is alternativity: the subalgebra generated by any two elements is associative, expressed by $(xx)y = x(xy)$ and $(yx)x = y(xx)$ for all $x, y \in \mathbb{O}$.

An octonion is written $x = x_0 e_0 + x_1 e_1 + \cdots + x_7 e_7$ with $e_0 = 1$ and $e_i^2 = -1$ for $1 \le i \le 7$. Multiplication of distinct imaginary units is governed by the Fano plane: for each oriented line $(i, j, k)$ of the seven lines

$$(1,2,3),\ (1,4,5),\ (1,7,6),\ (2,4,6),\ (2,5,7),\ (3,4,7),\ (3,6,5),$$

the products are $e_i e_j = e_k$, $e_j e_k = e_i$, $e_k e_i = e_j$, and reversing any product negates it. Non-associativity is concrete: $(e_1 e_2) e_4 = e_3 e_4 = e_7$, while $e_1 (e_2 e_4) = e_1 e_6 = -e_7$. This witness is the first theorem proved in every language in this repository.

The Albert algebra $J_3(\mathbb{O})$ consists of $3 \times 3$ Hermitian matrices over $\mathbb{O}$:

$$X = \begin{pmatrix} a & z & \bar{y} \\ \bar{z} & b & x \\ y & \bar{x} & c \end{pmatrix}, \qquad a, b, c \in \mathbb{R},\ x, y, z \in \mathbb{O}.$$

Its dimension is $3 + 3 \cdot 8 = 27$: three real diagonal entries and three octonionic off-diagonal entries. With the Jordan product $X \circ Y = \tfrac{1}{2}(XY + YX)$ it is an exceptional Jordan algebra, meaning it is not isomorphic to a Jordan algebra built from an associative algebra. The Freudenthal determinant

$$\det(X) = abc + 2\,\mathrm{Re}(xyz) - a|x|^2 - b|y|^2 - c|z|^2$$

is a cubic form on the 27-dimensional space. On a diagonal element, where $x = y = z = 0$, it reduces to $\det(X) = abc$, which is the form checked in Phase 2.

The automorphism group of $J_3(\mathbb{O})$ is the exceptional Lie group $F_4$, of dimension $52 = 3 + 28 + 21$ in the decomposition used in Phase 1. Every element of $F_4$ preserves the Jordan product, the trace form, and the Freudenthal determinant. GEP's collapse operator $\varphi$ is a secret composition of 16 such generators, $\varphi = R_{16} \circ R_{15} \circ \cdots \circ R_1$, drawn from diagonal rotations, off-diagonal rotations, and exceptional generators. Encryption moves a diagonal plaintext off the diagonal subspace; decryption applies $\varphi$ to return it. The hardness assumption is that inverting $\varphi$ without the generator sequence requires solving a hidden-subgroup-type problem in a non-associative setting, where the standard quantum Fourier sampling machinery does not directly apply. That assumption is conjecture C1/C2 below, not a theorem of this repository.

All arithmetic in the formalizations is exact. Octonions are 8-tuples over $\mathbb{Z}$, the field modulus is the prime $p = 2^{127} - 31$, and no floating-point value appears in any proof. The residue $p \equiv 1 \pmod{8}$ is proved in Phase 2; since $p \equiv 1 \pmod{4}$, $-1$ is a quadratic residue modulo $p$.

## Phase walkthrough

### Phase 1: algebra

`lean/Phase1_AlbertAlgebra.lean`, `coq/Phase1_AlbertAlgebra.v`, `agda/Phase1_AlbertAlgebra.agda`, and `isabelle/Phase1_AlbertAlgebra.thy` formalize the same core: the Fano-plane multiplication table as a function from pairs of basis indices to a sign and an index, the non-associativity witness $(e_1 e_2) e_4 = e_7 \ne -e_7 = e_1 (e_2 e_4)$, the seven identities $e_i^2 = -1$, the dimension counts $\dim F_4 = 52$ and $\dim J_3(\mathbb{O}) = 27$, and the diagonal Freudenthal determinant. The four developments are independent: the same statement proved in Lean, Coq, Agda, and Isabelle is four kernel checks of one mathematical fact, which guards against a single toolchain or encoding error silently validating a false table. The executable references `ml/Phase1_AlbertAlgebra.sml`, `modula2/Phase1_AlbertAlgebra.mod`, and `c/gep_oct.c` evaluate the same table and assert the same identities at runtime.

### Phase 2: key schedule

`lean/Phase2_KeySchedule.lean` defines the modulus $p = 2^{127} - 31$, proves $p \bmod 8 = 1$ and $p > 0$, fixes the generator count at 16 with indices taken modulo 16, and records the key-size arithmetic: a 256-bit seed expands to 16 generators of 128 bits each, $16 \cdot 128 = 2048$ bits of generator material. The diagonal determinant $\det(a, b, c) = abc$ and the diagonal roundtrip property are stated here. Phase 2 currently exists in Lean only; Coq, Agda, and Isabelle ports are open obligations.

### Phase 3: security statements

`lean/Phase3_Security.lean`, `coq/Phase3_Security.v`, `agda/Phase3_Security.agda`, and `isabelle/Phase3_Security.thy` separate what is arithmetic from what is conjectured. The arithmetic is proved: brute-force size $16 \cdot 128 = 2048$ bits; Grover query exponent $1024$ with $16000 < 2^{14}$ gates per query, giving total exponent $1024 + 14 = 1038$; the Gröbner exponent $2^{832}$ is positive, stated symbolically and never evaluated. The eight hardness conjectures C1–C8 are definitions of propositions, deliberately not theorems, so no file in this repository claims a security proof it does not contain.

### Phase 4: optimization specifications

`lean/Phase4_Optimization.lean`, `coq/Phase4_Optimization.v`, `agda/Phase4_Optimization.agda`, and `isabelle/Phase4_Optimization.thy` specify the streaming form of $\varphi$ (state is a fixed triple, $O(1)$ memory, streaming equals batch), the hybrid KEM roundtrip $\mathrm{decap}(\mathrm{encap}(ss)) = ss$, TLS 1.3 transcript binding injectivity on the client/server random pair, and the vector widths relevant to an octonion implementation: 8 lanes, AVX-512 width 512, NEON width 128. These are specifications with proved roundtrip properties, not a benchmarked implementation; no latency figure is published.

## File-by-file index

| Path | Lines | Contents |
| --- | ---: | --- |
| `lean/Phase1_AlbertAlgebra.lean` | 118 | Fano table, non-associativity, $e_i^2 = -1$, dimensions |
| `lean/Phase2_KeySchedule.lean` | 44 | $p = 2^{127} - 31$, $p \equiv 1 \pmod 8$, key-size arithmetic |
| `lean/Phase3_Security.lean` | 57 | Brute-force/Grover/Gröbner exponents, conjectures C1–C8 |
| `lean/Phase4_Optimization.lean` | 40 | Streaming $\varphi$, KEM roundtrip, TLS transcript |
| `coq/Phase1_AlbertAlgebra.v` | 100 | Phase 1 in Coq 8.18 |
| `coq/Phase3_Security.v` | 58 | Phase 3 in Coq 8.18 |
| `coq/Phase4_Optimization.v` | 48 | Phase 4 in Coq 8.18 |
| `agda/Phase1_AlbertAlgebra.agda` | 171 | Phase 1 in Agda, builtins only |
| `agda/Phase3_Security.agda` | 41 | Phase 3 in Agda |
| `agda/Phase4_Optimization.agda` | 53 | Phase 4 in Agda |
| `isabelle/Phase1_AlbertAlgebra.thy` | 135 | Phase 1 in Isabelle/HOL |
| `isabelle/Phase3_Security.thy` | 59 | Phase 3 in Isabelle/HOL |
| `isabelle/Phase4_Optimization.thy` | 55 | Phase 4 in Isabelle/HOL |
| `isabelle/ROOT` | — | Isabelle session definition |
| `c/gep_oct.h` | 13 | `oct_t`, basis product, norm, multiply, prime residue |
| `c/gep_oct.c` | 42 | C11 Fano-plane implementation |
| `c/gep_test.c` | 37 | C11 checks: table identities, non-associativity, residue |
| `ml/Phase1_AlbertAlgebra.sml` | 154 | Phase 1 executable checks in Standard ML |
| `modula2/Phase1_AlbertAlgebra.mod` | 169 | Phase 1 executable checks in Modula-2 |
| `hardware/aes_custom.sv` | 189 | AES-128 RTL, CUSTOM_TWEAK in key schedule |
| `hardware/tb.sv` | 21 | RTL testbench, known-answer check |
| `hardware/model.c` | 46 | C reference model and KAT |
| `hardware/boomerang.c` | 29 | S-box metric screening |
| `hardware/minibox.c` | 37 | 4-bit mini-box candidate screening |
| `hardware/Makefile` | 28 | `make -C hardware` runs sim and screening |
| `hardware/SBOM.cdx.json` | — | CycloneDX 1.5 software bill of materials |
| `GEP-HALT-REPORT.md` | — | Halt conditions and gate record for the formalization |
| `LICENSE` | — | AGPL-3.0-only |

## Hardware: AES core and the S-box tweak

`hardware/aes_custom.sv` is a synthesizable AES-128 encryption core: 10 rounds, 128-bit state held as a $4 \times 4$ byte matrix, SubBytes through the standard AES S-box lookup table, ShiftRows, MixColumns over $\mathrm{GF}(2^8)$ with the AES polynomial $x^8 + x^4 + x^3 + x + 1$, and AddRoundKey each round. The one deviation from FIPS 197 is the tweak: a parameter `CUSTOM_TWEAK = 8'hA5` is XORed into every round constant during key expansion,

$$\mathrm{Rcon}'_i = \mathrm{Rcon}_i \oplus \mathtt{0xA5}, \qquad i = 1, \dots, 10.$$

The S-box itself is untouched. That placement decides the security analysis: the tweak changes the key schedule, so the cipher is AES under a different round-key derivation, and every S-box metric is exactly the AES value. Measured by `hardware/boomerang.c` over all $256 \times 256$ input pairs: differential uniformity $\mathrm{DDT}_{\max} = 4$, linear bias $\mathrm{LAT}_{\max} = 32$, algebraic degree $7$, boomerang uniformity $6$, zero fixed points. Affine input/output XOR tweaks of the S-box, alternative inversion exponents, and alternative irreducible polynomials were screened and are metric-identical, as affine-equivalence invariance predicts. A genuinely different S-box requires a non-affine-equivalent construction; the 4-bit mini-box candidates in `hardware/minibox.c` (PRESENT/GIFT layers with interleave, reverse, and rotate permutations) measured $\mathrm{DDT}_{\max}$ between $12$ and $128$ and were rejected.

```
  plaintext 00112233 44556677 8899aabb ccddeeff     key 00010203 04050607 08090a0b 0c0d0e0f
            |                                          |
            v                                          v
  +------------------------------------------------+   +-------------------------------+
  | state matrix (column-major)                    |   | key expansion                 |
  |                                                |   |                               |
  |   +----+----+----+----+                        |   |  w[i] = w[i-4] ^ f(w[i-1])    |
  |   | 00 | 44 | 88 | cc |                        |   |  f = SubWord(RotWord) ^ Rcon' |
  |   +----+----+----+----+                        |   |                               |
  |   | 11 | 55 | 99 | dd |                        |   |  Rcon'_i = Rcon_i ^ 0xA5      |
  |   +----+----+----+----+      <---- round keys -|   |            ^^^^^^^^^^^^^      |
  |   | 22 | 66 | aa | ee |                        |   |            CUSTOM_TWEAK       |
  |   +----+----+----+----+                        |   +-------------------------------+
  |   | 33 | 77 | bb | ff |                        |
  |   +----+----+----+----+                        |   S-box: standard AES LUT
  |                                                |   S(x) = A . x^-1 ^ 0x63
  |  round 0:        AddRoundKey                   |   in GF(2^8), poly 0x11b
  |  rounds 1..9:    SubBytes -> ShiftRows         |
  |                  -> MixColumns -> AddRoundKey  |
  |  round 10:       SubBytes -> ShiftRows         |
  |                  -> AddRoundKey                |
  +------------------------------------------------+
            |
            v
  ciphertext 6fbe316b 1bbd0395 e6308b3d ca51edb4   (tweak 0xA5)
  ciphertext 69c4e0d8 6a7b0430 d8cdb780 70b4c55a   (tweak 0x00, FIPS 197 KAT)
```

Synthesis: the RTL uses a plain synthesizable SystemVerilog subset (no vendor primitives, no latches by construction, one clock, synchronous state register), so it maps to any FPGA or ASIC flow. No simulator is pinned: Icarus Verilog 12.0 produced the recorded evidence (`iverilog -g2012`), and Verilator, Vivado xsim, or Quartus run the same testbench. `make -C hardware` compiles the RTL, runs the known-answer test, and builds the three C screening programs.

| Check | Command | Result |
| --- | --- | --- |
| RTL known answer | `iverilog -g2012 hardware/aes_custom.sv hardware/tb.sv` | `CT=6fbe316b1bbd0395e6308b3dca51edb4 MATCH` |
| C reference KAT | `gcc -O2 hardware/model.c` | standard AES `69c4e0d8...` match, tweak CT match |
| S-box metrics | `gcc -O2 hardware/boomerang.c` | DDTmax 4, LATmax 32, degree 7, boomerang 6 |
| Mini-box screen | `gcc -O2 hardware/minibox.c` | best candidate DDTmax 12, rejected |

These are correctness and metric results, not timing benchmarks: no clock frequency, area, or throughput figure is claimed until the core is synthesized on a named target.

## SBOM

`hardware/SBOM.cdx.json` is a CycloneDX 1.5 software bill of materials for the hardware directory. It lists every file as a component with its SHA-256 hash and AGPL-3.0-only license, records the dependency of the testbench on the RTL, and names the verified tool versions (Icarus Verilog 12.0, gcc 13.3.0) as evidence rather than requirements. There are no third-party components: every file is original to this repository, so the SBOM exists to make that auditable and to pin the exact bytes the verification results were produced from. If a hash in the SBOM does not match the file in the tree, the recorded results do not apply to that file.

## Design rules

The repository follows four rules. First, exact arithmetic only: integers and finite fields, no floating point in any proof or reference. Second, zero escape hatches: no `sorry` in Lean, no `Admitted` in Coq, no `postulate` in Agda; a statement that is not proved is labeled a conjecture or an open obligation. Third, compiler evidence over attestation: the verification table records exit codes from named toolchains, and a row is added only after the command has run. Fourth, no benchmark without a measurement: earlier latency figures produced by a removed Python reference were withdrawn rather than carried forward, and none is republished until re-measured in a compiled implementation.

## Key generation, encryption, decryption

Key generation draws 16 generators of $F_4$ from a 256-bit seed. Each generator carries 128 bits of choice, so the generator sequence $\varphi = R_{16} \circ \cdots \circ R_1$ ranges over a space of $2^{2048}$ sequences before seed expansion is taken into account; the effective security is bounded by the seed and by conjecture C4, not by the raw sequence count, and the repository states both numbers rather than conflating them. The public key is a commitment together with the image of a fixed test vector under $\varphi$. The secret key is the generator sequence itself, from which $\varphi^{-1} = R_1^{-1} \circ \cdots \circ R_{16}^{-1}$ is computed directly, since each generator is orthogonal and its inverse is its transpose.

Encryption embeds the plaintext as a diagonal element $D$ of $J_3(\mathbb{O})$, applies a fresh random $F_4$ rotation, and then applies $\varphi^{-1}$, producing a ciphertext with nonzero off-diagonal octonionic entries. Decryption applies $\varphi$, which returns the rotated diagonal element, and reads the plaintext from the diagonal. Correctness of the roundtrip on diagonal elements is the Phase 2 property; it is a statement about the group action, not about secrecy. Secrecy rests entirely on the conjectures: that recovering the generator sequence from public data (C4), inverting $\varphi$ (C5), or solving the underlying hidden-subgroup problem classically (C1) or quantumly (C2) is infeasible, and that the resulting scheme is IND-CCA2 (C8). None of these is proved here, and the Phase 3 files are structured so that they cannot be mistaken for theorems: each conjecture is a named proposition with no proof term.

The determinant invariant cuts both ways and is worth stating plainly. Because every $F_4$ element preserves $\det(X)$, the ciphertext determinant equals the plaintext determinant, so $\det$ is a known invariant an attacker can compute from either side. In the diagonal embedding $\det(D) = abc$, so one cubic equation in the plaintext entries leaks by design. Any production descendant of this construction must either mask the determinant or prove that the leaked equation is harmless under the chosen encoding; the current formalization records the invariant and does not claim the leak is closed.

## Verification methodology

Each language development is checked by its own kernel. Lean files use core Lean 4 with no Mathlib import, so every theorem depends only on the Lean kernel and the definitions in the file. Coq files target Coq 8.18 and close with no axioms. Agda files run under `--safe` with builtins only, which rejects postulates and unsafe pragmas at load time; they must be checked from inside `agda/` so that module names resolve to file names. The Isabelle session is defined by `isabelle/ROOT`. Executable references in C11, Standard ML, and Modula-2 assert the same basis identities at runtime, giving a differential check between the proved table and three independent implementations of it.

The same mathematical statement appearing in four proof assistants is deliberate redundancy. A sign error in the Fano table, for example, would have to be made identically in Lean, Coq, Agda, and Isabelle, and then also match the C, ML, and Modula-2 tables, to survive undetected. Conversely, the redundancy has a known limit: all seven encodings descend from one table written by one author, so agreement proves consistency of transcription, not correctness of the original choice of Fano orientation. The orientation used here is the standard one listed in the background section, and the non-associativity witness fixes it up to isomorphism.

Two historical corrections are recorded in the files themselves. The prime residue was originally stated as $p \equiv 5 \pmod 8$; that is false, since $2^{127} \equiv 0 \pmod 8$ and $31 \equiv 7 \pmod 8$ give $p \equiv 1 \pmod 8$, and the formalizations prove the true value. Evidence for the alternative laws and norm multiplicativity originally came from randomized trials in a Python reference; when that reference was removed, the claims were downgraded to open obligations instead of being carried as results. Both corrections follow the same rule: a claim whose evidence disappears is withdrawn, not preserved.

## License

Dual-licensed:

- **AGPL-3.0-only** — see [LICENSE](LICENSE). Every source file carries the `SPDX-License-Identifier: AGPL-3.0-only` header.
- **SNAPKITTY OPAQUE SOURCE LICENSE v1.0** (`LicenseRef-Sovereign-Leviathan-SL-AGPL3-001`) — see [LICENSE-SNAPKITTY](LICENSE-SNAPKITTY). Copyright © 2026 SnapKitty West.

You may use this repository under either license. The SNAPKITTY OPAQUE SOURCE LICENSE is the governing license for the SnapKitty West distribution of this work and covers the software, source code, documentation, mathematical constructions, computational methods, hardware descriptions, models, and other artifacts distributed with it. Where the two licenses differ, the terms of the license you elect apply to your use; electing one does not grant rights under the other.

### Licensing contact

For commercial licensing, alternative terms, or questions about which license applies to your use:

**A. Parr** — [A.parr@belespritdaccord.uk](mailto:A.parr@belespritdaccord.uk)

SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
