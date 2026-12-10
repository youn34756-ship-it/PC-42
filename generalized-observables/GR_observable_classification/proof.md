# Explicit global Lorentz-orbit classification: general comparison rule and curved cosmologies

Working research note for a prospective independent article on generalized complete observables in general relativity. Analytic results and exact symbolic examples, not independently refereed or Lean-verified. The paper's target journal is a goal, not an assessment of acceptance. This note builds on `Paper1_explicit_Borel_observable.md`; it does not establish priority over existing spacetime-equivalence methods.

## 1. A general exact comparison rule

Let X_g be the proper relational metric structure associated with a smooth Lorentzian metric g on R^4 in the previous note (Section 2). Its isomorphisms correspond exactly to global spacetime isometries. Let T(X,u)=(T_n(X,u))_{n>=1} in [0,1]^N be the rooted fingerprint of Section 3 of that note: truncated distances to finite arrays of metric distances, relation values and coverage numbers. Rooted equality of T is equivalent to a rooted isomorphism, and T is continuous in the root for fixed X. These two facts are proved in the earlier note by properness, compactness of bounded tuple sets and a diagonal argument. The following rule uses them, not a new choice of representatives.

Choose any root u in X_g and an increasing compact exhaustion K_m of X_h. Define

    d_{m,N}(g,h;u) = min_{v in K_m} sum_{n=1}^N 2^(-n) |T_n(X_g,u)-T_n(X_h,v)|.

    d_m(g,h;u) = min_{v in K_m} sum_{n>=1} 2^(-n) |T_n(X_g,u)-T_n(X_h,v)|.

All minima exist: the series converges uniformly and the objective is continuous. The tail is bounded by 2^(-N), so d_{m,N} <= d_m <= d_{m,N}+2^(-N).

**Exact global criterion:** g and h are isometric iff there exists m such that for every N, d_{m,N}=0.

Proof: An isometry sends u to some v in K_m, making every summand vanish. Conversely the tail bound implies d_m=0, and compact attainment gives v with every coordinate equal. The rooted fingerprint theorem gives an isomorphism of X_g and X_h, hence an isometry of g and h. The criterion is independent of u and of the exhaustion. Importantly, simply taking an infimum over the entire noncompact target would not suffice, since the infimum could be approached only at escaping roots. The existential compact set followed by the universal probe index is essential.

This is an exact mathematical test for all metrics in the earlier domain; it does not yet evaluate those minima from a finite set of raw metric samples. Each probe itself involves an exact distance/infimum calculation. A finite collection of nonzero d_{m,N} only excludes the corresponding compact subsets, not all roots. It is not a terminating decision procedure.

### Relation to the universal Lorentz code

The previous note's Sections 4--7 assign a chosen compact fingerprint patch K(X_g), enumerate the intrinsic countable patch family using functions e_i, and realize that family as the orbit of involutions s_{ijl}. If the selected patches K,L of g,h coincide, the identity Lorentz matrix relates their codes. Otherwise, if the above exact test holds, their patch families coincide. Choose i,j with e_i(K)=L and e_j(L)=K, and a fixed basis cylinder V_l containing K but not L. The single involution s_{ijl} sends K to L. Under the fixed embedding of the countably generated free group into SO^+(1,3), the assigned generator is a^n b a^(-n), where n is the fixed index of (i,j,l) and a,b are the two Sanov generators embedded in SO^+(1,2). The earlier proof then gives O(h)=a^n b a^(-n) O(g). Thus the general construction has a specified witness-search rule. No claim is made that this search is finite-time effective on arbitrary smooth metrics, or that the actual universal codes have been evaluated for the examples below. Those examples use a direct, simpler Lorentz observable specialized to their entire geometric family.

## 2. A directly evaluable global observable for curved homogeneous metrics

Consider metrics on I x R^3, where I is any nonempty open real interval,

    g_S = -dt^2 + dx^T S(t) dx,

where S is an arbitrary smooth curve of symmetric positive definite 3 x 3 matrices. The underlying manifold is diffeomorphic to R^4. No equation of state or Einstein field equation is imposed on the full family; it includes exact Einstein solutions. Do not identify this entire family with the solution space of a fixed matter model. We take global unoriented isometry, as in the original problem. Coordinates are in a fixed choice of time unit.

Assume an intrinsic time anchor: at some t_0 the gradient of a scalar polynomial curvature invariant is nonzero. Because all such invariants depend only on t, this gradient is timelike and determines the normal to the homogeneous slice. It suffices alternatively that at one t_0 the Ricci endomorphism's eigenvalue on the timelike normal is distinct from all three spatial eigenvalues. The Ricci endomorphism preserves the normal and spatial directions, by spatial homogeneity of the synchronous metric. A timelike simple eigenline then identifies the normal intrinsically. Either condition is sufficient; no claim is made for every metric lacking both conditions. The condition is imposed only at one slice, not at every time. Nonflat Kasner, dust FLRW and radiation FLRW satisfy the scalar-gradient condition (Kretschmann or Ricci invariants). Minkowski and constant-curvature de Sitter patches are not included by this anchor hypothesis.

### Theorem 1: exact isometry criterion

For two members of the anchored family (I_1,S_1),(I_2,S_2), global isometry holds iff there are epsilon in {+1,-1}, b in R, and A in GL(3,R) with

    I_2 = epsilon I_1 + b,
    S_1(t) = A^T S_2(epsilon t+b) A  for all t in I_1.       (1)

Proof of necessity: An isometry maps the intrinsic timelike normal line at the anchored slice of the first metric to the normal line of the second. For the scalar-gradient condition this follows by invariance of the same scalar and the fact that its gradient is nonzero at the image. For the Ricci condition it follows by invariance of the timelike simple eigenspace. The derivative of the second time coordinate along the source spatial slice is therefore zero, so connectedness makes that image time t'_0 constant. The image of the unit normal is epsilon times the target unit normal, with sign constant along the connected slice.

For each x the maximal affinely parametrized geodesic with this normal initial direction is the comoving line (t,x), t in I_1: all Christoffel symbols Gamma^mu_{00} vanish. A global isometry maps this geodesic to the maximal corresponding comoving line of the second metric, with t'=epsilon t+b and fixed x'=f(x). The maximal parameter intervals must coincide under this affine parameter transformation because the isometry and its inverse map geodesic extensions to geodesic extensions. Thus the transformation of intervals holds, and the isometry has this form on the entire spacetime. The restriction to the anchored slice is an onto Euclidean isometry between two constant positive definite metrics; it is affine, f(x)=Ax+c, by the preservation of the flat affine connection. The pullback equation at all times now gives (1). Sufficiency is direct by pulling back with (t,x) -> (epsilon t+b,Ax+c). This argument includes all times, including any open interval on which the curvature invariant becomes constant. It is not merely a local equivalence theorem.

### Theorem 2: explicitly evaluable Lorentz-group observable

For t and t+r in I set

    C_S(t,r)= S(t)^(-1/2) S(t+r) S(t)^(-1/2).              (2)

All square roots are positive definite. The simultaneous orthogonal conjugacy class of the entire family in r matters; taking only eigenvalues at each r is insufficient.

Use light-cone coordinates (u,v,x,y) with metric -2du dv + dx^2 + dy^2. Define

    N(b) = [[1,0,0,0], [b^2/2,1,b,0], [b,0,1,0], [0,0,0,1]],
    J = diag(1,1,-1,-1),
    L(b,epsilon)=N(b) J^((1-epsilon)/2).

N(b) preserves the metric, has determinant +1 and is connected to the identity through N(sb), 0<=s<=1. J is the spatial half-turn in the transverse plane and is also proper orthochronous. J N(b) J=N(-b), hence L(b,e)L(c,f)=L(b+ec,ef). The subgroup H={L(b,e)} is a closed subgroup of G=SO^+(1,3), isomorphic to the isometry group of the real line. In particular the matrix realizes an abstract affine change of the cosmological time label; it is not a global Lorentz symmetry imposed on the original curved spacetime, nor does the proper orthochronous matrix reverse the physical time orientation of its own Minkowski representation.

The target consists of closed sets with continuous left G action on their matrix coordinate. Include H as a fixed marker and

    D_S = {L(t,e): t in closure_R(I), e in {+1,-1}}.

For each finite ordered list r=(r_1,...,r_k) of rational offsets include the closed set B_r(S) in G x Sym(3)^k obtained by taking the closure of

    { (L(t,e), (Q^T C_S(t,e r_i) Q)_{i=1}^k):
      t and all t+e r_i in I, Q in O(3) }.

The observable O_cos(S)=(H,D_S,(B_r(S))_r). The sets B_r are closed by definition and are explicitly specified from (2), including the simultaneous compact orthogonal orbit. At valid t and offsets their fiber is exactly the displayed orbit, since S is continuous, H is closed, and O(3) is compact. The full time domain is recovered as the relative interior of D_S in each component of H; no false boundary information is used. Each factor is a Fell hyperspace over a locally compact second countable metrizable space; the countable product is Polish and the G action is continuous. With the input parametrized by open-interval endpoints and smooth S on a fixed smooth parametrization of I by R, this observable is Borel: hit-open tests for the closures reduce to countably many evaluations of dense rational times satisfying the open domain condition and a fixed dense sequence of Q's; the interval marker is Borel by its endpoints. Fell compact-miss tests follow from the hit-open tests by compactness. This suffices for the target regularity in Problem 6.

Proof of equivalence: Suppose (1). Write t'=epsilon_0 t+b. At each valid time the matrix Q_t=S_2(t')^(1/2) A S_1(t)^(-1/2) is orthogonal, and

    C_1(t,e r)=Q_t^T C_2(t',epsilon_0 e r) Q_t.

Therefore the simultaneous orthogonal orbits agree at every translated label. The group law and interval transformation give O_cos(S_2)=L(b,epsilon_0) O_cos(S_1).

Conversely suppose the observable tuples are related by lambda in G. The marker lambda H=H forces lambda=L(b,epsilon_0) in H. Equality of D gives the interval transformation. Fix any t_0 in I_1 and t'_0=epsilon_0 t_0+b. Compare the fibers at L(t_0,+1) and L(t'_0,epsilon_0) for every finite list of rational r with t_0+r in I_1. Equality gives an orthogonal Q simultaneously conjugating the corresponding finite tuples. All these requirements are closed in the compact group O(3); the finite intersection property gives a single Q for every rational offset. Continuity extends the equality to all real offsets in the interval. Now A=S_2(t'_0)^(-1/2) Q S_1(t_0)^(1/2) gives (1) for all t. By Theorem 1 the metrics are globally isometric. Thus this directly evaluated observable is complete on the stated class. A full function/closed-set tuple, not a finite list of sampled matrices, is the complete observable. The exact examples below require only finitely many evaluations because the interval restricts the candidates and the input functions are analytic or known symbolic expressions.

## 3. Exact examples and code

Run `python check.py` with SymPy. The accompanying results.txt is the actual tool output. The code verifies Lorentz preservation, determinant and group law symbolically for arbitrary real parameters, verifies congruence for the reflected/mixed Kasner metric symbolically for all times, and evaluates distinguishing eigenvalues and joint traces exactly. The analytic proof above, not the finite test, establishes the theorem.

* Nonflat vacuum Kasner with exponents p=(-1/3,2/3,2/3) and q=(-2/7,3/7,6/7). Both satisfy sum(p_i)=sum(p_i^2)=1 and have positive Kretschmann coefficients 64/27 and 576/343 multiplying t^(-4). The domain I=(0,infinity) forces epsilon=+1 and b=0 when comparing it with itself. At t=1 and r=2^21-1 their C matrices have different spectra, hence are not equivalent.
* With A=[[1,1,0],[0,2,1],[0,0,3]], set S_2(t')=A^(-T)S_1(5-t')A^(-1), t'<5. The matrices obey (1) for every t, so these are the same spacetime geometry. The explicit Lorentz witness is L(5,-1), with rows [1,0,0,0], [25/2,1,-5,0], [5,0,-1,0], [0,0,0,-1]. This is a witness for O_cos, not for the earlier general free-group encoding.
* Flat-spatial-section dust and radiation FLRW, I=(0,infinity), a=t^(2/3) and a=t^(1/2). Their Kretschmann scalars are nonconstant. The interval again forces identity time change. At t=1,r=7 the two C matrices are 16 I_3 and 8 I_3. These are different geometries, in spite of spatial homogeneity and isotropy in both cases.
* Noncommuting joint-time example: I=(-1,infinity), S_a(t)=I_3+t^2 e_1 e_1^T and S_b(t)=I_3+t^2 v(t)v(t)^T, where v(t)=((1-t^2)/(1+t^2),2t/(1+t^2),0)^T is a unit vector. At t=0 both equal I_3, and C_a(0,r), C_b(0,r) have identical eigenvalues for every r. But Tr(C_a(0,1)C_a(0,2))=12 whereas the corresponding value for b is 264/25. The joint orbit differs. The time interval again forces the identity time map; scalar curvature is nonconstant in both examples, verified by the code using R=2 tr(K')+(tr K)^2+tr(K^2) with K=S^(-1)S'/2. These two general homogeneous metrics are not claimed to be vacuum or to solve a specified matter model. This illustrates why a sequence of separate instantaneous spectra is not a complete substitute for the joint time information.

## 4. Scope and provenance

This note supplies a direct global classification on an infinite-dimensional family with intrinsic time anchor and an exact comparison rule for the previously constructed universal rooted fingerprints. It does not implement the universal Lorentz code on arbitrary curved or inhomogeneous metrics, or show that its infinite tests can all be performed in finite time. We have not solved the local-to-global equivalence problem by ordinary curvature invariants alone. We have used coordinates adapted to homogeneous spatial slices for the simple formula, while Theorem 1 proves completeness under all global diffeomorphisms within this family, not just those postulated to preserve the coordinates. Recovering these adapted coordinates automatically from a general coordinate input remains separate work.

Existing equivalence/classification methods must be acknowledged, including Cartan-Karlhede (local equivalence). Homogeneous cosmology is extensively studied; these simple examples and the affine congruence criterion should not be advertised as previously unsolved physical questions. The contribution pursued here is explicit realization of global orbit-valued observables in the P6 setting, and connection to the earlier universal theorem. Neither this note nor the earlier drafts has passed independent mathematical review or comprehensive priority checking.

References: Panagiotopoulos, Sparling and Christodoulou, Incompleteness Theorems for Observables in General Relativity, PRL 131,171402 (2023), https://doi.org/10.1103/PhysRevLett.131.171402; Hallback, Malicki and Tsankov, Continuous logic and Borel equivalence relations, https://arxiv.org/abs/2109.08559; Mergulhao and Batista, On the equivalence of spacetimes, the Cartan-Karlhede algorithm, https://arxiv.org/abs/2007.04123; Weighing the curvature invariants, EPJC (2025), https://doi.org/10.1140/epjc/s10052-025-14552-9. Earlier proof: Paper1_explicit_Borel_observable.md, Sections 2--7. No GitHub changes or submission made.
