# Work and verification

1. Before submission, searched the official repository's open and closed issues for PC-42, PC-000042, and the problem title. The searches returned no prior entry for this problem.
2. Used a family of slit domains in Minkowski space. Checked the smooth charts and end bounds, continuity of the family in the registered topology, the affine rigidity of its isometries, and both directions of the parameter classification. The individual proof modules depend on the standard permitted Lean axioms.
3. The first standalone submission proved the general target. Local execution of the unmodified comparator gave L3, accepting that one target. The corresponding source commit was ff97c97e61c733e0cd96a486b4fb5773c5dc1020.
4. Proved the coordinate Ricci tensor vanishes globally. Built the standalone file for both registered targets and compiled it in Lean 4.35.0. Uploaded the nine proof modules and builder, then ran the unmodified comparator on the combined file.
5. Rebuilt from a fresh download of public source commit 1835010e14fa9b177653107691a1e057977e5827 and compared the result byte for byte with the file submitted to the comparator. Its SHA-256 is `e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9`.

The combined run accepted both registered statements in a single pass. Its stdout is in [full-check.json](full-check.json). This records local use of the official checker. Independent project review is a separate step.

## Artifact clarification on 5 December 2026

The 117-second record in full-check.json belongs to the historical reconstruction from source commit 1835010e14fa9b177653107691a1e057977e5827, SHA-256 e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9.

The reviewed standalone file is source commit 7facc36cad10b42a2173d33243d4f1f55fc1d1d7, SHA-256 e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17. The retained later 109-second log is now published under verification/pinned-original-109s.json. A fresh byte-pinned run on 5 December 2026 passed L4, 2/2 targets, with measured wrapper wall time 282.64903420000337 seconds. See REPRODUCTION.md and verification/pinned-exact-replay/.

The Git blob was extracted directly to avoid checkout line-ending conversion. The historical rebuild was also regenerated and its separate SHA-256 confirmed. Historical templates are labeled in issue-body.md and submit.md. The redacted construction trajectory is linked from trajectory/README.md.
