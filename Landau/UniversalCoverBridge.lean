import Landau.CoverUniformization
import TauCeti.Geometry.Manifold.Instances.UniversalCover
import TauCeti.Topology.SeparatedMap
import Rado.Topology.PoincareVolterra
import Rado.Surface.Charts

namespace Landau
namespace UniversalCoverBridge

open scoped Manifold ContDiff
open Set
open TauCeti CoverUniformization

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
variable [IsManifold mℂ 1 X] [LocallyPathConnectedSpace X]
variable [SemilocallySimplyConnectedSpace X] [PathConnectedSpace X]
variable [T2Space X] [SecondCountableTopology X]

omit [ChartedSpace ℂ X] [IsManifold mℂ 1 X] [LocallyPathConnectedSpace X] [SemilocallySimplyConnectedSpace X] [T2Space X] [SecondCountableTopology X] in
theorem proj_surjective (x₀ : X) :
    Function.Surjective (UniversalCover.proj : UniversalCover x₀ → X) := by
  apply Set.range_eq_univ.mp
  rw [UniversalCover.range_proj]
  ext y
  simp only [mem_pathComponent_iff, mem_univ, iff_true]
  exact PathConnectedSpace.joined x₀ y

/-- Compose two actual external Lean developments: the universal
cover with its pulled-back manifold structure and uniformization.
The covering space is Hausdorff by separatedness and second countable
by Poincare-Volterra, not by an additional hypothesis. -/
theorem hyperbolic_cover (x₀ : X)
    (hX : ¬ CompactSpace X)
    (F : X → ℂ) (hF : MDifferentiable mℂ mℂ F)
    (hb : Bornology.IsBounded (range F))
    (hnon : ∃ x y : X, F x ≠ F y) :
    Nonempty (UniversalCover x₀ ≃ₘ⟮mℂ,mℂ⟯ UpperHalfPlane) := by
  let P : UniversalCover x₀ → X := UniversalCover.proj
  have hp : Function.Surjective P := proj_surjective x₀
  have hcov : IsCoveringMap P := UniversalCover.isCoveringMap x₀
  let : T2Space (UniversalCover x₀) := hcov.t2Space
  let : LocallyCompactSpace (UniversalCover x₀) := Rado.locallyCompactSpace
  let : LocallyConnectedSpace (UniversalCover x₀) := Rado.locallyConnectedSpace
  have hloc := hcov.isLocalHomeomorph
  let : SecondCountableTopology (UniversalCover x₀) := by
    apply Rado.poincare_volterra (fun z => Rado.locally_secondCountable z) hcov.continuous
    intro z
    let L := hloc.localInverseAt z
    have hz : z ∈ L.target := hloc.self_mem_localInverseAt_target
    refine ⟨L.target,L.open_target.mem_nhds hz,?_⟩
    intro w hw he
    apply L.symm.injOn hw hz
    simpa [L,hloc.localInverseAt_symm] using he
  have hP : ContMDiff mℂ mℂ 1 P := UniversalCover.contMDiff_proj x₀
  have hnc : ¬ CompactSpace (UniversalCover x₀) := by
    intro hc
    let : CompactSpace (UniversalCover x₀) := hc
    exact hX (Function.Surjective.compactSpace hP.continuous hp)
  let G : UniversalCover x₀ → ℂ := F ∘ P
  have hG : MDifferentiable mℂ mℂ G := hF.comp (hP.mdifferentiable (by norm_num))
  have hbG : Bornology.IsBounded (range G) := hb.subset (by
    rintro u ⟨w,rfl⟩
    exact ⟨P w,rfl⟩)
  have hnG : ∃ u v : UniversalCover x₀, G u ≠ G v := by
    obtain ⟨u,v,huv⟩ := hnon
    obtain ⟨w,rfl⟩ := hp u
    obtain ⟨w',rfl⟩ := hp v
    exact ⟨w,w',huv⟩
  exact hyperbolic_uniformization hnc G hG hbG hnG

end UniversalCoverBridge
end Landau
