import Landau.MomentLogBounds

open scoped BigOperators

namespace Landau.ArchivedMoments

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Each rank-one moment row contains its actual archived radius,
nonnegative dual multiplier, full 17-vector and certified log cap. -/
structure Row where
  radiusNum : Nat
  weightNum : Nat
  vec : List Int
  logUpperNum : Nat

def s (r : Row) : ℚ := (r.radiusNum : ℚ) / 1000
def w (r : Row) : ℚ := (r.weightNum : ℚ) / 10000000000
def b (r : Row) : ℚ := (r.logUpperNum : ℚ) / 1000000
def v (r : Row) (k : Nat) : ℚ := (r.vec.getD k 0 : ℚ)
def energy (r : Row) : ℚ := ∑ k ∈ Finset.range 17, (v r k)^2
def autocorr (r : Row) (j : Nat) : ℚ :=
  ∑ k ∈ Finset.range (17-j), v r k * v r (k+j)
def coeff (n : Nat) (r : Row) (j : Fin 16) : ℚ :=
  s r ^ (n*(j.val+1)) * autocorr r (j.val+1) / energy r
def e (j : Fin 16) : ℚ := if j = 0 then 1 else 0

/-- Exact dual certificate arithmetic, with the original residual
bound of 22 and no floating point. -/
def gap (n : Nat) (rows : Fin 16 → Row) : ℚ :=
  (∑ i : Fin 16, w (rows i) * b (rows i)) +
    22 * ∑ j : Fin 16, |e j - ∑ i : Fin 16, w (rows i) * coeff n (rows i) j|

/-- Convert the exact rational certificate and verified real logarithm
bounds to the original real moment inequality. The origin of the
analytic row constraints and the coarse cap 22 are explicit premises. -/
theorem certificate_bound
    (n : Nat) (rows : Fin 16 → Row) (target : ℚ)
    (x : Fin 16 → ℝ)
    (hrows : ∀ i : Fin 16, (∑ j : Fin 16, (coeff n (rows i) j : ℝ) * x j)
      ≤ -Real.log (1-((rows i).radiusNum / 1000 : ℝ)^2))
    (hlog : ∀ i : Fin 16, -Real.log (1-((rows i).radiusNum / 1000 : ℝ)^2)
      ≤ (b (rows i) : ℝ))
    (hx : ∀ j, |x j| ≤ 22)
    (hgap : gap n rows < target) : x 0 < (target : ℝ) := by
  have hw : ∀ i : Fin 16, 0 ≤ (w (rows i) : ℝ) := by
    intro i
    unfold w
    positivity
  have ha : ∀ i : Fin 16, (∑ j : Fin 16, (coeff n (rows i) j : ℝ) * x j)
      ≤ (b (rows i) : ℝ) := fun i => le_trans (hrows i) (hlog i)
  have hc := SpectralMoment.linear_certificate
    (fun i j => (coeff n (rows i) j : ℝ))
    (fun i => (w (rows i) : ℝ)) (fun i => (b (rows i) : ℝ))
    (fun j => (e j : ℝ)) x 22 hw ha hx
  have he : (∑ j : Fin 16, (e j : ℝ) * x j) = x 0 := by
    classical
    rw [Finset.sum_eq_single (0 : Fin 16)]
    · norm_num [e]
    · intro j _ hj
      simp [e, hj]
    · simp
  rw [he] at hc
  have hg : (gap n rows : ℝ) < (target : ℝ) := by exact_mod_cast hgap
  unfold gap at hg
  push_cast at hg
  exact lt_of_le_of_lt hc hg

/-- Split the computation into sixteen residual columns, keeping the
exact original certificate and avoiding a giant simplifier term. -/
theorem gap_of_columns (n : Nat) (rows : Fin 16 → Row) (T U : ℚ)
    (hbase : (∑ i : Fin 16, w (rows i) * b (rows i)) ≤ U)
    (hcol : ∀ j : Fin 16, |e j - ∑ i : Fin 16, w (rows i) * coeff n (rows i) j| ≤ 1/100000000)
    (hT : U + 22*(16/100000000) < T) : gap n rows < T := by
  have hs : (∑ j : Fin 16, |e j - ∑ i : Fin 16, w (rows i) * coeff n (rows i) j|) ≤ 16/100000000 := by
    calc
      _ ≤ ∑ _j : Fin 16, (1/100000000 : ℚ) := Finset.sum_le_sum (fun j _ => hcol j)
      _ = _ := by norm_num
  unfold gap
  linarith

def rows3 : Fin 16 → Row := ![
  ⟨500, 75644443118, [-1273, -2918, -4569, -6100, -7437, -8529, -9337, -9833, -10000, -9833, -9337, -8529, -7437, -6100, -4569, -2918, -1273], 287683⟩,
  ⟨775, 4666689715, [-1378, -3628, -2025, 4472, 8158, 2095, -8241, -10000, 0, 10000, 8241, -2095, -8158, -4472, 2025, 3628, 1378], 917855⟩,
  ⟨850, 47838789, [-2141, 491, 5549, -444, -8172, 118, 9560, -8, -10000, -8, 9560, 118, -8172, -444, 5549, 491, -2141], 1281936⟩,
  ⟨875, 954722782, [-2321, -1659, 4742, 2820, -6321, -1603, 8594, 259, -10000, 259, 8594, -1603, -6321, 2820, 4742, -1659, -2321], 1450834⟩,
  ⟨925, 167902427, [3510, -1622, -5776, 6089, 484, -10000, 6704, 5441, -9353, 5441, 6704, -10000, 484, 6089, -5776, -1622, 3510], 1935343⟩,
  ⟨925, 168842144, [-3514, 1619, 5782, -6082, -482, 10000, -6701, -5446, 9341, -5446, -6701, 10000, -482, -6082, 5782, 1619, -3514], 1935343⟩,
  ⟨950, 156870543, [6174, 920, -4533, 5675, -5297, -6823, 4206, -10000, 0, 10000, -4206, 6823, 5297, -5675, 4533, -920, -6174], 2327906⟩,
  ⟨975, 19283255, [-7002, -1255, 559, -5576, 10000, -3119, -379, 9539, -7178, 9539, -379, -3119, 10000, -5576, 559, -1255, -7002], 3008316⟩,
  ⟨975, 66818740, [-2629, 4787, -4106, 1802, 4046, -8971, 10000, -6277, 0, 6277, -10000, 8971, -4046, -1802, 4106, -4787, 2629], 3008316⟩,
  ⟨995, 862980, [-5579, 1521, -8489, 2803, -10000, 3500, -5409, 2004, 0, -2004, 5409, -3500, 10000, -2803, 8489, -1521, 5579], 4607684⟩,
  ⟨950, 9119339, [6188, 945, -4531, 5658, -5300, -6851, 4156, -10000, 0, 10000, -4156, 6851, 5300, -5658, 4531, -945, -6188], 2327906⟩,
  ⟨990, 7104472, [5396, -2862, 6021, -5141, -151, 867, -5956, 6846, -10000, 6846, -5956, 867, -151, -5141, 6021, -2862, 5396], 3917043⟩,
  ⟨995, 2425785, [5564, -1581, 8454, -2884, 10000, -3546, 5419, -2024, 0, 2024, -5419, 3546, -10000, 2884, -8454, 1581, -5564], 4607684⟩,
  ⟨975, 4521053, [7011, 1282, -540, 5573, -10000, 3112, 369, -9555, 7147, -9555, 369, 3112, -10000, 5573, -540, 1282, 7011], 3008316⟩,
  ⟨990, 14337391, [5414, -2831, 6020, -5154, -173, 861, -5953, 6835, -10000, 6835, -5953, 861, -173, -5154, 6020, -2831, 5414], 3917043⟩,
  ⟨995, 4844632, [-5593, 1546, -8453, 2823, -10000, 3498, -5404, 2010, 0, -2010, 5404, -3498, 10000, -2823, 8453, -1546, 5593], 4607684⟩
]

theorem logRows3 (i : Fin 16) : -Real.log (1-((rows3 i).radiusNum / 1000 : ℝ)^2) ≤ (b (rows3 i) : ℝ) := by
  fin_cases i
  · simpa [rows3, b] using MomentLogBounds.neglog_500
  · simpa [rows3, b] using MomentLogBounds.neglog_775
  · simpa [rows3, b] using MomentLogBounds.neglog_850
  · simpa [rows3, b] using MomentLogBounds.neglog_875
  · simpa [rows3, b] using MomentLogBounds.neglog_925
  · simpa [rows3, b] using MomentLogBounds.neglog_925
  · simpa [rows3, b] using MomentLogBounds.neglog_950
  · simpa [rows3, b] using MomentLogBounds.neglog_975
  · simpa [rows3, b] using MomentLogBounds.neglog_975
  · simpa [rows3, b] using MomentLogBounds.neglog_995
  · simpa [rows3, b] using MomentLogBounds.neglog_950
  · simpa [rows3, b] using MomentLogBounds.neglog_990
  · simpa [rows3, b] using MomentLogBounds.neglog_995
  · simpa [rows3, b] using MomentLogBounds.neglog_975
  · simpa [rows3, b] using MomentLogBounds.neglog_990
  · simpa [rows3, b] using MomentLogBounds.neglog_995

/-- Check the actual sixteen weighted rank-one rows by rational kernel reduction. -/
theorem gap3 : gap 3 rows3 < (2893/1000 : ℚ) := by
  apply gap_of_columns 3 rows3 _ (28924/10000)
  · norm_num [w, b, Fin.sum_univ_succ, rows3]
  · intro j
    fin_cases j <;>
      simp (config := { maxSteps := 4000000 }) only [coeff, e, w, s, energy, autocorr, v,
        Fin.sum_univ_succ, Finset.sum_range_succ, rows3] <;> norm_num
  · norm_num

theorem cap3 (x : Fin 16 → ℝ)
    (hrows : ∀ i : Fin 16, (∑ j : Fin 16, (coeff 3 (rows3 i) j : ℝ)*x j)
      ≤ -Real.log (1-((rows3 i).radiusNum / 1000 : ℝ)^2))
    (hx : ∀ j, |x j| ≤ 22) : x 0 < (↑(2893/1000 : ℚ) : ℝ) :=
  certificate_bound 3 rows3 (2893/1000) x hrows logRows3 hx gap3

def rows4 : Fin 16 → Row := ![
  ⟨675, 40674346866, [1051, 2597, 4243, 5824, 7237, 8407, 9279, 9818, 10000, 9818, 9279, 8407, 7237, 5824, 4243, 2597, 1051], 608118⟩,
  ⟨875, 743076162, [-2001, -4117, 124, 7368, 5135, -5935, -8902, 2088, 10000, 2088, -8902, -5935, 5135, 7368, 124, -4117, -2001], 1450834⟩,
  ⟨900, 1344850051, [-1983, -2899, 2672, 6014, -2216, -8023, 1831, 10000, 0, -10000, -1831, 8023, 2216, -6014, -2672, 2899, 1983], 1660733⟩,
  ⟨825, 7103168175, [1030, 3308, 3913, 93, -5986, -8205, -3036, 5711, 10000, 5711, -3036, -8205, -5986, 93, 3913, 3308, 1030], 1141390⟩,
  ⟨950, 445647203, [-2977, 745, 4363, -5261, -733, 8054, -6008, -3696, 10000, -3696, -6008, 8054, -733, -5261, 4363, 745, -2977], 2327906⟩,
  ⟨975, 10037230, [-4378, -6011, -2786, -4805, -3210, 3156, 4409, 6799, 10000, 6799, 4409, 3156, -3210, -4805, -2786, -6011, -4378], 3008316⟩,
  ⟨975, 208334437, [3406, -3198, 3290, 4900, -9029, 8078, -2191, -9769, 10000, -9769, -2191, 8078, -9029, 4900, 3290, -3198, 3406], 3008316⟩,
  ⟨995, 109060, [8814, 10000, 8881, 4264, 184, 3307, 2266, 3118, 0, -3118, -2266, -3307, -184, -4264, -8881, -10000, -8814], 4607684⟩,
  ⟨925, 652683258, [-2462, 1281, 5308, -4230, -5744, 7826, 3807, -10000, 0, 10000, -3807, -7826, 5744, 4230, -5308, -1281, 2462], 1935343⟩,
  ⟨975, 12486129, [-4764, 670, 5459, -7639, 5676, 7723, -9073, 10000, 0, -10000, 9073, -7723, -5676, 7639, -5459, -670, 4764], 3008316⟩,
  ⟨995, 16141466, [1420, -4535, 6244, -8577, 10000, -9437, 7196, -4196, 0, 4196, -7196, 9437, -10000, 8577, -6244, 4535, -1420], 4607684⟩,
  ⟨995, 319254, [-6530, 5122, -3330, 5482, -754, -3336, 5614, -7268, 10000, -7268, 5614, -3336, -754, 5482, -3330, 5122, -6530], 4607684⟩,
  ⟨975, 32657749, [-4759, 680, 5461, -7647, 5668, 7714, -9081, 10000, 0, -10000, 9081, -7714, -5668, 7647, -5461, -680, 4759], 3008316⟩,
  ⟨990, 36300196, [6806, -5069, 4253, 4123, -6901, 10000, -9719, 5881, 0, -5881, 9719, -10000, 6901, -4123, -4253, 5069, -6806], 3917043⟩,
  ⟨995, 19610948, [-6536, 5124, -3323, 5485, -753, -3339, 5612, -7270, 10000, -7270, 5612, -3339, -753, 5485, -3323, 5124, -6536], 4607684⟩,
  ⟨990, 24745240, [6805, -5077, 4249, 4121, -6904, 10000, -9727, 5881, 0, -5881, 9727, -10000, 6904, -4121, -4249, 5077, -6805], 3917043⟩
]

theorem logRows4 (i : Fin 16) : -Real.log (1-((rows4 i).radiusNum / 1000 : ℝ)^2) ≤ (b (rows4 i) : ℝ) := by
  fin_cases i
  · simpa [rows4, b] using MomentLogBounds.neglog_675
  · simpa [rows4, b] using MomentLogBounds.neglog_875
  · simpa [rows4, b] using MomentLogBounds.neglog_900
  · simpa [rows4, b] using MomentLogBounds.neglog_825
  · simpa [rows4, b] using MomentLogBounds.neglog_950
  · simpa [rows4, b] using MomentLogBounds.neglog_975
  · simpa [rows4, b] using MomentLogBounds.neglog_975
  · simpa [rows4, b] using MomentLogBounds.neglog_995
  · simpa [rows4, b] using MomentLogBounds.neglog_925
  · simpa [rows4, b] using MomentLogBounds.neglog_975
  · simpa [rows4, b] using MomentLogBounds.neglog_995
  · simpa [rows4, b] using MomentLogBounds.neglog_995
  · simpa [rows4, b] using MomentLogBounds.neglog_975
  · simpa [rows4, b] using MomentLogBounds.neglog_990
  · simpa [rows4, b] using MomentLogBounds.neglog_995
  · simpa [rows4, b] using MomentLogBounds.neglog_990

/-- Check the actual sixteen weighted rank-one rows by rational kernel reduction. -/
theorem gap4 : gap 4 rows4 < (3966/1000 : ℚ) := by
  apply gap_of_columns 4 rows4 _ (39653/10000)
  · norm_num [w, b, Fin.sum_univ_succ, rows4]
  · intro j
    fin_cases j <;>
      simp (config := { maxSteps := 4000000 }) only [coeff, e, w, s, energy, autocorr, v,
        Fin.sum_univ_succ, Finset.sum_range_succ, rows4] <;> norm_num
  · norm_num

theorem cap4 (x : Fin 16 → ℝ)
    (hrows : ∀ i : Fin 16, (∑ j : Fin 16, (coeff 4 (rows4 i) j : ℝ)*x j)
      ≤ -Real.log (1-((rows4 i).radiusNum / 1000 : ℝ)^2))
    (hx : ∀ j, |x j| ≤ 22) : x 0 < (↑(3966/1000 : ℚ) : ℝ) :=
  certificate_bound 4 rows4 (3966/1000) x hrows logRows4 hx gap4

def rows5 : Fin 16 → Row := ![
  ⟨775, 25079894667, [779, 2108, 3673, 5291, 6819, 8137, 9148, 9783, 10000, 9783, 9148, 8137, 6819, 5291, 3673, 2108, 779], 917855⟩,
  ⟨900, 2085400563, [-2185, -2942, 2187, 6896, 2190, -7297, -7609, 3107, 10000, 3107, -7609, -7297, 2190, 6896, 2187, -2942, -2185], 1660733⟩,
  ⟨850, 8725023207, [851, 3234, 5489, 4706, -156, -6582, -10000, -7399, 0, 7399, 10000, 6582, 156, -4706, -5489, -3234, -851], 1281936⟩,
  ⟨875, 1559266003, [2267, 3526, -652, -7041, -7485, 712, 9935, 10000, 0, -10000, -9935, -712, 7485, 7041, 652, -3526, -2267], 1450834⟩,
  ⟨950, 120526186, [2781, 177, -5562, 2466, 6210, -7229, -4595, 10000, 0, -10000, 4595, 7229, -6210, -2466, 5562, -177, -2781], 2327906⟩,
  ⟨925, 1357204705, [-2357, -3294, 3004, 6555, -2257, -8366, 1679, 10000, 0, -10000, -1679, 8366, 2257, -6555, -3004, 3294, 2357], 1935343⟩,
  ⟨975, 24655079, [2882, -2672, -1939, 6825, -7031, -2167, 10000, -9553, 0, 9553, -10000, 2167, 7031, -6825, 1939, 2672, -2882], 3008316⟩,
  ⟨990, 31160597, [6135, -2236, -2148, 9179, -8144, 3089, 200, -10000, 7977, -10000, 200, 3089, -8144, 9179, -2148, -2236, 6135], 3917043⟩,
  ⟨990, 118157460, [-2177, 5148, -5179, 1159, 4988, -8974, 10000, -6380, 0, 6380, -10000, 8974, -4988, -1159, 5179, -5148, 2177], 3917043⟩,
  ⟨995, 978534, [10000, 3309, 1798, 109, 2309, 4840, 2321, 2592, 0, -2592, -2321, -4840, -2309, -109, -1798, -3309, -10000], 4607684⟩,
  ⟨995, 31179628, [4665, -7155, 4851, -3385, 1698, 2425, -6215, 8115, -10000, 8115, -6215, 2425, 1698, -3385, 4851, -7155, 4665], 4607684⟩,
  ⟨950, 909384167, [2787, 188, -5565, 2452, 6211, -7226, -4600, 10000, 0, -10000, 4600, 7226, -6211, -2452, 5565, -188, -2787], 2327906⟩,
  ⟨975, 429098328, [-2899, 2655, 1961, -6811, 7026, 2174, -10000, 9552, 0, -9552, 10000, -2174, -7026, 6811, -1961, -2655, 2899], 3008316⟩,
  ⟨990, 13296037, [6131, -2303, -2196, 9202, -8165, 3134, 239, -10000, 8049, -10000, 239, 3134, -8165, 9202, -2196, -2303, 6131], 3917043⟩,
  ⟨995, 880661, [-10000, -3259, -1811, -10, -2347, -4734, -2353, -2547, 0, 2547, 2353, 4734, 2347, 10, 1811, 3259, 10000], 4607684⟩,
  ⟨995, 20273196, [-1446, 3801, -6823, 8715, -10000, 9587, -7777, 4211, 0, -4211, 7777, -9587, 10000, -8715, 6823, -3801, 1446], 4607684⟩
]

theorem logRows5 (i : Fin 16) : -Real.log (1-((rows5 i).radiusNum / 1000 : ℝ)^2) ≤ (b (rows5 i) : ℝ) := by
  fin_cases i
  · simpa [rows5, b] using MomentLogBounds.neglog_775
  · simpa [rows5, b] using MomentLogBounds.neglog_900
  · simpa [rows5, b] using MomentLogBounds.neglog_850
  · simpa [rows5, b] using MomentLogBounds.neglog_875
  · simpa [rows5, b] using MomentLogBounds.neglog_950
  · simpa [rows5, b] using MomentLogBounds.neglog_925
  · simpa [rows5, b] using MomentLogBounds.neglog_975
  · simpa [rows5, b] using MomentLogBounds.neglog_990
  · simpa [rows5, b] using MomentLogBounds.neglog_990
  · simpa [rows5, b] using MomentLogBounds.neglog_995
  · simpa [rows5, b] using MomentLogBounds.neglog_995
  · simpa [rows5, b] using MomentLogBounds.neglog_950
  · simpa [rows5, b] using MomentLogBounds.neglog_975
  · simpa [rows5, b] using MomentLogBounds.neglog_990
  · simpa [rows5, b] using MomentLogBounds.neglog_995
  · simpa [rows5, b] using MomentLogBounds.neglog_995

/-- Check the actual sixteen weighted rank-one rows by rational kernel reduction. -/
theorem gap5 : gap 5 rows5 < (4721/1000 : ℚ) := by
  apply gap_of_columns 5 rows5 _ (47202/10000)
  · norm_num [w, b, Fin.sum_univ_succ, rows5]
  · intro j
    fin_cases j <;>
      simp (config := { maxSteps := 4000000 }) only [coeff, e, w, s, energy, autocorr, v,
        Fin.sum_univ_succ, Finset.sum_range_succ, rows5] <;> norm_num
  · norm_num

theorem cap5 (x : Fin 16 → ℝ)
    (hrows : ∀ i : Fin 16, (∑ j : Fin 16, (coeff 5 (rows5 i) j : ℝ)*x j)
      ≤ -Real.log (1-((rows5 i).radiusNum / 1000 : ℝ)^2))
    (hx : ∀ j, |x j| ≤ 22) : x 0 < (↑(4721/1000 : ℚ) : ℝ) :=
  certificate_bound 5 rows5 (4721/1000) x hrows logRows5 hx gap5

end Landau.ArchivedMoments
