/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
#define _POSIX_C_SOURCE 200809L
#include "libyottadb.h"
#include <errno.h>
#include <poll.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

/* Workflow engine external calls for YottaDB (see r30_xc.xc).
 *
 * r30_xc_run_step: executes a whitelisted local command (iverilog,
 * vvp, lean, coqc) without a shell, captures a bounded stdout/stderr
 * summary, returns rc. Fixes over the original draft:
 *   - single read loop that discards overflow (the original drain
 *     loop tested a stale read() result);
 *   - 120s poll deadline, SIGKILL on expiry (rc = 124), so a hung
 *     compiler cannot hang the engine;
 *   - EINTR-safe reads.
 * r30_xc_sha256_file: SHA-256 of a file, lowercase hex out.
 * r30_xc_kat_check: rc 0 iff some log line contains both the vector
 * id and the PASS marker.
 */

#define RUN_STEP_TIMEOUT_MS 120000

static void set_summary(ydb_string_t *out, const char *msg)
{
    if (!out->address || out->len_alloc == 0) {
        out->len_used = 0;
        return;
    }
    size_t cap = out->len_alloc - 1;
    size_t n = strlen(msg);
    if (n > cap) n = cap;
    memcpy(out->address, msg, n);
    out->address[n] = '\0';
    out->len_used = n;
}

int r30_xc_run_step(ydb_int_t op_kind,
                    ydb_string_t *spec_str,
                    ydb_string_t *out_summary,
                    ydb_int_t *rc_out)
{
    if (!spec_str || !out_summary || !rc_out) {
        return -1;
    }
    *rc_out = 1;

    /* Copy null-terminated input safely */
    size_t n = spec_str->len_used;
    if (n >= 4096) n = 4095;
    char cmd_buf[4096];
    if (spec_str->address && n > 0) {
        memcpy(cmd_buf, spec_str->address, n);
    }
    cmd_buf[n] = '\0';

    /* Map op_kind: 1 = iverilog, 2 = vvp, 3 = lean, 4 = coqc.
     * fork + execvp directly (no /bin/sh injection surface). */
    const char *bin = NULL;
    switch (op_kind) {
        case 1: bin = "iverilog"; break;
        case 2: bin = "vvp";      break;
        case 3: bin = "lean";     break;
        case 4: bin = "coqc";     break;
        default: {
            char msg[64];
            snprintf(msg, sizeof(msg), "ERR:unknown_op_kind=%lld",
                     (long long)op_kind);
            set_summary(out_summary, msg);
            *rc_out = 2;
            return 0;
        }
    }

    int pipefd[2];
    if (pipe(pipefd) != 0) {
        *rc_out = 3;
        return 0;
    }

    pid_t pid = fork();
    if (pid < 0) {
        close(pipefd[0]);
        close(pipefd[1]);
        *rc_out = 4;
        return 0;
    }

    if (pid == 0) {
        close(pipefd[0]);
        dup2(pipefd[1], STDOUT_FILENO);
        dup2(pipefd[1], STDERR_FILENO);
        close(pipefd[1]);

        /* Tokenize whitespace-separated args into argv[] */
        char *argv[128];
        int argc = 0;
        argv[argc++] = (char *)bin;
        char *saveptr = NULL;
        for (char *tok = strtok_r(cmd_buf, " \t", &saveptr);
             tok != NULL && argc < 126;
             tok = strtok_r(NULL, " \t", &saveptr)) {
            argv[argc++] = tok;
        }
        argv[argc] = NULL;

        execvp(bin, argv);
        _exit(127);
    }

    close(pipefd[1]);

    /* Single read loop: capture up to cap bytes, discard overflow,
     * enforce the deadline with poll. */
    size_t cap = (out_summary->address && out_summary->len_alloc > 0)
                     ? out_summary->len_alloc - 1 : 0;
    size_t used = 0;
    int timed_out = 0;
    struct timespec start;
    clock_gettime(CLOCK_MONOTONIC, &start);

    for (;;) {
        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        long elapsed_ms = (now.tv_sec - start.tv_sec) * 1000L
                        + (now.tv_nsec - start.tv_nsec) / 1000000L;
        long remain_ms = RUN_STEP_TIMEOUT_MS - elapsed_ms;
        if (remain_ms <= 0) {
            timed_out = 1;
            break;
        }
        struct pollfd pfd;
        pfd.fd = pipefd[0];
        pfd.events = POLLIN;
        pfd.revents = 0;
        int pr = poll(&pfd, 1, (int)remain_ms);
        if (pr < 0) {
            if (errno == EINTR) continue;
            break;
        }
        if (pr == 0) {
            timed_out = 1;
            break;
        }
        char tmp[512];
        ssize_t r = read(pipefd[0], tmp, sizeof(tmp));
        if (r < 0) {
            if (errno == EINTR) continue;
            break;
        }
        if (r == 0) break; /* EOF */
        if (used < cap) {
            size_t take = (size_t)r;
            if (used + take > cap) take = cap - used;
            memcpy(out_summary->address + used, tmp, take);
            used += take;
        }
        /* overflow bytes are discarded, child never blocks on us */
    }
    close(pipefd[0]);

    if (out_summary->address && out_summary->len_alloc > 0) {
        out_summary->address[used] = '\0';
    }
    out_summary->len_used = used;

    if (timed_out) {
        kill(pid, SIGKILL);
    }
    int status = 0;
    pid_t w;
    do {
        w = waitpid(pid, &status, 0);
    } while (w < 0 && errno == EINTR);
    if (w < 0) {
        *rc_out = 5;
        return 0;
    }
    if (timed_out) {
        *rc_out = 124;
    } else if (WIFEXITED(status)) {
        *rc_out = WEXITSTATUS(status);
    } else if (WIFSIGNALED(status)) {
        *rc_out = 128 + WTERMSIG(status);
    }
    return 0;
}

/* ---- SHA-256 (FIPS 180-4), own implementation ---- */

typedef struct {
    uint32_t h[8];
    uint64_t len;
    unsigned char buf[64];
    size_t buflen;
} sha256_ctx;

static const uint32_t sha256_k[64] = {
    0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,
    0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,
    0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,
    0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
    0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,
    0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,
    0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,
    0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
    0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,
    0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,
    0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2
};

#define ROTR(x, n) (((x) >> (n)) | ((x) << (32 - (n))))

static void sha256_block(sha256_ctx *c, const unsigned char *p)
{
    uint32_t w[64];
    for (int i = 0; i < 16; i++) {
        w[i] = ((uint32_t)p[4*i] << 24) | ((uint32_t)p[4*i+1] << 16)
             | ((uint32_t)p[4*i+2] << 8) | (uint32_t)p[4*i+3];
    }
    for (int i = 16; i < 64; i++) {
        uint32_t s0 = ROTR(w[i-15],7) ^ ROTR(w[i-15],18) ^ (w[i-15] >> 3);
        uint32_t s1 = ROTR(w[i-2],17) ^ ROTR(w[i-2],19) ^ (w[i-2] >> 10);
        w[i] = w[i-16] + s0 + w[i-7] + s1;
    }
    uint32_t a=c->h[0], b=c->h[1], cc=c->h[2], d=c->h[3];
    uint32_t e=c->h[4], f=c->h[5], g=c->h[6], h=c->h[7];
    for (int i = 0; i < 64; i++) {
        uint32_t s1 = ROTR(e,6) ^ ROTR(e,11) ^ ROTR(e,25);
        uint32_t ch = (e & f) ^ (~e & g);
        uint32_t t1 = h + s1 + ch + sha256_k[i] + w[i];
        uint32_t s0 = ROTR(a,2) ^ ROTR(a,13) ^ ROTR(a,22);
        uint32_t maj = (a & b) ^ (a & cc) ^ (b & cc);
        uint32_t t2 = s0 + maj;
        h=g; g=f; f=e; e=d+t1; d=cc; cc=b; b=a; a=t1+t2;
    }
    c->h[0]+=a; c->h[1]+=b; c->h[2]+=cc; c->h[3]+=d;
    c->h[4]+=e; c->h[5]+=f; c->h[6]+=g; c->h[7]+=h;
}

static void sha256_init(sha256_ctx *c)
{
    c->h[0]=0x6a09e667; c->h[1]=0xbb67ae85; c->h[2]=0x3c6ef372;
    c->h[3]=0xa54ff53a; c->h[4]=0x510e527f; c->h[5]=0x9b05688c;
    c->h[6]=0x1f83d9ab; c->h[7]=0x5be0cd19;
    c->len = 0;
    c->buflen = 0;
}

static void sha256_update(sha256_ctx *c, const unsigned char *data, size_t n)
{
    c->len += n;
    while (n > 0) {
        size_t take = 64 - c->buflen;
        if (take > n) take = n;
        memcpy(c->buf + c->buflen, data, take);
        c->buflen += take;
        data += take;
        n -= take;
        if (c->buflen == 64) {
            sha256_block(c, c->buf);
            c->buflen = 0;
        }
    }
}

static void sha256_final(sha256_ctx *c, unsigned char digest[32])
{
    uint64_t bitlen = c->len * 8;
    unsigned char pad = 0x80;
    sha256_update(c, &pad, 1);
    unsigned char zero = 0;
    while (c->buflen != 56) {
        sha256_update(c, &zero, 1);
    }
    unsigned char lenbuf[8];
    for (int i = 0; i < 8; i++) {
        lenbuf[i] = (unsigned char)(bitlen >> (56 - 8*i));
    }
    /* feed length without touching c->len accounting further */
    for (int i = 0; i < 8; i++) {
        c->buf[c->buflen++] = lenbuf[i];
        if (c->buflen == 64) {
            sha256_block(c, c->buf);
            c->buflen = 0;
        }
    }
    for (int i = 0; i < 8; i++) {
        digest[4*i]   = (unsigned char)(c->h[i] >> 24);
        digest[4*i+1] = (unsigned char)(c->h[i] >> 16);
        digest[4*i+2] = (unsigned char)(c->h[i] >> 8);
        digest[4*i+3] = (unsigned char)(c->h[i]);
    }
}

static int copy_path(ydb_string_t *s, char *dst, size_t dstcap)
{
    if (!s || !s->address) return -1;
    size_t n = s->len_used;
    if (n >= dstcap) return -1;
    memcpy(dst, s->address, n);
    dst[n] = '\0';
    return 0;
}

int r30_xc_sha256_file(ydb_string_t *path_str,
                       ydb_string_t *out_hex,
                       ydb_int_t *rc_out)
{
    if (!path_str || !out_hex || !rc_out) {
        return -1;
    }
    *rc_out = 1;
    char path[4096];
    if (copy_path(path_str, path, sizeof(path)) != 0) {
        set_summary(out_hex, "ERR:path_too_long");
        *rc_out = 2;
        return 0;
    }
    FILE *fp = fopen(path, "rb");
    if (!fp) {
        set_summary(out_hex, "ERR:open_failed");
        *rc_out = 3;
        return 0;
    }
    sha256_ctx ctx;
    sha256_init(&ctx);
    unsigned char chunk[8192];
    size_t r;
    while ((r = fread(chunk, 1, sizeof(chunk), fp)) > 0) {
        sha256_update(&ctx, chunk, r);
    }
    int read_err = ferror(fp);
    fclose(fp);
    if (read_err) {
        set_summary(out_hex, "ERR:read_failed");
        *rc_out = 4;
        return 0;
    }
    unsigned char digest[32];
    sha256_final(&ctx, digest);
    char hex[65];
    static const char hexd[] = "0123456789abcdef";
    for (int i = 0; i < 32; i++) {
        hex[2*i] = hexd[digest[i] >> 4];
        hex[2*i+1] = hexd[digest[i] & 0xf];
    }
    hex[64] = '\0';
    set_summary(out_hex, hex);
    *rc_out = 0;
    return 0;
}

/* rc 0 iff some line of the log contains both the vector id and the
 * PASS marker; rc 1 if not found, rc 2/3 on bad input/open failure. */
int r30_xc_kat_check(ydb_string_t *log_path_str,
                     ydb_string_t *vec_id_str,
                     ydb_int_t *rc_out)
{
    if (!log_path_str || !vec_id_str || !rc_out) {
        return -1;
    }
    *rc_out = 1;
    char path[4096];
    char vec[512];
    if (copy_path(log_path_str, path, sizeof(path)) != 0
        || copy_path(vec_id_str, vec, sizeof(vec)) != 0
        || vec[0] == '\0') {
        *rc_out = 2;
        return 0;
    }
    FILE *fp = fopen(path, "r");
    if (!fp) {
        *rc_out = 3;
        return 0;
    }
    char line[8192];
    int found = 0;
    while (fgets(line, sizeof(line), fp) != NULL) {
        if (strstr(line, vec) != NULL && strstr(line, "PASS") != NULL) {
            found = 1;
            break;
        }
    }
    fclose(fp);
    *rc_out = found ? 0 : 1;
    return 0;
}
