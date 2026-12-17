import Landau.TaylorAlgebra
import Landau.InverseJets
import Mathlib.Analysis.Analytic.Order

namespace Landau.TaylorSubstitution

open Set Metric Filter PowerSeries TaylorAlgebra
open scoped BigOperators Topology
noncomputable section

def jet (f : ℂ → ℂ) : ℂ⟦X⟧ := PowerSeries.mk (c f)

@[simp] theorem jet_coeff (f : ℂ → ℂ) (n : ℕ) :
    coeff n (jet f) = c f n := PowerSeries.coeff_mk _ _

theorem jet_mul (f g : ℂ → ℂ)
    (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) :
    jet (f*g) = jet f*jet g := by
  ext n
  rw [jet_coeff,PowerSeries.coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => coeff i (jet f)*coeff j (jet g)) n]
  simp only [jet_coeff]
  exact product f g n hf.contDiffAt hg.contDiffAt

theorem jet_pow (f : ℂ → ℂ) (hf : AnalyticAt ℂ f 0) (k : ℕ) :
    jet (f^k) = jet f^k := by
  induction k with
  | zero =>
    ext n
    cases n with
    | zero => simp [coefficient_zero]
    | succ n => simp [c,CauchyCoefficients.coefficient,iteratedDeriv_succ']
  | succ k ih =>
    rw [pow_succ,pow_succ,jet_mul _ _ (hf.pow k) hf,ih]

theorem coeff_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ → ℂ)
    (hf : ∀ i ∈ s, AnalyticAt ℂ (f i) 0) (n : ℕ) :
    c (fun w => ∑ i ∈ s, f i w) n = ∑ i ∈ s, c (f i) n := by
  unfold c CauchyCoefficients.coefficient
  rw [iteratedDeriv_fun_sum (fun i hi => (hf i hi).contDiffAt),Finset.sum_div]

theorem coeff_const_mul (a : ℂ) (f : ℂ → ℂ) (n : ℕ) :
    c (fun w => a*f w) n = a*c f n := by
  unfold c CauchyCoefficients.coefficient
  rw [iteratedDeriv_const_mul_field]
  ring

theorem coeff_add (f g : ℂ → ℂ) (n : ℕ)
    (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) :
    c (f+g) n = c f n+c g n := by
  unfold c CauchyCoefficients.coefficient
  rw [iteratedDeriv_add hf.contDiffAt hg.contDiffAt]
  ring

theorem high_power_zero (f : ℂ → ℂ) (hf : AnalyticAt ℂ f 0)
    (hf0 : f 0 = 0) (k n : ℕ) (hn : n < k) :
    c (f^k) n = 0 := by
  have h0 : (jet f).constantCoeff = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,jet_coeff,coefficient_zero,hf0]
  rw [←jet_coeff,jet_pow f hf k]
  exact coeff_of_lt_order n ((ENat.natCast_lt_natCast.mpr hn).trans_le
    (le_order_pow_of_constantCoeff_eq_zero k h0))

/-- The actual composition identity. Truncate only the Taylor jet
being extracted, not the analytic function; the remaining analytic
factor is multiplied by g^(n+1) and has exactly zero nth coefficient. -/
theorem jet_comp (f g : ℂ → ℂ)
    (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) (hg0 : g 0 = 0) :
    jet (f ∘ g) = (jet f).subst (jet g) := by
  have hgzero : (jet g).constantCoeff = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,jet_coeff,coefficient_zero,hg0]
  ext n
  rw [jet_coeff,InverseJets.subst_coeff_range _ _ hgzero]
  obtain ⟨R,hR,he⟩ := hf.exists_eq_sum_add_pow_mul (n+1)
  let P : ℂ → ℂ := fun w => ∑ i ∈ Finset.range (n+1), c f i * g w ^ i
  let Q : ℂ → ℂ := (g^(n+1))*(R ∘ g)
  have heq : f ∘ g = P+Q := by
    funext w
    change f (g w) = _
    rw [he (g w)]
    simp only [P,Q,Pi.add_apply,Pi.mul_apply,Pi.pow_apply,Function.comp_apply,
      smul_eq_mul,c,CauchyCoefficients.coefficient]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    ring
  have hp : AnalyticAt ℂ P 0 := by
    apply Finset.analyticAt_fun_sum
    intro i _
    exact analyticAt_const.mul (hg.pow i)
  have hr : AnalyticAt ℂ (R ∘ g) 0 := by
    apply AnalyticAt.comp _ hg
    rwa [hg0]
  have hq : AnalyticAt ℂ Q 0 := (hg.pow _).mul hr
  have hqzero : c Q n = 0 := by
    unfold Q
    rw [product _ _ n (hg.pow _).contDiffAt hr.contDiffAt]
    apply Finset.sum_eq_zero
    intro i hi
    rw [high_power_zero g hg hg0 (n+1) i (Finset.mem_range.mp hi),zero_mul]
  rw [heq,coeff_add P Q n hp hq,hqzero,add_zero]
  unfold P
  have hh (i : ℕ) (_hi : i ∈ Finset.range (n+1)) :
      AnalyticAt ℂ (fun w => c f i * g w ^ i) 0 :=
    analyticAt_const.mul (hg.pow i)
  rw [coeff_sum (Finset.range (n+1)) (fun i w => c f i*g w^i) hh]
  apply Finset.sum_congr rfl
  intro i _
  rw [jet_coeff,coeff_const_mul]
  change c f i * c (g^i) n = c f i * coeff n (jet g^i)
  rw [← jet_coeff (g^i),jet_pow g hg i]

/-- F(g(w))=w on any neighborhood of zero now yields the exact
formal substitution identity expected by the already checked R115. -/
theorem inverse_subst (f g : ℂ → ℂ)
    (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) (hg0 : g 0 = 0)
    (hInv : f ∘ g =ᶠ[𝓝 0] id) : (jet f).subst (jet g) = X := by
  rw [←jet_comp f g hf hg hg0]
  ext n
  rw [jet_coeff,TaylorAlgebra.congr hInv,PowerSeries.coeff_X]
  rw [show (id : ℂ → ℂ) = (fun w : ℂ => w^1) by funext w; simp]
  unfold c CauchyCoefficients.coefficient
  rw [iteratedDeriv_fun_pow_zero]
  by_cases hn : n = 1
  · subst n
    norm_num
  · simp [hn]

end
end Landau.TaylorSubstitution
