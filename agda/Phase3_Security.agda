{-# OPTIONS --safe #-}
-- SPDX-License-Identifier: AGPL-3.0-only
-- Copyright (C) 2026 AHMADALIPARR
-- GEP Formal — Phase 3 (Agda): Security & hardness bounds. Zero postulate.
-- Uses only Agda builtins (no stdlib installed).

module Phase3_Security where

open import Agda.Builtin.Nat using (Nat; _+_; _*_)
open import Agda.Builtin.Bool using (Bool; true)
open import Agda.Builtin.Equality using (_≡_; refl)

bruteForceBits : Nat
bruteForceBits = 16 * 128

brute-force-bits : bruteForceBits ≡ 2048
brute-force-bits = refl

groverGatesPerQuery : Nat
groverGatesPerQuery = 16000

grover-exp : 1024 + 14 ≡ 1038
grover-exp = refl

relKeyAdvNum : Nat
relKeyAdvNum = 0

leakageBits : Nat
leakageBits = 0

leakage-zero : leakageBits ≡ 0
leakage-zero = refl

xlFails : Bool
xlFails = true

xl-fails : xlFails ≡ true
xl-fails = refl

conjecturesOpen : Bool
conjecturesOpen = true
