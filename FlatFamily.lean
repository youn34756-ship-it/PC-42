import SlitChart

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

#print axioms flat_end
end Slit
