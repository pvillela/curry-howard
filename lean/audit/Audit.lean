/-
Audit of chapter 1, string core: unique splitting, unique classes and the parsing
counter, for arbitrary signatures. Not part of the `CurryHoward` library.
Run from `lean/`: `lake env lean audit/Audit.lean`
-/

/- Expressions exactly as in Definition 1.4: strings (lists) of constructor symbols.
   S = class symbols, C = constructor symbols, args/res = the signature of each constructor. -/
variable {S C : Type} {args : C → List S} {res : C → S}

mutual
inductive IsE (args : C → List S) (res : C → S) : S → List C → Prop
  | mk (c : C) (a : List C) (s : S) : IsA args res (args c) a → res c = s → IsE args res s (c :: a)
inductive IsA (args : C → List S) (res : C → S) : List S → List C → Prop
  | nil : IsA args res [] []
  | cons (s : S) (ss : List S) (t w : List C) :
      IsE args res s t → IsA args res ss w → IsA args res (s :: ss) (t ++ w)
end

mutual
/-- Lemma 1.11, unique splitting. -/
theorem splitE {s : S} {t : List C} : IsE args res s t → ∀ (u w v : List C),
    IsE args res s u → t ++ w = u ++ v → t = u ∧ w = v
  | .mk c a _ ha _, u, w, v, hu, h => by
    cases hu with
    | mk d b _ hb _ =>
      simp only [List.cons_append, List.cons.injEq] at h
      obtain ⟨hcd, h⟩ := h
      subst hcd
      obtain ⟨h1, h2⟩ := splitA ha b w v hb h
      exact ⟨by rw [h1], h2⟩
theorem splitA {ss : List S} {a : List C} : IsA args res ss a → ∀ (b w v : List C),
    IsA args res ss b → a ++ w = b ++ v → a = b ∧ w = v
  | .nil, b, w, v, hb, h => by cases hb; exact ⟨rfl, by simpa using h⟩
  | .cons s ss t a' ht ha, b, w, v, hb, h => by
    cases hb with
    | cons _ _ t' b' ht' hb' =>
      rw [List.append_assoc, List.append_assoc] at h
      obtain ⟨h1, h2⟩ := splitE ht t' (a' ++ w) (b' ++ v) ht' h
      obtain ⟨h3, h4⟩ := splitA ha b' w v hb' h2
      exact ⟨by rw [h1, h3], h4⟩
end

/-- Every expression has exactly one class. -/
theorem unique_class {s s' : S} {t : List C} (h : IsE args res s t) (h' : IsE args res s' t) :
    s = s' := by
  cases h with
  | mk c a _ _ e => cases h' with
    | mk _ _ _ _ e' => exact e.symm.trans e'

/-- F3: the argument list splits in only one way (first argument; the rest follow in turn). -/
theorem injective {s : S} {ss : List S} {t u a b : List C} (ht : IsE args res s t)
    (hu : IsE args res s u) (h : t ++ a = u ++ b) : t = u ∧ a = b := splitE ht u a b hu h

/-- The parsing counter. -/
def run (args : C → List S) : Nat → List C → Nat
  | n, [] => n
  | n, c :: w => run args (n - 1 + (args c).length) w

theorem run_append (n : Nat) (a b : List C) : run args n (a ++ b) = run args (run args n a) b := by
  induction a generalizing n with
  | nil => rfl
  | cons c a ih => exact ih _

mutual
/-- Claim (ii). -/
theorem afterE {s : S} {t : List C} : IsE args res s t → ∀ n, run args (n + 1) t = n
  | .mk c a _ ha _, n => by simpa [run] using afterA ha n
theorem afterA {ss : List S} {a : List C} : IsA args res ss a →
    ∀ n, run args (n + ss.length) a = n
  | .nil, n => rfl
  | .cons s ss t w ht hw, n => by
    rw [run_append, List.length_cons, ← Nat.add_assoc, afterE ht, afterA hw]
end

mutual
/-- Claim (i): before each symbol `c` of `t` is read the counter is at least `n + 1`. -/
theorem beforeE {s : S} {t : List C} : IsE args res s t → ∀ n p c q, t = p ++ c :: q →
    n + 1 ≤ run args (n + 1) p
  | .mk c a _ ha _, n, p, d, q, h => by
    cases p with
    | nil => exact Nat.le_refl _
    | cons e p =>
      simp only [List.cons_append, List.cons.injEq] at h
      obtain ⟨he, h⟩ := h
      subst he
      simpa [run] using beforeA ha n p d q h
theorem beforeA {ss : List S} {a : List C} : IsA args res ss a → ∀ n p c q, a = p ++ c :: q →
    n + 1 ≤ run args (n + ss.length) p
  | .nil, n, p, d, q, h => by simp at h
  | .cons s ss t w ht hw, n, p, d, q, h => by
    rw [List.length_cons, ← Nat.add_assoc]
    rcases List.append_eq_append_iff.1 h with ⟨r, h1, h2⟩ | ⟨r, h1, h2⟩
    · subst h1
      rw [run_append, afterE ht]
      exact beforeA hw n r d q h2
    · cases r with
      | nil =>
        simp only [List.append_nil] at h1
        subst h1
        rw [afterE ht]
        simpa [run] using beforeA hw n [] d q (by simpa using h2.symm)
      | cons e r =>
        have := beforeE ht (n + ss.length) p e r h1
        omega
end

#print axioms splitE
#print axioms unique_class
#print axioms afterE
#print axioms beforeE
