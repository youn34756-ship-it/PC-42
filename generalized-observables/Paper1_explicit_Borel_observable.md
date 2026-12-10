# An explicit countable construction of generalized Lorentz-group observables

Analytic research addendum to Paper 1 / Problem 6. Working proof, not independently refereed or Lean-verified. This note replaces the existential reduction through the universal countable Borel equivalence relation by a specified sequence of operations. It does not establish Type-2 computability, finite-time evaluation, a finite-dimensional observable, or a quantum operator construction. All countable choices below are fixed once for the whole metric space, not chosen independently for each isometry class.

## 1. Statement

Let L be the smooth Lorentzian metrics of signature (-,+,+,+) on R^4, with the smooth compact-open topology, and let E be global isometry under arbitrary smooth diffeomorphisms. Let G = SO^+(1,3). There is a Borel map

    O: L -> F(G)^(1+N)

where F(G) is the Fell space of all closed subsets (including the empty set) of G, with the diagonal continuous left-translation action. The map has the exact property

    g E g'  iff  there exists lambda in G with O(g') = lambda O(g).

Below, every step is specified through a countable sequence of distance evaluations, infima, suprema, rational tests, compact minima, and fixed enumerations. No appeal to the existence of an unspecified reduction into a universal countable Borel relation is needed. The recipe works for all g in L and hence its restrictions to the vacuum, flat, AF, MGHD, and fixed-Lambda classes within L. The particular coordinates and countable bases are arbitrary fixed conventions; the equivalence theorem is independent of those choices.

## 2. Faithful proper metric presentation of a spacetime

We recall the geometric construction in the existing Problem6.md note. On the full frame bundle P = R^4 x GL(4,R), write u for a frame, theta for the solder form, and omega_g for the Levi-Civita connection form. Define the positive definite metric h_g = |theta|^2 + |omega_g|^2 with the Euclidean and Frobenius norms. On each component let d_g be the length distance and set

    rho_g(p) = min(1, sup { r : closed d_g-ball(p,r) is compact }).
    D_g = length distance for density 1/rho_g relative to h_g.

The function rho_g is positive and 1-Lipschitz. The estimate |log rho_g(p)-log rho_g(q)| <= D_g(p,q) implies completeness: every D_g-Cauchy tail is contained in a compact d_g-ball of radius smaller than a positive lower bound for rho_g. The length-space Hopf-Rinow theorem then gives properness. Join the two frame components by the right involution J=diag(-1,1,1,1), which preserves h_g. The distance between distinct components is 1+D_g(p,qJ), and likewise for d_g. These are the product distances with a two-point discrete factor. Put delta_g=D_g/(1+D_g).

Use a countable relational language containing the distance delta_g and distance-to-closed-set predicates, bounded by 1, for the following sets:

* closures of { (u,v): d_g(u,v)<r }, r positive rational;
* graphs of right multiplication by A in GL(4,Q);
* closures of {u: g(u_i,u_j)<r}, r rational, 1<=i,j<=4.

Distance-to-set is in the maximum product metric delta_g (constant 1 for an empty set). It recovers the closed set as its zero set. The sublevel closures recover the original continuous functions by taking infima of thresholds. Denote this structure by X_g=(P,D_g,(P_j^g)_j); the unbounded distance D_g is recovered from delta_g. All the predicates P_j are 1-Lipschitz in delta_g and hence in D_g.

A spacetime isometry naturally lifts to a structure isomorphism. Conversely an isomorphism preserves d_g and the right GL(4,Q) actions, hence the real GL(4,R) actions by continuity. Myers-Steenrod on each component shows smoothness and preservation of h_g. The map descends to a base diffeomorphism phi. The discrepancy B(u)=Psi(u)^(-1) dphi u is orthogonal, by preservation of the horizontal metric, and all A^(-1)B(u)A are orthogonal by equivariance. Thus B commutes with all positive definite symmetric matrices and is +/-I. The recorded frame components then give phi^*g'=g. Consequently X_g and X_g' are isomorphic exactly when g and g' are isometric.

For specificity choose once a rational-coordinate dense sequence (x_i) in P and compact exhaustion K_m in each component. Length distances are infima over rational polygonal paths, with lengths evaluated by integrals (countable Riemann sums); for arbitrary endpoints allow first and last segments to those endpoints. In particular

    rho_g(p)=min(1, sup_m d_g(p,P_component minus K_m)).

The open-complement distances are infima over dense points. This proves joint Borel dependence of d_g, rho_g, D_g; all distance-to-set predicates are infima over countable dense tuples in the relevant open set or right-action graph. Thus all input metric and predicate values on (x_i) are specified Borel functions of g. This stage is the earlier geometric construction, not a new claim of this addendum.

## 3. A concrete complete fingerprint of a rooted proper structure

The following steps apply to any nonempty proper metric space X with a countable list of bounded continuous relational predicates and an enumerated dense set. For our inputs they use the data from Section 2. For root x and ordered tuple y=(y_1,...,y_k), with y_0=x, let W(x;y) consist of the following countably many real entries, in fixed order:

(a) all D(y_i,y_j), including every D(x,y_i);
(b) all predicate values P_j(y_{i_1},...,y_{i_r}), allowing repetitions;
(c) for each integer m>=1 and each prefix l<=k, the coverage number

    C_m(x;y_0,...,y_l) = sup_{z in X} min{ 1, (m+1-D(x,z))_+, min_{0<=i<=l} D(z,y_i) }.

The last number is computable as a supremum over the given dense sequence. It is continuous in the root and tuple: each entry under the supremum is uniformly Lipschitz in those variables, and this bound survives the supremum. If C_m <= epsilon < 1, the tuple is an epsilon-net for the closed m-ball about x. Conversely a sufficiently fine finite net for the closed (m+1)-ball makes C_m small. The taper in the formula avoids any continuity assumption on the boundary of a metric ball.

For every k, finite list F of entries of W (always include the k distances from the root), and rational vector q of matching dimension, define

    T_{k,F,q}(X,x) = min(1, inf_{y in X^k} || W_F(x;y)-q ||_infty).

The infimum can be taken over dense tuples. Enumerate these numbers as T(X,x) in Z=[0,1]^N. The map x -> T(X,x) is continuous: for each finite F, the entries vary uniformly continuously with the root while the y_i are held fixed. In particular the infimum over tuples preserves continuity. It is also Borel in the coded input and root. Each finite array image W_F(X,x) is closed: any convergent sequence of arrays has bounded root distances, so properness gives a convergent subsequence of tuples. The rational distance probes recover this closed image, including its zero-distance membership test.

**Rooted fingerprint lemma.** T(X,x)=T(Y,y) iff there is a predicate-preserving isometry X -> Y sending x to y.

Proof. The forward implication uses equality of all finite array images (closed sets are determined by the truncated distance to a dense set). For each n, match the first n points of a dense sequence of X, their root distances, pairwise distances, and the first n relevant predicates, in Y. Properness bounds each matching point in a compact ball. Diagonal subsequence extraction produces a distance- and predicate-preserving embedding X -> Y sending roots to roots, first on the dense sequence and then by completion. The same argument produces a rooted embedding in the reverse direction. The composition in either order is a root-preserving isometric embedding of a proper space into itself, hence onto: on each compact closed ball it is an isometric self-embedding and every isometric self-embedding of a compact metric space is onto (otherwise the iterates of a point outside the image form a uniformly separated infinite set). Therefore both embeddings are onto. The reverse implication follows directly from invariance of W. This proves the lemma.

No assertion that T(X,x) alone is a complete invariant of the unrooted structure is made: changing the root changes the fingerprint, even within a fixed spacetime.

## 4. Canonical countable family of compact fingerprint patches

Fix a countable basis (U_j) of rational cylinders of Z. Write p(x)=T(X,x). For each j consider the open subset p^(-1)(U_j) of X. Give it an equivalence relation of finite chains with step distance strictly less than 1. Every chain component is open in X, and there are at most countably many (each meets the dense set). For a component C define

    K_C = closure_Z {p(x): x in C}.

Keep K_C only if it is contained in p(closed ball of some finite radius). Equivalently, for a fixed dense root x_0, keep it if there is a positive integer n with

    K_C subset p(closure_X B_open(x_0,n)).                 (4.1)

The equivalence uses containment of each bounded ball in a sufficiently large open ball about x_0. Thus admissibility does not depend on the choice of dense set or x_0. Define A(X) to be the set of distinct retained compact nonempty sets K_C. The construction is intrinsic: any structure isomorphism maps chain components to chain components, preserves p, and preserves the boundedness condition. Each K_C in A(X) consists entirely of fingerprints realized in X. It follows that A(X) and A(Y) are disjoint when X and Y are not isomorphic, by the rooted fingerprint lemma.

### 4.1 Nonemptiness

Fix x in X. Put q_x(z)=min{D(x,w):p(w)=p(z)}. The minimum exists by properness and continuity of p; the set is nonempty. The rooted fingerprint lemma shows it is distance to the isometry orbit of z. It is 1-Lipschitz in z: an automorphism taking z to a minimizing w sends z' within D(z,z') of w, and interchange z,z'. Every fingerprint with q_x<=r is represented in the closed r-ball about x.

The set

    S = p({z: D(x,z)<=2 and q_x(z)>=1})

is compact and does not contain p(x). Choose any basic U_j containing p(x) and avoiding S. Every point of p^(-1)(U_j) reachable from x by a chain of steps <1 has q_x<1. Indeed, by induction an automorphism moves the preceding chain point to within distance <1 of x. It moves the next point within distance <2 of x without changing its fingerprint. If the next point had q_x>=1, its fingerprint would lie in S, contradiction. Thus K_C is contained in p(closed 1-ball), a compact set, and is retained. So A(X) is nonempty.

### 4.2 Fully specified countable Borel enumeration

For each pair (j,i), use dense vertices x_i for which p(x_i) lies in U_j. Join such vertices when D(x_i,x_l)<1. Enumerate all vertices reachable from i by a finite path (include i). Because the conditions are open and the dense set is dense, every actual finite chain can be approximated by such a dense chain. The dense vertices in the chain component are dense in it. Therefore the closure of their fingerprints is exactly K_C. For an open V in Z the compact closure hits V iff some reachable dense vertex has fingerprint in V. This is a countable Borel test, since reachability is a countable union over finite paths.

Test (4.1) by requiring that for some integer n, every reachable vertex l satisfies

    inf_{a: D(x_0,x_a)<n} d_Z(p(x_l),p(x_a)) = 0,          (4.2)

with d_Z a fixed compatible metric on Z. This is equivalent to (4.1), as the open ball is dense in its closure and its closure is compact. It is an explicit countable Borel test. Enumerate (j,i) in a fixed order and choose the first admissible pair. Let K(X) be its K_C. An enumeration of A(X), including repetitions, is obtained from all pairs, using K(X) in invalid slots. Thus X -> K(X) is Borel and A(X) is nonempty, countable, and intrinsic. Two isomorphic structures may choose different K(X), but both belong to the same countable family.

## 5. Reconstruction from a compact patch

The preceding step produces a countable family but does not yet give a group action. We now give an explicit method to enumerate that family starting from any one of its members. This step is important: it must not assume prior knowledge of the isometry relation or choose an arbitrary representative of an isometry class.

### 5.1 Recover a dense metric presentation from one valid rooted fingerprint

The array probes in Section 3 permit recovery of all compact sets of full countable arrays W(x;y) for tuples with prescribed finite upper bounds on D(x,y_i). More precisely, for k and positive bounds R_i, the set

    W_{k,R}(p) = { W(x;y) : D(x,y_i)<=R_i for all i }

is compact in the countable product of real coordinate spaces. Here p=T(X,x) is given, and the expression is independent of the realization. To see that it can be specified from p without access to X, require every finite coordinate restriction (including all root distances) to lie in its closed finite array image, and impose the root-distance bounds. These conditions characterize the set: every finite set of coordinate equalities is realizable with those same root distances, and compactness of the bounded tuple domain gives simultaneous realization. Membership in a finite array image is tested by its distance probes: the distance to an arbitrary real vector is the limit of the truncated distances to rational vectors approaching it, and zero is membership.

We also need the following precise test for compact feasibility, to justify the Borel operations below. Suppose a countable list of closed coordinate equalities or inequalities is imposed, with a finite root-distance bound for each variable. For each m require a rational finite coordinate vector q (covering the first m constraints and all root distances), such that its distance probe is <1/m and it satisfies the listed constraints with tolerance 1/m (one may use 1/(10m) for both). This test is Borel. Exact feasibility implies all tests. Conversely the tests give actual tuples satisfying increasingly many constraints with errors tending to zero; eventually all their root distances are at most R_i+2, hence the tuples lie in a fixed compact product. A convergent subsequence yields exact feasibility. All inequalities used here concern individual coordinates, so the tolerance test is unambiguous. Arbitrary finite open cylinder tests may be reduced to countably many closed rational boxes inside the cylinder. In particular the nonemptiness of these compact constrained array sets, and the minimum of any specified coordinate on a nonempty such set, are Borel in p and the real constraint parameters. A coordinate minimum can be recovered by testing for feasibility with that coordinate <= rational r, then taking the infimum of all such r.

Construct an increasing sequence of finite arrays as follows. Start with the root only. At stage n>=1 retain every coordinate of the preceding tuple array and its distance bounds. Append the least positive number of new points for which the combined tuple, with all new root distances <=n+1, can have C_n<=2^(-n). Such an extension always exists: take any realization of the preceding finite array and a finite sufficiently fine net of the closed (n+1)-ball. The feasible array set is nonempty compact (all prior coordinates are closed equalities). Select its lexicographic minimum in the fixed countable coordinate order: minimize the first coordinate, then minimize the second subject to the first minimum, and so on. Every step is a compact minimum; nested compactness ensures the countable sequence of minima is itself in the array set. These choices are Borel by the feasibility test, including selection of the least extension length. Preserve the old point bounds in later stages.

The arrays are compatible by construction. In any realization (X,x), take the compact product of the prescribed closed balls for the resulting sequence of points. Every finite stage has a realization; the finite intersection property gives a single sequence realizing all stages. The coverage inequalities guarantee that this sequence is dense in X. The union of the arrays therefore gives a dense presentation (distance matrix and predicate values) of the complete structure, including its root. Repetitions of points cause no difficulty: take the metric quotient by distance zero before completion. This prescription uses no isometry-class representative choice. It applies to any valid fingerprint and yields a Borel list of real entries; a valid fingerprint can reconstruct a structure even when its original coordinates are unknown.

### 5.2 Enumerating from any patch

Let Y=K(Z), the nonempty compact hyperspace of Z. Given K in Y that belongs to A(X), choose its lexicographic minimum p_K (minimize the coordinates of points of K in order). This is a Borel selection by compactness and the same minimum procedure. Every point in K is realized in X. Apply Section 5.1 to p_K, then run Section 4.2 on the reconstructed dense presentation to enumerate A(X). Call the resulting Borel functions e_i(K), i in N. In invalid slots use K itself. For valid K these enumerate exactly A(X). No choice of X appears in their definition.

For rigor the maps can be defined on all of Y, even compact sets not arising from any spacetime: run the countable recipes, and use the constant output K whenever a required finite feasibility search fails, a minimum is undefined, the resulting distance/predicate data violate the metric/predicate axioms, or a required enumeration is undefined. All these failure conditions are Borel countable tests. Equivalently the recursive formulas are partial Borel operations with Borel domains, extended by defaults; on inputs whose intermediate arrays pass the tests but do not represent a proper structure the output can be any value given by the same countable operations. None of these extensions affects a valid patch. We do not need to decide whether a general K is valid. For valid K, e_i(K) is always valid and remains in A(X).

## 6. Explicit countable group action, without an unspecified universality reduction

Fix a countable basis (V_l) of Y. For each triple (i,j,l) define the Borel involution s_{ijl} on Y as follows:

* If K in V_l, L=e_i(K) not in V_l, and e_j(L)=K, send K to L.
* If K not in V_l, L=e_j(K) in V_l, and e_i(L)=K, send K to L.
* Otherwise fix K.

The two moving cases are mutually inverse; thus these maps really are involutions, even on invalid inputs. For K in A(X), each involution stays in A(X). Conversely any distinct K,L in A(X) have reciprocal enumeration indices i,j and a basis set V_l containing K but not L, so a single involution connects them. The orbit of K under the countably many involutions is exactly A(X). This is a specified action of a countably generated free group (each free generator acts by the assigned involution, so the action need not be faithful).

Embed that free group as a closed discrete subgroup Gamma of G. For example, take the two Sanov generators in PSL(2,R), the images of [[1,2],[0,1]] and [[1,0],[2,1]], and embed PSL(2,R) as SO^+(1,2) fixing the last spatial coordinate in G. Call their images a,b. The elements a^n b a^(-n), n>=0, freely generate a countable-rank subgroup of the discrete F_2 (reduced normal forms verify independence). Every subgroup of a closed discrete subgroup is closed discrete. Fix a bijection between the triples and these generators. Denote the resulting action on Y by gamma.K.

## 7. Final observable formula

For every n in N and K in Y define

    A_n(K) = { gamma in Gamma : gamma^(-1).K belongs to V_n }.

This is a closed subset of G, because Gamma is closed discrete. Define

    O(g) = ( Gamma, A_0(K(X_g)), A_1(K(X_g)), ... ).

This is the promised uniform formula. Each membership test is specified by Sections 2--6. The map is Borel for the Fell topology: hitting an open set is a countable union of membership tests, and avoiding a compact set tests only finitely many gamma (Gamma is closed discrete in the locally compact group). F(G) is compact metrizable and left multiplication is continuous; therefore the countable product is a legitimate Polish target in the original P6 sense.

### Exact equivalence proof

If g E g', then X_g and X_g' are isomorphic. Their chosen patches K,L belong to the same family A(X_g). Section 6 gives L=lambda.K for some lambda in Gamma. For each n, A_n(L)=lambda A_n(K), so O(g')=lambda O(g).

Conversely suppose O(g')=lambda O(g) for some lambda in G. Its first coordinate requires lambda Gamma=Gamma, so lambda is in Gamma. Equality in every remaining coordinate implies

    A_n(L)=A_n(lambda.K) for all n.

Evaluating membership of the group identity in these sets yields L in V_n iff lambda.K in V_n for every n. Since the basis separates points, L=lambda.K. The action stays within A(X_g) on valid patches. Thus L belongs to both A(X_g) and A(X_g'), so the two structures share a realized rooted fingerprint. They are isomorphic by Section 3; g E g' by Section 2. This is both directions of the desired theorem.

The same formula works for a locally compact second-countable group containing this closed discrete Gamma, including the proper orthochronous Poincare group. The earlier separable reduced group C*-algebra unitary-group construction can use this explicit action code: use the regular unitary embedding of Gamma, and for each n the nonempty closed graph {(lambda_gamma,1_{A_n}(gamma)): gamma in Gamma} in U(A) x {0,1}, along with the subgroup as first coordinate, using the Wijsman spaces. This avoids empty-set issues for Wijsman topology. Its exact equivalence follows by the same first-coordinate and membership arguments. These are orbit-valued generalized observables, not equality-valued complete invariants.

## 8. What is constructive here and what is not

The earlier note invoked essential countability and universality to obtain an unspecified Borel map b(g). The recipe above replaces that map by specified rooted distance-array probes, chain patches, countable feasibility tests, compact minimization, involutions, and explicit matrix-set membership rules. It also supplies an independent route to the same upper bound: the patch relation is realized by a countably generated group, and the shift code reduces it to a countable Borel equivalence relation; universality of E_infty then yields E_GR <=_B E_infty. The already established lower-bound proof can be retained. The construction has been given analytically, not machine verified.

The recipe uses exact real comparisons and countable infima/suprema; it is not a finite-time program on floating point samples. For example, even deciding whether a continuous parameter s>=0 is exactly zero cannot in general be done after finitely many arbitrary-precision queries. The family g_s=-dt^2+exp(2st)(dx^2+dy^2+dz^2) on R^4 has scalar curvature 12s^2, so deciding equality of its geometry to Minkowski includes exactly this question. This illustrates why a general finite terminating test is a different and stronger goal. It does not rule out computable encodings under suitable representations or effective procedures for restricted model classes.

The Lorentz target here consists of a fixed subgroup and countably many closed sets of matrices, not six numbers. Its orbit comparison is exact and can be expressed with a countable search within Gamma, but it does not bound the cost of producing or comparing infinite codes. No explicit complete numeric code has yet been evaluated for an arbitrary Schwarzschild or Kerr spacetime with this full universal recipe. A concrete test of only the final group encoding on a previously coded flat family is not equivalent to evaluation of the entire universal construction.

## References and provenance

- A. Panagiotopoulos, G. Sparling, M. Christodoulou, Incompleteness Theorems for Observables in General Relativity, Phys. Rev. Lett. 131, 171402 (2023), Eq. (9), Problem 6, https://doi.org/10.1103/PhysRevLett.131.171402.
- Existing analytic geometric coding: https://github.com/youn34756-ship-it/PC-42/blob/research-papers-2026-12-10/extensions/Problem6.md, especially Section 2. This addendum changes the reduction after the proper frame construction, not its geometrical assumptions.
- A. Hallback, M. Malicki, T. Tsankov, Continuous logic and Borel equivalence relations, https://arxiv.org/abs/2109.08559, especially proof of Theorem 6.1 and Corollary 7.5. The compact-patch strategy is inspired by their local type-space construction; the elementary rooted arrays, explicit reconstruction and countable involutions in this note give a specialized alternative for proper structures. Do not claim that the general existence or the compact-patch idea was invented here.
- R. Dougherty, S. Jackson, A. S. Kechris, The structure of hyperfinite Borel equivalence relations, Trans. AMS 341 (1994), 193-225 (universal countable Borel equivalence relation). Standard Fell hyperspace and free-group facts as in the earlier note.

Status: an explicit analytic proposal with proofs of the two-way equivalence. Independent audit of all Borel operations, proof review, and a priority search for similar explicit proper-metric-space encodings remain necessary before publication. No repository has been modified by this addendum.
