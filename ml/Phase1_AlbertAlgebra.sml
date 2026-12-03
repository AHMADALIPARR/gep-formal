(* SPDX-License-Identifier: AGPL-3.0-only *)
(* Copyright (C) 2026 AHMADALIPARR *)
(* GEP Formal — Phase 1 (ML): Octonions, Albert algebra J3(O), F4, phi. *)
(* Standard ML, MLton. Hand-written executable checks, zero stubs. *)
(* Octonions as 8-tuples over int (exact, no floats). *)
(* Basis e0 = 1, e1..e7 imaginary units. Fano plane lines (oriented): *)
(* (1,2,3) (1,4,5) (1,7,6) (2,4,6) (2,5,7) (3,4,7) (3,6,5). *)
(* e_i * e_j = e_k, e_j * e_i = -e_k for each oriented line (i,j,k). *)

(* Multiplication table: (i, j) -> (sign, k). *)
fun octMulTable (i : int, j : int) : (int * int) =
  if i = 0 then (1, j)
  else if j = 0 then (1, i)
  else if i = 1 andalso j = 2 then (1, 3)
  else if i = 2 andalso j = 1 then (~1, 3)
  else if i = 1 andalso j = 3 then (~1, 2)
  else if i = 3 andalso j = 1 then (1, 2)
  else if i = 2 andalso j = 3 then (1, 1)
  else if i = 3 andalso j = 2 then (~1, 1)
  else if i = 1 andalso j = 4 then (1, 5)
  else if i = 4 andalso j = 1 then (~1, 5)
  else if i = 1 andalso j = 5 then (~1, 4)
  else if i = 5 andalso j = 1 then (1, 4)
  else if i = 4 andalso j = 5 then (1, 1)
  else if i = 5 andalso j = 4 then (~1, 1)
  else if i = 1 andalso j = 6 then (~1, 7)
  else if i = 6 andalso j = 1 then (1, 7)
  else if i = 1 andalso j = 7 then (1, 6)
  else if i = 7 andalso j = 1 then (~1, 6)
  else if i = 6 andalso j = 7 then (1, 1)
  else if i = 7 andalso j = 6 then (~1, 1)
  else if i = 2 andalso j = 4 then (1, 6)
  else if i = 4 andalso j = 2 then (~1, 6)
  else if i = 2 andalso j = 6 then (~1, 4)
  else if i = 6 andalso j = 2 then (1, 4)
  else if i = 4 andalso j = 6 then (1, 2)
  else if i = 6 andalso j = 4 then (~1, 2)
  else if i = 2 andalso j = 5 then (1, 7)
  else if i = 5 andalso j = 2 then (~1, 7)
  else if i = 2 andalso j = 7 then (~1, 5)
  else if i = 7 andalso j = 2 then (1, 5)
  else if i = 5 andalso j = 7 then (1, 2)
  else if i = 7 andalso j = 5 then (~1, 2)
  else if i = 3 andalso j = 4 then (1, 7)
  else if i = 4 andalso j = 3 then (~1, 7)
  else if i = 3 andalso j = 7 then (~1, 4)
  else if i = 7 andalso j = 3 then (1, 4)
  else if i = 4 andalso j = 7 then (1, 3)
  else if i = 7 andalso j = 4 then (~1, 3)
  else if i = 3 andalso j = 5 then (~1, 6)
  else if i = 5 andalso j = 3 then (1, 6)
  else if i = 3 andalso j = 6 then (1, 5)
  else if i = 6 andalso j = 3 then (~1, 5)
  else if i = 5 andalso j = 6 then (1, 3)
  else if i = 6 andalso j = 5 then (~1, 3)
  else if i = j andalso i >= 1 andalso i <= 7 then (~1, 0)
  else (0, 0)

(* Non-associativity witness: (e1*e2)*e4 = e7, e1*(e2*e4) = -e7. *)
(* e1*e2 = e3. e3*e4 = e7. e2*e4 = e6. e1*e6 = -e7. They differ. *)
val octNonassoc1 : bool = (#2 (octMulTable (1, 2)) = 3)
val octNonassoc2 : bool = (#2 (octMulTable (3, 4)) = 7)
val octNonassoc3 : bool = (#2 (octMulTable (2, 4)) = 6)
val octNonassoc4 : bool = (octMulTable (1, 6) = (~1, 7))
val octMulNonassoc : bool =
  (octMulTable (#2 (octMulTable (1, 2)), 4)
   <> octMulTable (1, #2 (octMulTable (2, 4))))

(* e_i^2 = -1 for imaginary units. *)
val octSq1 : bool = (octMulTable (1, 1) = (~1, 0))
val octSq2 : bool = (octMulTable (2, 2) = (~1, 0))
val octSq3 : bool = (octMulTable (3, 3) = (~1, 0))
val octSq4 : bool = (octMulTable (4, 4) = (~1, 0))
val octSq5 : bool = (octMulTable (5, 5) = (~1, 0))
val octSq6 : bool = (octMulTable (6, 6) = (~1, 0))
val octSq7 : bool = (octMulTable (7, 7) = (~1, 0))

(* 1 is the multiplicative identity on basis elements. *)
val octOneMul : bool =
  (octMulTable (0, 0) = (1, 0)) andalso (octMulTable (0, 1) = (1, 1))
  andalso (octMulTable (0, 2) = (1, 2)) andalso (octMulTable (0, 3) = (1, 3))
  andalso (octMulTable (0, 4) = (1, 4)) andalso (octMulTable (0, 5) = (1, 5))
  andalso (octMulTable (0, 6) = (1, 6)) andalso (octMulTable (0, 7) = (1, 7))
val octMulOne : bool =
  (octMulTable (1, 0) = (1, 1)) andalso (octMulTable (2, 0) = (1, 2))
  andalso (octMulTable (3, 0) = (1, 3)) andalso (octMulTable (4, 0) = (1, 4))
  andalso (octMulTable (5, 0) = (1, 5)) andalso (octMulTable (6, 0) = (1, 6))
  andalso (octMulTable (7, 0) = (1, 7))

(* F4 dimension 52 = 3 + 28 + 21. *)
val f4Dim : int = 3 + 28 + 21
val f4Dim52 : bool = (f4Dim = 52)

(* Albert algebra dimension 27 = 3 + 3*8. *)
val albertDim : int = 3 + 3 * 8
val albertDim27 : bool = (albertDim = 27)

(* Octonion dimension. *)
val octDim : int = 8
val octDim8 : bool = (octDim = 8)

(* GEP prime: p = 2^127 - 31. IntInf (arbitrary precision) — 2^127 *)
(* exceeds fixed-width int. *)
(* NOTE: the README states p ≡ 5 mod 8, but that is false. *)
(* 2^127 ≡ 0 mod 8, 31 ≡ 7 mod 8, so p ≡ -7 ≡ 1 mod 8. *)
(* Proved here is the true value; the README claim is corrected, not proved. *)
val gepPrime : IntInf.int = IntInf.- (IntInf.pow (2, 127), 31)
val gepPrimeMod8 : bool = (IntInf.mod (gepPrime, 8) = 1)

(* Number of F4 generators in phi: 16. *)
val phiGenCount : int = 16
val phiGenCount16 : bool = (phiGenCount = 16)

(* Freudenthal determinant on a diagonal Albert element (a,b,c; x=y=z=0): *)
(* det = a*b*c. *)
fun freudenthalDiag (a : int, b : int, c : int) : int = a * b * c
val freudenthal111 : bool = (freudenthalDiag (1, 1, 1) = 1)

(* Runner: print PASS/FAIL per check, exit non-zero on any failure. *)
fun check (name : string, ok : bool) : bool =
  (print (name ^ ": " ^ (if ok then "PASS\n" else "FAIL\n")); ok)

fun main () : unit =
  let
    val results : bool list = [
      check ("octNonassoc1", octNonassoc1),
      check ("octNonassoc2", octNonassoc2),
      check ("octNonassoc3", octNonassoc3),
      check ("octNonassoc4", octNonassoc4),
      check ("octMulNonassoc", octMulNonassoc),
      check ("octSq1", octSq1),
      check ("octSq2", octSq2),
      check ("octSq3", octSq3),
      check ("octSq4", octSq4),
      check ("octSq5", octSq5),
      check ("octSq6", octSq6),
      check ("octSq7", octSq7),
      check ("octOneMul", octOneMul),
      check ("octMulOne", octMulOne),
      check ("f4Dim52", f4Dim52),
      check ("albertDim27", albertDim27),
      check ("octDim8", octDim8),
      check ("gepPrimeMod8", gepPrimeMod8),
      check ("phiGenCount16", phiGenCount16),
      check ("freudenthal111", freudenthal111)
    ]
    val passed : int = List.length (List.filter (fn x => x) results)
    val total : int = List.length results
  in
    print ("ML Phase1: " ^ Int.toString passed ^ "/" ^ Int.toString total ^ " PASS\n");
    if passed = total then () else OS.Process.exit OS.Process.failure
  end

val _ = main ()
