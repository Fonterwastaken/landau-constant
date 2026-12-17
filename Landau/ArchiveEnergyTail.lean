import Landau.PositiveYoung
import Landau.FourierTailInputs
import Landau.PowerMajorants
import Landau.InversePowerEnergy

namespace Landau.ArchiveEnergyTail

open Set Metric QuadraticFourier TaylorAlgebra WeightedEnergyForm
open scoped BigOperators
noncomputable section

/-- The diagonal includes the transfer of the low endpoint of every
edge which reaches degree seven or higher. -/
def diag (k j : ℕ) (M : ℝ) (n : ℕ) : ℝ :=
  1-((k+n:ℕ):ℝ)^2/M +
    if 7 ≤ k+n+j then TailSummation.leftCoeff k j M n else 0

def edgeWeight (k j : ℕ) (M : ℝ) (n : ℕ) : ℝ :=
  |1-((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M|

/-- Store both symmetric entries, each with half of the edge weight.
Frequency zero has no cross term at all. -/
def forward (k j : ℕ) (M : ℝ) (n m : ℕ) : ℝ :=
  if j ≠ 0 ∧ m=n+j then edgeWeight k j M n / 2 else 0

def offdiag (k j : ℕ) (M : ℝ) (n m : ℕ) : ℝ :=
  forward k j M n m + forward k j M m n

theorem offdiag_symm (k j : ℕ) (M : ℝ) (n m : ℕ) :
    offdiag k j M n m = offdiag k j M m n := by
  unfold offdiag
  exact add_comm _ _

theorem forward_nonneg (k j : ℕ) (M : ℝ) (n m : ℕ) :
    0 ≤ forward k j M n m := by
  unfold forward
  split_ifs
  · exact div_nonneg (abs_nonneg _) (by norm_num)
  · exact le_refl _

theorem offdiag_nonneg (k j : ℕ) (M : ℝ) (n m : ℕ) :
    0 ≤ offdiag k j M n m :=
  add_nonneg (forward_nonneg k j M n m) (forward_nonneg k j M m n)

/-- Signed low edges are bounded without losing the negative diagonal. -/
theorem low_bound (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hu : ∀ n, |u n| ≤ x n*x (n+j))
    (hz : j=0 → ∀ n, u n=0) (n : ℕ) :
    MixedTail.low k j (TailSummation.edge k j M u) n ≤
      if j ≠ 0 ∧ k+n+j < 7 then edgeWeight k j M n*x n*x (n+j) else 0 := by
  by_cases hj : j=0
  · simp [MixedTail.low,TailSummation.edge,hj,hz hj n]
  · by_cases h : 7 ≤ k+n+j
    · simp [MixedTail.low,h,not_lt.mpr h]
    · simp only [MixedTail.low,h,ite_false,hj,ne_eq,not_false_eq_true,
        not_le.mp h,true_and,ite_true]
      unfold TailSummation.edge edgeWeight
      calc
        _ ≤ |(1-((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M)*u n| := le_abs_self _
        _ = |1-((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M| * |u n| := abs_mul _ _
        _ ≤ _ := by
          have hh := mul_le_mul_of_nonneg_left (hu n)
            (abs_nonneg (1-((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M))
          calc
            _ ≤ _ := hh
            _ = _ := by ring

/-- At most four rows remain (start degree 3, 4, 5 or 6). Explicitly
verify the finite matrix indexing for every possible start and
frequency, including the zero-frequency case. -/
theorem matrix_identity (k j : ℕ) (M : ℝ) (x : ℕ → ℝ)
    (hk : 3 ≤ k) (hj : j ≤ 3) :
    (∑ n ∈ Finset.range (7-k),
      (diag k j M n*(x n)^2+
        if j ≠ 0 ∧ k+n+j < 7 then edgeWeight k j M n*x n*x (n+j) else 0)) =
      (∑ i : Fin (7-k), diag k j M i.val*(x i.val)^2) +
      (∑ i : Fin (7-k), ∑ l : Fin (7-k),
        offdiag k j M i.val l.val*x i.val*x l.val) := by
  by_cases h : k ≤ 6
  · interval_cases k <;> interval_cases j <;>
      norm_num [Finset.sum_range_succ,Fin.sum_univ_succ,offdiag,forward,
        edgeWeight,diag,TailSummation.leftCoeff] <;> ring
  · have he : 7-k=0 := by omega
    simp [he]

/-- Every mixed-tail finite remainder is bounded by the symmetric
matrix used by the independent rational certificate generator. -/
theorem finite_matrix (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hk : 3 ≤ k) (hj : j ≤ 3)
    (hu : ∀ n, |u n| ≤ x n*x (n+j))
    (hz : j=0 → ∀ n, u n=0) :
    (∑ n ∈ Finset.range (7-k),
      (TailSummation.diagonal k M x n+MixedTail.low k j (TailSummation.edge k j M u) n+
        MixedTail.high k j (TailSummation.leftTerm k j M x) n)) ≤
      (∑ i : Fin (7-k), diag k j M i.val*(x i.val)^2) +
      (∑ i : Fin (7-k), ∑ l : Fin (7-k),
        offdiag k j M i.val l.val*x i.val*x l.val) := by
  rw [← matrix_identity k j M x hk hj]
  apply Finset.sum_le_sum
  intro n _
  have he : TailSummation.diagonal k M x n+
      MixedTail.high k j (TailSummation.leftTerm k j M x) n =
      diag k j M n*(x n)^2 := by
    unfold TailSummation.diagonal MixedTail.high TailSummation.leftTerm diag
    split_ifs <;> ring
  have hh := low_bound k j M x u hu hz n
  linarith only [he,hh]

/-- Connect an untrusted finite certificate to the actual Fourier
sequence. The matrix and majorant identities are explicit checks;
the checker cannot use an unrelated matrix or smaller box. The
positive start degree is k+3 for the power g^(k+1). -/
theorem actual_bound (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hM : 0 < M) (hM28 : M ≤ 28)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (k j : ℕ) (hj : j ≤ 3) (v : ℂ) (hv : ‖v‖ ≤ 1)
    (cert : PositiveYoung.Certificate (7-(k+3)))
    (hc : PositiveYoung.check cert = true)
    (hd : ∀ i : Fin (7-(k+3)), (cert.d i : ℝ) = diag (k+3) j M i.val)
    (hA : ∀ i l : Fin (7-(k+3)), (cert.A i l : ℝ) =
      offdiag (k+3) j M i.val l.val)
    (hb : ∀ i : Fin (7-(k+3)),
      r^(k+3+i.val)*PowerMajorants.majorant PowerMajorants.archiveP k (k+3+i.val) ≤
        (cert.b i : ℝ)) :
    (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k (n+(k+2))) ≤ (cert.cap : ℝ) := by
  let F := InversePowerEnergy.power g k
  let x := fun n : ℕ => ‖X F r (k+3+n)‖
  let u := fun n : ℕ => crossTerm j v (X F r (k+3+n)) (X F r (k+3+(n+j)))
  have hF : DifferentiableOn ℂ F (ball 0 a) := hg.pow (k+1)
  have hgA := hg.analyticAt (isOpen_ball.mem_nhds (mem_ball_self (hr.trans hra)))
  have hbound (i : Fin (7-(k+3))) : x i.val ≤ (cert.b i : ℝ) := by
    have hi := i.isLt
    have hh := PowerMajorants.bound g hgA PowerMajorants.archiveP 6 hp k (k+3+i.val) (by omega)
    change ‖c F (k+3+i.val)‖ ≤ _ at hh
    apply le_trans _ (hb i)
    dsimp [x,X]
    rw [norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hr]
    exact mul_le_mul_of_nonneg_left hh (by positivity)
  have hproj (n : ℕ) : |u n| ≤ x n*x (n+j) :=
    FourierTailInputs.projection j v _ _ hv
  have hzero (hj0 : j=0) (n : ℕ) : u n=0 := by simp [u,crossTerm,hj0]
  have htail := FourierTailInputs.actual_remainder F a r M hr hra hF (k+3) j
    (by omega) hj hM hM28 v hv
  have hmat := finite_matrix (k+3) j M x u (by omega) hj hproj hzero
  have hcert := PositiveYoung.check_sound cert hc (fun i => x i.val)
    (fun _ => norm_nonneg _) hbound
  simp_rw [hd,hA] at hcert
  have he (n : ℕ) : InversePowerEnergy.modeTerm g r M j v k (n+(k+2)) =
      TailSummation.diagonal (k+3) M x n+TailSummation.edge (k+3) j M u n := by
    have h1 : n+(k+2)+1=k+3+n := by omega
    have h2 : n+(k+2)+1+j=k+3+(n+j) := by omega
    unfold InversePowerEnergy.modeTerm TailSummation.diagonal TailSummation.edge
    dsimp [x,u,F]
    rw [h2,h1]
    push_cast
    ring
  simp_rw [he]
  exact htail.trans (hmat.trans hcert)

/-- All powers beyond the four stored finite forms have nonpositive
remainder. No missing positive tail is assigned a zero certificate. -/
theorem beyond_four (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hM : 0 < M) (hM28 : M ≤ 28)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (k j : ℕ) (hk : 4 ≤ k) (hj : j ≤ 3) (v : ℂ) (hv : ‖v‖ ≤ 1) :
    (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k (n+(k+2))) ≤ 0 := by
  let F := InversePowerEnergy.power g k
  let x := fun n : ℕ => ‖X F r (k+3+n)‖
  let u := fun n : ℕ => crossTerm j v (X F r (k+3+n)) (X F r (k+3+(n+j)))
  have hF : DifferentiableOn ℂ F (ball 0 a) := hg.pow (k+1)
  have htail := FourierTailInputs.actual_remainder F a r M hr hra hF (k+3) j
    (by omega) hj hM hM28 v hv
  have he (n : ℕ) : InversePowerEnergy.modeTerm g r M j v k (n+(k+2)) =
      TailSummation.diagonal (k+3) M x n+TailSummation.edge (k+3) j M u n := by
    have h1 : n+(k+2)+1=k+3+n := by omega
    have h2 : n+(k+2)+1+j=k+3+(n+j) := by omega
    unfold InversePowerEnergy.modeTerm TailSummation.diagonal TailSummation.edge
    dsimp [x,u,F]
    rw [h2,h1]
    push_cast
    ring
  simp_rw [he]
  have hzero : 7-(k+3)=0 := by omega
  simpa [hzero] using htail

end
end Landau.ArchiveEnergyTail
