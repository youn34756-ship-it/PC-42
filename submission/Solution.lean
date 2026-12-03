import Mathlib

/- PC-42 submission by Jing-Hong Han, with assistance from OpenAI Codex.
   Problem and registered interface: Physics Commons (OpenRSI-Physics), PC-42,
   https://openrsi.foundation/openrsi-physics/#commons/p/PC-42 .
   The definitions below specify the coordinate conventions used in this proof. -/

open scoped ContDiff Manifold Matrix.Norms.Elementwise
noncomputable section
namespace PC000042

abbrev Index := Fin 4
abbrev Coordinates := Fin 4 → ℝ
abbrev MetricMatrix := Matrix (Fin 4) (Fin 4) ℝ

def minkowski : MetricMatrix := Matrix.diagonal (fun μ => if μ = 0 then -1 else 1)

structure LorentzMetric where
  components : Coordinates → MetricMatrix
  smooth : ContDiff ℝ ∞ components
  lorentzian (x : Coordinates) : ∃ A : MetricMatrix,
    IsUnit (Matrix.det A) ∧ A.transpose * minkowski * A = components x

def LorentzMetric.derivative (order : ℕ) (field : LorentzMetric) :
    C(Coordinates, Coordinates [×order]→L[ℝ] MetricMatrix) where
  toFun := iteratedFDeriv ℝ order field.components
  continuous_toFun := field.smooth.continuous_iteratedFDeriv (by simp)

instance : TopologicalSpace LorentzMetric :=
  .induced (fun field order => LorentzMetric.derivative order field) inferInstance

def basisVector (axis : Fin 4) := Pi.single (M := fun _ : Fin 4 => ℝ) axis 1

def coordinateDerivative (scalar : Coordinates → ℝ) (axis : Index) (x : Coordinates) :=
  (fderiv ℝ scalar x) (basisVector axis)

def pullback (map : Coordinates → Coordinates) (field : LorentzMetric) (x : Coordinates) : MetricMatrix :=
  let J : MetricMatrix := fun row col => (fderiv ℝ map x) (basisVector col) row
  (J.transpose * field.components (map x)) * J

def DiffeomorphEquivalent (left right : LorentzMetric) :=
  ∃ map : Coordinates ≃ₘ[ℝ] Coordinates, pullback map right = left.components

def christoffel (field : LorentzMetric) (a i j : Index) (x : Coordinates) : ℝ :=
  let d (axis row col : Index) := coordinateDerivative (fun q => field.components q row col) axis x
  (1/2 : ℝ) * ∑ k : Index, (field.components x)⁻¹ a k * (d i k j + d j k i - d k i j)

def ricci (field : LorentzMetric) (i j : Index) (x : Coordinates) : ℝ :=
  let Γ := christoffel field
  let d (a s t axis : Index) := coordinateDerivative (Γ a s t) axis x
  ∑ k : Index, (d k i j k - d k i k j +
    ∑ l : Index, (Γ k k l x * Γ l i j x - Γ k j l x * Γ l i k x))

def spatialRadius (x : Coordinates) := Real.sqrt (∑ k : Fin 3, x (Fin.succ k) ^ 2)

private abbrev jetBound (h : Coordinates → MetricMatrix) (p : Coordinates) (C α : ℝ) : Prop :=
  ∀ i j : Index, ∀ m : ℕ, m ≤ 3 → ∀ axes : Fin m → Index,
    |iteratedFDeriv ℝ m (fun q => h q i j - minkowski i j) p (fun k => basisVector (axes k))|
      ≤ C * (1 + spatialRadius p) ^ (-α - (m : ℝ))

private abbrev spatialBound (a : MetricMatrix) (C : ℝ) : Prop :=
  ∀ w : Fin 3 → ℝ, C⁻¹ * (∑ k, w k ^ 2) ≤
    ∑ k, ∑ l, a k.succ l.succ * w k * w l

def HasAsymptoticallyFlatEnd (field : LorentzMetric) : Prop :=
  ∃ e : OpenPartialHomeomorph Coordinates Coordinates, ∃ r s α : ℝ, ∃ K : ℝ → ℝ,
    0 < r ∧ 0 < s ∧ 1/2 < α ∧ α < 1 ∧ (∀ t, 0 < K t) ∧
    ContDiffOn ℝ ∞ e e.source ∧ ContDiffOn ℝ ∞ e.symm e.target ∧
    ∀ p : Coordinates, r ≤ spatialRadius p → |p 0| ≤ s * spatialRadius p →
      let h := pullback e field
      let C := K (p 0)
      let a := h p
      p ∈ e.source ∧ jetBound h p C α ∧
      (∀ i j, |a i j| + |a⁻¹ i j| ≤ C) ∧
      a 0 0 ≤ -C⁻¹ ∧ a⁻¹ 0 0 ≤ -C⁻¹ ∧ spatialBound a C

def asymptoticallyFlat : Set LorentzMetric := fun field => HasAsymptoticallyFlatEnd field

def asymptoticallyFlatVacuum : Set LorentzMetric := fun field =>
  field ∈ asymptoticallyFlat ∧ ∀ i j p, ricci field i j p = 0

structure PolishAction where
  G : Type
  X : Type
  [groupG : Group G]
  [topologyG : TopologicalSpace G]
  [topologyX : TopologicalSpace X]
  [action : MulAction G X]
  topologicalGroup : IsTopologicalGroup G
  polishG : PolishSpace G
  polishX : PolishSpace X
  continuousAction : ContinuousSMul G X

attribute [instance] PolishAction.groupG PolishAction.topologyG PolishAction.topologyX PolishAction.action

def PolishAction.GenericallyErgodic (act : PolishAction) : Prop :=
  let orbit (z : act.X) := MulAction.orbit act.G z
  (∃ z, Dense (orbit z)) ∧ ∀ z, IsMeagre (orbit z)

def Rich (S : Set LorentzMetric) : Prop :=
  ∃ act : PolishAction, act.GenericallyErgodic ∧ ∃ reduce : act.X → S,
    @Measurable _ _ (borel act.X) (borel S) reduce ∧
    ∀ u v, v ∈ MulAction.orbit act.G u ↔ DiffeomorphEquivalent (reduce u).1 (reduce v).1

end PC000042
end



open PC000042 Set
open scoped ContDiff Matrix.Norms.Elementwise
noncomputable section
namespace Slit

def u (q : Coordinates) := q 0 - q 1
def v (q : Coordinates) := q 0 + q 1
def base (y z : ℝ) := y^2 + z^2 + 2

/-- Three parallel rows of null half-rays. The middle row has period √2;
the upper row marks the orientation of the two period-one rows. -/
def aperture (θ U y z : ℝ) :=
  (U-1)^2 +
    (z^2 + (Real.sin (Real.pi*y))^2) *
    ((z-1)^2 + (Real.sin (Real.pi*((y-θ)/Real.sqrt 2)))^2) *
    ((z-3)^2 + (Real.sin (Real.pi*(y-1/3)))^2)

theorem aperture_nonneg (θ U y z : ℝ) : 0 ≤ aperture θ U y z := by
  unfold aperture; positivity

def fiber (s w : ℝ) := s * Real.exp w - Real.exp (-w)
def inverseFiber (s k : ℝ) := -Real.log ((Real.sqrt (k^2 + 4*s) - k)/2)

theorem fiber_allowed {s : ℝ} (hs : 0 ≤ s) (w : ℝ) : 0 < s ∨ fiber s w < 0 := by
  rcases eq_or_lt_of_le hs with h|h
  · right; simp [← h, fiber, Real.exp_pos]
  · exact Or.inl h

private theorem roots {s k : ℝ} (hs : 0 ≤ s) (hk : 0 < s ∨ k < 0) :
    0 < k^2 + 4*s ∧ 0 < (Real.sqrt (k^2 + 4*s)-k)/2 := by
  have hn : 0 ≤ k^2+4*s := by positivity
  have hroot := Real.sq_sqrt hn
  have hpos := Real.sqrt_nonneg (k^2+4*s)
  rcases hk with h|h
  · constructor
    · positivity
    · by_contra! hbad
      have hle : Real.sqrt (k^2+4*s) ≤ k := by linarith
      nlinarith [mul_self_le_mul_self hpos hle]
  · exact ⟨by nlinarith [sq_pos_of_ne_zero h.ne], by linarith⟩

theorem fiber_right {s k : ℝ} (hs : 0 ≤ s) (hk : 0 < s ∨ k < 0) :
    fiber s (inverseFiber s k) = k := by
  obtain ⟨h, hp⟩ := roots hs hk
  have he := Real.sq_sqrt h.le
  unfold fiber inverseFiber
  rw [neg_neg, Real.exp_neg, Real.exp_log hp]
  set r := (Real.sqrt (k^2+4*s)-k)/2
  have eq : s = (k+r)*r := by dsimp [r]; nlinarith only [he]
  rw [eq, mul_assoc, mul_inv_cancel₀ hp.ne', mul_one, add_sub_cancel_right]

theorem fiber_left {s : ℝ} (hs : 0 ≤ s) (w : ℝ) :
    inverseFiber s (fiber s w) = w := by
  have mono : StrictMono (fiber s) := by
    intro a b hab
    dsimp [fiber]
    linarith only [mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hab.le) hs,
      Real.exp_lt_exp.mpr (neg_lt_neg hab)]
  exact mono.injective (fiber_right hs (fiber_allowed hs w))

def ambient (U V y z : ℝ) : Coordinates := ![(V+U)/2, (V-U)/2, y, z]
@[simp] theorem u_ambient (U V y z : ℝ) : u (ambient U V y z) = U := by
  simp [u, ambient]; ring
@[simp] theorem v_ambient (U V y z : ℝ) : v (ambient U V y z) = V := by
  simp [v, ambient]; ring

def embed (θ : ℝ) (p : Coordinates) : Coordinates :=
  ambient (p 0) (base (p 2) (p 3) + fiber (aperture θ (p 0) (p 2) (p 3)) (p 1)) (p 2) (p 3)

def sizeAt (θ : ℝ) (q : Coordinates) := aperture θ (u q) (q 2) (q 3)
def height (q : Coordinates) := v q - base (q 2) (q 3)
def domain (θ : ℝ) : Set Coordinates := {q | 0 < sizeAt θ q ∨ height q < 0}
def decode (θ : ℝ) (q : Coordinates) : Coordinates :=
  ![u q, inverseFiber (sizeAt θ q) (height q), q 2, q 3]

@[simp] theorem size_embed (θ : ℝ) (p : Coordinates) :
    sizeAt θ (embed θ p) = aperture θ (p 0) (p 2) (p 3) := by
  unfold sizeAt embed; rw [u_ambient]; rfl
@[simp] theorem height_embed (θ : ℝ) (p : Coordinates) :
    height (embed θ p) = fiber (aperture θ (p 0) (p 2) (p 3)) (p 1) := by
  unfold height embed; rw [v_ambient]; simp [ambient]

theorem embed_mem (θ : ℝ) (p : Coordinates) : embed θ p ∈ domain θ := by
  change 0 < sizeAt _ _ ∨ height _ < 0
  simpa using fiber_allowed (aperture_nonneg θ (p 0) (p 2) (p 3)) (p 1)

theorem decode_embed (θ : ℝ) (p : Coordinates) : decode θ (embed θ p) = p := by
  unfold decode
  rw [size_embed, height_embed, fiber_left (aperture_nonneg ..)]
  funext i
  fin_cases i <;> simp [embed, ambient, u]
  ring

theorem embed_decode {θ : ℝ} {q : Coordinates} (h : q ∈ domain θ) : embed θ (decode θ q) = q := by
  change 0 < sizeAt θ q ∨ height q < 0 at h
  have he := fiber_right (aperture_nonneg θ (u q) (q 2) (q 3)) h
  change fiber (sizeAt θ q) (inverseFiber (sizeAt θ q) (height q)) = height q at he
  change ambient (u q) (base (q 2) (q 3) + fiber (sizeAt θ q) (inverseFiber (sizeAt θ q) (height q)))
    (q 2) (q 3) = q
  rw [he]
  funext i; fin_cases i <;> simp [ambient, height, u, v]

theorem smooth_embed_joint : ContDiff ℝ ∞ (fun a : ℝ × Coordinates => embed a.1 a.2) := by
  apply contDiff_pi.mpr; intro i; fin_cases i <;> simp [embed, ambient, base, fiber, aperture] <;> fun_prop

theorem smooth_embed (θ : ℝ) : ContDiff ℝ ∞ (embed θ) := by
  have hp : ContDiff ℝ ∞ (fun p : Coordinates => (θ,p)) := by fun_prop
  exact ContDiff.comp (g := fun a : ℝ × Coordinates => embed a.1 a.2)
    (f := fun p : Coordinates => (θ,p)) smooth_embed_joint hp

theorem smooth_decode (θ : ℝ) : ContDiffOn ℝ ∞ (decode θ) (domain θ) := by
  intro q hq
  obtain ⟨hr,hp⟩ := roots (aperture_nonneg θ (u q) (q 2) (q 3)) (show 0 < sizeAt θ q ∨ height q < 0 from hq)
  have hs : ContDiffAt ℝ ∞ (sizeAt θ) q := by unfold sizeAt aperture u; fun_prop
  have hh : ContDiffAt ℝ ∞ height q := by unfold height v base; fun_prop
  have sr := ((hh.pow 2).add (contDiffAt_const.mul hs :
    ContDiffAt ℝ ∞ (fun p => 4 * sizeAt θ p) q)).sqrt hr.ne'
  have lg := ((sr.sub hh).div_const 2).log hp.ne'
  apply ContDiffAt.contDiffWithinAt
  apply contDiffAt_pi.mpr; intro i
  fin_cases i
  · unfold decode u; simp; fun_prop
  · exact lg.neg
  · unfold decode; simp; fun_prop
  · unfold decode; simp; fun_prop

def chart (θ : ℝ) : OpenPartialHomeomorph Coordinates Coordinates where
  toFun := embed θ
  invFun := decode θ
  source := univ
  target := domain θ
  map_source' := fun {p} _ => embed_mem θ p
  map_target' := fun {_} _ => mem_univ _
  left_inv' := fun {p} _ => decode_embed θ p
  right_inv' := fun {_} h => embed_decode h
  continuousOn_toFun := (smooth_embed θ).continuous.continuousOn
  continuousOn_invFun := (smooth_decode θ).continuousOn
  open_source := isOpen_univ
  open_target := (isOpen_lt continuous_const (show Continuous (sizeAt θ) by unfold sizeAt aperture u; fun_prop)).union
    (isOpen_lt (show Continuous height by unfold height base v; fun_prop) continuous_const)

/-- Each removed ray lies strictly inside the future light cone. The same fixed
spatial end thus works for every parameter. -/
theorem exterior_mem {θ : ℝ} {q : Coordinates} (hw : |q 0| ≤ spatialRadius q / 2) :
    q ∈ domain θ := by
  by_contra hn
  change ¬ (0 < sizeAt θ q ∨ height q < 0) at hn
  push Not at hn
  have hU : u q = 1 := by
    have h := hn.1
    unfold sizeAt aperture at h
    have hp : 0 ≤ ((q 3)^2 + (Real.sin (Real.pi*(q 2)))^2) *
        (((q 3)-1)^2 + (Real.sin (Real.pi*((q 2-θ)/Real.sqrt 2)))^2) *
        (((q 3)-3)^2 + (Real.sin (Real.pi*(q 2-1/3)))^2) := by positivity
    nlinarith [sq_nonneg (u q-1)]
  have hv := hn.2
  unfold height v base at hv
  unfold u at hU
  have hr : (spatialRadius q)^2 = (q 1)^2 + (q 2)^2 + (q 3)^2 := by
    unfold spatialRadius; rw [Real.sq_sqrt (Finset.sum_nonneg (fun _ _ => sq_nonneg _))]
    simp [Fin.sum_univ_succ]; ring
  have hs : (q 0)^2 ≤ (spatialRadius q / 2)^2 := by
    simpa using pow_le_pow_left₀ (abs_nonneg _) hw 2
  nlinarith [show (q 0-q 1)*(q 0+q 1) = q 0+q 1 by rw [hU, one_mul], sq_nonneg (spatialRadius q)]

end Slit
end


open PC000042 Set Filter
open scoped ContDiff Matrix.Norms.Elementwise Topology
noncomputable section
namespace Slit

def jac (f : Coordinates → Coordinates) (x : Coordinates) : MetricMatrix :=
  LinearMap.toMatrix' (fderiv ℝ f x).toLinearMap

theorem jac_comp {g f : Coordinates → Coordinates} {p : Coordinates}
    (hg : DifferentiableAt ℝ g (f p)) (hf : DifferentiableAt ℝ f p) :
    jac (g ∘ f) p = jac g (f p) * jac f p := by
  unfold jac; rw [fderiv_comp p hg hf]; exact LinearMap.toMatrix'_comp _ _

@[simp] theorem jac_id (x : Coordinates) : jac id x = 1 := by
  simp [jac, fderiv_id]

theorem jac_congr {f g : Coordinates → Coordinates} {x : Coordinates} (he : f =ᶠ[𝓝 x] g) :
    jac f x = jac g x := by simp only [jac, he.fderiv_eq]

theorem pullback_eq (f : Coordinates → Coordinates) (g : LorentzMetric) (p : Coordinates) :
    pullback f g p = (jac f p).transpose * g.components (f p) * jac f p := by
  have h : (fun a i => fderiv ℝ f p (basisVector i) a) = jac f p := by
    ext a i; simp [jac, LinearMap.toMatrix'_apply, basisVector]
  simp only [pullback,h]

theorem diff_decode {θ : ℝ} {q : Coordinates} (h : q ∈ domain θ) : DifferentiableAt ℝ (decode θ) q :=
  ((smooth_decode θ q h).contDiffAt ((chart θ).open_target.mem_nhds h)).differentiableAt (by simp)

theorem jac_inverse (θ : ℝ) {q : Coordinates} (hq : q ∈ domain θ) :
    jac (embed θ) (decode θ q) * jac (decode θ) q = 1 := by
  rw [← jac_comp ((smooth_embed θ).differentiable (by simp) _) (diff_decode hq)]
  have he : embed θ ∘ decode θ =ᶠ[𝓝 q] id :=
    ((chart θ).open_target.eventually_mem hq).mono (fun p hp => embed_decode hp)
  rw [jac_congr he, jac_id]

def field (θ : ℝ) (p : Coordinates) :=
  (jac (embed θ) p).transpose * minkowski * jac (embed θ) p

theorem smooth_jac_joint : ContDiff ℝ ∞ (fun a : ℝ × Coordinates => jac (embed a.1) a.2) := by
  have hf : ContDiff ℝ ∞ (Function.uncurry (fun (a : ℝ × Coordinates) p => embed a.1 p)) := by
    exact ContDiff.comp (g := Function.uncurry embed)
      (f := fun a : (ℝ × Coordinates) × Coordinates => (a.1.1,a.2))
      smooth_embed_joint (by fun_prop)
  apply contDiff_pi.mpr; intro i; apply contDiff_pi.mpr; intro j
  simp only [jac, LinearMap.toMatrix'_apply]
  have h := hf.fderiv_apply (f := fun (a : ℝ × Coordinates) p => embed a.1 p)
    (g := Prod.snd) (k := fun _ => basisVector j) contDiff_snd contDiff_const (by simp : ∞ + 1 ≤ (∞:ℕ∞ω))
  exact contDiff_pi.mp h i

theorem smooth_field_joint : ContDiff ℝ ∞ (Function.uncurry field) := by
  have h (i j : Index) : ContDiff ℝ ∞ (fun a : ℝ × Coordinates => jac (embed a.1) a.2 i j) :=
    contDiff_pi.mp (contDiff_pi.mp smooth_jac_joint i) j
  apply contDiff_pi.mpr; intro i; apply contDiff_pi.mpr; intro j
  change ContDiff ℝ ∞ (fun a : ℝ × Coordinates => field a.1 a.2 i j)
  simp only [field, Matrix.mul_apply, Matrix.transpose_apply]
  fun_prop (disch := assumption)

def metric (θ : ℝ) : LorentzMetric where
  components := field θ
  smooth := ContDiff.comp (g := Function.uncurry field) (f := fun p : Coordinates => (θ,p))
    smooth_field_joint (by fun_prop)
  lorentzian p := by
    refine ⟨jac (embed θ) p, ?_, rfl⟩
    have h := jac_inverse θ (embed_mem θ p)
    rw [decode_embed] at h
    exact IsUnit.of_mul_eq_one _ (by simpa [Matrix.det_mul] using congrArg Matrix.det h)

theorem flat_on_domain {θ : ℝ} {p : Coordinates} (hp : p ∈ domain θ) :
    pullback (decode θ) (metric θ) p = minkowski := by
  rw [pullback_eq]
  change (jac (decode θ) p).transpose * ((jac (embed θ) (decode θ p)).transpose *
    minkowski * jac (embed θ) (decode θ p)) * jac (decode θ) p = _
  have hi := jac_inverse θ hp
  calc
    _ = (jac (embed θ) (decode θ p) * jac (decode θ) p).transpose * minkowski *
      (jac (embed θ) (decode θ p) * jac (decode θ) p) := by simp [Matrix.transpose_mul, Matrix.mul_assoc]
    _ = _ := by simp [hi]

private theorem minkowski_inv : minkowski⁻¹ = minkowski := by
  apply Matrix.inv_eq_right_inv
  unfold minkowski
  rw [Matrix.diagonal_mul_diagonal]
  rw [← Matrix.diagonal_one]
  congr 1
  funext i; by_cases hi : i=0 <;> simp [hi]

theorem flat_end (θ : ℝ) : HasAsymptoticallyFlatEnd (metric θ) := by
  refine ⟨(chart θ).symm,1,1/2,3/4,fun _ => 2,by norm_num,by norm_num,by norm_num,by norm_num,
    fun _ => by norm_num, smooth_decode θ, (smooth_embed θ).contDiffOn, ?_⟩
  dsimp only
  intro p _ hw
  have hp : p ∈ domain θ := exterior_mem (by linarith only [hw])
  refine ⟨hp, ?_, ?_, ?_, ?_, ?_⟩
  · intro i j n _ dirs
    have he : (fun q => pullback (decode θ) (metric θ) q i j - minkowski i j) =ᶠ[𝓝 p] 0 :=
      ((chart θ).open_target.eventually_mem hp).mono (fun q hq => by simp [flat_on_domain hq])
    change |iteratedFDeriv ℝ n (fun q => pullback (decode θ) (metric θ) q i j - minkowski i j) p
      (fun k => basisVector (dirs k))| ≤ _
    rw [(he.iteratedFDeriv (𝕜 := ℝ) n).self_of_nhds, iteratedFDeriv_zero]
    change |(0:ℝ)| ≤ _
    rw [abs_zero]
    have hR : 0 ≤ spatialRadius p := Real.sqrt_nonneg _
    positivity
  · intro i j
    change |pullback (decode θ) (metric θ) p i j| + |(pullback (decode θ) (metric θ) p)⁻¹ i j| ≤ 2
    rw [flat_on_domain hp, minkowski_inv]
    by_cases hij : i = j
    · subst j; simp [minkowski]; split <;> norm_num
    · simp [minkowski, hij]
  · change pullback (decode θ) (metric θ) p 0 0 ≤ _
    rw [flat_on_domain hp]; norm_num [minkowski]
  · change (pullback (decode θ) (metric θ) p)⁻¹ 0 0 ≤ _
    rw [flat_on_domain hp, minkowski_inv]; norm_num [minkowski]
  · intro w
    change _ ≤ ∑ i : Fin 3, ∑ j : Fin 3, pullback (decode θ) (metric θ) p i.succ j.succ * w i * w j
    rw [flat_on_domain hp]
    simp [minkowski, Matrix.diagonal_apply, Fin.sum_univ_succ]
    nlinarith [sq_nonneg (w 0), sq_nonneg (w 1), sq_nonneg (w 2)]

end Slit
end


open PC000042 Set
open scoped ContDiff Matrix.Norms.Elementwise
noncomputable section
namespace Slit

theorem continuous_metric : Continuous metric := by
  apply continuous_induced_rng.mpr
  apply continuous_pi; intro n
  apply ContinuousMap.continuous_of_continuous_uncurry
  let L := ContinuousLinearMap.inr ℝ ℝ Coordinates
  let F := Function.uncurry field
  have he (θ : ℝ) (p : Coordinates) :
      iteratedFDeriv ℝ n (field θ) p = (iteratedFDeriv ℝ n F (θ,p)).compContinuousLinearMap
        (fun _ => L) := by
    let offset : ℝ × Coordinates := (θ,0)
    let H (x : ℝ × Coordinates) := F (offset + x)
    have hH : ContDiff ℝ ∞ H := smooth_field_joint.comp (f := fun x => offset+x)
      (contDiff_const.add contDiff_id)
    have eq : field θ = H ∘ L := by
      funext q; change field θ q = field (θ + 0) (0 + q); simp
    rw [eq, L.iteratedFDeriv_comp_right hH p (by simp)]
    unfold H
    rw [iteratedFDeriv_comp_add_left]
    simp [L,offset]
  change Continuous (fun a : ℝ × Coordinates => iteratedFDeriv ℝ n (field a.1) a.2)
  simp_rw [he]
  exact (ContinuousMultilinearMap.compContinuousLinearMapL (F := MetricMatrix) (fun _ : Fin n => L)).continuous.comp
    (smooth_field_joint.continuous_iteratedFDeriv (by simp))

def family (θ : ℝ) : asymptoticallyFlat := ⟨metric θ, flat_end θ⟩
theorem continuous_family : Continuous family := continuous_metric.subtype_mk _

def offsetHom : ℤ × ℤ →+ ℝ where
  toFun z := z.1 + z.2*Real.sqrt 2
  map_zero' := by simp
  map_add' := by intro a b; simp; ring

abbrev Group := Multiplicative (ℤ × ℤ)
private instance parameterAction : MulAction Group ℝ where
  smul g x := offsetHom g.toAdd + x
  one_smul x := by change offsetHom 0 + x = x; simp
  mul_smul g h x := by
    change offsetHom (g.toAdd+h.toAdd) + x = offsetHom g.toAdd + (offsetHom h.toAdd+x)
    rw [map_add, add_assoc]

def source : PolishAction where
  G := Group
  X := ℝ
  topologicalGroup := inferInstance
  polishG := inferInstance
  polishX := inferInstance
  continuousAction := ⟨continuous_prod_of_discrete_left.mpr (fun g =>
    show Continuous (fun x : ℝ => offsetHom g.toAdd + x) from continuous_const.add continuous_id)⟩

theorem source_orbit (x y : ℝ) : y ∈ MulAction.orbit source.G (show source.X from x) ↔
    ∃ k l : ℤ, y = k + l*Real.sqrt 2 + x := by
  change (∃ g : Group, offsetHom g.toAdd + x = y) ↔ _
  constructor
  · rintro ⟨g, rfl⟩; exact ⟨g.toAdd.1, g.toAdd.2, rfl⟩
  · rintro ⟨k,l,rfl⟩; exact ⟨Multiplicative.ofAdd (k,l), rfl⟩

theorem source_ergodic : source.GenericallyErgodic := by
  have hd : Dense (AddSubgroup.closure {Real.sqrt 2, 1} : Set ℝ) :=
    dense_addSubgroupClosure_pair_iff.mpr (by simpa using irrational_sqrt_two)
  have sub : AddSubgroup.closure {Real.sqrt 2, 1} ≤ offsetHom.range := by
    rw [AddSubgroup.closure_le]
    rw [pair_subset_iff]
    exact ⟨⟨(0,1),by simp [offsetHom]⟩, ⟨(1,0),by simp [offsetHom]⟩⟩
  constructor
  · refine ⟨(0:ℝ), hd.mono ?_⟩
    intro y hy
    obtain ⟨⟨k,l⟩, rfl⟩ := sub hy
    exact (source_orbit _ _).mpr ⟨k,l, by simp [offsetHom]⟩
  · intro x
    change ℝ at x
    let _ : Countable Group := inferInstanceAs (Countable (ℤ × ℤ))
    change IsMeagre (MulAction.orbit Group x)
    have he : MulAction.orbit Group x = ⋃ g : Group, ({offsetHom g.toAdd + x} : Set ℝ) := by
      ext y; change (∃ g : Group, offsetHom g.toAdd+x=y) ↔ _
      simp only [mem_iUnion,mem_singleton_iff,eq_comm]
    rw [he]
    apply isMeagre_iUnion
    intro g
    apply IsNowhereDense.isMeagre
    simp [IsNowhereDense]

theorem rich_of_classification
    (hc : ∀ x y : ℝ, DiffeomorphEquivalent (metric x) (metric y) ↔
      ∃ k l : ℤ, y = k + l*Real.sqrt 2 + x) :
    Rich asymptoticallyFlat :=
  ⟨source, source_ergodic, family, continuous_family.borel_measurable,
    fun x y => (source_orbit x y).trans (hc x y).symm⟩

end Slit
end


open PC000042 Set Filter Matrix
open scoped ContDiff Matrix.Norms.Elementwise Topology
noncomputable section
namespace Slit

def pairing : Coordinates →L[ℝ] Coordinates →L[ℝ] ℝ := minkowski.toBilin'.toContinuousBilinearMap

theorem pairing_coords (a b : Coordinates) : pairing a b =
    -(a 0*b 0) + a 1*b 1 + a 2*b 2 + a 3*b 3 := by
  change minkowski.toBilin' a b = _
  simp [Matrix.toBilin'_apply, minkowski, Matrix.diagonal_apply, Fin.sum_univ_succ]
  ring

theorem pairing_symm (a b : Coordinates) : pairing a b = pairing b a := by
  rw [pairing_coords, pairing_coords]; ring

theorem pairing_nondegenerate {a : Coordinates} (hz : ∀ b, pairing a b = 0) : a = 0 := by
  funext i
  have hi := hz (basisVector i)
  rw [pairing_coords] at hi
  fin_cases i <;> simpa [basisVector, Pi.single_apply] using hi

def Preserves (L : Coordinates →L[ℝ] Coordinates) := ∀ a b, pairing (L a) (L b) = pairing a b

theorem preserves_of_matrix {L : Coordinates →L[ℝ] Coordinates}
    (h : (LinearMap.toMatrix' L.toLinearMap).transpose * minkowski *
      (LinearMap.toMatrix' L.toLinearMap) = minkowski) : Preserves L := by
  have he := congrArg Matrix.toBilin' h
  rw [← Matrix.toBilin'_comp] at he
  simp only [Matrix.toLin'_toMatrix'] at he
  intro a b
  exact congrArg (fun B : LinearMap.BilinForm ℝ Coordinates => B a b) he

/-- Differentiating the constant metric identity makes the Hessian skew in
its last two slots after pairing. Symmetry of the first two slots forces zero. -/
private theorem hessian_zero {S : Set Coordinates} (ho : IsOpen S) {F : Coordinates → Coordinates}
    (hs : ContDiffOn ℝ ∞ F S) (hp : ∀ q ∈ S, Preserves (fderiv ℝ F q))
    (surj : ∀ q ∈ S, Function.Surjective (fderiv ℝ F q)) {p : Coordinates} (h : p ∈ S) :
    fderiv ℝ (fderiv ℝ F) p = 0 := by
  let D := fderiv ℝ F
  let H := fderiv ℝ D p
  have sm := (hs p h).contDiffAt (ho.mem_nhds h)
  have hd : DifferentiableAt ℝ D p :=
    (sm.fderiv_right (m := 1) (by simp)).differentiableAt (by simp)
  let T (a b c : Coordinates) := pairing (H a b) (D p c)
  have sym (a b c) : T a b c = T b a c := by
    unfold T; rw [show H a b = H b a from (sm.isSymmSndFDerivAt (by simp)).eq a b]
  have dv (b : Coordinates) : HasFDerivAt (fun q => D q b) (H.flip b) p := by
    simpa using hd.hasFDerivAt.clm_apply (hasFDerivAt_const b p)
  have skew (a b c) : T a b c + T a c b = 0 := by
    have hdv := pairing.hasFDerivAt_of_bilinear (dv b) (dv c)
    have eq : (fun _ : Coordinates => pairing b c) =ᶠ[𝓝 p]
        (fun q => pairing (D q b) (D q c)) :=
      (ho.eventually_mem h).mono (fun q hq => (hp q hq b c).symm)
    have hz := (hdv.congr_of_eventuallyEq eq).unique (hasFDerivAt_const (pairing b c) p)
    have hv := congrArg (fun K : Coordinates →L[ℝ] ℝ => K a) hz
    change pairing (D p b) (H a c) + pairing (H a b) (D p c) = 0 at hv
    rw [pairing_symm (D p b)] at hv
    exact (add_comm _ _).trans hv
  apply ContinuousLinearMap.ext; intro a
  apply ContinuousLinearMap.ext; intro b
  apply pairing_nondegenerate
  intro y
  obtain ⟨c,rfl⟩ := surj p h y
  change T a b c = 0
  linarith only [skew a b c, sym a c b, skew c a b, sym c b a, skew b c a, sym b a c]

theorem affine_on_domain {θ : ℝ} {F : Coordinates → Coordinates}
    (hs : ContDiffOn ℝ ∞ F (domain θ))
    (hp : ∀ q ∈ domain θ, Preserves (fderiv ℝ F q))
    (surj : ∀ q ∈ domain θ, Function.Surjective (fderiv ℝ F q)) :
    ∃ (L : Coordinates →L[ℝ] Coordinates) (b : Coordinates),
      Preserves L ∧ Function.Surjective L ∧ ∀ q ∈ domain θ, F q = L q + b := by
  have ho := (chart θ).open_target
  have hr : domain θ = embed θ '' univ := by
    ext q
    constructor
    · intro h; exact ⟨decode θ q, mem_univ _, embed_decode h⟩
    · rintro ⟨p,_,rfl⟩; exact embed_mem θ p
  have hc : IsPreconnected (domain θ) := hr ▸ isPreconnected_univ.image _ (smooth_embed θ).continuous.continuousOn
  have hD : DifferentiableOn ℝ (fderiv ℝ F) (domain θ) := by
    intro q hq
    exact (((hs q hq).contDiffAt (ho.mem_nhds hq)).fderiv_right (m := 1)
      (by simp)).differentiableAt (by simp) |>.differentiableWithinAt
  obtain ⟨L,hL⟩ := ho.exists_is_const_of_fderiv_eq_zero hc hD
    (fun q hq => hessian_zero ho hs hp surj hq)
  have hdf (q) (hq : q ∈ domain θ) := ((hs q hq).contDiffAt (ho.mem_nhds hq)).differentiableAt (by simp)
  have hdelta : DifferentiableOn ℝ (fun q => F q - L q) (domain θ) := fun q hq =>
    ((hdf q hq).sub L.differentiableAt).differentiableWithinAt
  obtain ⟨b,hb⟩ := ho.exists_is_const_of_fderiv_eq_zero hc hdelta (by
    intro q hq
    change fderiv ℝ (fun q => F q - L q) q = 0
    rw [fderiv_fun_sub (hdf q hq) L.differentiableAt, L.fderiv, hL q hq, sub_self])
  have h0 := embed_mem θ 0
  refine ⟨L,b,hL _ h0 ▸ hp _ h0,hL _ h0 ▸ surj _ h0,?_⟩
  intro q hq; rw [← hb q hq]; abel

end Slit
end


open PC000042 Set Filter Matrix
open scoped ContDiff Matrix.Norms.Elementwise Manifold Topology
noncomputable section
namespace Slit

theorem preserves_injective {L : Coordinates →L[ℝ] Coordinates} (h : Preserves L) :
    Function.Injective L := by
  intro x y he
  apply sub_eq_zero.mp
  apply pairing_nondegenerate; intro b
  rw [← h, map_sub, he, sub_self, map_zero, _root_.zero_apply]

theorem preserves_iff_matrix (L : Coordinates →L[ℝ] Coordinates) :
    Preserves L ↔ (LinearMap.toMatrix' L.toLinearMap).transpose * minkowski *
      LinearMap.toMatrix' L.toLinearMap = minkowski := by
  refine ⟨?_,preserves_of_matrix⟩
  intro h
  apply Matrix.toBilin'.injective
  rw [← Matrix.toBilin'_comp]
  simp only [Matrix.toLin'_toMatrix']
  apply LinearMap.ext; intro x
  apply LinearMap.ext; intro y
  exact h x y

def Compatible (θ φ : ℝ) (L : Coordinates →L[ℝ] Coordinates) (b : Coordinates) :=
  Preserves L ∧ ∀ q, q ∈ domain θ ↔ L q + b ∈ domain φ

private theorem jac_sandwich (A B G : MetricMatrix) :
    (A*B).transpose * G * (A*B) = B.transpose * (A.transpose * G * A) * B := by
  simp [Matrix.transpose_mul, Matrix.mul_assoc]

theorem compatible_of_equivalent {θ φ : ℝ} (h : DiffeomorphEquivalent (metric θ) (metric φ)) :
    ∃ L b, Compatible θ φ L b := by
  obtain ⟨f,hf⟩ := h
  let H := embed φ ∘ f
  let F := H ∘ decode θ
  have hH : ContDiff ℝ ∞ H := (smooth_embed φ).comp f.contDiff
  have hF : ContDiffOn ℝ ∞ F (domain θ) := hH.comp_contDiffOn (smooth_decode θ)
  have iso (p : Coordinates) : (jac H p).transpose * minkowski * jac H p = field θ p := by
    have hv := congrFun hf p
    rw [pullback_eq] at hv
    rw [show jac H p = _ from jac_comp ((smooth_embed φ).differentiable (by simp) _)
      (f.contDiff.differentiable (by simp) p), jac_sandwich]
    exact hv
  have pres (q) (hq : q ∈ domain θ) : Preserves (fderiv ℝ F q) := by
    apply preserves_of_matrix
    change (jac F q).transpose * minkowski * jac F q = _
    rw [show jac F q = _ from jac_comp (hH.differentiable (by simp) _) (diff_decode hq),
      jac_sandwich, iso]
    exact (pullback_eq (decode θ) (metric θ) q).symm.trans (flat_on_domain hq)
  obtain ⟨L,b,hL,_,hlin⟩ := affine_on_domain hF pres (fun q hq =>
    LinearMap.surjective_of_injective (f := (fderiv ℝ F q).toLinearMap) (preserves_injective (pres q hq)))
  refine ⟨L,b,hL,fun q => ⟨fun hq => hlin q hq ▸ embed_mem φ (f (decode θ q)), ?_⟩⟩
  intro hq
  let x := embed θ (f.symm (decode φ (L q+b)))
  have hx : x ∈ domain θ := embed_mem θ _
  have he : F x = L q+b := by
    unfold F H x; simp [Function.comp_def, decode_embed, embed_decode hq]
  have eq := preserves_injective hL (add_right_cancel ((hlin x hx).symm.trans he))
  exact eq ▸ hx

/-- An affine Lorentz transformation between the model domains induces an
equivalence of the metrics on the global coordinate spaces. -/
theorem equivalent_of_compatible {θ φ : ℝ} {L : Coordinates →L[ℝ] Coordinates} {b : Coordinates}
    (h : Compatible θ φ L b) : DiffeomorphEquivalent (metric θ) (metric φ) := by
  let e := ContinuousLinearEquiv.ofBijective L
    (LinearMap.ker_eq_bot.mpr (preserves_injective h.1))
    (LinearMap.range_eq_top.mpr (LinearMap.surjective_of_injective (f := L.toLinearMap) (preserves_injective h.1)))
  let T (q : Coordinates) := L q+b
  let U (q : Coordinates) := e.symm (q-b)
  have ut (q) : U (T q) = q := by
    change e.symm (L q+b-b) = q
    rw [add_sub_cancel_right]
    exact e.symm_apply_apply q
  have tu (q) : T (U q) = q := by
    change e (e.symm (q-b)) + b = q
    simp
  have fw (q) (hq : q ∈ domain θ) : T q ∈ domain φ := (h.2 q).mp hq
  have bw (q) (hq : q ∈ domain φ) : U q ∈ domain θ := by
    apply (h.2 _).mpr
    change T (U q) ∈ domain φ
    rwa [tu]
  let f := decode φ ∘ T ∘ embed θ
  let g := decode θ ∘ U ∘ embed φ
  have hT : ContDiff ℝ ∞ T := L.contDiff.add contDiff_const
  have hU : ContDiff ℝ ∞ U := e.symm.contDiff.comp (contDiff_id.sub contDiff_const)
  have sf : ContDiff ℝ ∞ f := (smooth_decode φ).comp_contDiff (hT.comp (smooth_embed θ))
    (fun q => fw _ (embed_mem θ q))
  have sg : ContDiff ℝ ∞ g := (smooth_decode θ).comp_contDiff (hU.comp (smooth_embed φ))
    (fun q => bw _ (embed_mem φ q))
  let d : Coordinates ≃ₘ[ℝ] Coordinates :=
    { toFun := f
      invFun := g
      left_inv := fun q => by simp [g,f,Function.comp_def, embed_decode (fw _ (embed_mem θ q)),ut,decode_embed]
      right_inv := fun q => by simp [g,f,Function.comp_def, embed_decode (bw _ (embed_mem φ q)),tu,decode_embed]
      contMDiff_toFun := sf.contMDiff
      contMDiff_invFun := sg.contMDiff }
  refine ⟨d,?_⟩
  funext p
  rw [pullback_eq]
  change (jac f p).transpose * field φ (f p) * jac f p = field θ p
  have eq : embed φ ∘ f = T ∘ embed θ := by
    funext q; exact embed_decode (fw _ (embed_mem θ q))
  have de := congrArg (fun a => jac a p) eq
  change jac (embed φ ∘ f) p = jac (T ∘ embed θ) p at de
  rw [jac_comp ((smooth_embed φ).differentiable (by simp) _) (sf.differentiable (by simp) _),
    jac_comp (hT.differentiable (by simp) _) ((smooth_embed θ).differentiable (by simp) _)] at de
  have dT (q) : jac T q = LinearMap.toMatrix' L.toLinearMap := by
    unfold T jac
    rw [(L.hasFDerivAt.add_const b).fderiv]
  unfold field
  rw [← jac_sandwich, de, jac_sandwich, dT, (preserves_iff_matrix L).mp h.1]

end Slit
end


open PC000042 Set
noncomputable section
namespace Slit

def Marked (θ y z : ℝ) : Prop :=
  (z=0 ∧ ∃ n : ℤ, y=n) ∨ (z=1 ∧ ∃ n : ℤ, y=θ+n*Real.sqrt 2) ∨
    (z=3 ∧ ∃ n : ℤ, y=1/3+n)

private theorem sin_grid (y : ℝ) : Real.sin (Real.pi*y)=0 ↔ ∃ n : ℤ, y=n := by
  rw [Real.sin_eq_zero_iff]
  constructor
  · rintro ⟨n,hn⟩
    exact ⟨n,mul_left_cancel₀ Real.pi_ne_zero (by linarith only [hn])⟩
  · rintro ⟨n,rfl⟩; exact ⟨n,mul_comm ..⟩

private theorem squares_zero (x y : ℝ) : x^2+y^2=0 ↔ x=0 ∧ y=0 := by
  constructor
  · intro h; constructor <;> nlinarith [sq_nonneg x, sq_nonneg y]
  · rintro ⟨rfl,rfl⟩; norm_num

theorem removed {θ : ℝ} {q : Coordinates} :
    q ∉ domain θ ↔ u q=1 ∧ Marked θ (q 2) (q 3) ∧ base (q 2) (q 3) ≤ v q := by
  have az (U y z : ℝ) : aperture θ U y z = 0 ↔ U=1 ∧ Marked θ y z := by
    unfold aperture Marked
    have pos : 0 ≤ (z^2+(Real.sin (Real.pi*y))^2) *
      ((z-1)^2+(Real.sin (Real.pi*((y-θ)/Real.sqrt 2)))^2) *
      ((z-3)^2+(Real.sin (Real.pi*(y-1/3)))^2) := by positivity
    rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) pos]
    simp only [mul_eq_zero, squares_zero, sin_grid, pow_eq_zero_iff (by decide : 2 ≠ 0),
      sub_eq_zero]
    have mid : (∃ n : ℤ, (y-θ)/Real.sqrt 2=n) ↔ ∃ n : ℤ, y=θ+n*Real.sqrt 2 := by
      apply exists_congr; intro n
      rw [div_eq_iff (by positivity : Real.sqrt 2 ≠ 0)]
      constructor <;> intro h <;> linarith
    have top : (∃ n : ℤ, y-1/3=n) ↔ ∃ n : ℤ, y=1/3+n := by
      apply exists_congr; intro n; constructor <;> intro h <;> linarith
    rw [mid,top,or_assoc]
  change ¬ (0 < aperture θ (u q) (q 2) (q 3) ∨ v q-base (q 2) (q 3)<0) ↔ _
  rw [not_or,not_lt,not_lt,sub_nonneg,
    show aperture θ (u q) (q 2) (q 3) ≤ 0 ↔ aperture θ (u q) (q 2) (q 3)=0 from
      ⟨fun h => le_antisymm h (aperture_nonneg ..),fun h => h.le⟩,az,and_assoc]

def distSq (a b c d : ℝ) := (a-c)^2+(b-d)^2

private theorem interval_eq {p q : Coordinates} (h : u p = u q) :
    pairing (p-q) (p-q) = distSq (p 2) (p 3) (q 2) (q 3) := by
  have eq : p 0-q 0=p 1-q 1 := by dsimp [u] at h; linarith
  simp only [pairing_coords,Pi.sub_apply,eq,distSq]; ring

def endpoint (y z : ℝ) := ambient 1 (base y z) y z

theorem planar_maps {θ φ : ℝ} {L b} (hc : Compatible θ φ L b) :
    ∃ Y Z : ℝ → ℝ → ℝ,
      (∀ y z, Marked θ y z → Marked φ (Y y z) (Z y z)) ∧
      ∀ y z c d, Marked θ y z → Marked θ c d →
        distSq (Y y z) (Z y z) (Y c d) (Z c d) = distSq y z c d := by
  let T (q : Coordinates) := L q+b
  have rm {y z} (hm : Marked θ y z) : T (endpoint y z) ∉ domain φ := by
    apply (hc.2 _).not.mp
    apply removed.mpr
    exact ⟨u_ambient ..,hm,le_of_eq (v_ambient ..).symm⟩
  refine ⟨fun y z => T (endpoint y z) 2,fun y z => T (endpoint y z) 3,
    fun _ _ h => (removed.mp (rm h)).2.1,?_⟩
  intro y z c d h h'
  have hu := (removed.mp (rm h)).1.trans (removed.mp (rm h')).1.symm
  rw [← interval_eq hu]
  have dif (p q) : T p - T q = L (p-q) := by unfold T; rw [map_sub]; abel
  rw [dif,hc.1]
  exact interval_eq (p := endpoint y z) (q := endpoint c d)
    ((u_ambient ..).trans (u_ambient ..).symm)

end Slit
end


open PC000042
noncomputable section
namespace Slit

private theorem rows {θ y z : ℝ} (h : Marked θ y z) : z=0 ∨ z=1 ∨ z=3 := by
  rcases h with h|h|h
  · exact Or.inl h.1
  · exact Or.inr (Or.inl h.1)
  · exact Or.inr (Or.inr h.1)

private theorem horizontal {a b c d e f : ℝ}
    (hb : b=0 ∨ b=1 ∨ b=3) (hd : d=0 ∨ d=1 ∨ d=3) (hf : f=0 ∨ f=1 ∨ f=3)
    (h1 : distSq c d a b=1) (h4 : distSq e f a b=16) (h3 : distSq e f c d=9) :
    d=b ∧ (c=a+1 ∨ c=a-1) := by
  unfold distSq at *
  have hz : (e-a-4*(c-a))^2+(f-b-4*(d-b))^2=0 := by
    linear_combination 12*h1-3*h4+4*h3
  have hline : f-b-4*(d-b)=0 := by nlinarith only [hz,sq_nonneg (e-a-4*(c-a)),sq_nonneg (f-b-4*(d-b))]
  have eq : d=b := by
    rcases hb with hb|hb|hb <;> rcases hd with hd|hd|hd <;> rcases hf with hf|hf|hf <;> linarith only [hb,hd,hf,hline]
  refine ⟨eq,?_⟩
  rw [eq] at h1
  have hp : (c-a-1)*(c-a+1)=0 := by nlinarith only [h1]
  rcases mul_eq_zero.mp hp with h|h
  · left; linarith
  · right; linarith

private theorem planar_classification {θ φ : ℝ} (Y Z : ℝ → ℝ → ℝ)
    (maps : ∀ y z, Marked θ y z → Marked φ (Y y z) (Z y z))
    (iso : ∀ y z c d, Marked θ y z → Marked θ c d →
      distSq (Y y z) (Z y z) (Y c d) (Z c d)=distSq y z c d) :
    ∃ k l : ℤ, φ=k+l*Real.sqrt 2+θ := by
  have bottom (n : ℤ) : Marked θ n 0 := Or.inl ⟨rfl,n,rfl⟩
  have h0 : Marked θ 0 0 := by simpa using bottom 0
  have h1 : Marked θ 1 0 := by simpa using bottom 1
  have h4 : Marked θ 4 0 := by simpa using bottom 4
  have hm : Marked θ θ 1 := Or.inr (Or.inl ⟨rfl,0,by simp⟩)
  have ht : Marked θ (1/3) 3 := Or.inr (Or.inr ⟨rfl,0,by simp⟩)
  obtain ⟨hd,hs⟩ := horizontal (rows (maps _ _ h0)) (rows (maps _ _ h1)) (rows (maps _ _ h4))
    (by simpa [distSq] using iso _ _ _ _ h1 h0)
    (by convert iso _ _ _ _ h4 h0 using 1; norm_num [distSq])
    (by convert iso _ _ _ _ h4 h1 using 1; norm_num [distSq])
  have coord {s : ℝ} (hs : Y 1 0=Y 0 0+s) (hsgn : s=1 ∨ s= -1)
      {y z} (h : Marked θ y z) :
      Y y z=Y 0 0+s*y ∧ (Z y z-Z 0 0)^2=z^2 := by
    have hA := iso _ _ _ _ h h0
    have hB := iso _ _ _ _ h h1
    rw [hd,hs] at hB
    unfold distSq at hA hB
    have eq : Y y z=Y 0 0+s*y := by
      rcases hsgn with rfl|rfl <;> nlinarith only [hA,hB]
    refine ⟨eq,?_⟩
    rw [eq] at hA
    rcases hsgn with rfl|rfl <;> nlinarith only [hA]
  obtain ⟨s,hsgn,hstep⟩ : ∃ s : ℝ, (s=1 ∨ s= -1) ∧ Y 1 0=Y 0 0+s := by
    rcases hs with h|h
    · exact ⟨1,Or.inl rfl,h⟩
    · exact ⟨-1,Or.inr rfl,by linarith only [h]⟩
  have cc := fun {y z} (h : Marked θ y z) => coord hstep hsgn h
  have hb : Z 0 0=0 := by
    have em := (cc hm).2
    have et := (cc ht).2
    rcases rows (maps _ _ h0) with h|h|h
    · exact h
    · rw [h] at et
      rcases rows (maps _ _ ht) with ht|ht|ht <;> rw [ht] at et <;> norm_num at et
    · rw [h] at em
      rcases rows (maps _ _ hm) with hm|hm|hm <;> rw [hm] at em <;> norm_num at em
  have fixZ {y z} (h : Marked θ y z) : Z y z=z := by
    have e := (cc h).2
    rw [hb,sub_zero] at e
    rcases rows h with hz|hz|hz <;> rcases rows (maps _ _ h) with hZ|hZ|hZ <;>
      rw [hZ,hz] at e ⊢ <;> norm_num at *
  obtain ⟨k,hk⟩ : ∃ k : ℤ, Y 0 0=k := by
    simpa [Marked,hb] using maps _ _ h0
  obtain ⟨i,hi⟩ : ∃ i : ℤ, Y (1/3) 3=1/3+i := by
    have m := maps _ _ ht
    unfold Marked at m
    rw [fixZ ht] at m
    norm_num at m
    simpa using m
  obtain ⟨j,hj⟩ : ∃ j : ℤ, Y θ 1=φ+j*Real.sqrt 2 := by
    simpa [Marked,fixZ hm] using maps _ _ hm
  have pos : s=1 := by
    rcases hsgn with h|h
    · exact h
    · have e := (cc ht).1
      rw [h,hk,hi] at e
      have bad : (3 : ℝ)*((k : ℝ)-i)=2 := by linarith only [e]
      have bad' : (3 : ℤ)*(k-i)=2 := by exact_mod_cast bad
      omega
  refine ⟨k,-j,?_⟩
  have e := (cc hm).1
  rw [pos,hk,hj] at e
  push_cast; linarith only [e]

theorem necessary {θ φ : ℝ} (h : DiffeomorphEquivalent (metric θ) (metric φ)) :
    ∃ k l : ℤ, φ=k+l*Real.sqrt 2+θ := by
  obtain ⟨_,_,hc⟩ := compatible_of_equivalent h
  obtain ⟨Y,Z,hm,hi⟩ := planar_maps hc
  exact planar_classification Y Z hm hi
end Slit
end


open PC000042
noncomputable section
namespace Slit

def rotate (k : ℝ) (p : Coordinates) : Coordinates :=
  ambient (u p) (v p+2*k*p 2+k^2*u p) (p 2+k*u p) (p 3)

def nullRotation (k : ℝ) : Coordinates →L[ℝ] Coordinates :=
  LinearMap.toContinuousLinearMap
    { toFun := rotate k
      map_add' := by
        intro p q; funext i
        fin_cases i <;> simp [rotate,ambient,u,v] <;> ring
      map_smul' := by
        intro r p; funext i
        fin_cases i <;> simp [rotate,ambient,u,v] <;> ring }

theorem rotation_preserves (k : ℝ) : Preserves (nullRotation k) := by
  intro p q
  change pairing (rotate k p) (rotate k q)=pairing p q
  rw [pairing_coords,pairing_coords]
  simp [rotate,ambient,u,v]; ring

private theorem shift_marked {θ φ y z : ℝ} (k l : ℤ) (he : φ=k+l*Real.sqrt 2+θ) :
    Marked θ y z ↔ Marked φ (y+k) z := by
  constructor
  · rintro (⟨h,n,hn⟩|⟨h,n,hn⟩|⟨h,n,hn⟩)
    · exact Or.inl ⟨h,n+k,by push_cast; linarith only [hn]⟩
    · exact Or.inr (Or.inl ⟨h,n-l,by push_cast; linarith only [hn,he]⟩)
    · exact Or.inr (Or.inr ⟨h,n+k,by push_cast; linarith only [hn]⟩)
  · rintro (⟨h,n,hn⟩|⟨h,n,hn⟩|⟨h,n,hn⟩)
    · exact Or.inl ⟨h,n-k,by push_cast; linarith only [hn]⟩
    · exact Or.inr (Or.inl ⟨h,n+l,by push_cast; linarith only [hn,he]⟩)
    · exact Or.inr (Or.inr ⟨h,n-k,by push_cast; linarith only [hn]⟩)

theorem sufficient {θ φ : ℝ} (k l : ℤ) (he : φ=k+l*Real.sqrt 2+θ) :
    DiffeomorphEquivalent (metric θ) (metric φ) := by
  apply equivalent_of_compatible (L := nullRotation k) (b := 0)
  refine ⟨rotation_preserves _,fun q => ?_⟩
  rw [add_zero, ← not_iff_not, removed, removed]
  change _ ↔ u (rotate k q)=1 ∧ Marked φ (rotate k q 2) (rotate k q 3) ∧
    base (rotate k q 2) (rotate k q 3) ≤ v (rotate k q)
  have hu : u (rotate k q)=u q := u_ambient ..
  have hv : v (rotate k q)=v q+2*k*q 2+(k:ℝ)^2*u q := v_ambient ..
  rw [hu,hv]
  by_cases h : u q=1
  · simp only [h,true_and,mul_one]
    change _ ↔ Marked φ (q 2+k*u q) (q 3) ∧ base (q 2+k*u q) (q 3) ≤ _
    rw [h,mul_one,← shift_marked k l he]
    apply and_congr_right; intro _
    unfold base; constructor <;> intro ha <;> nlinarith only [ha]
  · simp [h]

theorem general_rich : Rich asymptoticallyFlat := by
  apply rich_of_classification
  intro x y
  exact ⟨necessary,fun ⟨k,l,h⟩ => sufficient k l h⟩

end Slit
end


open PC000042 Matrix
open scoped ContDiff Matrix.Norms.Elementwise
noncomputable section
namespace Slit.Vacuum

abbrev Scalar := Coordinates → ℝ
def D (i : Index) (f : Scalar) (p : Coordinates) := coordinateDerivative f i p
def δ (i j : Index) : ℝ := if i=j then 1 else 0

theorem smoothD {f : Scalar} (h : ContDiff ℝ ∞ f) (i : Index) : ContDiff ℝ ∞ (D i f) :=
  (h.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

theorem commute {f : Scalar} (h : ContDiff ℝ ∞ f) (i j : Index) : D i (D j f)=D j (D i f) := by
  funext p
  have hd := ((h.fderiv_right (m := ∞) (by simp)).differentiable (by simp) p).hasFDerivAt
  have evalD (l m : Index) : D l (D m f) p =
      fderiv ℝ (fderiv ℝ f) p (basisVector l) (basisVector m) := by
    unfold D coordinateDerivative
    rw [(hd.clm_apply (hasFDerivAt_const (basisVector m) p)).fderiv]
    simp
  rw [evalD,evalD]
  exact (h.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _

theorem dcoord (i j : Index) (p : Coordinates) : D i (fun q => q j) p=δ j i := by
  change ((fderiv ℝ (⇑(ContinuousLinearMap.proj j : Coordinates →L[ℝ] ℝ)) p) (basisVector i))=_
  rw [ContinuousLinearMap.fderiv]
  simp [basisVector,δ,Pi.single_apply,eq_comm]

theorem daffine {f g : Scalar} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (a b c : ℝ) (i : Index) (p : Coordinates) :
    D i (fun q => a*f q+b*g q+c) p = a*D i f p+b*D i g p := by
  have h := ((((hf.differentiable (by simp) p).hasFDerivAt.const_mul a).add
    ((hg.differentiable (by simp) p).hasFDerivAt.const_mul b)).add_const c).fderiv
  exact congrArg (fun L : Coordinates →L[ℝ] ℝ => L (basisVector i)) h

def V (θ : ℝ) (p : Coordinates) := v (embed θ p)

theorem smoothV (θ : ℝ) : ContDiff ℝ ∞ (V θ) :=
  (show ContDiff ℝ ∞ v by unfold v; fun_prop).comp (smooth_embed θ)

theorem jac_entry (θ : ℝ) (p : Coordinates) (a i : Index) :
    jac (embed θ) p a i =
      ![(D i (V θ) p+δ 0 i)/2,(D i (V θ) p-δ 0 i)/2,δ 2 i,δ 3 i] a := by
  have e : jac (embed θ) p a i = D i (fun q => embed θ q a) p := by
    unfold jac D coordinateDerivative
    rw [fderiv_apply ((smooth_embed θ).differentiable (by simp) p)]
    rfl
  rw [e]; fin_cases a
  · have h : (fun q => embed θ q 0)=(fun q : Coordinates => (1/2)*V θ q+(1/2)*q 0+0) := by
      funext q; unfold V embed; rw [v_ambient]; simp [ambient]; ring
    change D i (fun q => embed θ q 0) p = (D i (V θ) p+δ 0 i)/2
    rw [h,daffine (smoothV θ) (by fun_prop),dcoord]; ring
  · have h : (fun q => embed θ q 1)=(fun q : Coordinates => (1/2)*V θ q+(-1/2)*q 0+0) := by
      funext q; unfold V embed; rw [v_ambient]; simp [ambient]; ring
    change D i (fun q => embed θ q 1) p = (D i (V θ) p-δ 0 i)/2
    rw [h,daffine (smoothV θ) (by fun_prop),dcoord]; ring
  · exact dcoord i 2 p
  · exact dcoord i 3 p

theorem metric_entry (θ : ℝ) (p : Coordinates) (i j : Index) :
    (metric θ).components p i j =
      (-δ 0 i/2)*D j (V θ) p+(-δ 0 j/2)*D i (V θ) p+(δ 2 i*δ 2 j+δ 3 i*δ 3 j) := by
  change ((jac (embed θ) p).transpose * minkowski * jac (embed θ) p) i j=_
  simp [Matrix.mul_apply,Matrix.transpose_apply,minkowski,Fin.sum_univ_succ,
    Matrix.diagonal_apply,jac_entry]
  ring

theorem metric_deriv (θ : ℝ) (p : Coordinates) (i j k : Index) :
    D k (fun q => (metric θ).components q i j) p =
      (-δ 0 i/2)*D k (D j (V θ)) p+(-δ 0 j/2)*D k (D i (V θ)) p := by
  simp only [metric_entry]; apply daffine <;> apply smoothD <;> exact smoothV θ

private theorem unitMetric (θ : ℝ) (p : Coordinates) : IsUnit ((metric θ).components p).det := by
  obtain ⟨A,hu,he⟩ := (metric θ).lorentzian p
  rw [← he,Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose]
  apply IsUnit.mul _ hu
  apply hu.mul
  norm_num [minkowski,Matrix.det_diagonal,Fin.prod_univ_succ]

theorem inverse_column (θ : ℝ) (p : Coordinates) (a : Index) :
    ((metric θ).components p)⁻¹ a 0 * (-(D 1 (V θ) p)/2) = δ a 1 := by
  have h := congrArg (fun A : MetricMatrix => A a 1)
    (Matrix.nonsing_inv_mul ((metric θ).components p) (unitMetric θ p))
  simp only [Matrix.mul_apply,Matrix.one_apply,Fin.sum_univ_succ] at h
  simp only [metric_entry] at h
  norm_num [δ] at h ⊢
  linarith only [h]

theorem regular (θ : ℝ) (p : Coordinates) : D 1 (V θ) p ≠ 0 := by
  intro e
  have h := inverse_column θ p 1
  simp [δ,e] at h

theorem gamma (θ : ℝ) (a i j : Index) (p : Coordinates) :
    christoffel (metric θ) a i j p =
      δ a 1 * D j (D i (V θ)) p / D 1 (V θ) p := by
  have h (k : Index) : D i (fun q => (metric θ).components q k j) p +
      D j (fun q => (metric θ).components q k i) p -
      D k (fun q => (metric θ).components q i j) p = -δ 0 k * D j (D i (V θ)) p := by
    simp only [metric_deriv]
    rw [commute (smoothV θ) i j,commute (smoothV θ) i k,commute (smoothV θ) j k]
    ring
  unfold christoffel
  change 1/2 * ∑ k, ((metric θ).components p)⁻¹ a k *
    (D i _ p+D j _ p-D k _ p) = _
  simp_rw [h]
  rw [Fin.sum_univ_succ]
  simp [Fin.sum_univ_succ,δ] at *
  apply (eq_div_iff (regular θ p)).mpr
  have col := inverse_column θ p a
  unfold δ at col
  by_cases ha : a=1 <;> simp only [ha,ite_false,ite_true] at col ⊢ <;>
    linear_combination (D j (D i (V θ)) p)*col

def B (θ : ℝ) (i j : Index) : Scalar := D j (D i (V θ)) / D 1 (V θ)

theorem smoothB (θ : ℝ) (i j : Index) : ContDiff ℝ ∞ (B θ i j) :=
  (smoothD (smoothD (smoothV θ) i) j).div (smoothD (smoothV θ) 1) (regular θ)

theorem productB (θ : ℝ) (i j : Index) : B θ i j * D 1 (V θ) = D j (D i (V θ)) := by
  funext p; exact div_mul_cancel₀ _ (regular θ p)

theorem derivativeB (θ : ℝ) (i j k : Index) (p : Coordinates) :
    B θ i j p * D k (D 1 (V θ)) p + D 1 (V θ) p * D k (B θ i j) p =
      D k (D j (D i (V θ))) p := by
  rw [← productB θ i j]
  have eq := (((smoothB θ i j).differentiable (by simp) p).hasFDerivAt.mul
    ((smoothD (smoothV θ) 1).differentiable (by simp) p).hasFDerivAt).fderiv
  exact (congrArg (fun L : Coordinates →L[ℝ] ℝ => L (basisVector k)) eq).symm

theorem flat_identity (θ : ℝ) (i j : Index) (p : Coordinates) :
    D 1 (B θ i j) p-D j (B θ i 1) p+
      (B θ 1 1 p*B θ i j p-B θ j 1 p*B θ i 1 p)=0 := by
  have h := derivativeB θ i j 1 p
  have h' := derivativeB θ i 1 j p
  rw [commute (smoothD (smoothV θ) i) 1 j] at h
  rw [commute (smoothV θ) j 1] at h'
  have h11 := congrFun (productB θ 1 1) p
  have hj1 := congrFun (productB θ j 1) p
  rw [← h11] at h
  rw [← hj1] at h'
  simp only [Pi.mul_apply] at h h'
  apply mul_left_cancel₀ (regular θ p)
  linear_combination h-h'

theorem gamma_fun (θ : ℝ) (a i j : Index) :
    christoffel (metric θ) a i j = fun q => δ a 1 * B θ i j q := by
  funext p; rw [gamma]; exact mul_div_assoc ..

theorem dgamma (θ : ℝ) (a i j k : Index) (p : Coordinates) :
    coordinateDerivative (christoffel (metric θ) a i j) k p = δ a 1 * D k (B θ i j) p := by
  rw [gamma_fun]
  have eq := (((smoothB θ i j).differentiable (by simp) p).hasFDerivAt.const_mul (δ a 1)).fderiv
  exact congrArg (fun L : Coordinates →L[ℝ] ℝ => L (basisVector k)) eq

theorem ricci_zero (θ : ℝ) (i j : Index) (p : Coordinates) : ricci (metric θ) i j p=0 := by
  unfold ricci
  simp only [dgamma]
  simp only [gamma_fun,Fin.sum_univ_succ,δ]
  norm_num
  exact flat_identity θ i j p

def vacuumFamily (θ : ℝ) : asymptoticallyFlatVacuum :=
  ⟨metric θ,flat_end θ,ricci_zero θ⟩

theorem vacuum_rich : Rich asymptoticallyFlatVacuum := by
  have c : Continuous vacuumFamily := continuous_metric.subtype_mk _
  refine ⟨source,source_ergodic,vacuumFamily,c.borel_measurable,fun x y => ?_⟩
  exact (source_orbit x y).trans ⟨fun ⟨k,l,h⟩ => sufficient k l h,necessary⟩

end Slit.Vacuum
end

theorem PC000042.asymptoticallyFlat_is_rich :
    PC000042.Rich PC000042.asymptoticallyFlat := Slit.general_rich

theorem PC000042.asymptoticallyFlatVacuum_is_rich :
    PC000042.Rich PC000042.asymptoticallyFlatVacuum := Slit.Vacuum.vacuum_rich
