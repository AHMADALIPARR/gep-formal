# SPDX-License-Identifier: AGPL-3.0-only
# Copyright (C) 2026 AHMADALIPARR
CC ?= gcc
CFLAGS ?= -O2 -Wall -Werror

all: libr30_xc.so test_xc

libr30_xc.so: r30_xc.c libyottadb.h
	$(CC) $(CFLAGS) -fPIC -shared -o $@ r30_xc.c

test_xc: test_xc.c r30_xc.c libyottadb.h
	$(CC) $(CFLAGS) -o $@ test_xc.c r30_xc.c

test: test_xc
	./test_xc

clean:
	rm -f libr30_xc.so test_xc

.PHONY: all test clean
