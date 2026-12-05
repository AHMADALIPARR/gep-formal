/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
/*
 * Minimal YottaDB external-call type shim.
 *
 * On a host with real YottaDB installed, replace this file with (or
 * point the include path at) the real libyottadb.h from the YottaDB
 * distribution; the real header wins. This shim exists so the
 * workflow engine compiles and its test harness runs on hosts
 * without YottaDB. Types match the YottaDB external call ABI:
 * ydb_string_t carries a buffer address, its allocated length, and
 * the used length.
 */
#ifndef LIBYOTTADB_H_SHIM
#define LIBYOTTADB_H_SHIM

typedef long ydb_int_t;

typedef struct {
    char *address;
    unsigned long len_alloc;
    unsigned long len_used;
} ydb_string_t;

#endif /* LIBYOTTADB_H_SHIM */
