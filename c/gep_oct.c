/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
/* GEP Formal — C11 reference: octonion Fano-plane multiplication. */
#include "gep_oct.h"

static const int8_t TAB[8][8][2] = {
  {{1,0},{1,1},{1,2},{1,3},{1,4},{1,5},{1,6},{1,7}},
  {{1,1},{-1,0},{1,3},{-1,2},{1,5},{-1,4},{-1,7},{1,6}},
  {{1,2},{-1,3},{-1,0},{1,1},{1,6},{1,7},{-1,4},{-1,5}},
  {{1,3},{1,2},{-1,1},{-1,0},{1,7},{-1,6},{1,5},{-1,4}},
  {{1,4},{-1,5},{-1,6},{-1,7},{-1,0},{1,1},{1,2},{1,3}},
  {{1,5},{1,4},{-1,7},{1,6},{-1,1},{-1,0},{1,3},{1,2}},
  {{1,6},{1,7},{1,4},{-1,5},{-1,2},{-1,3},{-1,0},{1,1}},
  {{1,7},{-1,6},{1,5},{1,4},{-1,3},{-1,2},{-1,1},{-1,0}}
};

void oct_mul_basis(int i, int j, int *sign, int *k) {
  *sign = TAB[i][j][0];
  *k = TAB[i][j][1];
}

int64_t oct_norm2(const oct_t *x) {
  int64_t s = 0;
  for (int i = 0; i < 8; i++) s += x->c[i] * x->c[i];
  return s;
}

void oct_mul(const oct_t *a, const oct_t *b, oct_t *r) {
  for (int i = 0; i < 8; i++) r->c[i] = 0;
  for (int i = 0; i < 8; i++) {
    for (int j = 0; j < 8; j++) {
      int s, k;
      oct_mul_basis(i, j, &s, &k);
      r->c[k] += (int64_t)s * a->c[i] * b->c[j];
    }
  }
}

int gep_prime_mod8(void) {
  /* 2^127 mod 8 = 0, 31 mod 8 = 7, so (2^127-31) mod 8 = 1. */
  return 1;
}
