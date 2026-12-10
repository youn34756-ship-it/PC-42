# Universal Borel complexity of general relativity without local curvature degrees of freedom

Working proof package, 10 December 2026. Prepared with ChatGPT assistance.
**Status:** analytic research note, not a journal submission or independent referee certification. Only PC-42's two original registered richness theorems are Lean-checked and officially Audited. The stronger results below use ordinary mathematics, including published theorems from descriptive set theory.

## 1. Main results and exact scope

Write E for global Lorentzian isometry, i.e. equivalence by arbitrary smooth diffeomorphisms, on smooth signature (-,+,+,+) metrics on R^4 with the smooth compact-open topology. Let E_infty be the orbit relation of the left Bernoulli shift F_2 acting on 2^(F_2), universal among countable Borel equivalence relations. Mutual Borel reducibility is denoted by ~_B. On restricted metric classes use the trace Borel structure; no separate claim of Borel definability of every class is required.

The analytic results in this proof package are

$$E_{\rm flat,AF}\sim_B E_{\rm vac,AF}\sim_B E_{\rm vac}\sim_B E_{\rm Lor}\sim_B E_\infty,$$
$$E_{\rm flat,MGHD}\sim_B E_{\rm vac,MGHD}\sim_B E_\infty,$$
$$E_{\rm const.curv.,\Lambda}\sim_B E_{\rm Einstein,\Lambda}\sim_B E_\infty \qquad (\Lambda\ne0\text{ fixed}).$$

The AF condition is the spatial end condition of PC-42; MGHD means maximal globally hyperbolic vacuum Cauchy development, not inextendibility as a bare Lorentzian manifold. The AF and MGHD results are separate, not a claim about their intersection. The fixed-Lambda metrics are not assumed geodesically complete. The flat MGHD witnesses are future causally geodesically complete.

The four richness claims in Problem 5 are proved by the continuous dense-meager-orbit reductions in [Problem5.md](../extensions/Problem5.md), together with the checked AF result. Exact E_infty bounds are stronger statements about Borel reducibility, not by themselves the definition of richness used in the 2023 paper.

For Problem 6, the proof constructs complete Borel orbit-valued observables with target group SO^+(1,3) and the norm unitary group of the separable unital reduced group C*-algebra C*_r(F_2). No locally compact abelian target suffices for the full family. This answers the two existence questions; it does NOT classify all Polish groups and all subsets of Einstein metrics.

## 2. Proof dependencies already in this repository

* [Official accepted PC-42 issue](https://github.com/OpenRSI-Foundation/physics-commons/issues/156#issuecomment-7423040794): Audited, with A/L4, two of two registered targets. [Official checker](https://github.com/OpenRSI-Foundation/physics-commons/issues/156#issuecomment-7385221135); [pinned Lean artifact](https://github.com/youn34756-ship-it/PC-42/blob/7facc36cad10b42a2173d33243d4f1f55fc1d1d7/submission/Solution.lean).
* [Problem5.md](../extensions/Problem5.md): continuous reductions from translation of R by Z+sqrt(2)Z for DCD and both signs of Lambda. Section 3.2 proves maximality of the flat regular domains.
* [Problem6.md](../extensions/Problem6.md): Section 2 constructs a faithful proper frame-bundle metric structure with a Borel parameter map; Sections 3 and 4 prove the universal countable lower bound in the flat AF class; Sections 5--7 prove the generalized observable claims.

The upper bound follows from Hallbäck--Malicki--Tsankov (HMT), *Continuous logic and Borel equivalence relations*, Corollary 7.5 and Remark 7.1. For clarity, the application is as follows. On the full frame bundle, solder and connection forms yield a natural positive-definite metric h. Canonically properize its length metric d using the positive 1-Lipschitz local compactness radius rho(p)=min(1,sup{r: closed d-ball(p,r) is compact}). The new length density 1/rho gives a complete locally compact length metric D: the bound |log rho(p)-log rho(q)|<=D(p,q) makes every D-Cauchy tail lie in a compact local d-ball. Connect the two frame components by the isometric right involution diag(-1,1,1,1) as in the linked proof. Then D is proper. The bounded metric delta=D/(1+D) has compact closed balls of radius less than one. Add distance-to-closed-set predicates encoding the old length metric, rational right frame actions, and all frame components of g. The predicates are uniformly Lipschitz. Preservation of the old length metric and frame actions implies smoothness and descent to the base by Myers--Steenrod. The derivative discrepancy B between a frame map and the natural lift is orthogonal in every conjugate by GL(4,R), hence B=+I or -I; preservation of frame components thus implies base isometry.

Distances, compactness radii, and all predicates are Borel by countable polygonal-path approximations, compact exhaustion, and countable dense infima. The invariant class of bounded complete structures with compact balls of every radius below one and chains of steps below one is Borel (test total boundedness on rational balls about dense centers and finite chains on the dense sequence). Every such structure is pseudo-connected in HMT's sense. Continuous Lopez--Escobar expresses the class by a theory in a countable fragment; HMT 7.5 applies. This gives E_Lor <=_B E_infty. Restrict the reduction to each class in Section 1.

The following two new lower bounds upgrade the earlier Problem 5 richness constructions to exact degrees.

## 3. Decorated hyperbolic configurations

For d=2 or 3, choose a discrete torsion-free free subgroup Gamma isomorphic to F_2 of Isom(H^d), using the subgroup of PSL(2,R) generated by the matrices ((1,2),(0,1)) and ((1,0),(2,1)), and the standard inclusion in Isom(H^3) when d=3. Freeness is Sanov's theorem; discreteness follows from integrality. The stabilizer of any chosen o is trivial because point stabilizers are compact and Gamma is discrete and torsion-free. Consequently inf_{gamma != e} dist(o,gamma o)=s>0.

Choose 0<epsilon<s/10. Inside B(o,epsilon) choose a generic configuration C_0 of d+1 points whose unit future hyperboloid representatives are linearly independent in R^(1,d), with all pair distances distinct. Add a generic extra point to form C_1, still with all pair distances distinct. Such choices follow by avoiding finitely many proper analytic equality loci. Define

$$P_\alpha=\bigcup_{\gamma\in\Gamma}\gamma C_{\alpha(\gamma)},\qquad \alpha\in 2^\Gamma.$$

The universal set P_* = union of all gamma C_1 is locally finite and closed in H^d. Graph edges of length <3epsilon recover the clusters: within a cluster all distances <2epsilon and across clusters all distances >s-2epsilon. Cardinality recovers the bit. An isometry sending the identity cluster to gamma C_i of the same bit, composed with gamma^(-1), fixes C_i setwise. Distinct pair distances force every vertex fixed; linear independence then forces the ambient hyperbolic isometry to be the identity. Conversely left multiplication by gamma realizes the corresponding shift. Thus

$$P_\alpha\cong P_\beta\quad\Longleftrightarrow\quad\exists\gamma\in\Gamma:\ \beta=\gamma\cdot\alpha.$$

This is valid for full hyperbolic isometry groups, including reflections. On any compact subset only finitely many cluster choices occur.

## 4. Exact degree of flat maximal vacuum Cauchy developments

In R^(1,3) use coordinates (t,x_1,x_2,x_3), Minkowski metric eta. Let C be the equatorial circle n_3=0 on the sphere S^2 of future null directions. Identify the northern hemisphere with H^2 by

$$n\longmapsto (1/n_3,n_1/n_3,n_2/n_3),\qquad n_3>0.$$

This is a bijection onto the future unit hyperboloid, equivariant for the Lorentz group of the subspace x_3=0 extended to fix e_3. Let A_alpha be C together with the image of the configuration P_alpha of Section 3 under the inverse of this map. This is compact: any limit point of its discrete part not already in it must lie on C. Its derived set is exactly C. It depends continuously on alpha in the Hausdorff topology, since every closed cap n_3>=delta>0 meets the universal configuration in a finite set, and all remaining points approach the fixed equator as delta decreases.

Define the open convex domain

$$D_\alpha=\{(t,\mathbf x):t>h_\alpha(\mathbf x)\},\qquad h_\alpha(\mathbf x)=\max_{n\in A_\alpha}n\cdot\mathbf x.$$

It is a future set with t>0, since the equator contains antipodal directions. It is nonempty and convex; h is 1-Lipschitz and positively homogeneous.

### 4.1 A Borel (indeed continuous in smooth compact-open topology) global chart

Enumerate the possible discrete directions p_j in the northern hemisphere and fix positive summable weights w_j. Let m be normalized arclength on C and set d_n=t-n·x. On D_alpha put

$$T_\alpha(t,\mathbf x)=t-\int_C d_n^{-2}\,dm(n)-\sum_{j:\ p_j\in A_\alpha}w_j d_{p_j}^{-2}.$$

All denominators are positive. On compact subsets of the joint parameter-domain space they are uniformly bounded below by a positive constant, using Hausdorff continuity of A_alpha. Termwise derivatives in spacetime converge uniformly on those compact subsets, since |n|=1 and the weights are summable. The indicators of individual discrete directions are clopen in the parameter. Thus T and all its spacetime derivatives are jointly continuous and T is smooth in spacetime. Its temporal derivative minus the norm of its spatial gradient is at least one, by the triangle inequality applied to the derivative of each negative reciprocal square.

At fixed x, T tends to infinity as t tends to infinity. It tends to minus infinity as t decreases to h_alpha(x): if a maximizing direction is discrete, its weighted term diverges. If a maximizer n_0 lies on C, set delta=t-n_0·x. For angular distance s from n_0 one has d_n<=delta+|x|s. The integral of (delta+L s)^(-2) over a fixed small arc diverges as delta->0, for any fixed L>=max(1,|x|). Thus (t,x) -> (T_alpha,x) is a smooth diffeomorphism onto R^4. Monotonicity, continuity, the implicit function theorem and derivative formulas for inverses show that the inverse charts depend continuously on alpha in the smooth compact-open topology. In particular pulling back eta gives a Borel family on the fixed R^4.

Every inextendible future causal curve has increasing t and spatial speed <=1 when parametrized by t. Each d_n is nondecreasing. If t has a finite future endpoint, x converges and every d_n stays above the same positive lower bound from an interior point; the endpoint is interior, contradicting inextendibility. Thus t tends to infinity and T also tends to infinity (the integral and sum are bounded along the future curve). Toward the past t decreases to a finite nonnegative value and x converges. The limit must be on the boundary; a maximizing direction has d_n tending to zero, and the same integral or discrete divergence argument applies, with |x| bounded. Hence T tends to minus infinity. Every T-level is therefore a smooth spacelike Cauchy surface, diffeomorphic to R^3. The flat spacetime is globally hyperbolic and future causal geodesically complete: straight future causal rays remain in the domain for all nonnegative affine parameters.

### 4.2 Maximality as a vacuum Cauchy development

Use Sigma={T=0}. The proof in Problem5.md, Section 3.2, applies without a countability assumption on A_alpha: in a hypothetical proper smooth vacuum globally hyperbolic Cauchy extension with Sigma still Cauchy, the curvature solves a normally hyperbolic equation Box R=Q(R,R). Its Cauchy data vanish since the image contains an open flat neighborhood of Sigma. Cauchy uniqueness applied as a linear equation with the given smooth R-dependent coefficient implies flatness everywhere. The extension is simply connected by Cauchy splitting, so the flat connection yields a global developing local isometry into Minkowski space, normalized to be the identity on D_alpha. At a boundary point of the embedded domain the developing image is in its Minkowski boundary (an interior image would contradict Hausdorffness using a convergent sequence from the domain). A support null plane t-n·x=0 exists by compactness of A_alpha. The maximal null geodesic with developing tangent (1,n) through this boundary point has developing image in that plane, and is an inextendible causal curve. It cannot meet Sigma, where t-n·x>0. This contradicts the Cauchy property. By the maximal vacuum Cauchy development theorem, D_alpha is the MGHD of its induced data.

### 4.3 Isometry rigidity

Any isometry of the connected Minkowski open domains is affine Lorentz, since preservation of the flat connection gives zero coordinate second derivatives. It maps their closed cones onto one another. Their lineality is trivial: the equator inequalities for v and -v force t=x_1=x_2=0, and a northern direction then forces x_3=0. Hence the origin is the unique extreme point (any nonzero cone point is the midpoint of zero and twice itself), so the affine translation part vanishes. The Lorentz map preserves the future cone because it sends a future timelike vector in D_alpha to a timelike vector with positive t.

The null rays of the boundary are exactly A_alpha: h_alpha(n)=1 for unit n iff n is in A_alpha, by compactness and equality in Cauchy--Schwarz. The induced celestial homeomorphism preserves the derived set C. The corresponding equatorial null rays span the subspace x_3=0, so the Lorentz map preserves that subspace and its orthogonal line. It fixes e_3 rather than negating it, since the nonempty discrete northern sets are mapped onto one another. On the northern hemisphere its action is exactly the full hyperbolic isometry group of H^2 in the displayed coordinates. Section 3 gives equivalence precisely up to the F_2 shift. Conversely every such shift extends to a Lorentz transformation preserving all defining inequalities, so maps the domains isometrically. This supplies E_infty <=_B E_flat,MGHD. The upper bound of Section 2 yields equality of degrees.

## 5. Exact degree at every fixed nonzero cosmological constant

Fix L=sqrt(3/|Lambda|), and let epsilon=sign(Lambda). Use the five-dimensional ambient quadratic form

$$Q(X)=\eta_{1,3}(X_{0:3},X_{0:3})+\epsilon X_4^2.$$

The quadric Q=epsilon L^2 has the desired constant sectional curvature epsilon/L^2 by the flat ambient Gauss equation. It contains a hyperbolic slicing:

$$X=(a(T)p,c(T)),\quad p\in H^3,$$
$$a(T)=L\sinh(T/L),\ c(T)=L\cosh(T/L)\quad(\epsilon=+1),$$
$$a(T)=L\sin(T/L),\ c(T)=L\cos(T/L)\quad(\epsilon=-1).$$

Take 0<T_1<T_2<T_3<pi L/2 equally spaced, with Delta=T_2-T_1. Both slices have a>0 and c>0 strictly monotone. The induced metric is -dT^2+a(T)^2 h_H3, since -a'^2+epsilon c'^2=-1. The slicing embeds diffeomorphically onto an open subset of the quadric. For P_alpha in H^3 from Section 3 remove [T_2,T_3) x P_alpha from (T_1,T_3) x H^3 to form Omega_alpha.

Construct smooth nonnegative h_alpha(p) vanishing exactly on P_alpha by 1 minus the locally finite sum of disjointly supported smooth bumps centered at the selected points, each attaining one only at its center. Dependence on alpha is locally finite. For u=(1+exp(-s))^(-1) define

$$T=T_1+\Delta\left(u+\frac{u h_\alpha(p)}{h_\alpha(p)+1-u}\right).$$

The derivative of the bracket in u is 1+h(h+1)/(h+1-u)^2>0. The lower limit is 0, the upper limit is 1 if h=0 and 2 otherwise. Hence (s,p) maps diffeomorphically onto Omega_alpha, and using H^3 diffeomorphic to R^3 gives a continuous smooth-compact-open family of metrics on R^4, all with Ric=Lambda g.

An isometry of two connected open quadric subsets extends to a linear ambient Q-isometry: extend its first jet by the normal position-vector line and propagate equality by geodesic uniqueness along paths. The boundary of Omega_alpha in the quadric consists of the full two hyperbolic sheets T=T_1,T_3 and the locally finite slit arcs T_2<=T<=T_3 above P_alpha. No other finite ambient limits arise because a is bounded away from zero on the closed time interval. The points of local topological dimension three in the boundary are exactly the two sheets (including their slit junctions); their connected components distinguish them from the one-dimensional slit interiors and free endpoints. The ambient isometry permutes these two sheets. Each has full affine span X_4=c(T_i), because the future hyperboloid in the other four coordinates has full affine span there. Thus X_4 composed with the ambient linear map equals k X_4, with k nonzero. The unordered distinct positive constants c(T_1), c(T_3) must be permuted by multiplication by k; swapping would require two inconsistent ratios, so k=1. By Q-orthogonality the map fixes the e_4 line pointwise, and restricts to a Lorentz map in the first four coordinates preserving the future hyperboloid. In particular it preserves T and acts by a hyperbolic isometry on H^3.

At T=T_2 the missing points are precisely P_alpha. The isometry condition now reduces to the F_2 shift by Section 3. The converse holds by extending the hyperbolic isometry linearly to fix e_4. Therefore E_infty <=_B E_const.curv.,Lambda for both signs at every fixed Lambda. The global upper bound gives the stated exact degrees. These are domain examples, not claims about complete de Sitter or anti-de Sitter manifolds.

## 6. Interpretation, verification and remaining work

The common obstruction in the witnesses is global isometry type, not varying local curvature. The exact complexity is universal among COUNTABLE Borel equivalence relations, not among all Borel equivalence relations. The generalized observables are mathematical orbit invariants and do not supply operational measurements or a quantization.

Analytic audit: the upper bound, decorated configuration rigidity, charts, Cauchy and maximality conditions, and both directions of the lower reductions have explicit proofs in this package and its two linked notes. The official verified PC-42 result remains separate. This does not constitute independent refereeing, Lean verification of the new exact degrees, a complete classification for Problem 6, or a full priority search. In particular, no classification of complete AF MGHDs, and no claim of priority over the original authors' mentioned unpublished DCD results, is made.

## References

1. Panagiotopoulos, Sparling and Christodoulou, Phys. Rev. Lett. 131, 171402 (2023), https://arxiv.org/abs/2305.04818.
2. Hallbäck, Malicki and Tsankov, *Continuous logic and Borel equivalence relations*, https://arxiv.org/abs/2109.08559, Remark 7.1 and Corollaries 7.4--7.5.
3. Dougherty, Jackson and Kechris, *The structure of hyperfinite Borel equivalence relations*, Trans. AMS 341 (1994), 193--225.
4. Bergfalk and Smythe, *Manifold classification from the descriptive viewpoint*, https://arxiv.org/abs/2512.24996 (related hyperbolic-manifold complexity results; compare before journal submission).
5. Cotton, *Abelian group actions and hypersmooth equivalence relations*, Ann. Pure Appl. Logic 173 (2022), 103122, https://doi.org/10.1016/j.apal.2022.103122.
6. Other proof dependencies and citations: [Problem5.md](../extensions/Problem5.md) and [Problem6.md](../extensions/Problem6.md).
