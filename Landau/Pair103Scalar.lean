import Landau.HessianTail
import Landau.SpectralMoment
import Mathlib.Analysis.Real.Pi.Bounds

namespace Landau.Pair103Scalar

noncomputable section

/-- A signed finite edge is bounded by the positive weighted Young
form. The two weights may be chosen from rational majorants. -/
theorem signed_edge (w a b x y u : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hu : |u| ≤ x*y) :
    w*u ≤ |w|/2*(b/a*x^2+a/b*y^2) := by
  have h1 : w*u ≤ |w| * (x*y) := by
    calc
      _ ≤ |w*u| := le_abs_self _
      _ = |w| * |u| := abs_mul _ _
      _ ≤ _ := mul_le_mul_of_nonneg_left hu (abs_nonneg _)
  have h2 := mul_le_mul_of_nonneg_left
    (HessianTail.weighted_young b a x y hb ha)
    (show 0 ≤ |w|/2 by positivity)
  linarith only [h1,h2]

/-- A negative row is discarded only after all of its adjacent edge
allocations have been included. -/
theorem scalar_row (d x b : ℝ) (hx : 0 ≤ x) (hb : x ≤ b) :
    d*x^2 ≤ max d 0*b^2 := by
  by_cases hd : 0 ≤ d
  · rw [max_eq_left hd]
    exact mul_le_mul_of_nonneg_left
      (by nlinarith [mul_nonneg (sub_nonneg.mpr hb) (show 0 ≤ b+x by linarith)]) hd
  · rw [max_eq_right (le_of_not_ge hd),zero_mul]
    exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge hd) (sq_nonneg _)

/-- Exact finite remainder bound for inverse power 1, at r=9/10,
M=22, j=1. The input magnitudes are the archive polynomial coefficients. -/
theorem remainder1 (x3 x4 x5 x6 u3 u4 u5 : ℝ)
    (h3 : 0 ≤ x3) (b3 : x3 ≤ 243/8000)
    (h4 : 0 ≤ x4) (b4 : x4 ≤ 18980973/640000000)
    (h5 : 0 ≤ x5) (b5 : x5 ≤ 151539417/8000000000)
    (h6 : 0 ≤ x6) (b6 : x6 ≤ 4235053329/256000000000)
    (e3 : |u3| ≤ x3*x4)
    (e4 : |u4| ≤ x4*x5)
    (e5 : |u5| ≤ x5*x6) :
    (1-9/22)*x3^2+(1-12/22)*u3 +
      (1-16/22)*x4^2+(1-20/22)*u4 +
      (1-25/22)*x5^2+(1-30/22)*u5 +
      (1-36/22)*x6^2+(42/22-1)*6/(2*7)*x6^2 ≤ 14121462410430787557/11264000000000000000000 := by
  have E3 := signed_edge (1-12/22) (243/8000) (18980973/640000000) x3 x4 u3
    (by norm_num) (by norm_num) e3
  have E4 := signed_edge (1-20/22) (18980973/640000000) (151539417/8000000000) x4 x5 u4
    (by norm_num) (by norm_num) e4
  have E5 := signed_edge (1-30/22) (151539417/8000000000) (4235053329/256000000000) x5 x6 u5
    (by norm_num) (by norm_num) e5
  have R3 := scalar_row (286111/352000) x3 (243/8000) h3 b3
  have R4 := scalar_row (11481944/21480525) x4 (18980973/640000000) h4 b4
  have R5 := scalar_row (380461/4065072) x5 (151539417/8000000000) h5 b5
  have R6 := scalar_row (-638945/16567551) x6 (4235053329/256000000000) h6 b6
  norm_num at E3 E4 E5 R3 R4 R5 R6 ⊢
  linarith only [E3,E4,E5,R3,R4,R5,R6]

/-- Exact finite remainder bound for inverse power 2, at r=9/10,
M=22, j=1. The input magnitudes are the archive polynomial coefficients. -/
theorem remainder2 (x4 x5 x6 u4 u5 : ℝ)
    (h4 : 0 ≤ x4) (b4 : x4 ≤ 2187/80000)
    (h5 : 0 ≤ x5) (b5 : x5 ≤ 170828757/6400000000)
    (h6 : 0 ≤ x6) (b6 : x6 ≤ 1437666003/80000000000)
    (e4 : |u4| ≤ x4*x5)
    (e5 : |u5| ≤ x5*x6) :
    (1-16/22)*x4^2+(1-20/22)*u4 +
      (1-25/22)*x5^2+(1-30/22)*u5 +
      (1-36/22)*x6^2+(42/22-1)*6/(2*7)*x6^2 ≤ 95958140481312317937/358400000000000000000000 := by
  have E4 := signed_edge (1-20/22) (2187/80000) (170828757/6400000000) x4 x5 u4
    (by norm_num) (by norm_num) e4
  have E5 := signed_edge (1-30/22) (170828757/6400000000) (1437666003/80000000000) x5 x6 u5
    (by norm_num) (by norm_num) e5
  have R4 := scalar_row (558111/1760000) x4 (2187/80000) h4 b4
  have R5 := scalar_row (1400627/42961050) x5 (170828757/6400000000) h5 b5
  have R6 := scalar_row (43682/1874719) x6 (1437666003/80000000000) h6 b6
  norm_num at E4 E5 R4 R5 R6 ⊢
  linarith only [E4,E5,R4,R5,R6]

/-- Exact finite remainder bound for inverse power 3, at r=9/10,
M=22, j=1. The input magnitudes are the archive polynomial coefficients. -/
theorem remainder3 (x5 x6 u5 : ℝ)
    (h5 : 0 ≤ x5) (b5 : x5 ≤ 59049/3200000)
    (_h6 : 0 ≤ x6) (_b6 : x6 ≤ 4612376439/256000000000)
    (e5 : |u5| ≤ x5*x6) :
    (1-25/22)*x5^2+(1-30/22)*u5 +
      (1-36/22)*x6^2+(42/22-1)*6/(2*7)*x6^2 ≤ 63149152286511/4505600000000000000000 := by
  have E5 := signed_edge (1-30/22) (59049/3200000) (4612376439/256000000000) x5 x6 u5
    (by norm_num) (by norm_num) e5
  have R5 := scalar_row (18111/440000) x5 (59049/3200000) h5 b5
  have hnonpos : ((-19/77:ℝ)+(2/11)*(80000/78111))*x6^2 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _)
  calc
    _ ≤ (18111/440000)*x5^2+((-19/77)+(2/11)*(80000/78111))*x6^2 := by
      calc
        _ ≤ (1-25/22)*x5^2+(2/11)*((78111/80000)*x5^2+(80000/78111)*x6^2) +
              (1-36/22)*x6^2+(42/22-1)*6/(2*7)*x6^2 := by
          have h := E5
          norm_num at h
          linarith only [h]
        _ = _ := by ring
    _ ≤ _ := by
      have hR : (18111/440000:ℝ)*x5^2 ≤ 63149152286511/4505600000000000000000 := by
        rw [max_eq_left (by norm_num : (0:ℝ) ≤ 18111/440000)] at R5
        calc
          _ ≤ (18111/440000:ℝ)*(59049/3200000)^2 := R5
          _ = _ := by norm_num
      calc
        _ ≤ 63149152286511/4505600000000000000000 + 0 := add_le_add hR hnonpos
        _ = _ := add_zero _

/-- Exact finite remainder bound for inverse power 4, at r=9/10,
M=22, j=1. The input magnitudes are the archive polynomial coefficients. -/
theorem remainder4 (x6 : ℝ)
    (h6 : 0 ≤ x6) (b6 : x6 ≤ 177147/16000000)
 :
    (1-36/22)*x6^2+(42/22-1)*6/(2*7)*x6^2 ≤ 0 := by
  have R6 := scalar_row (-19/77) x6 (177147/16000000) h6 b6
  norm_num at R6 ⊢
  linarith only [R6]

/-- Exact logarithm upper bound using an outward rational square-root
chain. Every root comparison is checked by norm_num. -/
theorem log_upper : -Real.log (319/400 : ℝ) ≤ 226276/1000000 := by
  have h14 := Real.log_le_sub_one_of_pos (show 0 < (100001381073041/100000000000000 : ℝ) by norm_num)
  have h13 := SpectralMoment.log_upper_step (100002762165154/100000000000000 : ℝ) (100001381073041/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (100005524406602/100000000000000 : ℝ) (100002762165154/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (100011049118394/100000000000000 : ℝ) (100005524406602/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (100022099457618/100000000000000 : ℝ) (100011049118394/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (100044203799096/100000000000000 : ℝ) (100022099457618/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (100088427137950/100000000000000 : ℝ) (100044203799096/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (100176932469487/100000000000000 : ℝ) (100088427137950/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (100354177989961/100000000000000 : ℝ) (100176932469487/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (100709610400407/100000000000000 : ℝ) (100354177989961/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (101424256270017/100000000000000 : ℝ) (100709610400407/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (102868797599259/100000000000000 : ℝ) (101424256270017/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (105819895195172/100000000000000 : ℝ) (102868797599259/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (111978502191171/100000000000000 : ℝ) (105819895195172/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((319/400 : ℝ)⁻¹) (111978502191171/100000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Scalar cap after separating the leading diagonal from the four
finite remainders. The analytic identification of this expression
with an upper bound on the actual integral is a separate theorem. -/
theorem arithmetic_cap (E R1 R2 R3 R4 : ℝ)
    (h1 : R1 ≤ 14121462410430787557/11264000000000000000000)
    (h2 : R2 ≤ 95958140481312317937/358400000000000000000000)
    (h3 : R3 ≤ 63149152286511/4505600000000000000000)
    (h4 : R4 ≤ 0)
    (hE : E ≤ -Real.log (319/400) - (81/400)/22*((319/400 : ℝ)⁻¹^2-1)
      + R1+R2/2+R3/3+R4/4) :
    2*Real.pi*E < 7/5 := by
  have hlog := log_upper
  have hmean : E ≤ (2224/10000 : ℝ) := by
    norm_num at hE
    linarith only [hE,hlog,h1,h2,h3,h4]
  have hpi : Real.pi < 22/7 := by
    have h := Real.pi_lt_d20
    linarith
  calc
    _ ≤ 2*Real.pi*(2224/10000) := mul_le_mul_of_nonneg_left hmean (by positivity)
    _ < 2*(22/7)*(2224/10000) := by
      nlinarith only [hpi]
    _ < _ := by norm_num

end
end Landau.Pair103Scalar
