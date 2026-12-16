import Landau.SpectralProfile

namespace Landau
namespace ReflectiveProfile

open scoped BigOperators
open SpectralProfile SpectralEnergy SpectralTerminal

/-- All arithmetic in the certificate is rational, including the
geometric tail of the atanh series. The precision is an input. -/
def zQ (x : ℚ) : ℚ := (1-x)/(1+x)
def logLoQ (n : ℕ) (x : ℚ) : ℚ :=
  2 * (List.ofFn (fun i : Fin n => zQ x^(2*i.val+1)/(2*(i.val:ℚ)+1))).sum
def logHiQ (n : ℕ) (x : ℚ) : ℚ :=
  logLoQ n x+2*zQ x^(2*n+1)/(1-zQ x^2)

theorem logLo_cast (n : ℕ) (x : ℚ) :
    (logLoQ n x : ℝ) =
      2 * ∑ i ∈ Finset.range n, ((1-(x:ℝ))/(1+(x:ℝ)))^(2*i+1)/(2*(i:ℝ)+1) := by
  simp only [logLoQ,List.sum_ofFn,zQ]
  push_cast
  rw [Fin.sum_univ_eq_sum_range (fun i : ℕ =>
    ((1-(x:ℝ))/(1+(x:ℝ)))^(2*i+1)/(2*(i:ℝ)+1)) n]

/-- Rigorous logarithm enclosure for every rational argument in (0,1].
No table entry, transcendental approximation or floating point oracle
is trusted. -/
theorem log_bounds (n : ℕ) (x : ℚ) (hx : 0 < x) (hx1 : x ≤ 1) :
    (logLoQ n x : ℝ) ≤ -Real.log (x:ℝ) ∧
      -Real.log (x:ℝ) ≤ (logHiQ n x : ℝ) := by
  have hxR : 0 < (x:ℝ) := by exact_mod_cast hx
  have hx1R : (x:ℝ) ≤ 1 := by exact_mod_cast hx1
  let z : ℝ := (1-(x:ℝ))/(1+(x:ℝ))
  have hp : 0 < 1+(x:ℝ) := by linarith
  have hz : 0 ≤ z := div_nonneg (sub_nonneg.mpr hx1R) hp.le
  have hz1 : z < 1 := (div_lt_iff₀ hp).2 (by linarith)
  have he : (1+z)/(1-z) = (x:ℝ)⁻¹ := by
    dsimp [z]
    field_simp [hxR.ne',hp.ne']
    ring
  have hl := Real.sum_range_le_log_div hz hz1 n
  have hu := Real.log_div_le_sum_range_add hz hz1 n
  rw [he, Real.log_inv] at hl hu
  have hL : (logLoQ n x : ℝ) = 2*∑ i ∈ Finset.range n, z^(2*i+1)/(2*(i:ℝ)+1) :=
    logLo_cast n x
  constructor
  · rw [hL]
    linarith only [hl]
  · unfold logHiQ
    push_cast
    rw [hL]
    simp only [zQ, Rat.cast_div, Rat.cast_sub, Rat.cast_add, Rat.cast_one]
    change -Real.log (x:ℝ) ≤ 2*(∑ i ∈ Finset.range n, z^(2*i+1)/(2*(i:ℝ)+1))+
      2*z^(2*n+1)/(1-z^2)
    calc
      _ ≤ 2*((∑ i ∈ Finset.range n, z^(2*i+1)/(2*(i:ℝ)+1))+
          z^(2*n+1)/(1-z^2)) := by linarith only [hu]
      _ = _ := by ring

/-- Rational channel certificate. hmin is a lower enclosure of H(dmin);
eTop is a nonnegative lower enclosure of energy at the upper density. -/
structure Channel where
  K : ℚ
  top : ℚ
  dmin : ℚ
  hmin : ℚ
  eTop : ℚ
  precision : ℕ
  deriving Repr

def ChannelGood (c : Channel) : Prop :=
  0 ≤ c.K ∧ 1 ≤ c.top ∧ 0 < c.dmin ∧ c.dmin ≤ 1 ∧
  0 < c.hmin ∧ c.hmin ≤ c.dmin*(1+logLoQ c.precision c.dmin) ∧
  2*c.K*(c.hmin⁻¹)^2 ≤ 1 ∧ 0 ≤ c.eTop ∧
  c.eTop ≤ logLoQ c.precision c.top⁻¹-c.K*(c.top^2-1)

instance (c : Channel) : Decidable (ChannelGood c) := by
  unfold ChannelGood
  infer_instance

def checkChannel (c : Channel) : Bool := decide (ChannelGood c)

theorem H_eq_cusp (d : ℝ) (hd : d ≤ 1) : H d = cusp d := by
  rcases lt_or_eq_of_le hd with h | h
  · simp [H,h]
  · simp [H,h,cusp]

theorem channel_sound (c : Channel) (hc : checkChannel c = true) :
    0 ≤ (c.K:ℝ) ∧ 0 < (c.dmin:ℝ) ∧
    2*(c.K:ℝ)*((H (c.dmin:ℝ))⁻¹)^2 ≤ 1 ∧
    0 ≤ (c.eTop:ℝ) ∧ (c.eTop:ℝ) ≤ energy c.K c.top := by
  have hg : ChannelGood c := of_decide_eq_true hc
  obtain ⟨hK,htop,hd,hd1,hh,hhL,hth,he,heL⟩ := hg
  have hKR : 0 ≤ (c.K:ℝ) := by exact_mod_cast hK
  have hdR : 0 < (c.dmin:ℝ) := by exact_mod_cast hd
  have hd1R : (c.dmin:ℝ) ≤ 1 := by exact_mod_cast hd1
  have hhR : 0 < (c.hmin:ℝ) := by exact_mod_cast hh
  have hhLR : (c.hmin:ℝ) ≤ (c.dmin:ℝ)*(1+(logLoQ c.precision c.dmin:ℝ)) := by
    exact_mod_cast hhL
  have hmin : (c.hmin:ℝ) ≤ H c.dmin := by
    rw [H_eq_cusp _ hd1R,cusp]
    have h := mul_le_mul_of_nonneg_left (log_bounds c.precision c.dmin hd hd1).1 hdR.le
    linarith
  have hi : (H (c.dmin:ℝ))⁻¹ ≤ (c.hmin:ℝ)⁻¹ := by
    simpa only [one_div] using one_div_le_one_div_of_le hhR hmin
  have hp : 0 ≤ (H (c.dmin:ℝ))⁻¹ := inv_nonneg.mpr (H_pos _ hdR).le
  have hs : ((H (c.dmin:ℝ))⁻¹)^2 ≤ ((c.hmin:ℝ)⁻¹)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hi) (add_nonneg hp (inv_pos.mpr hhR).le)]
  have hthR : 2*(c.K:ℝ)*((c.hmin:ℝ)⁻¹)^2 ≤ 1 := by exact_mod_cast hth
  have hth' := mul_le_mul_of_nonneg_left hs (show 0 ≤ 2*(c.K:ℝ) by linarith)
  have heR : 0 ≤ (c.eTop:ℝ) := by exact_mod_cast he
  have htpos : 0 < c.top := by linarith
  have htinv : c.top⁻¹ ≤ 1 := by
    simpa only [one_div, inv_one] using one_div_le_one_div_of_le (by norm_num : (0:ℚ)<1) htop
  have htlog := (log_bounds c.precision c.top⁻¹ (inv_pos.mpr htpos) htinv).1
  push_cast at htlog
  rw [Real.log_inv,neg_neg] at htlog
  have heLR : (c.eTop:ℝ) ≤ (logLoQ c.precision c.top⁻¹:ℝ)-(c.K:ℝ)*((c.top:ℝ)^2-1) := by
    exact_mod_cast heL
  exact ⟨hKR,hdR,hth'.trans hthR,heR,by unfold energy; linarith⟩

structure Cell where
  D : ℚ
  hlo : ℚ
  hhi : ℚ
  v : ℚ
  deriving Repr

def CellGood (c : Channel) (a : Cell) : Prop :=
  0 ≤ a.v ∧ (a.v = 0 ∨
    (0 < a.D ∧ a.D < 1 ∧ 0 < a.hlo ∧ 0 < a.hhi ∧ a.hhi ≤ 1 ∧
     a.hlo ≤ a.D*(1+logLoQ c.precision a.D) ∧
     a.D*(1+logHiQ c.precision a.D) ≤ a.hhi ∧
     a.v ≤ logLoQ c.precision a.hhi-c.K*((a.hlo⁻¹)^2-1) ∧
     a.v ≤ c.eTop))

instance (c : Channel) (a : Cell) : Decidable (CellGood c a) := by
  unfold CellGood
  infer_instance

def checkCell (c : Channel) (a : Cell) : Bool := decide (CellGood c a)

/-- Generic semantic certification of a cusp-table entry. Its value
may be arbitrarily proposed by an untrusted numerical solver. -/
theorem cell_sound (c : Channel) (a : Cell)
    (hc : checkChannel c = true) (ha : checkCell c a = true)
    (d rho : ℝ) (hd : (c.dmin:ℝ) ≤ d) (hdD : d ≤ (a.D:ℝ))
    (hrho : (H d)⁻¹ ≤ rho) (htop : rho ≤ (c.top:ℝ)) :
    0 ≤ (a.v:ℝ) ∧ (a.v:ℝ) ≤ energy c.K rho := by
  obtain ⟨hK,hm,ht,he,heTop⟩ := channel_sound c hc
  have hb : 0 ≤ energy c.K c.top := he.trans heTop
  have hg : CellGood c a := of_decide_eq_true ha
  have hnon : 0 ≤ (a.v:ℝ) := by exact_mod_cast hg.1
  refine ⟨hnon,?_⟩
  rcases hg.2 with hz | ⟨hD,hD1,hL,hU,hU1,hLL,hUU,hval,hvalTop⟩
  · have hzR : (a.v:ℝ)=0 := by exact_mod_cast hz
    rw [hzR]
    have hr : 1 ≤ rho := (one_le_inv_H d (lt_of_lt_of_le hm hd)).trans hrho
    have h := energy_endpoint_min (c.K:ℝ) 1 c.top rho (by norm_num) hr htop
    have h1 : energy (c.K:ℝ) 1 = 0 := by simp [energy]
    rw [h1,min_eq_left hb] at h
    exact h
  · have hD1R : (a.D:ℝ) ≤ 1 := by exact_mod_cast hD1.le
    have hDR : 0 < (a.D:ℝ) := by exact_mod_cast hD
    have hLR : 0 < (a.hlo:ℝ) := by exact_mod_cast hL
    have hLLR : (a.hlo:ℝ) ≤ (a.D:ℝ)*(1+(logLoQ c.precision a.D:ℝ)) := by
      exact_mod_cast hLL
    have hUUR : (a.D:ℝ)*(1+(logHiQ c.precision a.D:ℝ)) ≤ (a.hhi:ℝ) := by
      exact_mod_cast hUU
    have hh := log_bounds c.precision a.D hD hD1.le
    have hl : (a.hlo:ℝ) ≤ H (a.D:ℝ) := by
      rw [H_eq_cusp _ hD1R,cusp]
      have h := mul_le_mul_of_nonneg_left hh.1 hDR.le
      linarith
    have hu : H (a.D:ℝ) ≤ (a.hhi:ℝ) := by
      rw [H_eq_cusp _ hD1R,cusp]
      have h := mul_le_mul_of_nonneg_left hh.2 hDR.le
      linarith
    have hlog : Real.log (a.hhi:ℝ) ≤ -(logLoQ c.precision a.hhi:ℝ) := by
      linarith [(log_bounds c.precision a.hhi hU hU1).1]
    have htab := lower_table_sound (c.K:ℝ) (a.hlo:ℝ) (H (a.D:ℝ))
      (a.hhi:ℝ) (-(logLoQ c.precision a.hhi:ℝ)) hK hLR hl hu hlog
    have hvR : (a.v:ℝ) ≤ (logLoQ c.precision a.hhi:ℝ)-
        (c.K:ℝ)*(((a.hlo:ℝ)⁻¹)^2-1) := by exact_mod_cast hval
    have hvT : (a.v:ℝ) ≤ (c.eTop:ℝ) := by exact_mod_cast hvalTop
    have hvQ : (a.v:ℝ) ≤ Q c.K c.top a.D :=
      le_min (by linarith) (hvT.trans heTop)
    exact hvQ.trans (profile_sound c.K c.top c.dmin d a.D rho hK hm hd hdD ht hrho htop hb).2

end ReflectiveProfile
end Landau
