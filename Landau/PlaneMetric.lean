import Landau.PlaneDiskCover

namespace Landau
namespace PlaneMetric

open Set Metric Filter TopologicalSpace
open scoped Manifold ContDiff Topology
open CoverUniformization PlaneDiskCover
noncomputable section

/-- Extend a map on an open subset by an arbitrary value. All
differentiability assertions are inside the open subset. -/
def extendOpen (V : Opens ℂ) (f : V → ℂ) (w : ℂ) : ℂ :=
  by classical exact if hw : w ∈ (V:Set ℂ) then f ⟨w,hw⟩ else 0

theorem extendOpen_eq (V : Opens ℂ) (f : V → ℂ) (w : V) :
    extendOpen V f w = f w := by
  classical
  exact dite_eq_left w.property

theorem extendOpen_diff (V : Opens ℂ) (f : V → ℂ) (w : V)
    (hf : ContMDiffAt mℂ mℂ 1 f w) :
    DifferentiableAt ℂ (extendOpen V f) w := by
  apply (mdifferentiableAt_iff_differentiableAt).mp
  apply ContMDiffAt.mdifferentiableAt _ (by norm_num : (1:ℕ∞ω) ≠ 0)
  apply (contMDiffAt_subtype_iff (U := V)).mp
  have he : (fun x : V => extendOpen V f x) = f := funext (extendOpen_eq V f)
  rw [he]
  exact hf

/-- A local complex diffeomorphism of open plane sets has a
nonvanishing complex derivative, proved with its genuine local
inverse and the ordinary chain rule. -/
theorem derivative_nonzero (V W : Opens ℂ) (Q : V → W)
    (hQ : IsLocalDiffeomorph mℂ mℂ 1 Q) (z : V) :
    deriv (extendOpen V (fun w => (Q w:ℂ))) z ≠ 0 := by
  let F := extendOpen V (fun w => (Q w:ℂ))
  let L := (hQ z).localInverse
  let G := extendOpen W (fun w => (L w:ℂ))
  have hF : DifferentiableAt ℂ F (z:ℂ) :=
    extendOpen_diff V _ z ((contMDiff_subtype_val (U := W) (n := 1) (Q z)).comp z (hQ z).contMDiffAt)
  have hG : DifferentiableAt ℂ G (Q z:ℂ) :=
    extendOpen_diff W _ (Q z) ((contMDiff_subtype_val (U := V) (n := 1) (L (Q z))).comp
      (Q z) (hQ z).contMDiffAt_localInverse)
  have hFz : F z = (Q z:ℂ) := extendOpen_eq V _ z
  have hG' : DifferentiableAt ℂ G (F z) := hFz ▸ hG
  have hmem : (Subtype.val : V → ℂ) '' L.target ∈ 𝓝 (z:ℂ) := by
    apply IsOpen.mem_nhds (V.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ L.open_target)
    exact ⟨z,(hQ z).localInverse_mem_target,rfl⟩
  have he : G ∘ F =ᶠ[𝓝 (z:ℂ)] id := by
    filter_upwards [hmem] with w hw
    obtain ⟨v,hv,rfl⟩ := hw
    change G (F v) = (v:ℂ)
    dsimp only [F,G]
    rw [extendOpen_eq V (fun x => (Q x:ℂ)) v]
    rw [extendOpen_eq W (fun x => (L x:ℂ)) (Q v)]
    exact congrArg Subtype.val ((hQ z).localInverse_left_inv hv)
  have hchain := hG'.hasDerivAt.comp (z:ℂ) hF.hasDerivAt
  have hh := hchain.deriv.symm.trans he.deriv_eq
  intro hn
  change deriv F z = 0 at hn
  rw [hn,mul_zero,deriv_id] at hh
  exact zero_ne_one hh

/-- The actual existence theorem for every required pointed disk
cover. No metric, cusp inequality or energy bound is assumed. -/
theorem familyConstruction : CoverNormalization.FamilyConstruction := by
  intro U hU hconn hb
  let W : Opens ℂ := ⟨U,hU⟩
  classical
  have hpoint : ∀ c : U, Nonempty (CoverDensity.PointedCover U c.val) := by
    intro c
    obtain ⟨Q,hcov,hQ,h0⟩ := plane_cover W hconn hb (show W from c)
    let F := extendOpen disk (fun z => (Q z:ℂ))
    have hF : DifferentiableOn ℂ F (ball 0 1) := by
      intro z hz
      let v : disk := ⟨z,hz⟩
      exact (extendOpen_diff disk (fun x => (Q x:ℂ)) v
        ((contMDiff_subtype_val (U := W) (n := 1) (Q v)).comp
          v (hQ v).contMDiffAt)).differentiableWithinAt
    have hm : MapsTo F (ball 0 1) U := by
      intro z hz
      rw [show F z = (Q ⟨z,hz⟩:ℂ) from extendOpen_eq disk (fun x => (Q x:ℂ)) ⟨z,hz⟩]
      exact (Q ⟨z,hz⟩).property
    have hz0 : F 0 = (c:ℂ) := by
      rw [show F 0 = (Q ⟨0,mem_ball_self (by norm_num)⟩:ℂ) from extendOpen_eq disk (fun x => (Q x:ℂ)) ⟨0,mem_ball_self (by norm_num)⟩]
      exact congrArg Subtype.val h0
    have hn : ∀ z ∈ ball (0:ℂ) 1, deriv F z ≠ 0 :=
      fun z hz => derivative_nonzero disk W Q hQ ⟨z,hz⟩
    refine ⟨CoverLifting.pointedCover U F c hF hm hz0 hn ?_⟩
    have he : (fun z : ball (0:ℂ) 1 => (⟨F z,hm z.property⟩ : U)) = Q :=
      funext (fun z => Subtype.ext (extendOpen_eq disk (fun x => (Q x:ℂ)) z))
    rw [he]
    exact hcov
  exact ⟨fun c => Classical.choice (hpoint c)⟩

/-- Complete metric construction used in the actual Landau
counterexample reduction. All topology assumptions are discharged. -/
theorem metricConstruction : AnalyticBridge.MetricConstruction :=
  CoverNormalization.metricConstruction familyConstruction

end
end PlaneMetric
end Landau
