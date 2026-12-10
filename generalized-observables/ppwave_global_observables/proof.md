# Direct global Lorentz-orbit observables for transversely inhomogeneous vacuum pp-waves

Research addendum to the generalized complete observables project. Analytic proof and exact symbolic examples. Not independently refereed, Lean-verified, or priority-certified. This is a direct evaluator for a specified infinite-dimensional family, not the evaluation of the earlier universal Borel code on all smooth metrics.

## 1. Domain and result

Consider the global metric on R^4

    g_H = 2 du dv + dx^2 + dy^2 + H(u,x,y) du^2,
    H_xx + H_yy = 0.

Every such smooth H gives an exact Ricci-flat metric. Write z=x+i y. For each u, H is the real part of an entire holomorphic function F(u,z), unique up to an imaginary constant, which can be selected smoothly in u by fixing the imaginary part at z=0. The holomorphic derivatives can be computed directly from H:

    F^(j) = partial_x^j H - i partial_y partial_x^(j-1) H,  j>=1.

Fix an integer m>=2. Assume that for every u, F^(m)(u,.) has exactly one zero d(u) in C and that this zero is simple, i.e. F^(m+1)(u,d(u)) != 0. The integer m is fixed for the family; the result does not assume that an arbitrary pp-wave has such a zero. The root d is smooth by the real implicit function theorem (the Jacobian of a holomorphic function with nonzero derivative is invertible). This hypothesis includes every harmonic polynomial of any fixed degree n=m+1>=3 with arbitrary smooth coefficients in u and nowhere-zero leading coefficient, and many nonpolynomial entire waveforms.

**Theorem.** For this family there is a Borel generalized complete observable for global, unoriented isometry into a fixed Polish space with continuous SO^+(1,3) action. Each finite component is given directly by derivatives of H, the unique curvature-derivative center, its acceleration, and finitely many roots of a unit complex number. No abstract Borel reduction or comparison of candidate spacetime isometries is needed to define those components. The construction also has a geometric interpretation in arbitrary coordinates for a metric known to admit one of the stipulated global Brinkmann charts.

## 2. All global isometries of the nonflat global harmonic Brinkmann metrics

For the above metric, k=partial_v is parallel and its dual one-form is du. The only possibly nonzero independent curvature components are R_{uiuj}=-H_{ij}/2 (i,j=x,y), with the Riemann sign convention used here. The screen quotient k^perp/Rk has Euclidean metric and the classes of partial_x, partial_y are parallel. Since the Hessian is symmetric trace-free, at any point where it is nonzero it is invertible. At that point curvature nullity is exactly Rk: contraction with R forces the u and both transverse components of a nullity vector to vanish. A parallel vector belongs to this nullity by the curvature identity. Uniqueness of parallel transport on connected R^4 shows that the space of parallel vector fields is exactly the constant multiples of k. The simple-zero hypothesis implies nonflatness (a flat profile has all derivatives of order >=2 zero everywhere).

Let phi be an arbitrary global isometry from g_1 to g_2, and denote target coordinates by U,V,X, with transverse X in R^2. The preceding uniqueness of parallel one-forms gives phi^*dU=a du with a nonzero real constant. Hence U=au+b and phi_*k=(1/a)partial_V. Thus X does not depend on v and V=v/a+f(u,x). The transverse differential of X at fixed u is orthogonal from comparison of the spatial metric. A smooth Euclidean local isometry preserves the flat connection, so its second transverse derivatives vanish. Consequently X=Q(u)x+p(u) with Q(u) orthogonal and p(u) real two-dimensional. These functions are smooth. The du dx terms of phi^*g_2 give

    a grad_x f + Q^T Q' x + Q^T p' = 0.

The Hessian of f is symmetric, whereas Q^T Q' is skew-symmetric. Thus Q'=0 and

    V = v/a - (Q^T p') dot x / a + f_0(u).

Comparison of du^2 now yields the necessary identity

    H_1(u,x) = a^2 H_2(au+b,Qx+p(u))
                 - 2 p''(u) dot Qx + |p'(u)|^2 + 2a f_0'(u).     (1)

Conversely these coordinate formulas define a global diffeomorphism on R^4 (a!=0, Q invertible, triangular structure), and direct pullback shows that (1) is sufficient for isometry. This proves a global criterion without presupposing that an isometry preserves the Brinkmann gauge. No geodesic completeness assumption is used or inferred.

## 3. Canonical transverse center eliminates arbitrary functions in the gauge

For a rotation Q, its complex representation is Qz=wz with |w|=1; for a reflection it is Qz=w conjugate(z). A pullback of a real part of a holomorphic function by a reflection is the real part of the conjugate holomorphic expression, with conjugated coefficients. Differentiating (1) in the holomorphic sense m>=2 times eliminates the affine inertial terms. The zero set of the resulting derivative is mapped by the Euclidean map X=Qx+p to the zero set of the target derivative. Thus the unique center transforms covariantly under every isometry in (1). This also shows the simple-zero condition is invariant between global Brinkmann profiles.

Define the centered real profile

    Hhat(u,z) = H(u,z+d(u)) - H(u,d(u)) - 2 Re(conj(d''(u)) z).    (2)

It is globally isometric to the original: in (1) set a=1, b=0, Q=I, p=d and choose f_0'=-(H(u,d)+|d'|^2)/2, integrating on R. All coordinates are defined globally. The new profile vanishes at z=0 and its m-th holomorphic derivative has its unique simple zero there. In a comparison of two such centered profiles, covariance of the center forces p(u)=0 for every u. The zero value at z=0 then forces f_0'=0. Hence the exact global equivalence is

    g_H1 isometric to g_H2
    iff Hhat_1(u,z)=a^2 Hhat_2(au+b,Qz) for all u,z,
        for some a!=0,b real,Q in O(2).                         (3)

There is no residual time-dependent translation, acceleration, or time-dependent spatial rotation. This is an if-and-only-if criterion, including the entire time domain, not just a local curvature classification.

For a polynomial F=sum_{j=0}^n A_j(u) z^j, n>=3, A_n!=0, choose m=n-1. Differentiation gives d=-A_{n-1}/(n A_n). Formula (2) is then finite algebra plus two u derivatives. For a general entire profile satisfying the hypothesis the root derivatives follow by implicit differentiation of W(u,d(u))=0, W=F^(m):

    d'=-W_u/W_z,
    d''=-(W_uu+2W_uz d'+W_zz(d')^2)/W_z.

No integration of an unknown spacetime isometry is required to compute these quantities in a global profile chart.

### Geometric meaning without an initially supplied centered chart

A metric promised to belong to the global family admits the following intrinsic description. Choose a nonzero parallel null one-form, thus an affine parameter u (up to a nonzero scale and shift). Its null flow quotient on a fixed wavefront is the complete Euclidean transverse plane, by the global chart assumption. Choose one parallel orthonormal screen basis, fixing the transverse orientation up to one constant element of O(2). For any vector N with du(N)=1, the transverse tidal form R(N,E_i,N,E_j) is independent of the remaining components of N, since the curvature has only the stated type. Its Euclidean wavefront derivatives determine the holomorphic derivatives of order >=2:

    F^(j) = -2 (partial_x^(j-2) R_{uxux}
                 - i partial_x^(j-2) R_{uxuy}), j>=2.

The derivatives on the right are those of the screen tidal form on the Euclidean quotient in the parallel basis. Thus the zero of F^(m) is determined by curvature, not by a coordinate origin. For m=2 it is the zero of the tidal Hessian; for m>2 it is a zero of a specified transverse derivative. Take any smooth lift c(u) of the distinguished centers to spacetime. The transverse projection of its acceleration is

    A_perp = projection_screen(nabla_{c'} c') = d'' - (1/2) grad H(u,d).

It is independent of the chosen v lift. In particular the first holomorphic derivative of the centered profile is

    Fhat'(u,0) = -2 (A_perp,x - i A_perp,y).

All centered higher derivatives are directly the original curvature derivatives at the distinguished center. Together with Hhat(u,0)=0 these data reconstruct Hhat by its entire Taylor series. This is a geometric evaluation prescription, not an implemented general-coordinate solver. The code tests exact profile charts and their nontrivial coordinate changes.

## 4. Finite-valued phase normalization and Lorentz orbit label

Use the notation C_j(u)=Fhat^(j)(u,0)/j!, j>=1, so Hhat(u,z)=Re sum_{j>=1} C_j(u) z^j. C_{m+1}(u) is nonzero everywhere. In particular the centered linear coefficient C_1 contains the acceleration information; omitting it would in general destroy completeness. Define k=m+1.

Let h=(a,b), a!=0, be the real affine group with multiplication (a,b)(c,d)=(ac,b+ad). The following faithful embedding of that group into G=SO^+(1,3), in coordinates (T,X,Y,Z) with eta=diag(-1,1,1,1), was used in the earlier plane-wave addendum:

    L(a,b) = 1/|a| *
      [ (a^2+b^2+1)/2   ab   0   (a^2-b^2-1)/2 ]
      [ b                a   0   -b              ]
      [ 0                0   a    0              ]
      [ (a^2+b^2-1)/2   ab   0   (a^2-b^2+1)/2 ] .

For example the standard spin action on the Hermitian matrix [[T+Z,X-iY],[X+iY,T-Z]] by [[a,b],[0,1]] and its transpose, divided by |a|, preserves the determinant and positive definite cone. The spin matrix can be multiplied by i for a<0 and divided by sqrt(|a|) to have determinant 1. Hence L is proper orthochronous, with the displayed affine group law. Its image P is closed: the nonzero functional T'-Z'=(T-Z)/|a| recovers the positive inverse absolute value of a, and the Y and X rows recover the sign of a and b/|a|. If L(a_n,b_n) tends to an invertible Lorentz matrix, these recover a_n,b_n tending to a valid affine pair. This action is on the labels, not an assumption of a global physical Lorentz isometry of the curved metric.

For each N, fix a finite list of (j,r) in N_{>=1} x Q, containing (k,0), increasing with N and exhausting all such pairs. At the Lorentz matrix L(a,b), calculate the vector

    c(j,r) = a^2 C_j(b+a r).

Choose every root w on the unit circle satisfying

    w^k C_k(b) = |C_k(b)|.

There are exactly k possibilities. Let P_N(H;a,b) be the finite set of vectors whose coordinates are w^j c(j,r), together with their coordinatewise complex conjugates, for every such root. These are precisely the orbit vectors under O(2) whose top anchor entry at (k,0) is positive real. Reflections produce the conjugates and leave the real normalized anchor unchanged. This construction avoids an arbitrary choice of phase branch. Each finite vector requires finitely many coefficient evaluations, and each fiber has at most 2k elements.

Define

    B_N(H) = { (L(a,b),v): a!=0, b real, v in P_N(H;a,b) },
    O_m(H) = ( B_N(H) )_{N>=1}.

The target is the countable product of Fell hyperspaces of G x C^{|list_N|}. Each underlying space is locally compact second countable; its Fell hyperspace of all closed subsets including empty is compact metrizable. The G action is left multiplication on the matrix coordinate, leaving the complex vector unchanged, and is continuous. Each graph B_N is closed: if its sequence of entries converges, the matrix limit lies in the closed subgroup P, the affine parameters converge, and one may take a subsequence of the phases and of the two orientation choices using compactness. Smoothness and nonvanishing of the anchor ensure the limit is still a normalized vector. The projection onto G is exactly P.

### Borel property

Use the smooth compact-open profile parameter topology and the trace Borel structure on the stipulated domain. All derivative evaluations are jointly continuous. For a valid input and fixed u, recover the unique root d by taking the first integer compact square on which min |W|=0, and using a convergent sequence of approximate rational-grid minimizers there. Uniqueness and compactness force convergence; the finite-grid choices, compact infima and limits are Borel (one can use defaults on invalid inputs). This is also jointly Borel in u. The displayed implicit formulas for d',d'' and evaluation of derivatives then give jointly Borel C_j. For nonzero C_k the finite phase roots can be enumerated by a Borel argument branch, or locally by continuous branches. At fixed profile the coefficients are continuous in u and the set of phase-normalized finite vectors varies continuously as a finite set in the Hausdorff topology. Therefore a graph hits an open subset iff a rational affine pair a!=0,b has some normalized vector in the open subset. This makes all hit-open tests Borel. Compact-hit tests follow by intersecting countably many hit-open tests for shrinking neighborhoods of the compact set, using compactness and closedness. Thus the Fell map and its countable product are Borel. This proof does not assert the promised domain is an effectively recognizable set of raw metrics or select an arbitrary global Brinkmann chart by a Borel procedure.

### Exact two-way classification

Suppose (3) holds with affine map h0=(a0,b0) and orthogonal Q0. For each h=(a,b), the coefficient vector of profile 1 at h is that of profile 2 at h0 h transformed by the fixed Q0, because a^2 a0^2=(a0 a)^2. The normalization procedure takes the entire O(2)-orbit subject to the positive anchor, hence P_N(H1;h)=P_N(H2;h0 h). This gives O_m(H2)=L(h0) O_m(H1).

Conversely, suppose O_m(H2)=Lambda O_m(H1) for some Lambda in G. Projection of even one graph onto G forces Lambda P=P and hence Lambda=L(h0) in P. At the identity affine parameter for profile 1 and h0 for profile 2 the normalized finite fibers are equal for every N. Equality implies the two finite unnormalized coefficient vectors are in the same O(2) orbit. For each N the set of Q satisfying the corresponding finite identities is closed in compact O(2), nonempty, and nested as N increases. Hence a single Q satisfies every identity. Rational time offsets are dense, so continuity gives the coefficient identities for all real times. Entire analyticity in z and the zero constant term give (3) for the whole profile. Section 3 now yields a global isometry. This proves both directions of

    g_H1 isometric to g_H2 iff O_m(H2) = Lambda O_m(H1)
                             for some Lambda in SO^+(1,3).

For polynomial profiles of different degrees >=3, (1) preserves the highest degree (the linear inertial term cannot alter it), so those classes are disjoint. One may combine all the polynomial degrees using a discrete degree tag with trivial G action and the same rule with k=n. No claim that the entire set of arbitrary harmonic pp-waves meets a simple-zero hypothesis is made.

## 5. Actual exact examples and checks

Run `python check.py` (requires SymPy); the generated exact results are in `results.txt`.

1. Take F=(1+u^2)z^3+(2+u+i)z. Transform coordinates by U=-2u+3, Z=i z+p(u) with p=u^2+i(u+1), and V=v/(-2)-Re(conj(p') i z)/(-2)+u^2/3. The raw transformed polynomial includes quadratic and linear terms. The evaluator recovers the moving center d=i u^2-u-1 directly from its coefficients. The centered profile is exactly 4 F(-2u+3,i z). The script verifies all sixteen entries of the metric pullback, both transverse Laplacians, the coefficient identity and three complete finite normalized fibers with all six phase/orientation choices. Since the full centered identity holds symbolically at every u,z, all infinitely many graph components are related by L(-2,3), not only the three sampled fibers. Its exact matrix is printed in the results.
2. F=z^3 and F=z^3+z are nonisometric: the transverse Hessians coincide as functions of u,z, but in the centered profiles one has identically zero C_1 and the other has nonzero C_1. This property is invariant under (3). Thus simply using transverse tidal matrices in one chosen profile chart and ignoring center acceleration would lose necessary global isometry information. This is not a claim that all covariant curvature derivatives coincide.
3. Take F=(1+u^2)((z-2) exp(z)+2)+(u+i)z. Here F''=(1+u^2) z exp(z), with unique simple zero at z=0 for every real u. It is an exact, non-polynomial harmonic vacuum profile. The script verifies its full centered-profile identity under U=3u-1, Z=-z+(u^2+u) and the corresponding compensating V change. The exact Lorentz witness is L(3,-1). The script also tests 4 matrices and 16 group products by exact symbolic arithmetic.

The exact symbolic checks complement the general proof; they do not prove it by sampling. Examples need not be geodesically complete or globally hyperbolic, and those additional constraints are not asserted. The wavefront coordinate systems are global on R^4, as stipulated.

## 6. Relation to the existing literature and the universal construction

Milson, McNutt and Coley, *Invariant classification of vacuum pp-waves*, J. Math. Phys. 54, 022502 (2013), arXiv:1209.5081, already give a Cartan--Karlhede classification of vacuum pp-waves. The general geometry and coordinate gauge freedom are standard; see also the review *Exact parallel waves in general relativity*, Gen. Relativ. Gravit. (2023), DOI 10.1007/s10714-023-03083-x. These references are not claims that the present specific centered, globally complete Lorentz-orbit encoding is novel. Prior normal forms and related global results still require systematic comparison. The present addendum proves and evaluates the particular curvature-center plus acceleration construction above. The comparison with the 2013 work was based on its public abstract, not a complete review of all of its cases.

The universal mathematical existence/construction in `Paper1_explicit_Borel_observable.md` has a different scope (all smooth Lorentzian metrics on the fixed R^4); this explicit evaluator is a separate, simpler representative of the generalized observable notion for the promised class. It is not the computation of all universal patch-code components on these examples. No general numerical decision procedure is claimed. No independent peer review, full priority search, or Lean verification has been completed, and no GitHub modification was made in this turn.
