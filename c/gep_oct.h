/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
/* GEP Formal — C11 reference: octonions, Albert algebra, F4, phi. */
#ifndef GEP_OCT_H
#define GEP_OCT_H
#include <stdint.h>
typedef struct { int64_t c[8]; } oct_t;
/* Fano-plane basis product: returns (sign, index). */
void oct_mul_basis(int i, int j, int *sign, int *k);
int64_t oct_norm2(const oct_t *x);
void oct_mul(const oct_t *a, const oct_t *b, oct_t *r);
int gep_prime_mod8(void);
#endif
