import Classification
import Parameter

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

#print axioms general_rich
end Slit
