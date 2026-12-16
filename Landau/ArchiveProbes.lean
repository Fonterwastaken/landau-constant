import Landau.ReflectiveAssembly

namespace Landau
namespace ArchiveProbes

open Set Metric SpectralAssembly SpectralReduction AnalyticBridge WitnessChecker

/-- Archive probe keys. A bank key refers to the actual affine
center in h,d, not to a constant point picked at the rectangle center.
We encode both kinds as rational tuples for reuse of the checked tree. -/
inductive Probe where
  | constant (x y : ℚ)
  | affine (a b c : ℚ) (side : Bool)
  deriving Repr

noncomputable def Probe.point (z : PairData) : Probe → ℂ
  | .constant x y => ((x : ℝ) : ℂ) + ((y : ℝ) : ℂ)*Complex.I
  | .affine a b c side =>
    ((a:ℝ)*z.d : ℝ) + ((if side then (b:ℝ) else -(b:ℝ))-(c:ℝ)*z.h : ℝ)*Complex.I

/-- The canonical archive coordinates put the nearest endpoint at
pi+h. If p has negative argument, reflect before rotating. This
is a Euclidean isometry; all witness radii and disk inclusions are
preserved. -/
noncomputable def rotation (z : PairData) : ℂ :=
  Complex.exp (((Real.pi+z.h : ℝ):ℂ)*Complex.I)

noncomputable def toArchive {z : PairData} (M : PairModel z) (w : ℂ) : ℂ :=
  rotation z * (if M.p.arg < 0 then star w else w)

noncomputable def fromArchive {z : PairData} (M : PairModel z) (w : ℂ) : ℂ :=
  if M.p.arg < 0 then star (star (rotation z)*w) else star (rotation z)*w

theorem rotation_norm (z : PairData) : ‖rotation z‖ = 1 := by
  simp [rotation,Complex.norm_exp,Complex.mul_re]

theorem rotation_cancel (z : PairData) :
    star (rotation z)*rotation z = 1 := by
  have hn := rotation_norm z
  apply Complex.ext
  · simp [Complex.mul_re]
    have h := Complex.sq_norm (rotation z)
    rw [hn] at h
    simp [Complex.normSq_apply] at h
    nlinarith
  · simp [Complex.mul_im]
    ring

theorem inverse {z : PairData} (M : PairModel z) (w : ℂ) :
    fromArchive M (toArchive M w) = w := by
  unfold fromArchive toArchive
  split_ifs
  · rw [← mul_assoc,rotation_cancel,one_mul,star_star]
  · rw [← mul_assoc,rotation_cancel,one_mul]

theorem distance {z : PairData} (M : PairModel z) (x y : ℂ) :
    dist (toArchive M x) (toArchive M y) = dist x y := by
  unfold toArchive
  split_ifs
  · rw [NormalizedAngle.rotation_dist _ _ _ (rotation_norm z)]
    rw [dist_eq_norm,dist_eq_norm]
    change ‖(starRingEnd ℂ) x-(starRingEnd ℂ) y‖=‖x-y‖
    exact (by rw [← map_sub]; exact norm_star _ )
  · exact NormalizedAngle.rotation_dist _ _ _ (rotation_norm z)

theorem from_distance {z : PairData} (M : PairModel z) (x y : ℂ) :
    dist (fromArchive M x) (fromArchive M y) = dist x y := by
  unfold fromArchive
  have hn : ‖star (rotation z)‖ = 1 := by simp [rotation_norm]
  split_ifs
  · rw [dist_eq_norm,dist_eq_norm]
    change ‖(starRingEnd ℂ) (star (rotation z)*x)-(starRingEnd ℂ) (star (rotation z)*y)‖=‖x-y‖
    rw [← map_sub]
    calc
      _ = ‖star (rotation z)*x-star (rotation z)*y‖ := norm_star _
      _ = _ := by simpa only [dist_eq_norm] using NormalizedAngle.rotation_dist (star (rotation z)) x y hn
  · exact NormalizedAngle.rotation_dist _ _ _ hn

/-- The witness angle is measured in archive grid units. Cuts are
integers/rationals, even though the corresponding angle is a
real multiple of pi. -/
noncomputable def gridAngle (T : ℕ) (w : ℂ) : ℝ :=
  (T:ℝ)*w.arg/(2*Real.pi)

theorem gridAngle_bounds (T : ℕ) (w : ℂ) :
    -(T:ℝ)/2 ≤ gridAngle T w ∧ gridAngle T w ≤ (T:ℝ)/2 := by
  have h := Complex.abs_arg_le_pi w
  have hp : 0 < 2*Real.pi := by positivity
  have hT : 0 ≤ (T:ℝ) := by positivity
  unfold gridAngle
  constructor
  · apply (le_div_iff₀ hp).2
    have hh := mul_le_mul_of_nonneg_left (abs_le.mp h).1 hT
    nlinarith
  · apply (div_le_iff₀ hp).2
    have hh := mul_le_mul_of_nonneg_left (abs_le.mp h).2 hT
    nlinarith

/-- All affine and constant probe centers have an actual omitted
point of the same model. We retain the witness point itself, not
just its angle: later radius and cusp arguments need that point. -/
theorem witness_exists {z : PairData} (M : PairModel z) (P : Probe) (T : ℕ) :
    ∃ w ∈ M.Uᶜ, dist w (fromArchive M (P.point z)) < radius ∧
      -(T:ℝ)/2 ≤ gridAngle T (toArchive M w) ∧
      gridAngle T (toArchive M w) ≤ (T:ℝ)/2 := by
  obtain ⟨w,hw,hd⟩ := OmittedGeometry.witness_of_no_disk M.U radius M.no_disk
    (fromArchive M (P.point z))
  exact ⟨w,hw,hd,gridAngle_bounds T _⟩

end ArchiveProbes
end Landau
