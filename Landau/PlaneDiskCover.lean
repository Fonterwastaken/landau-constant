import Landau.UniversalCoverBridge
import Landau.CoverNormalization
import Landau.CoverLifting
import Mathlib.Geometry.Manifold.LocalDiffeomorph
import Mathlib.Geometry.Manifold.ContMDiff.Atlas

namespace Landau
namespace PlaneDiskCover

open Set Metric Filter TopologicalSpace
open scoped Manifold ContDiff Topology ComplexConjugate
open TauCeti CoverUniformization
noncomputable section

def disk : Opens ℂ := ⟨ball 0 1,isOpen_ball⟩

def phi (h : UpperHalfPlane) (z : ℂ) : ℂ :=
  ((h:ℂ)-z*conj (h:ℂ))/(1-z)

def psi (h : UpperHalfPlane) (v : ℂ) : ℂ :=
  (v-(h:ℂ))/(v-conj (h:ℂ))

theorem den_phi (z : ℂ) (hz : ‖z‖ < 1) : 1-z ≠ 0 := by
  intro he
  have hh : z = 1 := (sub_eq_zero.mp he).symm
  simp [hh] at hz

theorem den_psi (h : UpperHalfPlane) (v : ℂ) (hv : 0 < v.im) :
    v-conj (h:ℂ) ≠ 0 := by
  intro he
  have hh := congrArg Complex.im (sub_eq_zero.mp he)
  simp at hh
  linarith [h.im_pos]

theorem center_diff (h : UpperHalfPlane) : (h:ℂ)-conj (h:ℂ) ≠ 0 := by
  intro he
  have hh := congrArg Complex.im (sub_eq_zero.mp he)
  simp at hh
  linarith [h.im_pos]

theorem phi_im (h : UpperHalfPlane) (z : ℂ) (hz : ‖z‖ < 1) :
    0 < (phi h z).im := by
  have hp := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hz)
  have he : (phi h z).im =
      (h:ℂ).im*(1-‖z‖^2)/Complex.normSq (1-z) := by
    unfold phi
    rw [Complex.div_im,← Complex.normSq_eq_norm_sq]
    simp only [Complex.normSq_apply,Complex.sub_re,Complex.sub_im,Complex.mul_re,
      Complex.mul_im,Complex.conj_re,Complex.conj_im,Complex.one_re,Complex.one_im]
    ring
  rw [he]
  exact div_pos (mul_pos h.im_pos hp) (Complex.normSq_pos.mpr (den_phi z hz))

theorem psi_norm (h v : UpperHalfPlane) : ‖psi h v‖ < 1 := by
  have he : ‖(v:ℂ)-conj (h:ℂ)‖^2-‖(v:ℂ)-(h:ℂ)‖^2 =
      4*(v:ℂ).im*(h:ℂ).im := by
    rw [← Complex.normSq_eq_norm_sq,← Complex.normSq_eq_norm_sq]
    simp only [Complex.normSq_apply,Complex.sub_re,Complex.sub_im,
      Complex.conj_re,Complex.conj_im]
    ring
  have hp : 0 < ‖(v:ℂ)-conj (h:ℂ)‖ := norm_pos_iff.mpr (den_psi h v v.im_pos)
  rw [psi,norm_div]
  apply (div_lt_one hp).2
  by_contra! hbad
  have hh := mul_nonneg (sub_nonneg.mpr hbad)
    (add_nonneg (norm_nonneg ((v:ℂ)-(h:ℂ))) (norm_nonneg ((v:ℂ)-conj (h:ℂ))))
  have hpos : 0 < 4*(v:ℂ).im*(h:ℂ).im := mul_pos (mul_pos (by norm_num) v.im_pos) h.im_pos
  nlinarith only [he,hh,hpos]

theorem psi_phi (h : UpperHalfPlane) (z : ℂ) (hz : ‖z‖ < 1) :
    psi h (phi h z) = z := by
  have hn := den_phi z hz
  have hd := den_psi h (phi h z) (phi_im h z hz)
  unfold psi
  apply (div_eq_iff hd).2
  unfold phi
  field_simp [hn]
  ring

theorem phi_psi (h v : UpperHalfPlane) :
    phi h (psi h v) = v := by
  have hn := den_psi h v v.im_pos
  have hd := den_phi _ (psi_norm h v)
  unfold phi
  apply (div_eq_iff hd).2
  unfold psi
  field_simp [hn]
  ring

theorem phi_zero (h : UpperHalfPlane) : phi h 0 = (h:ℂ) := by simp [phi]

theorem phi_diff (h : UpperHalfPlane) (z : ℂ) (hz : ‖z‖ < 1) :
    DifferentiableAt ℂ (phi h) z := by
  unfold phi
  exact ((differentiableAt_const (c := (h:ℂ))).sub (differentiableAt_id.mul_const _)).div
    ((differentiableAt_const (c := (1:ℂ))).sub differentiableAt_id) (den_phi z hz)

theorem psi_diff (h : UpperHalfPlane) (v : ℂ) (hv : 0 < v.im) :
    DifferentiableAt ℂ (psi h) v := by
  unfold psi
  exact (differentiableAt_id.sub_const _).div (differentiableAt_id.sub_const _) (den_psi h v hv)

/-- A biholomorphism centered at the actual lifted basepoint. -/
def cayley (h : UpperHalfPlane) : disk ≃ₘ⟮mℂ,mℂ⟯ UpperHalfPlane where
  toFun z := ⟨phi h z,phi_im h z (by simpa [disk,mem_ball,dist_zero_right] using z.property)⟩
  invFun v := ⟨psi h v,by simpa [disk,mem_ball,dist_zero_right] using psi_norm h v⟩
  left_inv z := Subtype.ext (psi_phi h z (by simpa [disk,mem_ball,dist_zero_right] using z.property))
  right_inv v := UpperHalfPlane.coe_injective (phi_psi h v)
  contMDiff_toFun := by
    intro z
    have hz : ‖(z:ℂ)‖ < 1 := by simpa [disk,mem_ball,dist_zero_right] using z.property
    have hd : AnalyticAt ℂ (phi h) (z:ℂ) := by
      apply DifferentiableOn.analyticAt (s := ball (0:ℂ) 1) _ (isOpen_ball.mem_nhds z.property)
      intro w hw
      exact (phi_diff h w (by simpa [mem_ball,dist_zero_right] using hw)).differentiableWithinAt
    have hc := (UpperHalfPlane.contMDiffAt_ofComplex (n := ∞) (phi_im h z hz)).comp z
      (hd.contDiffAt.contMDiffAt.comp z ((contMDiff_subtype_val (U := disk) (n := ∞)) z))
    have he : (fun x : disk => UpperHalfPlane.ofComplex (phi h (x:ℂ))) =
        (fun x : disk => (⟨phi h x,phi_im h x
          (by simpa [disk,mem_ball,dist_zero_right] using x.property)⟩ : UpperHalfPlane)) := by
      funext x
      have hx : ‖(x:ℂ)‖ < 1 := by simpa [disk,mem_ball,dist_zero_right] using x.property
      exact UpperHalfPlane.ofComplex_apply_of_im_pos (phi_im h x hx)
    change ContMDiffAt mℂ mℂ ∞ (fun x : disk => UpperHalfPlane.ofComplex (phi h (x:ℂ))) z at hc
    rw [he] at hc
    exact hc
  contMDiff_invFun := by
    apply (ContMDiff.subtypeVal_comp_iff disk _).mp
    intro v
    have hd : AnalyticAt ℂ (psi h) (v:ℂ) := by
      apply DifferentiableOn.analyticAt (s := {w : ℂ | 0 < w.im}) _
        (UpperHalfPlane.isOpen_upperHalfPlaneSet.mem_nhds v.im_pos)
      intro w hw
      exact (psi_diff h w hw).differentiableWithinAt
    exact hd.contDiffAt.contMDiffAt.comp v (UpperHalfPlane.contMDiff_coe v)

theorem cayley_zero (h : UpperHalfPlane) :
    cayley h ⟨0,mem_ball_self (by norm_num)⟩ = h :=
  UpperHalfPlane.coe_injective (phi_zero h)

/-- Every bounded nonempty connected open plane domain has the actual
universal cover biholomorphic to the half-plane, with all topological
instances supplied by its open-submanifold structure. -/
theorem plane_cover (U : Opens ℂ) (hc : IsConnected (U:Set ℂ))
    (hb : Bornology.IsBounded (U:Set ℂ)) (c : U) :
    ∃ (Q : disk → U), IsCoveringMap Q ∧ IsLocalDiffeomorph mℂ mℂ 1 Q ∧
      Q ⟨0,mem_ball_self (by norm_num)⟩ = c := by
  let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
  let : LocallyPathConnectedSpace U := U.isOpen.locallyPathConnectedSpace
  let : PathConnectedSpace U := PathConnectedSpace.of_locallyPathConnectedSpace
  let : SemilocallySimplyConnectedSpace U := by
    apply SemilocallySimplyConnectedSpace.of_forall_exists_mem_nhds_isSimplyConnected
    intro x
    obtain ⟨r,hr,hbr⟩ := Metric.isOpen_iff.mp U.isOpen x x.property
    let V : Set U := (Subtype.val : U → ℂ) ⁻¹' ball (x:ℂ) r
    have he : V ≃ₜ ball (x:ℂ) r :=
      { toFun := fun v => ⟨v.val.val,v.property⟩
        invFun := fun v => ⟨⟨v.val,hbr v.property⟩,v.property⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        continuous_toFun := (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
        continuous_invFun := (continuous_subtype_val.subtype_mk _).subtype_mk _ }
    have : ContractibleSpace (ball (x:ℂ) r) := Metric.contractibleSpace_ball hr
    exact ⟨V,continuous_subtype_val.continuousAt.preimage_mem_nhds (ball_mem_nhds _ hr),he.toHomotopyEquiv.simplyConnectedSpace⟩
  have hnc : ¬ CompactSpace U := by
    intro h
    let : CompactSpace U := h
    have hcl : IsClosed (U:Set ℂ) := by
      have hh := isCompact_univ.image (continuous_subtype_val : Continuous ((↑) : U → ℂ))
      simpa using hh.isClosed
    have he : (U:Set ℂ) = univ := (IsClopen.eq_univ ⟨hcl,U.isOpen⟩ hc.nonempty)
    have hbu : Bornology.IsBounded (univ : Set ℂ) := he ▸ hb
    obtain ⟨R,_,hR⟩ := hbu.subset_ball_lt 1 (0:ℂ)
    have ht := hR (mem_univ ((R:ℂ)+1))
    rw [mem_ball,dist_zero_right,← Complex.ofReal_one,← Complex.ofReal_add,Complex.norm_real,Real.norm_eq_abs] at ht
    linarith [le_abs_self (R+1)]
  have hF : MDifferentiable mℂ mℂ (Subtype.val : U → ℂ) :=
    contMDiff_subtype_val.mdifferentiable (n := 1) (by norm_num)
  have hFbound : Bornology.IsBounded (range (Subtype.val : U → ℂ)) := by simpa using hb
  obtain ⟨r,hr,hbr⟩ := Metric.isOpen_iff.mp U.isOpen c c.property
  let y : ℂ := (c:ℂ)+(r/2:ℝ)
  have hy : y ∈ (U:Set ℂ) := hbr (by
    rw [mem_ball,dist_eq_norm]
    rw [show y-(c:ℂ) = ((r/2:ℝ):ℂ) by dsimp [y]; ring,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (half_pos hr)]
    linarith)
  have hnon : ∃ x y : U, (x:ℂ) ≠ (y:ℂ) := by
    refine ⟨c,⟨y,hy⟩,?_⟩
    intro he
    have he' := congrArg Complex.re he
    simp [y] at he'
    linarith
  obtain ⟨e⟩ := UniversalCoverBridge.hyperbolic_cover c hnc (Subtype.val : U → ℂ) hF hFbound hnon
  let b := UniversalCover.basepointLift c
  let D := (cayley (e (b:UniversalCover c))).trans e.symm
  let Q : disk → U := UniversalCover.proj ∘ D
  refine ⟨Q,?_,?_,?_⟩
  · exact (UniversalCover.isCoveringMap c).comp_homeomorph D.toHomeomorph
  · intro z
    let D1 : disk ≃ₘ^1⟮mℂ,mℂ⟯ UniversalCover c :=
      { toEquiv := D.toEquiv
        contMDiff_toFun := D.contMDiff_toFun.of_le (by simp)
        contMDiff_invFun := D.contMDiff_invFun.of_le (by simp) }
    have hD : IsLocalDiffeomorphAt mℂ mℂ 1 D z := D1.isLocalDiffeomorph z
    exact IsLocalDiffeomorphAt.comp (K := mℂ) (P := U) hD (UniversalCover.isLocalDiffeomorph_proj c (D z))
  · change UniversalCover.proj (e.symm (cayley (e (b:UniversalCover c)) ⟨0,_⟩)) = c
    rw [cayley_zero,e.symm_apply_apply]
    exact UniversalCover.proj_basepointLift c

end
end PlaneDiskCover
end Landau
