import Landau.SpectralGeometry
import Landau.SpectralProfile

namespace Landau
namespace HessianTail

noncomputable section

open scoped ComplexConjugate

/-- The nonuniform Young inequality used on each tail edge n,m.
The rational factors are exactly those in r40_tail.py. -/
theorem weighted_young (n m x y : ℝ) (hn : 0 < n) (hm : 0 < m) :
    2*x*y ≤ n/m*x^2 + m/n*y^2 := by
  have h : 0 ≤ (n*x-m*y)^2 := sq_nonneg _
  have he : (n/m*x^2+m/n*y^2-2*x*y)*(n*m) = (n*x-m*y)^2 := by
    field_simp [hn.ne',hm.ne']
    <;> ring
  have h' : 0 ≤ (n/m*x^2+m/n*y^2-2*x*y)*(n*m) := by rwa [he]
  have h'' : 0 ≤ n/m*x^2+m/n*y^2-2*x*y := by
    by_contra! hbad
    exact (not_lt_of_ge h') (mul_neg_of_neg_of_pos hbad (mul_pos hn hm))
  linarith

/-- This is the actual signed edge bound after taking the absolute
cross coefficient. It is valid for real projections of complex
coefficients as soon as the projection is bounded by the magnitudes. -/
theorem tail_edge (n m M x y u : ℝ)
    (hn : 0 < n) (hm : 0 < m) (hM : 0 < M)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hu : |u| ≤ x*y)
    (hedge : M ≤ n*m) :
    (1-n*m/M)*u ≤ ((n*m/M-1)/2)*(n/m*x^2+m/n*y^2) := by
  have hc : 0 ≤ n*m/M-1 := by
    have hh : 1 ≤ n*m/M := (le_div_iff₀ hM).2 (by simpa using hedge)
    linarith
  have hneg : -u ≤ x*y := le_trans (neg_le_abs u) hu
  have h1 := mul_le_mul_of_nonneg_left hneg hc
  have h2 := mul_le_mul_of_nonneg_left (weighted_young n m x y hn hm)
    (show 0 ≤ (n*m/M-1)/2 by linarith)
  nlinarith

/-- All indices used as infinite tail indices in the actual five
channel checker have nonpositive complete rows. -/
theorem tail_row (n j M : ℝ)
    (hn : 7 ≤ n) (hj : 0 ≤ j) (hj3 : j ≤ 3) (hM : 0 < M)
    (hM28 : M ≤ 28) :
    n*(n-j) ≥ M ∧ n*(n+j) ≥ M ∧
      1-n^2/M+(n*(n+j)/M-1)*n/(2*(n+j))+
        (n*(n-j)/M-1)*n/(2*(n-j)) ≤ 0 := by
  have h1 : 0 ≤ n-7 := by linarith
  have h2 : 0 ≤ n-j-4 := by linarith
  have hp := mul_nonneg h1 h2
  have h3 : 0 ≤ n*j := mul_nonneg (by linarith) hj
  refine ⟨?_,?_,spectral_weighted_tail_nonpos n j M hM hj (by linarith)⟩
  · nlinarith
  · nlinarith

/-- Logarithmic inequality used by the near-puncture Hessian bound.
Nonvanishing of the derivative supplies the nonzero hypothesis. -/
theorem log_norm_one_add (z : ℂ) (hz : 1+z ≠ 0) :
    Real.log ‖1+z‖ ≤ z.re+‖z‖^2/2 := by
  have hp : 0 < ‖1+z‖ := norm_pos_iff.mpr hz
  have hp2 : 0 < ‖1+z‖^2 := by positivity
  have h := Real.log_le_sub_one_of_pos hp2
  have hl : Real.log (‖1+z‖^2) = 2*Real.log ‖1+z‖ := by
    rw [pow_two,Real.log_mul hp.ne' hp.ne']
    ring
  rw [hl] at h
  have he : ‖1+z‖^2 = 1+2*z.re+‖z‖^2 := by
    simp only [← Complex.normSq_eq_norm_sq,Complex.normSq_apply,
      Complex.add_re,Complex.add_im,Complex.one_re,Complex.one_im]
    ring
  rw [he] at h
  linarith

/-- Transfer the cusp bound and majorants on the inverse lift to the
directional coefficient. This is the exact scalar formula for lambda
in r36_hessian.py. The analytic origin of the majorants is separate. -/
theorem directional_bound (g z : ℂ) (t H G U B L : ℝ)
    (ht : 0 < t) (hH : 0 < H) (hG : 0 ≤ G) (hG1 : G < 1)
    (hg : ‖g‖ ≤ G) (hU : 0 ≤ U) (hz : ‖z‖ ≤ U)
    (hnz : 1+z ≠ 0)
    (hcusp : H⁻¹ ≤ ‖1+z‖/(1-‖g‖^2))
    (hre : z.re ≤ t^2/4*L+B) :
    (4/t^2)*(-Real.log H+Real.log (1-G^2)-B-U^2/2) ≤ L := by
  have hg2 : ‖g‖^2 ≤ G^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hg) (show 0 ≤ G+‖g‖ by positivity)]
  have hG2 : G^2 < 1 := by
    nlinarith [mul_pos (sub_pos.mpr hG1) (show 0 < 1+G by positivity)]
  have hd : 0 < 1-‖g‖^2 := by linarith
  have hD : 0 < 1-G^2 := by linarith
  have hp : 0 < ‖1+z‖ := norm_pos_iff.mpr hnz
  have h1 := Real.log_le_log (inv_pos.mpr hH) hcusp
  rw [Real.log_inv,Real.log_div hp.ne' hd.ne'] at h1
  have h2 := Real.log_le_log hD (show 1-G^2 ≤ 1-‖g‖^2 by linarith)
  have h3 := log_norm_one_add z hnz
  have hz2 : ‖z‖^2 ≤ U^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hz) (show 0 ≤ U+‖z‖ by positivity)]
  have h4 : -Real.log H+Real.log (1-G^2)-B-U^2/2 ≤ t^2/4*L := by
    linarith
  have ht2 : 0 < t^2 := by positivity
  -- Multiply by the positive denominator without changing the order.
  calc
    _ = (-Real.log H+Real.log (1-G^2)-B-U^2/2)*4/t^2 := by ring
    _ ≤ L := (div_le_iff₀ ht2).2 (by nlinarith [h4])

end
end HessianTail
end Landau
