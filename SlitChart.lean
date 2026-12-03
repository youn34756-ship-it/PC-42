import Challenge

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

#print axioms exterior_mem
#print axioms chart
end Slit
