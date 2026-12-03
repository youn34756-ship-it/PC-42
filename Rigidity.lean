import FlatFamily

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

#print axioms affine_on_domain
end Slit
