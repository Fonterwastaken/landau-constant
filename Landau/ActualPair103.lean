import Landau.PairTerminal103
import Landau.SpectralAssembly

open scoped BigOperators

namespace Landau.PairTerminal103

open SpectralProfile SpectralEnergy SpectralTerminal Set MeasureTheory intervalIntegral

noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- This is the actual R47 slab 0 pair rectangle [637,695,0,53230].
The independent 128-panel certificate uses the fixed j=1 phase, with
observation radius 9/10 and M=22. Proposed rational enclosures below
are checked in the kernel; no Python success flag is a premise. -/
structure Row where
  side : Bool
  ang : Nat
  dist : Nat
  hlo : Nat
  hhi : Nat
  val : Nat
  wt : Nat

def rows : Fin 128 → Row := ![
  ⟨false, 99601, 9517, 998814, 998815, 116, 87499⟩,
  ⟨false, 97257, 9295, 997454, 997455, 250, 90988⟩,
  ⟨false, 94913, 9074, 995573, 995574, 435, 94421⟩,
  ⟨false, 92569, 8853, 993154, 993155, 674, 97799⟩,
  ⟨false, 90226, 8632, 990184, 990185, 968, 101123⟩,
  ⟨false, 87882, 8411, 986647, 986648, 1319, 104391⟩,
  ⟨false, 85538, 8190, 982530, 982531, 1729, 107604⟩,
  ⟨false, 83194, 7969, 977817, 977818, 2200, 110763⟩,
  ⟨false, 80851, 7748, 972490, 972491, 2736, 113867⟩,
  ⟨false, 78507, 7528, 966561, 966562, 3336, 116915⟩,
  ⟨false, 76163, 7307, 959958, 959959, 4008, 119909⟩,
  ⟨false, 73819, 7087, 952721, 952722, 4749, 122848⟩,
  ⟨false, 71476, 6867, 944801, 944802, 5567, 125732⟩,
  ⟨false, 69132, 6647, 936176, 936177, 6465, 128561⟩,
  ⟨false, 66788, 6427, 926823, 926824, 7448, 131335⟩,
  ⟨false, 64444, 6207, 916716, 916717, 8520, 134054⟩,
  ⟨false, 62101, 5988, 905881, 905882, 9683, 136718⟩,
  ⟨false, 59757, 5768, 894189, 894190, 10952, 139328⟩,
  ⟨false, 57413, 5549, 881717, 881718, 12324, 141882⟩,
  ⟨false, 55069, 5331, 868444, 868445, 13805, 144381⟩,
  ⟨false, 52726, 5113, 854279, 854280, 15408, 146826⟩,
  ⟨false, 50382, 4895, 839184, 839185, 17145, 149215⟩,
  ⟨false, 48038, 4677, 823118, 823119, 19027, 151550⟩,
  ⟨false, 45694, 4460, 806116, 806117, 21056, 153829⟩,
  ⟨false, 43351, 4244, 788144, 788145, 23245, 156054⟩,
  ⟨false, 41007, 4028, 769072, 769073, 25621, 158224⟩,
  ⟨false, 38663, 3813, 748937, 748938, 28189, 160339⟩,
  ⟨false, 36319, 3599, 727692, 727693, 30969, 162399⟩,
  ⟨false, 33976, 3387, 705390, 705391, 33970, 164404⟩,
  ⟨false, 31632, 3175, 681760, 681761, 37247, 166354⟩,
  ⟨false, 29288, 2965, 656957, 656958, 40801, 168249⟩,
  ⟨false, 26944, 2757, 630923, 630925, 44664, 170089⟩,
  ⟨false, 24601, 2552, 603728, 603731, 48857, 171874⟩,
  ⟨false, 22257, 2350, 575319, 575325, 53421, 173605⟩,
  ⟨false, 19913, 2152, 545787, 545801, 58380, 175280⟩,
  ⟨false, 17569, 1959, 515245, 515281, 63757, 176901⟩,
  ⟨false, 15226, 1773, 484010, 484100, 69537, 178466⟩,
  ⟨false, 12882, 1597, 452655, 452869, 75643, 179977⟩,
  ⟨false, 10538, 1433, 421687, 422169, 81979, 181433⟩,
  ⟨false, 8194, 1288, 392739, 393721, 88164, 182833⟩,
  ⟨false, 5851, 1166, 367110, 368894, 93815, 184179⟩,
  ⟨false, 7938, 1273, 389653, 390710, 88836, 185470⟩,
  ⟨false, 10282, 1416, 418373, 418897, 82674, 186706⟩,
  ⟨false, 12626, 1578, 449157, 449393, 76343, 187887⟩,
  ⟨false, 14969, 1753, 480538, 480637, 70198, 189013⟩,
  ⟨false, 17313, 1938, 511810, 511850, 64378, 190084⟩,
  ⟨false, 19657, 2130, 542396, 542411, 58964, 191101⟩,
  ⟨false, 22001, 2328, 572123, 572129, 53947, 192062⟩,
  ⟨false, 24344, 2530, 600714, 600717, 49332, 192968⟩,
  ⟨false, 26688, 2735, 628080, 628081, 45095, 193820⟩,
  ⟨false, 29032, 2942, 654152, 654153, 41210, 194616⟩,
  ⟨false, 31376, 3152, 679113, 679114, 37621, 195358⟩,
  ⟨false, 33719, 3363, 702783, 702784, 34327, 196044⟩,
  ⟨false, 36063, 3576, 725334, 725335, 31283, 196676⟩,
  ⟨false, 38407, 3790, 746713, 746714, 28476, 197253⟩,
  ⟨false, 40751, 4005, 766974, 766975, 25885, 197775⟩,
  ⟨false, 43094, 4220, 786080, 786081, 23500, 198242⟩,
  ⟨false, 45438, 4437, 804253, 804254, 21281, 198654⟩,
  ⟨false, 47782, 4653, 821288, 821289, 19243, 199011⟩,
  ⟨false, 50126, 4871, 837464, 837465, 17345, 199313⟩,
  ⟨false, 52469, 5089, 852663, 852664, 15593, 199560⟩,
  ⟨false, 54813, 5307, 866929, 866930, 13975, 199752⟩,
  ⟨false, 57157, 5526, 880358, 880359, 12475, 199890⟩,
  ⟨false, 59501, 5745, 892919, 892920, 11091, 199972⟩,
  ⟨false, 61844, 5964, 904645, 904646, 9816, 199972⟩,
  ⟨true, 57157, 6070, 910030, 910031, 9236, 199890⟩,
  ⟨true, 54813, 5850, 898643, 898644, 10467, 199752⟩,
  ⟨true, 52469, 5632, 886544, 886545, 11791, 199560⟩,
  ⟨true, 50126, 5415, 873662, 873663, 13220, 199313⟩,
  ⟨true, 47782, 5200, 860041, 860042, 14753, 199011⟩,
  ⟨true, 45438, 4986, 845601, 845602, 16403, 198654⟩,
  ⟨true, 43094, 4774, 830389, 830390, 18171, 198242⟩,
  ⟨true, 40751, 4564, 814393, 814394, 20063, 197775⟩,
  ⟨true, 38407, 4357, 797680, 797681, 22078, 197253⟩,
  ⟨true, 36063, 4153, 780246, 780247, 24222, 196676⟩,
  ⟨true, 33719, 3952, 762089, 762090, 26504, 196044⟩,
  ⟨true, 31376, 3755, 743301, 743302, 28919, 195358⟩,
  ⟨true, 29032, 3562, 723892, 723893, 31475, 194616⟩,
  ⟨true, 26688, 3374, 703980, 703981, 34163, 193820⟩,
  ⟨true, 24344, 3193, 683820, 683821, 36957, 192968⟩,
  ⟨true, 22001, 3018, 663353, 663354, 39873, 192062⟩,
  ⟨true, 19657, 2853, 643127, 643128, 42836, 191101⟩,
  ⟨true, 17313, 2697, 623126, 623128, 45850, 190084⟩,
  ⟨true, 14969, 2553, 603865, 603867, 48836, 189013⟩,
  ⟨true, 12626, 2424, 585920, 585925, 51695, 187887⟩,
  ⟨true, 10282, 2311, 569639, 569646, 54357, 186706⟩,
  ⟨true, 7938, 2217, 555675, 555685, 56694, 185470⟩,
  ⟨true, 5851, 2151, 545633, 545647, 58407, 184179⟩,
  ⟨true, 8194, 2226, 557029, 557039, 56465, 182833⟩,
  ⟨true, 10538, 2322, 571248, 571254, 54091, 181433⟩,
  ⟨true, 12882, 2437, 587759, 587763, 51399, 179977⟩,
  ⟨true, 15226, 2569, 606044, 606047, 48494, 178466⟩,
  ⟨true, 17569, 2713, 625218, 625220, 45530, 176901⟩,
  ⟨true, 19913, 2870, 645254, 645255, 42520, 175280⟩,
  ⟨true, 22257, 3037, 665623, 665624, 39545, 173605⟩,
  ⟨true, 24601, 3212, 685984, 685985, 36654, 171874⟩,
  ⟨true, 26944, 3394, 706147, 706148, 33867, 170089⟩,
  ⟨true, 29288, 3583, 726053, 726054, 31187, 168249⟩,
  ⟨true, 31632, 3776, 745352, 745353, 28653, 166354⟩,
  ⟨true, 33976, 3974, 764125, 764126, 26246, 164404⟩,
  ⟨true, 36319, 4175, 782174, 782175, 23983, 162399⟩,
  ⟨true, 38663, 4380, 799584, 799585, 21846, 160339⟩,
  ⟨true, 41007, 4587, 816191, 816192, 19849, 158224⟩,
  ⟨true, 43351, 4797, 832084, 832085, 17973, 156054⟩,
  ⟨true, 45694, 5009, 847196, 847197, 16220, 153829⟩,
  ⟨true, 48038, 5223, 861540, 861541, 14583, 151550⟩,
  ⟨true, 50382, 5439, 875129, 875130, 13056, 149215⟩,
  ⟨true, 52726, 5656, 887917, 887918, 11640, 146826⟩,
  ⟨true, 55069, 5874, 899925, 899926, 10328, 144381⟩,
  ⟨true, 57413, 6094, 911223, 911224, 9108, 141882⟩,
  ⟨true, 59757, 6314, 921727, 921728, 7987, 139328⟩,
  ⟨true, 62101, 6536, 931549, 931550, 6950, 136718⟩,
  ⟨true, 64444, 6758, 940617, 940618, 6001, 134054⟩,
  ⟨true, 66788, 6981, 948992, 948993, 5133, 131335⟩,
  ⟨true, 69132, 7205, 956687, 956688, 4342, 128561⟩,
  ⟨true, 71476, 7429, 963685, 963686, 3628, 125732⟩,
  ⟨true, 73819, 7654, 970034, 970035, 2984, 122848⟩,
  ⟨true, 76163, 7879, 975722, 975723, 2411, 119909⟩,
  ⟨true, 78507, 8105, 980789, 980790, 1903, 116915⟩,
  ⟨true, 80851, 8332, 985243, 985244, 1458, 113867⟩,
  ⟨true, 83194, 8559, 989079, 989080, 1077, 110763⟩,
  ⟨true, 85538, 8786, 992313, 992314, 757, 107604⟩,
  ⟨true, 87882, 9013, 994960, 994961, 495, 104391⟩,
  ⟨true, 90226, 9241, 997043, 997044, 290, 101123⟩,
  ⟨true, 92569, 9469, 998564, 998565, 140, 97799⟩,
  ⟨true, 94913, 9698, 999539, 999540, 45, 94421⟩,
  ⟨true, 97257, 9926, 999972, 999973, 2, 90988⟩,
  ⟨false, 209501, 19927, 0, 0, 0, 87499⟩
]

def rowAt (k : ℕ) : Row := if h : k < 128 then rows ⟨k,h⟩ else ⟨false,0,0,0,0,0,0⟩
def cut (k : ℕ) : ℝ := -3/2+3*(k:ℝ)/128
def A (v : Row) : ℝ := (v.ang:ℝ)/100000
def D (v : Row) : ℝ := (v.dist:ℝ)/10000
def L (v : Row) : ℝ := (v.hlo:ℝ)/1000000
def U (v : Row) : ℝ := (v.hhi:ℝ)/1000000
def V (v : Row) : ℝ := (v.val:ℝ)/100000
def W (v : Row) : ℝ := (v.wt:ℝ)/100000
def B (v : Row) : ℝ := if v.side then 1107/1000 else 401/400
def al (v : Row) : ℝ := if v.side then 504/1000 else -595/1000
def au (v : Row) : ℝ := if v.side then 595/1000 else -504/1000

def RowGood (k : ℕ) (v : Row) : Prop :=
  W v ≤ 2-(cut k)^2/2 ∧ W v ≤ 2-(cut (k+1))^2/2 ∧
  (v.val = 0 ∨
    (0 < D v ∧ D v < 1 ∧ 0 < L v ∧ 0 < U v ∧ U v ≤ 1 ∧ V v ≤ 1 ∧
      cut (k+1)-al v ≤ A v ∧ au v-cut k ≤ A v ∧
      (B v-r)^2+B v*r*(A v)^2 ≤ (D v)^2 ∧
      L v ≤ D v*(1+logLo (D v)) ∧ D v*(1+logHi (D v)) ≤ U v ∧
      V v ≤ logLo (U v)-K*(((L v)⁻¹)^2-1)))

/-- Each row's distance, logarithm and weight bounds are exact real
inequalities between rational expressions. -/
theorem rows_good (i : Fin 128) : RowGood i.val (rows i) := by
  fin_cases i <;>
    norm_num [RowGood, rows, W, V, B, al, au, cut, A, D, L, U, r, K,
      logLo, logHi, zeta, Finset.sum_range_succ]

theorem rowAt_good (k : ℕ) (hk : k < 128) : RowGood k (rowAt k) := by
  simpa [rowAt,hk] using rows_good ⟨k,hk⟩

theorem exact_margin :
    (7/5 : ℝ) < ∑ k ∈ Finset.range 128, (3/128:ℝ)*V (rowAt k)*W (rowAt k) := by
  norm_num [rowAt, rows, V, W, Finset.sum_range_succ]

/-- Analytic hypotheses for this concrete pair record. The two
radii and angles are precisely the rounded-up intervals of the
actual archived geometry. The cap 7/5 is a deliberately relaxed
j=1 analytic upper bound; its proof from the inverse Taylor expansion
is a separate obligation, not a stored success flag. -/
theorem concrete_exclusion (rho : ℝ → ℝ) (bq bp tq tp : ℝ)
    (hq : 1 ≤ bq ∧ bq ≤ 401/400)
    (hp : 1 ≤ bp ∧ bp ≤ 1107/1000)
    (htq : -595/1000 ≤ tq ∧ tq ≤ -504/1000)
    (htp : 504/1000 ≤ tp ∧ tp ≤ 595/1000)
    (hE : Continuous (fun t => energy K (rho t)))
    (hrho : ∀ t, 1 ≤ rho t ∧ rho t ≤ top)
    (hcq : ∀ t, (H (distance bq tq t))⁻¹ ≤ rho t)
    (hcp : ∀ t, (H (distance bp tp t))⁻¹ ≤ rho t)
    (hcap : (∫ t in -Real.pi..Real.pi, energy K (rho t)*(1+Real.cos t)) ≤ 7/5) :
    False := by
  let F : ℝ → ℝ := fun t => energy K (rho t)*(1+Real.cos t)
  have hF : Continuous F := hE.mul (continuous_const.add Real.continuous_cos)
  have hF0 : ∀ t, 0 ≤ F t := by
    intro t
    exact mul_nonneg (energy_nonneg _ (hrho t).1 (hrho t).2)
      (by linarith [Real.neg_one_le_cos t])
  have hpanel : ∀ k < 128, V (rowAt k)*W (rowAt k) ≤
      (∫ t in cut k..cut (k+1), F t)/(3/128) := by
    intro k hk
    have hg := rowAt_good k hk
    let v := rowAt k
    have hV : 0 ≤ V v := by unfold V; positivity
    have hW : 0 ≤ W v := by unfold W; positivity
    have hcut : cut k ≤ cut (k+1) := by unfold cut; push_cast; linarith
    have hpoint : ∀ t ∈ Icc (cut k) (cut (k+1)), V v*W v ≤ F t := by
      intro t ht
      have hw := weight_lower _ _ t (W v) ht hg.1 hg.2.1
      have he : V v ≤ energy K (rho t) := by
        rcases hg.2.2 with hz | ⟨hD,hD1,hL,hU,hU1,hV1,ha,ha',hs,hLL,hUU,hval⟩
        · have hv0 : V v = 0 := by simp [V,v,hz]
          rw [hv0]
          exact energy_nonneg _ (hrho t).1 (hrho t).2
        · let b := if v.side then bp else bq
          let theta := if v.side then tp else tq
          have hb : 1 ≤ b ∧ b ≤ B v := by
            dsimp [b,B]
            split <;> assumption
          have htheta : al v ≤ theta ∧ theta ≤ au v := by
            dsimp [theta,al,au]
            split <;> assumption
          have hang : |t-theta| ≤ A v := by
            apply abs_le.mpr
            constructor <;> linarith [ht.1,ht.2,htheta.1,htheta.2]
          have hdb := distance_bounds b (B v) theta t (A v) (D v) hb.1 hb.2
            (by unfold A; positivity) hang hD.le hs
          have hc : (H (distance b theta t))⁻¹ ≤ rho t := by
            dsimp [b,theta]
            split <;> simp_all
          exact profile_minorant _ _ _ _ _ _ hdb.1 hdb.2 hD hD1 hL hU hU1
            hLL hUU hval hV1 hc (hrho t).2
      have h := mul_le_mul he hw hW (energy_nonneg _ (hrho t).1 (hrho t).2)
      exact h
    have hint := intervalIntegral.integral_mono_on (μ := volume) hcut
      (continuous_const.intervalIntegrable (μ := volume) (cut k) (cut (k+1)))
      (hF.intervalIntegrable (μ := volume) _ _) hpoint
    rw [intervalIntegral.integral_const] at hint
    have hc : cut (k+1)-cut k = 3/128 := by unfold cut; push_cast; ring
    rw [hc] at hint
    apply (le_div_iff₀ (by norm_num : (0:ℝ)<3/128)).2
    simpa [smul_eq_mul,mul_comm,mul_left_comm,mul_assoc] using hint
  have hs : (∑ k ∈ Finset.range 128, (3/128:ℝ)*V (rowAt k)*W (rowAt k)) ≤
      ∫ t in cut 0..cut 128, F t := by
    calc
      _ ≤ ∑ k ∈ Finset.range 128, ∫ t in cut k..cut (k+1), F t := by
        apply Finset.sum_le_sum
        intro k hk
        have h := (le_div_iff₀ (by norm_num : (0:ℝ)<3/128)).mp
          (hpanel k (Finset.mem_range.mp hk))
        simpa [mul_comm,mul_left_comm,mul_assoc] using h
      _ = _ := intervalIntegral.sum_integral_adjacent_intervals (μ := volume)
        (fun k _ => hF.intervalIntegrable (μ := volume) (cut k) (cut (k+1)))
  have h0 : cut 0 = -3/2 := by norm_num [cut]
  have h128 : cut 128 = 3/2 := by norm_num [cut]
  rw [h0,h128] at hs
  have hleft : -Real.pi ≤ (-3/2:ℝ) := by linarith [Real.pi_gt_three]
  have hright : (3/2:ℝ) ≤ Real.pi := by linarith [Real.pi_gt_three]
  have hl : 0 ≤ ∫ t in -Real.pi..(-3/2), F t :=
    intervalIntegral.integral_nonneg hleft (fun t _ => hF0 t)
  have hr : 0 ≤ ∫ t in (3/2)..Real.pi, F t :=
    intervalIntegral.integral_nonneg hright (fun t _ => hF0 t)
  have ha := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
    (hF.intervalIntegrable (μ := volume) (-Real.pi) (-3/2)) (hF.intervalIntegrable (μ := volume) (-3/2) (3/2))
  have hb := intervalIntegral.integral_add_adjacent_intervals
    (hF.intervalIntegrable (μ := volume) (-Real.pi) (3/2)) (hF.intervalIntegrable (μ := volume) (3/2) Real.pi)
  change (∫ t in -Real.pi..Real.pi, F t) ≤ 7/5 at hcap
  linarith [exact_margin]

open SpectralReduction SpectralAssembly SpectralCover

/-- The actual closed rectangle, including its boundary. -/
def record : Rect := ⟨637,695,0,53230⟩

/-- Direct substitution of the archived grid coordinates gives the
rounded radius and angular intervals used by the panel proof. -/
theorem record_geometry (z : PairData) (hz : z.Geometry)
    (hs : z.InSlab 0) (hb : z.InRect record) (hpi : z.pi = Real.pi) :
    (1 ≤ z.a ∧ z.a ≤ 401/400) ∧
    (1 ≤ z.m+z.d ∧ z.m+z.d ≤ 1107/1000) ∧
    504/1000 ≤ Real.pi/2-z.h ∧ Real.pi/2-z.h ≤ 595/1000 := by
  rcases hz with ⟨ha, _haR, ham, hd, hm, _hp, hpiU, _hh0, _hh⟩
  have haU := hs.2
  norm_num [upper,radius] at haU
  have ha' : z.a ≤ 401/400 := by linarith
  norm_num [PairData.InRect, record, Rect.Contains] at hb
  have hdU : z.d ≤ 53230/1000000 := by linarith [hb.2.2.2]
  have hp0 : 0 < 2*z.pi := by rw [hpi]; linarith [Real.pi_pos]
  have hL := (le_div_iff₀ hp0).1 hb.1
  have hU := (div_le_iff₀ hp0).1 hb.2.1
  rw [hpi] at hL hU hpiU
  have hpiL := Real.pi_gt_d2
  unfold radius kappa at hm
  refine ⟨⟨ha,ha'⟩,⟨by linarith,by linarith⟩,?_,?_⟩ <;> linarith

/-- The concrete terminal is impossible under the remaining analytic
density and energy premises, with the actual archive coordinates
rather than abstract radius and angle hypotheses. -/
theorem archived_record_exclusion (z : PairData) (rho : ℝ → ℝ)
    (hz : z.Geometry) (hs : z.InSlab 0) (hb : z.InRect record)
    (hpi : z.pi = Real.pi)
    (hE : Continuous (fun t => energy K (rho t)))
    (hrho : ∀ t, 1 ≤ rho t ∧ rho t ≤ top)
    (hcq : ∀ t, (H (distance z.a (-(Real.pi/2-z.h)) t))⁻¹ ≤ rho t)
    (hcp : ∀ t, (H (distance (z.m+z.d) (Real.pi/2-z.h) t))⁻¹ ≤ rho t)
    (hcap : (∫ t in -Real.pi..Real.pi, energy K (rho t)*(1+Real.cos t)) ≤ 7/5) :
    False := by
  obtain ⟨hq,hp,hl,hu⟩ := record_geometry z hz hs hb hpi
  exact concrete_exclusion rho z.a (z.m+z.d) (-(Real.pi/2-z.h)) (Real.pi/2-z.h)
    hq hp ⟨by linarith,by linarith⟩ ⟨hl,hu⟩ hE hrho hcq hcp hcap

/-- Exact degree-three through degree-six inverse coefficient
majorants from the archived moment certificate. -/
def c3 : ℝ := 1/24
def c4 : ℝ := (2893/1000)/64
def c5 : ℝ := (7/30+(3966/1000)/5)/32
def c6 : ℝ := ((5/12)*(2893/1000)+(4721/1000)/6)/64

/-- Equal-Young row bound for j=1, with the absent backward
edge at the first remainder index. -/
def oldRow (n k : ℕ) : ℝ :=
  max 0 (1-(n:ℝ)^2/22+
    (|22-(n:ℝ)*(n+1)|+
      if k+2 < n then |22-(n:ℝ)*((n:ℝ)-1)| else 0)/44)

def oldRem : ℝ :=
  oldRow 3 1*(r^3*c3)^2 + oldRow 4 1*(r^4*c4)^2 +
  oldRow 5 1*(r^5*c5)^2 + oldRow 6 1*(r^6*c6)^2 +
  (oldRow 4 2*(r^4*c3)^2 + oldRow 5 2*(r^5*c4)^2 +
    oldRow 6 2*(r^6*(c5+c3^2))^2)/2 +
  (oldRow 5 3*(r^5*(3/4)*c3)^2 + oldRow 6 3*(r^6*(3/4)*c4)^2)/3 +
  oldRow 6 4*(r^6*(1/2)*c3)^2/4

def analyticCap : ℝ :=
  2*Real.pi*(-Real.log (319/400)-K*(((319/400:ℝ)⁻¹)^2-1)+oldRem)

/-- The slightly relaxed 7/5 cap is rigorously above the exact
old equal-Young expression. No optimized quadratic box maximum
or stored numerical cap is needed for this actual record. -/
theorem analytic_cap_upper : analyticCap ≤ 7/5 := by
  have h := (log_bounds (319/400) (by norm_num) (by norm_num)).2
  have hn : logHi (319/400)-K*(((319/400:ℝ)⁻¹)^2-1)+oldRem ≤ 49/220 := by
    norm_num [logHi,logLo,zeta,Finset.sum_range_succ,K,oldRem,oldRow,r,c3,c4,c5,c6]
  have hbase : -Real.log (319/400)-K*(((319/400:ℝ)⁻¹)^2-1)+oldRem ≤ 49/220 := by linarith
  have hp : Real.pi ≤ 22/7 := by
    first | exact Real.pi_lt_22_div_7.le | linarith [Real.pi_lt_d4]
  unfold analyticCap
  calc
    _ ≤ 2*Real.pi*(49/220) := mul_le_mul_of_nonneg_left hbase (by positivity)
    _ ≤ 7/5 := by linarith

end
end Landau.PairTerminal103
