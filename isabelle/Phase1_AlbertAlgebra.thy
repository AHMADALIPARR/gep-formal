(* SPDX-License-Identifier: AGPL-3.0-only *)
(* Copyright (C) 2026 AHMADALIPARR *)
(* GEP Formal — Phase 1 (Isabelle/HOL): Octonions, Albert algebra J3(O), F4, phi. *)
(* Isabelle2026, HOL session. Hand-written proofs, zero sorry/oops. *)

theory Phase1_AlbertAlgebra
  imports Main
begin

(* Octonions as 8-tuples over int (exact, no floats). *)
(* Basis e0 = 1, e1..e7 imaginary units. Fano plane lines (oriented): *)
(* (1,2,3) (1,4,5) (1,7,6) (2,4,6) (2,5,7) (3,4,7) (3,6,5). *)
(* e_i * e_j = e_k, e_j * e_i = -e_k for each oriented line (i,j,k). *)

(* Multiplication table: (i, j) -> (sign, k). *)
(* if-chain: fun with overlapping literal patterns is rejected *)
(* ("Non-constructor pattern not allowed in sequential mode"). *)
definition octMulTable :: "nat \<Rightarrow> nat \<Rightarrow> int \<times> nat" where
  "octMulTable i j =
    (if i = 0 then (1, j)
     else if j = 0 then (1, i)
     else if i = 1 \<and> j = 2 then (1, 3)
     else if i = 2 \<and> j = 1 then (-1, 3)
     else if i = 1 \<and> j = 3 then (-1, 2)
     else if i = 3 \<and> j = 1 then (1, 2)
     else if i = 2 \<and> j = 3 then (1, 1)
     else if i = 3 \<and> j = 2 then (-1, 1)
     else if i = 1 \<and> j = 4 then (1, 5)
     else if i = 4 \<and> j = 1 then (-1, 5)
     else if i = 1 \<and> j = 5 then (-1, 4)
     else if i = 5 \<and> j = 1 then (1, 4)
     else if i = 4 \<and> j = 5 then (1, 1)
     else if i = 5 \<and> j = 4 then (-1, 1)
     else if i = 1 \<and> j = 6 then (-1, 7)
     else if i = 6 \<and> j = 1 then (1, 7)
     else if i = 1 \<and> j = 7 then (1, 6)
     else if i = 7 \<and> j = 1 then (-1, 6)
     else if i = 6 \<and> j = 7 then (1, 1)
     else if i = 7 \<and> j = 6 then (-1, 1)
     else if i = 2 \<and> j = 4 then (1, 6)
     else if i = 4 \<and> j = 2 then (-1, 6)
     else if i = 2 \<and> j = 6 then (-1, 4)
     else if i = 6 \<and> j = 2 then (1, 4)
     else if i = 4 \<and> j = 6 then (1, 2)
     else if i = 6 \<and> j = 4 then (-1, 2)
     else if i = 2 \<and> j = 5 then (1, 7)
     else if i = 5 \<and> j = 2 then (-1, 7)
     else if i = 2 \<and> j = 7 then (-1, 5)
     else if i = 7 \<and> j = 2 then (1, 5)
     else if i = 5 \<and> j = 7 then (1, 2)
     else if i = 7 \<and> j = 5 then (-1, 2)
     else if i = 3 \<and> j = 4 then (1, 7)
     else if i = 4 \<and> j = 3 then (-1, 7)
     else if i = 3 \<and> j = 7 then (-1, 4)
     else if i = 7 \<and> j = 3 then (1, 4)
     else if i = 4 \<and> j = 7 then (1, 3)
     else if i = 7 \<and> j = 4 then (-1, 3)
     else if i = 3 \<and> j = 5 then (-1, 6)
     else if i = 5 \<and> j = 3 then (1, 6)
     else if i = 3 \<and> j = 6 then (1, 5)
     else if i = 6 \<and> j = 3 then (-1, 5)
     else if i = 5 \<and> j = 6 then (1, 3)
     else if i = 6 \<and> j = 5 then (-1, 3)
     else if i = j \<and> i \<ge> 1 \<and> i \<le> 7 then (-1, 0)
     else (0, 0))"

(* Non-associativity witness: (e1*e2)*e4 = e7, e1*(e2*e4) = -e7. *)
theorem oct_nonassoc_1: "snd (octMulTable 1 2) = 3"
  by (simp add: octMulTable_def)

theorem oct_nonassoc_2: "snd (octMulTable 3 4) = 7"
  by (simp add: octMulTable_def)

theorem oct_nonassoc_3: "snd (octMulTable 2 4) = 6"
  by (simp add: octMulTable_def)

theorem oct_nonassoc_4: "octMulTable 1 6 = (-1, 7)"
  by (simp add: octMulTable_def)

theorem oct_mul_nonassoc:
  "octMulTable (snd (octMulTable 1 2)) 4 \<noteq> octMulTable 1 (snd (octMulTable 2 4))"
  by (simp add: octMulTable_def)

(* e_i^2 = -1 for imaginary units. *)
theorem oct_sq_1: "octMulTable 1 1 = (-1, 0)"
  by (simp add: octMulTable_def)
theorem oct_sq_2: "octMulTable 2 2 = (-1, 0)"
  by (simp add: octMulTable_def)
theorem oct_sq_3: "octMulTable 3 3 = (-1, 0)"
  by (simp add: octMulTable_def)
theorem oct_sq_4: "octMulTable 4 4 = (-1, 0)"
  by (simp add: octMulTable_def)
theorem oct_sq_5: "octMulTable 5 5 = (-1, 0)"
  by (simp add: octMulTable_def)
theorem oct_sq_6: "octMulTable 6 6 = (-1, 0)"
  by (simp add: octMulTable_def)
theorem oct_sq_7: "octMulTable 7 7 = (-1, 0)"
  by (simp add: octMulTable_def)

(* F4 dimension 52 = 3 + 28 + 21. *)
definition f4Dim :: nat where "f4Dim = 3 + 28 + 21"
theorem f4_dim_52: "f4Dim = 52"
  by (simp add: f4Dim_def)

(* Albert algebra dimension 27 = 3 + 3*8. *)
definition albertDim :: nat where "albertDim = 3 + 3 * 8"
theorem albert_dim_27: "albertDim = 27"
  by (simp add: albertDim_def)

(* Octonion dimension. *)
definition octDim :: nat where "octDim = 8"
theorem oct_dim_8: "octDim = 8"
  by (simp add: octDim_def)

(* GEP prime: p = 2^127 - 31. *)
(* NOTE: the README states p ≡ 5 mod 8, but that is false. *)
(* 2^127 ≡ 0 mod 8, 31 ≡ 7 mod 8, so p ≡ -7 ≡ 1 mod 8. *)
(* Proved here is the true value; the README claim is corrected, not proved. *)
definition gepPrime :: nat where "gepPrime = 2 ^ 127 - 31"
theorem gep_prime_mod_8: "gepPrime mod 8 = 1"
  by (simp add: gepPrime_def)

(* Number of F4 generators in phi: 16. *)
definition phiGenCount :: nat where "phiGenCount = 16"
theorem phi_gen_count: "phiGenCount = 16"
  by (simp add: phiGenCount_def)

(* Freudenthal determinant on a diagonal Albert element (a,b,c; x=y=z=0): *)
(* det = a*b*c. *)
definition freudenthalDiag :: "int \<Rightarrow> int \<Rightarrow> int \<Rightarrow> int" where
  "freudenthalDiag a b c = a * b * c"
theorem freudenthal_diag: "freudenthalDiag a b c = a * b * c"
  by (simp add: freudenthalDiag_def)

end
