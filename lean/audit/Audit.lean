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

/-- What is left of a string when reading starts with the counter at `n` and stops as
soon as the counter is 0. -/
def rest (args : C → List S) : Nat → List C → List C
  | _, [] => []
  | 0, c :: v => c :: v
  | n + 1, c :: v => rest args (n + (args c).length) v

theorem rest_zero (w : List C) : rest args 0 w = w := by cases w <;> rfl

mutual
/-- Correctness of parsing (§1.6): reading an expression `t` lowers the counter by 1. -/
theorem restE {s : S} {t : List C} : IsE args res s t → ∀ n w,
    rest args (n + 1) (t ++ w) = rest args n w
  | .mk c a _ ha _, n, w => by
    show rest args (n + (args c).length) (a ++ w) = rest args n w
    exact restA ha n w
theorem restA {ss : List S} {a : List C} : IsA args res ss a → ∀ n w,
    rest args (n + ss.length) (a ++ w) = rest args n w
  | .nil, _, _ => rfl
  | .cons s ss t b ht hb, n, w => by
    rw [List.append_assoc, List.length_cons, ← Nat.add_assoc, restE ht, restA hb]
end

/-- Reading with the counter at 1 stops exactly at the end of the expression. -/
theorem parse {s : S} {t : List C} (h : IsE args res s t) (w : List C) :
    rest args 1 (t ++ w) = w := (restE h 0 w).trans (rest_zero w)

#print axioms splitE
#print axioms unique_class
#print axioms parse
