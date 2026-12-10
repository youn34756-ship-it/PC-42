# Borel classification of Lorentzian spacetimes and generalized observables

**Jing-Hong Han — working research note, 10 December 2026**

Prepared with ChatGPT assistance. **Status: analytic proof draft; not independently refereed or Lean-verified.** This note is an extension of PC-42, not a claim of new official acceptance. The original checked PC-42 artifact and the Problem 5 note are unchanged.

## 1. Statements and scope

Panagiotopoulos, Sparling and Christodoulou, *Incompleteness Theorems for Observables in General Relativity*, Phys. Rev. Lett. 131, 171402 (2023), Problem 6, ask for which Polish groups G and families S of Einstein metrics a definable complete G-observable exists. They specifically ask whether locally compact groups or unitary groups of separable C*-algebras suffice.

Let L be the space of smooth Lorentzian metrics of signature (-,+,+,+) on R^4, with the smooth compact-open topology. This is a standard Borel space: the signature condition at all points can be imposed on a countable compact exhaustion using the openness of the signature condition in the finite-dimensional space of symmetric matrices. Write E_GR for global isometry (equivalence by arbitrary smooth diffeomorphism of R^4). Let E_vac be its restriction to Ricci-flat metrics, and E_AF,vac its restriction to the asymptotically flat vacuum class with the spatial end definition registered in PC-42.

For equivalence relations E,F, E ≤_B F means that a Borel map reduces E to F in both directions of the equivalence; E ~_B F denotes mutual Borel reducibility. On any restricted class whose independent Borel regularity has not been established, the notation refers to its trace Borel structure and the restrictions of the maps below. No claim about the independent Borel complexity of the subset of metrics admitting an AF end is needed.

Let Γ be a free group on two generators. Its left shift on 2^Γ, defined by (γ·α)(h)=α(γ^(-1)h), induces E_infty, the universal countable Borel equivalence relation.

**Main theorem (analytic proof draft).**

$$E_{\mathrm{AF,vac}}\sim_B E_{\mathrm{vac}}\sim_B E_{\mathrm{GR}}\sim_B E_\infty.$$

In fact the lower reduction uses flat Ricci-flat metrics with an exactly Minkowskian spatial end. The upper reduction applies to the entire space L, without imposing Einstein's equations.

**Corollaries.**

1. No complete Borel observable with values in a standard Borel space classified by equality exists for L, E_vac, or E_AF,vac.
2. No locally compact abelian Polish group acting continuously on a Polish space admits a complete Borel generalized observable on any of these three families.
3. The proper orthochronous Lorentz group SO^+(1,3) admits such a complete Borel generalized observable, via a continuous action on an explicitly described compact metrizable space.
4. The norm-topological unitary group U(C_r^*(Γ)) of a separable unital C*-algebra likewise admits a complete Borel generalized observable.

For the full family, and for each of the rich subfamilies in the main theorem, a group G can serve as target exactly when E_infty is Borel reducible to some continuous Polish G-action. This is a criterion, not a classification of all Polish groups and all subsets in Problem 6. The word observable here refers to the orbit-valued mathematical notion in Problem 6, not a concrete measured scalar or quantum observable operator.

## 2. Upper bound: E_GR ≤_B E_infty

### 2.1 Natural Riemannian geometry on the frame bundle

Let P=F(R^4)=R^4×GL(4,R) be the full frame bundle. A frame u is an isomorphism R^4→T_xR^4. Let θ be the canonical solder form and ω_g the Levi-Civita connection form. Together these identify each tangent space of P with R^4⊕gl(4,R). Define the smooth positive-definite metric

$$h_g(X,Y)=\langle\theta(X),\theta(Y)\rangle+\langle\omega_g(X),\omega_g(Y)\rangle,$$

using the Euclidean and Frobenius inner products. The horizontal and vertical subspaces are orthogonal for h_g. The solder form on a horizontal vector X is u^(-1)dπ(X).

Every Lorentzian isometry φ lifts to the frame map u↦dφ∘u; this lift preserves both forms and h_g. Right multiplication R_A:u↦uA is defined for every A∈GL(4,R). In particular, if J=diag(-1,1,1,1), then R_J is an h_g-isometry since it transforms the forms by J^(-1)θ and J^(-1)ω_gJ. It exchanges the two connected components and squares to the identity.

### 2.2 Canonical proper metric

On each component of P let d_g denote the intrinsic h_g-length distance. Put

$$\rho_g(p)=\min(1,\sup\{r>0:\overline B_{d_g}(p,r)\text{ is compact}\}).$$

The function is positive and 1-Lipschitz for d_g: for d_g(p,q)<r, every closed ball about q of radius less than r-d_g(p,q) lies in the compact closed r-ball about p. Apply this in both directions and truncate at one. It is invariant under all the natural lifted isometries and R_J.

On each component define the length distance D_g associated to the continuous positive length density 1/ρ_g relative to h_g. It is finite, induces the original manifold topology, and dominates d_g. Along piecewise smooth curves the Lipschitz inequality for ρ_g gives

$$|\log\rho_g(p)-\log\rho_g(q)|\le D_g(p,q).$$

For a D_g-Cauchy sequence, ρ_g has a positive lower bound c. Choose a sufficiently late term p such that the tail lies in a d_g-ball of radius less than c/2. Its closure is compact by the definition of ρ_g. A convergent subsequence and local equivalence of the two metric topologies imply D_g-convergence of the entire sequence. The metric is complete. A complete locally compact length space is proper by the length-space Hopf–Rinow theorem.

Combine the two components by setting the distance between p,q in distinct components to 1+D_g(p,qJ), retaining the original D_g on each component. This is a metric: identify P with a chosen component times {0,1} using R_J, in which it is the sum of the component metric and the discrete metric. Every bounded closed ball is contained in the union of two compact component balls and is closed therein. Denote this extended proper metric also by D_g. In the same way define the extended metric d_g from the original length distances. The constructions are intrinsic, not dependent on a chosen orientation of the source metric.

Set

$$\delta_g(p,q)=\frac{D_g(p,q)}{1+D_g(p,q)}.$$

This is a complete separable metric with all closed balls of radius strictly less than one compact. Completeness follows because the transformation and its inverse at zero preserve Cauchy sequences. It has all pairwise distances strictly less than one.

### 2.3 Encoding the geometric relations

Work with a fixed countable relational metric language. Besides δ_g, record the following closed sets (or closures of the indicated open sets) in the appropriate finite powers of P:

* closures of the strict sublevel sets { (p,q): d_g(p,q)<r }, for every positive rational r;
* graphs of the maps R_A, for every A∈GL(4,Q);
* closures of {u: g_x(u_i,u_j)<r}, for every rational r and 1≤i,j≤4.

Represent any closed set C by the predicate dist_δ(·,C), using the maximum product metric and the value one if C is empty. All predicates have a fixed 1-Lipschitz modulus, independent of g. The zero set recovers C. Sublevel closures recover the continuous functions that define them: a point of a closure at threshold r has function value at most r, while a point whose value is less than r lies in the strict sublevel set. Taking the infimum over rational thresholds recovers the value. In particular the encoded data recover d_g and the frame components of g.

Let M_g denote the resulting complete metric structure. Every Lorentzian isometry induces an isomorphism of structures, by naturality of the lift, preservation of the metrics, equivariance for right multiplication, and preservation of the frame components.

Conversely, let Ψ:M_g→M_g' be an isomorphism. It preserves d_g, and on the two connected components it is an isometry of the smooth Riemannian length metrics. By Myers–Steenrod it is a smooth diffeomorphism preserving h_g and h_g'. It is equivariant for GL(4,Q) by the graph predicates, hence for all GL(4,R) by continuity and density. Consequently it maps fibres bijectively to fibres and descends to a smooth diffeomorphism φ of R^4 (smoothness and that of its inverse follow using local smooth sections).

The differential of Ψ preserves the vertical spaces by fibre preservation, and therefore the horizontal spaces by orthogonality for h. At a frame u define

$$B(u)=\Psi(u)^{-1}\,d\phi_x\,u.$$

The restriction of h_g to the horizontal space is the Euclidean metric on solder coordinates, so B(u)∈O(4). Equivariance gives B(uA)=A^(-1)B(u)A, which is orthogonal for every real invertible A. Hence B(u) preserves every positive definite inner product: multiplying the orthogonality identity for A^(-1)BA gives B^T(A A^T)^(-1)B=(A A^T)^(-1). Since B is already orthogonal, it commutes with every positive definite symmetric matrix, and hence with every symmetric matrix by adding scalar multiples of I. Commutation with all diagonal matrices forces B to be diagonal, and commutation with symmetric off-diagonal elementary matrices forces its diagonal entries equal. Thus B=±I.

The frame-component predicates assert g_x(u_i,u_j)=g'_{φ(x)}(Ψ(u)_i,Ψ(u)_j). Using dφ_x u=Ψ(u)B and B=±I yields φ^*g'=g. Thus

$$g E_{\mathrm{GR}}g'\quad\Longleftrightarrow\quad M_g\cong M_{g'}.$$

### 2.4 Borel coding and application of continuous logic

Fix a countable dense set in the open Euclidean-coordinate manifold P and a compact exhaustion K_n whose interiors cover P; use these on each component. The h_g coefficients are smooth expressions in the metric components, inverse metric and first derivatives, hence are jointly continuous locally in g and the frame coordinates. For fixed rational-coordinate endpoints in a component, d_g is the infimum of lengths of countably many polygonal paths with rational internal vertices in that component. This family approximates piecewise smooth paths in length, by approximation inside finitely many relatively compact coordinate neighborhoods. The same statement with arbitrary endpoints uses line segments from the endpoints to rational internal vertices and a Borel validity test for each segment to remain inside P.

The length integrals for each valid path are Borel, by Riemann sums. Thus d_g(p,q) is jointly Borel. For the compact radius in each component one has

$$\rho_g(p)=\min(1,\sup_n d_g(p,P_{\rm component}\setminus K_n)).$$

Indeed if the closed r-ball is compact it lies in some interior K_n, giving distance to the complement at least r; if distance to the complement exceeds r, that closed ball lies in K_n and is compact. Distance to the open complement can be computed by the fixed dense set. Therefore ρ_g is Borel in g,p and continuous in p for fixed g. The same polygonal path/Riemann-sum argument, now for the continuous density 1/ρ_g, shows D_g and δ_g are Borel. Rational-coordinate dense sets remain dense in the new metric because its topology is unchanged.

For the graph of a fixed right action R_A, its distance predicate is the infimum of distances to (q,R_A(q)) with q in the fixed dense set, since this parametrizes a dense subset of the graph. For the open sublevel sets used above, their distances equal the infima over dense tuples satisfying the strict rational inequalities (and equal one when empty). Taking closures does not change distances. Consequently all countably many predicate values on the fixed dense set are Borel functions of g. The standard coding of separable metric structures by values on enumerated dense sequences gives a Borel map into the model space of this language. In particular no choice of an isometry-class representative has been used.

The isomorphism-invariant class of models of this language whose metric has all distances <1 and compact closed balls of all radii <1 is Borel. Here is a countable test on dense sequences: for every dense center and rational r<1, require that the dense points in its open r-ball be totally bounded, using finite 1/k-nets from the dense sequence for every k≥1. Completeness then makes their closure compact. For an arbitrary center and arbitrary radius s<1, a sufficiently nearby dense center and a rational r between s plus that distance and 1 contain its closed ball in the closure of those dense points. This proves the desired compactness test. The property that all pairwise distances are <1 can either be tested by an infinitary continuous sentence or avoided by restricting to the Borel invariant class of structures satisfying the compact-ball test and pseudo-connectedness. For the latter, the compact-ball test ensures each point has compact-radius supremum at least 1, and finite chains of distances <1 between all pairs of dense points give pseudo-connectedness for the entire completed space by adding endpoints at distance <1. This is also a countable Borel test. Our models satisfy both tests.

By the continuous López–Escobar theorem (or its corresponding model-space formulation), this Borel invariant class can be specified by a countable infinitary continuous theory. Hallbäck–Malicki–Tsankov, *Continuous logic and Borel equivalence relations*, Remark 7.1 and Corollary 7.5, apply to pseudo-connected locally compact metric structures and expressly include the bounded recoding of proper metric spaces used here. Their conclusion is that isomorphism on this class is essentially countable, i.e. Borel reducible to a countable Borel equivalence relation. By the universality of E_infty this gives

$$E_{\mathrm{GR}}\le_B E_\infty.$$

The upper bound uses that classification theorem as an external mathematical input; the application to the frame structures is the content of this section. An explicit elementary formula for the final reduction to the Bernoulli shift is not asserted.

## 3. Lower bound: E_infty ≤_B E_AF,vac

### 3.1 Rigid decorated hyperbolic configurations

Realize hyperbolic 3-space as the future unit hyperboloid H³ in Minkowski space. Choose a discrete torsion-free free subgroup Γ≅F_2 of SO^+(1,2) inside SO^+(1,3). For instance, the image in PSL(2,R) of the subgroup generated by the integral matrices with rows (1,2),(0,1) and (1,0),(2,1) is free by Sanov's theorem and discrete. The PSL(2,R) action on the hyperbolic plane extends to H³. The orbit of any chosen o∈H³ is uniformly separated: proper discontinuity and the trivial stabilizer (a discrete torsion-free subgroup has trivial intersection with compact point stabilizers) give inf_{γ≠e} d(o,γo)=a>0.

Choose ε<a/10. In the ε-ball around o choose four hyperboloid points that are linearly independent in R^{1,3}, with all six pairwise distances distinct; add a fifth point so that all ten distances of the resulting configuration are distinct. Such choices exist by avoiding finitely many lower-dimensional equality loci at each choice, or by the fact that the distance equalities and determinant zero are proper real-analytic subsets of the corresponding product of open balls. Call the four-point set C_0 and the five-point set C_1.

For α∈2^Γ let

$$P_\alpha=\bigcup_{\gamma\in\Gamma}\gamma C_{\alpha(\gamma)}.$$

The union of all possible points P_* = ∪_γ γC_1 is closed and locally finite. Within a cluster distances are <2ε, and across clusters they exceed a-2ε. Hence the connected components of the graph joining pairs of distance <3ε are precisely the clusters, which are recovered by any isometry of configurations. Their cardinalities give the bit. If a hyperbolic isometry sends the identity cluster to the γ cluster of the same bit, compose with γ^(-1). This fixes C_i setwise; distinct pairwise distances force it to fix each vertex, since it must preserve every unordered pair. The four linearly independent points then force the ambient Lorentz map to be the identity. This holds also for orientation-reversing isometries, since the full hyperbolic isometry group is the group of linear Lorentz transformations preserving the future sheet. Conversely each γ acts on configurations exactly by the left Bernoulli shift. Thus

$$P_\alpha\cong_{\rm iso}P_\beta \quad\Longleftrightarrow\quad \beta=\gamma\cdot\alpha\text{ for some }\gamma\in\Gamma.$$

### 3.2 A flat spacetime for every configuration

Let η denote the Minkowski metric. Remove future-directed timelike half-rays:

$$\Omega_\alpha=\mathbb R^{1,3}\setminus\bigcup_{p\in P_\alpha}\{\tau p:\tau\ge1\}.$$

The removed union is closed and locally finite in spacetime: on compact sets its time coordinate is bounded, so τ≥1 and p^0≥1 bound both τ and p^0, leaving only finitely many p. The domain is open. All removed points lie strictly inside the future cone.

We construct a smooth global chart, rather than assuming that an arbitrary slit domain is diffeomorphic to R^4. Choose smooth a(u)>0 with a'≥0, a constant positive value for u≤0, and a(u)=u for u≥1/2. Choose smooth c with c(u)=0 for u≥1/2, c'(u)>0 for u<1/2, and c(u)→−∞ as u→−∞. These functions can be constructed by integrating smooth nonnegative cutoff functions; for a choose derivative equal to 0 below 0 and 1 above 1/2, and fix the integration constant by a(1/2)=1/2. Define

$$\Phi(u,v)=(a(u)\sqrt{1+|v|^2}+c(u),a(u)v).$$

At a fixed spatial coordinate x, the time coordinate is sqrt(a(u)^2+|x|²)+c(u), with strictly positive derivative a'a/sqrt(a²+|x|²)+c' everywhere, ranging from −∞ to +∞. The spatial coordinates give v=x/a(u). The inverse is smooth by the implicit function theorem. Thus Φ is a global diffeomorphism. For u≥1/2 it is the hyperbolic radial chart (u sqrt(1+|v|²),uv). Consequently each removed ray becomes {u≥1,v=v_p}, where v_p is the spatial part of p.

The spatial projections of P_* are closed and locally finite because projection H³→R³ is a diffeomorphism. Choose pairwise disjoint, locally finite compactly supported bump neighborhoods of those points and smooth bumps b_p(v) with 0≤b_p≤1 and b_p=1 exactly at v_p. For example choose radii smaller than one and one third the distance to the rest of the closed discrete set, and radial smooth bumps. Define

$$h_\alpha(v)=1-\sum_{p\in P_\alpha}b_p(v).$$

The sum is locally finite with at most one nonzero term at each point. Its nonnegative smooth value vanishes exactly at the selected v_p. On each compact set h_α and every derivative depend on finitely many coordinates of α. Put

$$u=1-e^{-s}+h_\alpha(v)e^s.$$

Its derivative in s is e^(-s)+h_α(v)e^s>0. If h_α=0 its range is (−∞,1); otherwise its range is all R. The map (s,v)↦(u,v) is consequently a smooth diffeomorphism onto the vertical slit domain by monotonicity and the implicit function theorem. Composing with Φ gives F_α:R^4→Ω_α. Set g_α=F_α^*η.

All g_α are smooth Lorentzian and flat. On any compact set of the fixed source R^4 all finite jets of F_α depend on only finitely many bits, so α↦g_α is continuous in the smooth compact-open topology. In Minkowski coordinates the open wedge |t|<r/2, r>R_0, with r=|x|, is entirely contained in Ω_α. A slightly larger open wedge, composed with F_α^(-1), gives a spatial end chart on the fixed source manifold containing the region required by the PC-42 definition (choose s smaller than 1/2 and R>R_0). In that chart the metric is exactly η on a neighborhood of every end point, so all falloff estimates, inverse-metric and spatial-positivity inequalities hold with a uniform constant. This uses the spatial end definition of PC-42 and not geodesic completeness or an ADM mass positivity assumption.

### 3.3 Rigidity of slit-domain isometries

A global isometry between two connected Minkowski open regions is the restriction of an affine Lorentz map: in the inherited Cartesian coordinates preservation of the flat connection gives zero second derivatives. Since the domain map is onto the other domain, the resulting affine bijection of all Minkowski space maps their complements onto one another.

The locally finite, pairwise disjoint closed half-rays are exactly the connected components of each complement, so the map permutes them. The full affine lines containing the rays have a unique common intersection at the origin (there are at least two nonparallel lines). An affine bijection preserving this incidence property has zero translation part. It maps the endpoint set P_α onto P_β and preserves the future timelike cone since at least one future unit timelike endpoint is sent to another. Thus its restriction to H³ is a hyperbolic isometry. Conversely every hyperbolic isometry preserving the two endpoint configurations extends linearly to Minkowski space and maps the slit domains onto one another.

The decorated configuration lemma now gives exactly

$$g_\alpha E_{\mathrm{GR}}g_\beta\quad\Longleftrightarrow\quad\alpha E_\infty\beta.$$

The reduction takes values in the flat spatially asymptotically flat vacuum metrics. Combining with the upper bound and the inclusions of the three classes proves the main theorem.

These lower-bound witnesses are extendible and geodesically incomplete. No statement about the descriptive complexity of the subclass of geodesically complete spacetimes is implied.

## 4. Corollary: equality-valued observables

If a Borel f from one of the three families into a standard Borel space X completely classified its metrics by equality, then E_infty ≤_B =_X by composition with the lower reduction. Equality on a standard Borel space is smooth, whereas E_infty is not smooth. Contradiction. This recovers the original incompleteness phenomenon and strengthens its scope to the flat AF witnesses.

## 5. Corollary: obstruction for locally compact abelian groups

For any locally compact abelian Polish group G and any Borel G-action on a standard Borel space, Cotton's theorem states that its orbit equivalence relation is essentially hyperfinite. Such relations reduce to E_0, eventual equality on binary sequences. If a complete generalized observable existed on one of the three families, the lower reduction would give E_infty ≤_B E_0, contradicting the strict hierarchy E_0 <_B E_infty.

The restriction to locally compact abelian groups is essential to this argument. No universal negative claim for all abelian Polish groups is made. In particular, recent work of Allison shows that nonhyperfinite treeable countable Borel equivalence relations can be classified by an abelian Polish group, so the blanket hyperfiniteness argument used in an earlier informal discussion was incorrect. This does not by itself settle whether an arbitrary infinite-dimensional abelian group can classify E_infty.

## 6. Corollary: a Lorentz-group generalized observable

Let G=SO^+(1,3). Fix the closed discrete free subgroup Γ used above. Write F(G) for the compact metrizable Fell hyperspace of closed subsets of the locally compact second-countable group G, including the empty set. Left translation acts continuously. For α∈2^Γ define

$$J(\alpha)=(\Gamma,\{\gamma\in\Gamma:\alpha(\gamma)=1\})\in F(G)^2.$$

The set in the second coordinate is closed since Γ is closed discrete. The map J is continuous: the condition of hitting an open set is the union of the corresponding single-bit conditions, and the condition of avoiding a compact set involves only finitely many bits since Γ meets every compact set in finitely many points.

If λJ(α)=J(β), then λΓ=Γ, which forces λ∈Γ. The second coordinate then states exactly β=λ·α. Conversely every such λ∈Γ gives this equality. Thus J is a continuous reduction of E_infty to a continuous G-action on the compact metrizable space F(G)^2.

Compose J with the Borel upper reduction b:L→2^Γ. Then

$$g E_{\mathrm{GR}}g'\quad\Longleftrightarrow\quad \exists\lambda\in SO^+(1,3):\ (J\circ b)(g')=\lambda\cdot(J\circ b)(g).$$

This is a complete Borel generalized observable in the sense of Problem 6. In particular, the answer to the locally compact group existence question is affirmative. The same construction works with a discrete free group itself, or with a locally compact second-countable group containing it as a closed subgroup, such as the Poincaré group.

## 7. Corollary: a separable C*-algebra unitary group

Let A=C_r^*(Γ), the reduced group C*-algebra of the countable free group. A is separable and unital; G=U(A) is Polish for the operator norm, which is a complete bi-invariant metric on G. The left regular representation embeds Γ into G as H={λ_γ}: for γ≠h,

$$\|\lambda_\gamma-\lambda_h\|\ge\|(\lambda_\gamma-\lambda_h)\delta_e\|=\sqrt2.$$

Thus H is uniformly separated, closed and discrete.

For a complete separable metric space Y let CL(Y) denote the nonempty closed subsets with the Wijsman topology (pointwise convergence of the distance-to-set functions). This is Polish by the Beer–Costantini theorem. Use Y=G×{0,1} with the sum of the norm metric and the discrete metric. The left translation action of G on G and on Y gives continuous actions on CL(G) and CL(Y). Indeed, for any nonempty closed A, d(z,gA)=d(g^(-1)z,A). Joint continuity follows from the 1-Lipschitz dependence on z and the definition of Wijsman convergence for fixed z, together with continuity of multiplication and inversion.

Define the nonempty closed graph B_α={(λ_γ,α(γ)):γ∈Γ} and

$$K(\alpha)=(H,B_\alpha)\in CL(G)\times CL(Y).$$

This is Borel: at a fixed point y the distance to B_α is the infimum over the countable group Γ of d(y,(λ_γ,α(γ))), a Borel function of α. Distances to a countable dense set generate the Wijsman topology. If gK(α)=K(β), then gH=H forces g∈H, and equality of graphs is exactly the Bernoulli shift condition. The converse is immediate. Therefore K∘b is a complete Borel U(C_r^*(Γ))-observable for all of L, and hence for the Einstein families under consideration. This answers the separable C*-algebra unitary-group existence question in Problem 6.

No assertion that these hyperspace observables are experimentally accessible or that they produce a physical Hilbert-space quantization is being made.

## 8. Remaining research questions and verification

- The main theorem and four corollaries have analytic arguments above; no independent referee or Lean checker has certified them.
- The underlying continuous-logic theorem is used as a published external theorem. The key application to audit is the Borel relational coding and the converse reconstruction of the spacetime metric from its frame structure.
- The AF lower bound is for the spatial end convention registered in PC-42. It uses incomplete flat domains. Stronger physical constraints require separate proofs.
- The proposed refinements E_DCD ~_B E_infty and E_VS± ~_B E_infty from earlier exploratory discussions are NOT certified by this note; they require separate detailed proofs. The existing Problem5.md contains the weaker richness constructions.
- Problem 6 as worded asks for all Polish groups and all S; the existential answers for locally compact and unitary groups and the complexity criterion for the full family do not constitute a classification of every such pair.
- A literature and priority audit of the precise Lorentzian-metric result remains necessary, including comparison with recent descriptive classification of manifolds. This note records the proof approach and its current state, not a claim of established novelty or journal acceptance.
- PC-42's official Audited acceptance applies only to the earlier two Lean-checked richness theorems. It does not extend to this note.

## References

1. A. Panagiotopoulos, G. Sparling, M. Christodoulou, *Incompleteness Theorems for Observables in General Relativity*, Phys. Rev. Lett. 131, 171402 (2023), Problem 6 and Eq. (9). https://doi.org/10.1103/PhysRevLett.131.171402 ; https://arxiv.org/abs/2305.04818.
2. A. Hallbäck, M. Malicki, T. Tsankov, *Continuous logic and Borel equivalence relations*, Journal of Symbolic Logic, Remark 7.1, Corollary 7.5. https://arxiv.org/abs/2109.08559.
3. R. Dougherty, S. Jackson, A. S. Kechris, *The structure of hyperfinite Borel equivalence relations*, Trans. Amer. Math. Soc. 341 (1994), 193–225 (universal countable Borel relation and the hyperfinite hierarchy).
4. M. R. Cotton, *Abelian group actions and hypersmooth equivalence relations*, Ann. Pure Appl. Logic 173 (2022), 103122. https://doi.org/10.1016/j.apal.2022.103122.
5. G. Beer and C. Costantini, Polishness of Wijsman hyperspaces; see L. Zsilinszky, *Polishness of the Wijsman topology revisited*, for a proof and references. https://libres.uncg.edu/ir/uncp/f/Polishness%20of%20the%20Wijsman%20Topology%20Revisited.pdf.
6. A. S. Kechris, *Classical Descriptive Set Theory*, Springer, 1995; S. Gao, *Invariant Descriptive Set Theory*, CRC, 2009.
7. S. Allison, *Countable Borel treeable equivalence relations are classifiable by ℓ₁*, Adv. Math. (2025). https://doi.org/10.1016/j.aim.2025.110452.
8. PC-42 official result: https://github.com/OpenRSI-Foundation/physics-commons/issues/156 ; [Problem 5 research note](Problem5.md).
