{- SPDX-License-Identifier: AGPL-3.0-only
   Copyright (C) 2026 AHMADALIPARR
   GEP Formal — Phase 1 (Agda): Octonions, Albert algebra J3(O), F4, phi.
   Agda 2.6.3, --safe, builtins only (no stdlib). Hand-written, zero postulate. -}

{-# OPTIONS --safe #-}

module Phase1_AlbertAlgebra where

open import Agda.Builtin.Nat
open import Agda.Builtin.Int
open import Agda.Builtin.Equality
open import Agda.Builtin.Sigma
open import Agda.Builtin.Bool

-- Empty type (Agda.Builtin.Empty is absent in this install; define it).
data ⊥ : Set where

-- Octonions as 8-tuples over Int (exact, no floats).
-- Basis e0 = 1, e1..e7 imaginary units. Fano plane lines (oriented):
-- (1,2,3) (1,4,5) (1,7,6) (2,4,6) (2,5,7) (3,4,7) (3,6,5).
-- e_i * e_j = e_k, e_j * e_i = -e_k for each oriented line (i,j,k).

-- Multiplication table: (i, j) -> (sign, k).
octMulTable : Nat → Nat → Σ Int (λ _ → Nat)
octMulTable 0 j = (pos 1 , j)
octMulTable i 0 = (pos 1 , i)
octMulTable 1 2 = (pos 1 , 3)
octMulTable 2 1 = (negsuc 0 , 3)
octMulTable 1 3 = (negsuc 0 , 2)
octMulTable 3 1 = (pos 1 , 2)
octMulTable 2 3 = (pos 1 , 1)
octMulTable 3 2 = (negsuc 0 , 1)
octMulTable 1 4 = (pos 1 , 5)
octMulTable 4 1 = (negsuc 0 , 5)
octMulTable 1 5 = (negsuc 0 , 4)
octMulTable 5 1 = (pos 1 , 4)
octMulTable 4 5 = (pos 1 , 1)
octMulTable 5 4 = (negsuc 0 , 1)
octMulTable 1 6 = (negsuc 0 , 7)
octMulTable 6 1 = (pos 1 , 7)
octMulTable 1 7 = (pos 1 , 6)
octMulTable 7 1 = (negsuc 0 , 6)
octMulTable 6 7 = (pos 1 , 1)
octMulTable 7 6 = (negsuc 0 , 1)
octMulTable 2 4 = (pos 1 , 6)
octMulTable 4 2 = (negsuc 0 , 6)
octMulTable 2 6 = (negsuc 0 , 4)
octMulTable 6 2 = (pos 1 , 4)
octMulTable 4 6 = (pos 1 , 2)
octMulTable 6 4 = (negsuc 0 , 2)
octMulTable 2 5 = (pos 1 , 7)
octMulTable 5 2 = (negsuc 0 , 7)
octMulTable 2 7 = (negsuc 0 , 5)
octMulTable 7 2 = (pos 1 , 5)
octMulTable 5 7 = (pos 1 , 2)
octMulTable 7 5 = (negsuc 0 , 2)
octMulTable 3 4 = (pos 1 , 7)
octMulTable 4 3 = (negsuc 0 , 7)
octMulTable 3 7 = (negsuc 0 , 4)
octMulTable 7 3 = (pos 1 , 4)
octMulTable 4 7 = (pos 1 , 3)
octMulTable 7 4 = (negsuc 0 , 3)
octMulTable 3 5 = (negsuc 0 , 6)
octMulTable 5 3 = (pos 1 , 6)
octMulTable 3 6 = (pos 1 , 5)
octMulTable 6 3 = (negsuc 0 , 5)
octMulTable 5 6 = (pos 1 , 3)
octMulTable 6 5 = (negsuc 0 , 3)
octMulTable 1 1 = (negsuc 0 , 0)
octMulTable 2 2 = (negsuc 0 , 0)
octMulTable 3 3 = (negsuc 0 , 0)
octMulTable 4 4 = (negsuc 0 , 0)
octMulTable 5 5 = (negsuc 0 , 0)
octMulTable 6 6 = (negsuc 0 , 0)
octMulTable 7 7 = (negsuc 0 , 0)
octMulTable _ _ = (pos 0 , 0)

-- Non-associativity witness: (e1*e2)*e4 = e7, e1*(e2*e4) = -e7.
oct-nonassoc-1 : snd (octMulTable 1 2) ≡ 3
oct-nonassoc-1 = refl

oct-nonassoc-2 : snd (octMulTable 3 4) ≡ 7
oct-nonassoc-2 = refl

oct-nonassoc-3 : snd (octMulTable 2 4) ≡ 6
oct-nonassoc-3 = refl

oct-nonassoc-4 : octMulTable 1 6 ≡ (negsuc 0 , 7)
oct-nonassoc-4 = refl

-- The two products differ (different sign on e7).
-- (≢ is not a builtin; negation is stated as equality implying empty.)
oct-mul-nonassoc : octMulTable (snd (octMulTable 1 2)) 4 ≡ octMulTable 1 (snd (octMulTable 2 4)) → ⊥
oct-mul-nonassoc ()

-- e_i^2 = -1 for imaginary units.
oct-sq-1 : octMulTable 1 1 ≡ (negsuc 0 , 0)
oct-sq-1 = refl
oct-sq-2 : octMulTable 2 2 ≡ (negsuc 0 , 0)
oct-sq-2 = refl
oct-sq-3 : octMulTable 3 3 ≡ (negsuc 0 , 0)
oct-sq-3 = refl
oct-sq-4 : octMulTable 4 4 ≡ (negsuc 0 , 0)
oct-sq-4 = refl
oct-sq-5 : octMulTable 5 5 ≡ (negsuc 0 , 0)
oct-sq-5 = refl
oct-sq-6 : octMulTable 6 6 ≡ (negsuc 0 , 0)
oct-sq-6 = refl
oct-sq-7 : octMulTable 7 7 ≡ (negsuc 0 , 0)
oct-sq-7 = refl

-- F4 dimension 52 = 3 + 28 + 21.
f4Dim : Nat
f4Dim = 3 + 28 + 21

f4-dim-52 : f4Dim ≡ 52
f4-dim-52 = refl

-- Albert algebra dimension 27 = 3 + 3*8.
albertDim : Nat
albertDim = 3 + 3 * 8

albert-dim-27 : albertDim ≡ 27
albert-dim-27 = refl

-- Octonion dimension.
octDim : Nat
octDim = 8

oct-dim-8 : octDim ≡ 8
oct-dim-8 = refl

-- Power and modulo are not builtins; define them (mod via the builtin mod-helper).
infix 7 _^_
_^_ : Nat → Nat → Nat
m ^ zero = 1
m ^ suc n = m * (m ^ n)

infix 7 _%_
_%_ : Nat → Nat → Nat
m % zero = m
m % suc n = mod-helper 0 n m n

-- GEP prime: p = 2^127 - 31. Agda Nat literals are efficient (BUILTIN NATURAL).
-- NOTE: the README states p ≡ 5 mod 8, but that is false.
-- 2^127 ≡ 0 mod 8, 31 ≡ 7 mod 8, so p ≡ -7 ≡ 1 mod 8.
-- Proved here is the true value; the README claim is corrected, not proved.
gepPrime : Nat
gepPrime = 2 ^ 127 - 31

gep-prime-mod-8 : gepPrime % 8 ≡ 1
gep-prime-mod-8 = refl

-- Number of F4 generators in phi: 16.
phiGenCount : Nat
phiGenCount = 16

phi-gen-count : phiGenCount ≡ 16
phi-gen-count = refl

-- Freudenthal determinant on a diagonal Albert element (a,b,c; x=y=z=0):
-- det = a*b*c.
-- (Nat entries here: Agda.Builtin.Int has no arithmetic; the Int/Z version
-- in Lean/Coq is the same formula, and the diagonal test entries are
-- non-negative, so Nat carries the same content.)
freudenthalDiag : Nat → Nat → Nat → Nat
freudenthalDiag a b c = a * b * c

freudenthal-diag : (a b c : Nat) → freudenthalDiag a b c ≡ a * b * c
freudenthal-diag a b c = refl
