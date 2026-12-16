import Landau.CoherentCover
import Landau.ArchivedAnalyticCaps

namespace Landau.CoverPhase

open Set Metric Filter AnalyticBridge CoherentCover
open scoped Topology
noncomputable section

/-- Precompose the global covering by a unit disk rotation. Its image,
density and spatial omitted witnesses remain unchanged. The local
inverse is rotated in the disk, rather than in the physical plane. -/
def precompose {U : Set ℂ} {M : MetricData U} (G : GlobalData M)
    (v : ℂ) (hv : ‖v‖ = 1) : GlobalData M := by
  have hv0 : v ≠ 0 := by intro h; simp [h] at hv
  let F : ℂ → ℂ := fun z => G.F (v*z)
  have hm (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) : v*z ∈ ball (0:ℂ) 1 := by
    simpa [mem_ball,dist_zero_right,norm_mul,hv] using hz
  have hd (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) :
      HasDerivAt F (deriv G.F (v*z)*v) z := by
    have hvd : HasDerivAt (fun w : ℂ => v*w) v z := by
      simpa only [id_eq,mul_one] using (hasDerivAt_id z).const_mul v
    exact (G.diff.differentiableAt (isOpen_ball.mem_nhds (hm z hz))).hasDerivAt.comp z hvd
  refine ⟨F,fun z hz => (hd z hz).differentiableAt.differentiableWithinAt,
    fun z hz => G.maps (hm z hz),by simp [F,G.zero],?_,?_,?_⟩
  · intro z hz
    rw [(hd z hz).deriv]
    exact mul_ne_zero (G.nonzero _ (hm z hz)) hv0
  · intro z hz
    rw [(hd z hz).deriv,norm_mul,hv,mul_one]
    change M.rho (G.F (v*z))*‖deriv G.F (v*z)‖ = _
    have h := G.density (v*z) (hm z hz)
    rwa [norm_mul,hv,one_mul] at h
  · intro a ha hb
    obtain ⟨g,hg,hmg,hg0,hInv⟩ := G.inverse a ha hb
    let H : ℂ → ℂ := fun w => g w/v
    refine ⟨H,hg.div_const _,?_,by simp [H,hg0],?_⟩
    · intro w hw
      simpa [H,mem_ball,dist_zero_right,norm_div,hv] using hmg hw
    · intro w hw
      change G.F (v*(g w/v)) = w
      rw [show v*(g w/v)=g w by field_simp [hv0]]
      exact hInv hw

theorem precompose_deriv {U : Set ℂ} {M : MetricData U} (G : GlobalData M)
    (v : ℂ) (hv : ‖v‖ = 1) :
    deriv (precompose G v hv).F 0 = deriv G.F 0*v := by
  change deriv (fun z => G.F (v*z)) 0 = _
  have h0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
  have h := (G.diff.differentiableAt (isOpen_ball.mem_nhds h0)).hasDerivAt
  have h' : HasDerivAt G.F (deriv G.F 0) (v*0) := by simpa using h
  simpa only [mul_one,Function.comp_def,id_eq] using
    (h'.comp 0 ((hasDerivAt_id (0:ℂ)).const_mul v)).deriv

theorem normalize {U : Set ℂ} {M : MetricData U} (G : GlobalData M) :
    ∃ H : GlobalData M, deriv H.F 0 = 2 := by
  let v : ℂ := 2/deriv G.F 0
  have hn := norm_deriv_zero G
  have hv : ‖v‖ = 1 := by
    dsimp [v]
    rw [norm_div,hn,show ‖(2:ℂ)‖ = 2 by norm_num]
    norm_num
  have hn0 := G.nonzero 0 (mem_ball_self (by norm_num))
  refine ⟨precompose G v hv,?_⟩
  rw [precompose_deriv]
  dsimp [v]
  field_simp [hn0]

/-- Stationarity and the zero constant logarithm on one and the same
phase-normalized actual covering. -/
theorem logarithm {U : Set ℂ} {M : MetricData U} (G : GlobalData M)
    (hG : deriv G.F 0 = 2) :
    ∃ L : ℂ → ℂ, ArchivedAnalyticCaps.Envelope L ∧ L 0 = 0 ∧
      deriv L 0 = 0 ∧ ∀ z ∈ ball (0:ℂ) 1,
      deriv G.F z = 2*Complex.exp (L z) := by
  have h0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
  let A := fun z => deriv G.F z/2
  have hA : DifferentiableOn ℂ A (ball 0 1) :=
    (G.diff.deriv isOpen_ball).div_const _
  have hAn : ∀ z ∈ ball (0:ℂ) 1, A z ≠ 0 :=
    fun z hz => div_ne_zero (G.nonzero z hz) (by norm_num)
  have hA0 : A 0 = 1 := by simp [A,hG]
  have hcap (z : ℂ) (hz : ‖z‖ < 1) :
      (1-‖z‖^2)*‖deriv G.F z‖ ≤ 2 :=
    derivative_cap G z (by simpa [mem_ball,dist_zero_right] using hz)
  have hder := CoverStationarity.derivative_zero (deriv G.F)
    (deriv (deriv G.F) 0)
    ((G.diff.deriv isOpen_ball).differentiableAt (isOpen_ball.mem_nhds h0)).hasDerivAt
    hG hcap
  have hAd : deriv A 0 = 0 := by
    change deriv (fun z => deriv G.F z/2) 0 = _
    rw [(((G.diff.deriv isOpen_ball).differentiableAt
      (isOpen_ball.mem_nhds h0)).hasDerivAt.div_const 2).deriv,hder,zero_div]
  obtain ⟨L,hL,hE,hLd⟩ := HolomorphicLog.exists_disk_log A hA hAn
  let T : ℂ → ℂ := fun z => L z-L 0
  have hT0 : T 0 = 0 := sub_self _
  have hTe (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) : Complex.exp (T z) = A z := by
    change Complex.exp (L z-L 0) = A z
    rw [Complex.exp_sub,hE z hz,hE 0 h0,hA0,div_one]
  have hTd : deriv T 0 = 0 := by
    change deriv (fun z => L z-L 0) 0 = 0
    rw [((hLd 0 h0).sub_const (L 0)).deriv,hAd,zero_div]
  refine ⟨T,⟨hL.sub_const _,by simp [hT0],?_⟩,hT0,hTd,?_⟩
  · intro z hz
    have hz1 : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
    have hp := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hz1)
    have h := derivative_cap G z hz
    have hh := congrArg norm (hTe z hz)
    rw [Complex.norm_exp] at hh
    change Real.exp (T z).re = ‖deriv G.F z/2‖ at hh
    rw [norm_div,show ‖(2:ℂ)‖ = 2 by norm_num] at hh
    have hb : Real.exp (T z).re ≤ (1-‖z‖^2)⁻¹ := by
      rw [hh,←one_div]
      apply (div_le_div_iff₀ (by norm_num) hp).2
      nlinarith only [h]
    have hl := Real.log_le_log (Real.exp_pos _) hb
    rwa [Real.log_exp,Real.log_inv] at hl
  · intro z hz
    rw [hTe z hz]
    change deriv G.F z = 2*(deriv G.F z/2)
    ring

end
end Landau.CoverPhase
