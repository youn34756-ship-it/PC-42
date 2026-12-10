# Direct Lorentz-group classification of the decorated flat MGHD family

Analytic evaluation addendum to Paper 1. This is not the universal Borel encoder evaluated numerically. The universal construction is retained. Here we give a shorter exact evaluation on the full decorated regular-domain family already used for the E_infty lower bound, and executable regression tests on finite-marker examples. The proofs and the claimed novelty still require independent review.

## 1. Fixed configuration and metric input

Use Minkowski coordinates (t,x,y,z) with eta=diag(-1,1,1,1). Let G=SO^+(1,3). Embed PSL(2,R) into G by the action S -> M S M^T on symmetric matrices S=[[t+x,y],[y,t-x]], keeping z fixed. The two Sanov generators M_a=[[1,2],[0,1]], M_b=[[1,0],[2,1]] induce the integer Lorentz matrices a,b printed by classify.py. They generate a closed discrete free group Gamma. In particular the entire infinite background group is fixed independently of the input metric.

Write H^2 for the future unit hyperboloid in z=0. Use rational hyperboloid points

    p(u,v) = ((1+u^2+v^2), 2u, 2v, 0)/(1-u^2-v^2).

Take C0={p(0,0),p(1/100,0),p(0,2/100)} and C1=C0 union {p(1/100,3/100)}. The three core vectors are linearly independent in z=0. All six pairwise hyperbolic distances in C1 are distinct, verified exactly by their cosines cosh d(p,q)=-eta(p,q). Every point is within 0.08 of o=p(0,0). A nonidentity Gamma element moves o by at least arcosh(3/2): its SL(2,Z) representative is not orthogonal, since Gamma is torsion-free and discrete, and its squared Frobenius norm is an integer at least 3. The time coordinate of its action on o is half that norm squared. Thus clusters are separated, and connecting points whose cosh distance is less than 21/20 identifies exactly the individual clusters.

For any bit function alpha:Gamma->{0,1} let P_alpha=union_{gamma in Gamma} gamma C_alpha(gamma). Map its points (p0,p1,p2,0) to northern celestial directions (p1/p0,p2/p0,1/p0). Adjoin the equator C={n3=0}. This produces a compact set A_alpha of null directions and the open regular cone

    D_alpha = { (t,x_vec) : t > max_{n in A_alpha} n dot x_vec }.

The smooth chart and proof that this is a flat maximal vacuum Cauchy development with future causal geodesic completeness are given in Section 4 of the existing Paper1-universal-complexity.md:
https://github.com/youn34756-ship-it/PC-42/blob/research-papers-2026-12-10/papers/Paper1-universal-complexity.md

In the smooth chart (T,x_vec) of that proof the input metric is F_alpha^*eta, where F_alpha is the inverse of the Cauchy time chart. The present construction accepts any smooth coordinate pullback of those metrics, not only the chart used to generate them. All statements about actual evaluation below are on this particular family; arbitrary curved input is not claimed.

## 2. Extracting the configuration without being given alpha

For a flat metric on R^4 known to belong to this family, choose an orthonormal coframe at one point and parallel transport it. Flatness and simple connectedness give a global parallel coframe e^a, closed by torsion-freeness. Integrate the four closed forms to obtain developing coordinates X^a. Equivalently X^a(x)=integral from a fixed basepoint to x of e^a. On the stipulated family this developing map is injective, as follows by comparison with the existing global flat chart, and its image is an affine Lorentz copy of D_alpha. Different choices of coframe or integration constants produce one affine Lorentz transformation of the entire image.

Recover the unique extreme point of the closed cone (its apex) and translate it to the origin. The absence of lineality and uniqueness of that point follow from the equator and a nonempty northern configuration, as in Section 4.3 of the existing proof. Recover the boundary null rays. Choose the time cone containing the interior timelike rays; this determines the future direction. The accumulation rays of the boundary null directions span the equatorial hyperplane V of signature (-,+,+); take its unit spacelike normal n pointing to the side of the isolated rays. For each isolated ray choose any nonzero future null representative k and set

    p = k/eta(k,n)-n.

This is invariant under rescaling k and satisfies p in V, eta(p,p)=-1. It reconstructs the decorated H^2 configuration, up to the initial affine Lorentz coordinate choice. Use the threshold from Section 1 to identify its clusters.

Within each three- or four-point cluster, recover the ordered three-point core by matching its three distinct pair distances to the fixed C0. Since all six distances in C1 are distinct, the matching subset and order are unique. For a cluster j let B_j be the 4x4 matrix whose columns are its three ordered core vectors and n. Let B_ref have the three fixed C0 vectors and standard unit normal as columns. Define F_j=B_j B_ref^(-1). This is Lorentz, because the Gram matrices of its column bases agree. This includes possible orientation reversal from the original developing frame.

Choose one reference cluster j0. For a completely specified exact recipe it may be the nearest core center to a fixed chosen future unit vector in V, breaking any finite tie lexicographically in the developing coordinates; the center is the first core point. Local finiteness and properness of H^2 guarantee a minimum and a finite tie set. No choice of a representative of an isometry class is needed. Define

    A_g = { F_j0^(-1) F_j : cluster j has four points },
    O(g) = (Gamma,A_g).

This is the direct observable. It takes values in the pair of closed subsets of G with left translation acting on each coordinate. In fact A_g is a subset of the fixed closed discrete Gamma, even when the original developing frame reverses orientation. On the original bit-parametrized family the construction can be Borel (for instance take the cluster at o as j0, or choose one by the fixed nearest-center rule). The full metric-to-boundary extraction is an exact geometric recipe; a numerical solver for it on arbitrary coordinate descriptions has not been implemented.

## 3. Why the direct observable is complete

In a developing frame differing from the defining frame by a linear Lorentz transformation Q, the recovered cluster matrix F_j is Q gamma_j, where gamma_j is its original group label. The translation part was already removed by centering at the apex. Thus

    F_j0^(-1) F_j = gamma_j0^(-1) gamma_j.

The coordinate frame cancels exactly. A_g is precisely the left translation of the marked bit subset of Gamma by gamma_j0^(-1). Changing the reference cluster changes A_g by a single left translation in Gamma.

By the decorated configuration rigidity argument of the existing proof, two D_alpha are isometric if and only if their bit patterns are related by a left shift of Gamma. For completeness, any affine isometry of their open flat domains preserves the unique apex and the equatorial accumulation rays; it therefore preserves V and the distinguished normal and induces an H^2 isometry. It takes clusters to clusters, preserving the three ordered independent core vectors. After composing with the unique Gamma element matching one cluster to its image, it fixes those vectors and the normal, and is the identity. Conversely every Gamma shift induces a domain isometry. This proves both directions. Hence

    g is isometric to g' iff there exists lambda in G such that
    O(g') = lambda O(g).

The first coordinate Gamma forces lambda Gamma=Gamma, so lambda belongs to Gamma. There is no false identification even though the target group is the full proper orthochronous Lorentz group. The conclusion holds for all infinite binary patterns, not just the finite examples used in the computation. The observable is an alternative direct evaluation on this hard family, not a new proof of the lower bound itself.

## 4. Exact finite-marker classification

Even the examples with finitely many marked clusters have infinitely many background clusters; we store that infinite background symbolically by Gamma. When A and B are finite nonempty matrix sets, every possible left translation mapping A to B must map one fixed a0 in A to some b in B. Thus the only candidates are b a0^(-1) for b in B. Check exact set equality for every such candidate. If both sets are empty they are equivalent, and if exactly one is empty they are not. This is a finite exact decision on the finite-marker subfamily, not a mere sample-based test.

The executable regression constructs three bit patterns with marked subsets {I,a,b}, {a,a^2,ab}, {I,a,b^-1}. It forms their actual rational hyperbolic cluster coordinates, recovers the Lorentz matrices from the core vertices (shuffling their order), and in the second example deliberately changes the developing frame by an orientation-reversing Lorentz matrix and chooses the reference cluster b. The extracted second set is therefore {b^-1 a,b^-1 a^2,b^-1 ab}. The exact comparison produces lambda=b^-1 a for the first pair; for the first and third it exhausts all three possible matrices and finds no solution. The tests verify the Lorentz identity and determinant exactly, using SymPy rational arithmetic. See results.txt.

The implementation receives the relevant cluster points in developing coordinates, not arbitrary metric samples. The analytic argument in Section 2 specifies how those points are recovered from the full metric. No numerical extraction of the entire boundary of a general metric is claimed. No change is made to the broader existence proof, which applies to general smooth Lorentzian metrics with a Borel (not necessarily continuous) map. These calculations do not yet evaluate that general map for arbitrary curved metrics. The no-continuous-encoding theorem in the previous note does not obstruct the Borel construction here.
