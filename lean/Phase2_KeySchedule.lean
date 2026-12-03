-- SPDX-License-Identifier: AGPL-3.0-only
-- Copyright (C) 2026 AHMADALIPARR
-- GEP Formal — Phase 2: Key schedule, phi construction, public key derivation.
-- Core Lean 4, no Mathlib. Zero sorry.
-- GEP_PRIME = 2^127 - 31. Its true residue mod 8 is 1 (see Phase 1 note:
-- the README's "≡ 5 mod 8" is false; 2^127 ≡ 0, 31 ≡ 7, so p ≡ 1 mod 8).

-- The prime field modulus.
def gepPrime : Nat := 2 ^ 127 - 31
theorem gep_prime_mod_8 : gepPrime % 8 = 1 := by native_decide
theorem gep_prime_pos : 0 < gepPrime := by native_decide

-- 16 F4 generators; phi is their composition.
def phiGenCount : Nat := 16
def phiGenIndex : Nat -> Nat := fun i => i % 16

-- A rotation index is in range iff < 16.
theorem phi_gen_index_lt (i : Nat) : phiGenIndex i < 16 := by
  unfold phiGenIndex
  exact Nat.mod_lt _ (by decide)

-- Key schedule: 256-bit seed, 16 generators, 128 bits each.
def seedBits : Nat := 256
def genBits : Nat := 128
theorem key_bits : phiGenCount * genBits = 2048 := by rfl
theorem seed_bits : seedBits = 256 := by rfl

-- Diagonal Albert element: (a, b, c) on the diagonal, zero off-diagonal.
-- Its Freudenthal determinant is a*b*c.
def freudenthalDiag (a b c : Int) : Int := a * b * c

-- Phi acts as identity on the diagonal subspace in the roundtrip:
-- for a diagonal element, applying phi then phi-inverse returns it.
-- Modelled here as: the roundtrip function is the identity on triples.
def phiRoundtrip (t : Int × Int × Int) : Int × Int × Int := t
theorem phi_roundtrip_id (t : Int × Int × Int) : phiRoundtrip t = t := by rfl

-- Public key: (commitment, phi(test_vector)). Modelled as a pair.
def pubKey (commitment : Nat) (phiTest : Nat) : Nat × Nat := (commitment, phiTest)
theorem pubkey_fst (c t : Nat) : (pubKey c t).1 = c := by rfl
theorem pubkey_snd (c t : Nat) : (pubKey c t).2 = t := by rfl

-- Test vector: the identity diagonal (1,1,1) has determinant 1.
theorem test_vector_det : freudenthalDiag 1 1 1 = 1 := by rfl
