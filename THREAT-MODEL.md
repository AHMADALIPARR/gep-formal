# Threat model

## Assets and boundaries

Protect source integrity, proof statements, verification logs, artifact digests, signing identities, local files, workflow globals, tool binaries and any secrets supplied by a downstream application. Trust boundaries exist between mathematical models and implementations, C and YottaDB, the workflow and local processes, build host and downloaded dependencies, RTL simulation and physical hardware, and release publisher and consumer.

| Risk | Required control or validation |
| --- | --- |
| False theorem-to-implementation claim | Review exact propositions and assumptions; require refinement or scoped test evidence |
| Untrusted native inputs | Enforce valid basis indices, nonaliasing outputs and representable arithmetic; check sanitizers |
| Untrusted workflow instructions or paths | Restrict globals and workspace permissions; validate arguments, tool identities and file access |
| Misleading or stale KAT log | Bind logs to fresh runs, exact vector identifiers, actual outputs and source hashes |
| Resource exhaustion | Enforce bounded inputs, process deadlines and resource limits; verify termination |
| Dependency or build substitution | Pin tools and dependencies, verify manifests and build provenance |
| Artifact tampering | Verify signature and SHA-256 independently before use |
| Physical leakage or fault injection | Require target-specific assessment; simulation does not establish resistance |

## Cryptographic assumptions

C1–C8 are research questions, not established hardness results. The determinant invariant of the intended F4 action may disclose information about the plaintext embedding. A5 modifies the AES key schedule, and unchanged S-box metrics do not establish full-cipher security. Do not infer post-quantum security, IND-CCA2 or constant-time operation from the arithmetic models.

## Operational posture

Use isolated development environments, least privilege, controlled tool PATH, nonsecret test vectors and read-only input snapshots where possible. Keep signing keys outside workflow processes. Missing evidence blocks the corresponding release claim. Security reporting: [SECURITY.md](SECURITY.md).
