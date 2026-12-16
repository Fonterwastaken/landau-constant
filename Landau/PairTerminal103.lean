import Landau.SpectralProfile
import Landau.TerminalPanels

open scoped BigOperators

namespace Landau
namespace PairTerminal103

open SpectralProfile SpectralEnergy SpectralTerminal Set MeasureTheory intervalIntegral

noncomputable section

def K : ℝ := 81/8800
def top : ℝ := 200/19
def r : ℝ := 9/10

def zeta (x : ℝ) : ℝ := (1-x)/(1+x)
def logLo (x : ℝ) : ℝ :=
  2 * ∑ i ∈ Finset.range 12, zeta x^(2*i+1)/(2*(i:ℝ)+1)
def logHi (x : ℝ) : ℝ :=
  logLo x + 2*zeta x^25/(1-zeta x^2)

/-- The atanh series enclosure used for each actual panel.
The omitted tail is rigorously bounded by mathlib's log estimate. -/
theorem log_bounds (x : ℝ) (hx : 0 < x) (hx1 : x ≤ 1) :
    logLo x ≤ -Real.log x ∧ -Real.log x ≤ logHi x := by
  have hp : 0 < 1+x := by linarith
  have hz : 0 ≤ zeta x := div_nonneg (sub_nonneg.mpr hx1) hp.le
  have hz1 : zeta x < 1 := (div_lt_iff₀ hp).2 (by linarith)
  have he : (1+zeta x)/(1-zeta x) = x⁻¹ := by
    unfold zeta
    field_simp [hx.ne',hp.ne']
    ring
  have hl := Real.sum_range_le_log_div hz hz1 12
  have hu := Real.log_div_le_sum_range_add hz hz1 12
  rw [he, Real.log_inv] at hl hu
  norm_num only [show 2 * 12 + 1 = (25 : ℕ) by decide] at hu
  unfold logHi logLo
  constructor
  · linarith only [hl]
  · calc
      _ ≤ 2 * ((∑ i ∈ Finset.range 12, zeta x^(2*i+1)/(2*(i:ℝ)+1)) +
          zeta x^25/(1-zeta x^2)) := by linarith only [hu]
      _ = _ := by ring

theorem top_energy : 1 ≤ energy K top := by
  have h := (log_bounds (19/200) (by norm_num) (by norm_num)).1
  have he : Real.log top = -Real.log (19/200) := by
    rw [show top = (19/200 : ℝ)⁻¹ by norm_num [top], Real.log_inv]
  rw [energy, he]
  have hn : (1 : ℝ) + K*(top^2-1) ≤ logLo (19/200) := by
    norm_num [K,top,logLo,zeta,Finset.sum_range_succ]
  linarith

theorem threshold : 2*K*((H (1/10))⁻¹)^2 ≤ 1 := by
  have h := Real.log_le_sub_one_of_pos (show (0:ℝ)<1/10 by norm_num)
  have hH : H (1/10) = (1/10)*(1-Real.log (1/10)) := by norm_num [H,cusp]
  have hl : (19/100 : ℝ) ≤ H (1/10) := by rw [hH]; linarith
  have hi : (H (1/10))⁻¹ ≤ (19/100 : ℝ)⁻¹ :=
    by simpa only [one_div] using one_div_le_one_div_of_le (by norm_num : (0:ℝ)<19/100) hl
  have hp : 0 ≤ (H (1/10))⁻¹ := inv_nonneg.mpr (by linarith)
  have hn : ((H (1/10))⁻¹)^2 ≤ ((19/100 : ℝ)⁻¹)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hi) (show 0 ≤ (19/100 : ℝ)⁻¹+(H (1/10))⁻¹ by linarith)]
  have he := mul_le_mul_of_nonneg_left hn (show 0 ≤ 2*K by norm_num [K])
  exact he.trans (by norm_num [K])

theorem energy_nonneg (rho : ℝ) (hl : 1 ≤ rho) (hu : rho ≤ top) :
    0 ≤ energy K rho := by
  have h := clipped_cusp_sound K 1 top rho (by norm_num) hl hu
    (by norm_num [K]) (by linarith [top_energy])
  exact h.1.trans h.2

def distance (b theta t : ℝ) : ℝ := Real.sqrt (sqDist r b (Real.cos (t-theta)))

/-- Use a quadratic cosine lower bound instead of trusting a table.
The angular ranges below will be concrete rational numbers. -/
theorem distance_bounds (b B theta t A D : ℝ)
    (hb : 1 ≤ b) (hB : b ≤ B) (hA : 0 ≤ A)
    (hangle : |t-theta| ≤ A) (hD : 0 ≤ D)
    (hs : (B-r)^2+B*r*A^2 ≤ D^2) :
    1/10 ≤ distance b theta t ∧ distance b theta t ≤ D := by
  have hc := Real.cos_le_one (t-theta)
  have hr : 0 ≤ r := by norm_num [r]
  have hb0 : 0 ≤ b := by linarith
  have h1 := mul_nonneg (mul_nonneg hb0 hr) (sub_nonneg.mpr hc)
  have hlo : (b-r)^2 ≤ sqDist r b (Real.cos (t-theta)) := by unfold sqDist; nlinarith
  have hsq : 0 ≤ sqDist r b (Real.cos (t-theta)) := le_trans (sq_nonneg _) hlo
  have hdist : (distance b theta t)^2 = sqDist r b (Real.cos (t-theta)) := Real.sq_sqrt hsq
  have hd0 : 0 ≤ distance b theta t := Real.sqrt_nonneg _
  have hab : (t-theta)^2 ≤ A^2 := by
    have hh := mul_nonneg (sub_nonneg.mpr hangle) (add_nonneg hA (abs_nonneg (t-theta)))
    nlinarith [sq_abs (t-theta)]
  have hcos : 1-A^2/2 ≤ Real.cos (t-theta) := by
    nlinarith [Real.one_sub_sq_div_two_le_cos (x := t-theta)]
  have hup := sqDist_upper r b B (1-A^2/2) (Real.cos (t-theta))
    hr (by unfold r; linarith) hB hc hcos
  have he : sqDist r B (1-A^2/2) = (B-r)^2+B*r*A^2 := by unfold sqDist; ring
  rw [he] at hup
  have hlow : b-r ≤ distance b theta t :=
    distance_of_sq_bound (b-r) _ (by unfold r; linarith) hd0 (by rw [hdist]; exact hlo)
  constructor
  · unfold r at hlow
    linarith
  · apply distance_of_sq_bound _ D hd0 hD
    rw [hdist]
    exact hup.trans hs

/-- Turn rational H and log enclosures into a lower bound for the
actual energy at the observation point. -/
theorem profile_minorant (d D L U v rho : ℝ)
    (hd : 1/10 ≤ d) (hdD : d ≤ D) (hD : 0 < D) (hD1 : D < 1)
    (hL : 0 < L) (hU : 0 < U) (hU1 : U ≤ 1)
    (hLL : L ≤ D*(1+logLo D)) (hUU : D*(1+logHi D) ≤ U)
    (hv : v ≤ logLo U-K*((L⁻¹)^2-1)) (hv1 : v ≤ 1)
    (hcusp : (H d)⁻¹ ≤ rho) (htop : rho ≤ top) :
    v ≤ energy K rho := by
  have hh := log_bounds D hD hD1.le
  have hHe : H D = D*(1-Real.log D) := by simp [H,hD1,cusp]
  have hl : L ≤ H D := by
    rw [hHe]
    have h := mul_le_mul_of_nonneg_left hh.1 hD.le
    linarith
  have hu : H D ≤ U := by
    rw [hHe]
    have h := mul_le_mul_of_nonneg_left hh.2 hD.le
    linarith
  have hlog : Real.log U ≤ -logLo U := by linarith [(log_bounds U hU hU1).1]
  have htab := lower_table_sound K L (H D) U (-logLo U) (by norm_num [K]) hL hl hu hlog
  have hvQ : v ≤ Q K top D := le_min (by linarith) (hv1.trans top_energy)
  exact hvQ.trans (profile_sound K top (1/10) d D rho (by norm_num [K])
    (by norm_num) hd hdD threshold hcusp htop (by linarith [top_energy])).2

theorem weight_lower (l u t w : ℝ) (ht : t ∈ Icc l u)
    (hl : w ≤ 2-l^2/2) (hu : w ≤ 2-u^2/2) :
    w ≤ 1+Real.cos t := by
  have hcos := Real.one_sub_sq_div_two_le_cos (x := t)
  by_cases h : 0 ≤ t
  · have hh := mul_nonneg (sub_nonneg.mpr ht.2) (show 0 ≤ u+t by linarith [ht.2])
    nlinarith
  · have hh := mul_nonneg (sub_nonneg.mpr ht.1) (show 0 ≤ -l-t by linarith [ht.1])
    nlinarith

end
end PairTerminal103
end Landau
