# Architecture

GEP Formal separates mathematical models, executable references, hardware experiments and orchestration. The following describes the source layout at baseline e7733ad756e6699a18bac9f4e96d6bfe9f527314.

| Layer | Source | Responsibility |
| --- | --- | --- |
| Algebra | lean/, coq/, agda/, isabelle/ Phase1 | Basis multiplication, witnesses, arithmetic dimensions |
| Key schedule | lean/Phase2_KeySchedule.lean | Modulus arithmetic, indices, key-size and roundtrip model |
| Security statements | Phase3 files in four proof systems | Arithmetic bounds and research claim inventory |
| Optimization | Phase4 files in four proof systems | Streaming, KEM and transcript models, vector-width arithmetic |
| Native references | c/, ml/, modula2/ | Executable algebra checks |
| Hardware baseline | hardware/ | AES A5 RTL, reference, testbench, metric screening |
| Workflow RTL | rtl/ | AES top-level and KAT testbench |
| Orchestration | workflow/ | YottaDB globals, p-code dispatch, C external calls, receipts |
| CI | .github/workflows/.yml | Configured Lean, Coq and native/hardware jobs |

The formal developments and native references are parallel encodings. There is no implied compiler extraction or verified refinement from a proof file into C or RTL. Cross-implementation agreement requires explicitly matched inputs and outputs.

## Workflow path

workflow/aes_a5_kat.m loads constants, labels and instructions into the workflow global. workflow/WFENG.m reads instructions, resolves register operands and dispatches calls through workflow/r30_xc.xc. The C library in workflow/r30_xc.c invokes local tools, hashes files or checks a KAT log. Output summaries and result codes return to registers; receipt writes use a transaction. The KAT workflow targets rtl/aes_top.v and rtl/tb_aes_kat.v, separately from hardware/Makefile.

The workflow's process boundary, filesystem paths, tool selection and database globals are operational trust boundaries. Neither a receipt nor a hash alone establishes authenticity.

See [SPECIFICATION.md](SPECIFICATION.md), [API.md](API.md) and [VERIFICATION.md](VERIFICATION.md).
