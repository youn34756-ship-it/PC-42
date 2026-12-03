import Rigidity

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

#print axioms compatible_of_equivalent
#print axioms equivalent_of_compatible
end Slit
