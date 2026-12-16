import Landau.ReflectiveScore

namespace Landau
namespace FixedPointScore

open ReflectiveScore

/-- Raw panel values are nonnegative naturals and signed outward
weights are integers. The common rational denominators are applied
once, after the exact integer accumulation. -/
structure Row where
  v : ℕ
  w : ℤ
  cl : ℤ
  cu : ℤ
  sl : ℤ
  su : ℤ
  deriving Repr

structure Totals where
  z : ℤ
  cl : ℤ
  cu : ℤ
  sl : ℤ
  su : ℤ
  deriving Repr, DecidableEq

def zero : Totals := ⟨0,0,0,0,0⟩
def add (a b : Totals) : Totals :=
  ⟨a.z+b.z,a.cl+b.cl,a.cu+b.cu,a.sl+b.sl,a.su+b.su⟩
def term (a : Row) : Totals :=
  ⟨(a.v:ℤ)*a.w,(a.v:ℤ)*a.cl,(a.v:ℤ)*a.cu,(a.v:ℤ)*a.sl,(a.v:ℤ)*a.su⟩
def totals : List Row → Totals
  | [] => zero
  | a::l => add (term a) (totals l)

theorem add_assoc (a b c : Totals) :
    add (add a b) c = add a (add b c) := by
  cases a; cases b; cases c
  simp [add, Int.add_assoc]

theorem zero_add (a : Totals) : add zero a = a := by
  cases a
  simp [add,zero]

/-- Independently checked small blocks can be combined in a balanced
tree. No huge rational normalization term per panel is required. -/
theorem totals_append (a b : List Row) :
    totals (a++b) = add (totals a) (totals b) := by
  induction a with
  | nil => simp [totals,zero_add]
  | cons x l ih => simp only [List.cons_append,totals,ih,add_assoc]

structure Scale where
  v : ℕ
  w : ℕ
  trig : ℕ
  root : ℚ
  cap : ℚ

def Row.panel (a : Row) (s : Scale) : Panel :=
  ⟨(a.v:ℚ)/s.v,(a.w:ℚ)/s.w,(a.cl:ℚ)/s.trig,(a.cu:ℚ)/s.trig,
    (a.sl:ℚ)/s.trig,(a.su:ℚ)/s.trig⟩

def score (l : List Row) (s : Scale) : Score l.length :=
  ⟨fun i => (l.get i).panel s,s.root,s.cap⟩

def evalZ (t : Totals) (s : Scale) : ℚ := (t.z:ℚ)/((s.v:ℚ)*s.w)
def evalCL (t : Totals) (s : Scale) : ℚ := (t.cl:ℚ)/((s.v:ℚ)*s.trig)
def evalCU (t : Totals) (s : Scale) : ℚ := (t.cu:ℚ)/((s.v:ℚ)*s.trig)
def evalSL (t : Totals) (s : Scale) : ℚ := (t.sl:ℚ)/((s.v:ℚ)*s.trig)
def evalSU (t : Totals) (s : Scale) : ℚ := (t.su:ℚ)/((s.v:ℚ)*s.trig)

def arithmetic (t : Totals) (s : Scale) : Prop :=
  0 ≤ s.root ∧ s.root^2 ≤
    amin (evalCL t s) (evalCU t s)^2+amin (evalSL t s) (evalSU t s)^2 ∧
  s.cap < evalZ t s+s.root

instance (t : Totals) (s : Scale) : Decidable (arithmetic t s) := by
  unfold arithmetic
  infer_instance

def checkTotals (t : Totals) (s : Scale) : Bool := decide (arithmetic t s)

theorem evalZ_sound (l : List Row) (s : Scale) :
    lo0 (score l s) = evalZ (totals l) s := by
  unfold lo0 score
  have he : List.ofFn (fun i : Fin l.length => ((l.get i).panel s).v*((l.get i).panel s).w) =
      l.map (fun x => (x.panel s).v*(x.panel s).w) := by
    change List.ofFn ((fun x : Row => (x.panel s).v*(x.panel s).w) ∘ l.get) = _
    rw [← List.map_ofFn, List.ofFn_get]
  rw [he]
  clear he
  induction l with
  | nil => simp [totals,zero,evalZ]
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, ih]
    simp only [totals,add,term,evalZ,Row.panel,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring

theorem evalCL_sound (l : List Row) (s : Scale) :
    loc (score l s) = evalCL (totals l) s := by
  unfold loc score
  have he : List.ofFn (fun i : Fin l.length => ((l.get i).panel s).v*((l.get i).panel s).cl) =
      l.map (fun x => (x.panel s).v*(x.panel s).cl) := by
    change List.ofFn ((fun x : Row => (x.panel s).v*(x.panel s).cl) ∘ l.get) = _
    rw [← List.map_ofFn, List.ofFn_get]
  rw [he]
  clear he
  induction l with
  | nil => simp [totals,zero,evalCL]
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, ih]
    simp only [totals,add,term,evalCL,Row.panel,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring

theorem evalCU_sound (l : List Row) (s : Scale) :
    hic (score l s) = evalCU (totals l) s := by
  unfold hic score
  have he : List.ofFn (fun i : Fin l.length => ((l.get i).panel s).v*((l.get i).panel s).cu) =
      l.map (fun x => (x.panel s).v*(x.panel s).cu) := by
    change List.ofFn ((fun x : Row => (x.panel s).v*(x.panel s).cu) ∘ l.get) = _
    rw [← List.map_ofFn, List.ofFn_get]
  rw [he]
  clear he
  induction l with
  | nil => simp [totals,zero,evalCU]
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, ih]
    simp only [totals,add,term,evalCU,Row.panel,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring

theorem evalSL_sound (l : List Row) (s : Scale) :
    los (score l s) = evalSL (totals l) s := by
  unfold los score
  have he : List.ofFn (fun i : Fin l.length => ((l.get i).panel s).v*((l.get i).panel s).sl) =
      l.map (fun x => (x.panel s).v*(x.panel s).sl) := by
    change List.ofFn ((fun x : Row => (x.panel s).v*(x.panel s).sl) ∘ l.get) = _
    rw [← List.map_ofFn, List.ofFn_get]
  rw [he]
  clear he
  induction l with
  | nil => simp [totals,zero,evalSL]
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, ih]
    simp only [totals,add,term,evalSL,Row.panel,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring

theorem evalSU_sound (l : List Row) (s : Scale) :
    his (score l s) = evalSU (totals l) s := by
  unfold his score
  have he : List.ofFn (fun i : Fin l.length => ((l.get i).panel s).v*((l.get i).panel s).su) =
      l.map (fun x => (x.panel s).v*(x.panel s).su) := by
    change List.ofFn ((fun x : Row => (x.panel s).v*(x.panel s).su) ∘ l.get) = _
    rw [← List.map_ofFn, List.ofFn_get]
  rw [he]
  clear he
  induction l with
  | nil => simp [totals,zero,evalSU]
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, ih]
    simp only [totals,add,term,evalSU,Row.panel,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring

/-- Kernel proof of the original rational check using integer block
sums and a tiny final rational test. This is equivalent to the
arithmetic portion of the earlier sound checker. -/
theorem checked (l : List Row) (s : Scale) (t : Totals)
    (ht : totals l = t) (ha : checkTotals t s = true) :
    ReflectiveScore.check (score l s) = true := by
  have h : arithmetic t s := of_decide_eq_true ha
  obtain ⟨hr,hs,hc⟩ := h
  apply decide_eq_true
  refine ⟨?_,hr,?_,?_⟩
  · intro i
    change 0 ≤ ((l.get i).v:ℚ)/(s.v:ℚ)
    positivity
  · rw [evalCL_sound,evalCU_sound,evalSL_sound,evalSU_sound,ht]
    exact hs
  · rw [evalZ_sound,ht]
    exact hc

end FixedPointScore
end Landau
