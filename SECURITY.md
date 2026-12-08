# Security policy

## Scope and supported versions

GEP Formal contains mathematical models, executable algebra references, an experimental AES key-schedule variant, RTL and a workflow verification harness. The first published release is tag [1](https://github.com/AHMADALIPARR/gep-formal/releases/tag/1). No maintenance lifetime or security-patch SLA is published. Reports should identify the affected tag or full commit SHA; current main is the development baseline, not a certified cryptographic product.

Do not use the GEP construction or the A5-tweaked AES variant to protect production secrets solely on the basis of algebraic proofs or known-answer tests. Standard AES conformance at tweak zero does not establish security of the nonstandard variant. See [THREAT-MODEL.md](THREAT-MODEL.md).

## Reporting

Use GitHub's [Security Advisories interface](https://github.com/AHMADALIPARR/gep-formal/security/advisories) and its private vulnerability reporting option if enabled. If private reporting is unavailable, contact the repository maintainer through their GitHub profile to arrange a private channel; do not post exploit details, keys or sensitive logs in a public issue. The published licensing address is not designated as a security inbox.

Include affected revision, component, environment, expected versus observed behavior, minimal reproducible evidence and impact. Redact secrets and personally identifiable information. Test only systems you are authorized to assess.

## Response policy

Triage reports for reproducibility and impact; restrict access to sensitive evidence; identify affected revisions; review fixes with appropriate component owners; validate regressions and coordinate publication. A public advisory should identify affected and fixed versions, mitigations and credits where consented. No fixed response deadline is promised.

Never label a conjecture a vulnerability fix or a successful test a cryptographic security proof. A compromised signing identity, changed artifact hash, failed proof or required test failure blocks release admission under [RELEASE.md](RELEASE.md).
