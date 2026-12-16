import Landau.SpectralGeometry
import Landau.SpectralCover

namespace Landau
namespace SpectralReduction

noncomputable section

/-- The exact target and the normalized geometric radius are different
by the factor two from curvature-minus-one normalization. -/
def target : ℝ := 263 / 500
def radius : ℝ := 263 / 250
def kappa : ℝ := 231 / 10000

theorem target_eq : radius / 2 = target := by
  norm_num [radius, target]

def lower (i : Fin 21) : ℝ := 1 + (i.val : ℝ) / 400
def upper (i : Fin 21) : ℝ := min radius (1 + ((i.val : ℝ) + 1) / 400)

def extent (i : Fin 21) : Nat :=
  [53230, 50671, 48112, 45553, 42994, 40435, 37875,
   35316, 32757, 30198, 27639, 25080, 22521, 19962,
   17402, 14843, 12284, 9725, 7166, 4607, 2048].getD i.val 0

/-- Every admissible nearest radius lies in an actual archived stratum.
This includes the endpoints; no open-cell assumption is required. -/
theorem strata_cover (a : ℝ) (ha : 1 ≤ a) (hR : a ≤ radius) :
    ∃ i : Fin 21, lower i ≤ a ∧ a ≤ upper i := by
  let v : ℝ := 400 * (a - 1)
  have hv : 0 ≤ v := by
    dsimp [v]
    linarith
  let n : Nat := ⌊v⌋₊
  have hn : (n : ℝ) ≤ v := Nat.floor_le hv
  have hnext : v < (n : ℝ) + 1 := Nat.lt_floor_add_one v
  have hvr : v < 21 := by
    unfold radius at hR
    dsimp [v]
    linarith
  have hn21 : n < 21 := by exact_mod_cast (lt_of_le_of_lt hn hvr)
  refine ⟨⟨n, hn21⟩, ?_, ?_⟩
  · unfold lower
    dsimp [v] at hn
    linarith
  · apply le_min hR
    dsimp [v] at hnext
    linarith

/-- Check each of the 21 radial tick bounds by exact rational arithmetic. -/
theorem extent_bound (i : Fin 21) :
    1000000 * ((radius - lower i) / (1 - kappa)) ≤ (extent i : ℝ) := by
  fin_cases i <;> norm_num [extent, radius, lower, kappa]

theorem extent_pos (i : Fin 21) : 0 < extent i := by
  fin_cases i <;> decide

/-- Convert the real angular constraint to the outward integer root.
The rational pi estimate is supplied explicitly to this scalar lemma. -/
theorem angular_ticks (p h : ℝ) (hp : 0 < p)
    (hpi : p ≤ 22 / 7) (hh : h ≤ p/2 - 3/20) :
    4096*h/(2*p) ≤ 927 := by
  apply (div_le_iff₀ (by linarith : 0 < 2*p)).2
  linarith

/-- Geometric parameters satisfying the analytic pair bounds are
represented by a point of one of the 21 precise archived roots. -/
theorem root_of_geometry (a m d h p : ℝ)
    (ha : 1 ≤ a) (hR : a ≤ radius) (ham : a = m-d)
    (hd : 0 ≤ d) (hm : m ≤ radius+kappa*d)
    (hp : 0 < p) (hpi : p ≤ 22/7)
    (hh0 : 0 ≤ h) (hh : h ≤ p/2-3/20) :
    ∃ i : Fin 21, lower i ≤ a ∧ a ≤ upper i ∧
      0 ≤ 4096*h/(2*p) ∧ 4096*h/(2*p) ≤ 927 ∧
      0 ≤ 1000000*d ∧ 1000000*d ≤ (extent i : ℝ) := by
  obtain ⟨i, hi, hi'⟩ := strata_cover a ha hR
  have hd0 : lower i + d ≤ m := by linarith
  have hdb : d ≤ (radius-lower i)/(1-kappa) := by
    unfold kappa at hm ⊢
    exact spectral_radial_extent (lower i) m d radius hd0 hm
  have ht := mul_le_mul_of_nonneg_left hdb (by norm_num : (0 : ℝ) ≤ 1000000)
  exact ⟨i, hi, hi', div_nonneg (mul_nonneg (by norm_num) hh0) (by linarith),
    angular_ticks p h hp hpi hh, mul_nonneg (by norm_num) hd,
    le_trans ht (extent_bound i)⟩

/-- Supremal-radius transfer after the analytic shrinking and scaling
step. The quantified premise is NOT currently established in Lean. -/
theorem limit_transfer (R : ℝ) (hR : 0 < R)
    (hsmall : ∀ f : ℂ → ℂ, Admissible f → ∀ s : ℝ,
      0 < s → s < 1 → ∃ c : ℂ,
        Metric.ball c (s*R/2) ⊆ f '' Metric.ball (0 : ℂ) s) :
    SupLowerBound (R/2) := by
  intro t ht f hf
  have hratio : 2*t/R < 1 := (div_lt_iff₀ hR).2 (by linarith)
  have hmax : max 0 (2*t/R) < 1 :=
    max_lt_iff.mpr ⟨by norm_num, hratio⟩
  obtain ⟨s, hs, hs1⟩ := exists_between hmax
  have hs0 : 0 < s := lt_of_le_of_lt (le_max_left _ _) hs
  have hst : 2*t/R < s := lt_of_le_of_lt (le_max_right _ _) hs
  have htr : t < s*R/2 := by
    have hh := (div_lt_iff₀ hR).1 hst
    linarith
  obtain ⟨c, hc⟩ := hsmall f hf s hs0 hs1
  refine ⟨c, ?_⟩
  intro z hz
  have hz' : z ∈ Metric.ball c (s*R/2) :=
    Metric.mem_ball.mpr (lt_trans (Metric.mem_ball.mp hz) htr)
  obtain ⟨w, hw, rfl⟩ := hc hz'
  exact ⟨w, Metric.mem_ball.mpr (lt_trans (Metric.mem_ball.mp hw) hs1), rfl⟩

end

end SpectralReduction
end Landau
