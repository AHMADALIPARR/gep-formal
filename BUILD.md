# Build and reproduction

Run from a clean checkout of the intended tag or full commit SHA. Record the operating system, architecture, compiler versions, prover versions, simulator, commands, exit statuses and log digests. Build outputs belong in a disposable working tree.

| Target | Command or invocation |
| --- | --- |
| Lean 4, core | Invoke lean on each lean/*.lean file |
| Coq 8.18 target | Invoke coqc on each coq/*.v file |
| Agda 2.6.3 target | From agda/, invoke agda --safe on each *.agda module |
| Isabelle/HOL | isabelle build -D isabelle GEP |
| C reference | gcc -std=c11 -O2 -Wall -Werror -o gep_test c/gep_oct.c c/gep_test.c ; then run ./gep_test only if compilation succeeds |
| Standard ML | Load ml/Phase1_AlbertAlgebra.sml in a compatible SML implementation |
| Modula-2 | Compile and run modula2/Phase1_AlbertAlgebra.mod using a compatible compiler |
| Hardware | make -C hardware |
| Workflow C library and harness | make -C workflow all ; make -C workflow test after successful build |

Use shell error propagation or explicitly check each invocation. A loop that returns only its last command's exit status is insufficient.

hardware/Makefile builds Icarus simulation, C model, boomerang and minibox targets; recorded tool versions are Icarus 12.0 and GCC 13.3.0, not an enforced lock. workflow/Makefile builds libr30_xc.so and test_xc. The C harness can run without YottaDB; real YottaDB integration requires its runtime, matching header/ABI, external-call table configuration and library installation path (workflow/r30_xc.xc names /opt/r30/lib/libr30_xc.so). Prepare build/ and logs/ in the disposable workspace for the AES workflow and capture real simulator output. Do not equate C harness success with YottaDB integration success.

The current CI file is .github/workflows/.yml. Its configured jobs cover Lean, Coq and native/hardware; the Lean installer names v4.34.1. The file does not pin every tool or establish complete coverage. Verify GitHub actually recognizes and runs it.

See [TESTING.md](TESTING.md) and [PROVENANCE.md](PROVENANCE.md).
