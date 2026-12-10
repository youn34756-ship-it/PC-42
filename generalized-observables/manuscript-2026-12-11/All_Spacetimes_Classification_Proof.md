# Generalized complete observables for arbitrary spacetime topology

Research addendum to the generalized complete observables project of Jing-Hong Han, developed with ChatGPT assistance. Analytic proof draft, December 2026. Not independently refereed, Lean-verified, or priority-certified.

## Main statements

**Theorem A (one classifier for all connected four-dimensional spacetimes).** Let S be the standard Borel space of countable smooth graph-atlas presentations defined in Section 1. It represents every connected, Hausdorff, second-countable, smooth four-dimensional manifold without boundary equipped with a smooth Lorentzian metric of signature (-,+,+,+). No common underlying manifold, orientability, field equation, completeness or symmetry is required. Write E for global Lorentzian isometry of the presented pairs (M,g), allowing arbitrary smooth diffeomorphisms. There is a single explicitly specified Borel map

    O : S -> F(G)^2,       G = SO^+(1,3),

where F(G) is the Fell hyperspace of all closed subsets of G, with continuous simultaneous left translation, such that for every two presentations s,t,

    s E t  iff  exists Lambda in G: O(t) = Lambda O(s).

In fact O(s) = (Gamma,B_s), where Gamma is the same fixed closed discrete subgroup for every spacetime. The orbit of this pair is independent of the atlas and embedding. Equality of individual representatives is not required. All topology is included in the equivalence test, not supplied as an extra input classification label.

**Theorem B (no universally terminating classifier).** Under the usual effective-real input model, even on the fixed manifold R^4 with the promise of analyticity, Ricci flatness and geodesic completeness, there is no ordinary Turing algorithm that always halts and correctly decides global isometry of two input metrics. Thus no such algorithm can decide the isometry relation of all the spacetimes in Theorem A on input representations that include this effective subclass. This is a decision-theoretic obstruction, not a contradiction of the Borel orbit construction, and does not rule out computable labels whose orbit comparison is undecidable.

The contribution of this addendum is the arbitrary-topology extension of Theorem A. Theorem B is the already established simple halting reduction, included to keep the two central statements together. There is no new special-solution classification programme here.

## 1. A single standard Borel input space, with no fixed topology

One must not simply take an uncountable disjoint union over manifold types and assume it is a standard Borel space. We use concrete presentations instead.

By the smooth Whitney embedding theorem, every manifold under consideration admits a smooth embedding into R^9. This embedding is not required to be isometric. At every point of a smooth embedded four-submanifold, some projection onto four of the nine coordinate axes is nonsingular on the tangent space. The implicit function theorem gives a local smooth graph over those coordinates. Shrink the graph neighborhood to a bounded rational open product box R = B x C (with the selected axes understood), where B is a rational open 4-box and C is a rational open 5-box, so that the intersection of the submanifold with R is exactly a graph over all of B and its graph lies in B x C. Such boxes cover the manifold: start with a graph neighborhood of the point, choose a smaller transverse box, and then shrink the base box so that its graph stays in the transverse box. Second countability gives a countable subcover. Finite covers may be repeated to make sequences.

A presentation consists of a sequence indexed by i in N of:

* a choice of four ambient coordinate axes, a bounded rational open product box R_i = B_i x C_i;
* a smooth function f_i:B_i -> R^5 with image in C_i, giving the graph x_i(z)=(z,f_i(z)) in the selected coordinate order;
* a smooth symmetric 4-by-4 metric matrix g_i(z) of Lorentzian signature on B_i.

Let pi_i be the projection onto the chosen four axes. Require for every ordered pair (i,j) and every z in B_i with x_i(z) in R_j,

    x_j(pi_j x_i(z)) = x_i(z),
    g_i(z) = D(phi_ji)(z)^T g_j(phi_ji(z)) D(phi_ji)(z),
    phi_ji(z) = pi_j x_i(z).

Also require the chart-overlap graph to be connected. The graph has an edge i,j iff some x_i(z) lies in R_j. Both ordered pairs are included in the compatibility conditions. The resulting union M = union_i x_i(B_i) is a smooth embedded submanifold with its subspace topology, since M intersect R_i = x_i(B_i), and these relatively open patches have exactly the smooth transitions phi_ji and their inverses. The metric matrices glue to a smooth Lorentzian tensor. The overlap graph condition is equivalent to connectedness of M, since each patch is connected and all patches are open in M. Conversely every connected spacetime has such a presentation by the preceding embedding and graph argument. The presentation need not give a closed ambient subset; no closedness assumption is used in the proof.

**Standard Borel verification.** For each fixed discrete choice of axes and boxes, use the usual smooth compact-open (all derivatives) topology on the two smooth-function spaces. These are separable Frechet spaces. The countable disjoint union over discrete choices and the countable product over i form a standard Borel space. The valid presentations form a Borel subset:

* Range containment in C_i is tested by positive minimum distance from its complement on each member of a fixed compact exhaustion of B_i. These minima may be tested on countable dense sets by continuity.
* Nondegeneracy is tested by a positive minimum of |det g_i| on each compact exhaustion member. The desired signature is then tested at one rational point per B_i, since the signature of a continuous nondegenerate symmetric form is constant on connected B_i.
* The two overlap identities are tested at every rational z in the open overlap domain {z in B_i:x_i(z) in R_j}. Continuity extends equality from this dense subset to all of that domain. The functions and their derivatives are jointly evaluable Borel functions of their smooth-function codes and arguments. In particular the test is Borel even at the varying argument pi_j x_i(z).
* An overlap exists iff it has a rational witness in B_i. Connectedness of the countable overlap graph is the countable condition that every vertex is reachable from vertex zero by a finite chain.

This proves that S is standard Borel. It is a space of presentations, not a quotient by diffeomorphism. Different presentations of one geometry must be related by the target-group action, not necessarily have identical codes. No choice of a preferred manifold representative or decision of manifold topology is used.

## 2. Intrinsic frame geometry and a uniform treatment of orientability

Write P=Fr(M) for the full frame bundle, not the orthonormal frame bundle. A point is a linear isomorphism u:R^4 -> T_x M. In local coordinates u=(x,U) with U in GL(4,R). The canonical solder form theta and the Levi-Civita connection form omega_g define the smooth positive definite Riemannian metric

    h_g = |theta|^2 + |omega_g|_F^2.

For a tangent vector (v,W), their coordinates are theta=U^(-1)v and omega_g=U^(-1)(W+Gamma_g(v)U). Together they are a linear isomorphism of each tangent space to R^4 direct sum gl(4,R); hence h_g is positive definite. Every spacetime isometry has a natural frame lift preserving both forms and h_g.

Let J=diag(-1,1,1,1) act by right multiplication on frames. J preserves h_g because it is Euclidean orthogonal, and the two forms change by J^(-1)theta and J^(-1)omega_g J. The full frame bundle has at most two connected components: lift paths in the connected base using parallel transport, then connect within the fiber GL^+(4,R) or apply J and connect. If there are two components, J exchanges them; if the base is nonorientable the bundle can instead be connected. We do not make a Borel choice of an orientation or component.

On each connected component let d be the length distance of h_g; set d(p,q)=infinity across distinct components. Define within the component of p

    rho(p)=min(1,sup{r>0 : the closed d-ball of radius r about p is compact}),
    D(p,q)= inf over paths from p to q of integral |dc|_h/rho(c).

Put D=infinity across different components. The ball radius supremum is positive by local compactness, and rho is 1-Lipschitz in d within each component by ball inclusion. Both rho and D are intrinsic and J-invariant. The logarithmic variation of rho along a path is bounded by its D-length. For a D-Cauchy sequence, rho is consequently bounded below by some c>0 on a tail. A sufficiently late tail lies inside a closed d-ball of radius c/2 about one of its terms, which is compact by the definition of rho. Since D and d have the same local topology, the sequence converges in D. Each component is therefore a complete locally compact length space, and the metric Hopf-Rinow theorem gives properness.

The crucial uniform modification of the fixed-R^4 proof is to use the finite distance

    Dhat(p,q) = min{ D(p,q), 1 + D(p,q J) }.                  (1)

It is finite on P whether the full frame bundle is connected or not. It is a metric: the two alternatives amount to applying J zero or one time, with cost zero or one; the triangle inequality follows from J-invariance of D and the fact that the cost of the parity of two such moves is no greater than the sum of their costs. Symmetry is immediate. Distinct points have positive distance. On distances less than one, Dhat and the component distance D agree. Its closed r-ball is a union of the componentwise closed D-ball centered at p and the closed D-ball centered at pJ of radius r-1 (the latter omitted for r<1). Both are compact. Thus Dhat is proper and complete on the whole frame bundle, with its original topology. No assumption of a trivial frame bundle or two components is made. Spacetime isometry lifts preserve d, rho, D, Dhat and commute with J.

## 3. Joint Borel dependence for varying manifolds

A frame is represented locally by (i,z,U), z in B_i, U in GL(4,R). A change to chart j is possible iff x_i(z) lies in R_j and then its coordinates are (j,phi_ji(z),D(phi_ji)(z)U). All of these tests and transformations are Borel in the presentation and frame coordinates. The formulas in Section 2 are chart independent.

Use the countable dense frame points obtained from rational base coordinates and rational invertible matrices in every chart. Fix a countable compact exhaustion of each B_i by closed inner boxes. For the frame bundle take increasing finite unions C_m of the compact chart images obtained by exhausting the first m charts, their base compact boxes, and frames with bounded Frobenius norms of U and U^(-1). The interiors of C_m exhaust P. Membership of a locally represented frame in C_m is Borel by the chart transitions and the finite coordinate tests. No ambient compactness of M is assumed.

We explain why the extended distance d and then D are Borel. Given two arbitrary represented endpoints, use a countable family of candidate paths: finite sequences of the dense frame vertices, with the two actual endpoints adjoined, and a chart choice for each successive pair. Within the chosen chart a pair is joined by the straight coordinate segment, when both points are in the chart and the segment lies within B_i x GL(4,R). Validity is Borel, e.g. the determinant along a compact segment must have positive minimum absolute value. For any valid segment its length is a limit of Riemann sums of the locally represented metric. Invalid paths have infinite length. The infimum over this countable family equals the true length distance: subdivide any piecewise smooth path into finitely many pieces lying in relatively compact coordinate neighborhoods, approximate by fine polygonal segments in them, and perturb the finitely many shared vertices to nearby dense frame points in the necessary overlaps. Openness guarantees valid segments; uniform continuity of the metric on those compact neighborhoods gives length approximation. If endpoints are in distinct components no such path exists. Thus the extended distance d is jointly Borel.

The intrinsic rescaling is given by the countable formula

    rho(p) = min(1, sup_m inf{ d(p,z): z outside C_m }).     (2)

The infimum is taken over dense frame vertices in the open complement. Points in other components have infinite d-distance and do not contribute. A compact closed ball lies in the interior of some C_m, while a closed ball of radius less than the exit distance from C_m is contained in C_m and compact. This proves (2) and its Borel regularity. Repeat the path-infimum argument with the continuous positive density 1/rho in each fixed presentation to obtain Borel D. Equation (1) then gives Borel Dhat. For each fixed presentation d (with its extended-value topology), D and Dhat are continuous in their endpoints; rho is locally Lipschitz in frame coordinates.

The canonical horizontal fields H_i and vertical fundamental fields V_ab are the duals of the components of (theta,omega_g): locally

    H_i(x,U) = (U e_i, -Gamma_g(U e_i)U),
    V_ab(x,U) = (0,U E_ab).

They are global smooth fields, span the 20-dimensional tangent space, and have unit h_g norm. Multiply them by rho to obtain locally Lipschitz fields with unit D-speed. Each is complete: a finite-time trajectory stays in a compact D-ball, so the local ODE continuation theorem extends the solution. Denote their flows by Phi_j^t.

**Borel flows on varying atlases.** Here a fixed global Euclidean coordinate system cannot simply be assumed. In each frame chart use a countable supply of rational coordinate boxes with compact closure in B_i x GL(4,R), each with a larger compactly contained box or neighborhood and a fixed smooth cutoff equal to one on the inner box. Extend the cutoff field by zero to R^20. For a given presentation this extended field is globally Lipschitz and compactly supported. Its finite-time flow is Borel in the presentation and initial point by Euler approximations, since finite Euler iterations are Borel and converge for each fixed field. To compute the actual flow at a fixed rational time t, enumerate finite sequences of these chart boxes and rational time partitions of the interval from 0 to t. In each segment use the extended flow and require that its full trajectory remains in the chosen inner open box; transition to the next chart at the endpoint. This containment is Borel: the continuous trajectory on a compact time interval has strictly positive minimum distance to the complement of that box iff it is contained there; the minimum is an infimum over rational times. All chart switches are Borel. The genuine finite-time trajectory is compact, so a finite subdivision into chart segments with rational subdivision times and such inner boxes exists. Any successful sequence gives the genuine trajectory by uniqueness, since the extended fields agree with the original field in the tested boxes. Select the first successful sequence. This proves joint Borel dependence of Phi_j^t. Negative t uses reversed time. For fixed presentation the flows are continuous in point and time. This argument replaces the global-coordinate Euler argument from the earlier R^4 proof.

## 4. The complete rooted code

Fix once the countable set W of formal finite words in the twenty flows at rational times, the J move, and the identity word. Let p_w=w(p). These endpoints are dense in P for every p. The unscaled fields span every tangent space, so their real-time local flow compositions reach an open neighborhood by the inverse function theorem. Accessibility orbits are open and partition each connected component; hence each component is one orbit. Every finite unscaled segment can be followed by a rho-rescaled field with a finite reparametrization, since rho is positive on its compact image. Approximate the real times by rationals using continuous dependence. The J move reaches the other component if there are two. This gives density for either topology of the frame bundle.

Put Z=[0,1]^N with a fixed summable-weight product metric. For every root p, record in a fixed enumeration all values

    ell(Dhat(p_w,p_v)), ell(d(p_w,p_v)),
    b(g_xw(U_w e_i,U_w e_j)),                              (3)

where ell(r)=r/(1+r), ell(infinity)=1 and b(s)=1/2+arctan(s)/pi. The frame entries are intrinsic Gram entries. Denote the record by T_s(p). This is jointly Borel in the presentation s and represented root and continuous in the root for each s. Extended d is continuous with the extended-value topology, because the components are open. The record's word indexing and coordinate enumeration do not depend on the topology of the manifold.

**Rooted equivalence lemma.** For spacetimes of possibly different topology, T_s(p)=T_t(q) iff a global spacetime isometry carries p to q by its natural frame lift.

Proof. Naturality gives the reverse implication. Equality of the Dhat matrices gives a well-defined isometry between the dense word orbits, sending p_w to q_w. Completeness extends it uniquely to an onto Dhat-isometry Psi of the two frame bundles. The extended d entries and continuity imply preservation of extended d, so Psi maps connected components onto connected components and preserves their genuine h length distances. Myers-Steenrod gives smoothness and preservation of h on each component. Word composition gives commutation with all rational-time flows and J on the dense orbit and hence everywhere. By time continuity it commutes with every real-time flow. It preserves rho because it preserves d and compactness. Differentiating the flow identities at zero time and dividing by positive rho proves preservation of each unscaled H_i and V_ab. The vertical fields have flows U -> U exp(t E_ab); these generate the identity component GL^+(4,R) by the inverse function theorem and connectedness. Together with J they generate GL(4,R). Therefore Psi is equivariant under the entire right frame action and descends to a base diffeomorphism phi:M_s -> M_t, with smooth inverse obtained the same way. Preservation of the horizontal fields gives dphi_x(u e_i)=Psi(u)e_i, so Psi is precisely the natural lift. The Gram entries agree everywhere by density and continuity; consequently phi^*g_t=g_s. The identity word ensures the roots correspond. QED.

Also T_s(v(p)) is obtained from T_s(p) by reindexing w -> wv throughout (3). Thus no coordinate chart reconstruction or topological classification is needed to recover the rooted records of all word points from one realized record.

## 5. Eliminating the root uniformly

The following argument is intrinsic to the proper frame space (P,Dhat), so the preceding extension is sufficient to make the earlier compact-patch construction work on every presentation. Details are included for completeness.

Fix a countable basis (U_j) of rational open cylinders of Z. In the inverse image T_s^(-1)(U_j), connect two points by an edge when their Dhat-distance is less than one, and take finite-chain components C. They are open and at most countable. Form K_C=closure_Z T_s(C), and retain it iff it is contained in T_s of some bounded closed Dhat-ball. The retained nonempty compact sets form a countable family A_s. Isometries preserve this family exactly. Every retained patch contains only realized records, and by the rooted lemma any common patch of A_s and A_t implies isometry of the spacetimes.

To prove nonemptiness fix p in P and let

    Q(z)=min{Dhat(p,w):T_s(w)=T_s(z)}.

The minimum exists by continuity and properness. The rooted lemma identifies the fiber with an isometry orbit, so moving z to a minimizing w proves Q is 1-Lipschitz: the image of z' lies within Dhat(z,z') of w; interchange z,z'. The compact set T_s({z:Dhat(p,z)<=2,Q(z)>=1}) omits T_s(p). Choose U_j containing T_s(p) and avoiding this set. Induct along chains of steps less than one in T_s^(-1)(U_j) starting at p. If the preceding point has Q<1, carry it within distance one of p by an isometry. The next point is carried within distance two; if its Q were at least one, its record would be in the excluded compact set. Thus every point of this component has Q<1. All its records are realized inside the closed unit ball about p, whose image is compact. Its closure is retained. Therefore A_s is nonempty.

For Borel enumeration choose the identity frame at the rational midpoint of the first base chart. On its dense word orbit, use the vertices with T_s(p_w) in U_j and edges satisfying Dhat(p_w,p_v)<1. The reachable vertices are dense in the corresponding true chain component because all edge and membership tests are open and every finite chain admits a dense-vertex approximation. Consequently the closure of the records of the reachable vertices equals K_C. The open-hit tests of this compact set are countable existential tests. With p the chosen initial frame, retention is equivalent to

    exists m>=1, for all reachable w, for all k>=1,
    exists v: Dhat(p,p_v)<m and d_Z(T_s(p_w),T_s(p_v))<2^(-k).  (4)

Indeed the closure of the open m-ball has compact image, equal to the closure of the records of its dense vertices; any bounded closed ball is contained in a sufficiently large open ball centered at p. Formula (4) is Borel. Choose the first retained pair of cylinder and word index, giving a Borel K_s; enumerate all retained patches, replacing invalid slots by K_s. The resulting distinct values are exactly A_s. Choices of presentation-dependent root or chart can change which patch is selected, but never the intrinsic family.

Let Y=K(Z), the compact metrizable hyperspace of nonempty compact subsets of Z. From any K in Y select a record by successively choosing the first closed rational cylinder box of diameter at most 2^(-n) meeting the previous nonempty compact intersection with K, starting with K. These boxes form countable covers at every scale; nested compactness gives a unique record. Selection is Borel by closed-set hit tests. For K in A_s the selected record is realized, so reindexing (3) gives all word records and Dhat entries at that root. Run the enumeration (4) on this data. Call its functions e_i(K). Their values enumerate exactly A_s for every K in A_s. Define them on all Y by the same numerical tests, with default K if no valid slot occurs; normalized distance comparisons can be made without inversion at 1. These operations remain Borel even for invalid input records (graph closures are compact subsets of Z and all tests are countable). It is unnecessary to recognize whether a supplied K is geometric.

## 6. A single Lorentz-group observable

Fix a countable basis (V_l) of Y. For each triple (i,j,l), define the following Borel involution of Y:

* If K is in V_l, L=e_i(K) is outside V_l and e_j(L)=K, send K to L.
* If K is outside V_l, L=e_j(K) is in V_l and e_i(L)=K, send K to L.
* Otherwise fix K.

The moving cases are exact inverses. These involutions preserve every valid family A_s. For any two distinct members of A_s, reciprocal enumeration indices and a separating basis set provide a single involution carrying one to the other. Thus the orbit is exactly A_s.

Take the standard discrete free subgroup Delta of G=SO^+(1,3) given by the images a,b of the matrices [[1,2],[0,1]], [[1,0],[2,1]] in PSL(2,R), acting on real symmetric 2-by-2 matrices by S -> A S A^T. The determinant of S=[[t+x,y],[y,t-x]] is t^2-x^2-y^2; the action preserves it, is in SO^+(1,2), and fixes a fourth spatial coordinate. Freeness follows from Sanov's theorem (or the standard ping-pong proof), discreteness and closedness from the integer matrix group and the topological identification PSL(2,R) with SO^+(1,2). Set

    Gamma = < c_n=a^n b a^(-n) : n>=0 >.

Reduced normal forms show these elements freely generate a countable-rank free subgroup; it is closed discrete. Identify its generators bijectively with the involution triples, producing an action on Y. The exponent-sum homomorphism of Delta sending a to 1 and b to 0 vanishes on Gamma, so the right cosets Gamma a^n are pairwise disjoint.

The single uniform formula is

    B_s={ gamma a^n : gamma in Gamma, n>=0,
                        gamma^(-1).K_s in V_n },
    O(s)=(Gamma,B_s).                                      (5)

The dot denotes the specified involution-word action, not a physical Lorentz symmetry of M. Every B_s is a subset of the closed discrete Delta, hence closed in G. Membership of each indexed matrix is Borel. Open-hit tests in the Fell topology are countable unions of membership tests; compact-avoidance tests involve only finitely many points of Delta. Thus O is Borel. For a locally compact second-countable group the Fell hyperspace is compact metrizable (including the empty set), and left translation is continuous.

If s E t, then A_s=A_t, so K_t=lambda.K_s for some lambda in Gamma. Equation (5) implies B_t=lambda B_s and lambda Gamma=Gamma. Conversely, a simultaneous translation O(t)=lambda O(s) implies lambda Gamma=Gamma, hence lambda in Gamma. Since the right coset layers are disjoint, equality of the second sets gives K_t in V_n iff lambda.K_s in V_n for every n, by testing at a^n. The basis separates points, so K_t=lambda.K_s. The orbit remains within A_s; thus A_s and A_t share a patch. Section 4 gives a global isometry. This proves Theorem A, including cross-topology comparison.

The same fixed target construction embeds into the proper orthochronous Poincare group. If a time orientation is part of the data and only time-orientation-preserving isometries are allowed, one may append to the rooted record the continuous marked frame entry which is zero for a non-timelike first frame vector, equals sqrt(-g(u e_1,u e_1)) for a future timelike vector, and its negative for a past timelike vector (normalize into [0,1]). Encode the time orientation by compatible smooth future timelike vector fields in the input charts, or a global smooth timelike field represented in the charts. The mark is continuous across the null cone and Borel in such input data. The rooted equivalence proof then preserves the specified future cone; the rest of the construction is unchanged. Similarly a specified spacetime orientation can be recorded by the sign of each full frame relative to that orientation. The principal theorem uses ordinary global isometry without these extra markings.

## 7. The ordinary algorithmic obstruction (retained, not a new family)

For a Turing machine index e define alpha_e=2^(-N-1) if the machine first halts on blank input at step N, and alpha_e=0 if it does not halt. This is a uniformly computable real: simulate for k steps; an unobserved positive value is bounded by 2^(-k). The entire family of effective names is produced without deciding halting.

On R^4 use the earlier vacuum plane-wave metric

    g_e=2 du dv+dx^2+dy^2+alpha_e(x^2-y^2)du^2.

Here the signature is Lorentzian for all alpha_e. It is analytic and its coefficients and derivatives are uniformly effectively approximable on rational compact boxes, with effective moduli. Its only independent transverse curvature entries are R_uxux=-alpha_e and R_uyuy=alpha_e, up to curvature convention; the trace is zero, hence Ricci flatness. The geodesic equation gives u''=0 and linear constant-coefficient equations for transverse coordinates. These have solutions for every finite affine parameter interval; the remaining v equation integrates globally. Therefore these metrics are geodesically complete. They are flat precisely when alpha_e=0, in which case they are the full Minkowski metric in null coordinates. In particular

    e halts  iff  g_e is not globally isometric to Minkowski spacetime.

A universally terminating correct algorithm for global isometry of all effectively described spacetimes would decide this relation, and hence decide the halting problem. This is impossible. The fixed R^4 subclass already suffices, so no additional topology cases or new examples are required for the negative theorem. All positive alpha values are related by rescaling u,v, so the restricted machine-indexed two-class relation is Turing-equivalent to the halting problem. We claim only a lower bound (and undecidability) for the unrestricted effective decision problem; no exact all-spacetime Turing degree follows from this argument. The negative statement depends on the effective-real input model and does not assert undecidability for every finite symbolic language or for finite rational parameters.

## 8. Scope and audit status

Theorem A covers every nonempty connected Hausdorff second-countable smooth four-manifold without boundary that admits a Lorentzian metric. It includes compact and noncompact spatial topology, arbitrary allowed spacetime topology, nontrivial frame bundles, and both orientable and nonorientable cases. It requires neither analyticity nor a solution of the Einstein equations. It does not cover disconnected unions, manifolds with boundary, singular spaces or nonstandard manifold axioms without further work. The ambient embedding is only a common Borel presentation device, not an added physical structure. The same O compares any two inputs in S.

There is no claim that Borel labels are directly measurable quantities, that the six Lorentz parameters contain all geometric information, that every Lorentz-set bit is computable by an ordinary algorithm, or that the full historical ordinary-observable problem has been solved in its original definition. Completeness means precisely the two-way orbit equivalence of Theorem A. Theorem B concerns universal finite-time exact comparison, not individual examples. Previous finite-jump bounds on the fixed R^4 input model are not automatically asserted for all varying-topology effective presentations.

This addendum extends the earlier frame-flow proof, in particular its proper metric, compact-patch selection, and discrete Lorentz group coding. The new parts are the common standard Borel atlas space, the uniform finite proper distance (1), and the chartwise Borel distance and flow constructions; these establish the cross-topology theorem without assuming a global chart or a trivial frame bundle. The compact-patch method is inspired by existing descriptive classification theory. Independent audit of the analytic proof and a focused priority search remain necessary. No repository update or journal submission is made in this addendum.

## References and relation to earlier work

1. A. Panagiotopoulos, G. Sparling, M. Christodoulou, Incompleteness Theorems for Observables in General Relativity, Phys. Rev. Lett. 131, 171402 (2023), Eq. (9), Problem 6. https://doi.org/10.1103/PhysRevLett.131.171402
2. A. Hallback, M. Malicki, T. Tsankov, Continuous logic and Borel equivalence relations, J. Symbolic Logic 88, 1725-1752 (2023); published online 2022. https://arxiv.org/abs/2109.08559
3. J. Bergfalk and I. B. Smythe, Manifold classification from the descriptive viewpoint, arXiv:2512.24996 (2025). This related work provides important general descriptive-manifold-classification context and exact results for hyperbolic manifolds; it is not claimed here to prove the specific Lorentz-metric theorem above. https://arxiv.org/abs/2512.24996
4. Standard smooth Whitney embedding theorem and Myers-Steenrod theorem; see J. M. Lee, Introduction to Smooth Manifolds, 2nd ed., Springer (2013), and Introduction to Riemannian Manifolds, 2nd ed., Springer (2018).
5. I. N. Sanov, A property of a representation of a free group, Dokl. Akad. Nauk SSSR 57, 657-659 (1947).
6. J. M. G. Fell, A Hausdorff topology for the closed subsets of a locally compact non-Hausdorff space, Proc. Amer. Math. Soc. 13, 472-476 (1962).
7. A. M. Turing, On computable numbers, with an application to the Entscheidungsproblem, Proc. London Math. Soc. 42, 230-265 (1937).
8. Prior project: https://github.com/youn34756-ship-it/PC-42/tree/generalized-complete-observables/generalized-observables ; earlier frame-flow and unified evaluator notes supplied in the research conversation. This note is a proposed extension, not a report of a verified published theorem.
