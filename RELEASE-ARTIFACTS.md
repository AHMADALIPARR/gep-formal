# Release artifacts and evidence contract

## Existing inventory

At main e7733ad756e6699a18bac9f4e96d6bfe9f527314, hardware/SBOM.cdx.json is present; it contains CycloneDX 1.5 data for aes_custom.sv, tb.sv, model.c, boomerang.c and minibox.c under hardware/. The Makefile and other repository layers are not listed as those five file components. It is a hardware inventory rather than full release coverage. No root artifact with any of the other names below appears in that inspected tree. This does not establish whether external build artifacts exist. GitHub tag 1 is a published release identifier; it is not a signed VERSION file.

## Required artifact contract

| Artifact | Required contents and validation |
| --- | --- |
| SBOM.cdx.json | Actual release scope, components, identities, hashes, licenses and dependency relationships; validate schema and verify component digests |
| VERSION | Canonical version string matching tag and release metadata |
| SHA256SUMS | SHA-256 of every distributed payload and evidence artifact designated by the release manifest; stable relative paths, no ambiguous duplicates |
| SHA256SUMS.sig | Detached signature over the exact manifest bytes; verify signer identity and signature independently |
| provenance.intoto.jsonl | Actual build attestation with subject SHA-256, builder identity, source revision, parameters and resolved dependencies; validate schema and signature |
| verification-manifest.json | Source SHA, component, obligation or test ID, statement scope, tool/version, command, exit status, result, raw log digest and required/optional classification |
| toolchain.lock | Exact tool versions and distribution or binary hashes, relevant platform and dependency identities |
| vex.json | When applicable, vulnerability IDs, affected component identities, status, justification, issuer and timestamp; no unsupported not-affected conclusions |
| test-results.xml | Machine-readable named test outcomes, failure/skip details and linkage to the verification manifest |
| benchmark-results.json | Actual measured workloads, units, repetitions, environment, raw results and methodology; omit unsupported performance claims |

Avoid circular hashing: the manifest cannot include its own digest or the detached signature's digest. The release envelope defines coverage and how it binds the manifest, signature and payloads. Archive immutable logs or reference independently retrievable content-addressed records.

## Authority and verification

Build outputs and reports must originate from the actual build and verification environment. The maintainer-approved release signer attests to the real manifest. A consumer must verify the signature against an independently trusted identity, then verify every digest, source/tag correspondence, schema, proof/test scope and required status. Validate release-wide SBOM coverage independently; preserve the existing hardware SBOM in its current location.

DENY admission if a mandatory artifact, proof, test, signature, tool identity or required coverage is absent, inconsistent or stale. VEX is conditional on applicable vulnerability analysis; absence of a VEX document must not be represented as zero vulnerabilities. Benchmarks are mandatory for performance claims, not for unclaimed metrics.

## Scope of ADR #9

This file defines the evidence policy only. The documentation change does not generate signatures, attestations, benchmark values, test results, new SBOMs or binaries. Actual release artifact generation and verification remain separate engineering activities under [RELEASE.md](RELEASE.md) and [PROVENANCE.md](PROVENANCE.md).
