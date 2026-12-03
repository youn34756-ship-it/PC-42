# PC-42 · A continuous reduction for asymptotically flat spacetimes

We prove both registered theorems, `PC000042.asymptoticallyFlat_is_rich` and `PC000042.asymptoticallyFlatVacuum_is_rich`. The construction detects equivalence under **all** spacetime diffeomorphisms. Two parameters give isometric metrics exactly when their difference belongs to the countable dense subgroup ℤ + √2 ℤ of ℝ.

In null coordinates U = t − x and V = t + x, remove parallel null half-rays from Minkowski space. Each begins on U = 1 at V = 2 + y² + z². The transverse positions occupy three rows. At z = 0 take y ∈ ℤ, at z = 1 take y ∈ θ + √2 ℤ, and at z = 3 take y ∈ 1/3 + ℤ. A global smooth chart identifies the resulting open region with ℝ⁴ and the pulled-back metrics depend continuously on θ in the registered topology. The removed rays lie strictly inside the future cone, leaving an exactly Minkowskian spatial end.

An isometry between two such regions is the restriction of an affine Lorentz transformation. On the null hyperplane, squared spacetime intervals between removed points recover squared Euclidean distances between their transverse positions. The two outer rows determine the orientation and integer translation, and the middle row detects the remaining phase. Conversely, an explicit null rotation realizes every allowed translation. The parameter action has a dense orbit and every orbit is countable and meager.

The examples are extendible, geodesically incomplete flat spacetimes. The registered class permits these domains. For the vacuum target we also check the coordinate Ricci equation on all of ℝ⁴. Write V for the varying null coordinate and w for the parameter along each fiber. In our coordinates the only possibly nonzero Christoffel symbols are Γ¹ᵢⱼ = (∂ⱼ∂ᵢV)/(∂w V). Differentiating this identity after multiplication by ∂w V cancels the quadratic connection terms in the Ricci tensor. Commutation of partial derivatives cancels the third derivatives.

## Reproduction

The original PC-42 V1 comparator accepted both targets in one 117-second run, awarding level A, milestone L4, and 2 points out of 2. See [the raw checker output](full-check.json) and [verification log](log.md).

Use the official PC-42 V1 package, Lean 4.35.0, and the package's comparator environment. From this repository run

```sh
python3 build_solution.py "$TASK/tests/verifier/lean/Challenge.lean" submission/Solution.lean
python3 "$TASK/tests/verifier/check.py" submission
```

Here `TASK` is the path to the unpacked official task. The builder combines the nine original proof modules with the definitions from your copy of the task. The standalone file and the gated task package are generated or obtained locally.

Problem and background: [Physics Commons PC-42](https://openrsi.foundation/openrsi-physics/#commons/p/PC-42), [Panagiotopoulos, Sparling and Christodoulou](https://arxiv.org/abs/2305.04818). OpenAI Codex assisted with the mathematical construction and the Lean proofs.
