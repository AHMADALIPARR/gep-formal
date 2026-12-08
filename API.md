# Interfaces and ABI

## C algebra reference

Defined in c/gep_oct.h, implemented in c/gep_oct.c.

| Symbol | Contract |
| --- | --- |
| oct_t | Eight signed int64_t coefficients ordered e0 through e7 |
| oct_mul_basis(i,j,sign,k) | Write signed table result; i and j must be in 0..7; output pointers must be valid |
| oct_norm2(x) | Sum of eight squared coefficients; valid pointer and representable intermediate and final arithmetic required |
| oct_mul(a,b,r) | Bilinear multiplication; valid pointers, distinct output storage from inputs, representable signed arithmetic required |
| gep_prime_mod8() | Returns the fixed residue 1; not a general modulus computation or primality check |

The native functions do not expose a checked invalid-input return protocol. Callers must enforce the stated preconditions.

## Workflow external calls

workflow/r30_xc.xc declares r30_xc_run_step (operation, specification, output summary, result code), r30_xc_sha256_file (path, hexadecimal digest, result code), and r30_xc_kat_check (log path, vector ID, result code). Buffers declared by the table are 4096 bytes for step output and 128 bytes for digest output. The C function return status and the output result code are distinct; consumers must inspect both.

Operation kinds 1–4 select iverilog, vvp, lean and coqc. The implementation uses whitespace-delimited arguments and local process invocation, not a general shell command interface. The SHA-256 output is lowercase hexadecimal. KAT checking is log-marker based, not an independent cipher evaluator. Consult workflow/r30_xc.c for exact error paths.

## Workflow instruction format

Pipe-separated op and operands: LDK, MOV, JMP, JNZ, JZ, XC_CALL, EMIT_REC, HALT. XC_CALL carries five operands: function selector, kind register, specification register, output register and result-code register. EMIT_REC carries node, result-code register and output register. WFENG.m stores state in ^RUN and instructions in ^WF. Receipt summaries are limited to 240 characters.

The external-call header in workflow/libyottadb.h is a local shim; verify actual YottaDB ABI on the deployment host. No stable binary compatibility promise is currently published.

## RTL

rtl/tb_aes_kat.v instantiates aes_custom_top with clk, rst_n, start, plaintext, key, ciphertext and done. The plaintext/key/ciphertext are 128-bit. Treat done and the matching ciphertext as completion evidence; do not assume throughput or timing guarantees.
