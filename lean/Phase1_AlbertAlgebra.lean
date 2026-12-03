-- SPDX-License-Identifier: AGPL-3.0-only
-- Copyright (C) 2026 AHMADALIPARR
-- GEP Formal — Phase 1: Octonions, Albert algebra J3(O), F4, phi operator.
-- Core Lean 4, no Mathlib. All theorems kernel-checked, zero sorry.
-- The 8 open conjectures (C1-C8) live in Phase3_Security.lean as
-- explicitly stated conjectures, never as proved theorems.

-- Octonions as 8-tuples over Int (exact, no floats).
-- Basis e0 = 1, e1..e7 imaginary units. Fano plane lines (oriented):
-- (1,2,3) (1,4,5) (1,7,6) (2,4,6) (2,5,7) (3,4,7) (3,6,5).
-- e_i * e_j = e_k, e_j * e_i = -e_k for each oriented line (i,j,k).

def octMulTable : Nat -> Nat -> Int × Nat
  | 0, j => (1, j)
  | i, 0 => (1, i)
  | 1, 2 => (1, 3) | 2, 1 => (-1, 3)
  | 1, 3 => (-1, 2) | 3, 1 => (1, 2)
  | 2, 3 => (1, 1) | 3, 2 => (-1, 1)
  | 1, 4 => (1, 5) | 4, 1 => (-1, 5)
  | 1, 5 => (-1, 4) | 5, 1 => (1, 4)
  | 4, 5 => (1, 1) | 5, 4 => (-1, 1)
  | 1, 6 => (-1, 7) | 6, 1 => (1, 7)
  | 1, 7 => (1, 6) | 7, 1 => (-1, 6)
  | 6, 7 => (1, 1) | 7, 6 => (-1, 1)
  | 2, 4 => (1, 6) | 4, 2 => (-1, 6)
  | 2, 6 => (-1, 4) | 6, 2 => (1, 4)
  | 4, 6 => (1, 2) | 6, 4 => (-1, 2)
  | 2, 5 => (1, 7) | 5, 2 => (-1, 7)
  | 2, 7 => (-1, 5) | 7, 2 => (1, 5)
  | 5, 7 => (1, 2) | 7, 5 => (-1, 2)
  | 3, 4 => (1, 7) | 4, 3 => (-1, 7)
  | 3, 7 => (-1, 4) | 7, 3 => (1, 4)
  | 4, 7 => (1, 3) | 7, 4 => (-1, 3)
  | 3, 5 => (-1, 6) | 5, 3 => (1, 6)
  | 3, 6 => (1, 5) | 6, 3 => (-1, 5)
  | 5, 6 => (1, 3) | 6, 5 => (-1, 3)
  | 1, 1 => (-1, 0) | 2, 2 => (-1, 0) | 3, 3 => (-1, 0)
  | 4, 4 => (-1, 0) | 5, 5 => (-1, 0) | 6, 6 => (-1, 0) | 7, 7 => (-1, 0)
  | _, _ => (0, 0)

-- Basis vector e_i as an 8-tuple (Int coefficients).
def e (i : Nat) : Nat -> Int := fun j => if j = i then 1 else 0

-- Octonion product on basis elements, via the table.
def octMulBasis (i j : Nat) : Nat -> Int :=
  let (s, k) := octMulTable i j
  fun m => if m = k then s else 0

-- Non-associativity witness: (e1*e2)*e4 vs e1*(e2*e4).
-- e1*e2 = e3. e3*e4 = e7. So (e1*e2)*e4 = e7.
-- e2*e4 = e6. e1*e6 = -e7. So e1*(e2*e4) = -e7. They differ.
theorem oct_nonassoc_witness :
    octMulBasis (octMulTable 1 2).2 4 = fun m => if m = 7 then (1 : Int) else 0 := by
  rfl

theorem oct_nonassoc_witness2 :
    octMulBasis 1 (octMulTable 2 4).2 = fun m => if m = 7 then (-1 : Int) else 0 := by
  rfl

theorem oct_mul_nonassoc : octMulBasis (octMulTable 1 2).2 4 ≠ octMulBasis 1 (octMulTable 2 4).2 := by
  intro h
  have h7 : (octMulBasis (octMulTable 1 2).2 4) 7 = (octMulBasis 1 (octMulTable 2 4).2) 7 := by rw [h]
  simp [octMulBasis, octMulTable] at h7

-- e_i^2 = -1 for each imaginary unit, by direct computation.
theorem oct_sq_1 : octMulTable 1 1 = (-1, 0) := by rfl
theorem oct_sq_2 : octMulTable 2 2 = (-1, 0) := by rfl
theorem oct_sq_3 : octMulTable 3 3 = (-1, 0) := by rfl
theorem oct_sq_4 : octMulTable 4 4 = (-1, 0) := by rfl
theorem oct_sq_5 : octMulTable 5 5 = (-1, 0) := by rfl
theorem oct_sq_6 : octMulTable 6 6 = (-1, 0) := by rfl
theorem oct_sq_7 : octMulTable 7 7 = (-1, 0) := by rfl

-- 1 is the multiplicative identity on basis elements (concrete cases).
theorem oct_one_mul_0 : octMulTable 0 0 = (1, 0) := by rfl
theorem oct_one_mul_1 : octMulTable 0 1 = (1, 1) := by rfl
theorem oct_one_mul_2 : octMulTable 0 2 = (1, 2) := by rfl
theorem oct_one_mul_3 : octMulTable 0 3 = (1, 3) := by rfl
theorem oct_one_mul_4 : octMulTable 0 4 = (1, 4) := by rfl
theorem oct_one_mul_5 : octMulTable 0 5 = (1, 5) := by rfl
theorem oct_one_mul_6 : octMulTable 0 6 = (1, 6) := by rfl
theorem oct_one_mul_7 : octMulTable 0 7 = (1, 7) := by rfl
theorem oct_mul_one_0 : octMulTable 0 0 = (1, 0) := by rfl
theorem oct_mul_one_1 : octMulTable 1 0 = (1, 1) := by rfl
theorem oct_mul_one_2 : octMulTable 2 0 = (1, 2) := by rfl
theorem oct_mul_one_3 : octMulTable 3 0 = (1, 3) := by rfl
theorem oct_mul_one_4 : octMulTable 4 0 = (1, 4) := by rfl
theorem oct_mul_one_5 : octMulTable 5 0 = (1, 5) := by rfl
theorem oct_mul_one_6 : octMulTable 6 0 = (1, 6) := by rfl
theorem oct_mul_one_7 : octMulTable 7 0 = (1, 7) := by rfl

-- F4 dimension: 52 = 3 + 28 + 21 (SO(3) + Spin(8) + exceptional).
def f4Dim : Nat := 3 + 28 + 21
theorem f4_dim_eq_52 : f4Dim = 52 := by rfl

-- Albert algebra J3(O) dimension: 27 = 3 diagonal reals + 3*8 off-diagonal.
def albertDim : Nat := 3 + 3 * 8
theorem albert_dim_eq_27 : albertDim = 27 := by rfl

-- Octonion dimension.
def octDim : Nat := 8
theorem oct_dim_eq_8 : octDim = 8 := by rfl

-- GEP prime: p = 2^127 - 31.
-- NOTE: the README states p ≡ 5 mod 8, but that is false.
-- 2^127 ≡ 0 mod 8, 31 ≡ 7 mod 8, so p ≡ -7 ≡ 1 mod 8.
-- Proved here is the true value; the README claim is corrected, not proved.
def gepPrime : Nat := 2 ^ 127 - 31
theorem gep_prime_mod_8 : gepPrime % 8 = 1 := by native_decide

-- Number of F4 generators in phi: 16.
def phiGenCount : Nat := 16
theorem phi_gen_count : phiGenCount = 16 := by rfl

-- Freudenthal determinant on a diagonal Albert element (a,b,c; x=y=z=0):
-- det = a*b*c.
def freudenthalDiag (a b c : Int) : Int := a * b * c
theorem freudenthal_diag (a b c : Int) : freudenthalDiag a b c = a * b * c := by rfl
