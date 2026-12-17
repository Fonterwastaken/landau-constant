import Landau.ActualInverseJets
import Landau.QuadraticFourier

namespace Landau.PowerMajorants

open Set Metric TaylorAlgebra
open scoped BigOperators
noncomputable section

/-- Index k represents the positive power k+1. -/
def power (g : ℂ → ℂ) (k : ℕ) : ℂ → ℂ :=
  fun z => g z ^ (k+1)

/-- Exact nonnegative convolution. Only entries of index at most n
are used in the nth coefficient, so a finite prefix is sufficient. -/
def majorant (p : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, n => p n
  | k+1, n => ∑ i ∈ Finset.range (n+1), p i * majorant p k (n-i)

theorem power_step (g : ℂ → ℂ) (hg : AnalyticAt ℂ g 0) (k n : ℕ) :
    c (power g (k+1)) n =
      ∑ i ∈ Finset.range (n+1), c g i * c (power g k) (n-i) := by
  have he : power g (k+1) = g * power g k := by
    funext z
    change g z ^ (k+1+1) = g z * g z ^ (k+1)
    rw [pow_succ,mul_comm]
  rw [he]
  have hP : AnalyticAt ℂ (power g k) 0 := hg.pow (k+1)
  exact product _ _ n hg.contDiffAt hP.contDiffAt

theorem power_zero (g : ℂ → ℂ) : power g 0 = g := by
  funext z
  simp [power]

/-- Every true coefficient of a positive inverse power is bounded
by the corresponding convolution of majorants; no finite truncation
of the analytic function is assumed. -/
theorem bound (g : ℂ → ℂ) (hg : AnalyticAt ℂ g 0)
    (p : ℕ → ℝ) (N : ℕ)
    (hp : ∀ i ≤ N, ‖c g i‖ ≤ p i) (k n : ℕ) (hn : n ≤ N) :
    ‖c (power g k) n‖ ≤ majorant p k n := by
  induction k generalizing n with
  | zero =>
    rw [power_zero]
    exact hp n hn
  | succ k ih =>
    rw [power_step g hg]
    change ‖∑ i ∈ Finset.range (n+1), c g i * c (power g k) (n-i)‖ ≤
      ∑ i ∈ Finset.range (n+1), p i * majorant p k (n-i)
    calc
      _ ≤ ∑ i ∈ Finset.range (n+1), ‖c g i * c (power g k) (n-i)‖ :=
        norm_sum_le _ _
      _ ≤ _ := by
        apply Finset.sum_le_sum
        intro i hi
        have hi' : i ≤ n := by
          have := Finset.mem_range.mp hi
          omega
        have h1 := hp i (hi'.trans hn)
        have h2 := ih (n-i) (by omega)
        rw [norm_mul]
        exact mul_le_mul h1 h2 (norm_nonneg _) ((norm_nonneg _).trans h1)

/-- Powers start at the expected degree. This is needed to discard
the prefix of the infinite Fourier series without introducing terms. -/
theorem below (g : ℂ → ℂ) (hg : AnalyticAt ℂ g 0)
    (hg0 : c g 0 = 0) (k n : ℕ) (hn : n < k+1) :
    c (power g k) n = 0 := by
  induction k generalizing n with
  | zero =>
    have he : n = 0 := by omega
    rw [power_zero,he,hg0]
  | succ k ih =>
    rw [power_step g hg]
    apply Finset.sum_eq_zero
    intro i hi
    by_cases h : i = 0
    · simp [h,hg0]
    · rw [ih (n-i) (by omega),mul_zero]

/-- The leading coefficient of every actual power, not of a surrogate
polynomial. The next coefficient vanishes by the stationary cover. -/
theorem leading (g : ℂ → ℂ) (hg : AnalyticAt ℂ g 0)
    (hg0 : c g 0 = 0) (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0) (k : ℕ) :
    c (power g k) (k+1) = (1/2:ℂ)^(k+1) ∧ c (power g k) (k+2) = 0 := by
  induction k with
  | zero =>
    rw [power_zero]
    exact ⟨by simpa using hg1,hg2⟩
  | succ k ih =>
    obtain ⟨hL,hZ⟩ := ih
    constructor
    · rw [power_step g hg]
      rw [Finset.sum_eq_single 1]
      · rw [show k+1+1-1=k+1 by omega,hg1,hL,pow_succ]
        ring
      · intro i hi hi1
        by_cases h : i=0
        · simp [h,hg0]
        · rw [below g hg hg0 k _ (by omega),mul_zero]
      · intro h
        exfalso
        apply h
        simp
    · rw [power_step g hg]
      apply Finset.sum_eq_zero
      intro i hi
      by_cases h0 : i=0
      · simp [h0,hg0]
      by_cases h1 : i=1
      · rw [h1,show k+1+2-1=k+2 by omega,hZ,mul_zero]
      by_cases h2 : i=2
      · simp [h2,hg2]
      rw [below g hg hg0 k _ (by omega),mul_zero]

/-- Rational input polynomial from the actual inverse-jet theorem. -/
def archiveP (n : ℕ) : ℝ :=
  if n=0 then 0 else if n=1 then 1/2 else if n=2 then 0 else
  if n=3 then 1/24 else if n=4 then 2893/64000 else
  if n=5 then (7/30+3966/5000)/32 else
  (5/12*(2893/1000)+4721/6000)/64

/-- Link the concrete majorant polynomial to the genuine inverse
coefficients. Degree six is enough for the finite remainder. -/
theorem archiveP_bound (g : ℂ → ℂ)
    (hg0 : g 0 = 0) (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (hg3 : ‖c g 3‖ ≤ 1/24) (hg4 : ‖c g 4‖ ≤ 2893/64000)
    (hg5 : ‖c g 5‖ ≤ (7/30+3966/5000)/32)
    (hg6 : ‖c g 6‖ ≤ (5/12*(2893/1000)+4721/6000)/64) :
    ∀ n ≤ 6, ‖c g n‖ ≤ archiveP n := by
  intro n hn
  interval_cases n
  · simp [archiveP,coefficient_zero,hg0]
  · norm_num [archiveP,hg1]
  · simp [archiveP,hg2]
  · simpa [archiveP] using hg3
  · simpa [archiveP] using hg4
  · simpa [archiveP] using hg5
  · simpa [archiveP] using hg6

end
end Landau.PowerMajorants
