# Changelog

Changes are grouped by release or by work not yet published under a release tag. Dates are UTC. The repository's first published GitHub release uses tag `1` and display name `1.0`; neither is silently rewritten to a semantic-version tag.

## Unreleased

### Added
- Root production documentation and release evidence policy (ADR [#9](https://github.com/AHMADALIPARR/gep-formal/issues/9)).
- YottaDB workflow engine, C external-call library, SHA-256 and AES A5 KAT harness integrated by [PR #6](https://github.com/AHMADALIPARR/gep-formal/pull/6) (merge `de46f69f2eb3`).
### Changed
- Verification and construction descriptions revised in README through `e7733ad756e6`.
- CI workflow configuration introduced for Lean, Coq, C and hardware builds; see [BUILD.md](BUILD.md).
- The documentation-only ADR does not change implementation behavior or release any new binary.

The workflow and CI entries describe main-branch history. Their inclusion in tag 1 has not been independently established by comparing that tag's Git tree; they must not be read as an exact tag-to-main diff.

## 1.0 — 2026-12-05

[Published release, tag 1](https://github.com/AHMADALIPARR/gep-formal/releases/tag/1).

- GEP formalization over octonion/Albert-algebra models, with Lean, Coq, Agda and Isabelle developments and C11, Standard ML and Modula-2 references.
- Key-schedule arithmetic, security statements and optimization specifications.
- AES-128 SystemVerilog baseline with A5 round-constant tweak, C model, testbench and S-box screening.
- CycloneDX hardware SBOM and dual-license distribution.

The release identifies the construction as research and C1–C8 as unproved. Release notes record the published claims, not a fresh verification report.

## Maintenance policy

For each new release, record added, changed, fixed, removed and security-relevant behavior where applicable. Include compatibility changes, migration instructions, the exact tag and source SHA. Link verified artifacts rather than inventing evidence. See [RELEASE.md](RELEASE.md).
