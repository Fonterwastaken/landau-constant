import Landau.ArchiveProbes
import Landau.ReflectiveProfile

namespace Landau
namespace PanelGeometry

open Set Metric SpectralAssembly SpectralReduction SpectralCover
open AnalyticBridge ReflectiveProfile
noncomputable section

def pCap (d : ℝ) : ℝ := radius+kappa*d*(1-d/radius)+d

theorem pCap_mono (d u : ℝ) (_hd : 0 ≤ d) (hdu : d ≤ u) (hu : u ≤ radius/2) :
    pCap d ≤ pCap u := by
  have hR : 0 < radius := by norm_num [radius]
  have hk : 0 ≤ kappa := by norm_num [kappa]
  have hh : 0 ≤ 1+kappa-kappa*(d+u)/radius := by
    have hsum : d+u ≤ radius := by linarith
    have h := (div_le_one hR).2 hsum
    have hm := mul_le_mul_of_nonneg_left h hk
    rw [mul_one, ← mul_div_assoc] at hm
    linarith
  have he : pCap u-pCap d = (u-d)*(1+kappa-kappa*(d+u)/radius) := by
    unfold pCap
    ring
  have hh' := mul_nonneg (sub_nonneg.mpr hdu) hh
  linarith

/-- Outward endpoint radii used in the original archive, for each
whole closed rectangle. No representative midpoint is used. -/
theorem endpoint_caps {z : PairData} (M : PairModel z) (i : Fin 21) (b : Rect)
    (hs : z.InSlab i) (hb : z.InRect b)
    (hu : (b.du:ℝ)/1000000 ≤ radius/2) :
    z.a ≤ min (upper i) (SpectralInfeasible.qCap ((b.dl:ℝ)/1000000)) ∧
    ‖M.p‖ ≤ min (upper i+2*((b.du:ℝ)/1000000)) (pCap ((b.du:ℝ)/1000000)) := by
  have hd := M.geometry.2.2.2.1
  have hld : (b.dl:ℝ)/1000000 ≤ z.d := by
    have h := hb.2.2.1
    linarith
  have hdu : z.d ≤ (b.du:ℝ)/1000000 := by
    have h := hb.2.2.2
    linarith
  have ham := M.geometry.2.2.1
  have hq : z.a ≤ SpectralInfeasible.qCap z.d := by
    unfold SpectralInfeasible.qCap
    linarith [M.sharp]
  have hp : ‖M.p‖ ≤ pCap z.d := by
    unfold pCap
    linarith [M.sharp,M.second_radius]
  exact ⟨le_min hs.2 (hq.trans (SpectralInfeasible.qCap_antitone _ _ (by positivity) hld)),
    le_min (by linarith [hs.2,M.second_radius]) (hp.trans (pCap_mono _ _ hd hdu hu))⟩

/-- For an omitted point and any point on the observation circle,
the actual distance is bounded below by the nearest-radius gap. -/
theorem clearance {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r : ℝ) (w p : ℂ) (hw : ‖w‖ = r) (hp : p ∈ M.Uᶜ) :
    lower i-r ≤ ‖w-p‖ := by
  have h := norm_sub_norm_le p w
  rw [norm_sub_rev p w] at h
  linarith [M.min_radius p hp,hs.1]

/-- Uniform density upper bound uses the lower stratum endpoint,
not the actual unknown nearest radius. -/
theorem density_top {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r : ℝ) (hr : 0 ≤ r) (hrA : r < lower i)
    (w : ℂ) (hw : ‖w‖ = r) :
    M.metric.rho w ≤ 2*lower i/((lower i)^2-r^2) := by
  have hA : 0 < lower i := lt_of_le_of_lt hr hrA
  have hza : r < z.a := hrA.trans_le hs.1
  have hza0 : 0 < z.a := lt_of_le_of_lt hr hza
  have h1 : 0 < (lower i)^2-r^2 := by
    nlinarith [mul_pos (sub_pos.mpr hrA) (show 0 < lower i+r by linarith)]
  have h2 : 0 < z.a^2-r^2 := by
    nlinarith [mul_pos (sub_pos.mpr hza) (show 0 < z.a+r by linarith)]
  have h := AnalyticBridge.density_upper M w (by rwa [hw])
  rw [hw] at h
  apply h.trans
  apply (div_le_div_iff₀ h2 h1).2
  have he : 2*lower i*(z.a^2-r^2)-2*z.a*((lower i)^2-r^2)
      = 2*(z.a-lower i)*(z.a*lower i+r^2) := by ring
  have hpos := mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (sub_nonneg.mpr hs.1))
    (add_nonneg (mul_nonneg hza0.le hA.le) (sq_nonneg r))
  linarith

/-- One generic checker for actual cusp-panel semantics in ANY slab.
The only geometric data left to certify for a particular cell are
the outward squared-distance enclosure and the rational channel
bounds. The density premises are now discharged from the same
actual PairModel. -/
theorem cell_from_model {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r : ℝ) (hr : 0 ≤ r) (hrA : r < lower i)
    (c : Channel) (a : Cell) (hc : checkChannel c = true)
    (ha : checkCell c a = true) (w p : ℂ)
    (hw : ‖w‖ = r) (hp : p ∈ M.Uᶜ)
    (hdmin : (c.dmin:ℝ) ≤ lower i-r)
    (htop : 2*lower i/((lower i)^2-r^2) ≤ (c.top:ℝ))
    (hD : 0 ≤ (a.D:ℝ)) (hsq : ‖w-p‖^2 ≤ (a.D:ℝ)^2) :
    0 ≤ (a.v:ℝ) ∧ (a.v:ℝ) ≤ SpectralEnergy.energy c.K (M.metric.rho w) := by
  have hwU : w ∈ M.U := nearest_ball M (by
    rw [mem_ball,dist_zero_right,hw]; exact hrA.trans_le hs.1)
  exact cell_sound c a hc ha ‖w-p‖ (M.metric.rho w)
    (hdmin.trans (clearance M i hs r w p hw hp))
    (SpectralProfile.distance_of_sq_bound _ _ (norm_nonneg _) hD hsq)
    (M.metric.cusp w hwU p hp) ((density_top M i hs r hr hrA w hw).trans htop)

/-- The projection-root radius bound is an elementary consequence
of a genuine omitted witness in the probe disk. This scalar form
accepts outward intervals for the parallel and perpendicular parts. -/
theorem projection_root (b x y R X Y : ℝ)
    (h : (b-x)^2+y^2 < R^2) (hx : x ≤ X) (hy : Y ≤ y^2)
    (hY : Y ≤ R^2) : b ≤ X+Real.sqrt (R^2-Y) := by
  have hs := Real.sq_sqrt (sub_nonneg.mpr hY)
  have hn := Real.sqrt_nonneg (R^2-Y)
  by_contra! hbad
  have hlt : Real.sqrt (R^2-Y) < b-x := by linarith
  have hmul := mul_pos (sub_pos.mpr hlt) (show 0 < b-x+Real.sqrt (R^2-Y) by linarith)
  nlinarith

end
end PanelGeometry
end Landau
