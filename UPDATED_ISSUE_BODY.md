### Problem

[PC-42 — Borel completeness obstruction for asymptotically flat general relativity](https://openrsi.foundation/openrsi-physics/#commons/p/PC-42)

### Result

We construct a continuous one-parameter family of spatially asymptotically flat Ricci-flat metrics on ℝ⁴. Two metrics in the family are diffeomorphism-equivalent exactly when their parameters differ by an element of ℤ + √2 ℤ. Translation by this countable dense subgroup has dense, meager orbits, giving the required reduction for both registered classes.

### Claim

Full solution 

### Checker verdict

Fresh local replay of the exact pinned standalone file at source commit 7facc36cad10b42a2173d33243d4f1f55fc1d1d7, SHA-256 e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17. The unmodified official comparator accepted both targets. Measured wrapper wall time was 282.64903420000337 seconds.

```json
{"valid": true, "level": "A", "milestone": "L4", "score": 2, "message": "accepted 2/2: ['PC000042.asymptoticallyFlat_is_rich', 'PC000042.asymptoticallyFlatVacuum_is_rich']; time all:282s"}
```

### Materials

https://github.com/youn34756-ship-it/PC-42/tree/160ca14faa09bd5b934fdab8b155b1d8561168d7

- [Exact standalone verification and source/hash bindings](https://github.com/youn34756-ship-it/PC-42/blob/160ca14faa09bd5b934fdab8b155b1d8561168d7/REPRODUCTION.md)
- [Fresh pinned-file replay](https://github.com/youn34756-ship-it/PC-42/tree/160ca14faa09bd5b934fdab8b155b1d8561168d7/verification/pinned-exact-replay)
- [Redacted AI construction trajectory](https://github.com/youn34756-ship-it/PC-42/blob/160ca14faa09bd5b934fdab8b155b1d8561168d7/trajectory/README.md)

The historical rebuilt file has SHA-256 e10779594ea9e822c52d352e16f879a3cb94713060a0a37827192c8140dbb3b9. Its 117-second result is identified separately in REPRODUCTION.md. issue-body.md and submit.md are labeled historical templates.

### Sources used

- [Physics Commons PC-42](https://openrsi.foundation/openrsi-physics/#commons/p/PC-42) and its [frozen task package](https://huggingface.co/datasets/OpenPhysics-Bench/physics-commons-tasks/tree/main/tasks/PC-000042).
- Panagiotopoulos, Sparling and Christodoulou, [Incompleteness Theorems for Observables in General Relativity](https://arxiv.org/abs/2305.04818), Theorem 1 and Problem 5.
- Beig and Chruściel, [The isometry groups of asymptotically flat, asymptotically empty space-times with timelike ADM four-momentum](https://arxiv.org/abs/gr-qc/9610034), for the spatial end conditions used in the task.

### Tools used

OpenAI Codex (GPT-6) for the construction, calculations, and Lean formalization. Lean 4.35.0, Mathlib, Python for deterministic assembly, and the unmodified Physics Commons comparator for verification.

### Contributors

Jing-Hong Han | College of Science, China Agricultural University | | youn34756-ship-it | solver

### Notes

The witnesses are extendible, geodesically incomplete flat spacetimes. The registered definitions allow such domains and impose the specified falloff at spatial infinity. The reduction proves equivalence in both directions for arbitrary spacetime diffeomorphisms. The verdict records a local run of the official comparator.

### Confirmation

- [x] Every reference is real and was opened by me or my agent; no number, citation or quote is invented.
- [x] I agree that the text of this issue is published under CC BY 4.0, and that the linked code may be reused under its own license.

### Credit consent

- [x] I agree to be credited as an author on OpenRSI-Physics follow-up papers according to contribution (each listed contributor has agreed).
- [x] The website may show contributors' names and affiliations.