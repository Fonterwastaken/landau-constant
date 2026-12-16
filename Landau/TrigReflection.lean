import Landau.ReflectiveScore
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

namespace Landau.TrigReflection

open scoped BigOperators
open MeasureTheory intervalIntegral
noncomputable section

/-- Rational Taylor polynomials of degree 22 and 23. One application of
the complex exponential remainder theorem certifies BOTH, avoiding
a bespoke alternating-series proof at every grid endpoint. -/
def cosQ (q : ℚ) : ℚ :=
  ∑ k ∈ Finset.range 12, (-1:ℚ)^k*q^(2*k)/(Nat.factorial (2*k):ℚ)
def sinQ (q : ℚ) : ℚ :=
  ∑ k ∈ Finset.range 12, (-1:ℚ)^k*q^(2*k+1)/(Nat.factorial (2*k+1):ℚ)

theorem sum_pairs (f : ℕ → ℂ) (N : ℕ) :
    (∑ k ∈ Finset.range (2*N), f k) =
      ∑ k ∈ Finset.range N, (f (2*k)+f (2*k+1)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [show 2*(N+1)=2*N+1+1 by omega,Finset.sum_range_succ,
      Finset.sum_range_succ,ih,Finset.sum_range_succ]
    ring

theorem even_term (x : ℝ) (k : ℕ) :
    ((x:ℂ)*Complex.I)^(2*k)/(Nat.factorial (2*k):ℂ) =
      (((-1:ℝ)^k*x^(2*k)/(Nat.factorial (2*k):ℝ):ℝ):ℂ) := by
  rw [mul_pow,pow_mul Complex.I 2 k,Complex.I_sq]
  push_cast
  ring

theorem odd_term (x : ℝ) (k : ℕ) :
    ((x:ℂ)*Complex.I)^(2*k+1)/(Nat.factorial (2*k+1):ℂ) =
      (((-1:ℝ)^k*x^(2*k+1)/(Nat.factorial (2*k+1):ℝ):ℝ):ℂ)*Complex.I := by
  rw [pow_succ,mul_pow,pow_mul Complex.I 2 k,Complex.I_sq,pow_succ x]
  push_cast
  ring

def expPoly (x : ℝ) : ℂ :=
  ∑ m ∈ Finset.range 24, ((x:ℂ)*Complex.I)^m/(Nat.factorial m:ℂ)

theorem partial_re (q : ℚ) : (expPoly q).re = (cosQ q:ℝ) := by
  unfold expPoly cosQ
  rw [show (24:ℕ)=2*12 by decide,sum_pairs]
  simp_rw [even_term,odd_term]
  rw [Complex.re_sum]
  simp only [Complex.add_re,Complex.ofReal_re,Complex.mul_re,Complex.ofReal_im,
    Complex.I_re,Complex.I_im,mul_zero,zero_mul,sub_zero,add_zero]
  push_cast
  rfl

theorem partial_im (q : ℚ) : (expPoly q).im = (sinQ q:ℝ) := by
  unfold expPoly sinQ
  rw [show (24:ℕ)=2*12 by decide,sum_pairs]
  simp_rw [even_term,odd_term]
  rw [Complex.im_sum]
  simp only [Complex.add_im,Complex.ofReal_im,Complex.mul_im,Complex.ofReal_re,
    Complex.I_re,Complex.I_im,mul_one,zero_mul,add_zero,zero_add]
  push_cast
  rfl

/-- A common exact error bound on both trigonometric polynomials over
[-2,2]. It follows from exp_bound', not a floating-point approximation. -/
theorem partial_error (x : ℝ) (hx : |x| ≤ 2) :
    ‖Complex.exp ((x:ℂ)*Complex.I)-expPoly x‖ ≤ 1/10000000000000000 := by
  have hn : ‖(x:ℂ)*Complex.I‖ = |x| := by
    rw [norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Real.norm_eq_abs]
  have hc := Complex.exp_bound' (x := (x:ℂ)*Complex.I) (n := 24)
    (by rw [hn]; norm_num; linarith)
  change ‖Complex.exp ((x:ℂ)*Complex.I)-expPoly x‖ ≤ _ at hc
  rw [hn] at hc
  refine hc.trans ?_
  have hp : |x|^24 ≤ (2:ℝ)^24 := pow_le_pow_left₀ (abs_nonneg x) hx 24
  calc
    _ ≤ (2:ℝ)^24/(Nat.factorial 24:ℝ)*2 := by gcongr
    _ ≤ _ := by norm_num [Nat.factorial]

theorem rational_error (q : ℚ) (hq : |q| ≤ 2) :
    |Real.cos (q:ℝ)-(cosQ q:ℝ)| ≤ 1/10000000000000000 ∧
    |Real.sin (q:ℝ)-(sinQ q:ℝ)| ≤ 1/10000000000000000 := by
  have hqR : |(q:ℝ)| ≤ 2 := by exact_mod_cast hq
  have h := partial_error (q:ℝ) hqR
  constructor
  · have hh := (Complex.abs_re_le_norm (Complex.exp (((q:ℝ):ℂ)*Complex.I)-expPoly q)).trans h
    rw [Complex.sub_re,Complex.exp_ofReal_mul_I_re,partial_re] at hh
    exact hh
  · have hh := (Complex.abs_im_le_norm (Complex.exp (((q:ℝ):ℂ)*Complex.I)-expPoly q)).trans h
    rw [Complex.sub_im,Complex.exp_ofReal_mul_I_im,partial_im] at hh
    exact hh

/-- Reuse Mathlib's kernel-checked twenty-decimal pi enclosure.
This is more accurate than the original fixed-point endpoint tables. -/
def piQ : ℚ := 3141592653589793238465/1000000000000000000000
def eps : ℚ := 1/1000000000000000

theorem piQ_error : |Real.pi-(piQ:ℝ)| ≤ 1/100000000000000000000 := by
  have h₁ := Real.pi_gt_d20
  have h₂ := Real.pi_lt_d20
  rw [abs_le]
  norm_num [piQ]
  constructor <;> linarith

theorem grid_arg_error (a : ℚ) (ha : |a| ≤ 1/2) :
    |Real.pi*(a:ℝ)-(piQ*a:ℚ)| ≤ 1/100000000000000000000 := by
  have haR : |(a:ℝ)| ≤ 1/2 := by
    have hh : ((|a|:ℚ):ℝ) ≤ ((1/2:ℚ):ℝ) := by exact_mod_cast ha
    simpa using hh
  push_cast
  rw [←sub_mul,abs_mul]
  have h := mul_le_mul piQ_error haR (abs_nonneg _) (by norm_num)
  linarith

/-- First-quadrant (and negative first-quadrant) grid enclosure.
The grid argument is an exact rational multiple of pi, and both
Taylor and pi errors are included in the rational tolerance. -/
theorem grid_error (a : ℚ) (ha : |a| ≤ 1/2) :
    |Real.cos (Real.pi*(a:ℝ))-(cosQ (piQ*a):ℝ)| ≤ (eps:ℝ) ∧
    |Real.sin (Real.pi*(a:ℝ))-(sinQ (piQ*a):ℝ)| ≤ (eps:ℝ) := by
  have hq : |piQ*a| ≤ 2 := by
    rw [abs_mul]
    have hp : |piQ| ≤ 4 := by norm_num [piQ]
    have hh := mul_le_mul hp ha (abs_nonneg _) (by norm_num)
    norm_num at hh
    exact hh
  obtain ⟨hc,hs⟩ := rational_error (piQ*a) hq
  have harg := grid_arg_error a ha
  have hcos := (Real.abs_cos_sub_cos_le (Real.pi*(a:ℝ)) (piQ*a:ℚ)).trans harg
  have hsin := (Real.abs_sin_sub_sin_le (Real.pi*(a:ℝ)) (piQ*a:ℚ)).trans harg
  constructor
  · calc
      _ ≤ |Real.cos (Real.pi*(a:ℝ))-Real.cos (piQ*a:ℚ)|+
        |Real.cos (piQ*a:ℚ)-(cosQ (piQ*a):ℝ)| := by
          simpa only [sub_add_sub_cancel] using
            (abs_add_le (Real.cos (Real.pi*(a:ℝ))-Real.cos (piQ*a:ℚ))
              (Real.cos (piQ*a:ℚ)-(cosQ (piQ*a):ℝ)))
      _ ≤ 1/100000000000000000000 + 1/10000000000000000 := add_le_add hcos hc
      _ ≤ _ := by norm_num [eps]
  · calc
      _ ≤ |Real.sin (Real.pi*(a:ℝ))-Real.sin (piQ*a:ℚ)|+
        |Real.sin (piQ*a:ℚ)-(sinQ (piQ*a):ℝ)| := by
          simpa only [sub_add_sub_cancel] using
            (abs_add_le (Real.sin (Real.pi*(a:ℝ))-Real.sin (piQ*a:ℚ))
              (Real.sin (piQ*a:ℚ)-(sinQ (piQ*a):ℝ)))
      _ ≤ 1/100000000000000000000 + 1/10000000000000000 := add_le_add hsin hs
      _ ≤ _ := by norm_num [eps]

/-- Any proposed outward rational intervals can be checked in the
kernel. The checker uses only the rational Taylor polynomials and
the single certified error bound, no transcendental oracle. -/
def CheckGrid (a cl cu sl su : ℚ) : Prop :=
  |a| ≤ 1/2 ∧ cl ≤ cosQ (piQ*a)-eps ∧ cosQ (piQ*a)+eps ≤ cu ∧
    sl ≤ sinQ (piQ*a)-eps ∧ sinQ (piQ*a)+eps ≤ su

instance (a cl cu sl su : ℚ) : Decidable (CheckGrid a cl cu sl su) := by
  unfold CheckGrid
  infer_instance

def checkGrid (a cl cu sl su : ℚ) : Bool := decide (CheckGrid a cl cu sl su)

theorem checkGrid_sound (a cl cu sl su : ℚ) (h : checkGrid a cl cu sl su = true) :
    (cl:ℝ) ≤ Real.cos (Real.pi*(a:ℝ)) ∧ Real.cos (Real.pi*(a:ℝ)) ≤ (cu:ℝ) ∧
    (sl:ℝ) ≤ Real.sin (Real.pi*(a:ℝ)) ∧ Real.sin (Real.pi*(a:ℝ)) ≤ (su:ℝ) := by
  obtain ⟨ha,hcl,hcu,hsl,hsu⟩ : CheckGrid a cl cu sl su := of_decide_eq_true h
  obtain ⟨hc,hs⟩ := grid_error a ha
  obtain ⟨hcl',hcu',hsl',hsu'⟩ :
    (cl:ℝ) ≤ (cosQ (piQ*a):ℝ)-(eps:ℝ) ∧
    (cosQ (piQ*a):ℝ)+(eps:ℝ) ≤ (cu:ℝ) ∧
    (sl:ℝ) ≤ (sinQ (piQ*a):ℝ)-(eps:ℝ) ∧
    (sinQ (piQ*a):ℝ)+(eps:ℝ) ≤ (su:ℝ) := by
      exact ⟨by exact_mod_cast hcl,by exact_mod_cast hcu,by exact_mod_cast hsl,by exact_mod_cast hsu⟩
  rw [abs_le] at hc hs
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩

end
end Landau.TrigReflection
