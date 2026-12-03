import Markers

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
    (by convert iso _ _ _ _ h4 h0 using 1 <;> norm_num [distSq])
    (by convert iso _ _ _ _ h4 h1 using 1 <;> norm_num [distSq])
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
