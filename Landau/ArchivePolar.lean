import Landau.PanelGeometry
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace Landau.ArchivePolar

open Set Metric AnalyticBridge SpectralAssembly SpectralReduction
open ArchiveProbes ReflectiveProfile SpectralProfile
noncomputable section

def polar (b t : ℝ) : ℂ := (b:ℂ)*Complex.exp ((t:ℂ)*Complex.I)

theorem polar_norm (b t : ℝ) (hb : 0 ≤ b) : ‖polar b t‖ = b := by
  rw [polar,norm_mul,Complex.norm_exp_ofReal_mul_I,mul_one,
    Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hb]

theorem polar_re (b t : ℝ) : (polar b t).re = b*Real.cos t := by
  unfold polar
  rw [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,
    Complex.exp_ofReal_mul_I_re]

theorem polar_im (b t : ℝ) : (polar b t).im = b*Real.sin t := by
  unfold polar
  rw [Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,add_zero,
    Complex.exp_ofReal_mul_I_im]

theorem polar_arg (p : ℂ) : polar ‖p‖ p.arg = p :=
  Complex.norm_mul_exp_arg_mul_I p

/-- Law of cosines on the actual complex observation circle. -/
theorem distance_sq (r b t θ : ℝ) :
    ‖polar r t-polar b θ‖^2 = sqDist r b (Real.cos (t-θ)) := by
  rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply,Complex.sub_re,Complex.sub_im,
    polar_re,polar_re,polar_im,polar_im,Real.cos_sub]
  calc
    _ = r^2*((Real.cos t)^2+(Real.sin t)^2) +
        b^2*((Real.cos θ)^2+(Real.sin θ)^2) -
        2*b*r*(Real.cos t*Real.cos θ+Real.sin t*Real.sin θ) := by ring
    _ = _ := by
      rw [Real.cos_sq_add_sin_sq,Real.cos_sq_add_sin_sq]
      unfold sqDist
      ring

theorem to_norm {z : PairData} (M : PairModel z) (p : ℂ) :
    ‖toArchive M p‖ = ‖p‖ := by
  unfold toArchive
  rw [norm_mul,rotation_norm,one_mul]
  split_ifs <;> simp

theorem from_norm {z : PairData} (M : PairModel z) (p : ℂ) :
    ‖fromArchive M p‖ = ‖p‖ := by
  have h := from_distance M p 0
  have h0 : fromArchive M 0 = 0 := by unfold fromArchive; split_ifs <;> simp
  rw [h0,dist_zero_right,dist_zero_right] at h
  exact h

theorem rotate_polar (s b t : ℝ) :
    Complex.exp ((s:ℂ)*Complex.I)*polar b t = polar b (s+t) := by
  simp only [polar,Complex.ofReal_add,add_mul,Complex.exp_add]
  ring

theorem polar_period (b t : ℝ) :
    polar b (2*Real.pi+t) = polar b t := by
  unfold polar
  push_cast
  rw [add_mul,Complex.exp_add,Complex.exp_two_pi_mul_I,one_mul]

/-- The reflection in the archive coordinate convention sends the
second point to positive argument, including the negative-real axis
where no reflection is needed. -/
theorem reflected_polar (p : ℂ) :
    (if p.arg < 0 then star p else p) = polar ‖p‖ |p.arg| := by
  split_ifs with h
  · have hπ : p.arg ≠ Real.pi := by linarith [Real.pi_pos]
    have ha : (star p : ℂ).arg = |p.arg| := by
      change ((starRingEnd ℂ) p).arg = _
      rw [Complex.arg_conj]
      simp [hπ,abs_of_neg h]
    have hn : ‖(star p : ℂ)‖ = ‖p‖ := norm_star _
    have he := (polar_arg (star p)).symm
    rw [hn,ha] at he
    exact he
  · rw [abs_of_nonneg (le_of_not_gt h)]
    exact (polar_arg p).symm

/-- The archive's exact endpoint angles are pi+h and -h. These
are consequences of the actual pair model and its chosen isometry. -/
theorem nearest_polar {z : PairData} (M : PairModel z) :
    toArchive M (z.a:ℂ) = polar z.a (Real.pi+z.h) := by
  unfold toArchive ArchiveProbes.rotation polar
  have he : (if M.p.arg < 0 then star (z.a:ℂ) else (z.a:ℂ)) = (z.a:ℂ) := by
    split_ifs <;> simp
  rw [he,mul_comm]

theorem second_polar {z : PairData} (M : PairModel z) :
    toArchive M M.p = polar ‖M.p‖ (-z.h) := by
  unfold toArchive ArchiveProbes.rotation
  rw [reflected_polar,rotate_polar]
  have he : Real.pi+z.h+|M.p.arg| = 2*Real.pi+(-z.h) := by
    linarith [M.angle_eq]
  rw [he,polar_period]

/-- Move a panel bound proved in archive coordinates to the actual
omitted point in the original normalized domain. -/
theorem actual_distance_sq {z : PairData} (M : PairModel z) (p : ℂ) (r t : ℝ) :
    ‖fromArchive M (polar r t)-p‖^2 =
      sqDist r ‖p‖ (Real.cos (t-(toArchive M p).arg)) := by
  have h := from_distance M (polar r t) (toArchive M p)
  rw [inverse,dist_eq_norm,dist_eq_norm] at h
  rw [h]
  calc
    _ = ‖polar r t-polar ‖toArchive M p‖ (toArchive M p).arg‖^2 := by rw [polar_arg]
    _ = _ := by rw [distance_sq,to_norm]

/-- For every actual omitted point, every observation angle and any
certified cosine lower bound, a rounded distance index yields the
actual energy lower bound. No interval is interpreted by sampling. -/
theorem cell_from_polar {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r t B c₀ : ℝ) (hr : 0 ≤ r) (hrA : r < lower i)
    (c : Channel) (a : Cell) (hc : checkChannel c = true)
    (ha : checkCell c a = true) (p : ℂ) (hp : p ∈ M.Uᶜ)
    (hb : ‖p‖ ≤ B) (hcos : c₀ ≤ Real.cos (t-(toArchive M p).arg))
    (hround : sqDist r B c₀ ≤ (a.D:ℝ)^2) (hD : 0 ≤ (a.D:ℝ))
    (hdmin : (c.dmin:ℝ) ≤ lower i-r)
    (htop : 2*lower i/((lower i)^2-r^2) ≤ (c.top:ℝ)) :
    0 ≤ (a.v:ℝ) ∧ (a.v:ℝ) ≤ SpectralEnergy.energy c.K
      (M.metric.rho (fromArchive M (polar r t))) := by
  have hw : ‖fromArchive M (polar r t)‖ = r := by
    rw [from_norm,polar_norm r t hr]
  have hpr : r ≤ ‖p‖ := hrA.le.trans (hs.1.trans (M.min_radius p hp))
  have hsqu : ‖fromArchive M (polar r t)-p‖^2 ≤ (a.D:ℝ)^2 := by
    rw [actual_distance_sq]
    exact (sqDist_upper r ‖p‖ B c₀ _ hr hpr hb (Real.cos_le_one _) hcos).trans hround
  exact PanelGeometry.cell_from_model M i hs r hr hrA c a hc ha
    (fromArchive M (polar r t)) p hw hp hdmin htop hD hsqu

end
end Landau.ArchivePolar
