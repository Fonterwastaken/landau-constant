import Landau.RealFourier
import Landau.ArchivedMoments

namespace Landau
namespace RankOneMoments

open Set Metric MeasureTheory intervalIntegral RealFourier
open scoped BigOperators ComplexConjugate
noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def N (v : ℕ → ℝ) : ℝ := ∑ k ∈ Finset.range 17, (v k)^2
def A (v : ℕ → ℝ) (j : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (17-j), v k*v (k+j)
def P (v : ℕ → ℝ) (n : ℕ) (t : ℝ) : ℂ :=
  ∑ k ∈ Finset.range 17, (v k:ℂ)*mode (n*k) t
def W (v : ℕ → ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  N v + 2*∑ j ∈ Finset.range 16, A v (j+1)*(mode (n*(j+1)) t).re

theorem mode_add (i j : ℕ) (t : ℝ) :
    mode (i+j) t = mode i t*mode j t := by simp [mode,pow_add]

theorem cross_le (v : ℕ → ℝ) (n i j : ℕ) (t : ℝ) (hij : i ≤ j) :
    (((v i:ℂ)*mode (n*i) t)*conj ((v j:ℂ)*mode (n*j) t)).re =
      v i*v j*(mode (n*(j-i)) t).re := by
  have hm : mode (n*j) t = mode (n*(j-i)) t*mode (n*i) t := by
    calc
      _ = mode (n*((j-i)+i)) t := by rw [Nat.sub_add_cancel hij]
      _ = _ := by rw [Nat.mul_add,mode_add]
  rw [hm,map_mul,map_mul,Complex.conj_ofReal]
  have he : (v i:ℂ)*mode (n*i) t*((v j:ℂ)*(conj (mode (n*(j-i)) t)*conj (mode (n*i) t))) =
      ((v i*v j:ℝ):ℂ)*conj (mode (n*(j-i)) t) := by
    push_cast
    calc
      _ = ((v i:ℂ)*(v j:ℂ)*conj (mode (n*(j-i)) t))*
        (mode (n*i) t*conj (mode (n*i) t)) := by ring
      _ = _ := by rw [mode_mul_conj,mul_one]
  rw [he]
  simp [Complex.mul_re]

theorem cross (v : ℕ → ℝ) (n i j : ℕ) (t : ℝ) :
    (((v i:ℂ)*mode (n*i) t)*conj ((v j:ℂ)*mode (n*j) t)).re =
      v i*v j*(mode (n*(max i j-min i j)) t).re := by
  rcases le_total i j with hij|hji
  · rw [max_eq_right hij,min_eq_left hij]
    exact cross_le v n i j t hij
  · rw [max_eq_left hji,min_eq_right hji]
    have he (x y : ℂ) : (x*conj y).re = (y*conj x).re := by
      simp only [Complex.mul_re,Complex.conj_re,Complex.conj_im]
      ring
    rw [he,cross_le v n j i t hji]
    ring

/-- Fixed width is precisely the width of every archived rank-one
vector; coefficients themselves are arbitrary real numbers. -/
theorem weight_expansion (v : ℕ → ℝ) (n : ℕ) (t : ℝ) :
    ‖P v n t‖^2 = W v n t := by
  have he : ‖P v n t‖^2 = (P v n t*conj (P v n t)).re := by
    rw [Complex.mul_conj',Complex.ofReal_re]
  rw [he]
  unfold P W N A
  simp only [map_sum,Finset.sum_mul,Finset.mul_sum]
  change Complex.reCLM (∑ k ∈ Finset.range 17, ∑ l ∈ Finset.range 17,
    ((v k:ℂ)*mode (n*k) t)*conj ((v l:ℂ)*mode (n*l) t)) = _
  simp only [map_sum,Complex.reCLM_apply,cross]
  simp (config := {maxSteps := 4000000}) only [Finset.sum_range_succ,Finset.sum_range_zero,
    Nat.reduceAdd,Nat.reduceSub,Nat.reduceMin,Nat.reduceMax,mode, Nat.mul_zero,pow_zero,Complex.one_re]
  ring

theorem weight_nonnegative (v : ℕ → ℝ) (n : ℕ) (t : ℝ) : 0 ≤ W v n t := by
  rw [← weight_expansion]
  positivity

theorem weight_continuous (v : ℕ → ℝ) (n : ℕ) : Continuous (W v n) := by
  unfold W
  exact continuous_const.add (continuous_const.mul
    (continuous_finsetSum _ (fun j _ => continuous_const.mul (Complex.continuous_re.comp (mode_continuous _)))))

theorem mode_mean (n : ℕ) (hn : 0 < n) :
    (∫ t in (0:ℝ)..2*Real.pi, (mode n t).re) = 0 := by
  have hp := (mode_moments (fun _ => (1:ℂ)) 1 zero_lt_one (differentiableOn_const 1) n hn).1
  simp only [one_mul] at hp
  have h := intervalIntegral_re (μ := volume) ((mode_continuous n).intervalIntegrable 0 (2*Real.pi))
  simpa [RCLike.re_eq_complex_re,hp] using h

/-- Actual integrated rank-one weight, independent of any archive
data or quadrature approximation. -/
theorem weight_mean (v : ℕ → ℝ) (n : ℕ) (hn : 0 < n) :
    (∫ t in (0:ℝ)..2*Real.pi, W v n t) = 2*Real.pi*N v := by
  unfold W
  have hsum : Continuous (fun t => ∑ j ∈ Finset.range 16,
      A v (j+1)*(mode (n*(j+1)) t).re) :=
    continuous_finsetSum _ (fun j _ => continuous_const.mul (Complex.continuous_re.comp (mode_continuous _)))
  rw [intervalIntegral.integral_add (continuous_const.intervalIntegrable _ _)
      ((continuous_const.mul hsum).intervalIntegrable _ _),intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul,intervalIntegral.integral_finsetSum]
  · have he : ∀ j ∈ Finset.range 16,
      (∫ t in (0:ℝ)..2*Real.pi, A v (j+1)*(mode (n*(j+1)) t).re) = 0 := by
      intro j _
      rw [intervalIntegral.integral_const_mul,mode_mean _ (Nat.mul_pos hn (by omega)),mul_zero]
    rw [Finset.sum_eq_zero he]
    simp [smul_eq_mul]
  · intro j _
    exact (continuous_const.mul (Complex.continuous_re.comp (mode_continuous _))).intervalIntegrable _ _

/-- The nonnegative rank-one moment inequality used by every one
of the 48 exact dual rows. It follows from a real holomorphic
function on the closed observation disk, not a row premise. -/
theorem rank_one_cap (F : ℂ → ℂ) (v : ℕ → ℝ) (n : ℕ) (r B : ℝ)
    (hn : 0 < n) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r))
    (hzero : (F 0).re = 0)
    (hbound : ∀ t : ℝ, (F (circleMap 0 r t)).re ≤ B) :
    (∑ j ∈ Finset.range 16, A v (j+1)*r^(n*(j+1))*
      (CauchyCoefficients.coefficient F (n*(j+1))).re) ≤ B*N v := by
  let G : ℝ → ℝ := fun t => (F (circleMap 0 r t)).re
  have hG : Continuous G := Complex.continuous_re.comp (circle_continuous F r hr hF)
  have hc := FourierPositive.weighted_integral_cap G (W v n) 0 (2*Real.pi) B
    (by positivity) hG (weight_continuous v n) (fun t _ => hbound t)
    (fun t _ => weight_nonnegative v n t)
  rw [weight_mean v n hn] at hc
  let T : ℕ → ℝ → ℝ := fun j t => (2*A v (j+1))*(G t*(mode (n*(j+1)) t).re)
  have hT : ∀ j, Continuous (T j) := fun j =>
    continuous_const.mul (hG.mul (Complex.continuous_re.comp (mode_continuous _)))
  have he : (fun t => G t*W v n t) =
      fun t => N v*G t + ∑ j ∈ Finset.range 16, T j t := by
    funext t
    unfold W
    rw [mul_add,mul_comm (G t) (N v),← mul_assoc,Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    dsimp [T]
    ring
  have hsum : Continuous (fun t => ∑ j ∈ Finset.range 16, T j t) :=
    continuous_finsetSum _ (fun j _ => hT j)
  rw [he,intervalIntegral.integral_add ((continuous_const.mul hG).intervalIntegrable _ _)
    (hsum.intervalIntegrable _ _),intervalIntegral.integral_const_mul,
    show (∫ t in (0:ℝ)..2*Real.pi, G t) = 0 by rw [show G = _ from rfl,mean F r hr hF,hzero,mul_zero],
    mul_zero,zero_add,intervalIntegral.integral_finsetSum (fun j _ => (hT j).intervalIntegrable _ _)] at hc
  have hrow (j : ℕ) : (∫ t in (0:ℝ)..2*Real.pi, T j t) =
      (2*Real.pi)*(A v (j+1)*r^(n*(j+1))*(CauchyCoefficients.coefficient F (n*(j+1))).re) := by
    unfold T G
    rw [intervalIntegral.integral_const_mul]
    have h := real_moment F r hr hF (n*(j+1)) (Nat.mul_pos hn (by omega)) 1
    simp only [one_mul,map_one] at h
    rw [h]
    ring
  simp_rw [hrow,← Finset.mul_sum] at hc
  apply (mul_le_mul_iff_right₀ (show 0 < 2*Real.pi by positivity)).mp
  nlinarith only [hc]

end
end RankOneMoments
end Landau
