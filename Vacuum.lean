import NullRotation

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

#print axioms vacuum_rich
end Slit.Vacuum
