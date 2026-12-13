/-
Audit of chapter 1, sections 1.7 to 1.9: rule induction, inversion, derivable and
admissible rules, for arbitrary rule sets. Side conditions and `wf` are propositions
here, not functions into `Bool`. Not part of the `CurryHoward` library.
Run from `lean/`: `lake env lean audit/Rules.lean`
-/

/- Definitions 1.19-1.20: a rule has values for its metavariables (V), premise patterns,
   a conclusion pattern and a side condition. A rule set over J is a family of rules. -/
structure Rule (J : Type) where
  V : Type
  k : Nat
  prem : V → Fin k → J
  concl : V → J
  side : V → Prop

structure RuleSet (J : Type) where
  I : Type
  rule : I → Rule J

inductive PreDer {J : Type} (R : RuleSet J) : Type
  | node (i : R.I) (a : (R.rule i).V) (D : Fin (R.rule i).k → PreDer R) : PreDer R

namespace PreDer
variable {J : Type} {R : RuleSet J}
def concl : PreDer R → J
  | node i a _ => (R.rule i).concl a
def wf : PreDer R → Prop
  | node i a D => (R.rule i).side a ∧ ∀ j, wf (D j) ∧ concl (D j) = (R.rule i).prem a j
end PreDer

def Derivable {J : Type} (R : RuleSet J) (j : J) : Prop := ∃ D : PreDer R, D.wf ∧ D.concl = j

variable {J : Type}

/-- Closure under the rules (§1.7). Finite choice over the premises, by induction on their number. -/
theorem finChoice {A : Type} : ∀ (k : Nat) (P : Fin k → A → Prop), (∀ j, ∃ x, P j x) →
    ∃ f : Fin k → A, ∀ j, P j (f j)
  | 0, _, _ => ⟨fun j => j.elim0, fun j => j.elim0⟩
  | k+1, P, h => by
    obtain ⟨x, hx⟩ := h 0
    obtain ⟨f, hf⟩ := finChoice k (fun j => P j.succ) (fun j => h j.succ)
    exact ⟨fun j => Fin.cases x f j, fun j => by
      refine Fin.cases ?_ (fun i => ?_) j
      · exact hx
      · exact hf i⟩

theorem closed {R : RuleSet J} (i : R.I) (a : (R.rule i).V) (hs : (R.rule i).side a)
    (h : ∀ j, Derivable R ((R.rule i).prem a j)) : Derivable R ((R.rule i).concl a) := by
  obtain ⟨D, hD⟩ := finChoice _ (fun j D => PreDer.wf D ∧ D.concl = (R.rule i).prem a j) h
  exact ⟨.node i a D, ⟨hs, hD⟩, rfl⟩

/-- Theorem 1.24, rule induction. -/
theorem ruleInd {R : RuleSet J} (φ : J → Prop)
    (h : ∀ i a, (R.rule i).side a → (∀ j, φ ((R.rule i).prem a j)) → φ ((R.rule i).concl a))
    {j : J} (hj : Derivable R j) : φ j := by
  obtain ⟨D, hD, rfl⟩ := hj
  induction D with
  | node i a D ih => exact h i a hD.1 (fun j => (hD.2 j).2 ▸ ih j (hD.2 j).1)

/-- Lemma 1.25, inversion. -/
theorem inversion {R : RuleSet J} {j : J} (hj : Derivable R j) :
    ∃ i a, (R.rule i).side a ∧ (R.rule i).concl a = j ∧
      ∀ m, Derivable R ((R.rule i).prem a m) := by
  obtain ⟨⟨i, a, D⟩, hD, rfl⟩ := hj
  exact ⟨i, a, hD.1, rfl, fun m => ⟨D m, hD.2 m⟩⟩

/-- Definition 1.30: lists of judgments, `occ`, and the rule set `R^h`. -/
inductive Js (J : Type) | nil | snoc (H : Js J) (K : J)
def occ (j : J) : Js J → Prop
  | .nil => False
  | .snoc H K => j = K ∨ occ j H

def hypRule : Rule (Js J × J) := ⟨Js J × J, 0, fun _ m => m.elim0, id, fun a => occ a.2 a.1⟩
def lift (ρ : Rule J) : Rule (Js J × J) :=
  ⟨Js J × ρ.V, ρ.k, fun a m => (a.1, ρ.prem a.2 m), fun a => (a.1, ρ.concl a.2), fun a => ρ.side a.2⟩
def RuleSet.h (R : RuleSet J) : RuleSet (Js J × J) :=
  ⟨Option R.I, fun | none => hypRule | some i => lift (R.rule i)⟩

def ofFin : (k : Nat) → (Fin k → J) → Js J
  | 0, _ => .nil
  | k+1, f => .snoc (ofFin k (fun j => f j.castSucc)) (f (Fin.last k))
theorem occ_ofFin {j : J} : ∀ (k : Nat) (f : Fin k → J), occ j (ofFin k f) → ∃ m, j = f m
  | 0, _, h => h.elim
  | k+1, f, h => by
    rcases h with h | h
    · exact ⟨_, h⟩
    · obtain ⟨m, hm⟩ := occ_ofFin k _ h
      exact ⟨_, hm⟩

/-- Definition 1.31. -/
def RuleDerivable (R : RuleSet J) (ρ : Rule J) : Prop :=
  ∀ a, ρ.side a → Derivable R.h (ofFin ρ.k (ρ.prem a), ρ.concl a)
def Admissible (R : RuleSet J) (ρ : Rule J) : Prop :=
  ∀ a, ρ.side a → (∀ m, Derivable R (ρ.prem a m)) → Derivable R (ρ.concl a)
def SubRS (R R' : RuleSet J) : Prop := ∀ i, ∃ i', R'.rule i' = R.rule i

/-- Lemma 1.32(1). -/
theorem mono {R R' : RuleSet J} (hs : SubRS R R') {j : J} (h : Derivable R j) : Derivable R' j := by
  refine ruleInd (Derivable R') (fun i => ?_) h
  obtain ⟨i', e⟩ := hs i
  rw [← e]; exact closed i'

/-- Lemma 1.32(2), in the general form proved in the text. -/
theorem discharge {R : RuleSet J} {p : Js J × J} (h : Derivable R.h p) :
    (∀ K, occ K p.1 → Derivable R K) → Derivable R p.2 := by
  refine ruleInd (fun p => (∀ K, occ K p.1 → Derivable R K) → Derivable R p.2) ?_ h
  intro i
  cases i with
  | none => exact fun a hs _ hH => hH _ hs
  | some i => exact fun a hs ih hH => closed i a.2 hs (fun m => ih m hH)

theorem sub_h {R R' : RuleSet J} (hs : SubRS R R') : SubRS R.h R'.h := by
  intro i
  cases i with
  | none => exact ⟨none, rfl⟩
  | some i => obtain ⟨i', e⟩ := hs i; exact ⟨some i', congrArg lift e⟩

/-- Lemma 1.32(3). -/
theorem derivable_ext {R R' : RuleSet J} (hs : SubRS R R') {ρ : Rule J} (h : RuleDerivable R ρ) :
    RuleDerivable R' ρ ∧ Admissible R' ρ := by
  have h' : RuleDerivable R' ρ := fun a ha => mono (sub_h hs) (h a ha)
  refine ⟨h', fun a ha hp => discharge (h' a ha) (fun K hK => ?_)⟩
  obtain ⟨m, rfl⟩ := occ_ofFin _ _ hK
  exact hp m

/- Theorem 1.33. The judgment `n even` is represented by `n`. -/
abbrev evz : Rule Nat := ⟨Unit, 0, fun _ m => m.elim0, fun _ => 0, fun _ => True⟩
abbrev evss : Rule Nat := ⟨Nat, 1, fun n _ => n, fun n => n+2, fun _ => True⟩
abbrev ev4 : Rule Nat := ⟨Nat, 1, fun n _ => n, fun n => n+4, fun _ => True⟩
abbrev evinv : Rule Nat := ⟨Nat, 1, fun n _ => n+2, fun n => n, fun _ => True⟩
abbrev ev3 : Rule Nat := ⟨Unit, 0, fun _ m => m.elim0, fun _ => 3, fun _ => True⟩
abbrev Rev : RuleSet Nat := ⟨Bool, fun b => match b with | false => evz | true => evss⟩
abbrev Rev' : RuleSet Nat := ⟨Option Bool, fun b => match b with
  | none => ev3 | some false => evz | some true => evss⟩

theorem stepH {H : Js Nat} {n : Nat} (h : Derivable Rev.h (H, n)) : Derivable Rev.h (H, n+2) :=
  closed (R := Rev.h) (some true) ((H, n) : Js Nat × Nat) trivial (fun _ => h)
theorem t1 : RuleDerivable Rev ev4 := by
  intro (n : Nat) _
  have h0 : Derivable Rev.h (Js.snoc .nil n, n) :=
    closed (R := Rev.h) none ((Js.snoc .nil n, n) : Js Nat × Nat) (Or.inl rfl) (fun m => m.elim0)
  exact stepH (stepH h0)
theorem t2 : Admissible Rev evinv := by
  intro (n : Nat) _ h
  obtain ⟨i, a, _, e, hp⟩ := inversion (show Derivable Rev (n+2) from h ⟨0, Nat.one_pos⟩)
  cases i with
  | false => exact nomatch (show (0:Nat) = n+2 from e)
  | true =>
    have e' : @Eq Nat a n := Nat.succ.inj (Nat.succ.inj e)
    subst e'; exact hp ⟨0, Nat.one_pos⟩
theorem t3 : ¬ RuleDerivable Rev evinv := by
  intro h
  have hs : SubRS Rev Rev' := fun b => ⟨some b, by cases b <;> rfl⟩
  have h3 : Derivable Rev' 3 := closed (R := Rev') none () trivial (fun m => m.elim0)
  have h1 : Derivable Rev' 1 := (derivable_ext hs h).2 (1 : Nat) trivial (fun _ => h3)
  obtain ⟨i, a, _, e, _⟩ := inversion h1
  match i, a, e with
  | none, _, e => exact nomatch (show (3:Nat) = 1 from e)
  | some false, _, e => exact nomatch (show (0:Nat) = 1 from e)
  | some true, a, e => exact nomatch (Nat.succ.inj (show Nat.succ (Nat.succ a) = Nat.succ 0 from e))

#print axioms ruleInd
#print axioms inversion
#print axioms derivable_ext
#print axioms t1
#print axioms t2
#print axioms t3
