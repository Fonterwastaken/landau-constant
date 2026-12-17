import Landau.ArchivePhase
import Landau.GridPanels
import Mathlib.Analysis.Real.Pi.Bounds

namespace Landau.ArchiveOrdinaryLeaf

open Set Metric MeasureTheory intervalIntegral SpectralAssembly SpectralReduction
open AnalyticBridge ReflectiveScore TerminalPanels ActualPairPanels
noncomputable section

/-- All panels are rational multiples of pi. The full-circle interval
and the actual endpoint order are explicit hypotheses, not a sampled
or floating-point interpretation of the grid. -/
def endpoints (q : ℕ → ℚ) (k : ℕ) : ℝ := Real.pi*(q k:ℝ)

theorem endpoints_mono (q : ℕ → ℚ) (N : ℕ)
    (hq : ∀ k < N, q k ≤ q (k+1)) :
    ∀ k < N, endpoints q k ≤ endpoints q (k+1) := by
  intro k hk
  unfold endpoints
  exact mul_le_mul_of_nonneg_left (by exact_mod_cast hq k hk) Real.pi_pos.le

/-- A compact receipt for the two trig endpoints of a panel, the
rational lower bound on its length, and the four outward integrals. -/
structure ArcReceipt where
  left : GridPanels.End
  right : GridPanels.End

def ArcGood (j : ℕ) (a b : ℚ) (p : Panel) (e : ArcReceipt) : Prop :=
  a ≤ b ∧
  p.w ≤ (314159265358979323846/100000000000000000000:ℚ)*(b-a) ∧
  GridPanels.check ((j:ℚ)*a) e.left = true ∧
  GridPanels.check ((j:ℚ)*b) e.right = true ∧
  p.cl ≤ (e.right.sl-e.left.su)/(j:ℚ) ∧
  (e.right.su-e.left.sl)/(j:ℚ) ≤ p.cu ∧
  p.sl ≤ (e.left.cl-e.right.cu)/(j:ℚ) ∧
  (e.left.cu-e.right.cl)/(j:ℚ) ≤ p.su

instance (j : ℕ) (a b : ℚ) (p : Panel) (e : ArcReceipt) :
    Decidable (ArcGood j a b p e) := by
  unfold ArcGood
  infer_instance

def checkArc (j : ℕ) (a b : ℚ) (p : Panel) (e : ArcReceipt) : Bool :=
  decide (ArcGood j a b p e)

/-- Rational endpoint receipts are sufficient for all five real
panel integral inequalities; the true trig functions are used. -/
theorem arc_sound (j : ℕ) (hj : 0 < j) (a b : ℚ) (p : Panel)
    (e : ArcReceipt) (hc : checkArc j a b p e = true) :
    (p.w:ℝ) ≤ Real.pi*(b:ℝ)-Real.pi*(a:ℝ) ∧
    (p.cl:ℝ) ≤ (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.cos ((j:ℝ)*t)) ∧
    (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.cos ((j:ℝ)*t)) ≤ (p.cu:ℝ) ∧
    (p.sl:ℝ) ≤ (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.sin ((j:ℝ)*t)) ∧
    (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.sin ((j:ℝ)*t)) ≤ (p.su:ℝ) := by
  obtain ⟨hab,hw,hl,hr,hcl,hcu,hsl,hsu⟩ : ArcGood j a b p e :=
    of_decide_eq_true hc
  obtain ⟨cl,cu,sl,su⟩ := GridPanels.arc j hj a b e.left e.right hl hr
  have hpi : (314159265358979323846/100000000000000000000:ℝ) ≤ Real.pi :=
    calc
      _ = (3.14159265358979323846 : ℝ) := by norm_num
      _ ≤ Real.pi := Real.pi_gt_d20.le
  have habR : (a:ℝ) ≤ (b:ℝ) := by exact_mod_cast hab
  have hwR : (p.w:ℝ) ≤ (314159265358979323846/100000000000000000000:ℝ)*
      ((b:ℝ)-(a:ℝ)) := by
    have h := (Rat.cast_mono (K := ℝ)) hw
    push_cast at h
    exact h
  have hlength := hwR.trans (mul_le_mul_of_nonneg_right hpi (sub_nonneg.mpr habR))
  refine ⟨?_,?_,?_,?_,?_⟩
  · linarith only [hlength, show Real.pi*((b:ℝ)-(a:ℝ))=
      Real.pi*(b:ℝ)-Real.pi*(a:ℝ) by ring]
  · exact (show (p.cl:ℝ) ≤ (((e.right.sl-e.left.su)/(j:ℚ):ℚ):ℝ) by exact_mod_cast hcl).trans cl
  · exact cu.trans (by exact_mod_cast hcu)
  · exact (show (p.sl:ℝ) ≤ (((e.left.cl-e.right.cu)/(j:ℚ):ℚ):ℝ) by exact_mod_cast hsl).trans sl
  · exact su.trans (by exact_mod_cast hsu)

theorem panel_bounds {N : ℕ} (a : Score N) (q : ℕ → ℚ)
    (j : ℕ) (hj : 0 < j) (e : Fin N → ArcReceipt)
    (hc : ∀ i : Fin N, checkArc j (q i.val) (q (i.val+1)) (a.panels i) (e i)=true) :
    PanelBounds a (endpoints q) (fun t => Real.cos ((j:ℝ)*t))
      (fun t => Real.sin ((j:ℝ)*t)) := by
  intro i
  exact arc_sound j hj _ _ _ _ (hc i)

/-- The ordinary Fourier score contradiction, now on the genuine
archive circle. The remaining geometric obligation is that each
stored lower value is a lower bound at EVERY angle of its panel. -/
theorem fourier_excludes {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r K : ℝ) (hr : 0 ≤ r) (hra : r < SpectralReduction.lower i)
    {N : ℕ} (a : Score N) (hcheck : check a = true)
    (q : ℕ → ℚ) (hq : ∀ k < N, q k ≤ q (k+1))
    (hperiod : q N=q 0+2)
    (j : ℕ) (hj : 0 < j) (e : Fin N → ArcReceipt)
    (hc : ∀ k : Fin N, checkArc j (q k.val) (q (k.val+1)) (a.panels k) (e k)=true)
    (hminor : ∀ k < N, ∀ t ∈ Icc (endpoints q k) (endpoints q (k+1)),
      vals a k ≤ observation M r K t)
    (hcap : ∀ v : ℂ, ‖v‖ ≤ 1 →
      (∫ t in (0:ℝ)..2*Real.pi, ArchivePhase.original M r K t*WeightedQuadratic.W j v t)
        ≤ (a.cap:ℝ)) : False := by
  have hu : endpoints q N=endpoints q 0+2*Real.pi := by
    unfold endpoints
    rw [hperiod]
    push_cast
    ring
  apply panel_score_sound a hcheck (endpoints q) (observation M r K)
    (fun t => Real.cos ((j:ℝ)*t)) (fun t => Real.sin ((j:ℝ)*t))
    (observation_continuous M i hs r K hr hra)
    (Real.continuous_cos.comp (continuous_const.mul continuous_id))
    (Real.continuous_sin.comp (continuous_const.mul continuous_id))
    (fun t => Real.cos_sq_add_sin_sq _)
    (endpoints_mono q N hq) hminor (panel_bounds a q j hj e hc)
  intro c s hcs
  simp_rw [←ArchivePhase.real_phase j hj c s]
  rw [hu]
  exact ArchivePhase.archive_cap M r K a.cap (endpoints q 0) j _
    (ArchivePhase.real_phase_norm c s hcs) hcap

/-- Zero-frequency scores are not Fourier scores with C=cos(0):
they use exactly the constant weight one. -/
theorem plain_excludes {z : PairData} (M : PairModel z) (i : Fin 21)
    (hs : z.InSlab i) (r K : ℝ) (hr : 0 ≤ r) (hra : r < SpectralReduction.lower i)
    {N : ℕ} (a : Score N) (hcheck : checkWeighted a = true)
    (q : ℕ → ℚ) (hq : ∀ k < N, q k ≤ q (k+1))
    (hperiod : q N=q 0+2)
    (hw : ∀ k : Fin N, ((a.panels k).w:ℝ) ≤ endpoints q (k.val+1)-endpoints q k.val)
    (hminor : ∀ k < N, ∀ t ∈ Icc (endpoints q k) (endpoints q (k+1)),
      vals a k ≤ observation M r K t)
    (hcap : ∀ v : ℂ, ‖v‖ ≤ 1 →
      (∫ t in (0:ℝ)..2*Real.pi, ArchivePhase.original M r K t*WeightedQuadratic.W 0 v t)
        ≤ (a.cap:ℝ)) : False := by
  have hu : endpoints q N=endpoints q 0+2*Real.pi := by
    unfold endpoints
    rw [hperiod]
    push_cast
    ring
  apply weighted_sound a hcheck (endpoints q) (observation M r K) (fun _ => 1)
    (observation_continuous M i hs r K hr hra) continuous_const
    (endpoints_mono q N hq) hminor (fun _ => zero_le_one)
  · intro k
    simpa using hw k
  · rw [hu]
    have h := ArchivePhase.archive_cap M r K a.cap (endpoints q 0) 0 0
      (by norm_num) hcap
    simpa [WeightedQuadratic.W] using h

end
end Landau.ArchiveOrdinaryLeaf
