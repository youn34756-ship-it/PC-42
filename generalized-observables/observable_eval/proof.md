# Directly evaluable generalized observables for vacuum plane waves and a continuity obstruction for general relativity

Research addendum to Paper 1 / Problem 6. Analytic proof and exact arithmetic demonstration. Not independently refereed, Lean-verified, or priority-certified. This complements, rather than replaces, the earlier universal Borel construction in `Paper1_explicit_Borel_observable.md`. It does not claim a computable universal map on arbitrary smooth metrics.

## 1. Main results

(A) For every smooth trace-free symmetric 2-by-2 matrix profile A on the entire real line, the global Brinkmann vacuum metric on R^4

    g_A = 2 du dv + dx_1^2 + dx_2^2 + x^T A(u) x du^2

has a directly evaluable generalized observable under a continuous action of SO^+(1,3) on a fixed Polish hyperspace. It separates global isometry classes exactly, including the zero profile (Minkowski). Both polarization functions are arbitrary, with no boundedness, periodicity or small-amplitude hypothesis. The construction uses two curvature-profile evaluations, multiplication and addition per ordinate of an infinite graph. It has no nonlocal compact minimization or abstract universal countable equivalence reduction. On the global Brinkmann profile parameter space it is continuous. When the profile is given by an effective real-valued function, each ordinate can be approximated to arbitrary precision. No claim that an entire infinite graph can be returned in finite time or compared for exact equality by finite sampling is made.

(B) With the C^infinity compact-open topology on smooth Lorentzian metrics on R^4, no continuous complete generalized observable exists for any continuous action of a sigma-compact group on a Polish space. In particular no such universal observable exists with a locally compact second-countable target group, including Lorentz or Poincare. The obstruction already holds in a subfamily of simply connected flat, globally hyperbolic, future causally geodesically complete metrics. This result rules out a Type-2 computable universal map with standard compatible representations (such computable maps are continuous), not Borel maps, exact symbolic algorithms on restricted inputs, or maps using stronger noncontinuous oracles. It does not assert a no-go for the MGHD subclass or all possible infinite-dimensional target groups.

## 2. Plane-wave isometry criterion (known)

Write A(u)=[[p(u),q(u)],[q(u),-p(u)]]. The only independent curvature components are R_{uiuj}=-A_ij(u) in a consistent sign convention, and Ric_uu=-tr A=0. The null vector k=partial_v is parallel. The screen bundle k^perp/Rk is positive definite, with [partial_x1],[partial_x2] parallel: in these coordinates the connection derivatives of the transverse coordinate vectors have only a k component. These metrics are geodesically complete: u is affine along geodesics; transverse motion obeys a linear second-order ODE with coefficients smooth on every finite parameter interval; v then solves an inhomogeneous second-order ODE with smooth finite-interval source. If u is constant, the transverse and v coordinates are affine. No finite parameter singularity occurs.

The criterion is already established in Holland and Sparling, *Sachs equations and plane waves II: Isometries and conformal isometries*, arXiv:2405.12748, Theorem 7 (the displayed arXiv text was checked). We record a short proof specialized to the vacuum four-dimensional case, to make the calculation self-contained:

    g_A is isometric to g_B
    iff A(u)=c^2 Q^T B(cu+d) Q for all u,
        c != 0, d real, Q in O(2).                         (1)

If A is not identically zero, choose a point with A != 0. As A is symmetric trace-free of size two, it is invertible there. The curvature nullity at this point is precisely the line spanned by k: contracting R with a vector in the first slot, the components R_{uiuj} first force its u component to vanish, and then force both transverse components to vanish. Any parallel vector must belong to this nullity, hence is a constant multiple of k globally by uniqueness of parallel transport. Under a global isometry phi to another nonflat plane wave, the pullback of the parallel one-form du' is c du for a nonzero constant c (since it is the metric dual of a parallel vector). Thus u' o phi=cu+d. The map induced on the metric screen bundles takes parallel orthonormal bases to parallel orthonormal bases, so it is represented by one constant Q in O(2). Evaluate curvature using vectors N with du(N)=1 and screen representatives; the components depend only on those screen classes and the two u components because R has exactly the stated form. Under phi the two u components contribute c^2. This gives (1). Conversely the explicit diffeomorphism (u,v,x)->(cu+d,v/c,Qx) pulls g_B back to g_A whenever (1) holds. If one profile vanishes identically, flatness forces the other to vanish too. Both zero profiles are Minkowski and satisfy (1). This proves the criterion without any restriction on the size of the profiles.

## 3. Remove polarization-frame freedom by a two-point Gram kernel

Let w_A(u)=(p(u),q(u)), and set

    K_A(u,v) = w_A(u) dot w_A(v) = tr(A(u) A(v))/2.

Conjugation Q^T A Q acts orthogonally on the two-dimensional real vector space of symmetric trace-free matrices, with inner product tr(AB)/2. The induced image of O(2) is all of O(2) in polarization space: a transverse rotation acts by twice its angle (up to sign), and a transverse reflection is a polarization reflection.

Consequently (1) implies

    K_A(u,v) = c^4 K_B(cu+d,cv+d) for all u,v.              (2)

Conversely assume (2). The two families of vectors w_A(u) and c^2 w_B(cu+d) have identical Gram matrices for every finite subfamily. The linear map sending the latter vectors to the former is well-defined on their span: every finite linear relation of zero norm on one side has zero norm on the other. It preserves the inner product, and its inverse is given by reversing the families. Extend this isometry of subspaces to a single orthogonal map of R^2. Every such orthogonal map is realized by a transverse Q as above. This gives (1), including rank-zero and rank-one cases. Thus the entire two-point kernel determines the plane-wave geometry up to only an affine reparameterization with a known weight.

The kernel is not a contraction of scalar polynomial curvature invariants at one event. Those invariants can all vanish for nonflat plane waves. It compares the two tidal-curvature matrices in one parallel screen basis; the trace pairing removes the constant frame rotation. Given a nonflat metric in arbitrary coordinates known to belong to this complete plane-wave class, one may pick a point of nonzero curvature, obtain k from its one-dimensional curvature nullity, and choose any geodesic transverse to k^perp with affine parameter s and a parallel orthonormal screen frame along it. The resulting measured tidal matrix equals c^2 Q^T A(cs+d) Q for constants c,d,Q, by the parallel screen connection and affine u. It is therefore a valid input to the same construction, with no need to find a global coordinate transformation to Brinkmann form. For known computable smooth metric and derivatives, such finite-interval geodesic and parallel-transport evaluations admit arbitrary-precision approximation under the usual effective ODE hypotheses and a nonflat-input promise. The exact code demonstration below uses known Brinkmann coordinates, not a tested general-coordinate ODE solver. The flat case in a known profile chart is included exactly; recognizing flatness from arbitrary data is not asserted decidable.

## 4. A concrete Lorentz subgroup implementing all affine changes

Let H_aff be the group of real affine maps h_{a,b}(s)=a s+b, a != 0, with product (a,b)(c,d)=(ac,b+ad). Use the following faithful embedding in G=SO^+(1,3). Coordinates are ordered (T,X,Y,Z), with metric diag(-1,1,1,1). Define

    L(a,b) = 1/|a| times
    [ (a^2+b^2+1)/2    ab    0   (a^2-b^2-1)/2 ]
    [ b                 a    0   -b              ]
    [ 0                 0    a    0              ]
    [ (a^2+b^2-1)/2    ab    0   (a^2-b^2+1)/2 ] .

For a quick proof, identify a Minkowski vector with the Hermitian matrix

    X = [[T+Z, X-iY],[X+iY,T-Z]].

Its determinant is T^2-X^2-Y^2-Z^2. Set N=[[a,b],[0,1]]. The action X -> N X N^T/|a| preserves the determinant and positive definite cone. It is the spin action S X S^* with S=N/sqrt(a) for a>0 and S=iN/sqrt(|a|) for a<0; in both cases S has determinant 1. Hence L(a,b) lies in SO^+(1,3), also for negative a. Direct multiplication yields the stated affine group law. The image H is closed: if L(a_n,b_n) tends to a matrix in G, the coefficient of T-Z in T'-Z' is 1/|a_n|, whose limit must be positive (otherwise the limiting rows coincide). Thus |a_n| converges to a finite positive number. The Y coefficient a_n/|a_n| has an eventually fixed sign, and b_n/|a_n| is read off from the X row. Therefore a_n,b_n converge within H_aff. The inverse parametrization is continuous for the same reason.

## 5. Formula and exact two-way classification

Use the fixed target Y=F(G x R x R), the Fell hyperspace of all closed subsets of the locally compact second-countable space G x R x R. It is compact metrizable (identify with compact subsets of the one-point compactification containing infinity). G acts continuously by left multiplication on the first coordinate and trivially on the other two. Define

    Phi_A(L(a,b),r)=a^4 K_A(b,b+a r),
    O_A = { (L(a,b), r, Phi_A(L(a,b),r)) : a != 0, b,r real }.

O_A is a closed set because H is closed and Phi is continuous. This is the whole observable; a finite table of its values is not the observable. Projection on the first coordinate is exactly H. The observable is continuous in A for smooth compact-open topology on profiles (even local uniform topology suffices): Phi converges uniformly on compact parameter sets as the profiles converge uniformly on compact sets. H is closed and its inverse coordinates continuous. Hence every open hit of the limiting graph is eventually a hit of the approximating graphs by fixing parameters; a compact set missed by the limit is eventually missed, since any counterexample gives a convergent subsequence in that compact set and the graph values converge to the limiting graph value. These are the Fell subbasis tests. In particular O_A is Borel.

If (2) holds, put ell=L(c,d). Then

    Phi_A(h,r)=Phi_B(ell h,r),

by the affine product rule and the factor (ca)^4. Therefore O_B=ell O_A. Conversely if O_B=lambda O_A for lambda in G, the first-coordinate projections give H=lambda H, forcing lambda in H. Write it as L(c,d). Graph equality gives Phi_A(h,r)=Phi_B(lambda h,r) for every h,r. Choose h=L(1,u) and r=v-u; obtain (2) for every u,v, hence isometry. We have proved

    g_A is isometric to g_B iff O_B=lambda O_A for some lambda in SO^+(1,3).

Although the general affine coordinate change of the wave is not literally a global Lorentz transformation of the original spacetime, its representation on the auxiliary graph is a genuine Lorentz group element. The comparison is exactly of the type asked for in P6. The same result works with the Poincare group by viewing H as a closed subgroup with zero spacetime translations and using the same graph construction in that larger group. All these formulae are explicit point evaluations, not a general finite-time orbit decision.

## 6. Computed examples and verification

Choose the profiles

    w_1(u) = (1+u^2, u),
    w_2(u) = (-4(2u+1), 4(1+(2u+1)^2)),
    w_3(u) = (1+u^2,0),
    w_0(u) = (0,0).

Then w_2(u)=4 C w_1(2u+1), where C is the 90-degree polarization rotation. Thus O_1=L(2,1) O_2 exactly, not merely on sampled points. The Lorentz matrix L(2,1) is

    [[3/2,1,0,1/2], [1/2,1,0,-1/2], [0,0,1,0], [1,1,0,1]].

The exact sample values are

    r       Phi_1(L(2,1),r)   Phi_2(I,r)    Phi_3(I,r)  Phi_0(I,r)
    -1            48             48              2          0
     0            80             80              1          0
     1           368            368              2          0
     2           912            912              5          0

The Gram determinant K_1(0,0) K_1(1,1)-K_1(0,1)^2 is 1, whereas every two-point Gram determinant for wave 3 vanishes. The rank of the polarization span is unchanged by (1), so waves 1 and 3 are provably nonisometric under any diffeomorphism, not just the tested transformations. Minkowski is distinct from all three nonzero curvature profiles. This validates both positive and negative cases algebraically.

The accompanying `evaluate.py` implements the matrix, kernel and graph-ordinate formula using Python Fraction arithmetic. Running it gave exact verification of 20 Lorentz matrices (metric preservation, time orientation, determinant), 400 group multiplication identities, and 100 covariance identities on rational sample arguments. See `results.txt`. These checks supplement, not replace, the proof. No approximation, plotting or black-hole-specific classification assumptions are involved.

## 7. A no-go theorem for uniform continuous locally compact group observables

This section gives a separate result on the *full* metric space, not a contradiction to the direct plane-wave construction or the earlier Borel existence result.

Lemma: If G is sigma-compact, acting continuously on a Polish space Y, every orbit is F_sigma (a countable union of closed sets). Indeed G=union_n K_n with K_n compact; G.y=union_n K_n.y, each image compact and closed in Hausdorff Y. In particular this holds for every locally compact second-countable group. For any continuous complete generalized observable f from a metric parameter space into Y, every isometry class must be F_sigma in that parameter space, since it is the inverse image of one orbit.

We construct a continuous family of flat metrics whose Minkowski isometry class fails this necessary condition. Fix a strictly positive smooth q_0(t) which equals 1 for t>=0 and exp(t) for t<=-1 (interpolate positively). Fix a nonnegative smooth bump chi supported in (-1/4,1/4) with integral 1. For alpha in Cantor space 2^N define

    q_alpha(t)=q_0(t)+sum_{n>=1} alpha_n chi(t+n+1),
    g_alpha=-q_alpha(t)^2 dt^2+dx^2+dy^2+dz^2.

Only finitely many terms affect any compact set, so this is a continuous family in smooth compact-open topology. Every q_alpha is strictly positive. The coordinate change tau=int_0^t q_alpha(s) ds is a diffeomorphism R->(-L_alpha,infinity), where L_alpha=int_{-infinity}^0 q_alpha(s) ds. Consequently g_alpha is flat and is globally isometric to that Minkowski time slab. All have R^3 Cauchy slices, since every inextendible causal curve in the slab has tau-range equal to the slab (coordinate speeds <=1 prevent a finite interior endpoint). All are future causally geodesically complete. If infinitely many alpha_n are 1, L_alpha=infinity and the slab is all Minkowski. Otherwise L_alpha is finite and the past-directed comoving timelike geodesic has finite affine length and no endpoint in the slab. Thus g_alpha is not isometric to complete Minkowski. In particular

    {alpha: g_alpha is isometric to Minkowski} = INF,
    INF = {alpha: infinitely many bits equal 1}.

INF is not F_sigma. Its complement FIN (eventually zero) is countable dense and meager in Cantor space. Every closed subset of INF has empty interior because FIN is dense, hence is nowhere dense. Were INF F_sigma, INF would be meager, making all Cantor space meager in itself, contradicting the Baire category theorem.

Now if a continuous complete generalized observable f to a continuous sigma-compact-group action existed even on this restricted class of metrics, the continuous map alpha -> f(g_alpha) would pull the F_sigma orbit of f(g_{all ones}) back to INF. This is impossible. The same argument applies to any larger domain containing the family, including all smooth metrics on R^4, the flat vacuum metrics, and the class of flat globally hyperbolic future causally complete metrics. It does not establish the same result within the MGHD class: the finite slabs are not maximal Cauchy developments. The theorem is unconditional in the usual classical mathematical setting. The computability implication is for standard admissible representations inducing the specified topology: Type-2 computable functions are continuous. It does not say that every mathematical observable must be continuous, or that Borel classification cannot be recovered. It excludes only universal continuous/effective maps of the stipulated type.

There is also a direct finite-input impossibility for exact isometry decisions: for any finite observation interval, an eventually-zero bit sequence and a sequence with infinitely many 1s can be chosen with identical bits throughout the observed interval. Their smooth metrics agree exactly there but one is Minkowski and the other is past incomplete. No procedure observing only finitely much compact-region data can certify equality in general. This illustrates the continuity theorem; it is not a claim about an algorithm receiving a complete symbolic description of a restricted family.

## 8. Scope and novelty

The known plane-wave isometry criterion and earlier nonclassifiability result are not new. See Holland and Sparling, *Sachs equations and plane waves II*, arXiv:2405.12748, Theorems 7 and 9 (first posted 21 May 2024; retrieved text dated March 2026); and Panagiotopoulos, Sparling and Christodoulou, *Incompleteness Theorems for Observables in General Relativity*, PRL 131, 171402 (2023), Eq. (9) and P6, doi:10.1103/PhysRevLett.131.171402. The present incremental constructions are the polarization Gram kernel with a weighted affine-group graph embedded in SO^+(1,3), the explicit evaluation demonstration, and the obstruction to continuous locally compact-group classification on the full smooth metric domain. A comprehensive priority search has not been done. The graph construction follows simply from the known isometry criterion and a standard group-action coding principle, so its standalone novelty should not be exaggerated. The obstruction is distinct from the original Borel incompleteness theorem and from the earlier Borel orbit-valued existence result. It has a short self-contained proof; independent expert checking remains necessary.

The earlier universal Borel construction is not replaced by this restricted direct evaluator. We have not computed the earlier universal code for Schwarzschild or Kerr, nor shown an effective universal code for arbitrary metrics in a stronger topology or representation. Standard exterior Schwarzschild/Kerr manifolds also have topology R^2 x S^2, outside the original fixed-R^4 parameter space. The new positive result is for the full global four-dimensional vacuum Brinkmann profile family on R^4; it includes the hard non-smooth subfamilies considered by the original authors. The new negative result explains why extension as a universally continuous numerical observable is impossible under the stated input/output assumptions.
