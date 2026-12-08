# Testing

## Existing checks

| Target | Expected evidence |
| --- | --- |
| c/gep_test.c | Zero failures, process exit 0; basis squares, identities, nonassociativity witness, selected norm and dimension checks |
| hardware/tb.sv and hardware/model.c | Expected AES A5 ciphertext; C model also checks standard AES vector |
| hardware/boomerang.c | Reported AES S-box metric screening; retain actual numerical output |
| hardware/minibox.c | Candidate screening results, not a cipher security proof |
| rtl/tb_aes_kat.v | KAT_01 ciphertext and PASS marker, checked against expected bytes |
| workflow/test_xc.c | Unknown operation rejection, SHA-256 abc vector, present/missing KAT marker; Lean version probe accepts unavailable tool rc 127 |

Use [BUILD.md](BUILD.md) for invocation. A test that intentionally accepts an absent tool does not establish that tool's verification passed. The RTL workflow testbench prints PASS or FAIL and finishes; inspect the observed ciphertext and marker rather than relying on process exit alone.

## Required release coverage

Compare all 64 basis pairs across matching implementations, signed products, basis identities and selected composite values. Test nonaliasing and representable ranges in C; use sanitizer builds for invalid inputs in a controlled environment. Check native and RTL KAT outputs against independent fixtures. Exercise invalid workflow instructions, missing tool, timeout, bad path, truncated output, stale log and nonzero status; verify error propagation, receipt binding and bounded execution. Real YottaDB tests must verify ABI, external calls and database persistence separately from the shim harness.

For hardware claims, record target, synthesis tool, constraints, timing and physical test setup. For benchmarks, record workloads, repetitions, units and environment; never derive throughput from a functional KAT.

Store raw logs, revision, command, tool version, outcome and artifact hash. The current document is a test policy, not a new test run.
