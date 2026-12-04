> Historical submission template. Its 117-second verdict and older materials links refer to the historical reconstruction. The reviewed standalone artifact is [source commit 7facc36cad10](https://github.com/youn34756-ship-it/PC-42/tree/7facc36cad10b42a2173d33243d4f1f55fc1d1d7). See [REPRODUCTION.md](REPRODUCTION.md) for exact file hashes, result bindings and direct verification.

### Problem

[PC-42 — Borel completeness obstruction for asymptotically flat general relativity](https://openrsi.foundation/openrsi-physics/#commons/p/PC-42)

### Result

We construct a continuous one-parameter family of spatially asymptotically flat Ricci-flat metrics on ℝ⁴. Two metrics in the family are diffeomorphism-equivalent exactly when their parameters differ by an element of ℤ + √2 ℤ. Translation by this countable dense subgroup has dense, meager orbits, giving the required reduction for both registered classes.

### Claim

full solution

### Checker verdict

```json
{"valid": true, "level": "A", "milestone": "L4", "score": 2, "message": "accepted 2/2: ['PC000042.asymptoticallyFlat_is_rich', 'PC000042.asymptoticallyFlatVacuum_is_rich']; time all:117s"}
```

### Materials

[Pinned Lean proofs, assembly script, raw checker output and work log](https://github.com/youn34756-ship-it/PC-42/tree/60e7c8a13f7756f2aa0e130d92d1806da929a62c). The README gives the commands to reproduce the checked standalone file using the official task package.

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
