# Paper 2 addendum: pure growing-mode obstruction arbitrarily close in density contrast to flat Lambda-CDM

Analytic working note, 10 December 2026. Prepared with ChatGPT assistance. This is a strengthening of [Paper2-expanding-cosmologies.md](Paper2-expanding-cosmologies.md), not independent expert verification or a Lean certificate. It proves an E_0 subfamily, not the degree of every noncompact cosmology.

## Theorem

Fix Lambda>0, a prescribed expansion theta_*>sqrt(3 Lambda), and any delta_*>0. There is a continuous injective parametrization by 2^Z of smooth exact Einstein-dust-Lambda metrics on (0,infinity)xR^3 with the following properties:

* They contain only the standard growing mode, with no decaying mode, and have strictly positive dust density.
* Their relative density contrast satisfies sup over all events |delta|<delta_*. Their normalized shear and spatial curvature can also be made uniformly arbitrarily small relative to the background Hubble scale; the relative anisotropy vanishes as t decreases to zero.
* Every constant cosmic-time spatial slice is complete and Cauchy. Expansion of the dust congruence is everywhere above sqrt(3 Lambda). The spacetimes are future timelike and null geodesically complete.
* Each admits a complete CMC Cauchy surface with expansion exactly theta_*.
* Two metrics are globally isometric exactly when their binary sequences are integer translates. Hence their restriction of global isometry is Borel bireducible with E_0.

The inhomogeneity is a pure growing *underdensity* branch of the exact quasi-plane Szekeres class II family. The metric coefficients are not asserted uniformly close to flat FLRW in the original comoving coordinates over all R^3, because of a quadratic transverse spatial term. No assertion about realistic power spectra, nonlinear stability of arbitrary perturbations, or all noncompact models is made.

## 1. Exact Einstein equations and mode choice

Write h=sqrt(Lambda/3), a(t)>0 for the flat dust background with H=a'/a=h coth(3ht/2), H'=-4 pi G rho_bar=-3(H^2-h^2)/2, and rho_bar proportional to a^-3. Fix B>0 and normalize the growing mode by

D(t)=2B H(t) integral_0^t [a(s)^2 H(s)^2]^-1 ds.

It obeys H D'+4 pi G rho_bar D=2B/a^2, and differentiation with the background equations gives D''+2H D'-4 pi G rho_bar D=0. It has no decaying component: D proportional to t^(2/3) near the bang, whereas the independent decaying mode is proportional to H. It is strictly increasing: D'>0 initially, and a first zero of D' with D>0 would have D''=4 pi G rho_bar D>0, impossible. Since the integral converges at infinity and H->h, D increases to finite D_infty>0. Also D'/H ->0 at both time endpoints, and 1/(a^2 H^2) is bounded and tends to zero at both endpoints.

For b(z)=eta beta(z) where eta>0 and beta smooth with 1<=beta<=3 and uniformly bounded derivatives, set r^2=x^2+y^2,
A=1+B b r^2, Z=A+bD,
g=-dt^2+a^2(dx^2+dy^2+Z^2 dz^2).
This is the pure growing class II Szekeres solution of Meures and Bruni, PRD 83, 123519 (2011), arXiv:1103.0501, equations (10)--(14), (21)--(24), (30), (36)--(37). A direct check follows. At fixed t, the mixed spatial Ricci eigenvalues of a^2 diag(1,1,Z^2) are (-2Bb,-2Bb,-4Bb)/(a^2 Z), with zero off-diagonal components. The expansion eigenvalues are H,H,H+S with S=bD'/Z. The Hamiltonian constraint gives
8 pi G rho = 3H^2+2HS-4Bb/(a^2 Z)-Lambda
=8 pi G rho_bar (1-bD/Z).
The momentum constraint vanishes: in transverse directions div K equals -S partial_i log Z=partial_i S, and in the longitudinal direction equals partial_z S. Thus div K=d(tr K). The difference of longitudinal and transverse spacetime mixed spatial Ricci components is
S'+3HS+S^2-2Bb/(a^2 Z)=0
by D''+3HD'=2B/a^2. The transverse component is H'+3H^2+HS-2Bb/(a^2 Z)=Lambda+4 pi G rho. The time-time component is -3(H'+H^2)-S'-2HS-S^2=-Lambda+4 pi G rho. This verifies Ric=8 pi G rho(u_flat tensor u_flat+g/2)+Lambda g with u=partial_t.

The relative contrast is delta=-bD/Z, with -1<delta<0 and |delta|<=3 eta D_infty. Choose eta arbitrarily small. The trace-free expansion has norm sqrt(2/3) S, with S/H<=3 eta sup D'/H, and the spatial Ricci norm divided by H^2 is bounded by a constant times eta sup 1/(a^2 H^2). Both relative bounds tend to zero at the bang. The density is bounded below by rho_bar/(1+3 eta D_infty), strictly positive and diverging uniformly as t->0. These estimates apply globally in space, not just along the symmetry axis.

## 2. Causality, completeness, and expansion

Z>=1, so every fixed-t slice is complete by comparison to the scaled Euclidean metric. On compact time intervals spatial coordinate speeds of causal curves parametrized by t are uniformly bounded by 1/min a. A causal curve approaching a finite interior time endpoint thus has finite spatial endpoint and can be extended. Every inextendible causal curve has the full t-range (0,infinity); constant-t slices are Cauchy. All three expansion eigenvalues are positive and tr K=3H+S>3h.

For a future affine causal geodesic,
t''=-a a'(x'^2+y'^2)-aZ(aZ)_t z'^2<=0.
Hence t' is bounded on its future tail. A finite future affine endpoint cannot have t->infinity. If t tends to a finite positive number, coordinate speeds and t' are bounded, positions converge, and the smooth geodesic ODE extends (its right side is bounded on the resulting compact set of positions and velocities). Thus the spacetime is future causal geodesically complete.

In fact no smooth proper globally hyperbolic Cauchy extension retaining a given Cauchy slice is possible: any exterior point is to the timelike past or future of a point on the retained slice, and global hyperbolicity supplies a timelike maximizing geodesic between the two. Its segment up to first exit has a finite affine endpoint in the proposed extension. Future completeness excludes future exit. A past exit at finite positive cosmic time is excluded by the bounded coordinate speed estimate and the geodesic equation |t''|<=C(t')^2 on the finite time interval, which bounds log |t'| when parametrized by t. A past exit with t->0 contradicts divergence of scalar curvature R=4Lambda+8 pi G rho. This is maximality in the Cauchy-extension sense, not an assertion about arbitrary low-regularity extensions.

## 3. Exact isometry relation

Positive dust density distinguishes the Ricci timelike eigenline. Its unit vector with positive expansion is intrinsic, so every spacetime isometry preserves u even if no time orientation is specified. Since S>0, the double expansion eigenvalue is exactly H(t), a strictly decreasing common function. Thus any isometry preserves t and commutes with u; its spatial part is independent of t. The double and simple eigendistributions, respectively span(partial_x,partial_y) and span(partial_z), are preserved. Consequently the map splits as (r_vector,z)->(f(r_vector),zeta(z)). The transverse Euclidean metric forces f(r_vector)=Q r_vector+c with Q orthogonal. The longitudinal metric then gives, taking positive square roots,

1+b_1(z)(D+B|r_vector|^2)
=|zeta'(z)|[1+b_2(zeta(z))(D+B|Q r_vector+c|^2)].

Comparing the coefficient of the nonconstant D gives b_1=|zeta'| b_2 o zeta. Comparing linear terms in r_vector then forces c=0; comparing constant terms gives |zeta'|=1. Hence zeta(z)=+/- z+k. Conversely these transformations realize every such equality of b.

Choose a nonnegative smooth bump chi with support (-1/12,1/12) and unique maximum 1 at zero. Set
beta_alpha(z)=1+2 sum_{n in Z} chi(z-n)+sum_{n in Z}(1+alpha_n)/2 chi(z-n-1/3).
The sums are locally finite and have uniformly bounded derivatives of every order independently of alpha. The maximal value 3 occurs exactly on Z, forcing k integral. Secondary bumps only at residue 1/3 exclude reflection and recover the bits. Thus isometry is exactly integer shift equivalence. On the fixed chart t=exp(s) the metric family is continuous in the smooth compact-open topology, since finitely many bits affect each compact set. It is injective as a map to metrics. The shift relation is hyperfinite and nonsmooth (Bernoulli ergodicity and null countable orbits), hence Borel bireducible with E_0 by Dougherty--Jackson--Kechris and the nonsmooth hyperfinite classification. All conclusions persist for every positive eta small enough for the desired physical bounds.

## 4. Complete CMC at the same prescribed expansion

This step cannot use a one-dimensional graph, since the expansion depends on x,y. Let t_*>0 be defined by 3H(t_*)=theta_*. Let gamma_b be the spatial metric at t_*. We construct t=t_*+v(x,y,z) on all R^3 by a uniform elliptic argument. The details are included to account for the unbounded coordinate coefficient Z.

Use local charts centered at p=(x_0,y_0,z_0) with coordinates (xi,upsilon,w)=(x-x_0,y-y_0,Z(t_*,p)(z-z_0)) on Euclidean balls of fixed radius, for example four. Work with bounded uniform C^{k,alpha} norms defined as the supremum of the ordinary chart norms on unit balls, with equivalent larger-ball norms by covering; 0<alpha<1. These are Banach spaces of globally defined functions. Restrict t to a fixed compact neighborhood J of t_*. For eta<=1, 1<=beta<=3, and fixed uniform derivative bounds, the ratio Z(t,x,y,z)/Z(t_*,p) in the larger chart balls has uniform positive upper and lower bounds. This follows from comparability to 1+eta r^2 (on J) and bounded shifts of x,y. Its derivatives of each fixed finite order are uniformly bounded: derivatives of beta are bounded, chart z derivatives supply factors Z(t_*,p)^-1<=1, and the polynomial factors in x,y divided by 1+eta r_0^2 are uniformly bounded. The spatial metrics and inverses, and time derivatives, therefore have uniform chart estimates. Changes between overlapping adapted charts have uniformly bounded linear factors by the same comparison. These facts also justify the equivalence of fixed-radius chart norms by a finite cover with uniformly bounded overlap constants for any one chart.

Let F_b(v) be the future expansion of the graph minus theta_*. For small uniform C^{2,alpha} norm the graph is uniformly spacelike and lies in J. The local formula for mean curvature is a smooth function of v, its first and second derivatives and the metric and its derivatives, with denominators uniformly away from zero. The chart bounds and Hölder product and composition inequalities show F_b:C_uniform^{2,alpha}->C_uniform^{0,alpha} is C^1 near zero with uniform derivative Lipschitz constant there. In particular ||F_b(0)||_{0,alpha}<=C eta, since F_b(0)=bD'(t_*)/Z(t_*,x). Its derivative at zero is, up to a common sign, L_b=-Delta_gamma_b+q_b, with
q_b=|K|^2+Ric(u,u)>=theta_*^2/3-Lambda>0
by theta>=theta_* on this slice and positive dust density. Coefficients and potential have uniform local Hölder bounds and ellipticity in the adapted charts.

For clarity, invertibility on these uniform spaces follows by a Dirichlet exhaustion on smooth bounded coordinate balls. For f in the target space solve L_b w=f with zero boundary data; existence on each bounded ball is the standard linear elliptic Dirichlet theorem with positive potential. The maximum principle gives ||w||_infinity<=||f||_infinity/q_min. Interior Schauder estimates in the adapted charts yield uniform local C^{2,alpha} bounds on every chart ball contained in the exhaustion. A diagonal subsequence (compact embedding for smaller Hölder exponent on each compact set) gives a global solution; the original alpha-Hölder bounds pass to the limit, giving ||w||_{2,alpha}<=C||f||_{0,alpha}, with C independent of eta and alpha's binary sequence. Uniqueness among bounded solutions follows using psi=sqrt(1+x^2+y^2+z^2). Its Laplacian in gamma_b is uniformly bounded, as seen from
a^2 Delta psi=psi_xx+psi_yy+(Z_x/Z)psi_x+(Z_y/Z)psi_y+Z^-2 psi_zz-Z_z Z^-3 psi_z.
All displayed coefficients are bounded uniformly. For large fixed C0, L_b(psi+C0)>0. Apply the maximum principle to w-epsilon(psi+C0) and -w-epsilon(psi+C0) for L_b w=0 (these functions tend to minus infinity and a positive maximum is impossible), then let epsilon tend to zero. This proves bounded invertibility, including the uniform estimate.

Write F_b(v)=F_b(0)+A_b v+N_b(v), where A_b=F_b'(0) and N_b has Lipschitz constant <=C r on a norm ball of radius r. Apply the contraction mapping theorem to -A_b^-1(F_b(0)+N_b(v)) on a ball of radius r=C1 eta for C1 sufficiently large and eta sufficiently small, uniformly over all sequences. The resulting v has norm O(eta). Local elliptic regularity bootstraps it to smoothness. The induced metric dominates a fixed positive multiple of gamma_b, by the uniform graph gradient bound and time comparability of Z and a, so it is complete. The graph is Cauchy: t_*+v is bounded away from zero and infinity, every inextendible causal curve crosses it, and at every crossing the sign of its defining function t-t_*-v(x,y,z) changes from negative to positive along future causal directions, excluding multiple crossings. It has the prescribed expansion theta_* exactly. No Borel choice of the graph is necessary for the lower reduction.

## 5. Interpretation and verification status

The compact theorem in the companion note and this noncompact witness can now use the same Lambda, CMC expansion, energy condition, exact dust equations, future causal completeness, and arbitrarily small density contrast in the noncompact example. The lower-bound phenomenon is not restricted to the decaying branch. This is not a global uniform coordinate metric norm perturbation of FLRW: the transverse term B b r^2 is unbounded, and the global matter profile is axially symmetric with only underdensities. Physical statements about smallness are the explicit scalar/kinematic/curvature bounds above, not a generic observational or statistical statement.

The growing-mode solution itself is due to Meures and Bruni; the new content claimed here is the exact Borel reduction, all-time uniform relative bounds, and matched CMC existence in these witnesses. No claim that all noncompact universes are nonsmooth, or that all pure growing modes have degree E_0, is made. This is an analytic proof note requiring independent review and comprehensive novelty checking. The source PDF text was checked; web page-image retrieval failed.

References: Meures and Bruni, *Exact nonlinear inhomogeneities in Lambda CDM cosmology*, Phys. Rev. D 83, 123519 (2011), https://doi.org/10.1103/PhysRevD.83.123519, https://arxiv.org/abs/1103.0501; Dougherty, Jackson and Kechris, *The structure of hyperfinite Borel equivalence relations*, Trans. AMS 341 (1994), 193--225; standard linear elliptic Dirichlet and interior Schauder estimates, e.g. Gilbarg and Trudinger, *Elliptic Partial Differential Equations of Second Order*.
