# Computational specification

## Algebra

Represent a basis product by a signed basis index (s,k), with indices 0 through 7 and e0 the identity. Imaginary units square to minus e0. The oriented triples are (1,2,3), (1,4,5), (1,7,6), (2,4,6), (2,5,7), (3,4,7), (3,6,5). Cyclic multiplication follows the oriented triples; reversing operands reverses sign for distinct imaginary units. General multiplication is bilinear and must retain parentheses. The witness (e1 e2)e4 = e7 while e1(e2 e4) = -e7 rules out associativity.

The intended Albert-algebra dimension is 27, and the F4 dimension count is 52. For a diagonal triple (a,b,c), the determinant model is abc. The general Freudenthal cubic and F4 construction described in README are mathematical context; dimension arithmetic is not a proof of a complete group implementation.

## Key model

lean/Phase2_KeySchedule.lean defines p = 2^127 - 31, proves positivity and p mod 8 = 1, and indexes 16 generators modulo 16. These statements do not prove primality. A 256-bit seed and sixteen 128-bit choices describe key-size arithmetic, not 2048 bits of effective security. phiRoundtrip is the identity on integer triples; its theorem is about that definition, not a verified encryption implementation. pubKey constructs a pair.

## Security and optimization

The research questions C1–C8 concern hardness, key recovery, inversion, related-key resistance, leakage and chosen-ciphertext security. The Lean source names these questions through definitions of True with explanatory comments; they do not formalize the commented hardness statements. Constant-valued leakage and XL definitions likewise prove only properties of their definitions. Phase4's identity streaming models, pair-based KEM and pair transcript are specifications; they do not implement a secure KEM or a TLS transcript hash.

## Hardware

The AES baseline uses 128-bit blocks and keys, ten rounds, the AES S-box and GF(2^8) polynomial 0x11b. A5 is XORed into the key expansion round constants; it is not an S-box change. For plaintext 00112233445566778899aabbccddeeff and key 000102030405060708090a0b0c0d0e0f, the expected A5 ciphertext is 6fbe316b1bbd0395e6308b3dca51edb4; standard tweak-zero AES expects 69c4e0d86a7b0430d8cdb78070b4c55a.

## Admission invariant

An approved artifact must be bound to a source revision, toolchain and independently checked evidence. A missing result cannot be treated as a successful result. See [RELEASE.md](RELEASE.md).
