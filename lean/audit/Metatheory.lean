/-
Audit of chapter 0 (docs/00-1-first-layer.md and docs/00-2-second-layer.md). Not part of the `CurryHoward` library.
Run from `lean/`: `lake env lean audit/Metatheory.lean`

Part 1 takes the fundamental axioms and the stipulations of inductive definitions as hypotheses
about an abstract type of strings, and derives the theorems of §0.7 from them. The only
induction used is the axiom SI, except for Lean's induction on the number of arguments of a
constructor. SI is assumed for every Lean predicate. That the predicates used are given by
formulas of M is not checked.

Part 2 checks the steps of the proof of Theorem 0.26 for strings as lists of symbols: the
fundamental axioms, `cond`, inductive definitions, and the three forms of function
definition. It assumes of the earlier classes that membership can be decided and that they
split uniquely, and proves the same for the new classes. So the steps can be applied one
after another.

Not covered: the formulas and proofs of M themselves (Lemmas 0.24 and 0.25), and the sequence
of definitions as a whole.
-/

/-! ## Part 1. The theorems of §0.7, derived from the axioms and stipulations -/

/-- The fundamental axioms, without S4, which is a hypothesis of `equality_decidable`. -/
structure Strings where
  Str : Type
  Sym : Str → Prop
  e : Str
  app : Str → Str → Str
  s1a : ∀ x y z, app (app x y) z = app x (app y z)
  s1b : ∀ x, app e x = x
  s2 : ∀ x y u v, Sym x → Sym y → app x u = app y v → x = y ∧ u = v
  s3 : ∀ x u, Sym x → app x u ≠ e
  si : ∀ φ : Str → Prop, φ e → (∀ z x, Sym z → φ x → φ (app z x)) → ∀ x, φ x

namespace Strings
variable (M : Strings)

/-- Theorem 0.7. -/
theorem app_e (x : M.Str) : M.app x M.e = x := by
  refine M.si (fun x => M.app x M.e = x) (M.s1b _) ?_ x
  intro z x _ ih
  show M.app (M.app z x) M.e = _
  rw [M.s1a, ih]

/-- Theorem 0.8. -/
theorem first_symbol (x : M.Str) : x = M.e ∨ ∃ y z, M.Sym y ∧ x = M.app y z :=
  M.si (fun x => x = M.e ∨ ∃ y z, M.Sym y ∧ x = M.app y z) (.inl rfl)
    (fun z x hz _ => .inr ⟨z, x, hz, rfl⟩) x

/-- Theorem 0.10. -/
theorem equality_decidable (s4 : ∀ x y, M.Sym x → M.Sym y → x = y ∨ x ≠ y) :
    ∀ x y : M.Str, x = y ∨ x ≠ y := by
  refine M.si (fun x => ∀ y, x = y ∨ x ≠ y) ?_ ?_
  · intro y
    rcases M.first_symbol y with rfl | ⟨u, v, hu, rfl⟩
    · exact .inl rfl
    · exact .inr fun h => M.s3 u v hu h.symm
  · intro z x hz ih y
    rcases M.first_symbol y with rfl | ⟨u, v, hu, rfl⟩
    · exact .inr (M.s3 z x hz)
    · rcases s4 z u hz hu with rfl | hzu
      · rcases ih v with rfl | hxv
        · exact .inl rfl
        · exact .inr fun h => hxv (M.s2 _ _ _ _ hz hz h).2
      · exact .inr fun h => hzu (M.s2 _ _ _ _ hz hu h).1

/-- `t_1 … t_k`, and ε if `k` is 0. -/
def cat : (k : Nat) → (Fin k → M.Str) → M.Str
  | 0, _ => M.e
  | k + 1, t => M.app (t 0) (cat k fun i => t i.succ)

/-- Each `t_i` is a part of `t_1 … t_k`. -/
theorem part_cat : ∀ (k : Nat) (t : Fin k → M.Str) (i : Fin k),
    ∃ u v, M.cat k t = M.app u (M.app (t i) v)
  | k + 1, t, i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · exact ⟨M.e, M.cat k fun i => t i.succ, (M.s1b _).symm⟩
    · obtain ⟨u, v, h⟩ := part_cat k (fun i => t i.succ) j
      refine ⟨M.app (t 0) u, v, ?_⟩
      show M.app (t 0) (M.cat k fun i => t i.succ) = _
      rw [h, M.s1a]

/-- Theorem 0.13. -/
theorem distinctness (c d : M.Str) (hc : M.Sym c) (hd : M.Sym d) (new : c ≠ d) (u v : M.Str) :
    M.app c u ≠ M.app d v := fun h => new (M.s2 _ _ _ _ hc hd h).1
end Strings

/-- Inductive definitions up to some point: `I` is the type of class marks other than Sym, `C`
    that of constructors, with their signatures. Sym is the class mark `none`. Earlier classes
    are included, with their own constructors. -/
structure Classes (M : Strings) where
  I : Type
  C : Type
  con : C → M.Str
  ar : C → Nat
  arg : (c : C) → Fin (ar c) → Option I
  res : C → I
  Cls : I → M.Str → Prop
  newSym : ∀ c, M.Sym (con c)
  new : ∀ c d, con c = con d → c = d
  formation : ∀ c t, (∀ i, (match arg c i with | none => M.Sym | some s => Cls s) (t i)) →
    Cls (res c) (M.app (con c) (M.cat _ t))
  exhaustion : ∀ s x, Cls s x → ∃ c t, s = res c ∧ x = M.app (con c) (M.cat _ t) ∧
    ∀ i, (match arg c i with | none => M.Sym | some s => Cls s) (t i)

namespace Classes
variable {M : Strings} (D : Classes M)

/-- What a class mark denotes. -/
def P : Option D.I → M.Str → Prop
  | none => M.Sym
  | some s => D.Cls s

theorem exh (s : D.I) (x : M.Str) (h : D.Cls s x) : ∃ c t, s = D.res c ∧
    x = M.app (D.con c) (M.cat _ t) ∧ ∀ i, D.P (D.arg c i) (t i) := by
  obtain ⟨c, t, hs, hx, ht⟩ := D.exhaustion s x h
  refine ⟨c, t, hs, hx, fun i => ?_⟩
  have := ht i
  unfold P
  cases h : D.arg c i <;> rw [h] at this <;> exact this

/-- Lemma 0.11. -/
theorem not_empty (s : Option D.I) : ¬ D.P s M.e := by
  intro h
  cases s with
  | none => exact M.s3 _ M.e h (M.s1b _)
  | some s =>
    obtain ⟨c, t, _, hx, _⟩ := D.exh s _ h
    exact M.s3 _ _ (D.newSym c) hx.symm

/-- Theorem 0.12. The formula for `Sym` or for an earlier class may be taken to be true. -/
theorem structuralInduction (φ : Option D.I → M.Str → Prop) (h0 : ∀ x, M.Sym x → φ none x)
    (step : ∀ c t, (∀ i, D.P (D.arg c i) (t i)) → (∀ i, φ (D.arg c i) (t i)) →
      φ (some (D.res c)) (M.app (D.con c) (M.cat _ t))) :
    ∀ s x, D.P s x → φ s x := by
  have key : ∀ w x u v s, w = M.app u (M.app x v) → D.Cls s x → φ (some s) x := by
    refine M.si (fun w => ∀ x u v s, w = M.app u (M.app x v) → D.Cls s x → φ (some s) x) ?_ ?_
    · intro x u v s hw hx
      obtain ⟨c, t, rfl, rfl, _⟩ := D.exh s x hx
      rcases M.first_symbol u with rfl | ⟨b, u', hb, rfl⟩
      · rw [M.s1b, M.s1a] at hw; exact absurd hw.symm (M.s3 _ _ (D.newSym c))
      · rw [M.s1a] at hw; exact absurd hw.symm (M.s3 _ _ hb)
    · intro z w hz ih x u v s hw hx
      rcases M.first_symbol u with rfl | ⟨b, u', hb, rfl⟩
      · obtain ⟨c, t, rfl, rfl, ht⟩ := D.exh s x hx
        rw [M.s1b, M.s1a] at hw
        obtain ⟨_, hw⟩ := M.s2 _ _ _ _ hz (D.newSym c) hw
        refine step c t ht fun i => ?_
        have hi := ht i
        cases hs : D.arg c i with
        | none => rw [hs] at hi; exact h0 _ hi
        | some s' =>
          rw [hs] at hi
          obtain ⟨p, q, hpq⟩ := M.part_cat _ t i
          refine ih _ p (M.app q v) _ ?_ hi
          rw [hw, hpq, M.s1a, M.s1a]
      · rw [M.s1a] at hw
        exact ih x u' v s (M.s2 _ _ _ _ hz hb hw).2 hx
  intro s x hx
  cases s with
  | none => exact h0 x hx
  | some s => exact key x x M.e M.e s (by rw [M.app_e, M.s1b]) hx

theorem split_cat : ∀ (k : Nat) (t u : Fin k → M.Str) (a b : M.Str),
    (∀ i p q, M.app (t i) p = M.app (u i) q → t i = u i ∧ p = q) →
    M.app (M.cat k t) a = M.app (M.cat k u) b → t = u ∧ a = b
  | 0, t, u, a, b, _, h => by
    refine ⟨funext fun i => i.elim0, ?_⟩
    simpa [Strings.cat, M.s1b] using h
  | k + 1, t, u, a, b, hs, h => by
    simp only [Strings.cat, M.s1a] at h
    obtain ⟨h0, h⟩ := hs 0 _ _ h
    obtain ⟨h1, h⟩ := split_cat k _ _ _ _ (fun i => hs i.succ) h
    exact ⟨funext fun i => Fin.cases h0 (fun j => congrFun h1 j) i, h⟩

/-- Corollary 0.15: Theorem 0.14 with all inductive definitions taken together as one, so that
    it has no premises. The form with premises, for one definition, is `new_split` in Part 2. -/
theorem uniqueSplitting : ∀ s x, D.P s x → ∀ y u v, D.P s y → M.app x u = M.app y v →
    x = y ∧ u = v := by
  refine D.structuralInduction
    (fun s x => ∀ y u v, D.P s y → M.app x u = M.app y v → x = y ∧ u = v)
    (fun x hx y u v hy h => M.s2 _ _ _ _ hx hy h) ?_
  intro c t _ ih y a b hy h
  obtain ⟨d, u, _, rfl, hu⟩ := D.exh _ y hy
  rw [M.s1a, M.s1a] at h
  obtain ⟨hcd, h⟩ := M.s2 _ _ _ _ (D.newSym c) (D.newSym d) h
  cases D.new c d hcd
  obtain ⟨rfl, hab⟩ := split_cat _ t u a b (fun i p q => ih i (u i) p q (hu i)) h
  exact ⟨rfl, hab⟩

/-- Theorem 0.16, with the premises given by `uniqueSplitting`. -/
theorem injectivity (c : D.C) (t u : Fin (D.ar c) → M.Str) (ht : ∀ i, D.P (D.arg c i) (t i))
    (hu : ∀ i, D.P (D.arg c i) (u i))
    (h : M.app (D.con c) (M.cat _ t) = M.app (D.con c) (M.cat _ u)) : t = u := by
  have h := (M.s2 _ _ _ _ (D.newSym c) (D.newSym c) h).2
  exact (split_cat _ t u M.e M.e
    (fun i p q => D.uniqueSplitting _ _ (ht i) _ p q (hu i)) (by rw [h])).1
end Classes

/-- The definitions of N, + and len, as hypotheses about new marks. -/
structure Numbers (M : Strings) where
  Z : M.Str
  S : M.Str
  N : M.Str → Prop
  newZ : M.Sym Z
  newS : M.Sym S
  new : Z ≠ S
  formZ : N Z
  formS : ∀ x, N x → N (M.app S x)
  exh : ∀ y, N y → y = Z ∨ ∃ x, N x ∧ y = M.app S x
  add : M.Str → M.Str → M.Str
  addZ : ∀ m, N m → add m Z = m
  addS : ∀ m n, N m → N n → add m (M.app S n) = M.app S (add m n)
  addO : ∀ m n, ¬ (N m ∧ N n) → add m n = M.e
  len : M.Str → M.Str
  lenE : len M.e = Z
  lenS : ∀ z x, M.Sym z → len (M.app z x) = M.app S (len x)

namespace Numbers
variable {M : Strings} (A : Numbers M)

/-- Theorem 0.17, part 1. -/
theorem induction (φ : M.Str → Prop) (h0 : φ A.Z)
    (hS : ∀ n, A.N n → φ n → φ (M.app A.S n)) : ∀ n, A.N n → φ n := by
  refine M.si _ ?_ ?_
  · intro h
    rcases A.exh _ h with h | ⟨n, _, h⟩
    · exact absurd (by rw [M.app_e]; exact h.symm) (M.s3 A.Z M.e A.newZ)
    · exact absurd h.symm (M.s3 _ _ A.newS)
  · intro z x hz ih h
    rcases A.exh _ h with h' | ⟨n, hn, h'⟩
    · rw [h']; exact h0
    · rw [h']
      obtain ⟨_, rfl⟩ := M.s2 _ _ _ _ hz A.newS h'
      exact hS _ hn (ih hn)

/-- Part 2. -/
theorem succ_ne_zero (n : M.Str) : M.app A.S n ≠ A.Z := fun h =>
  M.distinctness A.S A.Z A.newS A.newZ (fun h => A.new h.symm) n M.e (h.trans (M.app_e _).symm)

/-- Part 3. -/
theorem succ_inj (m n : M.Str) (h : M.app A.S m = M.app A.S n) : m = n :=
  (M.s2 _ _ _ _ A.newS A.newS h).2

/-- Part 4. -/
theorem add_N (m : M.Str) (hm : A.N m) : ∀ n, A.N n → A.N (A.add m n) :=
  A.induction _ (by rw [A.addZ m hm]; exact hm)
    fun n hn ih => by rw [A.addS m n hm hn]; exact A.formS _ ih

/-- Part 5. -/
theorem len_N : ∀ x, A.N (A.len x) :=
  M.si _ (by rw [A.lenE]; exact A.formZ)
    fun z x hz ih => by rw [A.lenS z x hz]; exact A.formS _ ih

/-! The examples about functions meant for certain classes, §0.5.3.8 and §0.5.3.9, and Lemma 0.18. -/

theorem e_not_N : ¬ A.N M.e := fun h => by
  rcases A.exh _ h with h | ⟨n, _, h⟩
  · exact M.s3 A.Z M.e A.newZ (by rw [M.app_e]; exact h.symm)
  · exact M.s3 _ _ A.newS h.symm

theorem S_not_N : ¬ A.N A.S := fun h => by
  rcases A.exh _ h with h | ⟨n, hn, h⟩
  · exact A.new h.symm
  · have := (M.s2 A.S A.S M.e n A.newS A.newS (by rw [M.app_e]; exact h)).2
    exact A.e_not_N (this ▸ hn)

theorem outside_passed_on : A.add (A.add A.Z M.e) (M.app A.S A.Z) = M.e := by
  rw [A.addO A.Z M.e fun h => A.e_not_N h.2]
  exact A.addO _ _ fun h => A.e_not_N h.1

theorem zero_add : ∀ n, A.N n → A.add A.Z n = n :=
  A.induction _ (A.addZ _ A.formZ) fun n hn ih => by rw [A.addS _ n A.formZ hn, ih]

theorem zero_add_S : A.add A.Z A.S = M.e ∧ M.e ≠ A.S :=
  ⟨A.addO _ _ fun h => A.S_not_N h.2, fun h => M.s3 A.S M.e A.newS (by rw [M.app_e]; exact h.symm)⟩

/-- Lemma 0.18, part 1. -/
theorem N_rest_zero (x : M.Str) (h : A.N (M.app A.Z x)) : x = M.e := by
  rcases A.exh _ h with h | ⟨y, _, h⟩
  · exact (M.s2 _ _ _ _ A.newZ A.newZ (h.trans (M.app_e _).symm)).2
  · exact absurd (M.s2 _ _ _ _ A.newZ A.newS h).1 A.new

/-- Part 2. -/
theorem N_rest_succ (z x : M.Str) (hz : M.Sym z) (hzZ : z ≠ A.Z) (h : A.N (M.app z x)) :
    z = A.S ∧ A.N x := by
  rcases A.exh _ h with h | ⟨y, hy, h⟩
  · exact absurd (M.s2 _ _ _ _ hz A.newZ (h.trans (M.app_e _).symm)).1 hzZ
  · obtain ⟨hzS, hxy⟩ := M.s2 _ _ _ _ hz A.newS h
    exact ⟨hzS, hxy ▸ hy⟩

/-- Part 3. -/
theorem N_decided (s4 : ∀ x y, M.Sym x → M.Sym y → x = y ∨ x ≠ y) : ∀ x, A.N x ∨ ¬ A.N x := by
  refine M.si _ (.inr A.e_not_N) fun z x hz ih => ?_
  rcases M.equality_decidable s4 z A.Z with rfl | hzZ
  · rcases M.equality_decidable s4 x M.e with rfl | hx
    · exact .inl (by rw [M.app_e]; exact A.formZ)
    · exact .inr fun h => hx (A.N_rest_zero x h)
  · rcases M.equality_decidable s4 z A.S with rfl | hzS
    · rcases ih with hx | hx
      · exact .inl (A.formS x hx)
      · exact .inr fun h => hx (A.N_rest_succ _ x hz hzZ h).2
    · exact .inr fun h => hzS (A.N_rest_succ z x hz hzZ h).1

/-- Associativity for natural numbers. -/
theorem add_assoc_N (x m : M.Str) (hx : A.N x) (hm : A.N m) :
    ∀ n, A.N n → A.add (A.add x m) n = A.add x (A.add m n) :=
  A.induction _ (by rw [A.addZ _ (A.add_N x hx m hm), A.addZ m hm]) fun n hn ih => by
    rw [A.addS _ n (A.add_N x hx m hm) hn, A.addS m n hm hn,
      A.addS x _ hx (A.add_N m hm n hn), ih]

/-- Associativity for all strings, because ε is passed on. -/
theorem add_assoc (s4 : ∀ x y, M.Sym x → M.Sym y → x = y ∨ x ≠ y) (x m n : M.Str) :
    A.add (A.add x m) n = A.add x (A.add m n) := by
  have eL : ∀ n, A.add M.e n = M.e := fun n => A.addO _ _ fun h => A.e_not_N h.1
  have eR : ∀ x, A.add x M.e = M.e := fun x => A.addO _ _ fun h => A.e_not_N h.2
  rcases A.N_decided s4 x with hx | hx
  · rcases A.N_decided s4 m with hm | hm
    · rcases A.N_decided s4 n with hn | hn
      · exact A.add_assoc_N x m hx hm n hn
      · rw [A.addO _ n fun h => hn h.2, A.addO m n fun h => hn h.2, eR]
    · rw [A.addO x m fun h => hm h.2, A.addO m n fun h => hm h.1, eL, eR]
  · rcases A.N_decided s4 m with hm | hm
    · rcases A.N_decided s4 n with hn | hn
      · rw [A.addO x m fun h => hx h.1, eL, A.addO x _ fun h => hx h.1]
      · rw [A.addO x m fun h => hx h.1, eL, A.addO m n fun h => hn h.2, eR]
    · rw [A.addO x m fun h => hx h.1, eL, A.addO m n fun h => hm h.1, eR]
end Numbers

/-- The definitions of §0.7.5, and the axioms Ca and Cb, as hypotheses about new marks. `at` is a
    keyword of Lean, so the function mark is called `look` here. -/
structure Truth (M : Strings) extends Numbers M where
  cond : M.Str → M.Str → M.Str → M.Str → M.Str
  ca : ∀ x y u v, x = y → cond x y u v = u
  cb : ∀ x y u v, x ≠ y → cond x y u v = v
  p : M.Str
  imp : M.Str
  Form : M.Str → Prop
  newP : M.Sym p
  newImp : M.Sym imp
  diff : Z ≠ p ∧ S ≠ p ∧ Z ≠ imp ∧ S ≠ imp ∧ p ≠ imp
  formP : ∀ x, N x → Form (M.app p x)
  formImp : ∀ x y, Form x → Form y → Form (M.app (M.app imp x) y)
  exhForm : ∀ y, Form y → (∃ x, N x ∧ y = M.app p x) ∨
    ∃ x x', Form x ∧ Form x' ∧ y = M.app (M.app imp x) x'
  hd : M.Str → M.Str
  hdE : hd M.e = Z
  hdS : ∀ z x, M.Sym z → hd (M.app z x) = z
  tl : M.Str → M.Str
  tlE : tl M.e = M.e
  tlS : ∀ z x, M.Sym z → tl (M.app z x) = x
  look : M.Str → M.Str → M.Str
  lookZ : ∀ v, look v Z = hd v
  lookS : ∀ v m, N m → look v (M.app S m) = look (tl v) m
  lookO : ∀ v n, ¬ N n → look v n = M.e
  tr : M.Str → M.Str → M.Str
  trP : ∀ v n, N n → tr v (M.app p n) = look v n
  trImp : ∀ v x y, Form x → Form y →
    tr v (M.app (M.app imp x) y) = cond (tr v x) S (tr v y) S
  trO : ∀ v x, ¬ Form x → tr v x = M.e

namespace Truth
variable {M : Strings} (A : Truth M)

/-- Theorem 0.20. -/
theorem implication (s4 : ∀ x y, M.Sym x → M.Sym y → x = y ∨ x ≠ y) (v x y : M.Str)
    (hx : A.Form x) (hy : A.Form y) :
    A.tr v (M.app (M.app A.imp x) y) = A.S ↔ (A.tr v x = A.S → A.tr v y = A.S) := by
  rw [A.trImp v x y hx hy]
  rcases M.equality_decidable s4 (A.tr v x) A.S with h | h
  · rw [A.ca _ _ _ _ h]
    exact ⟨fun h' _ => h', fun h' => h' h⟩
  · rw [A.cb _ _ _ _ h]
    exact ⟨fun _ h' => absurd h' h, fun _ => rfl⟩

/-! The examples of §0.7.5, for the truth assignment S 0. -/

theorem hd_example : A.hd (M.app A.S A.Z) = A.S := A.hdS _ _ A.newS

theorem tl_example : A.tl (M.app A.S A.Z) = A.Z := A.tlS _ _ A.newS

theorem hd_Z : A.hd A.Z = A.Z := by
  have h := A.hdS A.Z M.e A.newZ
  rwa [M.app_e] at h

theorem look_example : A.look (M.app A.S A.Z) (M.app A.S A.Z) = A.Z := by
  rw [A.lookS _ _ A.formZ, A.tl_example, A.lookZ, A.hd_Z]

/-- There is no position 2. -/
theorem look_past_end : A.look (M.app A.S A.Z) (M.app A.S (M.app A.S A.Z)) = A.Z := by
  have h : A.tl A.Z = M.e := by
    have h := A.tlS A.Z M.e A.newZ
    rwa [M.app_e] at h
  rw [A.lookS _ _ (A.formS _ A.formZ), A.tl_example, A.lookS _ _ A.formZ, h, A.lookZ, A.hdE]

theorem tr_p0 : A.tr (M.app A.S A.Z) (M.app A.p A.Z) = A.S := by
  rw [A.trP _ _ A.formZ, A.lookZ, A.hd_example]

theorem tr_p1 : A.tr (M.app A.S A.Z) (M.app (M.app A.p A.S) A.Z) = A.Z := by
  rw [M.s1a, A.trP _ _ (A.formS _ A.formZ), A.look_example]

theorem tr_imp_false : A.tr (M.app A.S A.Z)
    (M.app (M.app A.imp (M.app A.p A.Z)) (M.app (M.app A.p A.S) A.Z)) = A.Z := by
  have h1 : A.Form (M.app (M.app A.p A.S) A.Z) := by
    rw [M.s1a]; exact A.formP _ (A.formS _ A.formZ)
  rw [A.trImp _ _ _ (A.formP _ A.formZ) h1, A.ca _ _ _ _ A.tr_p0, A.tr_p1]

theorem tr_imp_true : A.tr (M.app A.S A.Z)
    (M.app (M.app A.imp (M.app (M.app A.p A.S) A.Z)) (M.app A.p A.Z)) = A.S := by
  have h1 : A.Form (M.app (M.app A.p A.S) A.Z) := by
    rw [M.s1a]; exact A.formP _ (A.formS _ A.formZ)
  rw [A.trImp _ _ _ h1 (A.formP _ A.formZ), A.cb _ _ _ _ (by rw [A.tr_p1]; exact A.new)]
end Truth

/-! ## Part 2. The steps of the proof of Theorem 0.26 -/

namespace Model
variable {C : Type}  -- symbols

def IsSym (a : List C) : Prop := ∃ c, a = [c]

/-- The fundamental axioms are true for lists of symbols. -/
def strings (C : Type) : Strings where
  Str := List C
  Sym := IsSym
  e := []
  app := (· ++ ·)
  s1a := List.append_assoc
  s1b _ := rfl
  s2 := by
    rintro _ _ u v ⟨c, rfl⟩ ⟨d, rfl⟩ h
    have h' := List.cons.inj h
    exact ⟨by rw [h'.1], h'.2⟩
  s3 := by rintro _ u ⟨c, rfl⟩ h; cases h
  si φ h0 h1 x := by
    induction x with
    | nil => exact h0
    | cons c x ih => exact h1 [c] x ⟨c, rfl⟩ ih

theorem s4 [DecidableEq C] (a b : List C) : IsSym a → IsSym b → a = b ∨ a ≠ b := by
  intro _ _
  by_cases h : a = b
  · exact .inl h
  · exact .inr h

/-- Exactly one function satisfies Ca and Cb. -/
theorem cond_unique [DecidableEq C] :
    ∃ f : List C → List C → List C → List C → List C,
      (∀ x y u v, (x = y → f x y u v = u) ∧ (x ≠ y → f x y u v = v)) ∧
      ∀ g : List C → List C → List C → List C → List C,
        (∀ x y u v, (x = y → g x y u v = u) ∧ (x ≠ y → g x y u v = v)) → g = f := by
  refine ⟨fun x y u v => if x = y then u else v, fun x y u v => ⟨fun h => ite_eq_left h,
    fun h => ite_eq_right h⟩, fun g hg => ?_⟩
  funext x y u v
  by_cases h : x = y
  · show _ = if x = y then u else v
    rw [ite_eq_left h, (hg x y u v).1 h]
  · show _ = if x = y then u else v
    rw [ite_eq_right h, (hg x y u v).2 h]

/-! ### An inductive definition. `E` are the earlier class marks with the classes `Q`, `I` the
new ones, and `K` the constructors, denoting different symbols. -/
structure Def (C E I : Type) where
  K : Type
  con : K → C
  new : ∀ c d, con c = con d → c = d
  ar : K → Nat
  arg : (c : K) → Fin (ar c) → E ⊕ I
  res : K → I

variable {E I : Type}

def cat : (k : Nat) → (Fin k → List C) → List C
  | 0, _ => []
  | k + 1, t => t 0 ++ cat k fun i => t i.succ

theorem length_le_cat : ∀ (k : Nat) (t : Fin k → List C) (i : Fin k),
    (t i).length ≤ (cat k t).length
  | k + 1, t, i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [cat]
    · have := length_le_cat k (fun i => t i.succ) j
      simp only [cat, List.length_append]; omega

/-- The condition in the proof: Formation from right to left, Exhaustion from left to right. -/
def Good (D : Def C E I) (Q : E → List C → Prop) (P : I → List C → Prop) : Prop :=
  ∀ i a, P i a ↔ ∃ c t, i = D.res c ∧ a = D.con c :: cat _ t ∧
    ∀ j, Sum.elim Q P (D.arg c j) (t j)

theorem good_iff (D : Def C E I) (Q : E → List C → Prop) (P : I → List C → Prop) :
    Good D Q P ↔
      (∀ c t, (∀ j, Sum.elim Q P (D.arg c j) (t j)) → P (D.res c) (D.con c :: cat _ t)) ∧
      (∀ i a, P i a → ∃ c t, i = D.res c ∧ a = D.con c :: cat _ t ∧
        ∀ j, Sum.elim Q P (D.arg c j) (t j)) := by
  constructor
  · exact fun h => ⟨fun c t ht => (h _ _).2 ⟨c, t, rfl, rfl, ht⟩, fun i a => (h i a).1⟩
  · rintro ⟨h1, h2⟩ i a
    refine ⟨h2 i a, ?_⟩
    rintro ⟨c, t, rfl, rfl, ht⟩
    exact h1 c t ht

/-- The classes, approximated for strings shorter than the first argument. -/
def stage (D : Def C E I) (Q : E → List C → Prop) : Nat → I → List C → Prop
  | 0 => fun _ _ => False
  | n + 1 => fun i a => ∃ c t, i = D.res c ∧ a = D.con c :: cat _ t ∧
      ∀ j, Sum.elim Q (stage D Q n) (D.arg c j) (t j)

theorem elim_congr {Q : E → List C → Prop} {P P' : I → List C → Prop} {a : List C}
    (h : ∀ i, P i a ↔ P' i a) (s : E ⊕ I) : Sum.elim Q P s a ↔ Sum.elim Q P' s a := by
  cases s with
  | inl e => exact Iff.rfl
  | inr i => exact h i

theorem step_congr (D : Def C E I) (Q : E → List C → Prop) (P P' : I → List C → Prop)
    (a : List C) (h : ∀ b, b.length < a.length → ∀ i, P i b ↔ P' i b) (i : I) :
    (∃ c t, i = D.res c ∧ a = D.con c :: cat _ t ∧ ∀ j, Sum.elim Q P (D.arg c j) (t j)) ↔
    (∃ c t, i = D.res c ∧ a = D.con c :: cat _ t ∧ ∀ j, Sum.elim Q P' (D.arg c j) (t j)) := by
  have short : ∀ (c : D.K) (t : Fin (D.ar c) → List C) j, a = D.con c :: cat _ t →
      (t j).length < a.length := by
    rintro c t j rfl
    exact Nat.lt_succ_of_le (length_le_cat _ t j)
  constructor
  · rintro ⟨c, t, hi, ha, ht⟩
    exact ⟨c, t, hi, ha, fun j => (elim_congr (h _ (short c t j ha)) _).1 (ht j)⟩
  · rintro ⟨c, t, hi, ha, ht⟩
    exact ⟨c, t, hi, ha, fun j => (elim_congr (h _ (short c t j ha)) _).2 (ht j)⟩

/-- At most one choice of classes satisfies Formation and Exhaustion. -/
theorem classes_unique (D : Def C E I) (Q : E → List C → Prop) (P P' : I → List C → Prop)
    (h : Good D Q P) (h' : Good D Q P') : ∀ a i, P i a ↔ P' i a := by
  have : ∀ n a, a.length < n → ∀ i, P i a ↔ P' i a := by
    intro n
    induction n with
    | zero => intro a ha; exact absurd ha (Nat.not_lt_zero _)
    | succ n ih =>
      intro a ha i
      rw [h i a, h' i a]
      exact step_congr D Q P P' a (fun b hb => ih b (by omega)) i
  exact fun a => this _ a (Nat.lt_succ_self _)

/-- There is such a choice. -/
theorem classes_exist (D : Def C E I) (Q : E → List C → Prop) : ∃ P, Good D Q P := by
  have stable : ∀ n m a, a.length < n → a.length < m → ∀ i, stage D Q n i a ↔ stage D Q m i a := by
    intro n
    induction n with
    | zero => intro m a h; exact absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      intro m a hn hm i
      cases m with
      | zero => exact absurd hm (Nat.not_lt_zero _)
      | succ m => exact step_congr D Q _ _ a (fun b hb => ih m b (by omega) (by omega)) i
  refine ⟨fun i a => stage D Q (a.length + 1) i a, fun i a => ?_⟩
  exact step_congr D Q _ _ a (fun b hb => stable _ _ b hb (Nat.lt_succ_self _)) i

/-- Unique splitting, as in Theorem 0.14. -/
def Splits (R : List C → Prop) : Prop :=
  ∀ x y u v, R x → R y → x ++ u = y ++ v → x = y ∧ u = v

theorem split_cat : ∀ (k : Nat) (t u : Fin k → List C) (a b : List C),
    (∀ j p q, t j ++ p = u j ++ q → t j = u j ∧ p = q) →
    cat k t ++ a = cat k u ++ b → t = u ∧ a = b
  | 0, _, _, _, _, _, h => ⟨funext fun j => j.elim0, h⟩
  | k + 1, t, u, a, b, hs, h => by
    simp only [cat, List.append_assoc] at h
    obtain ⟨h0, h⟩ := hs 0 _ _ h
    obtain ⟨h1, h⟩ := split_cat k _ _ _ _ (fun j => hs j.succ) h
    exact ⟨funext fun j => Fin.cases h0 (fun j => congrFun h1 j) j, h⟩

/-- Theorem 0.14: if the earlier classes split uniquely, so do the new ones. -/
theorem new_split (D : Def C E I) (Q : E → List C → Prop) (P : I → List C → Prop)
    (good : Good D Q P) (hQ : ∀ s, Splits (Q s)) : ∀ i, Splits (P i) := by
  have : ∀ n i x, x.length < n → ∀ y u v, P i x → P i y → x ++ u = y ++ v → x = y ∧ u = v := by
    intro n
    induction n with
    | zero => intro i x h; exact absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      intro i x hx y a b hPx hPy h
      obtain ⟨c, t, _, rfl, ht⟩ := (good i x).1 hPx
      obtain ⟨d, u, _, rfl, hu⟩ := (good i y).1 hPy
      obtain ⟨hcd, h⟩ := List.cons.inj h
      cases D.new c d hcd
      obtain ⟨rfl, hab⟩ := split_cat _ t u a b (fun j p q hpq => by
        have h1 := ht j
        have h2 := hu j
        have := length_le_cat _ t j
        simp only [List.length_cons] at hx
        cases hs : D.arg c j with
        | inl s => rw [hs] at h1 h2; exact hQ s _ _ _ _ h1 h2 hpq
        | inr i => rw [hs] at h1 h2; exact ih i (t j) (by omega) _ _ _ h1 h2 hpq) h
      exact ⟨rfl, hab⟩
  exact fun i x y u v hx hy h => this _ i x (Nat.lt_succ_self _) y u v hx hy h

/-- A string is built in at most one way: Theorems 0.13 and 0.16 for the new classes. -/
theorem built_unique (D : Def C E I) (Q : E → List C → Prop) (P : I → List C → Prop)
    (good : Good D Q P) (hQ : ∀ s, Splits (Q s)) (c : D.K) (t : Fin (D.ar c) → List C) (d : D.K)
    (u : Fin (D.ar d) → List C) (ht : ∀ j, Sum.elim Q P (D.arg c j) (t j))
    (hu : ∀ j, Sum.elim Q P (D.arg d j) (u j)) (h : D.con c :: cat _ t = D.con d :: cat _ u) :
    (⟨c, t⟩ : (c : D.K) × (Fin (D.ar c) → List C)) = ⟨d, u⟩ := by
  obtain ⟨hcd, h⟩ := List.cons.inj h
  cases D.new c d hcd
  obtain ⟨rfl, _⟩ := split_cat _ t u [] [] (fun j p q hpq => by
    have h1 := ht j
    have h2 := hu j
    cases hs : D.arg c j with
    | inl s => rw [hs] at h1 h2; exact hQ s _ _ _ _ h1 h2 hpq
    | inr i => rw [hs] at h1 h2; exact new_split D Q P good hQ i _ _ _ _ h1 h2 hpq)
    (by rw [List.append_nil, List.append_nil, h])
  rfl

/-- It can be decided whether `b` is `t_1 … t_k` with each `t_j` in a decided class. -/
theorem parts_decided : ∀ (k : Nat) (R : Fin k → List C → Prop) (b : List C),
    (∀ j a, a.length ≤ b.length → R j a ∨ ¬ R j a) →
    (∃ t, b = cat k t ∧ ∀ j, R j (t j)) ∨ ¬ ∃ t, b = cat k t ∧ ∀ j, R j (t j)
  | 0, R, [], _ => .inl ⟨fun j => j.elim0, rfl, fun j => j.elim0⟩
  | 0, R, _ :: _, _ => .inr fun ⟨_, h, _⟩ => nomatch h
  | k + 1, R, b, hR => by
    -- Try every place at which the first part may end.
    have try_upto : ∀ n, n ≤ b.length →
        (∃ m, m ≤ n ∧ R 0 (b.take m) ∧
          ∃ t, b.drop m = cat k t ∧ ∀ j : Fin k, R j.succ (t j)) ∨
        ¬ ∃ m, m ≤ n ∧ R 0 (b.take m) ∧
          ∃ t, b.drop m = cat k t ∧ ∀ j : Fin k, R j.succ (t j) := by
      have one : ∀ m, (R 0 (b.take m) ∧ ∃ t, b.drop m = cat k t ∧ ∀ j : Fin k, R j.succ (t j)) ∨
          ¬ (R 0 (b.take m) ∧ ∃ t, b.drop m = cat k t ∧ ∀ j : Fin k, R j.succ (t j)) := by
        intro m
        rcases hR 0 (b.take m) (by rw [List.length_take]; omega) with h | h
        · rcases parts_decided k (fun j => R j.succ) (b.drop m)
            (fun j a ha => hR j.succ a (by rw [List.length_drop] at ha; omega)) with h' | h'
          · exact .inl ⟨h, h'⟩
          · exact .inr fun hh => h' hh.2
        · exact .inr fun hh => h hh.1
      intro n
      induction n with
      | zero =>
        intro _
        rcases one 0 with h | h
        · exact .inl ⟨0, Nat.le_refl _, h⟩
        · refine .inr ?_
          rintro ⟨m, hm, hh⟩
          cases Nat.le_zero.1 hm
          exact h hh
      | succ n ih =>
        intro hn
        rcases ih (by omega) with ⟨m, hm, h⟩ | h
        · exact .inl ⟨m, by omega, h⟩
        · rcases one (n + 1) with h' | h'
          · exact .inl ⟨n + 1, Nat.le_refl _, h'⟩
          · refine .inr ?_
            rintro ⟨m, hm, hh⟩
            rcases Nat.lt_or_ge m (n + 1) with hl | hl
            · exact h ⟨m, by omega, hh⟩
            · cases Nat.le_antisymm hm hl
              exact h' hh
    rcases try_upto b.length (Nat.le_refl _) with ⟨m, _, h0, t, ht, hj⟩ | h
    · refine .inl ⟨fun j => Fin.cases (b.take m) t j, ?_, fun j => Fin.cases h0 hj j⟩
      show b = b.take m ++ cat k t
      rw [← ht, List.take_append_drop]
    · refine .inr ?_
      rintro ⟨t, hb, hj⟩
      refine h ⟨(t 0).length, ?_, ?_, fun j => t j.succ, ?_, fun j => hj j.succ⟩
      · rw [hb]; simp [cat]
      · rw [hb]; simpa [cat] using hj 0
      · rw [hb]; simp [cat]

/-- If membership in the earlier classes can be decided, so can membership in the new ones.
    `cs` is the list of the constructors. -/
theorem new_decided [DecidableEq C] [DecidableEq I] (D : Def C E I) (cs : List D.K)
    (all : ∀ c, c ∈ cs) (Q : E → List C → Prop) (P : I → List C → Prop) (good : Good D Q P)
    (hQ : ∀ s a, Q s a ∨ ¬ Q s a) : ∀ i a, P i a ∨ ¬ P i a := by
  have : ∀ n a, a.length < n → ∀ i, P i a ∨ ¬ P i a := by
    intro n
    induction n with
    | zero => intro a h; exact absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      intro a ha i
      have one : ∀ c, (∃ t, i = D.res c ∧ a = D.con c :: cat _ t ∧
            ∀ j, Sum.elim Q P (D.arg c j) (t j)) ∨
          ¬ ∃ t, i = D.res c ∧ a = D.con c :: cat _ t ∧ ∀ j, Sum.elim Q P (D.arg c j) (t j) := by
        intro c
        by_cases hi : i = D.res c
        · cases a with
          | nil => exact .inr fun ⟨_, _, h, _⟩ => nomatch h
          | cons z b =>
            by_cases hz : z = D.con c
            · rcases parts_decided _ (fun j => Sum.elim Q P (D.arg c j)) b (fun j a' ha' => by
                simp only [List.length_cons] at ha
                cases D.arg c j with
                | inl s => exact hQ s a'
                | inr i' => exact ih a' (by omega) i') with ⟨t, hb, ht⟩ | h
              · exact .inl ⟨t, hi, by rw [hz, hb], ht⟩
              · exact .inr fun ⟨t, _, hb, ht⟩ => h ⟨t, (List.cons.inj hb).2, ht⟩
            · exact .inr fun ⟨_, _, h, _⟩ => hz (List.cons.inj h).1
        · exact .inr fun ⟨_, h, _⟩ => hi h
      have some_of : ∀ l : List D.K,
          (∃ c, c ∈ l ∧ ∃ t, i = D.res c ∧ a = D.con c :: cat _ t ∧
            ∀ j, Sum.elim Q P (D.arg c j) (t j)) ∨
          ¬ ∃ c, c ∈ l ∧ ∃ t, i = D.res c ∧ a = D.con c :: cat _ t ∧
            ∀ j, Sum.elim Q P (D.arg c j) (t j) := by
        intro l
        induction l with
        | nil => exact .inr fun ⟨_, h, _⟩ => nomatch h
        | cons c l ihl =>
          rcases one c with h | h
          · exact .inl ⟨c, List.mem_cons_self, h⟩
          · rcases ihl with ⟨d, hd, h'⟩ | h'
            · exact .inl ⟨d, List.mem_cons_of_mem _ hd, h'⟩
            · refine .inr ?_
              rintro ⟨d, hd, hh⟩
              rcases List.mem_cons.1 hd with rfl | hd
              · exact h hh
              · exact h' ⟨d, hd, hh⟩
      rcases some_of cs with ⟨c, _, h⟩ | h
      · exact .inl ((good i a).2 ⟨c, h⟩)
      · exact .inr fun hP => by
          obtain ⟨c, hc⟩ := (good i a).1 hP
          exact h ⟨c, all c, hc⟩
  exact fun i a => this _ a (Nat.lt_succ_self _) i

/-! ### Function definitions. Each form is treated first without classes of parameters, when `δ`
is left out, and then with them. -/

/-- An explicit definition: exactly one function has the values of `e`. -/
theorem explicit {A : Type} (e : A → List C) : ∃ f : A → List C, (∀ y, f y = e y) ∧
    ∀ g : A → List C, (∀ y, g y = e y) → g = f :=
  ⟨e, fun _ => rfl, fun _ h => funext h⟩

/-- The same, where `δ` says that the parameters are in their classes. -/
theorem explicit_classes {A : Type} (δ : A → Prop) [DecidablePred δ] (e : A → List C) :
    let sol := fun f : A → List C => (∀ y, δ y → f y = e y) ∧ ∀ y, ¬ δ y → f y = []
    ∃ f, sol f ∧ ∀ g, sol g → g = f := by
  refine ⟨fun y => if δ y then e y else [],
    ⟨fun y h => ite_eq_left h, fun y h => ite_eq_right h⟩, ?_⟩
  intro g hg
  funext y
  by_cases h : δ y
  · rw [hg.1 y h, ite_eq_left h]
  · rw [hg.2 y h, ite_eq_right h]

/-! ### Recursion. A right-hand side, after its recursive calls are evaluated one by one from the
inside out: finitely many calls, whose parameters may depend on the values of earlier calls. -/
inductive Rhs (C A : Type) (k : Nat)
  | ret (v : List C)
  | call (i : Fin k) (y : A) (next : List C → Rhs C A k)

def eval {A : Type} {k : Nat} (r : Fin k → A → List C) : Rhs C A k → List C
  | .ret v => v
  | .call i y next => eval r (next (r i y))

/-- Recursion on strings: exactly one function satisfies (Empty) and (Symbol). `A` is the type of
    the lists of the other arguments. -/
theorem string_recursion {A : Type} (e0 : A → List C) (e1 : A → C → List C → Rhs C A 1) :
    ∃ f : A → List C → List C,
      ((∀ y, f y [] = e0 y) ∧
        ∀ y z x, f y (z :: x) = eval (fun _ y' => f y' x) (e1 y z x)) ∧
      ∀ g : A → List C → List C, (∀ y, g y [] = e0 y) →
        (∀ y z x, g y (z :: x) = eval (fun _ y' => g y' x) (e1 y z x)) → ∀ x y, g y x = f y x := by
  let F : List C → A → List C := fun x =>
    List.rec e0 (fun z x r y => eval (fun _ y' => r y') (e1 y z x)) x
  refine ⟨fun y x => F x y, ⟨fun _ => rfl, fun _ _ _ => rfl⟩, ?_⟩
  intro g h0 h1 x
  induction x with
  | nil => exact h0
  | cons z x ih =>
    intro y
    rw [h1]
    exact congrArg (fun r => eval r (e1 y z x)) (funext fun _ => funext ih)

/-- The same, where `δ` says that the parameters are in their classes. -/
theorem string_recursion_classes {A : Type} (δ : A → Prop) [DecidablePred δ] (e0 : A → List C)
    (e1 : A → C → List C → Rhs C A 1) :
    let sol := fun f : A → List C → List C =>
      (∀ y, δ y → f y [] = e0 y) ∧
      (∀ y z x, δ y → f y (z :: x) = eval (fun _ y' => f y' x) (e1 y z x)) ∧
      (∀ y x, ¬ δ y → f y x = [])
    ∃ f, sol f ∧ ∀ g, sol g → ∀ x y, g y x = f y x := by
  intro sol
  obtain ⟨f, ⟨f0, f1⟩, uniq⟩ := string_recursion (fun y => if δ y then e0 y else [])
    (fun y z x => if δ y then e1 y z x else .ret [])
  refine ⟨f, ⟨fun y h => ?_, fun y z x h => ?_, fun y x h => ?_⟩, fun g hg => uniq g ?_ ?_⟩
  · rw [f0, ite_eq_left h]
  · rw [f1, ite_eq_left h]
  · cases x with
    | nil => rw [f0, ite_eq_right h]
    | cons z x => rw [f1, ite_eq_right h]; rfl
  · intro y
    by_cases h : δ y
    · rw [hg.1 y h, ite_eq_left h]
    · rw [hg.2.2 y _ h, ite_eq_right h]
  · intro y z x
    by_cases h : δ y
    · rw [hg.2.1 y z x h, ite_eq_left h]
    · rw [hg.2.2 y _ h, ite_eq_right h]; rfl

/-- `a` is built by the constructor `p.1` from the strings `p.2`. -/
def Built (D : Def C E I) (Q : E → List C → Prop) (P : I → List C → Prop) (i : I) (a : List C)
    (p : (c : D.K) × (Fin (D.ar c) → List C)) : Prop :=
  i = D.res p.1 ∧ a = D.con p.1 :: cat _ p.2 ∧ ∀ j, Sum.elim Q P (D.arg p.1 j) (p.2 j)

open Classical in
/-- The values of the functions, approximated for strings shorter than `n`. The parts of `a` are
    picked with Lean's choice. In the text they are found by trying finitely many ways. -/
noncomputable def value {A : Type} (D : Def C E I) (Q : E → List C → Prop)
    (P : I → List C → Prop) (e : (c : D.K) → A → (Fin (D.ar c) → List C) → Rhs C A (D.ar c)) :
    Nat → I → A → List C → List C
  | 0 => fun _ _ _ => []
  | n + 1 => fun i y a =>
    if h : ∃ p, Built D Q P i a p then
      eval (fun j y' => (D.arg h.choose.1 j).elim (fun _ => []) fun i =>
        value D Q P e n i y' (h.choose.2 j)) (e h.choose.1 y h.choose.2)
    else []

/-- Structural recursion: exactly one family of functions satisfies (Constructor) and (Outside).
    `dec` is proved in `new_decided`, and unique splitting of the earlier classes is assumed. A
    call `(j, y)` in `e c` belongs to the argument `x_j`, whose class mark must be a new one. -/
theorem structural_recursion {A : Type} (D : Def C E I) (Q : E → List C → Prop)
    (P : I → List C → Prop) (good : Good D Q P) (dec : ∀ i a, P i a ∨ ¬ P i a)
    (hQ : ∀ s, Splits (Q s))
    (e : (c : D.K) → A → (Fin (D.ar c) → List C) → Rhs C A (D.ar c)) :
    let sol := fun f : I → A → List C → List C =>
      (∀ c y t, (∀ j, Sum.elim Q P (D.arg c j) (t j)) →
        f (D.res c) y (D.con c :: cat _ t) =
          eval (fun j y' => (D.arg c j).elim (fun _ => []) fun i => f i y' (t j)) (e c y t)) ∧
      (∀ i y a, ¬ P i a → f i y a = [])
    ∃ f, sol f ∧ ∀ g, sol g → g = f := by
  intro sol
  have uniq := built_unique D Q P good hQ
  -- At most one solution.
  have unique : ∀ f g, sol f → sol g → ∀ n a, a.length < n → ∀ i y, f i y a = g i y a := by
    intro f g hf hg n
    induction n with
    | zero => intro a ha; exact absurd ha (Nat.not_lt_zero _)
    | succ n ih =>
      intro a ha i y
      rcases dec i a with h | h
      · obtain ⟨c, t, rfl, rfl, ht⟩ := (good i a).1 h
        rw [hf.1 c y t ht, hg.1 c y t ht]
        refine congrArg (fun r => eval r (e c y t)) (funext fun j => funext fun y' => ?_)
        cases D.arg c j with
        | inl _ => rfl
        | inr i =>
          refine ih (t j) ?_ i y'
          have := length_le_cat _ t j
          simp only [List.length_cons] at ha; omega
      · rw [hf.2 i y a h, hg.2 i y a h]
  let F := value D Q P e
  have Fc : ∀ n c y t, (∀ j, Sum.elim Q P (D.arg c j) (t j)) →
      F (n + 1) (D.res c) y (D.con c :: cat _ t) =
        eval (fun j y' => (D.arg c j).elim (fun _ => []) fun i => F n i y' (t j)) (e c y t) := by
    intro n c y t ht
    have h : ∃ p, Built D Q P (D.res c) (D.con c :: cat _ t) p := ⟨⟨c, t⟩, rfl, rfl, ht⟩
    have hs := h.choose_spec
    have hp : h.choose = ⟨c, t⟩ := uniq _ _ _ _ hs.2.2 ht hs.2.1.symm
    show value D Q P e (n + 1) _ _ _ = _
    rw [value]
    simp only [h, dite_true]
    rw [hp]
  have Fo : ∀ n i y a, ¬ P i a → F n i y a = [] := by
    intro n i y a h
    cases n with
    | zero => rfl
    | succ n =>
      have h' : ¬ ∃ p, Built D Q P i a p := by
        rintro ⟨⟨c, t⟩, hi, ha, ht⟩
        exact h ((good i a).2 ⟨c, t, hi, ha, ht⟩)
      show value D Q P e (n + 1) _ _ _ = _
      rw [value]
      simp only [h', dite_false]
  have stable : ∀ n m a, a.length < n → a.length < m → ∀ i y, F n i y a = F m i y a := by
    intro n
    induction n with
    | zero => intro m a h; exact absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      intro m a hn hm i y
      cases m with
      | zero => exact absurd hm (Nat.not_lt_zero _)
      | succ m =>
        rcases dec i a with h | h
        · obtain ⟨c, t, rfl, rfl, ht⟩ := (good i a).1 h
          rw [Fc n c y t ht, Fc m c y t ht]
          refine congrArg (fun r => eval r (e c y t)) (funext fun j => funext fun y' => ?_)
          cases D.arg c j with
          | inl _ => rfl
          | inr i =>
            have := length_le_cat _ t j
            simp only [List.length_cons] at hn hm
            exact ih m (t j) (by omega) (by omega) i y'
        · exact (Fo _ i y a h).trans (Fo _ i y a h).symm
  have hF : sol fun i y a => F (a.length + 1) i y a := by
    refine ⟨fun c y t ht => ?_, fun i y a h => Fo _ i y a h⟩
    refine (Fc _ c y t ht).trans ?_
    refine congrArg (fun r => eval r (e c y t)) (funext fun j => funext fun y' => ?_)
    cases D.arg c j with
    | inl _ => rfl
    | inr i =>
      have := length_le_cat _ t j
      exact stable _ _ (t j) (by simp only [List.length_cons]; omega) (Nat.lt_succ_self _) i y'
  exact ⟨_, hF, fun g hg => funext fun i => funext fun y => funext fun a =>
    unique g (fun i y a => F (a.length + 1) i y a) hg hF _ a (Nat.lt_succ_self _) i y⟩

/-- The same, where each `f i` has its own parameters and classes. `A` is a common type of lists of
    parameters, and `δ i` says which of them `f i` accepts: those of the right length, with the
    parameters in their classes. -/
theorem structural_recursion_classes {A : Type} (δ : I → A → Prop) [∀ i, DecidablePred (δ i)]
    (D : Def C E I) (Q : E → List C → Prop) (P : I → List C → Prop) (good : Good D Q P)
    (dec : ∀ i a, P i a ∨ ¬ P i a) (hQ : ∀ s, Splits (Q s))
    (e : (c : D.K) → A → (Fin (D.ar c) → List C) → Rhs C A (D.ar c)) :
    let sol := fun f : I → A → List C → List C =>
      (∀ c y t, δ (D.res c) y → (∀ j, Sum.elim Q P (D.arg c j) (t j)) →
        f (D.res c) y (D.con c :: cat _ t) =
          eval (fun j y' => (D.arg c j).elim (fun _ => []) fun i => f i y' (t j)) (e c y t)) ∧
      (∀ i y a, ¬ (δ i y ∧ P i a) → f i y a = [])
    ∃ f, sol f ∧ ∀ g, sol g → g = f := by
  intro sol
  obtain ⟨f, ⟨f1, f0⟩, uniq⟩ := structural_recursion D Q P good dec hQ
    (fun c y t => if δ (D.res c) y then e c y t else .ret [])
  refine ⟨f, ⟨fun c y t h ht => ?_, fun i y a h => ?_⟩, fun g hg => uniq g ⟨?_, ?_⟩⟩
  · rw [f1 c y t ht, ite_eq_left h]
  · rcases dec i a with hP | hP
    · obtain ⟨c, t, rfl, rfl, ht⟩ := (good i a).1 hP
      rw [f1 c y t ht, ite_eq_right fun hd => h ⟨hd, hP⟩]; rfl
    · exact f0 i y a hP
  · intro c y t ht
    by_cases h : δ (D.res c) y
    · rw [hg.1 c y t h ht, ite_eq_left h]
    · rw [hg.2 _ y _ fun hh => h hh.1, ite_eq_right h]; rfl
  · exact fun i y a h => hg.2 i y a fun hh => h hh.2
end Model

#print axioms Strings.equality_decidable
#print axioms Classes.not_empty
#print axioms Classes.structuralInduction
#print axioms Classes.uniqueSplitting
#print axioms Classes.injectivity
#print axioms Numbers.induction
#print axioms Numbers.add_N
#print axioms Numbers.len_N
#print axioms Numbers.outside_passed_on
#print axioms Numbers.zero_add
#print axioms Numbers.zero_add_S
#print axioms Numbers.N_decided
#print axioms Numbers.add_assoc
#print axioms Truth.implication
#print axioms Truth.look_past_end
#print axioms Truth.tr_imp_false
#print axioms Truth.tr_imp_true
#print axioms Model.strings
#print axioms Model.cond_unique
#print axioms Model.classes_unique
#print axioms Model.classes_exist
#print axioms Model.new_split
#print axioms Model.built_unique
#print axioms Model.new_decided
#print axioms Model.explicit
#print axioms Model.explicit_classes
#print axioms Model.string_recursion
#print axioms Model.string_recursion_classes
#print axioms Model.structural_recursion
#print axioms Model.structural_recursion_classes
