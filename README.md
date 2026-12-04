# PC-42 · A continuous reduction for asymptotically flat spacetimes

We prove both registered theorems, `PC000042.asymptoticallyFlat_is_rich` and `PC000042.asymptoticallyFlatVacuum_is_rich`. The construction detects equivalence under **all** spacetime diffeomorphisms. Two parameters give isometric metrics exactly when their difference belongs to the countable dense subgroup ℤ + √2 ℤ of ℝ.

In null coordinates U = t − x and V = t + x, remove parallel null half-rays from Minkowski space. Each begins on U = 1 at V = 2 + y² + z². The transverse positions occupy three rows. At z = 0 take y ∈ ℤ, at z = 1 take y ∈ θ + √2 ℤ, and at z = 3 take y ∈ 1/3 + ℤ. A global smooth chart identifies the resulting open region with ℝ⁴ and the pulled-back metrics depend continuously on θ in the registered topology. The removed rays lie strictly inside the future cone, leaving an exactly Minkowskian spatial end.

An isometry between two such regions is the restriction of an affine Lorentz transformation. On the null hyperplane, squared spacetime intervals between removed points recover squared Euclidean distances between their transverse positions. The two outer rows determine the orientation and integer translation, and the middle row detects the remaining phase. Conversely, an explicit null rotation realizes every allowed translation. The parameter action has a dense orbit and every orbit is countable and meager.

The examples are extendible, geodesically incomplete flat spacetimes. The registered class permits these domains. For the vacuum target we also check the coordinate Ricci equation on all of ℝ⁴. Write V for the varying null coordinate and w for the parameter along each fiber. In our coordinates the only possibly nonzero Christoffel symbols are Γ¹ᵢⱼ = (∂ⱼ∂ᵢV)/(∂w V). Differentiating this identity after multiplication by ∂w V cancels the quadratic connection terms in the Ricci tensor. Commutation of partial derivatives cancels the third derivatives.

## Reproduction

The reviewed standalone file is pinned at commit 7facc36cad10b42a2173d33243d4f1f55fc1d1d7, with SHA-256 e7fc722179e22c7c8e09c6cf79661a90d0847c5ccf7738e9faa83089f6b90e17. The official intake accepted that file at L4, score 2, in attempt 2.

[REPRODUCTION.md](REPRODUCTION.md) gives commands to extract its exact Git blob bytes, verify the hash and run the official comparator directly. It also identifies the historical reconstruction and binds each recorded result to its source and SHA-256. The earlier 117-second record refers to the historical reconstruction.

The [redacted AI trajectory](trajectory/README.md) provides selected timestamped construction tool calls and their observed outputs.

Problem and background: [Physics Commons PC-42](https://openrsi.foundation/openrsi-physics/#commons/p/PC-42), [Panagiotopoulos, Sparling and Christodoulou](https://arxiv.org/abs/2305.04818). OpenAI Codex assisted with the mathematical construction and the Lean proofs.
