# Release policy

## Release identity

The first published release is tag 1, displayed as 1.0. Preserve historical identifiers. For future releases, propose a MAJOR.MINOR.PATCH version, define the compatibility contract, and bind the tag to the reviewed full commit SHA. Do not retag an existing published version.

## Admission procedure

1. Freeze the intended source revision from canonical main; record the reviewed diff.
2. Build in a clean environment with recorded and approved tools.
3. Check applicable formal statements, native references, RTL and workflow integration. Record all expected outcomes, including failures and unavailable checks.
4. Evaluate security, license applicability, deployment scope and compatibility. Do not market research models as proven production cryptography.
5. Assemble release-wide SBOM, toolchain records, verification manifest, digests and provenance as described in [RELEASE-ARTIFACTS.md](RELEASE-ARTIFACTS.md).
6. Sign the artifact manifest and verify it with an independently trusted identity. Verify every file digest and the tag-to-commit binding.
7. Publish only after maintainer approval. Download the published artifacts and repeat integrity checks.

A failed, missing, stale or inconsistent required check is DENY. Documentation completeness alone is not ADMIT. Any intentionally excluded capability must be explicit in the release scope, not hidden by a skipped check.

## Upgrade and rollback

Record incompatible interface, ABI, model and workflow changes in [CHANGELOG.md](CHANGELOG.md). Test installation, upgrade and rollback using nonsecret fixtures. Back up workflow data before migration. On invalid evidence or compromised artifacts, stop distribution, notify affected users, revoke compromised signing identities as appropriate, and return to the last independently verified release. Never overwrite the compromised release with different bytes under the same identity.

No release is created by the documentation ADR.
