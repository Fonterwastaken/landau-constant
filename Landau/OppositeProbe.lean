import Landau.SpectralInfeasible

namespace Landau
namespace OppositeProbe

noncomputable section

open SpectralReduction

/-- Scalar polar description of an omitted witness in the disk centred
at distance t opposite the nearest omitted point. u is its directional
cosine with the nearest omitted point. No choice of its angle is fixed. -/
def Witness (R a t b u : ℝ) : Prop :=
  a ≤ b ∧ -1 ≤ u ∧ u ≤ 1 ∧ b^2 + 2*b*t*u + t^2 < R^2

/-- An opposite probe that clears the cone must have its witness outside
the cone. This is the geometric inequality, not a numerical assumption. -/
theorem witness_outside (R a t b u c : ℝ)
    (ha : 0 ≤ a) (ht : 0 ≤ t) (hc : 0 ≤ c)
    (hw : Witness R a t b u)
    (hclear : R^2 ≤ a^2+2*a*t*c+t^2) : u < c := by
  rcases hw with ⟨hb, _, _, hdist⟩
  by_contra! huc
  have hb0 : 0 ≤ b := le_trans ha hb
  have hsq := mul_nonneg (sub_nonneg.mpr hb) (add_nonneg hb0 ha)
  have h1 := mul_nonneg (mul_nonneg hb0 ht) (sub_nonneg.mpr huc)
  have h2 := mul_nonneg (mul_nonneg ht hc) (sub_nonneg.mpr hb)
  nlinarith

/-- The polar disk condition itself bounds the witness radius by R+t. -/
theorem witness_radius (R a t b u : ℝ)
    (hR : 0 < R) (ha : 0 ≤ a) (ht : 0 ≤ t)
    (hw : Witness R a t b u) : b < R+t := by
  rcases hw with ⟨hb, hu, _, hdist⟩
  have hb0 : 0 ≤ b := le_trans ha hb
  have hp := mul_nonneg (mul_nonneg hb0 ht) (show 0 ≤ u+1 by linarith)
  have hs : (b-t)^2 < R^2 := by nlinarith
  by_contra! hn
  have hprod := mul_nonneg (show 0 ≤ b-t-R by linarith)
    (show 0 ≤ b-t+R by linarith)
  nlinarith

/-- The linear opposite-probe choice clears the near cone. -/
theorem linear_clear (R a c : ℝ) (_ha : 0 ≤ a) (haR : a ≤ R)
    (hc : 0 < c) (hc1 : c ≤ 1) :
    let t := (R-a)/c
    0 ≤ t ∧ R^2 ≤ a^2+2*a*t*c+t^2 := by
  dsimp
  let t := (R-a)/c
  have ht : 0 ≤ t := div_nonneg (sub_nonneg.mpr haR) hc.le
  have htc : t*c = R-a := by
    dsimp [t]
    field_simp [ne_of_gt hc]
  have h1 := mul_nonneg ht (sub_nonneg.mpr hc1)
  have h2 : (t*c)^2 ≤ t^2 := by
    have h3 := mul_nonneg (show 0 ≤ t-t*c by linarith)
      (show 0 ≤ t+t*c by positivity)
    nlinarith
  refine ⟨ht, ?_⟩
  calc
    R^2 = (a+t*c)^2 := by rw [htc]; ring
    _ ≤ a^2+2*a*t*c+t^2 := by nlinarith

/-- The exact quadratic probe clears the same cone with equality. -/
theorem sharp_clear (R a c : ℝ) (hR : 0 < R) (ha : 0 ≤ a)
    (haR : a ≤ R) (hc : 0 ≤ c) :
    let t := -a*c+Real.sqrt (R^2-a^2*(1-c^2))
    0 ≤ t ∧ a^2+2*a*t*c+t^2 = R^2 := by
  dsimp
  have ha2 : a^2 ≤ R^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr haR) (show 0 ≤ R+a by linarith)]
  have hs0 : 0 ≤ R^2-a^2*(1-c^2) := by
    nlinarith [sq_nonneg (a*c)]
  have hs := Real.sq_sqrt hs0
  have hsnon := Real.sqrt_nonneg (R^2-a^2*(1-c^2))
  have hac : 0 ≤ a*c := mul_nonneg ha hc
  have hle : a*c ≤ Real.sqrt (R^2-a^2*(1-c^2)) := by
    by_contra! hn
    have hp := mul_pos (sub_pos.mpr hn)
      (show 0 < a*c+Real.sqrt (R^2-a^2*(1-c^2)) by linarith)
    nlinarith
  constructor
  · linarith
  · nlinarith

/-- The nearest outside-cone radius bound follows from the actual
omitted-witness property for all opposite probes and the minimum
outside-cone radius. Both inputs are geometric properties of an
omitted set, not an asserted numerical bound on the pair. -/
theorem linear_pair (a m d c : ℝ) (P : ℝ → ℝ → Prop)
    (ha : 1 ≤ a) (haR : a ≤ radius) (ham : a = m-d)
    (hd : 0 ≤ d) (hc : (191/200 : ℝ) ≤ c) (hc1 : c ≤ 1)
    (hprobe : ∀ t : ℝ, 0 ≤ t → ∃ b u : ℝ, P b u ∧ Witness radius a t b u)
    (hmin : ∀ t b u : ℝ, P b u → Witness radius a t b u → u < c → m+d ≤ b) :
    m ≤ radius+kappa*d := by
  have hc0 : 0 < c := by linarith
  let t := (radius-a)/c
  obtain ⟨ht,hclear⟩ := linear_clear radius a c (by linarith) haR hc0 hc1
  obtain ⟨b,u,hP,hw⟩ := hprobe t ht
  have huc := witness_outside radius a t b u c (by linarith) ht hc0.le hw hclear
  have hbr := witness_radius radius a t b u (by norm_num [radius]) (by linarith) ht hw
  have hmb := hmin t b u hP hw huc
  have hm : m+d-radius ≤ t := by linarith
  have hp := mul_le_mul_of_nonneg_right hm hc0.le
  have htc : t*c = radius-a := by
    dsimp [t]
    field_simp [ne_of_gt hc0]
  rw [htc] at hp
  unfold kappa
  apply spectral_pair_cap m d radius c hd hc
  linarith

/-- Sharp pair cap derived from a second probe and the first (linear)
cap. This is the inequality used by the six archived i-records and
the endpoint bounds of all other terminals. -/
theorem sharp_pair (a m d c : ℝ) (P : ℝ → ℝ → Prop)
    (ha : 1 ≤ a) (haR : a ≤ radius) (ham : a = m-d)
    (hd : 0 ≤ d) (hc : (191/200 : ℝ) ≤ c) (hc1 : c ≤ 1)
    (hprobe : ∀ t : ℝ, 0 ≤ t → ∃ b u : ℝ, P b u ∧ Witness radius a t b u)
    (hmin : ∀ t b u : ℝ, P b u → Witness radius a t b u → u < c → m+d ≤ b) :
    m ≤ radius+kappa*d*(1-d/radius) := by
  have hR : 0 < radius := by norm_num [radius]
  have hc0 : 0 ≤ c := by linarith
  have hlin := linear_pair a m d c P ha haR ham hd hc hc1 hprobe hmin
  have hdR : d ≤ radius := by
    unfold radius kappa at hlin
    unfold radius
    linarith
  have hdprod : 0 ≤ d*(radius-d) := mul_nonneg hd (sub_nonneg.mpr hdR)
  have hk : 0 ≤ kappa := by norm_num [kappa]
  by_cases hmR : m ≤ radius
  · have hf : 0 ≤ 1-d/radius := by
      have hh : d/radius ≤ 1 := (div_le_iff₀ hR).2 (by simpa using hdR)
      linarith
    have hp := mul_nonneg (mul_nonneg hk hd) hf
    linarith
  · have hmR' : radius < m := lt_of_not_ge hmR
    let t := -a*c+Real.sqrt (radius^2-a^2*(1-c^2))
    obtain ⟨ht,hclear⟩ := sharp_clear radius a c hR (by linarith) haR hc0
    obtain ⟨b,u,hP,hw⟩ := hprobe t ht
    have huc := witness_outside radius a t b u c (by linarith) ht hc0 hw hclear.ge
    have hbr := witness_radius radius a t b u hR (by linarith) ht hw
    have hmb := hmin t b u hP hw huc
    let w := m+d-radius
    have hw0 : 0 ≤ w := by dsimp [w]; linarith
    have hwt : w ≤ t := by dsimp [w]; linarith
    have hp1 := mul_nonneg (sub_nonneg.mpr hwt) (add_nonneg ht hw0)
    have hp2 := mul_nonneg (mul_nonneg (show 0 ≤ a by linarith) hc0)
      (sub_nonneg.mpr hwt)
    have hs : a^2+2*a*w*c+w^2 ≤ radius^2 := by nlinarith
    have hpoly := spectral_sharp_pair_identity m d radius c
    have hineq : (1+c)*m*(m-radius) ≤ (1-c)*d*(radius-d) := by
      dsimp [w] at hs
      rw [ham] at hs
      nlinarith
    have hratio : 1-c ≤ kappa*(1+c) := by unfold kappa; linarith
    have hp := mul_le_mul_of_nonneg_right hratio hdprod
    have hprod : m*(m-radius) ≤ kappa*d*(radius-d) := by
      by_contra! hn
      have hbad := mul_pos (show 0 < 1+c by linarith) (sub_pos.mpr hn)
      nlinarith
    have hbound := spectral_sharp_pair_linearize m d radius kappa hR hprod
    have heq : kappa*d*(radius-d)/radius = kappa*d*(1-d/radius) := by
      calc
        kappa*d*(radius-d)/radius = kappa*d*((radius-d)/radius) := by ring
        _ = kappa*d*(1-d/radius) := by rw [sub_div, div_self (ne_of_gt hR)]
    rwa [heq] at hbound

end
end OppositeProbe
end Landau
