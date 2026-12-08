# Verification

## Evidence classification

A source declaration is not an observed compiler result. A theorem proves its exact proposition under its actual assumptions. A test establishes behavior for its tested inputs. An assumption, commented conjecture, constant-valued model or benchmark claim must not be substituted for either. Record command, full revision, tool identity, exit status and raw log digest for each result.

## Inventory

| Component | Verification target |
| --- | --- |
| lean/Phase1_AlbertAlgebra.lean | oct_nonassoc_witness, oct_nonassoc_witness2, oct_mul_nonassoc, seven square identities and dimension equalities |
| lean/Phase2_KeySchedule.lean | gep_prime_mod_8, gep_prime_pos, phi_gen_index_lt, key_bits, phi_roundtrip_id, public-key pair properties |
| lean/Phase3_Security.lean | Arithmetic exponents and stated model constants; no claim of real hardness proof |
| lean/Phase4_Optimization.lean | stream_eq_batch, kem_roundtrip, tls_transcript_inj and width constants, within their defined models |
| coq/, agda/, isabelle/ | Separate Phase1, Phase3 and Phase4 developments; inspect each exact statement |
| c/gep_test.c | Basis identity, non-associativity, selected norm check, dimensions and residue |
| hardware/ | RTL KAT, C model and metric screening |
| workflow/test_xc.c | XC return codes, SHA-256 abc vector, KAT marker checks |

Use the commands in [BUILD.md](BUILD.md). For Lean inspect theorem dependencies including native_decide and its trust implications; for Coq inspect assumptions; for Agda use safe checking; for Isabelle review proof admissions and oracle dependencies. Text scans supplement, never replace, kernel checks.

Cross-language verification must compare the actual signed table or serialized results on the same input domain. Separately check integer range and native behavior; arbitrary mathematical integers are not equivalent to signed 64-bit C arithmetic without a refinement argument.

The README records checks dated 2026-12-04. This document does not rerun them, assert fresh exit codes or silently extend them to newer revisions. A complete production evidence manifest must cover all claimed targets and account for unavailable tools, omitted checks and model-only properties.
