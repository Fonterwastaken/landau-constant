import Landau.CoverDensity

namespace Landau
namespace CoverNormalization

open Set Metric CoverDensity RawMetricNormalization
noncomputable section

def forward (c : ℂ) (tau : ℝ) (w : ℂ) : ℂ := (tau:ℂ)*(w-c)
def backward (c : ℂ) (tau : ℝ) (w : ℂ) : ℂ := c+w/(tau:ℂ)

theorem forward_backward (c : ℂ) (tau : ℝ) (ht : tau ≠ 0) (w : ℂ) :
    forward c tau (backward c tau w) = w := by
  have ht' : (tau:ℂ) ≠ 0 := by exact_mod_cast ht
  unfold forward backward
  field_simp [ht']
  ring

theorem backward_forward (c : ℂ) (tau : ℝ) (ht : tau ≠ 0) (w : ℂ) :
    backward c tau (forward c tau w) = w := by
  have ht' : (tau:ℂ) ≠ 0 := by exact_mod_cast ht
  unfold forward backward
  field_simp [ht']
  ring

theorem forward_deriv (c : ℂ) (tau : ℝ) (F : ℂ → ℂ) (z : ℂ)
    (hF : DifferentiableAt ℂ F z) :
    HasDerivAt (fun w => forward c tau (F w)) ((tau:ℂ)*deriv F z) z :=
  (hF.hasDerivAt.sub_const c).const_mul (tau:ℂ)

/-- Affine transport of actual pointed covering maps and their
holomorphic lifting property. No metric comparison is assumed. -/
def scaleFamily {U : Set ℂ} (C : Family U) (c : ℂ) (tau : ℝ) (ht : 0 < tau) :
    Family (DomainNormalization.normalize U c tau) := by
  intro v
  let P := C ⟨backward c tau v,v.property⟩
  let F : ℂ → ℂ := fun z => forward c tau (P.F z)
  have ht' : (tau:ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  refine ⟨F,?_,?_,?_,?_,?_⟩
  · intro z hz
    exact (forward_deriv c tau P.F z (P.diff.differentiableAt (isOpen_ball.mem_nhds hz))).differentiableAt.differentiableWithinAt
  · intro z hz
    change backward c tau (forward c tau (P.F z)) ∈ U
    rw [backward_forward c tau ht.ne']
    exact P.maps hz
  · change forward c tau (P.F 0) = v
    rw [P.zero,forward_backward c tau ht.ne']
  · intro z hz
    rw [(forward_deriv c tau P.F z (P.diff.differentiableAt (isOpen_ball.mem_nhds hz))).deriv]
    exact mul_ne_zero ht' (P.nonzero z hz)
  · intro G b r x y hG hm hx hy he
    let B : ℂ → ℂ := fun w => backward c tau (G w)
    have hB : DifferentiableOn ℂ B (ball b r) := (hG.div_const (tau:ℂ)).const_add c
    have hBm : MapsTo B (ball b r) U := fun w hw => hm hw
    have hEq : P.F y = B x := by
      change forward c tau (P.F y) = G x at he
      change P.F y = backward c tau (G x)
      rw [← he]
      exact (backward_forward c tau ht.ne' _).symm
    obtain ⟨g,hg,hgm,hgy,hge⟩ := P.lift B b r x y hB hBm hx hy hEq
    refine ⟨g,hg,hgm,hgy,?_⟩
    intro w hw
    change forward c tau (P.F (g w)) = G w
    have hh : P.F (g w) = backward c tau (G w) := hge hw
    rw [hh,forward_backward c tau ht.ne']

theorem scaled_density {U : Set ℂ} (C : Family U) (c : ℂ) (tau : ℝ)
    (ht : 0 < tau) (w : ℂ) (hw : w ∈ DomainNormalization.normalize U c tau) :
    rho (scaleFamily C c tau ht) w = rho C (backward c tau w)/tau := by
  rw [rho_eq _ w hw,rho_eq C (backward c tau w) hw]
  let P := C ⟨backward c tau w,hw⟩
  change 2/‖deriv (fun z => forward c tau (P.F z)) 0‖ = (2/‖deriv P.F 0‖)/tau
  rw [(forward_deriv c tau P.F 0 (P.diff.differentiableAt
    (isOpen_ball.mem_nhds (mem_ball_self (by norm_num : (0:ℝ)<1))))).deriv,
    norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos ht]
  ring

theorem normalized_image (U : Set ℂ) (c : ℂ) (tau : ℝ) (ht : 0 < tau) :
    DomainNormalization.normalize U c tau = forward c tau '' U := by
  ext w
  constructor
  · intro hw
    exact ⟨backward c tau w,hw,forward_backward c tau ht.ne' w⟩
  · rintro ⟨v,hv,rfl⟩
    change backward c tau (forward c tau v) ∈ U
    rwa [backward_forward c tau ht.ne']

/-- The remaining global topology obligation is stated without any
hyperbolic estimates: a holomorphic disk covering with lift data for
every bounded open connected plane domain and each starting point. -/
def FamilyConstruction : Prop :=
  ∀ U : Set ℂ, IsOpen U → IsConnected U → Bornology.IsBounded U →
    Nonempty (Family U)

/-- Derive the exact MetricConstruction used by R107 solely from
the pointed covering construction. All cusp and density facts now
follow from previous verified analytic arguments. -/
theorem metricConstruction (hcovers : FamilyConstruction) :
    AnalyticBridge.MetricConstruction := by
  intro f hf s hs hs1
  let U := f '' ball (0:ℂ) s
  obtain ⟨hU,hconn,hb⟩ := DomainNormalization.shrunk_image f hf s hs hs1
  obtain ⟨C⟩ := hcovers U hU hconn hb
  let M := rawMetric C hU hb
  obtain ⟨c,hc,ht,hupper,hmin⟩ := RawMetricNormalization.attained_minimum f hf s hs hs1 M
  let tau := M.rho c
  let V := DomainNormalization.normalize U c tau
  let N := scaleFamily C c tau ht
  have hV : IsOpen V := DomainNormalization.normalize_open U c tau hU
  have hVb : Bornology.IsBounded V := by
    rw [show V = forward c tau '' U from normalized_image U c tau ht]
    obtain ⟨R,hR,hRb⟩ := hb.subset_ball_lt 0 c
    apply (show Bornology.IsBounded (ball (0:ℂ) (tau*R)) from isBounded_ball).subset
    rintro w ⟨v,hv,rfl⟩
    rw [mem_ball,dist_zero_right,forward,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos ht]
    exact mul_lt_mul_of_pos_left (by simpa [mem_ball,dist_eq_norm] using hRb hv) ht
  have hNmin : ∀ w ∈ V, 1 ≤ rho N w := by
    intro w hw
    rw [scaled_density C c tau ht w hw]
    exact (le_div_iff₀ ht).2 (by simpa [tau,M,rawMetric] using hmin (backward c tau w) hw)
  have hcusp : ∀ w ∈ V, ∀ p ∈ Vᶜ, (SpectralTerminal.H ‖w-p‖)⁻¹ ≤
      scaledRho M c tau w := by
    intro w hw p hp
    have h := CoverDensity.cusp N hV hVb hNmin p hp w hw
    rw [scaled_density C c tau ht w hw] at h
    exact h
  exact ⟨c,tau,ht,hupper,⟨normalizeMetric M c hc ht hmin hcusp⟩⟩

end
end CoverNormalization
end Landau
