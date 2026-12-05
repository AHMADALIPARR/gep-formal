/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
/* Test harness for libr30_xc external calls (no YottaDB needed). */
#define _POSIX_C_SOURCE 200809L
#include "libyottadb.h"
#define _DEFAULT_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int r30_xc_run_step(ydb_int_t, ydb_string_t *, ydb_string_t *, ydb_int_t *);
int r30_xc_sha256_file(ydb_string_t *, ydb_string_t *, ydb_int_t *);
int r30_xc_kat_check(ydb_string_t *, ydb_string_t *, ydb_int_t *);

static int failures = 0;

static void check(const char *name, int ok)
{
    printf("%s %s\n", ok ? "PASS" : "FAIL", name);
    if (!ok) failures++;
}

static ydb_string_t str_of(char *buf)
{
    ydb_string_t s;
    s.address = buf;
    s.len_alloc = strlen(buf) + 1;
    s.len_used = strlen(buf);
    return s;
}

int main(void)
{
    char outbuf[4096];
    ydb_string_t out;
    ydb_int_t rc = -1;

    /* unknown op kind */
    {
        char spec[] = "whatever";
        ydb_string_t sp = str_of(spec);
        out.address = outbuf; out.len_alloc = sizeof(outbuf); out.len_used = 0;
        int st = r30_xc_run_step(99, &sp, &out, &rc);
        check("unknown_op_rc2", st == 0 && rc == 2
              && strstr(outbuf, "unknown_op_kind=99") != NULL);
    }

    /* lean --version if lean is on PATH, else exec failure rc 127 */
    {
        char spec[] = "--version";
        ydb_string_t sp = str_of(spec);
        out.address = outbuf; out.len_alloc = sizeof(outbuf); out.len_used = 0;
        int st = r30_xc_run_step(3, &sp, &out, &rc);
        printf("lean --version rc=%lld out=%.60s\n", (long long)rc, outbuf);
        check("lean_step", st == 0 && (rc == 0 || rc == 127));
    }

    /* sha256 known vector: "abc" ->
     * ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad */
    {
        char tmpl[] = "/tmp/r30_xc_test_XXXXXX";
        int fd = mkstemp(tmpl);
        check("mkstemp", fd >= 0);
        if (fd >= 0) {
            (void)!write(fd, "abc", 3);
            close(fd);
            ydb_string_t p = str_of(tmpl);
            out.address = outbuf; out.len_alloc = sizeof(outbuf); out.len_used = 0;
            int st = r30_xc_sha256_file(&p, &out, &rc);
            printf("sha256(abc)=%s rc=%lld\n", outbuf, (long long)rc);
            check("sha256_abc", st == 0 && rc == 0 && strcmp(outbuf,
                "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad") == 0);

            /* kat_check on a temp log */
            char logtmpl[] = "/tmp/r30_xc_log_XXXXXX";
            int lfd = mkstemp(logtmpl);
            check("mkstemp_log", lfd >= 0);
            if (lfd >= 0) {
                const char *log = "KAT_00 FAIL\nKAT_01 PASS ct=6fbe\n";
                (void)!write(lfd, log, strlen(log));
                close(lfd);
                ydb_string_t lp = str_of(logtmpl);
                char vec[] = "KAT_01";
                ydb_string_t v = str_of(vec);
                int st2 = r30_xc_kat_check(&lp, &v, &rc);
                check("kat_found", st2 == 0 && rc == 0);
                char vec2[] = "KAT_99";
                ydb_string_t v2 = str_of(vec2);
                st2 = r30_xc_kat_check(&lp, &v2, &rc);
                check("kat_missing", st2 == 0 && rc == 1);
                unlink(logtmpl);
            }
            unlink(tmpl);
        }
    }

    printf(failures ? "TEST FAILURES=%d\n" : "ALL PASS\n", failures);
    return failures ? 1 : 0;
}
