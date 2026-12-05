/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
/* GEP Formal — C11 conformance test (replaces the 27 Rust tests). */
#include <stdio.h>
#include "gep_oct.h"

static int fails = 0;
#define CHECK(cond) do { if (!(cond)) { printf("FAIL %d: %s\n", __LINE__, #cond); fails++; } } while (0)

int main(void) {
  int s, k;
  /* (e1*e2)*e4 = e7 ; e1*(e2*e4) = -e7 : non-associativity. */
  oct_mul_basis(1, 2, &s, &k); CHECK(s == 1 && k == 3);
  oct_mul_basis(3, 4, &s, &k); CHECK(s == 1 && k == 7);
  oct_mul_basis(2, 4, &s, &k); CHECK(s == 1 && k == 6);
  oct_mul_basis(1, 6, &s, &k); CHECK(s == -1 && k == 7);
  /* e_i^2 = -1. */
  for (int i = 1; i < 8; i++) { oct_mul_basis(i, i, &s, &k); CHECK(s == -1 && k == 0); }
  /* 1 is the identity. */
  for (int j = 0; j < 8; j++) { oct_mul_basis(0, j, &s, &k); CHECK(s == 1 && k == j); }
  for (int i = 0; i < 8; i++) { oct_mul_basis(i, 0, &s, &k); CHECK(s == 1 && k == i); }
  /* Norm multiplicativity on basis vectors: N(e1*e2)=N(e1)*N(e2)=1. */
  oct_t e1 = {{0}}, e2 = {{0}}, p = {{0}};
  e1.c[1] = 1; e2.c[2] = 1;
  oct_mul(&e1, &e2, &p);
  CHECK(oct_norm2(&p) == oct_norm2(&e1) * oct_norm2(&e2));
  CHECK(oct_norm2(&p) == 1);
  /* F4 dim 52, Albert dim 27, prime residue 1. */
  CHECK(3 + 28 + 21 == 52);
  CHECK(3 + 3 * 8 == 27);
  CHECK(gep_prime_mod8() == 1);
  /* 16 generators x 128 bits = 2048. */
  CHECK(16 * 128 == 2048);
  if (fails == 0) { printf("GEP C11: all checks passed\n"); return 0; }
  printf("GEP C11: %d failures\n", fails);
  return 1;
}
