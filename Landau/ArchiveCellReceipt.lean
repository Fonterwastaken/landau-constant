import Landau.ArchiveOrdinaryLeaf

namespace Landau.ArchiveCellReceipt

open Set Metric SpectralAssembly SpectralReduction SpectralCover
open AnalyticBridge ArchivePolar ArchiveProbes ActualPairPanels ReflectiveProfile SpectralProfile
noncomputable section

/-- An interval cosine receipt is a proof about a whole rectangle of
real angles. The fallback -1 covers intervals crossing a minimum. -/
structure CosReceipt where
  lower : ℚ
  A : ℚ
  turns : ℤ
  endpoint : GridPanels.End

def CosGood (tl tu al au : ℚ) (c : CosReceipt) : Prop :=
  c.lower ≤ -1 ∨
    (0 ≤ c.A ∧ c.A ≤ 1 ∧
     -c.A ≤ tl-au-2*(c.turns:ℚ) ∧
     tu-al-2*(c.turns:ℚ) ≤ c.A ∧
     GridPanels.check c.A c.endpoint = true ∧
     c.lower ≤ c.endpoint.cl)

instance (tl tu al au : ℚ) (c : CosReceipt) : Decidable (CosGood tl tu al au c) := by
  unfold CosGood
  infer_instance

def checkCos (tl tu al au : ℚ) (c : CosReceipt) : Bool :=
  decide (CosGood tl tu al au c)

/-- Real angles may vary anywhere in their intervals. Neither the
observation angle nor the witness angle is replaced by a grid sample. -/
theorem cos_sound (tl tu al au : ℚ) (c : CosReceipt)
    (hc : checkCos tl tu al au c = true) (t θ : ℝ)
    (htl : Real.pi*(tl:ℝ) ≤ t) (htu : t ≤ Real.pi*(tu:ℝ))
    (hal : Real.pi*(al:ℝ) ≤ θ) (hau : θ ≤ Real.pi*(au:ℝ)) :
    (c.lower:ℝ) ≤ Real.cos (t-θ) := by
  rcases (show CosGood tl tu al au c from of_decide_eq_true hc) with h | h
  · exact (show (c.lower:ℝ) ≤ -1 by exact_mod_cast h).trans (Real.neg_one_le_cos _)
  · obtain ⟨h0,h1,hl,hu,he,hcl⟩ := h
    have h0R : 0 ≤ (c.A:ℝ) := by exact_mod_cast h0
    have h1R : (c.A:ℝ) ≤ 1 := by exact_mod_cast h1
    have hlR : -(c.A:ℝ) ≤ (tl:ℝ)-(au:ℝ)-2*(c.turns:ℝ) := by exact_mod_cast hl
    have huR : (tu:ℝ)-(al:ℝ)-2*(c.turns:ℝ) ≤ (c.A:ℝ) := by exact_mod_cast hu
    have hl' := mul_le_mul_of_nonneg_left hlR Real.pi_pos.le
    have hu' := mul_le_mul_of_nonneg_left huR Real.pi_pos.le
    have hA0 : 0 ≤ Real.pi*(c.A:ℝ) := mul_nonneg Real.pi_pos.le h0R
    have hA1 : Real.pi*(c.A:ℝ) ≤ Real.pi := by
      simpa using mul_le_mul_of_nonneg_left h1R Real.pi_pos.le
    have hleft : -(Real.pi*(c.A:ℝ)) ≤ t-θ-(c.turns:ℝ)*(2*Real.pi) := by
      nlinarith only [hl',htl,hau]
    have hright : t-θ-(c.turns:ℝ)*(2*Real.pi) ≤ Real.pi*(c.A:ℝ) := by
      nlinarith only [hu',htu,hal]
    have hcos := GridPanels.cos_interval t θ (Real.pi*(c.A:ℝ)) c.turns
      hA0 hA1 hleft hright
    exact (show (c.lower:ℝ) ≤ (c.endpoint.cl:ℝ) by exact_mod_cast hcl).trans
      ((GridPanels.sound c.A c.endpoint he).1.trans hcos)

/-- Radius and rounded-distance receipts for one actual omitted point.
A zero cell is treated separately: the saturated last index is not
a bound on arbitrary distances larger than one. -/
structure PointReceipt where
  radiusUpper : ℚ
  cosine : CosReceipt
  cell : Cell

def PointGood (r tl tu al au : ℚ) (c : Channel) (p : PointReceipt) : Prop :=
  checkCell c p.cell = true ∧
  (p.cell.v=0 ∨
    (checkCos tl tu al au p.cosine = true ∧
     0 ≤ p.cell.D ∧
     r^2+p.radiusUpper^2-2*r*p.radiusUpper*p.cosine.lower ≤ p.cell.D^2))

instance (r tl tu al au : ℚ) (c : Channel) (p : PointReceipt) :
    Decidable (PointGood r tl tu al au c p) := by
  unfold PointGood
  infer_instance

def checkPoint (r tl tu al au : ℚ) (c : Channel) (p : PointReceipt) : Bool :=
  decide (PointGood r tl tu al au c p)

/-- A certified lower cell for one fixed actual omitted point and its
entire real angular interval. This is the common pair/witness primitive. -/
theorem point_sound {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r tl tu al au : ℚ)
    (hr : 0 ≤ (r:ℝ)) (hra : (r:ℝ) < lower i)
    (c : Channel) (hc : checkChannel c = true)
    (hdmin : (c.dmin:ℝ) ≤ lower i-(r:ℝ))
    (htop : 2*lower i/((lower i)^2-(r:ℝ)^2) ≤ (c.top:ℝ))
    (p : PointReceipt) (hp : checkPoint r tl tu al au c p = true)
    (w : ℂ) (hw : w ∈ M.Uᶜ) (θ : ℝ)
    (hrep : toArchive M w=polar ‖w‖ θ)
    (hB : ‖w‖ ≤ (p.radiusUpper:ℝ))
    (hal : Real.pi*(al:ℝ) ≤ θ) (hau : θ ≤ Real.pi*(au:ℝ))
    (t : ℝ) (htl : Real.pi*(tl:ℝ) ≤ t) (htu : t ≤ Real.pi*(tu:ℝ)) :
    (p.cell.v:ℝ) ≤ observation M r c.K t := by
  obtain ⟨hcell,h⟩ : PointGood r tl tu al au c p := of_decide_eq_true hp
  rcases h with hz | ⟨hcos,hD,hround⟩
  · have hzR : (p.cell.v:ℝ)=0 := by exact_mod_cast hz
    rw [hzR]
    exact zero_panel M i hs r t hr hra c hc htop
  · have hcosR := cos_sound tl tu al au p.cosine hcos t θ htl htu hal hau
    have hDR : 0 ≤ (p.cell.D:ℝ) := by exact_mod_cast hD
    have hroundR : sqDist (r:ℝ) (p.radiusUpper:ℝ) (p.cosine.lower:ℝ) ≤ (p.cell.D:ℝ)^2 := by
      have hh : (r:ℝ)^2+(p.radiusUpper:ℝ)^2-2*(r:ℝ)*(p.radiusUpper:ℝ)*(p.cosine.lower:ℝ) ≤ (p.cell.D:ℝ)^2 := by
        exact_mod_cast hround
      unfold sqDist
      convert hh using 1
      ring
    exact (cell_of_rep M i hs r t ‖w‖ θ p.radiusUpper p.cosine.lower hr hra
      w hw hrep rfl hB hcosR c p.cell hc hcell hroundR hDR hdmin htop).2

/-- The two endpoint intervals are consequences of the rectangle
rather than independent assumptions on the unknown counterexample. -/
theorem pair_sound {z : PairData} (M : PairModel z) (i : Fin 21)
    (R : Rect) (hs : z.InSlab i) (hR : z.InRect R)
    (r tl tu : ℚ) (hr : 0 ≤ (r:ℝ)) (hra : (r:ℝ) < lower i)
    (c : Channel) (hc : checkChannel c = true)
    (hdmin : (c.dmin:ℝ) ≤ lower i-(r:ℝ))
    (htop : 2*lower i/((lower i)^2-(r:ℝ)^2) ≤ (c.top:ℝ))
    (p q : PointReceipt)
    (hp : checkPoint r tl tu (-2*(R.hu:ℚ)/4096) (-2*(R.hl:ℚ)/4096) c p = true)
    (hq : checkPoint r tl tu (1+2*(R.hl:ℚ)/4096) (1+2*(R.hu:ℚ)/4096) c q = true)
    (hu : (R.du:ℝ)/1000000 ≤ radius/2)
    (hP : min (upper i+2*((R.du:ℝ)/1000000))
      (PanelGeometry.pCap ((R.du:ℝ)/1000000)) ≤ (p.radiusUpper:ℝ))
    (hQ : min (upper i) (SpectralInfeasible.qCap ((R.dl:ℝ)/1000000)) ≤ (q.radiusUpper:ℝ))
    (t : ℝ) (htl : Real.pi*(tl:ℝ) ≤ t) (htu : t ≤ Real.pi*(tu:ℝ)) :
    max (p.cell.v:ℝ) (q.cell.v:ℝ) ≤ observation M r c.K t := by
  obtain ⟨hql,hpl⟩ := PanelGeometry.endpoint_caps M i R hs hR hu
  obtain ⟨hhl,hhu⟩ := h_bounds M R hR
  have hpL : Real.pi*((-2*(R.hu:ℚ)/4096:ℚ):ℝ) ≤ -z.h := by
    push_cast
    linarith only [hhu]
  have hpU : -z.h ≤ Real.pi*((-2*(R.hl:ℚ)/4096:ℚ):ℝ) := by
    push_cast
    linarith only [hhl]
  have hqL : Real.pi*((1+2*(R.hl:ℚ)/4096:ℚ):ℝ) ≤ Real.pi+z.h := by
    push_cast
    linarith only [hhl]
  have hqU : Real.pi+z.h ≤ Real.pi*((1+2*(R.hu:ℚ)/4096:ℚ):ℝ) := by
    push_cast
    linarith only [hhu]
  have hnorm : ‖(z.a:ℂ)‖ = z.a := by
    rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg]
    linarith [M.geometry.1]
  have hqrep : toArchive M (z.a:ℂ)=polar ‖(z.a:ℂ)‖ (Real.pi+z.h) := by
    rw [hnorm]
    exact nearest_polar M
  have hp' := point_sound M i hs r tl tu _ _ hr hra c hc hdmin htop p hp
    M.p M.second (-z.h) (second_polar M) (hpl.trans hP) hpL hpU t htl htu
  have hq' := point_sound M i hs r tl tu _ _ hr hra c hc hdmin htop q hq
    (z.a:ℂ) M.nearest (Real.pi+z.h) hqrep (by rw [hnorm]; exact hql.trans hQ)
    hqL hqU t htl htu
  exact max_le hp' hq'

end
end Landau.ArchiveCellReceipt
