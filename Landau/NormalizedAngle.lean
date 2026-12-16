import Landau.OmittedGeometry
import Landau.SpectralAssembly

namespace Landau
namespace NormalizedAngle

open Set SpectralReduction SpectralAssembly OmittedGeometry

/-- Rotation by a unit complex number preserves Euclidean distances. -/
theorem rotation_dist (v x y : ℂ) (hv : ‖v‖ = 1) :
    dist (v*x) (v*y) = dist x y := by
  rw [dist_eq_norm, dist_eq_norm, ← mul_sub, norm_mul, hv, one_mul]

/-- Rotate a domain by taking its preimage under multiplication by v.
The no-disk property survives the rotation. -/
theorem rotate_no_disk (U : Set ℂ) (R : ℝ) (v : ℂ)
    (hv : ‖v‖ = 1)
    (hno : ¬ ∃ y : ℂ, Metric.ball y R ⊆ U) :
    ¬ ∃ y : ℂ, Metric.ball y R ⊆ {z : ℂ | v*z ∈ U} := by
  rintro ⟨y,hy⟩
  apply hno
  have hv0 : v ≠ 0 := by
    intro h
    simp [h] at hv
  refine ⟨v*y,?_⟩
  intro z hz
  let w := z/v
  have he : v*w = z := by
    dsimp [w]
    field_simp [hv0]
  have hw : w ∈ Metric.ball y R := by
    apply Metric.mem_ball.mpr
    rw [← rotation_dist v w y hv, he]
    exact Metric.mem_ball.mp hz
  have hh : v*w ∈ U := hy hw
  rwa [he] at hh

/-- The angular separation condition is a consequence of the actual
outside-cone inequality, not a premise on an abstract h variable. -/
theorem angle_gap (p : ℂ) (hp : p ≠ 0)
    (hc : p.re ≤ Real.cos (3/10)*‖p‖) :
    3/10 ≤ |p.arg| ∧ |p.arg| ≤ Real.pi := by
  have hnorm : 0 < ‖p‖ := norm_pos_iff.mpr hp
  have hcos : Real.cos (|p.arg|) ≤ Real.cos (3/10) := by
    rw [Real.cos_abs, Complex.cos_arg hp]
    exact (div_le_iff₀ hnorm).2 hc
  have hpi := Complex.abs_arg_le_pi p
  refine ⟨?_,hpi⟩
  by_contra! h
  have hlt : Real.cos (3/10) < Real.cos (|p.arg|) :=
    Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg _)
      (by linarith [Real.pi_gt_three]) h
  linarith

/-- Normalized open domains with no radius-R disk and all omitted
points of modulus at least 1 generate the exact archived pair data.
This eliminates the need to assume the numerical angular/radial root
bounds in the top-level analytic reduction. -/
theorem normalized_pair_data_with_rotation (U : Set ℂ)
    (hU : IsOpen U) (hunit : Metric.ball (0 : ℂ) 1 ⊆ U)
    (hno : ¬ ∃ y : ℂ, Metric.ball y radius ⊆ U) :
    ∃ V : Set ℂ, ∃ p : ℂ, ∃ z : PairData,
      IsOpen V ∧
      (¬ ∃ y : ℂ, Metric.ball y radius ⊆ V) ∧
      Metric.ball (0 : ℂ) 1 ⊆ V ∧
      (z.a : ℂ) ∈ Vᶜ ∧ p ∈ Vᶜ ∧
      (∀ w ∈ Vᶜ, z.a ≤ ‖w‖) ∧
      p.re ≤ Real.cos (3/10)*‖p‖ ∧
      (∀ w ∈ Vᶜ, w.re ≤ Real.cos (3/10)*‖w‖ → ‖p‖ ≤ ‖w‖) ∧
      z.m+z.d = ‖p‖ ∧ z.pi = Real.pi ∧
      z.h = (Real.pi-|p.arg|)/2 ∧ z.Geometry ∧
      z.m ≤ radius+kappa*z.d*(1-z.d/radius) ∧
      (∃ v : ℂ, ‖v‖ = 1 ∧ V = {w : ℂ | v*w ∈ U}) := by
  obtain ⟨u,hu,hur⟩ := witness_of_no_disk U radius hno 0
  obtain ⟨q,hq,hqmin⟩ := exists_nearest Uᶜ hU.isClosed_compl ⟨u,hu⟩
  let a := ‖q‖
  have ha : 1 ≤ a := by
    by_contra! h
    exact hq (hunit (Metric.mem_ball.mpr (by simpa [dist_zero_right,a] using h)))
  have haR : a ≤ radius := by
    have hh := hqmin u hu
    have huR : ‖u‖ < radius := by simpa [dist_zero_right] using hur
    dsimp [a]
    linarith
  have ha0 : 0 < a := by linarith
  let v : ℂ := q/(a : ℂ)
  have hv : ‖v‖ = 1 := by
    dsimp [v]
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg ha0.le]
    exact div_self (ne_of_gt ha0)
  have hva : v*(a : ℂ) = q := by
    dsimp [v]
    have hne : (a : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt ha0)
    field_simp [hne]
  let V : Set ℂ := {w : ℂ | v*w ∈ U}
  have hV : IsOpen V := hU.preimage (continuous_const.mul continuous_id)
  have hVno := rotate_no_disk U radius v hv hno
  have hVunit : Metric.ball (0 : ℂ) 1 ⊆ V := by
    intro w hw
    change v*w ∈ U
    apply hunit
    rw [Metric.mem_ball, dist_zero_right, norm_mul, hv, one_mul]
    simpa [Metric.mem_ball,dist_zero_right] using hw
  have hVa : (a : ℂ) ∈ Vᶜ := by
    change v*(a : ℂ) ∉ U
    rwa [hva]
  have hVmin : ∀ w ∈ Vᶜ, a ≤ ‖w‖ := by
    intro w hw
    have h := hqmin (v*w) hw
    rw [norm_mul, hv, one_mul] at h
    exact h
  let c := Real.cos (3/10)
  have hc : (191/200 : ℝ) ≤ c := by
    unfold c
    nlinarith [Real.one_sub_sq_div_two_le_cos (x := (3/10 : ℝ))]
  have hc0 : 0 < c := by linarith
  have hc1 : c ≤ 1 := Real.cos_le_one _
  have hR : 0 < radius := by norm_num [radius]
  obtain ⟨p,hp,hpc,hpmin⟩ :=
    exists_outside_nearest V radius a c hV hR ha0 haR hc0 hc1 hVmin hVno
  let m := (a+‖p‖)/2
  let d := (‖p‖-a)/2
  have hpa := hVmin p hp
  have hp0 : p ≠ 0 := by
    intro he
    rw [he, norm_zero] at hpa
    linarith
  have hd : 0 ≤ d := by dsimp [d]; linarith
  have ham : a = m-d := by dsimp [m,d]; ring
  let P : ℝ → ℝ → Prop := fun b u => ∃ w ∈ Vᶜ, b = ‖w‖ ∧ u = cosine w
  have hprobe : ∀ t : ℝ, 0 ≤ t →
      ∃ b u : ℝ, P b u ∧ OppositeProbe.Witness radius a t b u := by
    intro t ht
    obtain ⟨w,hw,hpolar⟩ := polar_witness V radius a hR ha0 hVmin hVno t ht
    exact ⟨‖w‖,cosine w,⟨w,hw,rfl,rfl⟩,hpolar⟩
  have houtside : ∀ t b u : ℝ, P b u →
      OppositeProbe.Witness radius a t b u → u < c → m+d ≤ b := by
    intro t b u hP _hw huc
    obtain ⟨w,hw,rfl,rfl⟩ := hP
    have hw0 := lt_of_lt_of_le ha0 (hVmin w hw)
    have hwcone : w.re ≤ c*‖w‖ := le_of_lt ((div_lt_iff₀ hw0).mp huc)
    have hh := hpmin w hw hwcone
    dsimp [m,d]
    linarith
  have hlin := OppositeProbe.linear_pair a m d c P ha haR ham hd hc hc1 hprobe houtside
  have hsharp := OppositeProbe.sharp_pair a m d c P ha haR ham hd hc hc1 hprobe houtside
  obtain ⟨hang,hang'⟩ := angle_gap p hp0 hpc
  let h := (Real.pi-|p.arg|)/2
  have hh : 0 ≤ h := by dsimp [h]; linarith
  have hh' : h ≤ Real.pi/2-3/20 := by dsimp [h]; linarith
  let z : PairData := ⟨a,m,d,h,Real.pi⟩
  have hpi : Real.pi ≤ 22/7 := by
    first | exact Real.pi_lt_22_div_7.le | linarith [Real.pi_lt_d4]
  have hz : z.Geometry := ⟨ha,haR,ham,hd,hlin,Real.pi_pos,hpi,hh,hh'⟩
  exact ⟨V,p,z,hV,hVno,hVunit,hVa,hp,hVmin,hpc,hpmin,by dsimp [z,m,d];ring,
    rfl,rfl,hz,hsharp,⟨v,hv,rfl⟩⟩

/-- The earlier geometry-only result, retaining the original interface. -/
theorem normalized_pair_data (U : Set ℂ)
    (hU : IsOpen U) (hunit : Metric.ball (0 : ℂ) 1 ⊆ U)
    (hno : ¬ ∃ y : ℂ, Metric.ball y radius ⊆ U) :
    ∃ V : Set ℂ, ∃ p : ℂ, ∃ z : PairData,
      IsOpen V ∧
      (¬ ∃ y : ℂ, Metric.ball y radius ⊆ V) ∧
      Metric.ball (0 : ℂ) 1 ⊆ V ∧
      (z.a : ℂ) ∈ Vᶜ ∧ p ∈ Vᶜ ∧
      (∀ w ∈ Vᶜ, z.a ≤ ‖w‖) ∧
      p.re ≤ Real.cos (3/10)*‖p‖ ∧
      (∀ w ∈ Vᶜ, w.re ≤ Real.cos (3/10)*‖w‖ → ‖p‖ ≤ ‖w‖) ∧
      z.m+z.d = ‖p‖ ∧ z.pi = Real.pi ∧
      z.h = (Real.pi-|p.arg|)/2 ∧ z.Geometry ∧
      z.m ≤ radius+kappa*z.d*(1-z.d/radius) := by
  obtain ⟨V,p,z,hV,hnoV,hunitV,ha,hp,hmin,hcone,hpmin,hb,hpi,hh,hgeom,hsharp,_⟩ :=
    normalized_pair_data_with_rotation U hU hunit hno
  exact ⟨V,p,z,hV,hnoV,hunitV,ha,hp,hmin,hcone,hpmin,hb,hpi,hh,hgeom,hsharp⟩

end NormalizedAngle
end Landau
