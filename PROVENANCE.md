# Provenance

Every result must identify its subject by repository, immutable source commit and artifact digest. Record the release tag, source tree hash, build environment, builder identity, start/end timestamps, tool binaries and versions, dependency identities, commands and exit statuses. For formal evidence also record exact theorem or module names and trust dependencies. For simulation record testbench, vector identifiers and observed results.

## Existing baseline

The documentation inventory is based on main commit e7733ad756e6699a18bac9f4e96d6bfe9f527314. hardware/SBOM.cdx.json contains five file components with SHA-256 values, AGPL-3.0-only expressions and reported Icarus 12.0/GCC 13.3.0 tool metadata. The SBOM is hardware-specific; its content does not establish release-wide coverage or fresh hash agreement.

The README's historical result table and GitHub release notes are published records, not raw compiler receipts. Git commit and tree hashes identify repository objects but are not by themselves signed release attestations.

## Verification and custody

Produce attestations in the actual build environment, using in-toto statement conventions and the appropriate predicate. Bind subjects by SHA-256. Retain original logs, attach their digests and ensure verification manifests refer to them. A separate reviewer should verify source, tool and output identities. Sign using authorized credentials and distribute trust material separately. Never reuse old receipts for changed inputs.

See [RELEASE-ARTIFACTS.md](RELEASE-ARTIFACTS.md).
