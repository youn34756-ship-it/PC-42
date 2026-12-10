# Supplementary Information

**Complete spacetime classification and the limits of computation**

Jing-Hong Han

This supplement proves the two statements in the Article. We use ordinary global isometry of connected smooth four-dimensional Lorentzian manifolds, with arbitrary underlying topology. The first six sections concern the Borel orbit representation. Section 7 proves a computational lower bound directly for global isometry; it does not use the orbit representation. The argument in Sections 4–6 adapts rooted classification and countable Borel equivalence techniques <sup>1–4</sup>. The explicit effective reduction uses the established geometric connection between vacuum plane waves and the Bernoulli shift <sup>5–6</sup>.

## 1. A common standard Borel space of presentations

Let $\mathcal S$ consist of the following countable graph-atlas presentations. The smooth Whitney embedding theorem <sup>7</sup> represents every manifold in the Article as an embedded submanifold of $\mathbb R^9$. The embedding need not be isometric or have closed image. At each point some projection onto four coordinate axes is nonsingular on the tangent space. By the inverse function theorem and the embedded-submanifold property, there is a product neighbourhood in which the manifold is a single smooth graph over these four coordinates. Shrink the transverse box and then the base box, taking rational endpoints, so the graph lies in the transverse box over the entire base box. Such neighbourhoods cover the manifold. A countable subcover exists; repeat members if a finite cover suffices.

A presentation specifies, for every $i\in\mathbb N$, a choice of four coordinate axes and a bounded rational product box $R_i=B_i\times C_i$ (of dimensions four and five), a smooth graph function $f_i:B_i\to C_i$, and a smooth symmetric Lorentzian metric matrix $g_i$ on $B_i$. The graph parametrization is $x_i(z)=(z,f_i(z))$, in the chosen coordinate order; $\pi_i$ denotes projection onto the chosen base coordinates. Require, for every ordered pair $(i,j)$ and every $z\in B_i$ such that $x_i(z)\in R_j$, that

$$
\begin{aligned}
 \phi_{ji}(z)&=\pi_j x_i(z),\\
 x_j(\phi_{ji}(z))&=x_i(z),\\
 g_i(z)&=(D\phi_{ji}(z))^Tg_j(\phi_{ji}(z))D\phi_{ji}(z).
\end{aligned}
\tag{S1}
$$

Require also that the chart-overlap graph be connected, where an edge means there is a $z$ with $x_i(z)\in R_j$. Both ordered compatibility conditions are imposed. The union $M=\bigcup_i x_i(B_i)$ then satisfies $M\cap R_i=x_i(B_i)$, so it is a smooth embedded submanifold with the indicated chart transitions and their smooth inverses. The metric matrices glue. Connectedness is equivalent to that of the overlap graph because the patches are connected and open in $M$. Conversely every spacetime of the stated class has such a presentation. No condition is placed on its topology except the usual manifold axioms and connectedness.

For each discrete choice of axes and boxes, the smooth graph and metric functions have separable Fréchet spaces of codes under compact-open convergence of all derivatives. Their countable disjoint unions and products are standard Borel. The valid presentations form a Borel subset. Indeed, image containment in $C_i$ is tested by positive minimum distance from its complement on each compact exhaustion member of $B_i$. Nondegeneracy is tested by positive minimum of the absolute determinant on each such compact; the required inertia is then tested at one rational point because $B_i$ is connected. These minima can be tested on countable dense sets. The overlap domains are open, so it suffices to test (S1) at rational points lying in them. Evaluation of smooth functions and derivatives at variable points is Borel in these function-space codes. The overlap graph has an edge precisely when an overlap has a rational witness. Its connectedness is the countable condition that every vertex be reachable from vertex zero by a finite chain. This proves the standard Borel assertion. In particular, we do not take a quotient by topology or make a Borel choice of a preferred manifold representative.

## 2. Proper intrinsic frame geometry on every presentation

For $s=(M,g)$ let $P=\mathrm{Fr}(M)$ be the full frame bundle, with a frame $p=(x,U)$ in a local coordinate chart. Globally, $U:\mathbb R^4\to T_xM$ is a linear isomorphism. The canonical solder and Levi-Civita connection forms have local expressions, for a tangent vector $(v,W)$,

$$
 \theta=U^{-1}v,\qquad
 \omega_g=U^{-1}(W+\Gamma_g(v)U),
 \quad (\Gamma_g(v))^a{}_b=\Gamma^a{}_{\mu b}v^\mu .
$$

Together they identify each tangent space of $P$ with $\mathbb R^4\oplus\mathfrak{gl}(4,\mathbb R)$. Thus $h_g=|\theta|^2+|\omega_g|_F^2$ is a smooth Riemannian metric, preserved by the natural frame lift of every spacetime isometry. Here the two norms are Euclidean and Frobenius. Right multiplication by $J=\operatorname{diag}(-1,1,1,1)$ preserves $h_g$ (the forms transform by $J^{-1}\theta$ and $J^{-1}\omega_gJ$). Path lifting in the connected base and the two components of the fiber show that $P$ has at most two components, interchanged by $J$ if there are two. This argument does not require orientability.

Let $d$ be the length distance of $h_g$ on each component, and infinity between different components. Define

$$
 \rho(p)=\min\{1,\sup\{r>0:\overline B_d(p,r)\text{ compact}\}\},\qquad
 D(p,q)=\inf_{c:p\to q}\int_c\frac{|dc|_{h_g}}{\rho(c)}.
 \tag{S2}
$$

Take $D=\infty$ between components. Local compactness gives $\rho>0$. Ball inclusion proves the 1-Lipschitz property within components: if a closed ball about $p$ of radius $r$ is compact, every closed ball about $q$ of radius less than $r-d(p,q)$ lies in that ball. Taking suprema and interchanging $p,q$ gives the claim. Along paths the variation of $\log\rho$ is bounded by the new length, and $D\ge d$. A $D$-Cauchy sequence has $\rho$ bounded below by some $c>0$ on a tail, which lies in a compact $d$-ball of radius less than $c/2$ about a late term. The two distances have the same local topology since the density $1/\rho$ is continuous and positive. A subsequential limit in that ball is therefore the $D$-limit. Each component is a complete locally compact length space, hence proper by the metric Hopf–Rinow theorem <sup>8</sup>. The construction does not complete the physical Lorentzian spacetime by adding points.

To avoid choosing components or an orientation, define the finite distance

$$
 \widehat D(p,q)=\min\{D(p,q),\,1+D(p,qJ)\}.
 \tag{S3}
$$

Finiteness follows from the component assertion. The two terms represent zero or one application of the isometric involution $J$, with respective costs zero and one. In composing two such moves, the cost of their parity does not exceed the sum of costs. Together with the triangle inequality for $D$ and $J$-invariance, this proves the triangle inequality for $\widehat D$. Symmetry and separation follow immediately. For distances less than one it agrees with $D$, so the topology is unchanged. A closed ball of radius $r$ is the union of the closed componentwise $D$-ball at $p$ of radius $r$ and the one at $pJ$ of radius $r-1$ if $r\ge1$. Both are compact. Consequently $\widehat D$ is proper and complete on the whole frame bundle. Every natural isometry lift preserves $d,\rho,D,\widehat D$ and commutes with $J$.

## 3. Borel distances and complete frame motions on varying atlases

We give the joint regularity argument, since pointwise constructions on each topology would not suffice for the Article. A frame is represented by $(i,z,U)$ with $z\in B_i$ and $U\in\mathrm{GL}(4,\mathbb R)$. A change to chart $j$ is valid exactly when $x_i(z)\in R_j$, and gives coordinates $(j,\phi_{ji}(z),D\phi_{ji}(z)U)$. These operations are Borel. Use dense vertices from all rational $z$ and rational invertible matrices in all charts. Choose compact inner-box exhaustions of the base charts. Let $C_m$ be increasing finite unions of compact chart images using the first $m$ charts, their inner boxes, and bounds on $\|U\|_F$ and $\|U^{-1}\|_F$. Arrange that their interiors exhaust $P$. Membership in $C_m$ is a finite test in the available chart transitions, hence Borel.

To evaluate $d$ as a Borel function, enumerate finite paths with intermediate vertices in the dense list, actual endpoints adjoined, and one chart choice for each consecutive pair. Use the straight segment in the chosen local frame coordinates if it lies in that chart. Validity is Borel: the endpoints must belong to the chart and the determinant must be bounded away from zero on the compact segment. A valid segment's length is a limit of Riemann sums; invalid paths have infinite length. The infimum over this countable list is $d$. To see equality, subdivide any piecewise smooth path into compact chart neighbourhoods and approximate each part by polygonal segments. Perturb the shared vertices into the dense list while remaining in the open overlaps. The continuity of the metric on the compact neighbourhoods controls length errors. If no connecting path exists both infima are infinite.

The compact radius can now be calculated by the Borel formula

$$
 \rho(p)=\min\{1,\sup_m\inf_{z\notin C_m} d(p,z)\}.
 \tag{S4}
$$

The infimum uses dense vertices of the open complement, including the convention $\inf\varnothing=\infty$. A compact closed ball lies in the interior of some exhaustion member; conversely a closed ball of radius smaller than its exit distance lies in that compact set. This proves (S4). Points of other components have infinite distance and do not contribute. Repeat the same countable path argument for $D$ with the continuous positive density $1/\rho$, and use (S3) for $\widehat D$. For each presentation the distances are continuous in their endpoints (use the extended-real topology for $d,D$); $\rho$ is locally Lipschitz in coordinates.

The twenty canonical dual fields of the two forms have the local expressions

$$
 H_i(x,U)=(Ue_i,-\Gamma_g(Ue_i)U),\qquad
 V_{ab}(x,U)=(0,UE_{ab}),
 \tag{S5}
$$

where $E_{ab}$ is an elementary matrix. They are global smooth fields, span the tangent space, and have unit $h_g$-norm. Their rescalings $\rho H_i,\rho V_{ab}$ are locally Lipschitz, with unit $D$-speed. A solution on any bounded time interval remains in a compact $D$-ball. Local ODE continuation thus gives complete flows in both directions.

For completeness, these flows are jointly Borel for a fixed rational time, not just separately defined on each manifold. In each local frame chart enumerate rational coordinate boxes compactly contained in the chart, with larger compactly contained neighbourhoods and fixed smooth cutoffs equal to one on the inner boxes. Multiply the rescaled field by the cutoff and extend by zero to $\mathbb R^{20}$. The extended field is globally Lipschitz for each presentation, and its flow is the pointwise limit of Euler approximations. Each approximation is Borel in the presentation and initial data. Enumerate finite sequences of these boxes and rational partitions of the requested time interval. On each subinterval use the extended flow and require the trajectory to remain in the inner open box. This requirement is Borel because the minimum distance to the complement, taken over a dense set of rational times, must be positive. Change charts at the endpoints using the Borel transition formula. The true finite-time trajectory is compact; a finite subdivision into such boxes and rational times exists by continuity and a Lebesgue-number argument on the compact time interval. By uniqueness, every successful tested sequence reproduces the same true trajectory. Choose the first successful sequence. For negative times reverse the field. This supplies the required joint Borel maps; the ordinary local flow theorem gives continuous dependence on time and root for a fixed metric.

## 4. Rooted records and reconstruction across manifolds

Let $\mathcal W$ be the fixed countable list of finite words in the twenty rescaled flows at rational times and in $J$, including the identity word; $wv$ means $w$ after $v$. For any root $p$, put $p_w=w(p)$. These points are dense in $P$. In fact the unscaled fields span the tangent space, and their local real-time words reach an open neighbourhood by the inverse function theorem. The accessibility orbits are open and partition each connected component, so there is one per component. Each unscaled finite flow segment can be followed by the rescaled field after a finite reparametrization, since $\rho$ is strictly positive on its compact image. Approximate the times by rationals using flow continuity. The reflection reaches the other component if necessary.

Let $Z=[0,1]^{\mathbb N}$ with a fixed summably weighted product distance $d_Z$. Use $\ell(r)=r/(1+r)$, $\ell(\infty)=1$, and $b(r)=1/2+\arctan(r)/\pi$. In a fixed order define the rooted record $T_s(p)$ by all entries

$$
 \ell(\widehat D(p_w,p_v)),\quad \ell(d(p_w,p_v)),\quad
 b\big(g_{x_w}(U_we_i,U_we_j)\big)
 \tag{S6}
$$

for $w,v\in\mathcal W$ and $1\le i,j\le4$. The words and indexing are independent of the topology. Section 3 proves Borel dependence on the presentation and continuity in the root for each presentation.

**Rooted equivalence.** Two records $T_s(p)$ and $T_t(q)$ are equal if and only if there is a global spacetime isometry whose natural lift takes $p$ to $q$.

Naturality proves necessity. For sufficiency, equality of the first distance matrices makes $p_w\mapsto q_w$ a well-defined isometry of dense word orbits, even when words repeat an endpoint. Completeness gives its unique extension to an onto $\widehat D$-isometry $\Psi$ of the frame spaces. The extended $d$ entries imply preservation of $d$ on the whole spaces by continuity, including the identification of connected components. Myers–Steenrod <sup>9</sup> applied componentwise gives smoothness and preservation of $h_g$. Word composition makes $\Psi$ commute with every rational-time flow and with $J$ on the dense orbit; by continuity it commutes everywhere and for every real flow time. Preservation of $d$ and compactness gives preservation of $\rho$. Differentiating at zero flow time and dividing by $\rho$ shows that $\Psi$ preserves all unscaled fields in (S5). The flows of the vertical fields are the right actions $U\mapsto U\exp(tE_{ab})$. Their words generate the connected identity component of $\mathrm{GL}(4,\mathbb R)$ by the inverse function theorem and connectedness, and adjoining $J$ gives the entire group. Thus $\Psi$ is equivariant for the right frame action, and descends to a smooth base diffeomorphism $\phi:M_s\to M_t$; its inverse is obtained from $\Psi^{-1}$. Preservation of the horizontal fields gives $d\phi_x(Ue_i)=\Psi(U)e_i$. This identifies $\Psi$ as the natural frame lift of $\phi$. The Gram entries agree on the dense word orbit and therefore everywhere. Hence $\phi^*g_t=g_s$ and the identity word gives the required root. This proof also recovers the base topology.

Finally, $T_s(v(p))$ is read from $T_s(p)$ by replacing every word index $w$ by $wv$. This re-rooting is a fixed coordinate reindexing on $Z$; the word distance matrix and the record at each word point are available without choosing an ambient realization of the manifold.

## 5. Removing the root by compact families

Fix a countable open-cylinder basis $(U_j)$ of $Z$. Write $f=T_s$ on the proper frame space. In $f^{-1}(U_j)$ consider finite-chain components under steps of $\widehat D$-distance strictly less than one. These components are open and at most countable because each meets the dense list. Form $K_C=\overline{f(C)}$ in $Z$ and retain it if it is contained in the image under $f$ of some bounded closed $\widehat D$-ball. Denote the retained family by $\mathcal A_s$. Isometric inputs have identical families; nonisometric ones have disjoint families because every retained patch consists of realized records and equality of even one realized record implies isometry.

**Nonemptiness.** Fix a root $p$ and let

$$
 Q(z)=\min\{\widehat D(p,w): f(w)=f(z)\}.
$$

The fiber is nonempty and closed; properness gives the minimum. Rooted equivalence identifies the fiber with the orbit under natural lifts of spacetime isometries. Move $z$ to a minimizing $w$ by an isometry, and the image of any $z'$ lies within distance $\widehat D(z,z')$ of $w$. Interchanging $z,z'$ proves that $Q$ is 1-Lipschitz. The compact set

$$
 f\big(\{z:\widehat D(p,z)\le2,\ Q(z)\ge1\}\big)
$$

omits $f(p)$. Choose a cylinder $U_j$ containing $f(p)$ disjoint from it. Induct along any chain starting at $p$, of steps shorter than one within the inverse cylinder. If the preceding point has $Q<1$, move it to within one of $p$ by an isometry; the next point is then moved within two of $p$, with its signature unchanged. If its $Q$ were at least one, that signature would belong to the excluded compact set. Thus every point of this component has $Q<1$. All its records lie in the image of the compact closed unit ball; their closure does also. This yields a retained patch.

**Borel enumeration.** In each input choose the identity frame at the rational midpoint of its first base chart, and use its dense word orbit. In a given inverse cylinder, connect the word vertices satisfying the strict edge condition. Countable finite path tests enumerate the reachable vertices. They are dense in the actual chain component, since any finite chain can be perturbed into dense vertices while preserving the strict open conditions. The patch is the closure of the records of these reachable word vertices. Its open-hit tests are countable existential tests. With $p$ the selected root, retention is exactly the following countable Borel condition:

$$
 \begin{aligned}
 \exists m\ge1\ \forall w\text{ reachable}\ \forall k\ge1\ \exists v:\quad
 &\widehat D(p,p_v)<m,\\[-2pt]
 &d_Z(f(p_w),f(p_v))<2^{-k}.
 \end{aligned}
 \tag{S7}
$$

The closure of the open $m$-ball is compact, and its record image is the closure of the records of dense word vertices in that ball. Every bounded closed ball is contained in a sufficiently large open ball about $p$. These facts prove equivalence with the original retention test. Choose the first retained cylinder–vertex pair as $K_s$; enumerate the whole list, using that first patch in invalid slots. This is a Borel compact-set-valued operation.

**Re-enumeration.** Put $Y=\mathcal K(Z)$, the nonempty compact hyperspace of $Z$. For any $K\in Y$ select a point by successively taking the first closed rational cylinder box of diameter at most $2^{-n}$ meeting the current nonempty compact intersection with $K$. Such boxes cover $Z$ at every scale. Nested compactness gives a unique point, and the choice is Borel by closed-hit tests. For $K\in\mathcal A_s$ that point is realized at a frame. Re-root the record by the reindexing following (S6); apply (S7) to its word data. This recovers exactly $\mathcal A_s$ from any member. Let $e_i(K)$ be the resulting Borel enumeration. On arbitrary input $K$, the same tests are meaningful using normalized distance entries (no inverse at 1 is needed); use the first retained nonempty patch in invalid slots or $K$ if none occurs. No recognition of the set of valid geometric patches is required. Thus the functions $e_i$ are defined on all of $Y$ and enumerate the correct family on every realized patch.

## 6. Encoding by one fixed Lorentz group

Fix a countable open basis $(V_l)$ of $Y$. For each triple $(i,j,l)$ define a Borel involution $\sigma_{ijl}$ as follows. For $K\in V_l$, send it to $L=e_i(K)$ if $L\notin V_l$ and $e_j(L)=K$. For $K\notin V_l$, send it to $L=e_j(K)$ if $L\in V_l$ and $e_i(L)=K$. Otherwise fix $K$. The two moving cases are exact inverses. These maps preserve $\mathcal A_s$ and connect any two distinct members, since reciprocal enumeration indices and a separating basis set exist. Their orbit on $K_s$ is precisely $\mathcal A_s$.

The images $a,b$ in $\mathrm{PSL}(2,\mathbb R)$ of the integer shears

$$
 A=\begin{pmatrix}1&2\\0&1\end{pmatrix},\qquad
 B=\begin{pmatrix}1&0\\2&1\end{pmatrix}
$$

embed into $G$ by acting on symmetric matrices $S=\left(\begin{smallmatrix}t+x&y\\y&t-x\end{smallmatrix}\right)$ via $S\mapsto ASA^T$ or $BSB^T$, leaving the fourth spatial coordinate fixed. The determinant $t^2-x^2-y^2$ is preserved and the action is proper orthochronous. Sanov's theorem <sup>10</sup> gives freeness; integrality and the identification of $\mathrm{PSL}(2,\mathbb R)$ with $\mathrm{SO}^+(1,2)$ give closed discreteness of $\Delta=\langle a,b\rangle$. The subgroup

$$
 \Gamma=\langle c_j=a^jba^{-j}:j\ge0\rangle
$$

is freely generated by the displayed list by reduced normal forms, and is closed discrete. Associate its free generators bijectively with the involutions above. They define a Borel action on $Y$. The exponent-sum homomorphism $\Delta\to\mathbb Z$ with $a\mapsto1,b\mapsto0$ vanishes on $\Gamma$, so all right cosets $\Gamma a^n$ are disjoint. Define

$$
 \mathcal O(s)=(\Gamma,B_s),\qquad
 B_s=\{\gamma a^n:\gamma\in\Gamma,\ n\ge0,\ \gamma^{-1}\cdot K_s\in V_n\}.
 \tag{S8}
$$

The set $B_s$ is closed as a subset of the closed discrete $\Delta$. Each indexed membership test is Borel. The Fell topology on closed subsets has open-hit and compact-avoidance tests <sup>11–12</sup>; the former are countable unions of membership tests, the latter involve finitely many points of $\Delta$. The hyperspace is compact metrizable and left translation is continuous (equivalently, use the one-point compactification and closed sets containing the added point). Therefore $\mathcal O$ is a Borel map into the stated Polish $G$-space.

If $s\cong t$ then $K_t=\lambda\cdot K_s$ for some $\lambda\in\Gamma$, and (S8) gives $B_t=\lambda B_s$, $\lambda\Gamma=\Gamma$. Conversely a simultaneous translation of the two pairs forces $\lambda\Gamma=\Gamma$, hence $\lambda\in\Gamma$. Comparing membership at $a^n$ gives $K_t\in V_n$ if and only if $\lambda\cdot K_s\in V_n$. The separating basis implies $K_t=\lambda\cdot K_s$. The families share a realized record, so Section 4 gives $s\cong t$. This proves the Article's first theorem. The argument also works by embedding $\Gamma$ in the proper orthochronous Poincaré group at zero translation. If the input includes a specified time orientation and only time-orientation-preserving isometries are admitted, append to the record a continuous signed timelike norm: zero for a nontimelike first frame vector, positive $\sqrt{-g(Ue_1,Ue_1)}$ for a future timelike vector, negative for a past timelike vector. Normalize as in (S6). A compatible collection of smooth future timelike vector fields supplies a Borel presentation of the time orientation. Continuity at the null cone and the rooted reconstruction show that the marked record preserves the chosen cone. A specified spacetime orientation can similarly be recorded by the sign of each full frame. The unmarked theorem needs neither marking.

For the direct comparison stated in the Article, fix $p$ in the source frame bundle and any compact exhaustion $(C_m)$ in the target frame bundle. Then

$$
 s\cong t\quad\Longleftrightarrow\quad
 \exists m:\ \min_{q\in C_m}d_Z(T_s(p),T_t(q))=0.
 \tag{S9}
$$

Continuity in $q$ and compactness ensure the minimum is attained, and the rooted equivalence proves both directions. This is an exact mathematical criterion, not a claim of finite computability.

## 7. A method-independent computational obstruction

We use effective compact-uniform names for the metric and its derivatives through at least order two, including effective moduli; the construction below in fact supplies arbitrary finite derivative orders. See refs. <sup>13–14</sup> for the input and Turing-degree conventions. In the reduction, all outputs have the promised signature, analyticity, Ricci flatness and geodesic completeness. Their underlying manifold is fixed. The ordinary algorithm is not required to recognize the validity of these promises.

### 7.1 Uniformly computable bit sequences

For a machine $e$ and integer $n\ge1$, let $r_e(n)$ be the greatest $k\le n$ such that all inputs $0,\ldots,k-1$ are observed to halt within $n$ steps. Set $r_e(0)=0$ and $b_e(n)=1$ iff $r_e(n)>r_e(n-1)$. Each value is computable uniformly in $e,n$. The sequence $r_e(n)$ is nondecreasing. It is unbounded exactly when $e$ is total; otherwise the least nonhalting input bounds it. Consequently infinitely many $b_e(n)$ equal one exactly when $e\in\mathrm{TOT}$.

Fix the computable two-sided reference sequence $s$ that is zero on negative indices and concatenates all nonempty finite binary words on nonnegative indices, in increasing length and then lexicographic order. Every finite binary word $w$ of length $L$ has a designated occurrence at

$$
 P(w)=\sum_{l=1}^{L-1}l2^l+L[w]_2,
$$

where $[w]_2$ is its binary value. To generate $s_e$, start with shift $k_0=0$ and set $s_e(0)=s(0)$. At stage $n\ge1$, the frozen block on $[-n+1,n-1]$ agrees with the translate by $k_{n-1}$. If $b_e(n)=0$, keep $k_n=k_{n-1}$. If $b_e(n)=1$, construct the word $w$ of length $2n+1$ with that central block, leftmost bit one and rightmost bit zero; set $k_n=P(w)+n$. In either case freeze $s_e(-n)=s(-n+k_n)$ and $s_e(n)=s(n+k_n)$. This leaves the earlier block unchanged. A query at index $j$ requires only stages through $|j|$, proving uniform computability.

If $e$ is not total, the shifts eventually stabilize, so every frozen and future bit comes from the final translate of $s$. If $e$ is total, infinitely many distinct negative indices have bit one. No integer translate of $s$ has this property. We have the exact relation

$$
 e\notin\mathrm{TOT}\quad\Longleftrightarrow\quad
 \exists k\in\mathbb Z\ \forall j\in\mathbb Z:\ s_e(j)=s(j+k).
 \tag{S10}
$$

The affirmative condition on the left is $\Sigma^0_2$-complete. Indeed, a predicate $\exists i\forall n\ R(e,i,n)$ with decidable $R$ reduces to the failure of totality of a machine that on input $i$ searches for a counterexample to $R$ and halts if found. The usual equivalence of totality and the second Turing jump follows.

### 7.2 Analytic, nonflat, geodesically complete vacuum metrics

For any two-sided bit sequence $t$ define

$$
 \begin{aligned}
 S_t(u)&=\sum_{j\in\mathbb Z}t(j)\operatorname{sinc}^2(u-j),\\
 p_t(u)&=1+\varepsilon\sin^2(\pi u)\left[2+\sin(2\pi u)+S_t(u)\right],\quad\varepsilon=1/10,\\
 g_t&=2\,du\,dv+dx^2+dy^2+p_t(u)(x^2-y^2)du^2.
 \end{aligned}
 \tag{S11}
$$

Here $\operatorname{sinc}(z)=\sin(\pi z)/(\pi z)$ with its removable value one at zero. On a complex box with $|\operatorname{Re}u|,|\operatorname{Im}u|\le R$, terms for $|j|>R+1$ obey $|\operatorname{sinc}^2(u-j)|\le C_R/(|j|-R)^2$ for an effective constant $C_R$, since $\sin(\pi(u-j))=(-1)^j\sin(\pi u)$. The summable tail is effective independently of the bits. Locally uniform holomorphic convergence gives entire profiles. Cauchy bounds on a larger box give effective convergence of derivatives of any specified order. Finite terms are effectively evaluated by the removable power series near zero. This gives the claimed uniform effective names and compact continuity moduli. On the real line $S_t\ge0$, so $p_t\ge1$ with equality precisely at integer points. It is also bounded on the real line: bound the nearest-integer summand by one, and bound all others by the summable inverse squared distances to the integers. At any integer $m$, $S_t(m)=t(m)$ and $S_t'(m)=0$. Taylor expansion gives

$$
 p_t(m)=1,\quad p_t''(m)=2\varepsilon\pi^2(2+t(m)),\quad
 p_t'''(m)=12\varepsilon\pi^3.
 \tag{S12}
$$

Thus the second derivative reads the bit, and the fixed third derivative distinguishes reversal. Translation of bits gives translation of profiles by reindexing the absolutely convergent sum.

For (S11) the $(u,v)$ metric block has determinant $-1$, so the signature is Lorentzian. With $H=p_t(u)(x^2-y^2)$, the Brinkmann curvature formula gives $R_{uiuj}=-H_{,ij}/2$ (using the indicated sign convention), with transverse $i,j\in\{x,y\}$, and $R_{uu}=-(H_{,xx}+H_{,yy})/2=0$. Other Ricci components vanish. The nonzero independent components are $R_{uxux}=-p_t$ and $R_{uyuy}=p_t$. In particular the Riemann tensor is nonzero everywhere, although scalar curvature invariants do not distinguish these plane waves. The null coordinate satisfies $\ddot u=0$. With $\dot u$ constant the transverse coordinates solve linear second-order equations with continuous coefficients on the whole real line. Solutions exist through every finite affine time, and the remaining $v$ equation has continuous forcing built from them and their derivatives and can be integrated on every such interval. If $\dot u=0$ the equations are affine. Hence the metric is geodesically complete in both directions, with no removed points. These geometric properties are consistent with established plane-wave results <sup>6,15–16</sup>; our profiles are not assumed globally hyperbolic or maximal Cauchy developments.

### 7.3 Exact global isometry criterion

For any two profiles $p,q$ from (S11), the common kernel of the curvature endomorphisms at each point is the parallel null line spanned by $\partial_v$: the nondegenerate transverse curvature matrix forces the $u$ and transverse components of a common-kernel vector to vanish. The vector $\partial_v$ itself is parallel. An isometry to the target metric must map it to $c\partial_V$; parallelness on the connected target forces the nonzero scalar $c$ to be constant. Dualizing with the metric gives $dU=a\,du$ with $a=1/c$, hence $U=au+b$. The induced map of the screen space $\ker du/\langle\partial_v\rangle$ is Euclidean orthogonal. For any vector $l$ with $du(l)=1$, the form on that screen given by $R(l,\cdot,l,\cdot)$ is represented by $\operatorname{diag}(-p(u),p(u))$; changing $l$ by a vector in $\ker du$ does not affect it. By curvature invariance and $dU=a\,du$, the screen eigenvalue sets must agree:

$$
 \{-p(u),p(u)\}=\{-a^2q(au+b),a^2q(au+b)\}.
$$

Both profiles are positive, giving $p(u)=a^2q(au+b)$. Conversely that identity is sufficient: the global map $(u,v,x,y)\mapsto(au+b,v/a,x,y)$ pulls the target metric back to the source. Both profiles attain minimum one, hence $a^2=1$. Their minimum sets are $\mathbb Z$, hence $b\in\mathbb Z$. Taking third derivatives at zero and using (S12) gives the fixed nonzero marker on the left and $a^5$ times it on the right; thus $a=1$. Taking second derivatives at every integer then gives precisely matching shifted bits. The converse follows by reindexing (S11). We have proved the full global criterion

$$
 g_t\cong g_{t'}\quad\Longleftrightarrow\quad
 \exists k\in\mathbb Z\ \forall j\in\mathbb Z:\ t(j)=t'(j+k).
 \tag{S13}
$$

Apply this criterion to the single reference sequence $s$ and to $s_e$. Equations (S10) and (S13) give $g_{s_e}\cong g_s$ iff $e\notin\mathrm{TOT}$. All outputs are uniformly effective; the trivial graph embedding of $\mathbb R^4$ into $\mathbb R^9$ with fixed rational boxes supplies the corresponding computable presentations in Section 1. A universally terminating exact isometry decider on these presentations would compute totality by reversing its answer, independently of any construction in Sections 2–6. This proves the second theorem and the $\mathbf 0''$ lower bound. It asserts neither an exact degree for arbitrary topology nor a computation of the infinite orbit label. No lower bound for every possible restricted symbolic input language follows. Earlier effective-index proofs for the fixed complete class and simpler halting reductions are retained in the research archive, but are not needed as additional cases of the main theorem.

## 8. Verification and scope

The analytic arguments establish the claimed equivalences. The accompanying historical finite symbolic checks test frame covariance, Ricci-flatness, curvature, geodesic equations and the finite binary/derivative markers; they do not test the infinite property in (S10), decide the general isometry relation, or construct an oracle. The proof uses standard smooth manifold axioms; singular spaces, disconnected unions and manifolds with boundary are outside the stated theorem. The positive result concerns classical metric geometry and generalized Borel observables, not a finite set of physical measurements or an operator construction. The negative result concerns effective input and exact global equivalence. No inference about the computability of arbitrary Einstein initial-value evolution is made. This supplement is an analytic working proof, not an independently refereed or Lean-certified result.

## References

1. Gao, S. & Kechris, A. S. *On the Classification of Polish Metric Spaces Up to Isometry*. Mem. Am. Math. Soc. **161**, no. 766 (2003).
2. Hallbäck, A., Malicki, M. & Tsankov, T. Continuous logic and Borel equivalence relations. *J. Symbolic Logic* **88**, 1725--1752 (2023).
3. Malicki, M. Isomorphism of locally compact Polish metric structures. *J. Symbolic Logic* **89**, 646--664 (2024).
4. Kechris, A. S. *The Theory of Countable Borel Equivalence Relations* (Cambridge Univ. Press, 2024).
5. Panagiotopoulos, A., Sparling, G. & Christodoulou, M. Incompleteness theorems for observables in general relativity. *Phys. Rev. Lett.* **131**, 171402 (2023).
6. Holland, J. & Sparling, G. Sachs equations and plane waves II: isometries and conformal isometries. Preprint at <https://arxiv.org/abs/2405.12748> (2024).
7. Lee, J. M. *Introduction to Smooth Manifolds*, 2nd ed. (Springer, New York, 2013).
8. Burago, D., Burago, Y. & Ivanov, S. *A Course in Metric Geometry* (American Mathematical Society, Providence, 2001).
9. Lee, J. M. *Introduction to Riemannian Manifolds*, 2nd ed. (Springer, Cham, 2018).
10. Sanov, I. N. A property of a representation of a free group. *Dokl. Akad. Nauk SSSR* **57**, 657--659 (1947).
11. Fell, J. M. G. A Hausdorff topology for the closed subsets of a locally compact non-Hausdorff space. *Proc. Am. Math. Soc.* **13**, 472--476 (1962).
12. Kechris, A. S. *Classical Descriptive Set Theory* (Springer, 1995).
13. Weihrauch, K. *Computable Analysis: An Introduction* (Springer, 2000).
14. Soare, R. I. *Turing Computability: Theory and Applications* (Springer, 2016).
15. Cahen, M. & Wallach, N. Lorentzian symmetric spaces. *Bull. Am. Math. Soc.* **76**, 585--591 (1970).
16. Candela, A. M., Flores, J. L. & Sánchez, M. On general plane fronted waves. Geodesics. *Gen. Relativ. Gravit.* **35**, 631--649 (2003).
