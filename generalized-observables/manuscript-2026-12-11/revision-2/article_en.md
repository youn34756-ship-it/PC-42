# Complete spacetime classification and the limits of computation

Jing-Hong Han$^{*}$

$^{*}$Affiliation and correspondence details to be confirmed.

**General relativity identifies a gravitational field with spacetime geometry rather than with its coordinate components. A longstanding aim is to find a coordinate-independent description that distinguishes all inequivalent geometries <sup>1–3</sup>. Recent incompleteness theorems exclude ordinary complete Borel observables on sufficiently rich spacetime families <sup>4</sup>. Here we show that complete classification can nevertheless be recovered for smooth four-dimensional Lorentzian spacetimes of arbitrary topology. A single Borel construction assigns each spacetime a pair of closed sets of Lorentz transformations; two spacetimes are globally isometric precisely when their descriptions belong to the same Lorentz-group orbit. We then prove an independent obstruction: no ordinary algorithm can always determine whether two effectively described spacetimes are isometric, irrespective of the classification method it uses. Even analytic, everywhere nonflat and geodesically complete vacuum spacetimes can encode the problem of deciding whether a Turing machine halts on every input. The obstruction is therefore not a limitation of our choice of group, nor a consequence of singularities or missing spacetime boundaries. These results distinguish the existence of a complete geometric description from the possibility of deciding geometric equivalence by computation.**

## The problem of identifying a spacetime

The freedom to change coordinates is fundamental to general relativity. It is also a source of difficulty: two apparently different metric tensors can represent the same gravitational field. Conversely, agreement of local geometric quantities does not necessarily imply global equivalence. An adequate classification must distinguish genuine differences in geometry, including differences in topology and global extension, from changes in the language used to describe that geometry. This is the purpose that motivates the search for complete gravitational observables dating back to Bergmann's work in the 1950s.

Several complementary approaches have shaped this search. Relational observables express physical predictions through correlations between dynamical variables <sup>5–6</sup>. Obstructions to local gravitational observables and constructions of gauge-invariant generalized local observables clarify the roles of locality and of restrictions on the space of metrics <sup>7–8</sup>. The prospect of non-integrable gravitational dynamics has also motivated observables beyond the differentiable setting <sup>9</sup>. In 2023, Panagiotopoulos, Sparling and Christodoulou <sup>4</sup> identified a different obstruction, one that concerns the very possibility of complete Borel classification by equality of observable values. On sufficiently rich families, including vacuum families, such a classification is impossible.

Yet physical equivalence need not be represented by equality of a particular set of numbers. In special relativity, for instance, quantities can transform with a change of frame without losing their physical meaning. What matters is whether the descriptions determine the same physical object. In their discussion of generalized observables, Panagiotopoulos and colleagues proposed allowing a group action on the values of an observable <sup>4</sup>. Could such a relaxation restore the complete classification originally sought in gravitational theory, without changing which spacetimes are physically equivalent?

We answer this question affirmatively for global Lorentzian geometry. The result is not a selection of a preferred coordinate system, nor a classification restricted to a catalogue of exact solutions. Instead, all admissible spacetimes are described by objects in one fixed space, compared under one fixed group. The recovery of completeness makes a second, logically distinct question unavoidable: if the classification exists, can a computer always carry it out? We show that the answer to this question is negative, even if the computer is allowed to abandon our construction entirely.

## Restoring completeness

We consider nonempty connected, Hausdorff, second-countable smooth four-manifolds without boundary, equipped with smooth Lorentzian metrics of signature $(-,+,+,+)$. The underlying manifolds need not be the same. Write $s=(M,g)$ and $t=(M',g')$, and write $s\cong t$ when there is a smooth diffeomorphism $\phi:M\to M'$ such that $\phi^*g'=g$. The objects being classified are the geometries themselves, rather than the coordinate charts, embeddings or atlases used to specify them. This is the ordinary global isometry relation; additional fields or specified orientations are not implicitly identified with the metric.

To state a uniform regularity result across all topologies, we present these geometries using countable smooth graph atlases in a fixed ambient Euclidean space. The embedding serves only as a common mathematical language, not as physical background structure. The set $\mathcal S$ of valid presentations is a standard Borel space (Methods and Supplementary Section 1). This avoids the need to classify the underlying manifolds before comparing their Lorentzian geometries.

Let $G=\mathrm{SO}^{+}(1,3)$ be the proper orthochronous Lorentz group, and let $\mathcal F(G)$ denote the space of all closed subsets of $G$, including the empty set, with the Fell topology <sup>10–11</sup>. This is a compact metrizable space with a continuous left-translation action. Our first result is a single Borel map $\mathcal O:\mathcal S\to\mathcal F(G)^2$ such that

$$
 s\cong t\quad\Longleftrightarrow\quad
 \exists\Lambda\in G:\;\mathcal O(t)=\Lambda\cdot\mathcal O(s).
 \tag{1}
$$

The action on the two sets is simultaneous left translation. No field equation, geodesic completeness, symmetry, orientability, fixed topology or analyticity is assumed. The equivalence is both necessary and sufficient. In particular, spacetimes with different topologies are not silently identified by the construction. It applies to vacuum solutions as well as to metric geometries in theories with matter or a cosmological constant; it does not classify independent matter fields absent from the input.

Equation (1) recovers the generalized completeness proposed in equation (9) and Problem 6 of ref. <sup>4</sup>. The complete invariant is now the orbit of the assigned pair, not a preferred point of that orbit. This orbit is independent of the chosen presentation, while the map into the space on which the group acts is Borel. The quotient need not itself admit a standard Borel structure with this property. Thus the result leaves the earlier incompleteness theorem intact. The change is in how complete geometric descriptions are compared, not in what it means for two spacetimes to be equivalent.

The appearance of the Lorentz group is particularly economical: the same finite-dimensional Lie group suffices for all input manifolds. However, a finite-dimensional comparison group does not imply a finite-dimensional description of geometry. Closed sets of matrices can carry infinitely much information. Nor does our construction impose global Lorentz symmetry on a curved spacetime. The group acts on encoded geometric descriptions, not on the spacetime events themselves.

## From local geometry to a global description

Why is it possible to make one construction work for arbitrary topology? A local coordinate expression is not enough, but a moving frame records both the metric and the way in which neighboring points are related. The Cartan–Karlhede equivalence method and scalar curvature invariants have long provided ways of recognizing local geometry <sup>12–13</sup>; nonflat spacetimes with vanishing scalar curvature invariants show why the latter alone cannot be complete <sup>14</sup>. Our construction instead follows all frame motions, over the entire spacetime.

On the full frame bundle, the solder form $\theta$ records displacement in a moving frame and the Levi-Civita connection form $\omega_g$ records its variation relative to parallel transport. Together they define a positive-definite auxiliary metric,

$$
 h_g=|\theta|^2+|\omega_g|^2.
 \tag{2}
$$

Although the original spacetime metric is indefinite, this frame-space metric permits ordinary distance comparisons. An intrinsic rescaling makes its length distance proper, meaning that closed bounded balls are compact. The rescaling preserves the original frame space and does not fill in missing points of the physical spacetime. A fixed reflection of the frame provides a uniform treatment of both orientable and nonorientable manifolds. The resulting auxiliary distance is preserved by every natural lift of a spacetime isometry.

Starting from any frame, one can move in four horizontal and sixteen vertical directions. After the intrinsic rescaling these motions exist for all flow times. All finite combinations at rational flow times reach a dense collection of frames. Recording distances between the resulting frames, together with the components of the spacetime metric in those frames, gives a rooted geometric record. Equality of two such records determines a distance-preserving map between the entire frame bundles. The recorded motions force the map to respect the fibers and to descend to a diffeomorphism of the underlying manifolds. The metric entries then force that diffeomorphism to be an isometry. The argument works equally well for different manifolds; topology is recovered along with the metric.

A rooted description still depends on where the description began. Selecting a single canonical rooted description for every spacetime would risk reinstating the original Borel obstruction. Instead, we extract a nonempty countable family of compact sets of realized rooted records. The family is intrinsic, and it can be recovered from any one of its members. A Borel rule chooses one member; different choices made for the same spacetime can be connected by reversible exchanges. This step adapts ideas from the descriptive classification of metric spaces and locally compact structures <sup>15–18</sup>. Recent work on manifold classification, including the isometry relation of complete hyperbolic manifolds, further illustrates the reach of countable Borel equivalence relations <sup>19</sup>. The geometric step here is a faithful frame representation that works uniformly for arbitrary Lorentzian manifolds.

The final step is to realize the countably many reversible exchanges inside the Lorentz group. It contains a closed discrete free subgroup on two generators <sup>20</sup>. A fixed subgroup $\Gamma$ of countable rank supplies the exchanges, and a second closed set records the compact patch and all its translates. We obtain $\mathcal O(s)=(\Gamma,B_s)$, with the first set the same for every spacetime. Matching these two sets under a common Lorentz translation is exactly equivalent to matching two realized geometric records, and hence to global isometry. The entire construction, including its Borel regularity on the common atlas space, is proved in Supplementary Sections 1–6.

There is also a direct mathematical comparison that does not require forming the Lorentz sets. With $T_s(p)$ the rooted record at a fixed frame $p$ in the first spacetime, and $(C_m)$ a compact exhaustion of the second frame bundle, equivalence holds if and only if the minimum of the record discrepancy over some $C_m$ vanishes. An attained zero supplies a matching frame and hence a global isometry. This explains the distinction between a complete description and a finite decision procedure: the criterion involves exact infinite records and a search over an exhaustion. Perhaps a different construction could avoid both difficulties. The next result shows that no alternative construction can make exact comparison universally decidable.

## A limit independent of the classifier

A computational limit of a particular representation would have limited significance: a better representation might remove it. To show that the limit belongs to geometry rather than to our choice of representation, we prove a reduction directly to the global isometry relation. We work with effective metric descriptions in the sense of computable analysis <sup>21</sup>: the input supplies approximations of arbitrary prescribed accuracy to the metric coefficients and their derivatives on compact coordinate sets, with effective continuity information. This is a broad input convention, not a requirement that the metric be given as an elementary symbolic expression. On a fixed manifold it includes uniformly computable analytic metrics, and it can be incorporated into the graph-atlas presentations used above.

The halting problem establishes a fundamental limit of ordinary computation <sup>22</sup>. Related barriers occur in geometry, computable differential equations and quantum many-body physics <sup>23–25</sup>. Computational complexity of metric-space isometry has also been studied directly <sup>26–27</sup>. Our question differs from relativistic supertasks <sup>28</sup>: it concerns the computation required to identify a supplied geometry, not a machine operating within a spacetime.

Let $\mathrm{TOT}$ denote the set of indices of Turing machines that halt on every natural-number input. This problem has Turing degree $\mathbf 0''$, strictly above the ordinary halting degree $\mathbf 0'$ <sup>29</sup>. We construct effectively, from any machine index $e$, a smooth spacetime $s_e$ and choose a single fixed reference spacetime $s_*$ so that

$$
 s_e\cong s_*\quad\Longleftrightarrow\quad e\notin\mathrm{TOT}.
 \tag{3}
$$

Both metrics are analytic, nonflat, Ricci-flat and geodesically complete. No boundary is removed, and no decision about the machine's future behavior is needed to produce their effective descriptions. The proof uses the fact that exact vacuum plane waves admit global wave-profile comparisons <sup>30–32</sup>. We turn a machine's finite progress on its inputs into a computable sequence, and then into an analytic profile. If progress ceases, the complete profile is a translate of a reference profile; if progress occurs infinitely often, it cannot be any translate. Geometric invariants of the waves make this distinction exactly equivalent to global isometry (Methods and Supplementary Section 7). The Bernoulli-shift construction in ref. <sup>4</sup> and the plane-wave isometry analysis of Holland and Sparling <sup>32</sup> are the geometric context for the reduction; the effective encoding and its use in the decision-theoretic argument are the steps made explicit here.

Suppose that any algorithm, using any representation or comparison procedure, always terminates and correctly decides whether two effective metric descriptions are isometric. Applying it to the two descriptions in equation (3) and reversing the answer would decide totality, and therefore ordinary halting. This is impossible. In particular, the obstruction is not due to computing our auxiliary metric, selecting a compact patch or finding a Lorentz transformation. A classifier based on a different group, on tensor invariants or on a wholly different mathematical representation would face the same contradiction if it provided such a decision algorithm. The lower bound is on the equivalence relation itself under the specified input model, not on the implementation of equation (1).

The conclusion also distinguishes exact recognition from approximation. Many specified metrics can be compared by simple symbolic or numerical methods. The result does not deny the existence of such methods, nor the possibility of computable descriptions whose equality or orbit comparison is undecidable. Rather, it says that no choice of mathematical tools can guarantee a correct finite-time answer to every instance in the stated input class. An algorithm that purports to classify all geometries cannot exclude the computably presented examples of equation (3) while retaining that guarantee.

## Discussion

Completeness and decidability are often tacitly associated: a complete description appears to offer a way of identifying the object it describes. Our results show why the association fails for spacetime. In the first theorem we change the form of the description while leaving physical equivalence unchanged. In the second we make no assumption about the form of the description at all. The existence of a complete Borel orbit description and the impossibility of a universal algorithm coexist.

There are important distinctions between these geometric classifiers and operational gravitational observables. The orbit construction is a classical mathematical representation of the metric geometry, not a prescription for a finite collection of experiments, a Poisson algebra of canonical observables or a quantization map. Work on gravitational dressing and locally covariant quantum field theory pursues those further questions <sup>33–34</sup>. The present result provides a complete geometric equivalence framework in which they can be formulated, without asserting that the associated quantum or operational problems have already been solved. Similarly, our reduction concerns effective descriptions of entire metrics; it does not assert that every finite symbolic language is undecidable or that the Einstein initial-value evolution itself simulates a Turing machine. The second-jump lower bound is not an exact Turing-degree characterization for all spacetime presentations.

The original aim of identifying gravitational geometry independently of coordinates thus admits a complete realization at the level of Borel orbit descriptions. The computational result draws a boundary around what that realization, or any competing classification, can promise. Complete geometry can be specified without a preferred coordinate system, yet its exact identity cannot in general be determined by an ordinary algorithm. It is this separation, rather than the classification of any particular solution family, that constitutes the central result.

## References

1. Bergmann, P. G. Introduction of "true observables" into the quantum field equations. *Nuovo Cimento* **3**, 1177--1185 (1956).
2. Bergmann, P. G. Observables in general relativity. *Rev. Mod. Phys.* **33**, 510--514 (1961).
3. Komar, A. Construction of a complete set of independent observables in the general theory of relativity. *Phys. Rev.* **111**, 1182--1186 (1958).
4. Panagiotopoulos, A., Sparling, G. & Christodoulou, M. Incompleteness theorems for observables in general relativity. *Phys. Rev. Lett.* **131**, 171402 (2023).
5. Rovelli, C. Partial observables. *Phys. Rev. D* **65**, 124013 (2002).
6. Dittrich, B. Partial and complete observables for canonical general relativity. *Class. Quantum Grav.* **23**, 6155--6184 (2006).
7. Torre, C. G. Gravitational observables and local symmetries. *Phys. Rev. D* **48**, R2373--R2376 (1993).
8. Khavkine, I. Local and gauge invariant observables in gravity. *Class. Quantum Grav.* **32**, 185019 (2015).
9. Dittrich, B., Höhn, P. A., Koslowski, T. A. & Nelson, M. I. Can chaos be observed in quantum gravity? *Phys. Lett. B* **769**, 554--560 (2017).
10. Fell, J. M. G. A Hausdorff topology for the closed subsets of a locally compact non-Hausdorff space. *Proc. Am. Math. Soc.* **13**, 472--476 (1962).
11. Kechris, A. S. *Classical Descriptive Set Theory* (Springer, 1995).
12. Karlhede, A. A review of the geometrical equivalence of metrics in general relativity. *Gen. Relativ. Gravit.* **12**, 693--707 (1980).
13. Coley, A., Hervik, S. & Pelavas, N. Spacetimes characterized by their scalar curvature invariants. *Class. Quantum Grav.* **26**, 025013 (2009).
14. Pravda, V., Pravdová, A., Coley, A. & Milson, R. All space-times with vanishing curvature invariants. *Class. Quantum Grav.* **19**, 6213--6236 (2002).
15. Gao, S. & Kechris, A. S. *On the Classification of Polish Metric Spaces Up to Isometry*. Mem. Am. Math. Soc. **161**, no. 766 (2003).
16. Hallbäck, A., Malicki, M. & Tsankov, T. Continuous logic and Borel equivalence relations. *J. Symbolic Logic* **88**, 1725--1752 (2023).
17. Malicki, M. Isomorphism of locally compact Polish metric structures. *J. Symbolic Logic* **89**, 646--664 (2024).
18. Kechris, A. S. *The Theory of Countable Borel Equivalence Relations* (Cambridge Univ. Press, 2024).
19. Bergfalk, J. & Smythe, I. B. Manifold classification from the descriptive viewpoint. Preprint at <https://arxiv.org/abs/2512.24996> (2025).
20. Sanov, I. N. A property of a representation of a free group. *Dokl. Akad. Nauk SSSR* **57**, 657--659 (1947).
21. Weihrauch, K. *Computable Analysis: An Introduction* (Springer, 2000).
22. Turing, A. M. On computable numbers, with an application to the Entscheidungsproblem. *Proc. Lond. Math. Soc.* **42**, 230--265 (1937).
23. Nabutovsky, A. & Weinberger, S. The fractal nature of Riem/Diff I. *Geom. Dedicata* **101**, 1--54 (2003).
24. Pour-El, M. B. & Richards, J. I. The wave equation with computable initial data such that its unique solution is not computable. *Adv. Math.* **39**, 215--239 (1981).
25. Cubitt, T. S., Pérez-García, D. & Wolf, M. M. Undecidability of the spectral gap. *Nature* **528**, 207--211 (2015).
26. Melnikov, A. G. & Nies, A. The classification problem for compact computable metric spaces. In *The Nature of Computation. Logic, Algorithms, Applications* (CiE 2013), Lect. Notes Comput. Sci. **7921**, 320--328 (Springer, 2013).
27. Downey, R. G. & Melnikov, A. G. Computably compact metric spaces. *Bull. Symbolic Logic* **29**, 170--263 (2023).
28. Etesi, G. & Németi, I. Non-Turing computations via Malament--Hogarth space-times. *Int. J. Theor. Phys.* **41**, 341--370 (2002).
29. Soare, R. I. *Turing Computability: Theory and Applications* (Springer, 2016).
30. Cahen, M. & Wallach, N. Lorentzian symmetric spaces. *Bull. Am. Math. Soc.* **76**, 585--591 (1970).
31. Candela, A. M., Flores, J. L. & Sánchez, M. On general plane fronted waves. Geodesics. *Gen. Relativ. Gravit.* **35**, 631--649 (2003).
32. Holland, J. & Sparling, G. Sachs equations and plane waves II: isometries and conformal isometries. Preprint at <https://arxiv.org/abs/2405.12748> (2024).
33. Donnelly, W. & Giddings, S. B. Diffeomorphism-invariant observables and their nonlocal algebra. *Phys. Rev. D* **93**, 024030 (2016).
34. Brunetti, R., Fredenhagen, K. & Rejzner, K. Quantum gravity from the point of view of locally covariant quantum field theory. *Commun. Math. Phys.* **345**, 741--779 (2016).

## Methods

### A common presentation and faithful frame record

Whitney's smooth embedding theorem allows all manifolds considered here to be presented by countably many compatible local graphs in $\mathbb R^9$. Use bounded rational ambient boxes, four selected base coordinates, a smooth graph function, and a Lorentzian metric matrix on each base box. Range, signature, overlap compatibility and connectedness are Borel conditions in the countable product of smooth-function spaces. Compatibility identities tested on rational points in the open overlap domains extend by continuity. This gives the single standard Borel input space in equation (1), with no choice of a preferred representative of a diffeomorphism class.

Write $P=\mathrm{Fr}(M)$ for the full frame bundle. For a local frame $(x,U)$ and tangent vector $(v,W)$, the forms in equation (2) are $\theta=U^{-1}v$ and $\omega_g=U^{-1}(W+\Gamma_g(v)U)$, with $\Gamma_g(v)$ the connection matrix in the direction $v$. Let $d$ be the componentwise length distance of $h_g$, extended by infinity across components. Define the compact radius $\rho(p)=\min(1,\sup\{r>0:\overline B_d(p,r)\text{ is compact}\})$. This function is positive and componentwise 1-Lipschitz. The componentwise length metric $D$ obtained by dividing the length element by $\rho$ is complete and proper, since the variation of $\log\rho$ is bounded by $D$-length. For the right reflection $J=\operatorname{diag}(-1,1,1,1)$, set $\widehat D(p,q)=\min\{D(p,q),1+D(p,qJ)\}$. It is a finite proper distance even if the frame bundle has two components.

The twenty dual fields of $(\theta,\omega_g)$, multiplied by $\rho$, have complete flows of unit $D$-speed. Countably many rational-time words in these flows and $J$ produce a dense orbit from every root. In a fixed enumeration, $T_s(p)$ consists of the normalized $\widehat D$ and extended $d$ distances between word endpoints and their original frame Gram entries. The distance and flow operations are Borel in the varying graph-atlas presentation by countable chartwise polygonal approximations, compact exhaustions and local ODE approximations. Equality of two rooted records extends the correspondence of word endpoints to an onto proper-distance isometry. Preservation of $d$ makes it smooth on each frame component. Commutation with the flows and $J$ gives equivariance for the entire right $\mathrm{GL}(4,\mathbb R)$ action; the horizontal fields and Gram entries identify the descended isometry. Re-rooting at a word endpoint is a reindexing of the same record.

### Root elimination and the fixed group

In $Z=[0,1]^{\mathbb N}$, fix a countable basis of open cylinders. In each cylinder's inverse image under the rooted record, form components generated by $\widehat D$-steps shorter than one. Retain closures of their record images when contained in the record image of a bounded closed ball. Properness, the rooted equivalence and the 1-Lipschitz distance to a rooted isometry orbit show that there is always a retained compact patch. The countable family of patches is the same for isometric inputs and disjoint for nonisometric inputs. Countable finite-chain and compact-containment tests on dense words give a Borel enumeration and selection $K_s$. Selecting a point of a patch and reindexing the rooted records regenerates the entire family. Reciprocal enumeration tests therefore define Borel involutions whose orbit is precisely that family.

Let $a,b$ be the images in $G$ of the two shears with off-diagonal entry 2 in $\mathrm{PSL}(2,\mathbb R)\subset G$. They generate a closed discrete free group $\Delta$. Its subgroup $\Gamma=\langle a^jba^{-j}:j\ge0\rangle$ is freely generated by the displayed countable list. Assign these generators bijectively to the involutions. If $(V_n)$ is a countable basis of the compact hyperspace of records, encode

$$
 B_s=\{\gamma a^n:\gamma\in\Gamma,\ n\ge0,\ \gamma^{-1}\cdot K_s\in V_n\}.
$$

All layers $\Gamma a^n$ are disjoint. Since $\Delta$ is closed discrete, the set is closed and its Fell open-hit and compact-avoidance conditions are Borel. A simultaneous translation of $(\Gamma,B_s)$ forces the translating element into $\Gamma$; membership tests at $a^n$ in every layer identify the chosen patches. This proves both directions of equation (1). Supplementary Sections 1–6 provide the complete details, including the chartwise Borel flow construction and orientation marking.

### Effective reduction without an assumption on the classifier

For each machine $e$, at stage $n$ record the longest input prefix of length at most $n$ on which $e$ has been observed to halt within $n$ steps. Its length increases infinitely often precisely when $e$ is total. A uniformly computable two-sided bit sequence is constructed by extending a central block one stage at a time. At each strict increase, move the block to an occurrence in a fixed universal-word sequence and set the new leftmost bit to one; at all other stages retain the current shift. Previously fixed bits are unchanged. The reference sequence is zero on all negative indices and contains every finite word on nonnegative indices. Hence finitely many increases give a translate of the reference, whereas infinitely many increases produce ones arbitrarily far to the left and cannot give any translate.

For a bit sequence $t$, define the analytic profile and vacuum metric

$$
\begin{aligned}
 p_t(u)&=1+\tfrac1{10}\sin^2(\pi u)\left[2+\sin(2\pi u)+\sum_{j\in\mathbb Z}t(j)\operatorname{sinc}^2(u-j)\right],\\
 g_t&=2\,du\,dv+dx^2+dy^2+p_t(u)(x^2-y^2)du^2,
\end{aligned}
$$

where $\operatorname{sinc}(z)=\sin(\pi z)/(\pi z)$, continued at zero. The series converges effectively on compact sets, including derivatives, by summable inverse-square bounds on complex boxes. The profile has minimum 1 attained exactly at the integers, and its second and third derivatives at integer points recover the bit and break reflection symmetry, respectively. The curvature of the plane wave has transverse eigenvalues $\{-p_t,p_t\}$ and vanishing Ricci tensor. Its geodesic equations reduce to globally solvable linear transverse equations and quadratures. The common kernel of the curvature endomorphisms is the parallel null line, so an isometry transforms the null coordinate affinely, $u\mapsto au+b$. Screen curvature gives $p_t(u)=a^2p_{t'}(au+b)$. The minimum, minimum set and derivative markers force $a=1$ and $b\in\mathbb Z$, with exactly matching shifted bits. Conversely, such a shift is a global isometry. The detailed proof in Supplementary Section 7 establishes equation (3), including uniform computability of all output names. A trivial embedding of $\mathbb R^4$ in $\mathbb R^9$ and fixed rational charts give effective atlas presentations of the same examples. This directly links the negative theorem to the common input framework of the positive theorem.

**Data availability.** No observational or experimental data are used. The constructions are analytic and specified in the manuscript and Supplementary Information.

**Code availability.** The accompanying archive contains the mathematical source, prior finite verification scripts and their recorded outputs. Those scripts check geometric identities and finite instances, not the undecidable property itself. They do not implement an oracle or a general finite-time classifier.

**Use of AI assistance.** ChatGPT assisted with mathematical exploration, code checks and manuscript preparation. The author is responsible for verifying the arguments, literature and results before submission.

**Acknowledgements, funding, author contributions and competing interests.** Statements to be confirmed by the author before submission.

**Additional information.** Supplementary Information accompanies this manuscript. Correspondence and requests for materials should be addressed to Jing-Hong Han (contact details to be confirmed).
