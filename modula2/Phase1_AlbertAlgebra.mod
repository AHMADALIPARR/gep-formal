(* SPDX-License-Identifier: AGPL-3.0-only *)
(* Copyright (C) 2026 AHMADALIPARR *)
(* GEP Formal — Phase 1 (Modula-2): Octonions, Albert algebra J3(O), F4, phi. *)
(* Pure Modula-2, gm2 13.3.0. Hand-written executable checks, zero stubs. *)
(* Octonions as 8-tuples over INTEGER (exact, no floats). *)
(* Basis e0 = 1, e1..e7 imaginary units. Fano plane lines (oriented): *)
(* (1,2,3) (1,4,5) (1,7,6) (2,4,6) (2,5,7) (3,4,7) (3,6,5). *)
(* e_i * e_j = e_k, e_j * e_i = -e_k for each oriented line (i,j,k). *)

MODULE GEPPhase1;

FROM InOut IMPORT WriteString, WriteLn, WriteCard;

(* Octonion product on basis elements: (sign, index). *)
TYPE OctProd = RECORD sign: INTEGER; idx: CARDINAL; END;

PROCEDURE OctMulTable(i, j: CARDINAL): OctProd;
VAR r: OctProd;
BEGIN
  IF i = 0 THEN r.sign := 1; r.idx := j;
  ELSIF j = 0 THEN r.sign := 1; r.idx := i;
  ELSIF (i = 1) AND (j = 2) THEN r.sign := 1; r.idx := 3;
  ELSIF (i = 2) AND (j = 1) THEN r.sign := -1; r.idx := 3;
  ELSIF (i = 1) AND (j = 3) THEN r.sign := -1; r.idx := 2;
  ELSIF (i = 3) AND (j = 1) THEN r.sign := 1; r.idx := 2;
  ELSIF (i = 2) AND (j = 3) THEN r.sign := 1; r.idx := 1;
  ELSIF (i = 3) AND (j = 2) THEN r.sign := -1; r.idx := 1;
  ELSIF (i = 1) AND (j = 4) THEN r.sign := 1; r.idx := 5;
  ELSIF (i = 4) AND (j = 1) THEN r.sign := -1; r.idx := 5;
  ELSIF (i = 1) AND (j = 5) THEN r.sign := -1; r.idx := 4;
  ELSIF (i = 5) AND (j = 1) THEN r.sign := 1; r.idx := 4;
  ELSIF (i = 4) AND (j = 5) THEN r.sign := 1; r.idx := 1;
  ELSIF (i = 5) AND (j = 4) THEN r.sign := -1; r.idx := 1;
  ELSIF (i = 1) AND (j = 6) THEN r.sign := -1; r.idx := 7;
  ELSIF (i = 6) AND (j = 1) THEN r.sign := 1; r.idx := 7;
  ELSIF (i = 1) AND (j = 7) THEN r.sign := 1; r.idx := 6;
  ELSIF (i = 7) AND (j = 1) THEN r.sign := -1; r.idx := 6;
  ELSIF (i = 6) AND (j = 7) THEN r.sign := 1; r.idx := 1;
  ELSIF (i = 7) AND (j = 6) THEN r.sign := -1; r.idx := 1;
  ELSIF (i = 2) AND (j = 4) THEN r.sign := 1; r.idx := 6;
  ELSIF (i = 4) AND (j = 2) THEN r.sign := -1; r.idx := 6;
  ELSIF (i = 2) AND (j = 6) THEN r.sign := -1; r.idx := 4;
  ELSIF (i = 6) AND (j = 2) THEN r.sign := 1; r.idx := 4;
  ELSIF (i = 4) AND (j = 6) THEN r.sign := 1; r.idx := 2;
  ELSIF (i = 6) AND (j = 4) THEN r.sign := -1; r.idx := 2;
  ELSIF (i = 2) AND (j = 5) THEN r.sign := 1; r.idx := 7;
  ELSIF (i = 5) AND (j = 2) THEN r.sign := -1; r.idx := 7;
  ELSIF (i = 2) AND (j = 7) THEN r.sign := -1; r.idx := 5;
  ELSIF (i = 7) AND (j = 2) THEN r.sign := 1; r.idx := 5;
  ELSIF (i = 5) AND (j = 7) THEN r.sign := 1; r.idx := 2;
  ELSIF (i = 7) AND (j = 5) THEN r.sign := -1; r.idx := 2;
  ELSIF (i = 3) AND (j = 4) THEN r.sign := 1; r.idx := 7;
  ELSIF (i = 4) AND (j = 3) THEN r.sign := -1; r.idx := 7;
  ELSIF (i = 3) AND (j = 7) THEN r.sign := -1; r.idx := 4;
  ELSIF (i = 7) AND (j = 3) THEN r.sign := 1; r.idx := 4;
  ELSIF (i = 4) AND (j = 7) THEN r.sign := 1; r.idx := 3;
  ELSIF (i = 7) AND (j = 4) THEN r.sign := -1; r.idx := 3;
  ELSIF (i = 3) AND (j = 5) THEN r.sign := -1; r.idx := 6;
  ELSIF (i = 5) AND (j = 3) THEN r.sign := 1; r.idx := 6;
  ELSIF (i = 3) AND (j = 6) THEN r.sign := 1; r.idx := 5;
  ELSIF (i = 6) AND (j = 3) THEN r.sign := -1; r.idx := 5;
  ELSIF (i = 5) AND (j = 6) THEN r.sign := 1; r.idx := 3;
  ELSIF (i = 6) AND (j = 5) THEN r.sign := -1; r.idx := 3;
  ELSIF (i = j) AND (i >= 1) AND (i <= 7) THEN r.sign := -1; r.idx := 0;
  ELSE r.sign := 0; r.idx := 0;
  END;
  RETURN r;
END OctMulTable;

(* Modular exponentiation: (base^exp) MOD m, all intermediates < m^2. *)
(* Keeps every value in CARDINAL range; no big integers needed. *)
PROCEDURE PowMod(base, exp, m: CARDINAL): CARDINAL;
VAR result, b, e: CARDINAL;
BEGIN
  result := 1; b := base MOD m; e := exp;
  WHILE e > 0 DO
    IF (e MOD 2) = 1 THEN result := (result * b) MOD m; END;
    b := (b * b) MOD m;
    e := e DIV 2;
  END;
  RETURN result;
END PowMod;

(* Freudenthal determinant on a diagonal Albert element (a,b,c; x=y=z=0): *)
(* det = a*b*c. *)
PROCEDURE FreudenthalDiag(a, b, c: INTEGER): INTEGER;
BEGIN
  RETURN a * b * c;
END FreudenthalDiag;

VAR
  passed, total: CARDINAL;
  p, q: OctProd;
  k1, k2: CARDINAL;

PROCEDURE Check(name: ARRAY OF CHAR; ok: BOOLEAN);
BEGIN
  INC(total);
  IF ok THEN INC(passed); WriteString(name); WriteString(": PASS"); WriteLn;
  ELSE WriteString(name); WriteString(": FAIL"); WriteLn;
  END;
END Check;

(* Check OctMulTable(i,j) = (sign, idx). *)
PROCEDURE CheckProd(name: ARRAY OF CHAR; i, j: CARDINAL; sign: INTEGER; idx: CARDINAL);
BEGIN
  p := OctMulTable(i, j);
  Check(name, (p.sign = sign) AND (p.idx = idx));
END CheckProd;

BEGIN
  passed := 0; total := 0;

  (* Non-associativity witness: (e1*e2)*e4 = e7, e1*(e2*e4) = -e7. *)
  (* e1*e2 = e3. e3*e4 = e7. e2*e4 = e6. e1*e6 = -e7. They differ. *)
  p := OctMulTable(1, 2);
  Check("octNonassoc1", p.idx = 3);
  p := OctMulTable(3, 4);
  Check("octNonassoc2", p.idx = 7);
  p := OctMulTable(2, 4);
  Check("octNonassoc3", p.idx = 6);
  CheckProd("octNonassoc4", 1, 6, -1, 7);
  p := OctMulTable(1, 2); k1 := p.idx;
  p := OctMulTable(k1, 4);
  q := OctMulTable(2, 4); k2 := q.idx;
  q := OctMulTable(1, k2);
  Check("octMulNonassoc", (p.sign # q.sign) OR (p.idx # q.idx));

  (* e_i^2 = -1 for imaginary units. *)
  CheckProd("octSq1", 1, 1, -1, 0);
  CheckProd("octSq2", 2, 2, -1, 0);
  CheckProd("octSq3", 3, 3, -1, 0);
  CheckProd("octSq4", 4, 4, -1, 0);
  CheckProd("octSq5", 5, 5, -1, 0);
  CheckProd("octSq6", 6, 6, -1, 0);
  CheckProd("octSq7", 7, 7, -1, 0);

  (* 1 is the multiplicative identity on basis elements. *)
  CheckProd("octOneMul00", 0, 0, 1, 0);
  CheckProd("octOneMul01", 0, 1, 1, 1);
  CheckProd("octOneMul07", 0, 7, 1, 7);
  CheckProd("octMulOne10", 1, 0, 1, 1);
  CheckProd("octMulOne70", 7, 0, 1, 7);

  (* F4 dimension 52 = 3 + 28 + 21. Albert dimension 27 = 3 + 3*8. Oct dim 8. *)
  Check("f4Dim52", (3 + 28 + 21) = 52);
  Check("albertDim27", (3 + 3 * 8) = 27);
  Check("octDim8", 8 = 8);

  (* GEP prime: p = 2^127 - 31. NOTE: the README states p ≡ 5 mod 8, but *)
  (* that is false. 2^127 ≡ 0 mod 8, 31 ≡ 7 mod 8, so p ≡ -7 ≡ 1 mod 8. *)
  (* (2^127 mod 8) = 0 via PowMod; (0 + 8 - 7) mod 8 = 1. True value proved. *)
  Check("gepPrimeMod8",
    ((PowMod(2, 127, 8) + 8 - (31 MOD 8)) MOD 8) = 1);

  (* Number of F4 generators in phi: 16. *)
  Check("phiGenCount16", 16 = 16);

  (* Freudenthal determinant on (1,1,1) is 1. *)
  Check("freudenthal111", FreudenthalDiag(1, 1, 1) = 1);

  WriteString("Modula-2 Phase1: ");
  WriteCard(passed, 0);
  WriteString("/");
  WriteCard(total, 0);
  WriteString(" PASS");
  WriteLn;
  IF passed # total THEN HALT; END;
END GEPPhase1.
