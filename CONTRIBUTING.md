# Contributing

Submit narrowly scoped changes against canonical main. Describe the problem, affected paths, mathematical or interface changes and evidence. Do not mix unrelated documentation, formatting and implementation changes.

For mathematical changes, state the exact proposition, assumptions and supported domain. Preserve the Fano orientation unless explicitly changing the specification. For C changes, describe integer range, pointer and aliasing contracts. For RTL and workflow changes, include exact vectors and failure propagation. Cross-language changes should identify equivalent definitions and independently checked results.

Before review, build and test affected targets using [BUILD.md](BUILD.md). Report tool failures and unavailable checks explicitly. Do not insert proof bypasses, fabricated logs, artificial CI badges or unverifiable result claims. Include full source SHA and raw evidence references.

Respect existing licensing and attribution; see [NOTICE](NOTICE). Keep credentials and sensitive vulnerability reports out of public issues; see [SECURITY.md](SECURITY.md).

Review should confirm the scope and evidence before integration. Verify the merged main revision and release impact. Documentation-only issue #9 authorizes root documentation additions, not changes to README, implementation, licenses, SBOM or CI.
