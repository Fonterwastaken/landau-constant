import Landau.Statement

namespace Landau
namespace DiskSchwarzPick

open Set Metric
open scoped ComplexConjugate

noncomputable section

def mobius (a z : ℂ) : ℂ := (z+a)/(1+conj a*z)

theorem norm_difference (a z : ℂ) :
    ‖1+conj a*z‖^2 - ‖z+a‖^2 = (1-‖a‖^2)*(1-‖z‖^2) := by
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply,
    Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.one_im]
  ring

theorem norm_sq_lt_one (a : ℂ) (ha : ‖a‖ < 1) : ‖a‖^2 < 1 := by
  have hp := mul_pos (sub_pos.mpr ha) (show 0 < 1+‖a‖ by positivity)
  nlinarith

theorem numerator_lt_denominator (a z : ℂ) (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    ‖z+a‖ < ‖1+conj a*z‖ := by
  have hp := mul_pos (sub_pos.mpr (norm_sq_lt_one a ha))
    (sub_pos.mpr (norm_sq_lt_one z hz))
  have hid := norm_difference a z
  by_contra! h
  have hbad := mul_nonneg (sub_nonneg.mpr h) (add_nonneg
    (norm_nonneg (z+a)) (norm_nonneg (1+conj a*z)))
  nlinarith

theorem den_ne (a z : ℂ) (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    1+conj a*z ≠ 0 := by
  have h := numerator_lt_denominator a z ha hz
  exact norm_pos_iff.mp (lt_of_le_of_lt (norm_nonneg _) h)

theorem mobius_mem (a z : ℂ) (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) :
    ‖mobius a z‖ < 1 := by
  have h := numerator_lt_denominator a z ha hz
  unfold mobius
  rw [norm_div]
  exact (div_lt_iff₀ (lt_of_le_of_lt (norm_nonneg _) h)).2 (by simpa using h)

theorem conj_mul_self_norm (a : ℂ) : conj a*a = (‖a‖^2 : ℝ) := by
  apply Complex.ext
  · rw [← Complex.normSq_eq_norm_sq]
    simp [Complex.normSq_apply,Complex.mul_re]
    <;> ring
  · change (conj a*a).im = ((‖a‖^2 : ℝ) : ℂ).im
    simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.ofReal_im]
    ring

theorem mobius_deriv (a z : ℂ) (hden : 1+conj a*z ≠ 0) :
    HasDerivAt (mobius a) ((1-conj a*a)/(1+conj a*z)^2) z := by
  have hn : HasDerivAt (fun t : ℂ => t+a) 1 z := (hasDerivAt_id z).add_const a
  have hd : HasDerivAt (fun t : ℂ => 1+conj a*t) (conj a) z := by
    simpa using ((hasDerivAt_id z).const_mul (conj a)).const_add 1
  have hh := hn.div hd hden
  have he : 1*(1+conj a*z)-(z+a)*conj a = 1-conj a*a := by ring
  rw [he] at hh
  exact hh

theorem mobius_zero (a : ℂ) : mobius a 0 = a := by simp [mobius]

theorem mobius_deriv_zero (a : ℂ) :
    HasDerivAt (mobius a) ((1-‖a‖^2 : ℝ) : ℂ) 0 := by
  have h := mobius_deriv a 0 (by simp)
  push_cast
  simpa [conj_mul_self_norm] using h

theorem mobius_deriv_cancel (b : ℂ) (hb : ‖b‖ < 1) :
    HasDerivAt (mobius (-b)) (((1-‖b‖^2 : ℝ)⁻¹ : ℝ) : ℂ) b := by
  have hn := den_ne (-b) b (by simpa using hb) hb
  have h := mobius_deriv (-b) b hn
  have hp : (1-‖b‖^2 : ℝ) ≠ 0 := ne_of_gt (sub_pos.mpr (norm_sq_lt_one b hb))
  convert h using 1
  push_cast
  simp only [map_neg, neg_mul, mul_neg, neg_neg, conj_mul_self_norm]
  have hc : (1-(‖b‖ : ℂ)^2 : ℂ) ≠ 0 := by exact_mod_cast hp
  push_cast
  rw [← sub_eq_add_neg]
  field_simp [hc]

/-- Schwarz--Pick derivative inequality, proved by conjugating a
holomorphic disk map with explicit Möbius transformations. -/
theorem derivative_bound (g : ℂ → ℂ) (w : ℂ)
    (hg : DifferentiableOn ℂ g (ball 0 1))
    (hmap : MapsTo g (ball 0 1) (ball 0 1))
    (hw : ‖w‖ < 1) :
    ‖deriv g w‖*(1-‖w‖^2) ≤ 1-‖g w‖^2 := by
  have hwmem : w ∈ ball (0 : ℂ) 1 := by simpa [mem_ball,dist_zero_right] using hw
  have hb : ‖g w‖ < 1 := by simpa [mem_ball,dist_zero_right] using hmap hwmem
  let F : ℂ → ℂ := fun t => mobius (-g w) (g (mobius w t))
  have hF0 : F 0 = 0 := by simp [F, mobius]
  have hFd : DifferentiableOn ℂ F (ball 0 1) := by
    intro t ht
    have ht' : ‖t‖ < 1 := by simpa [mem_ball,dist_zero_right] using ht
    have hm := mobius_mem w t hw ht'
    have hgm : ‖g (mobius w t)‖ < 1 := by
      have hh := hmap (show mobius w t ∈ ball (0 : ℂ) 1 by simpa [mem_ball,dist_zero_right] using hm)
      simpa [mem_ball,dist_zero_right] using hh
    have h1 := (mobius_deriv w t (den_ne w t hw ht')).differentiableAt
    have h2 := hg.differentiableAt
      (isOpen_ball.mem_nhds (show mobius w t ∈ ball (0 : ℂ) 1 by simpa [mem_ball,dist_zero_right] using hm))
    have h3 := (mobius_deriv (-g w) (g (mobius w t))
      (den_ne _ _ (by simpa using hb) hgm)).differentiableAt
    exact (h3.comp t (h2.comp t h1)).differentiableWithinAt
  have hFm : MapsTo F (ball 0 1) (closedBall (F 0) 1) := by
    intro t ht
    have ht' : ‖t‖ < 1 := by simpa [mem_ball,dist_zero_right] using ht
    have hm := mobius_mem w t hw ht'
    have hgm : ‖g (mobius w t)‖ < 1 := by
      have hh := hmap (show mobius w t ∈ ball (0 : ℂ) 1 by simpa [mem_ball,dist_zero_right] using hm)
      simpa [mem_ball,dist_zero_right] using hh
    have h := mobius_mem (-g w) (g (mobius w t)) (by simpa using hb) hgm
    rw [hF0]
    exact mem_closedBall.mpr (by simpa [dist_zero_right,F] using h.le)
  have hSch := Complex.norm_deriv_le_one_of_mapsTo_ball hFd hFm (by norm_num : (0 : ℝ) < 1)
  have hgd := (hg.differentiableAt (isOpen_ball.mem_nhds hwmem)).hasDerivAt
  have hgd' : HasDerivAt g (deriv g w) (mobius w 0) := by simpa [mobius_zero] using hgd
  have houter : HasDerivAt (mobius (-g w))
      (((1-‖g w‖^2 : ℝ)⁻¹ : ℝ) : ℂ) (g (mobius w 0)) := by
    simpa [mobius_zero] using mobius_deriv_cancel (g w) hb
  have hcomp := houter.comp 0 (hgd'.comp 0 (mobius_deriv_zero w))
  have hdF : deriv F 0 =
      (((1-‖g w‖^2 : ℝ)⁻¹ : ℝ) : ℂ) *
        (deriv g w * ((1-‖w‖^2 : ℝ) : ℂ)) := hcomp.deriv
  rw [hdF, norm_mul, norm_mul, Complex.norm_real, Complex.norm_real,
    Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_nonneg (inv_nonneg.mpr (sub_nonneg.mpr (norm_sq_lt_one _ hb).le)),
    abs_of_nonneg (sub_nonneg.mpr (norm_sq_lt_one _ hw).le)] at hSch
  have hpos : 0 < 1-‖g w‖^2 := sub_pos.mpr (norm_sq_lt_one _ hb)
  have hdiv : ‖deriv g w‖*(1-‖w‖^2)/(1-‖g w‖^2) ≤ 1 := by
    simpa [div_eq_mul_inv,mul_comm,mul_left_comm,mul_assoc] using hSch
  have hfinal := (div_le_iff₀ hpos).mp hdiv
  linarith

/-- Rescale the Schwarz--Pick inequality to a disk of radius a,
giving the exact curvature-minus-one density upper bound. -/
theorem inverse_density_upper (g : ℂ → ℂ) (a : ℝ) (w : ℂ)
    (ha : 0 < a) (hw : ‖w‖ < a)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hmap : MapsTo g (ball 0 a) (ball 0 1)) :
    2*‖deriv g w‖/(1-‖g w‖^2) ≤ 2*a/(a^2-‖w‖^2) := by
  let z := w/(a : ℂ)
  have haz : (a : ℂ)*z = w := by
    have hne : (a : ℂ) ≠ 0 := by exact_mod_cast ha.ne'
    dsimp [z]
    field_simp [hne]
  have hz : ‖z‖ < 1 := by
    dsimp [z]
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ha.le]
    exact (div_lt_iff₀ ha).2 (by simpa using hw)
  let G : ℂ → ℂ := fun v => g ((a : ℂ)*v)
  have hGm : MapsTo G (ball 0 1) (ball 0 1) := by
    intro v hv
    apply hmap
    rw [mem_ball, dist_zero_right, norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ha.le]
    have hv' : ‖v‖ < 1 := by simpa [mem_ball,dist_zero_right] using hv
    nlinarith [mul_lt_mul_of_pos_left hv' ha]
  have hGd : DifferentiableOn ℂ G (ball 0 1) := by
    intro v hv
    have hmem : (a : ℂ)*v ∈ ball (0 : ℂ) a := by
      rw [mem_ball, dist_zero_right, norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ha.le]
      have hv' : ‖v‖ < 1 := by simpa [mem_ball,dist_zero_right] using hv
      nlinarith [mul_lt_mul_of_pos_left hv' ha]
    exact ((hg.differentiableAt (isOpen_ball.mem_nhds hmem)).comp v
      ((hasDerivAt_id v).const_mul (a : ℂ)).differentiableAt).differentiableWithinAt
  have h := derivative_bound G z hGd hGm hz
  have hgAt := (hg.differentiableAt (isOpen_ball.mem_nhds
    (show w ∈ ball (0 : ℂ) a by simpa [mem_ball,dist_zero_right] using hw))).hasDerivAt
  have hgAt' : HasDerivAt g (deriv g w) ((a : ℂ)*z) := by rwa [haz]
  have hdG : deriv G z = deriv g w*(a : ℂ) := by
    simpa [G,Function.comp_def] using (hgAt'.comp z ((hasDerivAt_id z).const_mul (a : ℂ))).deriv
  have hGz : G z = g w := by simp [G,haz]
  rw [hdG,hGz,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ha.le] at h
  have hnz : ‖z‖ = ‖w‖/a := by
    dsimp [z]
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ha.le]
  rw [hnz] at h
  have hb : ‖g w‖ < 1 := by
    have hh := hmap (show w ∈ ball (0 : ℂ) a by simpa [mem_ball,dist_zero_right] using hw)
    simpa [mem_ball,dist_zero_right] using hh
  have hp : 0 < 1-‖g w‖^2 := sub_pos.mpr (norm_sq_lt_one _ hb)
  have ha2 : 0 < a^2-‖w‖^2 := by
    nlinarith [mul_pos (sub_pos.mpr hw) (show 0 < a+‖w‖ by positivity)]
  have he : ‖deriv g w‖*a*(1-(‖w‖/a)^2) =
      ‖deriv g w‖*(a^2-‖w‖^2)/a := by
    field_simp [ha.ne']
  rw [he] at h
  have h' := (div_le_iff₀ ha).mp h
  apply (div_le_div_iff₀ hp ha2).2
  nlinarith

end
end DiskSchwarzPick
end Landau
