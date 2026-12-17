import Landau.ArchiveCellReceipt

namespace Landau.ArchivePairLeaf

open Set Metric MeasureTheory intervalIntegral SpectralAssembly SpectralReduction SpectralCover
open AnalyticBridge ArchiveOrdinaryLeaf ArchiveCellReceipt ActualPairPanels ReflectiveProfile
open ReflectiveScore
noncomputable section

/-- The selected endpoint may change between panels, but it is always
one of the SAME two actual omitted points of the fixed PairModel.
One unused zero cell suffices; no omitted point is chosen after seeing
the observation angle. -/
theorem minorant {z : PairData} (M : PairModel z) (i : Fin 21)
    (R : Rect) (hs : z.InSlab i) (hR : z.InRect R)
    (r : ℚ) (hr : 0 ≤ (r:ℝ)) (hra : (r:ℝ) < lower i)
    (c : Channel) (hc : checkChannel c = true)
    (hdmin : (c.dmin:ℝ) ≤ lower i-(r:ℝ))
    (htop : 2*lower i/((lower i)^2-(r:ℝ)^2) ≤ (c.top:ℝ))
    {N : ℕ} (a : Score N) (q : ℕ → ℚ)
    (P Q : Fin N → PointReceipt)
    (hP : ∀ k : Fin N,
      checkPoint r (q k.val) (q (k.val+1)) (-2*(R.hu:ℚ)/4096)
        (-2*(R.hl:ℚ)/4096) c (P k) = true)
    (hQ : ∀ k : Fin N,
      checkPoint r (q k.val) (q (k.val+1)) (1+2*(R.hl:ℚ)/4096)
        (1+2*(R.hu:ℚ)/4096) c (Q k) = true)
    (hu : (R.du:ℝ)/1000000 ≤ radius/2)
    (hRp : ∀ k : Fin N, min (upper i+2*((R.du:ℝ)/1000000))
      (PanelGeometry.pCap ((R.du:ℝ)/1000000)) ≤ ((P k).radiusUpper:ℝ))
    (hRq : ∀ k : Fin N, min (upper i) (SpectralInfeasible.qCap ((R.dl:ℝ)/1000000))
      ≤ ((Q k).radiusUpper:ℝ))
    (hv : ∀ k : Fin N, (a.panels k).v ≤ max (P k).cell.v (Q k).cell.v) :
    ∀ k < N, ∀ t ∈ Icc (endpoints q k) (endpoints q (k+1)),
      vals a k ≤ observation M r c.K t := by
  intro k hk t ht
  let k' : Fin N := ⟨k,hk⟩
  have hp := pair_sound M i R hs hR r (q k) (q (k+1)) hr hra c hc hdmin htop
    (P k') (Q k') (hP k') (hQ k') hu (hRp k') (hRq k') t ht.1 ht.2
  have hvR : ((a.panels k').v:ℝ) ≤
      ((max (P k').cell.v (Q k').cell.v : ℚ):ℝ) := by exact_mod_cast hv k'
  rw [ReflectiveScore.rat_cast_max] at hvR
  change vals a k ≤ _
  rw [vals,dite_eq_left hk]
  exact hvR.trans hp

/-- A fully checked pair-only leaf consumes a single ordinary analytic
cap for its own channel. The lower-profile premise is now derived
from two actual omitted points and the finite rational panel receipts. -/
theorem excludes {z : PairData} (M : PairModel z) (i : Fin 21)
    (R : Rect) (hs : z.InSlab i) (hR : z.InRect R)
    (r : ℚ) (hr : 0 ≤ (r:ℝ)) (hra : (r:ℝ) < lower i)
    (c : Channel) (hc : checkChannel c = true)
    (hdmin : (c.dmin:ℝ) ≤ lower i-(r:ℝ))
    (htop : 2*lower i/((lower i)^2-(r:ℝ)^2) ≤ (c.top:ℝ))
    {N : ℕ} (a : Score N) (ha : ReflectiveScore.check a = true)
    (q : ℕ → ℚ) (hmono : ∀ k < N, q k ≤ q (k+1)) (hperiod : q N=q 0+2)
    (P Q : Fin N → PointReceipt)
    (hP : ∀ k : Fin N,
      checkPoint r (q k.val) (q (k.val+1)) (-2*(R.hu:ℚ)/4096)
        (-2*(R.hl:ℚ)/4096) c (P k) = true)
    (hQ : ∀ k : Fin N,
      checkPoint r (q k.val) (q (k.val+1)) (1+2*(R.hl:ℚ)/4096)
        (1+2*(R.hu:ℚ)/4096) c (Q k) = true)
    (hu : (R.du:ℝ)/1000000 ≤ radius/2)
    (hRp : ∀ k : Fin N, min (upper i+2*((R.du:ℝ)/1000000))
      (PanelGeometry.pCap ((R.du:ℝ)/1000000)) ≤ ((P k).radiusUpper:ℝ))
    (hRq : ∀ k : Fin N, min (upper i) (SpectralInfeasible.qCap ((R.dl:ℝ)/1000000))
      ≤ ((Q k).radiusUpper:ℝ))
    (hv : ∀ k : Fin N, (a.panels k).v ≤ max (P k).cell.v (Q k).cell.v)
    (j : ℕ) (hj : 0 < j) (e : Fin N → ArcReceipt)
    (hArc : ∀ k : Fin N,
      checkArc j (q k.val) (q (k.val+1)) (a.panels k) (e k)=true)
    (hcap : ∀ v : ℂ, ‖v‖ ≤ 1 →
      (∫ t in (0:ℝ)..2*Real.pi, ArchivePhase.original M r c.K t*
        WeightedQuadratic.W j v t) ≤ (a.cap:ℝ)) : False :=
  fourier_excludes M i hs r c.K hr hra a ha q hmono hperiod j hj e hArc
    (minorant M i R hs hR r hr hra c hc hdmin htop a q P Q hP hQ hu hRp hRq hv) hcap

end
end Landau.ArchivePairLeaf
