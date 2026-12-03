import FlatFamily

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

#print axioms rich_of_classification
end Slit
