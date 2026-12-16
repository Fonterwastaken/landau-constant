import Landau.ArchivePolar
import Landau.ArchiveTree

namespace Landau.ActualPairPanels

open Set Metric SpectralAssembly SpectralReduction SpectralCover
open AnalyticBridge ArchiveProbes ArchivePolar ReflectiveProfile SpectralProfile
noncomputable section

def observation {z : PairData} (M : PairModel z) (r K : ℝ) (t : ℝ) : ℝ :=
  SpectralEnergy.energy K (M.metric.rho (fromArchive M (polar r t)))

/-- The actual observation circle stays inside the domain. -/
theorem observation_mem {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r t : ℝ) (hr : 0 ≤ r) (hra : r < lower i) :
    fromArchive M (polar r t) ∈ M.U := by
  apply nearest_ball M
  rw [mem_ball,dist_zero_right,from_norm,polar_norm r t hr]
  exact hra.trans_le hs.1

/-- Zero clipped entries need no distance bound: in particular the
saturated last squared-distance index cannot be used as if it were
an upper distance bound for points farther than one. -/
theorem zero_panel {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r t : ℝ) (hr : 0 ≤ r) (hra : r < lower i)
    (c : Channel) (hc : checkChannel c = true)
    (htop : 2*lower i/((lower i)^2-r^2) ≤ (c.top:ℝ)) :
    0 ≤ observation M r c.K t := by
  let w := fromArchive M (polar r t)
  have hw : w ∈ M.U := observation_mem M i hs r t hr hra
  have hn : ‖w‖ = r := by dsimp [w]; rw [from_norm,polar_norm r t hr]
  have hmin := M.metric.minimum w hw
  have hupper := (PanelGeometry.density_top M i hs r hr hra w hn).trans htop
  obtain ⟨_,_,_,he,heTop⟩ := channel_sound c hc
  have h := SpectralEnergy.energy_endpoint_min (c.K:ℝ) 1 c.top
    (M.metric.rho w) (by norm_num) hmin hupper
  rw [show SpectralEnergy.energy (c.K:ℝ) 1 = 0 by simp [SpectralEnergy.energy],
    min_eq_left (he.trans heTop)] at h
  exact h

theorem polar_distance_of_rep {z : PairData} (M : PairModel z)
    (p : ℂ) (b r t θ : ℝ) (hp : toArchive M p = polar b θ) :
    ‖fromArchive M (polar r t)-p‖^2 = sqDist r b (Real.cos (t-θ)) := by
  have h := from_distance M (polar r t) (toArchive M p)
  rw [inverse,dist_eq_norm,dist_eq_norm,hp] at h
  rw [h,distance_sq]

/-- A panel contribution from a specified actual omitted point.
This form accepts an exact polar representation, so the endpoint
pi+h need not be incorrectly treated as a principal argument. -/
theorem cell_of_rep {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r t b θ B c₀ : ℝ)
    (hr : 0 ≤ r) (hra : r < lower i) (p : ℂ) (hp : p ∈ M.Uᶜ)
    (hrep : toArchive M p = polar b θ) (hb : b = ‖p‖) (hB : b ≤ B)
    (hcos : c₀ ≤ Real.cos (t-θ))
    (c : Channel) (a : Cell) (hc : checkChannel c = true)
    (ha : checkCell c a = true)
    (hround : sqDist r B c₀ ≤ (a.D:ℝ)^2) (hD : 0 ≤ (a.D:ℝ))
    (hdmin : (c.dmin:ℝ) ≤ lower i-r)
    (htop : 2*lower i/((lower i)^2-r^2) ≤ (c.top:ℝ)) :
    0 ≤ (a.v:ℝ) ∧ (a.v:ℝ) ≤ observation M r c.K t := by
  have hw : ‖fromArchive M (polar r t)‖ = r := by
    rw [from_norm,polar_norm r t hr]
  have hpr : r ≤ b := by rw [hb]; exact hra.le.trans (hs.1.trans (M.min_radius p hp))
  have hsqu : ‖fromArchive M (polar r t)-p‖^2 ≤ (a.D:ℝ)^2 := by
    rw [polar_distance_of_rep M p b r t θ hrep]
    exact (sqDist_upper r b B c₀ _ hr hpr hB (Real.cos_le_one _) hcos).trans hround
  exact PanelGeometry.cell_from_model M i hs r hr hra c a hc ha
    (fromArchive M (polar r t)) p hw hp hdmin htop hD hsqu

/-- Actual nearest endpoint and second endpoint bounds, with the
archive's correct angle signs. Both use the same actual metric. -/
theorem pair_cells {z : PairData} (M : PairModel z) (i : Fin 21)
    (R : Rect) (hs : z.InSlab i) (hR : z.InRect R)
    (hu : (R.du:ℝ)/1000000 ≤ radius/2)
    (r t Bp Bq cp cq : ℝ) (hr : 0 ≤ r) (hra : r < lower i)
    (hp : min (upper i+2*((R.du:ℝ)/1000000))
      (PanelGeometry.pCap ((R.du:ℝ)/1000000)) ≤ Bp)
    (hq : min (upper i) (SpectralInfeasible.qCap ((R.dl:ℝ)/1000000)) ≤ Bq)
    (hcp : cp ≤ Real.cos (t+z.h))
    (hcq : cq ≤ Real.cos (t-(Real.pi+z.h)))
    (c : Channel) (a b : Cell) (hc : checkChannel c = true)
    (ha : checkCell c a = true) (hb : checkCell c b = true)
    (hda : 0 ≤ (a.D:ℝ)) (hdb : 0 ≤ (b.D:ℝ))
    (hra' : sqDist r Bp cp ≤ (a.D:ℝ)^2)
    (hrb' : sqDist r Bq cq ≤ (b.D:ℝ)^2)
    (hdmin : (c.dmin:ℝ) ≤ lower i-r)
    (htop : 2*lower i/((lower i)^2-r^2) ≤ (c.top:ℝ)) :
    max (a.v:ℝ) (b.v:ℝ) ≤ observation M r c.K t := by
  obtain ⟨hQ,hP⟩ := PanelGeometry.endpoint_caps M i R hs hR hu
  have hqnorm : z.a = ‖(z.a:ℂ)‖ := by
    rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg]
    linarith [M.geometry.1]
  have hp' := cell_of_rep M i hs r t ‖M.p‖ (-z.h) Bp cp hr hra M.p
    M.second (second_polar M) rfl (hP.trans hp)
    (by simpa only [sub_neg_eq_add] using hcp) c a hc ha hra' hda hdmin htop
  have hq' := cell_of_rep M i hs r t z.a (Real.pi+z.h) Bq cq hr hra
    (z.a:ℂ) M.nearest (nearest_polar M) hqnorm (hQ.trans hq)
    hcq c b hc hb hrb' hdb hdmin htop
  exact max_le hp'.2 hq'.2

/-- The exact angular parameter is bounded by the rectangle ticks.
In particular it is not replaced by the midpoint of the rectangle. -/
theorem h_bounds {z : PairData} (M : PairModel z) (R : Rect)
    (hR : z.InRect R) :
    Real.pi*(2*(R.hl:ℝ)/4096) ≤ z.h ∧
      z.h ≤ Real.pi*(2*(R.hu:ℝ)/4096) := by
  have hpi : 0 < 2*Real.pi := by positivity
  have hl := hR.1
  have hu := hR.2.1
  rw [M.pi_eq] at hl hu
  have hl' := (le_div_iff₀ hpi).mp hl
  have hu' := (div_le_iff₀ hpi).mp hu
  constructor <;> nlinarith only [hl',hu']

/-- Every actual energy along the archive circle is continuous,
including at the angle wrap. -/
theorem observation_continuous {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r K : ℝ) (hr : 0 ≤ r) (hra : r < lower i) :
    Continuous (observation M r K) := by
  let w : ℝ → ℂ := fun t => fromArchive M (polar r t)
  have hw : Continuous w := by
    unfold w fromArchive polar
    split_ifs
    · fun_prop
    · fun_prop
  have hρ : Continuous (fun t => M.metric.rho (w t)) :=
    continuous_iff_continuousOn_univ.mpr
      (M.metric.continuous.comp hw.continuousOn (fun t _ => observation_mem M i hs r t hr hra))
  have hn (t : ℝ) : M.metric.rho (w t) ≠ 0 :=
    ne_of_gt (lt_of_lt_of_le zero_lt_one
      (M.metric.minimum _ (observation_mem M i hs r t hr hra)))
  change Continuous (fun t => Real.log (M.metric.rho (w t))-K*((M.metric.rho (w t))^2-1))
  exact (hρ.log hn).sub (continuous_const.mul ((hρ.pow 2).sub continuous_const))

/-- Witness proximity in archive coordinates follows from the actual
omitted point, rather than a newly selected witness at each leaf. -/
theorem witness_close {z : PairData} (M : PairModel z) (A : ArchiveTree.Assignment M)
    (P : Probe) : dist (toArchive M (A.point P)) (P.point z) < radius := by
  have h := from_distance M (toArchive M (A.point P)) (P.point z)
  rw [inverse] at h
  rw [← h]
  exact A.close P

/-- Cartesian projection of a polar witness onto a center. Completing
the square gives the projection-root calculation in radius_bound. -/
theorem projection_identity (b θ : ℝ) (c : ℂ) :
    ‖polar b θ-c‖^2 =
      (b-(c.re*Real.cos θ+c.im*Real.sin θ))^2+
      (-c.re*Real.sin θ+c.im*Real.cos θ)^2 := by
  rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply,
    Complex.sub_re,Complex.sub_im,polar_re,polar_im]
  have h := Real.cos_sq_add_sin_sq θ
  calc
    _ = b^2*((Real.cos θ)^2+(Real.sin θ)^2)-
        2*b*(c.re*Real.cos θ+c.im*Real.sin θ)+c.re^2+c.im^2 := by ring
    _ = b^2-2*b*(c.re*Real.cos θ+c.im*Real.sin θ)+c.re^2+c.im^2 := by rw [h,mul_one]
    _ = _ := by
      calc
        _ = b^2-2*b*(c.re*Real.cos θ+c.im*Real.sin θ)+
            (c.re^2+c.im^2)*((Real.cos θ)^2+(Real.sin θ)^2) := by rw [h,mul_one]
        _ = _ := by ring

/-- Outward projection-root certificate for the SAME selected witness.
A proposed rational X bounds the parallel projection and Y bounds the
square of its perpendicular projection from below. -/
theorem witness_radius {z : PairData} (M : PairModel z) (A : ArchiveTree.Assignment M)
    (P : Probe) (X Y : ℝ)
    (hx : (P.point z).re*Real.cos (toArchive M (A.point P)).arg+
      (P.point z).im*Real.sin (toArchive M (A.point P)).arg ≤ X)
    (hy : Y ≤ (-(P.point z).re*Real.sin (toArchive M (A.point P)).arg+
      (P.point z).im*Real.cos (toArchive M (A.point P)).arg)^2)
    (hY : Y ≤ radius^2) :
    ‖A.point P‖ ≤ X+Real.sqrt (radius^2-Y) := by
  let θ := (toArchive M (A.point P)).arg
  have hrep : toArchive M (A.point P) = polar ‖A.point P‖ θ := by
    rw [← to_norm M (A.point P)]
    exact (polar_arg _).symm
  have hdist := witness_close M A P
  rw [dist_eq_norm,hrep] at hdist
  have hsq : ‖polar ‖A.point P‖ θ-P.point z‖^2 < radius^2 := by
    nlinarith [mul_pos (sub_pos.mpr hdist)
      (show 0 < radius+‖polar ‖A.point P‖ θ-P.point z‖ by
        have h : 0 < radius := by norm_num [radius]
        positivity)]
  rw [projection_identity] at hsq
  exact PanelGeometry.projection_root _ _ _ radius X Y hsq hx hy hY

/-- Conditional endpoint tightening in the near branch. The first
radius is always minimal; no assumption on the witness angle is needed. -/
theorem conditional_near {z : PairData} (M : PairModel z)
    (p : ℂ) (hp : p ∈ M.Uᶜ) (Z : ℝ) (hZ : ‖p‖ ≤ Z) :
    z.a ≤ Z ∧ ‖M.p‖ ≤ Z+2*z.d := by
  have h := (M.min_radius p hp).trans hZ
  exact ⟨h,by linarith [M.geometry.2.2.1,M.second_radius]⟩

/-- Conditional endpoint tightening in the outside-cone branch.
The same witness must belong to the cone defining the second minimum. -/
theorem conditional_outside {z : PairData} (M : PairModel z)
    (p : ℂ) (hp : p ∈ M.Uᶜ) (Z : ℝ) (hZ : ‖p‖ ≤ Z)
    (hc : p.re ≤ Real.cos (3/10)*‖p‖) :
    ‖M.p‖ ≤ Z ∧ z.a ≤ Z-2*z.d := by
  have h := (M.cone_min p hp hc).trans hZ
  exact ⟨h,by linarith [M.geometry.2.2.1,M.second_radius]⟩

/-- In the rotated/reflected archive, being outside the nearest cone
is exactly a cosine inequality relative to the angle pi+h.
This proof uses the two exact laws of cosines and cancels positive
radii; the reflection does not change the angle separation. -/
theorem outside_from_archive {z : PairData} (M : PairModel z)
    (p : ℂ) (hp : p ∈ M.Uᶜ) (θ : ℝ)
    (hrep : toArchive M p = polar ‖p‖ θ)
    (hc : Real.cos (θ-(Real.pi+z.h)) ≤ Real.cos (3/10)) :
    p.re ≤ Real.cos (3/10)*‖p‖ := by
  have ha : 0 < z.a := by linarith [M.geometry.1]
  have hb : 0 < ‖p‖ := ha.trans_le (M.min_radius p hp)
  have he := ArchiveProbes.distance M p (z.a:ℂ)
  rw [dist_eq_norm,dist_eq_norm,hrep,nearest_polar M] at he
  have hs := congrArg (fun x : ℝ => x^2) he
  change ‖polar ‖p‖ θ-polar z.a (Real.pi+z.h)‖^2 =
      ‖p-(z.a:ℂ)‖^2 at hs
  rw [distance_sq,← Complex.normSq_eq_norm_sq,Complex.normSq_apply,
    Complex.sub_re,Complex.sub_im,Complex.ofReal_re,Complex.ofReal_im,sub_zero] at hs
  have hnorm := Complex.sq_norm p
  rw [Complex.normSq_apply] at hnorm
  unfold sqDist at hs
  have hp0 : 0 ≤ z.a*(‖p‖*(Real.cos (3/10)-Real.cos (θ-(Real.pi+z.h)))) :=
    mul_nonneg ha.le (mul_nonneg hb.le (sub_nonneg.mpr hc))
  by_contra! hbad
  have hneg : 0 < z.a*(p.re-Real.cos (3/10)*‖p‖) :=
    mul_pos ha (sub_pos.mpr hbad)
  nlinarith only [hs,hnorm,hp0,hneg]


end
end Landau.ActualPairPanels
