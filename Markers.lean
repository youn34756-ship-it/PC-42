import DomainEquivalence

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
