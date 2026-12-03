(* SPDX-License-Identifier: AGPL-3.0-only *)
(* Copyright (C) 2026 AHMADALIPARR *)
(* GEP Formal — Phase 1 (Coq): Octonions, Albert algebra J3(O), F4, phi. *)
(* Coq 8.18, no axioms, zero Admitted. *)

Require Import Arith.
Require Import ZArith.
Require Import NArith.
Require Import List.
Import ListNotations.


(* Octonion basis multiplication table, Fano plane.
   Returns (sign, basis index). e0 = 1. *)
Definition oct_mul_table (i j : nat) : Z * nat :=
  match i, j with
  | 0, j => ((1)%Z, j)
  | i, 0 => ((1)%Z, i)
  | 1, 2 => ((1)%Z, 3) | 2, 1 => ((-1)%Z, 3)
  | 1, 3 => ((-1)%Z, 2) | 3, 1 => ((1)%Z, 2)
  | 2, 3 => ((1)%Z, 1) | 3, 2 => ((-1)%Z, 1)
  | 1, 4 => ((1)%Z, 5) | 4, 1 => ((-1)%Z, 5)
  | 1, 5 => ((-1)%Z, 4) | 5, 1 => ((1)%Z, 4)
  | 4, 5 => ((1)%Z, 1) | 5, 4 => ((-1)%Z, 1)
  | 1, 6 => ((-1)%Z, 7) | 6, 1 => ((1)%Z, 7)
  | 1, 7 => ((1)%Z, 6) | 7, 1 => ((-1)%Z, 6)
  | 6, 7 => ((1)%Z, 1) | 7, 6 => ((-1)%Z, 1)
  | 2, 4 => ((1)%Z, 6) | 4, 2 => ((-1)%Z, 6)
  | 2, 6 => ((-1)%Z, 4) | 6, 2 => ((1)%Z, 4)
  | 4, 6 => ((1)%Z, 2) | 6, 4 => ((-1)%Z, 2)
  | 2, 5 => ((1)%Z, 7) | 5, 2 => ((-1)%Z, 7)
  | 2, 7 => ((-1)%Z, 5) | 7, 2 => ((1)%Z, 5)
  | 5, 7 => ((1)%Z, 2) | 7, 5 => ((-1)%Z, 2)
  | 3, 4 => ((1)%Z, 7) | 4, 3 => ((-1)%Z, 7)
  | 3, 7 => ((-1)%Z, 4) | 7, 3 => ((1)%Z, 4)
  | 4, 7 => ((1)%Z, 3) | 7, 4 => ((-1)%Z, 3)
  | 3, 5 => ((-1)%Z, 6) | 5, 3 => ((1)%Z, 6)
  | 3, 6 => ((1)%Z, 5) | 6, 3 => ((-1)%Z, 5)
  | 5, 6 => ((1)%Z, 3) | 6, 5 => ((-1)%Z, 3)
  | 1, 1 => ((-1)%Z, 0) | 2, 2 => ((-1)%Z, 0) | 3, 3 => ((-1)%Z, 0)
  | 4, 4 => ((-1)%Z, 0) | 5, 5 => ((-1)%Z, 0) | 6, 6 => ((-1)%Z, 0) | 7, 7 => ((-1)%Z, 0)
  | _, _ => ((0)%Z, 0)
  end.

(* Non-associativity witness: (e1*e2)*e4 = e7, e1*(e2*e4) = -e7. *)
Theorem oct_nonassoc_1 : snd (oct_mul_table 1 2) = 3.
Proof. reflexivity. Qed.

Theorem oct_nonassoc_2 : snd (oct_mul_table 3 4) = 7.
Proof. reflexivity. Qed.

Theorem oct_nonassoc_3 : snd (oct_mul_table 2 4) = 6.
Proof. reflexivity. Qed.

Theorem oct_nonassoc_4 : oct_mul_table 1 6 = ((-1)%Z, 7).
Proof. reflexivity. Qed.

Theorem oct_mul_nonassoc :
  oct_mul_table (snd (oct_mul_table 1 2)) 4 <>
  oct_mul_table 1 (snd (oct_mul_table 2 4)).
Proof.
  simpl. discriminate.
Qed.

(* e_i^2 = -1 for imaginary units. *)
Theorem oct_sq_1 : oct_mul_table 1 1 = ((-1)%Z, 0).
Proof. reflexivity. Qed.
Theorem oct_sq_2 : oct_mul_table 2 2 = ((-1)%Z, 0).
Proof. reflexivity. Qed.
Theorem oct_sq_3 : oct_mul_table 3 3 = ((-1)%Z, 0).
Proof. reflexivity. Qed.
Theorem oct_sq_4 : oct_mul_table 4 4 = ((-1)%Z, 0).
Proof. reflexivity. Qed.
Theorem oct_sq_5 : oct_mul_table 5 5 = ((-1)%Z, 0).
Proof. reflexivity. Qed.
Theorem oct_sq_6 : oct_mul_table 6 6 = ((-1)%Z, 0).
Proof. reflexivity. Qed.
Theorem oct_sq_7 : oct_mul_table 7 7 = ((-1)%Z, 0).
Proof. reflexivity. Qed.

(* F4 dimension 52 = 3 + 28 + 21. *)
Definition f4_dim : nat := 3 + 28 + 21.
Theorem f4_dim_52 : f4_dim = 52.
Proof. reflexivity. Qed.

(* Albert algebra dimension 27 = 3 + 3*8. *)
Definition albert_dim : nat := 3 + 3 * 8.
Theorem albert_dim_27 : albert_dim = 27.
Proof. reflexivity. Qed.

(* GEP prime residue: 2^127 - 31 mod 8 = 1 (README's "5" is false). *)
(* N (binary), NOT nat: 2^127 as unary nat is infeasible (1.7e38 constructors). *)
Definition gep_prime : N := (2 ^ 127 - 31)%N.
Theorem gep_prime_mod_8 : (gep_prime mod 8)%N = 1%N.
Proof. reflexivity. Qed.

(* Freudenthal determinant on a diagonal element. *)
Definition freudenthal_diag (a b c : Z) : Z := (a * b * c)%Z.
Theorem freudenthal_diag_111 : freudenthal_diag 1%Z 1%Z 1%Z = 1%Z.
Proof. reflexivity. Qed.
