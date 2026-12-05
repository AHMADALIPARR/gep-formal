# SPDX-License-Identifier: AGPL-3.0-only
# Copyright (C) 2026 AHMADALIPARR
# Run: make -C hardware
# Verified with Icarus Verilog 12.0 and gcc 13.3.0. Not pinned: any
# IEEE 1800 simulator and any C11 compiler run this code.

all: sim model boomerang minibox

sim: aes_custom.sv tb.sv
	iverilog -g2012 -o sim aes_custom.sv tb.sv
	./sim

model: model.c
	gcc -O2 -Wall -o model model.c
	./model

boomerang: boomerang.c
	gcc -O2 -Wall -o boomerang boomerang.c
	./boomerang

minibox: minibox.c
	gcc -O2 -Wall -o minibox minibox.c
	./minibox

clean:
	rm -f sim model boomerang minibox

.PHONY: all clean
