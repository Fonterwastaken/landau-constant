import Landau.TrigReflection
import Landau.ArchivePolar

namespace Landau.GridPanels

open Set MeasureTheory intervalIntegral
noncomputable section

/-- A rational enclosure of sine and cosine at an arbitrary rational
multiple of pi. The proposed period shift and half-turn are checked. -/
structure End where
  q : ℚ
  turns : ℤ
  flip : Bool
  cl : ℚ
  cu : ℚ
  sl : ℚ
  su : ℚ
  deriving Repr

def Good (a : ℚ) (e : End) : Prop :=
  a = e.q+2*(e.turns:ℚ)+(if e.flip then 1 else 0) ∧
  (if e.flip then TrigReflection.checkGrid e.q (-e.cu) (-e.cl) (-e.su) (-e.sl)
   else TrigReflection.checkGrid e.q e.cl e.cu e.sl e.su) = true

instance (a : ℚ) (e : End) : Decidable (Good a e) := by
  unfold Good
  infer_instance

def check (a : ℚ) (e : End) : Bool := decide (Good a e)

/-- Arbitrary grid endpoint, not restricted to the first quadrant.
Every shift is a verified equality of rational multiples of pi. -/
theorem sound (a : ℚ) (e : End) (h : check a e = true) :
    (e.cl:ℝ) ≤ Real.cos (Real.pi*(a:ℝ)) ∧ Real.cos (Real.pi*(a:ℝ)) ≤ (e.cu:ℝ) ∧
    (e.sl:ℝ) ≤ Real.sin (Real.pi*(a:ℝ)) ∧ Real.sin (Real.pi*(a:ℝ)) ≤ (e.su:ℝ) := by
  obtain ⟨he,hc⟩ : Good a e := of_decide_eq_true h
  by_cases hf : e.flip = true
  · have hh : TrigReflection.checkGrid e.q (-e.cu) (-e.cl) (-e.su) (-e.sl) = true := by
      simpa [hf] using hc
    obtain ⟨h1,h2,h3,h4⟩ := TrigReflection.checkGrid_sound _ _ _ _ _ hh
    push_cast at h1 h2 h3 h4
    have hr : Real.pi*(a:ℝ) = Real.pi*(e.q:ℝ)+Real.pi+(e.turns:ℝ)*(2*Real.pi) := by
      rw [he]
      simp only [hf,ite_true]
      push_cast
      ring
    rw [hr,Real.cos_add_int_mul_two_pi,Real.sin_add_int_mul_two_pi,
      Real.cos_add_pi,Real.sin_add_pi]
    exact ⟨by linarith,by linarith,by linarith,by linarith⟩
  · have hh : TrigReflection.checkGrid e.q e.cl e.cu e.sl e.su = true := by
      simpa [hf] using hc
    have hr : Real.pi*(a:ℝ) = Real.pi*(e.q:ℝ)+(e.turns:ℝ)*(2*Real.pi) := by
      rw [he]
      simp only [hf]
      push_cast
      ring
    rw [hr,Real.cos_add_int_mul_two_pi,Real.sin_add_int_mul_two_pi]
    exact TrigReflection.checkGrid_sound _ _ _ _ _ hh

/-- A cosine lower bound for a whole real interval of angles, with
no sampling. Reduce by a common period, then bound absolute distance
from zero. A cell meeting an odd multiple of pi can instead use -1. -/
theorem cos_interval (t θ A : ℝ) (m : ℤ)
    (_hA : 0 ≤ A) (hπ : A ≤ Real.pi)
    (hl : -A ≤ t-θ-(m:ℝ)*(2*Real.pi))
    (hu : t-θ-(m:ℝ)*(2*Real.pi) ≤ A) :
    Real.cos A ≤ Real.cos (t-θ) := by
  let x := t-θ-(m:ℝ)*(2*Real.pi)
  have he : t-θ = x+(m:ℝ)*(2*Real.pi) := by dsimp [x]; ring
  rw [he,Real.cos_add_int_mul_two_pi]
  have hx : |x| ≤ A := abs_le.mpr ⟨hl,hu⟩
  have hc := Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg x) hπ hx
  rwa [Real.cos_abs] at hc

theorem integral_cos_freq (j : ℝ) (hj : 0 < j) (a b : ℝ) :
    (∫ t in a..b, Real.cos (j*t)) =
      (Real.sin (j*b)-Real.sin (j*a))/j := by
  rw [sub_div]
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  swap
  · exact (Real.continuous_cos.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _
  intro t _
  have h := (((Real.hasDerivAt_sin (j*t)).comp t ((hasDerivAt_id t).const_mul j)).div_const j)
  change HasDerivAt (fun x : ℝ => Real.sin (j*x)/j) (Real.cos (j*t)*(j*1)/j) t at h
  have he : Real.cos (j*t)*(j*1)/j = Real.cos (j*t) := by field_simp [hj.ne']
  rwa [he] at h

theorem integral_sin_freq (j : ℝ) (hj : 0 < j) (a b : ℝ) :
    (∫ t in a..b, Real.sin (j*t)) =
      (Real.cos (j*a)-Real.cos (j*b))/j := by
  have he : (Real.cos (j*a)-Real.cos (j*b))/j =
      (-Real.cos (j*b))/j-(-Real.cos (j*a))/j := by ring
  rw [he]
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  swap
  · exact (Real.continuous_sin.comp (continuous_const.mul continuous_id)).intervalIntegrable _ _
  intro t _
  have h := ((((Real.hasDerivAt_cos (j*t)).comp t ((hasDerivAt_id t).const_mul j)).neg).div_const j)
  change HasDerivAt (fun x : ℝ => -Real.cos (j*x)/j) (-(-Real.sin (j*t)*(j*1))/j) t at h
  have hd : -(-Real.sin (j*t)*(j*1))/j = Real.sin (j*t) := by field_simp [hj.ne']; ring
  rwa [hd] at h

/-- The panel's exact trigonometric integrals are bounded using two
checked endpoints. This is shared by all score transcripts. -/
theorem arc (j : ℕ) (hj : 0 < j) (a b : ℚ) (e f : End)
    (ha : check ((j:ℚ)*a) e = true) (hb : check ((j:ℚ)*b) f = true) :
    (((f.sl-e.su)/(j:ℚ):ℚ):ℝ) ≤
        (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.cos ((j:ℝ)*t)) ∧
    (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.cos ((j:ℝ)*t)) ≤
        (((f.su-e.sl)/(j:ℚ):ℚ):ℝ) ∧
    (((e.cl-f.cu)/(j:ℚ):ℚ):ℝ) ≤
        (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.sin ((j:ℝ)*t)) ∧
    (∫ t in Real.pi*(a:ℝ)..Real.pi*(b:ℝ), Real.sin ((j:ℝ)*t)) ≤
        (((e.cu-f.cl)/(j:ℚ):ℚ):ℝ) := by
  have hjR : 0 < (j:ℝ) := by exact_mod_cast hj
  obtain ⟨h1,h2,h3,h4⟩ := sound _ _ ha
  obtain ⟨h5,h6,h7,h8⟩ := sound _ _ hb
  push_cast at h1 h2 h3 h4 h5 h6 h7 h8
  have ea : (j:ℝ)*(Real.pi*(a:ℝ)) = Real.pi*((j:ℝ)*(a:ℝ)) := by ring
  have eb : (j:ℝ)*(Real.pi*(b:ℝ)) = Real.pi*((j:ℝ)*(b:ℝ)) := by ring
  rw [integral_cos_freq _ hjR,integral_sin_freq _ hjR,ea,eb]
  push_cast
  exact ⟨div_le_div_of_nonneg_right (sub_le_sub h7 h4) hjR.le,
    div_le_div_of_nonneg_right (sub_le_sub h8 h3) hjR.le,
    div_le_div_of_nonneg_right (sub_le_sub h1 h6) hjR.le,
    div_le_div_of_nonneg_right (sub_le_sub h2 h5) hjR.le⟩

end
end Landau.GridPanels
