# Work and verification

1. Before submission, searched the official repository's open and closed issues for PC-42, PC-000042, and the problem title. The searches returned no prior entry for this problem.
2. Used a family of slit domains in Minkowski space. Checked the smooth charts and end bounds, continuity of the family in the registered topology, the affine rigidity of its isometries, and both directions of the parameter classification. The individual proof modules depend on the standard permitted Lean axioms.
3. The first standalone submission proved the general target. Local execution of the unmodified comparator gave L3, accepting that one target. The corresponding source commit was ff97c97e61c733e0cd96a486b4fb5773c5dc1020.
4. Proved the coordinate Ricci tensor vanishes globally. Built the standalone file for both registered targets and compiled it in Lean 4.35.0. Uploaded the nine proof modules and builder, then ran the unmodified comparator on the combined file.
5. Rebuilt from a fresh download of public source commit 1835010e14fa9b177653107691a1e057977e5827 and compared the result byte for byte with the file submitted to the comparator. Its SHA-256 is `e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9`.

The combined run accepted both registered statements in a single pass. Its stdout is in [full-check.json](full-check.json). This records local use of the official checker. Independent project review is a separate step.
