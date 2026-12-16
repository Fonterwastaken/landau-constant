import Landau.SpectralTerminal

namespace Landau
namespace SpectralProfile

noncomputable section

open SpectralTerminal SpectralEnergy

/-- Law-of-cosines expression used in cached_prof. -/
def sqDist (r b c : ℝ) : ℝ := b^2 + r^2 - 2*b*r*c

/-- The actual observation radius is at most every omitted-point radius,
so increasing the latter gives a safe upper squared-distance bound. -/
theorem sqDist_mono_radius (r b B c : ℝ)
    (hr : 0 ≤ r) (hb : r ≤ b) (hB : b ≤ B) (hc : c ≤ 1) :
    sqDist r b c ≤ sqDist r B c := by
  have hrc := mul_nonneg hr (sub_nonneg.mpr hc)
  have hsum : 0 ≤ B+b-2*r*c := by nlinarith
  have hp := mul_nonneg (sub_nonneg.mpr hB) hsum
  unfold sqDist
  nlinarith

theorem sqDist_antitone_cos (r b c₀ c : ℝ)
    (hr : 0 ≤ r) (hb : 0 ≤ b) (hc : c₀ ≤ c) :
    sqDist r b c ≤ sqDist r b c₀ := by
  have hp := mul_nonneg (mul_nonneg hb hr) (sub_nonneg.mpr hc)
  unfold sqDist
  nlinarith

theorem sqDist_upper (r b B c₀ c : ℝ)
    (hr : 0 ≤ r) (hb : r ≤ b) (hB : b ≤ B)
    (hc : c ≤ 1) (hlo : c₀ ≤ c) :
    sqDist r b c ≤ sqDist r B c₀ := by
  exact le_trans (sqDist_mono_radius r b B c hr hb hB hc)
    (sqDist_antitone_cos r B c₀ c hr (le_trans hr (le_trans hb hB)) hlo)

/-- This is the proof obligation for the rounded-up squared distance
index, independent of the integer storage and search strategy. -/
theorem distance_of_sq_bound (d D : ℝ) (_hd : 0 ≤ d)
    (hD : 0 ≤ D) (hs : d^2 ≤ D^2) : d ≤ D := by
  by_contra! h
  have hp := mul_pos (sub_pos.mpr h) (show 0 < d+D by linarith)
  nlinarith

theorem inv_H_antitone (d D : ℝ) (hd : 0 < d) (hle : d ≤ D) :
    (H D)⁻¹ ≤ (H d)⁻¹ := by
  have h := H_mono d D hd hle
  simpa only [one_div] using one_div_le_one_div_of_le (H_pos d hd) h

theorem one_le_inv_H (d : ℝ) (hd : 0 < d) : 1 ≤ (H d)⁻¹ := by
  have h := one_div_le_one_div_of_le (H_pos d hd) (H_le_one d hd)
  simpa only [one_div, inv_one] using h

/-- The profile from PROOF_0526 section 2. -/
def Q (K top d : ℝ) : ℝ := min (energy K (H d)⁻¹) (energy K top)

/-- Combine the exact energy lemmas with the outward distance bound.
The assumptions on the density are precisely those supplied by the
cusp comparison and Schwarz--Pick; they are not proved here. -/
theorem profile_sound (K top dmin d D rho : ℝ)
    (hK : 0 ≤ K) (hmin : 0 < dmin) (hmd : dmin ≤ d) (hdD : d ≤ D)
    (ht : 2*K*((H dmin)⁻¹)^2 ≤ 1)
    (hrho : (H d)⁻¹ ≤ rho) (htop : rho ≤ top)
    (hb : 0 ≤ energy K top) :
    0 ≤ Q K top D ∧ Q K top D ≤ energy K rho := by
  have hd : 0 < d := lt_of_lt_of_le hmin hmd
  have hD : 0 < D := lt_of_lt_of_le hd hdD
  have hInv := inv_H_antitone d D hd hdD
  have hInv0 := inv_H_antitone dmin D hmin (le_trans hmd hdD)
  have h1 := one_le_inv_H D hD
  have h2 := one_le_inv_H dmin hmin
  have hs : ((H D)⁻¹)^2 ≤ ((H dmin)⁻¹)^2 := by
    have hp := mul_nonneg (sub_nonneg.mpr hInv0)
      (show 0 ≤ (H dmin)⁻¹ + (H D)⁻¹ by linarith [h1, h2])
    nlinarith
  have htm : 2*K*((H D)⁻¹)^2 ≤ 1 := by
    have hp := mul_nonneg hK (sub_nonneg.mpr hs)
    nlinarith
  exact clipped_cusp_sound K (H D)⁻¹ top rho h1
    (le_trans hInv hrho) htop htm hb

theorem profile_zero (K top d : ℝ) (hd : 1 ≤ d)
    (hb : 0 ≤ energy K top) : Q K top d = 0 := by
  have hH : H d = 1 := by simp [H, not_lt.mpr hd]
  unfold Q
  rw [hH, inv_one]
  have h : energy K 1 = 0 := by simp [energy]
  rw [h, min_eq_left hb]

/-- Outward evaluation of the logarithmic lower term uses the upper H
endpoint, while the inverse-square penalty uses its lower endpoint.
The bounds on the logarithm itself are a separate numerical obligation. -/
theorem lower_table_sound (K hL h hU logU : ℝ)
    (hK : 0 ≤ K) (hl : 0 < hL) (hlh : hL ≤ h) (hhu : h ≤ hU)
    (hlog : Real.log hU ≤ logU) :
    -logU - K*((hL⁻¹)^2-1) ≤ energy K h⁻¹ := by
  have hh : 0 < h := lt_of_lt_of_le hl hlh
  have hi : h⁻¹ ≤ hL⁻¹ := by
    simpa only [one_div] using one_div_le_one_div_of_le hl hlh
  have hp : 0 ≤ h⁻¹ := le_of_lt (inv_pos.mpr hh)
  have hpL : 0 ≤ hL⁻¹ := le_of_lt (inv_pos.mpr hl)
  have hs : (h⁻¹)^2 ≤ (hL⁻¹)^2 := by
    have hm := mul_nonneg (sub_nonneg.mpr hi) (add_nonneg hpL hp)
    nlinarith
  have hm := mul_nonneg hK (sub_nonneg.mpr hs)
  have hll := le_trans (Real.log_le_log hh hhu) hlog
  unfold energy
  rw [Real.log_inv]
  nlinarith

end
end SpectralProfile
end Landau
