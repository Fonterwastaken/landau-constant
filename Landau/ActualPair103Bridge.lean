import Landau.ActualPair103
import Landau.ActualPairPanels

namespace Landau.PairTerminal103

open Set Metric MeasureTheory intervalIntegral SpectralAssembly SpectralReduction
open AnalyticBridge ArchiveProbes ArchivePolar ActualPairPanels SpectralTerminal
noncomputable section

/-- Shift the actual archive observation circle by pi/2. The two
endpoints are now at the symmetric angles used by ActualPair103. -/
def actualRho {z : PairData} (M : PairModel z) (t : ℝ) : ℝ :=
  M.metric.rho (fromArchive M (polar r (t-Real.pi/2)))

theorem actual_rho_bounds {z : PairData} (M : PairModel z)
    (hs : z.InSlab 0) (t : ℝ) :
    1 ≤ actualRho M t ∧ actualRho M t ≤ top := by
  let w := fromArchive M (polar r (t-Real.pi/2))
  have hr : 0 ≤ r := by norm_num [r]
  have hra : r < lower 0 := by norm_num [r,lower]
  have hw : w ∈ M.U := observation_mem M 0 hs r _ hr hra
  have hn : ‖w‖ = r := by dsimp [w]; rw [from_norm,polar_norm r _ hr]
  refine ⟨M.metric.minimum w hw,?_⟩
  have h := PanelGeometry.density_top M 0 hs r hr hra w hn
  norm_num [lower,r,top] at h ⊢
  exact h

theorem actual_energy_continuous {z : PairData} (M : PairModel z)
    (hs : z.InSlab 0) :
    Continuous (fun t => SpectralEnergy.energy K (actualRho M t)) := by
  have h := observation_continuous M 0 hs r K (by norm_num [r])
    (by norm_num [r,lower])
  exact h.comp (continuous_id.sub continuous_const)

theorem nearest_distance {z : PairData} (M : PairModel z) (t : ℝ) :
    ‖fromArchive M (polar r (t-Real.pi/2))-(z.a:ℂ)‖ =
      distance z.a (-(Real.pi/2-z.h)) t := by
  have h := polar_distance_of_rep M (z.a:ℂ) z.a r (t-Real.pi/2)
    (Real.pi+z.h) (nearest_polar M)
  have he : (t-Real.pi/2)-(Real.pi+z.h) =
      t-(-(Real.pi/2-z.h))-2*Real.pi := by ring
  rw [he,Real.cos_sub_two_pi] at h
  unfold distance
  rw [← h,Real.sqrt_sq_eq_abs,abs_of_nonneg (norm_nonneg _)]

theorem second_distance {z : PairData} (M : PairModel z) (t : ℝ) :
    ‖fromArchive M (polar r (t-Real.pi/2))-M.p‖ =
      distance (z.m+z.d) (Real.pi/2-z.h) t := by
  have h := polar_distance_of_rep M M.p ‖M.p‖ r (t-Real.pi/2)
    (-z.h) (second_polar M)
  rw [← M.second_radius] at h
  have he : (t-Real.pi/2)-(-z.h) = t-(Real.pi/2-z.h) := by ring
  rw [he] at h
  unfold distance
  rw [← h,Real.sqrt_sq_eq_abs,abs_of_nonneg (norm_nonneg _)]

/-- Concrete archived rectangle [637,695,0,53230]: every geometric,
cusp, continuity, density and panel premise is discharged on the
actual normalized model. Only its explicit analytic integral cap
remains; it is not an assertion of unconditional exclusion. -/
theorem actual_record_exclusion {z : PairData} (M : PairModel z)
    (hs : z.InSlab 0) (hb : z.InRect record)
    (hcap : (∫ t in -Real.pi..Real.pi,
      SpectralEnergy.energy K (actualRho M t)*(1+Real.cos t)) ≤ 7/5) : False := by
  apply archived_record_exclusion z (actualRho M) M.geometry hs hb M.pi_eq
    (actual_energy_continuous M hs) (actual_rho_bounds M hs)
  · intro t
    have hw := observation_mem M 0 hs r (t-Real.pi/2)
      (by norm_num [r]) (by norm_num [r,lower])
    have hc := M.metric.cusp _ hw (z.a:ℂ) M.nearest
    rw [nearest_distance M t] at hc
    exact hc
  · intro t
    have hw := observation_mem M 0 hs r (t-Real.pi/2)
      (by norm_num [r]) (by norm_num [r,lower])
    have hc := M.metric.cusp _ hw M.p M.second
    rw [second_distance M t] at hc
    exact hc
  · exact hcap

end
end Landau.PairTerminal103
