import Landau.Bridge
import Landau.SpectralTerminal

namespace Landau
namespace DomainNormalization

open Set Metric Filter SpectralTerminal
open scoped Topology

/-- The shrunk image of an admissible map is a bounded open connected
plane domain. Nonconstancy follows from the actual normalization at zero. -/
theorem shrunk_image (f : ℂ → ℂ) (hf : Admissible f) (s : ℝ)
    (hs : 0 < s) (hs1 : s < 1) :
    IsOpen (f '' ball (0 : ℂ) s) ∧ IsConnected (f '' ball (0 : ℂ) s) ∧
      Bornology.IsBounded (f '' ball (0 : ℂ) s) := by
  have ha := admissible_analyticOn_closedBall hf hs1
  have hb : AnalyticOnNhd ℂ f (ball 0 s) := ha.mono ball_subset_closedBall
  have hpre := (convex_ball (0 : ℂ) s).isPreconnected
  have hopen : IsOpen (f '' ball 0 s) := by
    rcases hb.is_constant_or_isOpen hpre with h | h
    · obtain ⟨w, hw⟩ := h
      have he : f =ᶠ[nhds (0 : ℂ)] (fun _ : ℂ => w) := by
        filter_upwards [ball_mem_nhds (0 : ℂ) hs] with z hz
        exact hw z hz
      have hd := he.deriv_eq
      simp [hf.2] at hd
    · exact h _ (fun _ hx => hx) isOpen_ball
  have hconn : IsConnected (ball (0 : ℂ) s) :=
    ⟨⟨0,mem_ball_self hs⟩,hpre⟩
  have hbdd := ((isCompact_closedBall (0 : ℂ) s).image_of_continuousOn ha.continuousOn).isBounded
  exact ⟨hopen,hconn.image f hb.continuousOn,hbdd.subset (Set.image_mono ball_subset_closedBall)⟩

/-- The strict cusp inequality, needed to conclude that no omitted
point of a minimum-density normalized domain lies in the unit disk. -/
theorem H_lt_one (d : ℝ) (hd : 0 < d) (hd1 : d < 1) : H d < 1 := by
  have hneq : d⁻¹ ≠ 1 := by
    intro he
    have hh := congrArg (fun t : ℝ => d*t) he
    change d*d⁻¹ = d*1 at hh
    rw [mul_inv_cancel₀ (ne_of_gt hd),mul_one] at hh
    linarith
  have h := Real.log_lt_sub_one_of_pos (inv_pos.mpr hd) hneq
  rw [Real.log_inv] at h
  have hm := mul_lt_mul_of_pos_left h hd
  rw [mul_sub,mul_inv_cancel₀ (ne_of_gt hd)] at hm
  have hH : H d = cusp d := by simp [H,hd1]
  rw [hH]
  unfold cusp
  nlinarith

/-- Once the comparison metric has been established, normalization
rho(0)=1 forces the entire unit disk into the domain. -/
theorem normalized_unit_ball (U : Set ℂ) (h0 : (0 : ℂ) ∈ U)
    (hcusp : ∀ p ∈ Uᶜ, (H ‖p‖)⁻¹ ≤ 1) :
    ball (0 : ℂ) 1 ⊆ U := by
  intro p hp
  by_contra hpn
  have hp0 : p ≠ 0 := by
    intro h
    rw [h] at hpn
    exact hpn h0
  have hn := norm_pos_iff.mpr hp0
  have hn1 : ‖p‖ < 1 := by simpa [mem_ball,dist_zero_right] using hp
  have hH := H_lt_one ‖p‖ hn hn1
  have hpos := H_pos ‖p‖ hn
  have h := hcusp p hpn
  have hprod := mul_le_mul_of_nonneg_right h hpos.le
  rw [inv_mul_cancel₀ (ne_of_gt hpos),one_mul] at hprod
  linarith

/-- The normalized domain obtained by translating the minimum to zero
and multiplying lengths by the positive density minimum tau. -/
def normalize (U : Set ℂ) (c : ℂ) (tau : ℝ) : Set ℂ :=
  {z : ℂ | c + z/(tau : ℂ) ∈ U}

/-- The exact scaling transfer used in the original problem; the
inequality tau <= 2/s comes from Schwarz--Pick for the lifted f(sz). -/
theorem disk_transfer (U : Set ℂ) (c : ℂ) (tau s R : ℝ)
    (htau : 0 < tau) (hs : 0 < s) (hR : 0 < R) (hmin : tau ≤ 2/s)
    (hbig : ∃ y : ℂ, ball y R ⊆ normalize U c tau) :
    ∃ y : ℂ, ball y (s*R/2) ⊆ U := by
  obtain ⟨y,hy⟩ := hbig
  refine ⟨c+y/(tau : ℂ),?_⟩
  intro w hw
  have htc : (tau : ℂ) ≠ 0 := by exact_mod_cast htau.ne'
  let z := (tau : ℂ)*(w-c)
  have he : c+z/(tau : ℂ) = w := by
    dsimp [z]
    field_simp [htc]
    ring
  have hz : z ∈ ball y R := by
    have hdelta : z-y = (tau : ℂ)*(w-(c+y/(tau : ℂ))) := by
      dsimp [z]
      field_simp [htc]
      ring
    rw [mem_ball,dist_eq_norm,hdelta,norm_mul,Complex.norm_real,Real.norm_eq_abs,
      abs_of_nonneg htau.le,← dist_eq_norm]
    have hh := mul_lt_mul_of_pos_left (mem_ball.mp hw) htau
    have hts := (le_div_iff₀ hs).mp hmin
    have hbound := mul_le_mul_of_nonneg_right hts hR.le
    nlinarith
  have hu : c+z/(tau : ℂ) ∈ U := hy hz
  rwa [he] at hu

/-- A normalized counterexample is indeed a counterexample to the
radius-R disk property, by the contrapositive of the exact scaling. -/
theorem no_disk_transfer (U : Set ℂ) (c : ℂ) (tau s R : ℝ)
    (htau : 0 < tau) (hs : 0 < s) (hR : 0 < R) (hmin : tau ≤ 2/s)
    (hno : ¬ ∃ y : ℂ, ball y (s*R/2) ⊆ U) :
    ¬ ∃ y : ℂ, ball y R ⊆ normalize U c tau :=
  fun h => hno (disk_transfer U c tau s R htau hs hR hmin h)

theorem normalize_open (U : Set ℂ) (c : ℂ) (tau : ℝ)
    (hU : IsOpen U) : IsOpen (normalize U c tau) := by
  apply hU.preimage
  fun_prop

end DomainNormalization
end Landau
