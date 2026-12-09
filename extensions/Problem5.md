# Global geometric obstructions to complete observables: extensions of PC-42

**Jing-Hong Han — working research note, 9 December 2026**

**Status:** analytic proof draft prepared with ChatGPT assistance; not independently refereed, not Lean-verified, and not an accepted Physics Commons submission for the three new classes. The accepted PC-42 result and its pinned proof are unchanged.

## 1. Scope and statement

Problem 5 of A. Panagiotopoulos, G. Sparling and M. Christodoulou, *Incompleteness Theorems for Observables in General Relativity*, Phys. Rev. Lett. 131, 171402 (2023), asks about richness of four families of smooth metrics on R^4: asymptotically flat (AF), maximal globally hyperbolic developments of Cauchy data (DCD), and vacuum solutions with positive/negative cosmological constant (VS+/VS−). The paper mentions unpublished preliminary results on DCD. No priority claim over those results is made here.

We propose the following unified answer, with explicit analytic proofs below for the three extensions.

**Theorem.** The family of maximal globally hyperbolic vacuum developments on R^4 is rich, even when restricted to flat developments with zero cosmological constant. For every fixed real Λ ≠ 0, the family of Lorentzian metrics on R^4 satisfying Ric(g)=Λg is rich, even when restricted to constant-sectional-curvature metrics. Together with the AF theorem already proved in this repository, these give affirmative answers to the four families of Problem 5 (for AF, with the spatial falloff definition registered in PC-42).

The fixed-Λ examples are not asserted to be geodesically complete or maximally extended. The DCD examples are maximal as Cauchy developments, not as arbitrary Lorentzian extensions. These distinctions are essential.

### Common reduction

Let H = Z + sqrt(2) Z. The discrete Polish group Z² acts continuously on R by (m,n)·θ = θ + m + sqrt(2)n. Every orbit is countable, dense and meager. Thus it suffices to construct, for each target family S, a continuous map θ ↦ g_θ into S equipped with the subspace C^∞ compact-open topology such that

$$g_\theta \simeq_{\rm diff} g_{\theta'} \quad\Longleftrightarrow\quad \theta'-\theta\in H.$$

Continuity implies Borel measurability. Equivalence means the existence of a global isometry, i.e. a diffeomorphism pulling one metric back to the other. No restrictions on the candidate diffeomorphisms are imposed. Theorem 1 of the source paper then excludes complete Borel observables with values in a Polish space, and its Theorem 2 supplies the corresponding consistency result under ZF+DC.

## 2. Fixed nonzero cosmological constant: VS+ and VS−

Fix L = sqrt(3/|Λ|). Let ε = −1 for Λ>0 and +1 for Λ<0. On (0,∞)×R³, with coordinates (w,x,y,z), let q be the quadratic form x²+y²+z² for ε=−1 and x²+y²−z² for ε=+1. The metric is

$$\bar g=\frac{L^2}{w^2}(\varepsilon\,dw^2+q(d\mathbf x)).$$

It is Lorentzian. It has sectional curvature −ε/L², hence Ric = −3ε g/L² = Λg. One verification is the quadric embedding below and its Gauss equation.

### 2.1 Parameter coding and global chart

In the transverse plane z=0 define

$$P_\theta=\{(n,0,0):n\in\mathbb Z\}\cup
\{(\theta+\sqrt2 n,1,0):n\in\mathbb Z\}\cup
\{(n+1/3,3,0):n\in\mathbb Z\}.$$

This is closed and locally finite. Let

$$\Omega_\theta=((1,3)\times\mathbb R^3)\setminus([2,3)\times P_\theta).$$

Define the nonnegative smooth function

$$h_\theta=z^2+(y^2+\sin^2(\pi x))((y-1)^2+\sin^2(\pi(x-\theta)/\sqrt2))((y-3)^2+\sin^2(\pi(x-1/3))).$$

Its zero set is precisely P_θ. For s∈R set u=(1+exp(−s))^(-1), and

$$w=1+u+\frac{u h_\theta}{h_\theta+1-u}.$$

The derivative in u is

$$1+\frac{h_\theta(h_\theta+1)}{(h_\theta+1-u)^2}>0.$$

At u→0 the limit is 1. At u→1 the limit is 2 on P_θ and 3 otherwise. Thus F_θ:(s,x,y,z)↦(w,x,y,z) is a bijection R^4→Ω_θ, smooth with smooth inverse by the implicit function theorem. The formula is jointly smooth in θ and the four source coordinates. Consequently g_θ=F_θ^*\bar g is a continuous family in the C^∞ compact-open topology: each finite jet is jointly continuous and convergence is uniform on compact sets. Each metric obeys Ric(g_θ)=Λg_θ.

### 2.2 Ambient rigidity

Use the five-dimensional vector space with bilinear form associated to Q(U,Y,V)=q(Y)−UV. The chart

$$U=1/w,\quad Y=\mathbf x/w,\quad V=(q(\mathbf x)+\varepsilon w^2)/w$$

is a diffeomorphism onto the part U>0 of Q=−ε. Direct differentiation gives

$$Q(dU,dY,dV)=w^{-2}(q(d\mathbf x)+\varepsilon dw^2).$$

The position vector is normal to the quadric, with squared norm −ε. The induced metric scaled by L² therefore has curvature −ε/L² by the flat ambient Gauss equation.

Any isometry between connected open subsets of this quadric extends to the restriction of an ambient linear Q-isometry. Indeed, at a point p, send p to its image p' and extend the tangent-space differential using the orthogonal decompositions into the tangent space and the non-null position-vector line. This gives a linear Q-isometry A. Its restriction and the original isometry have identical value and derivative at p. Local isometries agree on a normal neighborhood when their first jets agree; propagating along paths in the connected domain yields equality everywhere. More explicitly, the set of points where both value and derivative agree is nonempty, open by geodesic uniqueness, and closed by continuity.

Suppose A maps Ω_θ onto Ω_θ' in the quadric. Their closures lie in 1/3≤U≤1; the chart and inverse are continuous throughout this closed slab. Their boundaries comprise the entire two sheets w=1,3 and the locally finite family of one-dimensional slit segments with 2≤w≤3 and spatial coordinates in P_θ. The union of the two sheets is intrinsically distinguished in the boundary as the set of points of local topological dimension three (the slit interiors and free endpoints have local dimension one). At a sheet/slit junction the local set is a smooth three-dimensional sheet with a single attached arc, still of dimension three. The two sheets are the two connected components of that distinguished set. Hence A permutes these sheets.

At U=c, a sheet is the graph V=(q(Y)+ε)/c over all Y∈R³ (equivalently q(Y)−cV=−ε). Its affine span is the full hyperplane U=c: the differences of graph points span the three Y directions and the V direction by taking Y and −Y and using q(Y)≠0. Thus the linear functional U∘A is constant on U=1, and consequently U∘A=kU for a nonzero constant k. It maps the two constants {1,1/3} onto themselves. A swap would require k=1/3 and k=3 simultaneously, so k=1 and w is preserved.

On w=2 the induced map of the full three-dimensional sheet is an isometry of the flat metric (L²/4)q. Such an isometry is affine with q-orthogonal linear part (the connection coefficients in flat coordinates vanish). The missing points at w=2 are exactly P_θ, and A maps them bijectively onto P_θ'. Their affine span is z=0, which is positive definite for either choice of q. The restriction is therefore a Euclidean affine isometry of that plane.

### 2.3 Exact equivalence

The only lines in the plane containing infinitely many points of P_θ are y=0,1,3: any other line meets each of these three in at most one point. The pairwise distances of these lines are 1,2,3. Since the distances are distinct, any permitted isometry preserves each line individually. On each row it acts as x↦σx+a with the same σ∈{+1,−1} and a∈R, and fixes y. The first row forces a∈Z. The third row forces σ/3+a≡1/3 modulo Z, which excludes σ=−1. The middle row then requires θ+a≡θ' modulo sqrt(2)Z. Thus θ'−θ∈H.

Conversely, if θ'−θ=m+sqrt(2)n, the translation x↦x+m preserves the outer rows and sends P_θ to P_θ'. It preserves w and the constant-curvature metric, hence gives an isometry of the slit domains, and conjugation by their charts gives an isometry on R^4.

This proves the exact reduction for every fixed Λ≠0. Both VS+ and VS− contain such a fixed-Λ rich subfamily and are therefore rich.

## 3. Flat maximal globally hyperbolic vacuum developments: DCD

Write η=−dt²+dx₁²+dx₂²+dx₃² on Minkowski space. For r,φ∈R define the future-directed null vector

$$k(r,\phi)=(\cosh r,\sinh r,\cos\phi,\sin\phi)$$

and the corresponding unit spatial direction

$$n(r,\phi)=(\tanh r,\operatorname{sech} r\cos\phi,\operatorname{sech} r\sin\phi).$$

Let N_θ consist of the directions associated with

- (r,φ)=(m,0), m∈Z;
- (r,φ)=(θ+sqrt(2)m,π/3), m∈Z;
- (r,φ)=(m+1/3,π), m∈Z;

together with the two poles ±e₁. It is a compact countable subset of S² with exactly these two accumulation points. Let

$$f_\theta(\mathbf x)=\max_{n\in N_\theta} n\cdot\mathbf x,\qquad D_\theta=\{(t,\mathbf x):t>f_\theta(\mathbf x)\}.$$

The function f_θ is finite, convex, positively homogeneous and 1-Lipschitz. The domain is nonempty, open and convex. The poles imply t>|x₁|, in particular t>0. Give it the restricted Minkowski metric.

### 3.1 A smooth Cauchy time and parameter-dependent global chart

Choose once and for all an enumeration j↦n_j(θ) of the two poles and the three integer-indexed rows (each exactly once), using the same index labels for every θ. Put

$$d_j=t-n_j(\theta)\cdot\mathbf x,\qquad T_\theta=t-\sum_{j\ge1}2^{-j}/d_j.$$

On the joint open set of (θ,t,x) with t>f_θ(x), the denominators are locally uniformly bounded below. To see joint openness, all n_j are uniformly Lipschitz in θ, since tanh and sech have bounded derivatives, so f_θ(x) is jointly continuous by the uniform maximum bound. All higher θ derivatives of n_j are uniformly bounded as well (derivatives of tanh and sech are bounded on R). Hence on every compact subset of this joint open set each fixed-order partial derivative of 1/d_j is uniformly bounded in j. The geometric weights ensure normal convergence of the series of every derivative. Thus T is jointly smooth.

Its time derivative is 1+Σ2^(-j)/d_j² and its spatial gradient is −Σ2^(-j)n_j/d_j². The triangle inequality gives

$$\partial_t T_\theta-|\nabla_{\mathbf x}T_\theta|\ge 1.$$

In particular T is strictly increasing along every future causal curve, with timelike gradient. At fixed x, t↦T_θ(t,x) increases strictly. At the lower endpoint f_θ(x), at least one denominator vanishes since the maximum is attained by a direction present in the enumeration, so T→−∞. At t→∞ all denominators grow and T→∞. Therefore

$$(t,\mathbf x)\mapsto(T_\theta(t,\mathbf x),\mathbf x)$$

is a diffeomorphism D_θ→R⁴, with inverse jointly smooth in θ by the implicit function theorem. Pulling back η via this inverse gives a family g_θ continuous in the C^∞ compact-open topology.

To establish the Cauchy property, parametrize any inextendible future-directed causal curve by t; its spatial speed is at most one. Every d_j is nondecreasing. If the future t-endpoint were finite, the curve would converge in Minkowski space by the speed bound. From any initial interior point all d_j are at least the strictly positive minimum there, so that endpoint would be interior and the curve could be extended. Hence t→∞ to the future and T→∞ (the weighted reciprocal sum is bounded by its value at the initial point). To the past t decreases but is bounded below by zero. The spatial coordinates converge to a finite limit, necessarily on the boundary, or the curve would be extendible. At that boundary point a maximizing n∈N_θ has d_j→0 for its index j; thus T→−∞. Therefore each level of T meets every inextendible causal curve exactly once. The level Σ={T=0} is a smooth spacelike Cauchy hypersurface diffeomorphic to R³. The existence of a Cauchy hypersurface gives global hyperbolicity. The induced first and second fundamental forms satisfy the vacuum constraints since the ambient metric is flat.

### 3.2 Maximality as a vacuum Cauchy development

We prove that no proper smooth globally hyperbolic vacuum Cauchy extension preserves Σ as a Cauchy hypersurface. Let i:D_θ→M' be such an extension, identifying D_θ with its open image. The Riemann tensor R of the smooth vacuum metric on M' satisfies, by the differential Bianchi identity, the vanishing Ricci tensor, and commutation of covariant derivatives,

$$\nabla^a\nabla_a R=Q(R,R),$$

where Q is a fixed tensorial bilinear contraction (the precise signs are immaterial for this argument). Regard this as a linear normally hyperbolic equation for R with smooth zeroth-order coefficient B(X)=Q(R,X), since R is the given curvature field of the hypothetical extension. R and its normal derivative vanish on Σ, which lies in an open flat neighborhood. Global Cauchy uniqueness for linear normally hyperbolic systems on a smooth globally hyperbolic spacetime implies R=0 on all of M'. This is a standard uniqueness theorem; it is not an assumption of flatness of arbitrary extensions.

By the globally hyperbolic splitting theorem, M' is diffeomorphic to R×Σ and therefore simply connected. Its flat Levi-Civita connection admits a global parallel orthonormal frame obtained by parallel transport from a point (flatness and simple connectedness give path independence). Its dual coframe is closed by torsion-freeness and is exact by simple connectedness. Integrating the coframe gives a smooth local isometry dev:M'→R^{1,3}. Normalize its value and frame at one point of D_θ so that dev∘i is the identity on D_θ. This equality follows from parallelism, or uniqueness of local flat isometries with a fixed first jet. Global injectivity of dev is not needed.

If i(D_θ) is proper, its boundary in the connected M' is nonempty. Choose p there and a sequence p_l in i(D_θ) converging to p. By continuity, dev(p_l) converges to dev(p) in the closure of D_θ. If dev(p) were interior to D_θ, then i(dev(p_l))=p_l would converge also to i(dev(p)), contradicting Hausdorffness and p outside the open image. Hence dev(p) lies on ∂D_θ. There is n∈N_θ with dev(p)^0−n·dev(p)^sp=0.

Choose the nonzero null tangent at p mapped by ddev to (1,n). The maximal geodesic through p with this tangent is an inextendible causal curve in M'; a finite affine endpoint in M' would permit geodesic extension (locally dev supplies flat coordinates), and a convergent infinite-affine endpoint is likewise impossible because its dev image is an affine null line with nonzero tangent. Its dev image lies entirely in the null hyperplane t−n·x=0, since local isometries map affinely parametrized geodesics to straight lines. It therefore never meets i(Σ), whose dev image lies in t−n·x>0. This contradicts the Cauchy property in M'.

Thus D_θ admits no proper extension as a globally hyperbolic vacuum development of its induced initial data. By the Choquet-Bruhat–Geroch maximal development theorem (every vacuum development embeds into its MGHD), D_θ itself is an MGHD. The argument does not assert that it is inextendible as a Lorentzian manifold; its embedding in full Minkowski space is not a Cauchy extension of Σ.

### 3.3 Rigidity of the conical domains

An isometry between connected open subsets of Minkowski space is the restriction of an affine Lorentz transformation F(p)=Ap+b: preservation of the flat Levi-Civita connections implies vanishing second derivatives. If F(D_θ)=D_θ', then it maps their closed convex cones C_θ=closure(D_θ) onto each other.

The lineality of C_θ consists of vectors orthogonal, in the sense t−n·x=0, to all the defining null directions. The poles give t=x₁=0; the φ=0 row then gives x₂=0 and the φ=π/3 row gives x₃=0. Thus lineality is trivial, so 0 is an extreme point: if 0 is the midpoint of two cone points they are opposites and both vanish. No nonzero cone point is extreme, since it is the midpoint of 0 and twice itself. An affine bijection preserves extreme points, hence b=0.

The Lorentz transformation A is future-oriented: it sends the future timelike vector (1,0,0,0) in D_θ to a timelike vector in D_θ' with positive t. For a unit vector m,

$$(1,m)\in\partial D_\theta\ \Longleftrightarrow\ \max_{n\in N_\theta} n\cdot m=1\ \Longleftrightarrow\ m\in N_\theta.$$

The last equivalence uses compactness and equality in the Euclidean Cauchy–Schwarz inequality. By homogeneity A maps the future boundary null rays onto one another. Its induced homeomorphism of the sphere of future null directions therefore sends N_θ to N_θ' and preserves their unordered pair of accumulation points ±e₁.

These two null lines span the nondegenerate (t,x₁) plane. Preservation of their unordered pair forces A to preserve this plane and its Euclidean orthogonal complement. In the first plane a future-preserving Lorentz map is a boost, possibly composed with x₁ reflection; on the complement it is an O(2) transformation. In the k(r,φ) representation, where the transverse component has unit length, the resulting direction action is exactly

$$r\mapsto\sigma r+a,\qquad \phi\mapsto R\phi,\qquad \sigma\in\{-1,1\},\ a\in\mathbb R,\ R\in O(2).$$

Here R acts on (cosφ,sinφ). No extra direction-dependent scaling appears because the orthogonal transverse component remains of norm one. The three distinct angular directions 0,π/3,π have three pairwise smaller angular distances π/3,2π/3,π. Any O(2) map preserving their set fixes all three individually (the incident distance pairs are different). Therefore the three rows cannot be interchanged.

The r-lattice on the first row implies a∈Z. The third row forces σ/3+a≡1/3 modulo Z, so σ=+1. The middle row gives θ+a≡θ' modulo sqrt(2)Z, hence θ'−θ∈H.

Conversely, if θ'−θ=m+sqrt(2)n, a Lorentz boost of rapidity m along x₁ sends N_θ to N_θ' on the sphere of future null rays. The defining inequalities are −η(k,p)>0 with k the corresponding future null representatives, including the poles. Under the boost both the vectors and these inequalities transform covariantly, and positive rescalings do not change them. Thus the boost maps D_θ isometrically onto D_θ'. Conjugating by the global charts proves the reverse implication for g_θ.

This proves the DCD reduction with flat vacuum MGHD witnesses.

## 4. AF result and combined conclusion

For AF, the existing [PC-42 README](../README.md) and [pinned formal proof](https://github.com/youn34756-ship-it/PC-42/blob/7facc36cad10b42a2173d33243d4f1f55fc1d1d7/submission/Solution.lean) establish richness of the registered spatially asymptotically flat family and its Ricci-flat subfamily. The exact official target definitions are retained in that proof. See [official 2/2 checker result](https://github.com/OpenRSI-Foundation/physics-commons/issues/156#issuecomment-7385221135) and [Audited acceptance](https://github.com/OpenRSI-Foundation/physics-commons/issues/156#issuecomment-7423040794). This acceptance applies only to PC-42, not the present extensions.

Together the arguments yield candidate answers to all four classes of Problem 5 under the stated definitions. The geometry is locally flat (AF and DCD witnesses) or of constant curvature (VS witnesses), so the particular richness obstruction exhibited here comes from global domains and their isometry types rather than varying local curvature or propagating gravitational radiation. This is not a claim about every possible restricted physically admissible family.

## 5. Verification and scope checklist

- [x] Match DCD and VS definitions against Problem 5 of the 2023 paper.
- [x] Construct explicit smooth global charts on R⁴ and continuous parameter maps.
- [x] Give both directions of each isometry-equivalence statement.
- [x] Address arbitrary isometries using ambient/affine rigidity, not just the intended symmetries.
- [x] Give a Cauchy time function and a no-proper-vacuum-Cauchy-extension argument for DCD.
- [ ] Independent expert verification of the new arguments (in particular ambient boundary rigidity and the MGHD argument).
- [ ] Lean formalization and machine checking of the three new classes.
- [ ] Full literature/priority audit; the original paper already mentions preliminary DCD results.
- [ ] Check stronger alternative AF, maximality or completeness definitions if required by a future journal.

No official certification for the new classes is claimed. This file is a working analytic research note rather than a peer-reviewed publication.

## References

1. A. Panagiotopoulos, G. Sparling, M. Christodoulou, Incompleteness Theorems for Observables in General Relativity, Phys. Rev. Lett. 131, 171402 (2023). [DOI](https://doi.org/10.1103/PhysRevLett.131.171402), [arXiv:2305.04818v2](https://arxiv.org/abs/2305.04818v2). See Problem 5, the richness definition and Theorems 1–2.
2. Y. Choquet-Bruhat, R. Geroch, Global aspects of the Cauchy problem in general relativity, Commun. Math. Phys. 14, 329–335 (1969). [DOI](https://doi.org/10.1007/BF01645389).
3. A. N. Bernal, M. Sánchez, Smoothness of time functions and the metric splitting of globally hyperbolic spacetimes. [arXiv:gr-qc/0401112](https://arxiv.org/abs/gr-qc/0401112).
4. C. Bär, N. Ginoux, F. Pfäffle, Wave Equations on Lorentzian Manifolds and Quantization (EMS, 2007), Chapter 3, global Cauchy uniqueness for normally hyperbolic operators. [arXiv:0806.1036](https://arxiv.org/abs/0806.1036).
5. Physics Commons, [PC-42](https://openrsi.foundation/openrsi-physics/#commons/p/PC-42), [submission #156](https://github.com/OpenRSI-Foundation/physics-commons/issues/156).
