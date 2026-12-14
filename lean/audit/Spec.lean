/-
Audit of docs/archive/metalanguage-spec.md. Not part of the `CurryHoward` library.
Run from `lean/`: `lake env lean audit/Spec.lean`

Part 1 takes the assumptions about strings and classes as hypotheses about an abstract
type of strings, and derives string induction and structural induction from them. The
only induction used is induction on natural numbers.

Part 2 is a model of the central assumptions, for arbitrary signatures: strings are lists
of symbols. It treats one recursive definition at a time. It does not cover sequences of
definitions, case distinctions on a statement that has only been proved decidable, or
class symbols as strings. A clause of a recursive definition is a `Prog`. It makes finitely many recursive
calls, one after another, and later calls may depend on the values of earlier ones. So
calls may be nested, but a clause cannot quantify over the values of infinitely many calls.

Lean's `Nat` stands for the class of numerals. The audit does not measure the strength of
the metalanguage, since Lean is much stronger.
-/

namespace Derive

/-- The assumptions S1-S6, except S4, which is a hypothesis of `identity_decidable`. -/
structure Strings where
  Str : Type
  IsSym : Str → Prop
  e : Str
  app : Str → Str → Str
  assoc : ∀ u v w, app (app u v) w = app u (app v w)
  e_app : ∀ w, app e w = w
  app_e : ∀ w, app w e = w
  cancel : ∀ a b v w, IsSym a → IsSym b → app a v = app b w → a = b ∧ v = w
  app_ne : ∀ a v, IsSym a → app a v ≠ e
  split : ∀ v, v = e ∨ ∃ a u, IsSym a ∧ v = app a u
  len : Str → Nat
  len_e : len e = 0
  len_app : ∀ a v, IsSym a → len (app a v) = Nat.succ (len v)

variable (M : Strings)

/-- String induction. -/
theorem stringInduction (φ : M.Str → Prop) (h0 : φ M.e)
    (h1 : ∀ a v, M.IsSym a → φ v → φ (M.app a v)) : ∀ v, φ v := by
  have key : ∀ n v, M.len v = n → φ v := by
    intro n
    induction n with
    | zero =>
      intro v hv
      rcases M.split v with rfl | ⟨a, u, ha, rfl⟩
      · exact h0
      · rw [M.len_app a u ha] at hv; exact nomatch hv
    | succ n ih =>
      intro v hv
      rcases M.split v with rfl | ⟨a, u, ha, rfl⟩
      · rw [M.len_e] at hv; exact nomatch hv
      · rw [M.len_app a u ha] at hv
        exact h1 a u ha (ih u (Nat.succ.inj hv))
  exact fun v => key _ v rfl

/-- Any two strings are identical or not. -/
theorem identity_decidable (S4 : ∀ a b, M.IsSym a → M.IsSym b → a = b ∨ a ≠ b) :
    ∀ v w : M.Str, v = w ∨ v ≠ w := by
  refine stringInduction M (fun v => ∀ w, v = w ∨ v ≠ w) ?_ ?_
  · intro w
    rcases M.split w with rfl | ⟨b, u, hb, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr fun h => M.app_ne b u hb h.symm
  · intro a v ha ih w
    rcases M.split w with rfl | ⟨b, u, hb, rfl⟩
    · exact Or.inr (M.app_ne a v ha)
    · rcases S4 a b ha hb with rfl | hab
      · rcases ih u with rfl | hvu
        · exact Or.inl rfl
        · exact Or.inr fun h => hvu (M.cancel _ _ _ _ ha ha h).2
      · exact Or.inr fun h => hab (M.cancel _ _ _ _ ha hb h).1

/-- The concatenation `t_1 … t_k`. -/
def cat : (k : Nat) → (Fin k → M.Str) → M.Str
  | 0, _ => M.e
  | k+1, t => M.app (t 0) (cat k (fun i => t i.succ))

/-- Each `t_i` occurs in `t_1 … t_k`. -/
theorem occurs_cat : ∀ (k : Nat) (t : Fin k → M.Str) (i : Fin k),
    ∃ u w, cat M k t = M.app u (M.app (t i) w)
  | k+1, t, i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · exact ⟨M.e, cat M k (fun i => t i.succ), (M.e_app _).symm⟩
    · obtain ⟨u, w, h⟩ := occurs_cat k (fun i => t i.succ) j
      refine ⟨M.app (t 0) u, w, ?_⟩
      show M.app (t 0) (cat M k fun i => t i.succ) = _
      rw [h, M.assoc]

/-- Structural induction, for classes `Cls s` about which only exhaustion is assumed. The
    constructors are `con c`, with arity `ar c`, argument classes `arg c i` and result class
    `res c`. The statement `φ s` may be trivial for classes defined earlier. The proof shows
    by string induction on `v` that `φ` holds for every expression that occurs in `v`. -/
theorem structuralInduction {C S : Type} (con : C → M.Str) (ar : C → Nat)
    (arg : (c : C) → Fin (ar c) → S) (res : C → S) (Cls : S → M.Str → Prop)
    (sym : ∀ c, M.IsSym (con c))
    (exhaustion : ∀ s x, Cls s x → ∃ c t, s = res c ∧ x = M.app (con c) (cat M _ t) ∧
      ∀ i, Cls (arg c i) (t i))
    (φ : S → M.Str → Prop)
    (step : ∀ c t, (∀ i, Cls (arg c i) (t i)) → (∀ i, φ (arg c i) (t i)) →
      φ (res c) (M.app (con c) (cat M _ t))) : ∀ s x, Cls s x → φ s x := by
  have key : ∀ v u w s x, v = M.app u (M.app x w) → Cls s x → φ s x := by
    refine stringInduction M (fun v => ∀ u w s x, v = M.app u (M.app x w) → Cls s x → φ s x)
      ?_ ?_
    · intro u w s x hv hx
      obtain ⟨c, t, rfl, rfl, _⟩ := exhaustion s x hx
      rcases M.split u with rfl | ⟨b, u', hb, rfl⟩
      · rw [M.e_app, M.assoc] at hv
        exact absurd hv.symm (M.app_ne _ _ (sym c))
      · rw [M.assoc] at hv
        exact absurd hv.symm (M.app_ne _ _ hb)
    · intro a v ha ih u w s x hv hx
      rcases M.split u with rfl | ⟨b, u', hb, rfl⟩
      · obtain ⟨c, t, rfl, rfl, ht⟩ := exhaustion s x hx
        rw [M.e_app, M.assoc] at hv
        obtain ⟨_, hv⟩ := M.cancel _ _ _ _ ha (sym c) hv
        refine step c t ht (fun i => ?_)
        obtain ⟨p, q, hpq⟩ := occurs_cat M _ t i
        refine ih p (M.app q w) _ _ ?_ (ht i)
        rw [hv, hpq, M.assoc, M.assoc]
      · rw [M.assoc] at hv
        exact ih u' w s x (M.cancel _ _ _ _ ha hb hv).2 hx
  intro s x hx
  exact key _ M.e M.e s x (by rw [M.app_e, M.e_app]) hx

end Derive

namespace Spec
variable {C S : Type}          -- constructor symbols, class symbols

/-! ## S1-S6. `++` is concatenation and `List.length` is the length. -/
def IsSym (a : List C) : Prop := ∃ c, a = [c]
theorem S1 (u v w : List C) : (u ++ v) ++ w = u ++ (v ++ w) ∧ [] ++ w = w ∧ w ++ [] = w :=
  ⟨List.append_assoc u v w, rfl, List.append_nil w⟩
theorem S2 {a b v w : List C} : IsSym a → IsSym b → a ++ v = b ++ w → a = b ∧ v = w := by
  rintro ⟨c, rfl⟩ ⟨d, rfl⟩ h
  have h' := List.cons.inj h
  exact ⟨by rw [h'.1], h'.2⟩
theorem S3 {a v : List C} : IsSym a → a ++ v ≠ [] := by
  rintro ⟨c, rfl⟩ h; cases h
theorem S4 [DecidableEq C] {a b : List C} : IsSym a → IsSym b → a = b ∨ a ≠ b := by
  rintro ⟨c, rfl⟩ ⟨d, rfl⟩
  by_cases h : c = d
  · exact Or.inl (by rw [h])
  · exact Or.inr (fun e => h (List.cons.inj e).1)
theorem S5 : ∀ v : List C, v = [] ∨ ∃ a u, IsSym a ∧ v = a ++ u
  | [] => Or.inl rfl
  | c :: u => Or.inr ⟨[c], u, ⟨c, rfl⟩, rfl⟩
theorem S6 : ([] : List C).length = 0 ∧
    ∀ a v : List C, IsSym a → (a ++ v).length = Nat.succ v.length := by
  refine ⟨rfl, ?_⟩
  rintro _ v ⟨c, rfl⟩
  rfl

/-! ## Classes. `ar c` is the arity, `arg c i` the i-th argument class, `res c` the result class. -/
structure Sig (C S : Type) where
  ar : C → Nat
  arg : (c : C) → Fin (ar c) → S
  res : C → S
variable {σ : Sig C S}

/-- The concatenation `t_1 … t_k`. -/
def cat : (k : Nat) → (Fin k → List C) → List C
  | 0, _ => []
  | k+1, t => t 0 ++ cat k (fun i => t i.succ)

/-- The least family of predicates closed under the formation rule. -/
inductive Cls (σ : Sig C S) : S → List C → Prop
  | mk (c : C) (t : Fin (σ.ar c) → List C) : (∀ i, Cls σ (σ.arg c i) (t i)) →
      Cls σ (σ.res c) (c :: cat _ t)

/-- Formation. -/
theorem formation (c : C) (t : Fin (σ.ar c) → List C) (h : ∀ i, Cls σ (σ.arg c i) (t i)) :
    Cls σ (σ.res c) ([c] ++ cat _ t) := Cls.mk c t h

/-- Structural induction, proved here directly for the model. -/
theorem induction (φ : S → List C → Prop)
    (h : ∀ c t, (∀ i, Cls σ (σ.arg c i) (t i)) → (∀ i, φ (σ.arg c i) (t i)) →
      φ (σ.res c) ([c] ++ cat _ t)) : ∀ s t, Cls σ s t → φ s t := by
  intro s t ht
  induction ht with
  | mk c t ht ih => exact h c t ht ih

/-! ## Unique splitting, exhaustion (F1), F2 and F3 -/
theorem split_cat {k : Nat} : ∀ {t u : Fin k → List C} {v w : List C},
    (∀ i, ∀ a b, (t i) ++ a = (u i) ++ b → t i = u i ∧ a = b) →
    cat k t ++ v = cat k u ++ w → t = u ∧ v = w := by
  induction k with
  | zero => intro t u v w _ h; exact ⟨funext (fun i => i.elim0), h⟩
  | succ k ih =>
    intro t u v w hs h
    simp only [cat, List.append_assoc] at h
    obtain ⟨h0, h⟩ := hs 0 _ _ h
    obtain ⟨h1, h⟩ := ih (fun i => hs i.succ) h
    refine ⟨funext (fun i => ?_), h⟩
    refine Fin.cases h0 (fun j => congrFun h1 j) i

theorem split {s : S} {t : List C} (ht : Cls σ s t) :
    ∀ {s' u}, Cls σ s' u → ∀ v w, t ++ v = u ++ w → t = u ∧ v = w := by
  induction ht with
  | mk c t ht ih =>
    intro s' u hu v w h
    cases hu with
    | mk d u hu =>
      have h' := List.cons.inj h
      obtain ⟨hcd, h'⟩ := h'
      subst hcd
      obtain ⟨e, e'⟩ := split_cat (fun i a b => ih i (hu i) a b) h'
      exact ⟨by rw [e], e'⟩

theorem F1 {s t} (h : Cls σ s t) : ∃ c u, s = σ.res c ∧ t = [c] ++ cat _ u ∧
    ∀ i, Cls σ (σ.arg c i) (u i) := by
  cases h with
  | mk c u hu => exact ⟨c, u, rfl, rfl, hu⟩
theorem F2F3 {c d : C} {t : Fin (σ.ar c) → List C} {u : Fin (σ.ar d) → List C}
    (ht : ∀ i, Cls σ (σ.arg c i) (t i)) (hu : ∀ i, Cls σ (σ.arg d i) (u i))
    (h : [c] ++ cat _ t = [d] ++ cat _ u) : c = d ∧ HEq t u := by
  obtain ⟨hcd, h'⟩ := List.cons.inj h
  subst hcd
  have := split_cat (v := []) (w := []) (fun i a b => split (ht i) (hu i) a b) (by simpa using h')
  exact ⟨rfl, heq_of_eq this.1⟩
theorem unique_class {s s' t} (h : Cls σ s t) (h' : Cls σ s' t) : s = s' := by
  obtain ⟨c, u, rfl, rfl, _⟩ := F1 h
  obtain ⟨d, w, rfl, e, _⟩ := F1 h'
  rw [(List.cons.inj e).1]

/-! ## Recursion. `P` is the type of parameters, `V` the type of values, `k` the arity. -/
inductive Prog (P V : Type) (k : Nat) : Type
  | ret (v : V) : Prog P V k
  | call (p : P) (i : Fin k) (next : V → Prog P V k) : Prog P V k

variable {P V : Type}

mutual
/-- `Val σ e y t v`: the computation of `f(y, t)` ends with the value `v`. -/
inductive Val (σ : Sig C S) (e : (c : C) → P → (Fin (σ.ar c) → List C) → Prog P V (σ.ar c)) :
    P → List C → V → Prop
  | mk (c : C) (t : Fin (σ.ar c) → List C) (y : P) (v : V) :
      (∀ i, Cls σ (σ.arg c i) (t i)) → Run σ e (σ.ar c) t (e c y t) v →
      Val σ e y (c :: cat _ t) v
inductive Run (σ : Sig C S) (e : (c : C) → P → (Fin (σ.ar c) → List C) → Prog P V (σ.ar c)) :
    (k : Nat) → (Fin k → List C) → Prog P V k → V → Prop
  | ret (k : Nat) (t : Fin k → List C) (v : V) : Run σ e k t (.ret v) v
  | call (k : Nat) (t : Fin k → List C) (p : P) (i : Fin k) (next : V → Prog P V k) (w v : V) :
      Val σ e p (t i) w → Run σ e k t (next w) v → Run σ e k t (.call p i next) v
end

variable {e : (c : C) → P → (Fin (σ.ar c) → List C) → Prog P V (σ.ar c)}

/-- The clause for `c` holds. -/
theorem clause {c : C} {t : Fin (σ.ar c) → List C} {y : P} {v : V}
    (ht : ∀ i, Cls σ (σ.arg c i) (t i)) :
    Val σ e y (c :: cat _ t) v ↔ Run σ e _ t (e c y t) v := by
  refine ⟨fun h => ?_, Val.mk c t y v ht⟩
  generalize hT : c :: cat _ t = T at h
  cases h with
  | mk d u _ _ hu hr =>
    obtain ⟨hcd, htu⟩ := F2F3 ht hu hT
    subst hcd
    cases htu
    exact hr

theorem run_total {k : Nat} {t : Fin k → List C} (h : ∀ i y, ∃ v, Val σ e y (t i) v)
    (q : Prog P V k) : ∃ v, Run σ e k t q v := by
  induction q with
  | ret v => exact ⟨v, .ret k t v⟩
  | call p i next ih =>
    obtain ⟨w, hw⟩ := h i p
    obtain ⟨v, hv⟩ := ih w
    exact ⟨v, .call k t p i next w v hw hv⟩

theorem run_unique {k : Nat} {t : Fin k → List C}
    (h : ∀ i y v v', Val σ e y (t i) v → Val σ e y (t i) v' → v = v') (q : Prog P V k) :
    ∀ v v', Run σ e k t q v → Run σ e k t q v' → v = v' := by
  induction q with
  | ret v => intro a b ha hb; cases ha; cases hb; rfl
  | call p i next ih =>
    intro a b ha hb
    cases ha with
    | call _ _ _ _ _ w _ hw ha =>
      cases hb with
      | call _ _ _ _ _ w' _ hw' hb =>
        cases h i p w w' hw hw'
        exact ih w a b ha hb

/-- The recursion principle: `f(y, t)` has exactly one value. -/
theorem recursion {s : S} {t : List C} (h : Cls σ s t) :
    ∀ y, ∃ v, Val σ e y t v ∧ ∀ v', Val σ e y t v' → v' = v := by
  have total : ∀ y, ∃ v, Val σ e y t v := by
    induction h with
    | mk c t ht ih =>
      intro y
      obtain ⟨v, hv⟩ := run_total ih (e c y t)
      exact ⟨v, (clause ht).2 hv⟩
  have unique : ∀ y v v', Val σ e y t v → Val σ e y t v' → v = v' := by
    clear total
    induction h with
    | mk c t ht ih =>
      intro y v v' hv hv'
      exact run_unique ih _ v v' ((clause ht).1 hv) ((clause ht).1 hv')
  intro y
  obtain ⟨v, hv⟩ := total y
  exact ⟨v, hv, fun v' hv' => unique y v' v hv' hv⟩

/-- The class condition: if calls with values in the class `Q` lead to a value in `Q`,
    and parameters stay in the class `A`, then the values of `f` are in `Q`. -/
def Good (A : P → Prop) (Q : V → Prop) {k : Nat} : Prog P V k → Prop
  | .ret v => Q v
  | .call p _ next => A p ∧ ∀ w, Q w → Good A Q (next w)

theorem value_class {A : P → Prop} {Q : V → Prop}
    (he : ∀ c y t, A y → (∀ i, Cls σ (σ.arg c i) (t i)) → Good A Q (e c y t))
    {s : S} {t : List C} (h : Cls σ s t) : ∀ y v, A y → Val σ e y t v → Q v := by
  induction h with
  | mk c t ht ih =>
    intro y v hy hv
    have key : ∀ (q : Prog P V _), Good A Q q → ∀ v, Run σ e _ t q v → Q v := by
      intro q
      induction q with
      | ret w => intro hg v hr; cases hr; exact hg
      | call p i next ihq =>
        intro hg v hr
        cases hr with
        | call _ _ _ _ _ w _ hw hr => exact ihq w (hg.2 w (ih i p w hg.1 hw)) v hr
    exact key _ (he c y t hy ht) v ((clause ht).1 hv)

/-! ## Recursion on strings: the same principle for the clauses `f(y, ε)` and `f(y, a v)`. -/
def runS (g : P → V) : Prog P V 1 → V
  | .ret v => v
  | .call p _ next => runS g (next (g p))
def recS (e0 : P → V) (e1 : P → C → List C → Prog P V 1) : List C → P → V
  | [] => e0
  | a :: v => fun y => runS (recS e0 e1 v) (e1 y a v)
theorem recS_clauses (e0 : P → V) (e1 : P → C → List C → Prog P V 1) (y : P) (a : C)
    (v : List C) : recS e0 e1 [] y = e0 y ∧
      recS e0 e1 ([a] ++ v) y = runS (recS e0 e1 v) (e1 y a v) := ⟨rfl, rfl⟩
end Spec

#print axioms Derive.stringInduction
#print axioms Derive.identity_decidable
#print axioms Derive.structuralInduction
#print axioms Spec.S5
#print axioms Spec.S6
#print axioms Spec.F1
#print axioms Spec.induction
#print axioms Spec.F2F3
#print axioms Spec.unique_class
#print axioms Spec.recursion
#print axioms Spec.value_class
#print axioms Spec.recS_clauses
