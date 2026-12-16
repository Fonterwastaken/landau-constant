import Landau.NormalizedAngle
import Landau.DiskSchwarzPick
import Landau.DomainNormalization
import Landau.EnergySeries

namespace Landau
namespace AnalyticBridge

open Set Metric SpectralAssembly SpectralReduction SpectralTerminal SpectralEnergy

/-- The actual normalized density and local disk lifts. This is a
precise obligation for the universal-cover construction; it does not
assert existence of the structure for arbitrary domains. -/
structure MetricData (U : Set ℂ) where
  rho : ℂ → ℝ
  continuous : ContinuousOn rho U
  zero_mem : (0 : ℂ) ∈ U
  at_zero : rho 0 = 1
  minimum : ∀ w ∈ U, 1 ≤ rho w
  cusp : ∀ w ∈ U, ∀ p ∈ Uᶜ, (H ‖w-p‖)⁻¹ ≤ rho w
  lifts : ∀ a : ℝ, 0 < a → ball (0 : ℂ) a ⊆ U →
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 a) ∧
      MapsTo g (ball 0 a) (ball 0 1) ∧ g 0 = 0 ∧
      (∀ w ∈ ball (0 : ℂ) a, deriv g w ≠ 0) ∧
      (∀ w ∈ ball (0 : ℂ) a,
        rho w = 2*‖deriv g w‖/(1-‖g w‖^2))

theorem unit_ball {U : Set ℂ} (M : MetricData U) : ball (0 : ℂ) 1 ⊆ U := by
  apply DomainNormalization.normalized_unit_ball U M.zero_mem
  intro p hp
  have h := M.cusp 0 M.zero_mem p hp
  simpa [M.at_zero] using h

/-- Transport the entire metric/lift structure under the actual rotation
used by the geometric pair construction. -/
noncomputable def rotate {U : Set ℂ} (M : MetricData U) (v : ℂ) (hv : ‖v‖ = 1) :
    MetricData {w : ℂ | v*w ∈ U} where
  rho w := M.rho (v*w)
  continuous := M.continuous.comp (continuous_const.mul continuous_id).continuousOn
    (fun _ hw => hw)
  zero_mem := by simpa using M.zero_mem
  at_zero := by simpa using M.at_zero
  minimum w hw := M.minimum (v*w) hw
  cusp w hw p hp := by
    have h := M.cusp (v*w) hw (v*p) hp
    rwa [← mul_sub, norm_mul, hv, one_mul] at h
  lifts a ha haU := by
    have hv0 : v ≠ 0 := by intro h; simp [h] at hv
    have horig : ball (0 : ℂ) a ⊆ U := by
      intro w hw
      let z := w/v
      have hz : z ∈ ball (0 : ℂ) a := by
        simpa [z,mem_ball,dist_zero_right,norm_div,hv] using hw
      have h := haU hz
      have he : v*z = w := by dsimp [z]; field_simp [hv0]
      change v*z ∈ U at h
      rwa [he] at h
    obtain ⟨g,hg,hmap,hg0,hnz,hrho⟩ := M.lifts a ha horig
    let G : ℂ → ℂ := fun w => g (v*w)
    have hmem : ∀ w ∈ ball (0 : ℂ) a, v*w ∈ ball (0 : ℂ) a := by
      intro w hw
      simpa [mem_ball,dist_zero_right,norm_mul,hv] using hw
    have hderiv : ∀ w ∈ ball (0 : ℂ) a,
        HasDerivAt G (deriv g (v*w)*v) w := by
      intro w hw
      have hvd : HasDerivAt (fun y : ℂ => v*y) v w := by
        simpa using (hasDerivAt_id w).const_mul v
      exact (hg.differentiableAt (isOpen_ball.mem_nhds (hmem w hw))).hasDerivAt.comp w hvd
    refine ⟨G,fun w hw => (hderiv w hw).differentiableAt.differentiableWithinAt,
      fun w hw => hmap (hmem w hw),by simp [G,hg0],?_,?_⟩
    · intro w hw
      rw [(hderiv w hw).deriv]
      exact mul_ne_zero (hnz _ (hmem w hw)) hv0
    · intro w hw
      rw [(hderiv w hw).deriv, norm_mul, hv, mul_one]
      exact hrho _ (hmem w hw)

/-- A single actual pair model retains the omitted set, metric and
nearest radius, so the analytic and geometric reductions cannot
silently refer to different domains. -/
structure PairModel (z : PairData) where
  U : Set ℂ
  p : ℂ
  metric : MetricData U
  open_domain : IsOpen U
  no_disk : ¬ ∃ y : ℂ, ball y radius ⊆ U
  nearest : (z.a : ℂ) ∈ Uᶜ
  second : p ∈ Uᶜ
  min_radius : ∀ w ∈ Uᶜ, z.a ≤ ‖w‖
  cone : p.re ≤ Real.cos (3/10)*‖p‖
  cone_min : ∀ w ∈ Uᶜ, w.re ≤ Real.cos (3/10)*‖w‖ → ‖p‖ ≤ ‖w‖
  second_radius : z.m+z.d = ‖p‖
  pi_eq : z.pi = Real.pi
  angle_eq : z.h = (Real.pi-|p.arg|)/2
  geometry : z.Geometry
  sharp : z.m ≤ radius+kappa*z.d*(1-z.d/radius)

theorem reduce_normalized {U : Set ℂ} (hU : IsOpen U) (M : MetricData U)
    (hno : ¬ ∃ y : ℂ, ball y radius ⊆ U) :
    ∃ z : PairData, Nonempty (PairModel z) := by
  obtain ⟨V,p,z,hV,hnoV,_hunit,hqa,hp,hmin,hcone,hpmin,hb,hpi,hh,hgeom,hsharp,
    v,hv,hrot⟩ := NormalizedAngle.normalized_pair_data_with_rotation U hU (unit_ball M) hno
  have MV : MetricData V := by
    rw [hrot]
    exact rotate M v hv
  exact ⟨z,⟨⟨V,p,MV,hV,hnoV,hqa,hp,hmin,hcone,hpmin,hb,hpi,hh,hgeom,hsharp⟩⟩⟩

theorem nearest_ball {z : PairData} (M : PairModel z) : ball (0 : ℂ) z.a ⊆ M.U := by
  intro w hw
  by_contra hn
  have h := M.min_radius w hn
  exact (not_lt_of_ge h) (by simpa [mem_ball,dist_zero_right] using hw)

theorem nearest_lift {z : PairData} (M : PairModel z) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 z.a) ∧
      MapsTo g (ball 0 z.a) (ball 0 1) ∧ g 0 = 0 ∧
      ‖deriv g 0‖ = 1/2 ∧
      (∀ w ∈ ball (0 : ℂ) z.a, deriv g w ≠ 0) ∧
      (∀ w ∈ ball (0 : ℂ) z.a,
        M.metric.rho w = 2*‖deriv g w‖/(1-‖g w‖^2)) := by
  have ha : 0 < z.a := by linarith [M.geometry.1]
  obtain ⟨g,hg,hmap,hg0,hnz,hrho⟩ := M.metric.lifts z.a ha (nearest_ball M)
  have hz := hrho 0 (mem_ball_self ha)
  rw [M.metric.at_zero,hg0,norm_zero] at hz
  have hnorm : ‖deriv g 0‖ = 1/2 := by norm_num at hz; linarith
  exact ⟨g,hg,hmap,hg0,hnorm,hnz,hrho⟩

/-- The lower/upper density bounds and inverse energy series are
now derived for the SAME pair model and actual inverse function. -/
theorem density_upper {z : PairData} (M : PairModel z) (w : ℂ)
    (hw : ‖w‖ < z.a) :
    M.metric.rho w ≤ 2*z.a/(z.a^2-‖w‖^2) := by
  obtain ⟨g,hg,hmap,_,_,_,hrho⟩ := nearest_lift M
  have ha : 0 < z.a := by linarith [M.geometry.1]
  have hw' : w ∈ ball (0 : ℂ) z.a := by simpa [mem_ball,dist_zero_right] using hw
  rw [hrho w hw']
  exact DiskSchwarzPick.inverse_density_upper g z.a w ha hw hg hmap

theorem energy_expansion {z : PairData} (M : PairModel z) :
    ∃ g : ℂ → ℂ, g 0 = 0 ∧ ‖deriv g 0‖ = 1/2 ∧
      ∀ w ∈ ball (0 : ℂ) z.a, ∀ K : ℝ,
      energy K (M.metric.rho w) =
        Real.log (2*‖deriv g w‖)+K+
        ∑' n : ℕ, (‖(g w)^(n+1)‖^2 -
          4*K*‖deriv (fun t : ℂ => g t^(n+1)) w‖^2)/((n : ℝ)+1) := by
  obtain ⟨g,hg,hmap,hg0,hnorm,hnz,hrho⟩ := nearest_lift M
  refine ⟨g,hg0,hnorm,?_⟩
  intro w hw K
  rw [hrho w hw]
  have hunit : ‖g w‖ < 1 := by simpa [mem_ball,dist_zero_right] using hmap hw
  exact EnergySeries.inverse_lift_energy g w (deriv g w) K
    (hg.differentiableAt (isOpen_ball.mem_nhds hw)).hasDerivAt hunit (hnz w hw)

/-- The domain construction needed from actual admissible maps.
The hyperbolic covering step must prove this proposition, not assume it
in a release theorem. -/
def MetricConstruction : Prop :=
  ∀ f : ℂ → ℂ, Admissible f → ∀ s : ℝ, 0 < s → s < 1 →
    ∃ c : ℂ, ∃ tau : ℝ, 0 < tau ∧ tau ≤ 2/s ∧
      Nonempty (MetricData (DomainNormalization.normalize (f '' ball (0 : ℂ) s) c tau))

theorem reduce_counterexample (hmetric : MetricConstruction) (f : ℂ → ℂ)
    (hf : Admissible f) (s : ℝ) (hs : 0 < s) (hs1 : s < 1)
    (hno : ¬ ∃ y : ℂ, ball y (s*radius/2) ⊆ f '' ball (0 : ℂ) s) :
    ∃ z : PairData, z.Geometry ∧ Nonempty (PairModel z) := by
  obtain ⟨c,tau,htau,htau',⟨M⟩⟩ := hmetric f hf s hs hs1
  have hU := (DomainNormalization.shrunk_image f hf s hs hs1).1
  have hV := DomainNormalization.normalize_open _ c tau hU
  have hn := DomainNormalization.no_disk_transfer _ c tau s radius htau hs
    (by norm_num [radius]) htau' hno
  obtain ⟨z,⟨P⟩⟩ := reduce_normalized hV M hn
  exact ⟨z,P.geometry,⟨P⟩⟩

end AnalyticBridge
end Landau
