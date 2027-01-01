set_option linter.deprecated false
set_option linter.unusedVariables false
/-!
# Check of the lemmas of chapters 1 and 2

Numbers, symbols and lists are defined anew here, so that no other facts about them are used than those
of §1.1. The names of the theorems are short. The comments say to which lemma of the book they belong.

This file is not quoted in the book, and `lake build` does not cover it. To check it, run this command
in the folder `lean`: `lake env lean audit/Chapters1And2.lean`

What it does not show: for Lemma 2.3, only the case in which `F` occurs once on the right side is
proved. For Lemmas 2.5 and 2.6, the equations of Definitions 2.4 to 2.6 are taken as given.
-/
namespace T
inductive N | z | s (k : N)
inductive L (α : Type) | e | c (p : α) (s : L α)
open N L
-- Lemma 1.1; `succInj` is part 2, proved with `pred` as in the book
def pred : N → N | z => z | s k => k
theorem succInj {j k : N} (h : s j = s k) : j = k := congrArg pred h
-- Definition 1.9, Lemma 1.2; `s1` is part 1 of Lemma 1.1
def add (j : N) : N → N | z => j | s k => s (add j k)
infixl:65 " ⊹ " => add
theorem s1 (k : N) : k = z ∨ ∃ l, k = s l := by cases k with | z => exact .inl rfl | s l => exact .inr ⟨l, rfl⟩
theorem s2 (k : N) : z ⊹ k = k := by induction k with | z => rfl | s k ih => exact congrArg s ih
theorem s3 (j k : N) : s j ⊹ k = s (j ⊹ k) := by induction k with | z => rfl | s k ih => exact congrArg s ih
theorem s4 (j k : N) : j ⊹ k = k ⊹ j := by
  induction k with | z => exact (s2 j).symm | s k ih => rw [s3]; exact congrArg s ih
theorem s5 (j k l : N) : (j ⊹ k) ⊹ l = j ⊹ (k ⊹ l) := by induction l with | z => rfl | s l ih => exact congrArg s ih
theorem s6 (j k l : N) (h : j ⊹ l = k ⊹ l) : j = k := by
  induction l with | z => exact h | s l ih => exact ih (succInj h)
-- Definition 1.10, Lemma 1.3
def le (j k : N) := ∃ i, k = j ⊹ i
def lt (j k : N) := le (s j) k
theorem o1a (k : N) : le z k := ⟨k, (s2 k).symm⟩
theorem o1b (k : N) : le k k := ⟨z, rfl⟩
theorem o1c (k : N) : lt k (s k) := ⟨z, rfl⟩
theorem o2 {j k l : N} : le j k → le k l → le j l := by
  rintro ⟨i, rfl⟩ ⟨i', rfl⟩; exact ⟨i ⊹ i', s5 _ _ _⟩
theorem o3 {j k i l : N} : le j k → le i l → le (j ⊹ i) (k ⊹ l) := by
  rintro ⟨a, rfl⟩ ⟨b, rfl⟩
  exact ⟨a ⊹ b, by rw [s5, s5, ← s5 a i b, s4 a i, s5 i a b]⟩
theorem o4a (j k : N) : le j k ∨ lt k j := by
  induction j with
  | z => exact .inl (o1a k)
  | s j ih =>
    rcases ih with ⟨i, h⟩ | h
    · rcases s1 i with rfl | ⟨i', rfl⟩
      · right; rw [h]; exact o1c j
      · left; exact ⟨i', by rw [h, s3]; rfl⟩
    · exact .inr (o2 h ⟨s z, rfl⟩)
theorem o4b {j k : N} : le j k → ¬ lt k j := by
  rintro ⟨i, h⟩ ⟨i', h'⟩
  have : z ⊹ k = s (i' ⊹ i) ⊹ k := by
    rw [s2, s3, s4 _ k, ← s5, ← s3, ← s3, ← h', ← h]
  exact absurd (s6 _ _ _ this) (by intro h; cases h)
theorem o5 {j k : N} : le j k → lt j k ∨ j = k := by
  rintro ⟨i, h⟩
  rcases s1 i with rfl | ⟨i', rfl⟩
  · exact .inr h.symm
  · exact .inl ⟨i', by rw [h, s3]; rfl⟩
theorem o6a (j : N) : ¬ lt j z := fun h => o4b (o1a j) h
theorem o6b {j k : N} : lt j (s k) → le j k := by
  rintro ⟨i, h⟩; rw [s3] at h; exact ⟨i, succInj h⟩
-- Lemma 1.3, part 3
theorem o3' (j k : N) : le (s j) (s k) ↔ le j k := by
  constructor
  · rintro ⟨i, h⟩; rw [s3] at h; exact ⟨i, succInj h⟩
  · rintro ⟨i, h⟩; exact ⟨i, by rw [s3, h]⟩
-- Lemma 1.6, parts 1 and 3
def cond {β : Type} : N → β → β → β | z, _, q => q | s _, p, _ => p
def leF : N → N → N | z, _ => s z | s j, k => cond k (leF j (pred k)) z
theorem leTest : ∀ j k, (leF j k = s z ∧ le j k) ∨ (leF j k = z ∧ ¬ le j k) := by
  intro j; induction j with
  | z => intro k; exact .inl ⟨rfl, o1a k⟩
  | s j ih => intro k; rcases s1 k with rfl | ⟨k', rfl⟩
              · exact .inr ⟨rfl, o6a j⟩
              · rcases ih k' with ⟨a, b⟩ | ⟨a, b⟩
                · exact .inl ⟨a, (o3' _ _).2 b⟩
                · exact .inr ⟨a, fun h => b ((o3' _ _).1 h)⟩
theorem eqOrder (j k : N) : j = k ↔ le j k ∧ ¬ lt j k :=
  ⟨by rintro rfl; exact ⟨o1b _, o4b (o1b _)⟩, fun ⟨a, b⟩ => (o5 a).resolve_left b⟩
-- Definition 1.13, Lemma 1.7
def max (j k : N) : N := cond (leF j k) k j
theorem maxL (j k : N) : le j (max j k) ∧ le k (max j k) := by
  unfold max
  rcases leTest j k with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a]
  · exact ⟨b, o1b k⟩
  · exact ⟨o1b j, o2 ⟨s z, rfl⟩ ((o4a j k).resolve_left b)⟩
-- lists
variable {α : Type}
def len : L α → N | e => z | c _ s' => s (len s')
def cat : L α → L α → L α | e, t => t | c p s', t => c p (cat s' t)
infixl:65 " ++' " => cat
-- Induction on lists (§1.1)
theorem listInd (P : L α → Prop) (h0 : P e) (h1 : ∀ p r, P r → P (c p r)) (r : L α) : P r := by
  induction r with | e => exact h0 | c p r ih => exact h1 p r ih
-- Definition 1.15, Lemma 1.8, proved as in the book
def fst : L α → α → α | e, q => q | c p _, _ => p
def tl : L α → L α | e => e | c _ r => r
theorem lForms (r : L α) : r = e ∨ ∃ p t, r = c p t :=
  listInd (fun r => r = e ∨ ∃ p t, r = c p t) (.inl rfl) (fun p r _ => .inr ⟨p, r, rfl⟩) r
theorem lDiff (h0 : ∀ k : N, s k ≠ z) (p : α) (r : L α) : c p r ≠ e := fun h => h0 (len r) (congrArg len h)
theorem lSplit {p q : α} {r t : L α} (h : c p r = c q t) : p = q ∧ r = t :=
  ⟨congrArg (fst · p) h, congrArg tl h⟩
theorem lSame (p q : α) (r t : L α) : c p r = c q t ↔ p = q ∧ r = t :=
  ⟨lSplit, by rintro ⟨rfl, rfl⟩; rfl⟩
-- Lemma 1.9
theorem c1 (s : L α) : s ++' e = s := by induction s with | e => rfl | c p s ih => exact congrArg (c p) ih
theorem c2 (r t u : L α) : (r ++' t) ++' u = r ++' (t ++' u) := by
  induction r with | e => rfl | c p s ih => exact congrArg (c p) ih
theorem c3 (r t : L α) : len (r ++' t) = len r ⊹ len t := by
  induction r with | e => exact (s2 _).symm | c p s ih => rw [len, s3, ← ih]; rfl
def cnt [DecidableEq α] (q : α) : L α → N | e => z | c p s' => if p = q then s (cnt q s') else cnt q s'
theorem c4 [DecidableEq α] (q : α) (r t : L α) : cnt q (r ++' t) = cnt q r ⊹ cnt q t := by
  induction r with
  | e => exact (s2 _).symm
  | c p r ih =>
    by_cases h : p = q
    · simp only [cat, cnt, if_pos h]; rw [ih, s3]
    · simp only [cat, cnt, if_neg h]; exact ih
theorem c5 {r t : L α} (h : r ++' t = e) : r = e ∧ t = e := by
  cases r with | e => exact ⟨rfl, h⟩ | c p r => cases h
theorem c6 (r t u : L α) (h : r ≠ e) : lt (len t) (len (r ++' t ++' u)) := by
  cases r with
  | e => exact (h rfl).elim
  | c p r => exact ⟨len r ⊹ len u, by rw [c3, c3, len, s3, s3, s3, s4 (len r), s5]⟩
theorem c7 [DecidableEq α] (q : α) (r t u : L α) (h : cnt q t ≠ z) : cnt q (r ++' t ++' u) ≠ z := by
  rcases s1 (cnt q t) with h0 | ⟨i, hi⟩
  · exact (h h0).elim
  · rw [c4, c4, hi]; intro h'; rw [add, s3] at h'; cases h'
-- Lemma 1.10
theorem last (r : L α) (h : r ≠ e) : ∃ t p, r = t ++' c p e := by
  induction r with
  | e => exact (h rfl).elim
  | c q r ih =>
    cases r with
    | e => exact ⟨e, q, rfl⟩
    | c q' r => obtain ⟨t, p, hh⟩ := ih (by intro h; cases h); exact ⟨c q t, p, congrArg (c q) hh⟩
theorem lastUniq : ∀ (t t' : L α) (p p' : α), t ++' c p e = t' ++' c p' e → t = t' ∧ p = p' := by
  intro t
  induction t with
  | e => intro t' p p' h; cases t' with
    | e => exact ⟨rfl, (L.c.inj h).1⟩
    | c q t1 => exact absurd (c5 (L.c.inj h).2.symm).2 (by intro h; cases h)
  | c q t1 ih => intro t' p p' h; cases t' with
    | e => exact absurd (c5 (L.c.inj h).2).2 (by intro h; cases h)
    | c q' t2 => obtain ⟨a, b⟩ := L.c.inj h; obtain ⟨a', b'⟩ := ih _ _ _ b; exact ⟨by rw [a, a'], b'⟩

-- Lemma 1.11
theorem endInd (P : L α → Prop) (h0 : P e) (h1 : ∀ r p, P r → P (r ++' c p e)) (r : L α) : P r :=
  listInd (fun t => ∀ u, P u → P (u ++' t)) (fun u h => (c1 u).symm ▸ h)
    (fun p t ih u h => by have := ih _ (h1 u p h); rw [c2] at this; exact this) r e h0
-- Lemma 1.12
def emp : L α → N | e => s z | c _ _ => z
def tail : L α → L α | e => e | c _ r => r
def first : L α → α → α | e, q => q | c p _, _ => p
def same (eq : α → α → N) : L α → L α → N
  | e, t => emp t
  | c p r, t => cond (emp t) z (cond (eq p (first t p)) (same eq r (tail t)) z)
theorem sameTest (eq : α → α → N) (H : ∀ p q, (eq p q = s z ∧ p = q) ∨ (eq p q = z ∧ p ≠ q)) :
    ∀ r t : L α, (same eq r t = s z ∧ r = t) ∨ (same eq r t = z ∧ r ≠ t) := by
  intro r; induction r with
  | e => intro t; cases t with
    | e => exact .inl ⟨rfl, rfl⟩
    | c p t => exact .inr ⟨rfl, by intro h; cases h⟩
  | c p r ih => intro t; cases t with
    | e => exact .inr ⟨rfl, by intro h; cases h⟩
    | c q t =>
      rcases H p q with ⟨a, b⟩ | ⟨a, b⟩
      · have : same eq (c p r) (c q t) = same eq r t := by show cond (eq p q) _ _ = _; rw [a]; rfl
        rw [this]; rcases ih t with ⟨x, y⟩ | ⟨x, y⟩
        · exact .inl ⟨x, by rw [b, y]⟩
        · exact .inr ⟨x, fun h => y (L.c.inj h).2⟩
      · have : same eq (c p r) (c q t) = z := by show cond (eq p q) _ _ = _; rw [a]; rfl
        exact .inr ⟨this, fun h => b (L.c.inj h).1⟩
-- occurs, inductive definitions
def Occ (q : α) : L α → Prop | e => False | c p r => p = q ∨ Occ q r
theorem occCat (q : α) (r t : L α) : Occ q (r ++' t) ↔ Occ q r ∨ Occ q t := by
  induction r with | e => simp [cat, Occ] | c p r ih => simp [cat, Occ, ih, or_assoc]
theorem occSplit (q : α) (r : L α) : Occ q r ↔ ∃ t u, r = t ++' c q u := by
  constructor
  · induction r with
    | e => intro h; exact h.elim
    | c p r ih => rintro (rfl | h); exact ⟨e, r, rfl⟩; obtain ⟨t, u, rfl⟩ := ih h; exact ⟨c p t, u, rfl⟩
  · rintro ⟨t, u, rfl⟩; exact (occCat _ _ _).2 (.inr (.inl rfl))
-- Lemma 1.13, part 5
def occF (eq : α → α → N) (q : α) : L α → N | e => z | c p r => cond (eq p q) (s z) (occF eq q r)
theorem occTest (eq : α → α → N) (H : ∀ p q, (eq p q = s z ∧ p = q) ∨ (eq p q = z ∧ p ≠ q)) (q : α) (r : L α) :
    (occF eq q r = s z ∧ Occ q r) ∨ (occF eq q r = z ∧ ¬ Occ q r) := by
  induction r with
  | e => exact .inr ⟨rfl, id⟩
  | c p r ih =>
    rcases H p q with ⟨a, b⟩ | ⟨a, b⟩
    · exact .inl ⟨by show cond (eq p q) _ _ = _; rw [a]; rfl, .inl b⟩
    · have : occF eq q (c p r) = occF eq q r := by show cond (eq p q) _ _ = _; rw [a]; rfl
      rw [this]; rcases ih with ⟨x, y⟩ | ⟨x, y⟩
      · exact .inl ⟨x, .inr y⟩
      · exact .inr ⟨x, fun h => h.elim b y⟩
section Ind
-- C u p: p follows from u
variable (C : L α → α → Prop) (mono : ∀ u u' p, (∀ q, Occ q u → Occ q u') → C u p → C u' p)
def Con (w : L α) := ∀ r p t, w = r ++' c p t → C r p
def Gen (p : α) := ∃ w, Con C w ∧ Occ p w
theorem i1 (p : α) (w : L α) (h : Con C (w ++' c p e)) : Con C w ∧ C w p :=
  ⟨fun r q t hw => h r q (t ++' c p e) (by rw [hw, c2]; rfl), h w p e rfl⟩
theorem i2 (p : α) (w : L α) (h : Con C w) (hp : C w p) : Con C (w ++' c p e) := by
  intro r q t hw
  cases t with
  | e => obtain ⟨rfl, rfl⟩ := lastUniq _ _ _ _ hw; exact hp
  | c q' t' =>
    obtain ⟨t1, p', ht⟩ := last (c q' t') (by intro h; cases h)
    rw [ht] at hw
    have : w ++' c p e = (r ++' c q t1) ++' c p' e := by rw [hw, c2]; rfl
    exact h r q t1 (lastUniq _ _ _ _ this).1
include mono in
theorem i3 (w w' : L α) (h : Con C w) : Con C w' → Con C (w ++' w') := by
  refine endInd (fun w' => Con C w' → Con C (w ++' w')) ?_ ?_ w'
  · intro _; rw [c1]; exact h
  · intro r p ih hr
    obtain ⟨a, b⟩ := i1 C p r hr
    rw [← c2]; exact i2 C p _ (ih a) (mono _ _ _ (fun q hq => (occCat q _ _).2 (.inr hq)) b)
include mono in
theorem closure (u : L α) (p : α) (hu : ∀ q, Occ q u → Gen C q) (hp : C u p) : Gen C p := by
  have : ∃ w, Con C w ∧ ∀ q, Occ q u → Occ q w := by
    clear hp
    induction u with
    | e => exact ⟨e, (fun t p u h => by cases t <;> cases h), fun q h => h.elim⟩
    | c q u ih =>
      obtain ⟨w, hw, a⟩ := ih (fun r hr => hu r (.inr hr))
      obtain ⟨w', hw', b⟩ := hu q (.inl rfl)
      refine ⟨w ++' w', i3 C mono _ _ hw hw', ?_⟩
      rintro r (rfl | hr)
      · exact (occCat _ _ _).2 (.inr b)
      · exact (occCat _ _ _).2 (.inl (a r hr))
  obtain ⟨w, hw, a⟩ := this
  exact ⟨w ++' c p e, i2 C p w hw (mono _ _ _ a hp), (occCat _ _ _).2 (.inr (.inl rfl))⟩
theorem inversion (p : α) (h : Gen C p) : ∃ u, C u p ∧ ∀ q, Occ q u → Gen C q := by
  obtain ⟨w, hw, a⟩ := h
  obtain ⟨r, t, rfl⟩ := (occSplit p w).1 a
  refine ⟨r, hw r p t rfl, fun q hq => ⟨r, fun r' q' t' hr => hw r' q' (t' ++' c p t) ?_, hq⟩⟩
  rw [hr, c2]; rfl
theorem induction' (P : α → Prop) (H : ∀ u p, C u p → (∀ q, Occ q u → Gen C q ∧ P q) → P p) (p : α)
    (h : Gen C p) : P p := by
  obtain ⟨w, hw, a⟩ := h
  have : ∀ w, Con C w → ∀ q, Occ q w → P q := by
    intro w
    refine endInd (fun w => Con C w → ∀ q, Occ q w → P q) (fun _ q h => h.elim) ?_ w
    intro w r ih hw q hq
    obtain ⟨x, y⟩ := i1 C r w hw
    rcases (occCat _ _ _).1 hq with hq | rfl | hq
    · exact ih x q hq
    · exact H w _ y (fun q hq => ⟨⟨w, x, hq⟩, ih x q hq⟩)
    · exact hq.elim
  exact this w hw p a
end Ind
-- chapter 2: reading
-- all symbols of §1.1.1.1; `cc` and `rr` are the constructor and recursor symbols, `fin` is the symbol end
inductive Sg | lam | pi | lp | rp | col | dot | tur | eqv | ctx | mu | bar | fin
  | v (k : N) | U (k : N) | cc (k : N) | rr (k : N)
open Sg
abbrev Str := L Sg
def dep : Sg → N → N | lp, k => s k | rp, k => pred k | _, k => k
def part : Str → N → Str | e, _ => e | c p r, k => match dep p k with | z => c p e | s j => c p (part r (s j))
def rest : Str → N → Str | e, _ => e | c p r, k => match dep p k with | z => r | s j => rest r (s j)
abbrev o (p : Sg) : Str := c p e
inductive Ex : Str → Prop
  | var k : Ex (o (v k)) | uni k : Ex (o (U k)) | con k : Ex (o (cc k)) | recu k : Ex (o (rr k)) | fin : Ex (o Sg.fin)
  | app {a b} : Ex a → Ex b → Ex (c lp (a ++' (b ++' o rp)))
  | lam {k A b} : Ex A → Ex b → Ex (c lp (c Sg.lam (c (v k) (c col (A ++' (c dot (b ++' o rp)))))))
  | pi {k A b} : Ex A → Ex b → Ex (c lp (c Sg.pi (c (v k) (c col (A ++' (c dot (b ++' o rp)))))))
  | mu {k A b} : Ex A → Ex b → Ex (c lp (c Sg.mu (c (v k) (c col (A ++' (c dot (b ++' o rp)))))))
  | bar {a b} : Ex a → Ex b → Ex (c lp (c Sg.bar (a ++' (b ++' o rp))))
theorem reading {a : Str} (h : Ex a) : ∀ t : Str, (part (a ++' t) z = a ∧ rest (a ++' t) z = t) ∧
    ∀ k, part (a ++' t) (s k) = a ++' part t (s k) ∧ rest (a ++' t) (s k) = rest t (s k) := by
  induction h with
  | var k => intro t; exact ⟨⟨rfl, rfl⟩, fun k => ⟨rfl, rfl⟩⟩
  | uni k => intro t; exact ⟨⟨rfl, rfl⟩, fun k => ⟨rfl, rfl⟩⟩
  | con k => intro t; exact ⟨⟨rfl, rfl⟩, fun k => ⟨rfl, rfl⟩⟩
  | recu k => intro t; exact ⟨⟨rfl, rfl⟩, fun k => ⟨rfl, rfl⟩⟩
  | fin => intro t; exact ⟨⟨rfl, rfl⟩, fun k => ⟨rfl, rfl⟩⟩
  | app _ _ iha ihb =>
    intro t
    refine ⟨?_, fun k => ?_⟩ <;>
    simp only [cat, c2, part, rest, dep, (iha _).2, (ihb _).2, pred] <;> first | exact ⟨rfl, rfl⟩ | exact ⟨rfl, trivial⟩ | exact ⟨trivial, rfl⟩ | trivial
  | lam _ _ iha ihb =>
    intro t
    refine ⟨?_, fun k => ?_⟩ <;>
    simp only [cat, c2, part, rest, dep, (iha _).2, (ihb _).2, pred] <;> first | exact ⟨rfl, rfl⟩ | exact ⟨rfl, trivial⟩ | exact ⟨trivial, rfl⟩ | trivial
  | pi _ _ iha ihb =>
    intro t
    refine ⟨?_, fun k => ?_⟩ <;>
    simp only [cat, c2, part, rest, dep, (iha _).2, (ihb _).2, pred] <;> first | exact ⟨rfl, rfl⟩ | exact ⟨rfl, trivial⟩ | exact ⟨trivial, rfl⟩ | trivial
  | mu _ _ iha ihb =>
    intro t
    refine ⟨?_, fun k => ?_⟩ <;>
    simp only [cat, c2, part, rest, dep, (iha _).2, (ihb _).2, pred] <;> first | exact ⟨rfl, rfl⟩ | exact ⟨rfl, trivial⟩ | exact ⟨trivial, rfl⟩ | trivial
  | bar _ _ iha ihb =>
    intro t
    refine ⟨?_, fun k => ?_⟩ <;>
    simp only [cat, c2, part, rest, dep, (iha _).2, (ihb _).2, pred] <;> first | exact ⟨rfl, rfl⟩ | exact ⟨rfl, trivial⟩ | exact ⟨trivial, rfl⟩ | trivial
theorem unique {a a' t t' : Str} (h : Ex a) (h' : Ex a') (e1 : a ++' t = a' ++' t') : a = a' ∧ t = t' :=
  ⟨by rw [← ((reading h t).1).1, e1, ((reading h' t').1).1], by rw [← ((reading h t).1).2, e1, ((reading h' t').1).2]⟩
-- Lemma 2.3, for one use F(Z, Y) on the right side; W c r is the right side
section Rec
variable {β γ : Type} (g0 : γ) (W : Str → β → γ → γ) (Z : Str → β → Str) (Y : Str → β → β)
variable (sh : ∀ a r, Ex a → Ex (Z a r) ∧ lt (len (Z a r)) (len a))
def G : N → Str → β → γ | z, _, _ => g0 | s k, a, r => W a r (G k (Z a r) (Y a r))
theorem ne0 {a : Str} (h : Ex a) : ∃ k, len a = s k := by cases h <;> exact ⟨_, rfl⟩
include sh in
theorem stable : ∀ n a r k l, Ex a → le (len a) n → le (len a) k → le (len a) l →
    G g0 W Z Y k a r = G g0 W Z Y l a r := by
  intro n; induction n with
  | z => intro a r k l h h0 _ _; obtain ⟨i, hi⟩ := ne0 h; rw [hi] at h0; exact (o6a _ h0).elim
  | s n ih =>
    intro a r k l h hn hk hl
    obtain ⟨i, hi⟩ := ne0 h
    rcases s1 k with rfl | ⟨k', rfl⟩
    · rw [hi] at hk; exact (o6a _ hk).elim
    rcases s1 l with rfl | ⟨l', rfl⟩
    · rw [hi] at hl; exact (o6a _ hl).elim
    obtain ⟨x, y⟩ := sh a r h
    exact congrArg (W a r) (ih _ _ _ _ x (o6b (o2 y hn)) (o6b (o2 y hk)) (o6b (o2 y hl)))
def FF (a : Str) (r : β) := G g0 W Z Y (len a) a r
include sh in
theorem recEx (a : Str) (r : β) (h : Ex a) : FF g0 W Z Y a r = W a r (FF g0 W Z Y (Z a r) (Y a r)) := by
  obtain ⟨k, hk⟩ := ne0 h
  obtain ⟨x, y⟩ := sh a r h
  unfold FF; rw [hk]
  rw [hk] at y
  exact congrArg (W a r) (stable g0 W Z Y sh k _ _ _ _ x (o6b y) (o6b y) (o1b _))
end Rec
-- Lemma 2.4
def next : Sg → N | v k => s k | _ => z
def new : Str → N | e => z | c p t => max (next p) (new t)
theorem newL (k : N) (t : Str) : Occ (v k) t → le (s k) (new t) := by
  induction t with
  | e => intro h; exact h.elim
  | c p t ih =>
    rintro (rfl | h)
    · exact (maxL (next (v k)) (new t)).1
    · exact o2 (ih h) (maxL _ _).2
theorem newL' (t : Str) : ¬ Occ (v (new t)) t := fun h => o4b (o1b _) (newL _ t h)

-- New: tests (Lemmas 1.4 to 1.6)
def Test {ρ : Type} (F : ρ → N) (P : ρ → Prop) := ∀ r, (F r = s z ∧ P r) ∨ (F r = z ∧ ¬ P r)
theorem t1 {ρ : Type} {F : ρ → N} {P : ρ → Prop} (h : Test F P) (r : ρ) : P r ∨ ¬ P r := (h r).imp (·.2) (·.2)
theorem t2 {ρ β : Type} {F : ρ → N} {P : ρ → Prop} (h : Test F P) (r : ρ) (p q : β) : P r → F r = s z ∧ cond (F r) p q = p := by
  intro k; rcases h r with ⟨a, _⟩ | ⟨_, b⟩
  · rw [a]; exact ⟨rfl, rfl⟩
  · exact (b k).elim
theorem t3 {ρ β : Type} {F : ρ → N} {P : ρ → Prop} (h : Test F P) (r : ρ) (p q : β) : ¬ P r → F r = z ∧ cond (F r) p q = q := by
  intro k; rcases h r with ⟨_, b⟩ | ⟨a, _⟩
  · exact (k b).elim
  · rw [a]; exact ⟨rfl, rfl⟩
theorem h1 {ρ : Type} {F : ρ → N} {P : ρ → Prop} (h : Test F P) : Test (fun r => cond (F r) z (s z)) (fun r => ¬ P r) := by
  intro r; show (cond (F r) z (s z) = s z ∧ ¬ P r) ∨ (cond (F r) z (s z) = z ∧ ¬ ¬ P r)
  rcases h r with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a]
  · exact .inr ⟨rfl, fun k => k b⟩
  · exact .inl ⟨rfl, b⟩
theorem h2 {ρ : Type} {F G : ρ → N} {P Q : ρ → Prop} (h : Test F P) (g : Test G Q) : Test (fun r => cond (F r) (G r) z) (fun r => P r ∧ Q r) := by
  intro r; show (cond (F r) (G r) z = s z ∧ P r ∧ Q r) ∨ (cond (F r) (G r) z = z ∧ ¬ (P r ∧ Q r))
  rcases h r with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a]
  · exact (g r).imp (fun k => ⟨k.1, b, k.2⟩) (fun k => ⟨k.1, fun m => k.2 m.2⟩)
  · exact .inr ⟨rfl, fun m => b m.1⟩
theorem h3 {ρ : Type} {F G : ρ → N} {P Q : ρ → Prop} (h : Test F P) (g : Test G Q) : Test (fun r => cond (F r) (s z) (G r)) (fun r => P r ∨ Q r) := by
  intro r; show (cond (F r) (s z) (G r) = s z ∧ (P r ∨ Q r)) ∨ (cond (F r) (s z) (G r) = z ∧ ¬ (P r ∨ Q r))
  rcases h r with ⟨a, b⟩ | ⟨a, b⟩ <;> rw [a]
  · exact .inl ⟨rfl, .inl b⟩
  · exact (g r).imp (fun k => ⟨k.1, .inr k.2⟩) (fun k => ⟨k.1, fun m => m.elim b k.2⟩)
theorem ltTest (j k : N) : (leF (s j) k = s z ∧ lt j k) ∨ (leF (s j) k = z ∧ ¬ lt j k) := leTest _ _
theorem o7 (k : N) : ¬ lt k k := o4b (o1b k)
theorem o8 (j k : N) : lt j (s k) ↔ le j k := o3' j k
theorem o6max {j k : N} : le j k → ¬ lt j k → j = k := fun a b => (o5 a).elim (fun x => (b x).elim) id
-- Lemma 1.6, part 4, for all symbols
def num : Nat → N | 0 => z | n+1 => s (num n)
def cls : Sg → N
  | .lam => num 0 | .pi => num 1 | .lp => num 2 | .rp => num 3 | .col => num 4 | .dot => num 5 | .tur => num 6
  | .eqv => num 7 | .ctx => num 8 | .v _ => num 9 | .U _ => num 10 | .mu => num 11 | .bar => num 12 | .fin => num 13 | .cc _ => num 14 | .rr _ => num 15
def idx : Sg → N | .v k => k | .U k => k | .cc k => k | .rr k => k | _ => z
def sgn (n k : N) : Sg := match n with
  | z => .lam
  | s z => .pi
  | s (s z) => .lp
  | s (s (s z)) => .rp
  | s (s (s (s z))) => .col
  | s (s (s (s (s z)))) => .dot
  | s (s (s (s (s (s z))))) => .tur
  | s (s (s (s (s (s (s z)))))) => .eqv
  | s (s (s (s (s (s (s (s z))))))) => .ctx
  | s (s (s (s (s (s (s (s (s z)))))))) => .v k
  | s (s (s (s (s (s (s (s (s (s z))))))))) => .U k
  | s (s (s (s (s (s (s (s (s (s (s z)))))))))) => .mu
  | s (s (s (s (s (s (s (s (s (s (s (s z))))))))))) => .bar
  | s (s (s (s (s (s (s (s (s (s (s (s (s z)))))))))))) => .fin
  | s (s (s (s (s (s (s (s (s (s (s (s (s (s z))))))))))))) => .cc k
  | _ => .rr k
theorem sgnBack (p : Sg) : sgn (cls p) (idx p) = p := by cases p <;> rfl
theorem signEq (p q : Sg) : p = q ↔ cls p = cls q ∧ idx p = idx q :=
  ⟨fun h => h ▸ ⟨rfl, rfl⟩, fun h => by rw [← sgnBack p, ← sgnBack q, h.1, h.2]⟩
-- Lemma 1.13, part 4; Lemma 1.14, parts 4 and 5
theorem occEnd (q p : α) (r : L α) : Occ q (r ++' c p e) ↔ Occ q r ∨ p = q := by
  rw [occCat]; exact or_congr Iff.rfl ⟨fun h => h.elim id False.elim, .inl⟩
section
variable (C : L α → α → Prop) (mono : ∀ u u' p, (∀ q, Occ q u → Occ q u') → C u p → C u' p)
include mono in
theorem con4 (u : L α) : (∀ q, Occ q u → Gen C q) → ∃ w, Con C w ∧ ∀ q, Occ q u → Occ q w := by
  apply listInd (fun u => (∀ q, Occ q u → Gen C q) → ∃ w, Con C w ∧ ∀ q, Occ q u → Occ q w)
  · intro _; refine ⟨e, ?_, fun q h => h⟩
    intro r p t h; exact ((occSplit p e).2 ⟨r, t, h⟩).elim
  · intro p r ih hu
    obtain ⟨w, hw, a⟩ := ih (fun q h => hu q (.inr h))
    obtain ⟨w', hw', b⟩ := hu p (.inl rfl)
    refine ⟨w ++' w', i3 C mono w w' hw hw', fun q h => (occCat q w w').2 ?_⟩
    rcases h with rfl | h
    · exact .inr b
    · exact .inl (a q h)
theorem con5 (w r t : L α) (p : α) (h : Con C w) (k : w = r ++' c p t) : Con C r := by
  intro r' q t' m; apply h r' q (t' ++' c p t); rw [k, m, c2]; rfl
end
-- Lemma 2.1 with the properties Q₀ and Q₁
def Q0 (r : Str) := ∀ t, part (r ++' t) z = r ∧ rest (r ++' t) z = t
def Q1 (r : Str) := ∀ t k, part (r ++' t) (s k) = r ++' part t (s k) ∧ rest (r ++' t) (s k) = rest t (s k)
theorem r1 (p : Sg) (h1 : p ≠ .lp) (h2 : p ≠ .rp) : Q0 (o p) ∧ Q1 (o p) := by
  cases p <;> first | exact (h1 rfl).elim | exact (h2 rfl).elim | exact ⟨fun _ => ⟨rfl, rfl⟩, fun _ _ => ⟨rfl, rfl⟩⟩
theorem r2 (r r' : Str) (h : Q1 r) (h' : Q1 r') : Q1 (r ++' r') := by
  intro t k; rw [c2, (h _ k).1, (h _ k).2, (h' _ k).1, (h' _ k).2, c2]; exact ⟨rfl, rfl⟩
theorem r3 (r : Str) (h : Q1 r) : Q0 (o .lp ++' (r ++' o .rp)) ∧ Q1 (o .lp ++' (r ++' o .rp)) := by
  constructor
  · intro t
    have a := h (o .rp ++' t) z
    constructor
    · show c Sg.lp (part ((r ++' o .rp) ++' t) (s z)) = _; rw [c2, a.1]; rfl
    · show rest ((r ++' o .rp) ++' t) (s z) = _; rw [c2, a.2]; rfl
  · intro t k
    have a := h (o .rp ++' t) (s k)
    constructor
    · show c Sg.lp (part ((r ++' o .rp) ++' t) (s (s k))) = _; rw [c2, a.1]; show _ = c Sg.lp ((r ++' o .rp) ++' _); rw [c2]; rfl
    · show rest ((r ++' o .rp) ++' t) (s (s k)) = _; rw [c2, a.2]; rfl

-- Lemma 2.2, parts 4 to 8
/-- the symbols that bind a variable -/
abbrev Bd (q : Sg) := q = Sg.lam ∨ q = Sg.pi ∨ q = Sg.mu
abbrev Bar (a b : Str) : Str := c lp (c Sg.bar (a ++' (b ++' o rp)))
abbrev App (a b : Str) : Str := c lp (a ++' (b ++' o rp))
abbrev Bin (q : Sg) (k : N) (A b : Str) : Str := c lp (c q (c (v k) (c col (A ++' (c dot (b ++' o rp))))))
theorem u3 {a b a' b' : Str} (h : Ex a) (hb : Ex b) (h' : Ex a') (hb' : Ex b') (e1 : App a b = App a' b') : a = a' ∧ b = b' := by
  injection e1 with _ e2; obtain ⟨x, y⟩ := unique h h' e2; exact ⟨x, (unique hb hb' y).1⟩
theorem u4 {q : Sg} {k k' : N} {a b a' b' : Str} (h : Ex a) (hb : Ex b) (h' : Ex a') (hb' : Ex b') (e1 : Bin q k a b = Bin q k' a' b') : k = k' ∧ a = a' ∧ b = b' := by
  injection e1 with _ e2; injection e2 with _ e3; injection e3 with e4 e5; injection e5 with _ e6
  obtain ⟨x, y⟩ := unique h h' e6; injection y with _ y
  exact ⟨Sg.v.inj e4, x, (unique hb hb' y).1⟩
theorem u5 {a b a' b' : Str} (h : Ex a) (hb : Ex b) (h' : Ex a') (hb' : Ex b') (e1 : Bar a b = Bar a' b') : a = a' ∧ b = b' := by
  injection e1 with _ e2; injection e2 with _ e3; obtain ⟨x, y⟩ := unique h h' e3; exact ⟨x, (unique hb hb' y).1⟩
-- Lemma 2.5, for any function that fulfills the equations of Definition 2.5 for expressions
/-- the single symbols that are expressions and not variables -/
def Single (p : Sg) := (∃ i, p = U i) ∨ (∃ i, p = cc i) ∨ (∃ i, p = rr i) ∨ p = Sg.fin
theorem exS {p : Sg} (h : Single p) : Ex (o p) := by
  rcases h with ⟨i, rfl⟩ | ⟨i, rfl⟩ | ⟨i, rfl⟩ | rfl
  · exact .uni i
  · exact .con i
  · exact .recu i
  · exact .fin
structure Ren (y w : N) (R : Str → Str) : Prop where
  v1 : R (o (v y)) = o (v w)
  v2 : ∀ k, k ≠ y → R (o (v k)) = o (v k)
  u : ∀ p, Single p → R (o p) = o p
  a : ∀ a b, Ex a → Ex b → R (App a b) = App (R a) (R b)
  ba : ∀ a b, Ex a → Ex b → R (Bar a b) = Bar (R a) (R b)
  b1 : ∀ q A b, Bd q → Ex A → Ex b → R (Bin q y A b) = Bin q y (R A) b
  b2 : ∀ q k A b, Bd q → k ≠ y → Ex A → Ex b → R (Bin q k A b) = Bin q k (R A) (R b)
theorem lenBin (q : Sg) (k : N) (A b : Str) : len (Bin q k A b) = s (s (s (s (len A ⊹ s (len b ⊹ s z))))) := by
  show s (s (s (s (len (A ++' _))))) = _; rw [c3]; show s (s (s (s (_ ⊹ s (len (b ++' _)))))) = _; rw [c3]; rfl
theorem lenApp (a b : Str) : len (App a b) = s (len a ⊹ (len b ⊹ s z)) := by
  show s (len (a ++' _)) = _; rw [c3, c3]; rfl
theorem lenBar (a b : Str) : len (Bar a b) = s (s (len a ⊹ (len b ⊹ s z))) := by
  show s (s (len (a ++' _))) = _; rw [c3, c3]; rfl
theorem eqD (j k : N) : j = k ∨ j ≠ k := by
  rcases leTest j k with ⟨_, a⟩ | ⟨_, a⟩
  · rcases ltTest j k with ⟨_, b⟩ | ⟨_, b⟩
    · exact .inr fun h => by subst h; exact o7 _ b
    · exact .inl ((eqOrder _ _).2 ⟨a, b⟩)
  · exact .inr fun h => by subst h; exact a (o1b _)
theorem exBin {q : Sg} (hq : Bd q) (k : N) {A b : Str} (h : Ex A) (h' : Ex b) : Ex (Bin q k A b) := by
  rcases hq with rfl | rfl | rfl
  · exact .lam h h'
  · exact .pi h h'
  · exact .mu h h'
theorem renB {y w : N} {R : Str → Str} (H : Ren y w R) {q : Sg} (hq : Bd q) (k : N) {A b : Str} (hA : Ex A) (hb : Ex b)
    (iA : Ex (R A) ∧ len (R A) = len A) (ib : Ex (R b) ∧ len (R b) = len b) : Ex (R (Bin q k A b)) ∧ len (R (Bin q k A b)) = len (Bin q k A b) := by
  rcases eqD k y with rfl | h
  · rw [H.b1 q A b hq hA hb]; exact ⟨exBin hq _ iA.1 hb, by rw [lenBin, lenBin, iA.2]⟩
  · rw [H.b2 q k A b hq h hA hb]; exact ⟨exBin hq _ iA.1 ib.1, by rw [lenBin, lenBin, iA.2, ib.2]⟩
theorem ren {y w : N} {R : Str → Str} (H : Ren y w R) {b : Str} (h : Ex b) : Ex (R b) ∧ len (R b) = len b := by
  induction h with
  | var k =>
    rcases eqD k y with rfl | h
    · rw [H.v1]; exact ⟨.var _, rfl⟩
    · rw [H.v2 k h]; exact ⟨.var _, rfl⟩
  | uni i => rw [H.u _ (.inl ⟨i, rfl⟩)]; exact ⟨.uni _, rfl⟩
  | con i => rw [H.u _ (.inr (.inl ⟨i, rfl⟩))]; exact ⟨.con _, rfl⟩
  | recu i => rw [H.u _ (.inr (.inr (.inl ⟨i, rfl⟩)))]; exact ⟨.recu _, rfl⟩
  | fin => rw [H.u _ (.inr (.inr (.inr rfl)))]; exact ⟨.fin, rfl⟩
  | app ha hb ia ib => 
    have := H.a _ _ ha hb
    show Ex (R (App _ _)) ∧ len (R (App _ _)) = len (App _ _)
    rw [this]; exact ⟨.app ia.1 ib.1, by rw [lenApp, lenApp, ia.2, ib.2]⟩
  | lam hA hb iA ib => exact renB H (.inl rfl) _ hA hb iA ib
  | pi hA hb iA ib => exact renB H (.inr (.inl rfl)) _ hA hb iA ib
  | mu hA hb iA ib => exact renB H (.inr (.inr rfl)) _ hA hb iA ib
  | bar ha hb ia ib =>
    have := H.ba _ _ ha hb
    show Ex (R (Bar _ _)) ∧ len (R (Bar _ _)) = len (Bar _ _)
    rw [this]; exact ⟨.bar ia.1 ib.1, by rw [lenBar, lenBar, ia.2, ib.2]⟩
-- Lemma 2.6, for any functions that fulfill Definitions 2.4 to 2.6 for expressions
structure Sub (x : N) (d : Str) (Fr : N → Str → Prop) (R : N → N → Str → Str) (S : Str → Str) : Prop where
  fd : ∀ y a, Fr y a ∨ ¬ Fr y a
  fv : ∀ k, Fr x (o (v k)) → k = x
  fu : ∀ p, Single p → ¬ Fr x (o p)
  no : ∀ a, ¬ Fr x a → S a = a
  va : S (o (v x)) = d
  ap : ∀ a b, Ex a → Ex b → Fr x (App a b) → S (App a b) = App (S a) (S b)
  ba : ∀ a b, Ex a → Ex b → Fr x (Bar a b) → S (Bar a b) = Bar (S a) (S b)
  k1 : ∀ q y A b, Bd q → Ex A → Ex b → Fr x (Bin q y A b) → (y = x ∨ ¬ Fr x b) → S (Bin q y A b) = Bin q y (S A) b
  k2 : ∀ q y A b, Bd q → Ex A → Ex b → Fr x (Bin q y A b) → ¬ (y = x ∨ ¬ Fr x b) → ¬ Fr y d → S (Bin q y A b) = Bin q y (S A) (S b)
  k3 : ∀ q y A b, Bd q → Ex A → Ex b → Fr x (Bin q y A b) → ¬ (y = x ∨ ¬ Fr x b) → Fr y d →
    S (Bin q y A b) = Bin q (new (b ++' d)) (S A) (S (R y (new (b ++' d)) b))
theorem ltS {j k : N} (h : le (s j) (s k)) : le j k := (o3' _ _).1 h
theorem p1 (a b : Str) : lt (len a) (len (App a b)) := by rw [lenApp]; exact ⟨len b ⊹ s z, (s3 _ _).symm⟩
theorem p2 (a b : Str) : lt (len b) (len (App a b)) := by
  rw [lenApp]; exact ⟨len a ⊹ s z, by rw [s3, ← s5, s4 (len a), s5]⟩
theorem p1b (a b : Str) : lt (len a) (len (Bar a b)) := by
  rw [lenBar]; exact ⟨s (len b ⊹ s z), by rw [s3]; rfl⟩
theorem p2b (a b : Str) : lt (len b) (len (Bar a b)) := by
  have h := p2 a b; rw [lenApp] at h; rw [lenBar]; exact o2 h ⟨s z, rfl⟩
theorem p3 (q : Sg) (k : N) (A b : Str) : lt (len A) (len (Bin q k A b)) := by
  rw [lenBin]; exact ⟨s (s (s (s (len b ⊹ s z)))), by rw [s3]; rfl⟩
theorem p4 (q : Sg) (k : N) (A b : Str) : lt (len b) (len (Bin q k A b)) := by
  rw [lenBin]; refine ⟨s (s (s (s (len A ⊹ s z)))), ?_⟩
  rw [s3]; show s (s (s (s (s (s (len A ⊹ len b)))))) = s (s (s (s (s (s (len b ⊹ len A)))))); rw [s4]
theorem sub {x : N} {d : Str} (hd : Ex d) {Fr R S} (H : Sub x d Fr R S) (HR : ∀ y w, Ren y w (R y w)) : ∀ n a, Ex a → le (len a) n → Ex (S a) := by
  intro n; induction n with
  | z => intro a h k; obtain ⟨m, hm⟩ := ne0 h; rw [hm] at k; exact (o6a m k).elim
  | s n ih =>
    intro a h k
    have sm : ∀ e', Ex e' → lt (len e') (len a) → Ex (S e') := fun e' h1 h2 => ih e' h1 (ltS (o2 h2 k))
    have bin : ∀ q y A b, Bd q → Ex A → Ex b → Fr x (Bin q y A b) → a = Bin q y A b → Ex (S a) := by
      intro q y A b hq hA hb fr ha
      have sA := sm A hA (ha ▸ p3 q y A b)
      have em : (y = x ∨ ¬ Fr x b) ∨ ¬ (y = x ∨ ¬ Fr x b) := by
        rcases eqD y x with h | h
        · exact .inl (.inl h)
        · rcases H.fd x b with h' | h'
          · exact .inr fun k => k.elim h (fun k => k h')
          · exact .inl (.inr h')
      rcases em with c1 | c1
      · rw [ha, H.k1 q y A b hq hA hb fr c1]; exact exBin hq _ sA hb
      · rcases H.fd y d with c2 | c2
        · rw [ha, H.k3 q y A b hq hA hb fr c1 c2]
          obtain ⟨r1, r2⟩ := ren (HR y (new (b ++' d))) hb
          exact exBin hq _ sA (sm _ r1 (by rw [r2, ha]; exact p4 q y A b))
        · rw [ha, H.k2 q y A b hq hA hb fr c1 c2]; exact exBin hq _ sA (sm b hb (ha ▸ p4 q y A b))
    rcases H.fd x a with fr | fr
    · cases h with
      | var k' => rw [H.fv k' fr, H.va]; exact hd
      | uni i => exact (H.fu _ (.inl ⟨i, rfl⟩) fr).elim
      | con i => exact (H.fu _ (.inr (.inl ⟨i, rfl⟩)) fr).elim
      | recu i => exact (H.fu _ (.inr (.inr (.inl ⟨i, rfl⟩))) fr).elim
      | fin => exact (H.fu _ (.inr (.inr (.inr rfl))) fr).elim
      | app ha hb => 
        have e := H.ap _ _ ha hb fr
        show Ex (S (App _ _)); rw [e]; exact .app (sm _ ha (p1 _ _)) (sm _ hb (p2 _ _))
      | lam hA hb => exact bin _ _ _ _ (.inl rfl) hA hb fr rfl
      | pi hA hb => exact bin _ _ _ _ (.inr (.inl rfl)) hA hb fr rfl
      | mu hA hb => exact bin _ _ _ _ (.inr (.inr rfl)) hA hb fr rfl
      | bar ha hb =>
        have e := H.ba _ _ ha hb fr
        show Ex (S (Bar _ _)); rw [e]; exact .bar (sm _ ha (p1b _ _)) (sm _ hb (p2b _ _))
    · rw [H.no a fr]; exact h

-- Lemma 2.2, parts 2 and 3, with the ten properties in the order of the table in §2.4
section LU
open Sg
def f1 (r : Str) : Sg := first r ctx
def KK (p : Sg) := cls p = num 9 ∨ cls p = num 10 ∨ cls p = num 14 ∨ cls p = num 15 ∨ cls p = num 13 ∨ cls p = num 2
inductive Form | var | uni | con | recu | fin | app | bar | lam | pi | mu
def D : Form → Str → Prop
  | .var, r => cls (f1 r) = num 9 | .uni, r => cls (f1 r) = num 10 | .con, r => cls (f1 r) = num 14
  | .recu, r => cls (f1 r) = num 15 | .fin, r => cls (f1 r) = num 13
  | .app, r => cls (f1 r) = num 2 ∧ KK (f1 (tail r)) | .bar, r => cls (f1 r) = num 2 ∧ cls (f1 (tail r)) = num 12
  | .lam, r => cls (f1 r) = num 2 ∧ cls (f1 (tail r)) = num 0 | .pi, r => cls (f1 r) = num 2 ∧ cls (f1 (tail r)) = num 1
  | .mu, r => cls (f1 r) = num 2 ∧ cls (f1 (tail r)) = num 11
theorem kkEx {a : Str} (h : Ex a) (t : Str) : KK (f1 (a ++' t)) := by
  cases h <;> simp [f1, KK, first, cat, cls]
theorem forms (k i j : N) {a b A d : Str} (h : Ex a) : D .var (o (v k)) ∧ D .uni (o (U i)) ∧ D .con (o (cc j)) ∧ D .recu (o (rr j)) ∧ D .fin (o Sg.fin)
    ∧ D .app (App a b) ∧ D .bar (Bar A d) ∧ D .lam (Bin Sg.lam k A d) ∧ D .pi (Bin Sg.pi k A d) ∧ D .mu (Bin Sg.mu k A d) :=
  ⟨rfl, rfl, rfl, rfl, rfl, ⟨rfl, kkEx h _⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
theorem disj (r : Str) (f g : Form) (h : f ≠ g) : ¬ (D f r ∧ D g r) := by
  cases f <;> cases g <;> first
    | exact (h rfl).elim
    | (simp only [D, KK]
       generalize cls (f1 r) = x; generalize cls (f1 (tail r)) = y
       rintro ⟨h, g⟩; simp_all [num])
-- Definition 2.1: the disjunction of the table fulfils the condition of Definition 1.18, and gives exactly the expressions
def Fo (r : Str) (w : L Str) : Prop :=
  (∃ k, r = o (v k)) ∨ (∃ i, r = o (U i)) ∨ (∃ j, r = o (cc j)) ∨ (∃ j, r = o (rr j)) ∨ r = o Sg.fin
  ∨ (∃ a b, (Occ a w ∧ Occ b w) ∧ r = App a b) ∨ (∃ a b, (Occ a w ∧ Occ b w) ∧ r = Bar a b)
  ∨ (∃ k a b, (Occ a w ∧ Occ b w) ∧ r = Bin Sg.lam k a b) ∨ (∃ k a b, (Occ a w ∧ Occ b w) ∧ r = Bin Sg.pi k a b)
  ∨ (∃ k a b, (Occ a w ∧ Occ b w) ∧ r = Bin Sg.mu k a b)
theorem foMono (w w' : L Str) (r : Str) (m : ∀ q, Occ q w → Occ q w') (h : Fo r w) : Fo r w' := by
  rcases h with h | h | h | h | h | ⟨a, b, x, y⟩ | ⟨a, b, x, y⟩ | ⟨k, a, b, x, y⟩ | ⟨k, a, b, x, y⟩ | ⟨k, a, b, x, y⟩
  · exact .inl h
  · exact .inr (.inl h)
  · exact .inr (.inr (.inl h))
  · exact .inr (.inr (.inr (.inl h)))
  · exact .inr (.inr (.inr (.inr (.inl h))))
  · exact .inr (.inr (.inr (.inr (.inr (.inl ⟨a, b, ⟨m _ x.1, m _ x.2⟩, y⟩)))))
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨a, b, ⟨m _ x.1, m _ x.2⟩, y⟩))))))
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨k, a, b, ⟨m _ x.1, m _ x.2⟩, y⟩)))))))
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨k, a, b, ⟨m _ x.1, m _ x.2⟩, y⟩))))))))
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr ⟨k, a, b, ⟨m _ x.1, m _ x.2⟩, y⟩))))))))
theorem foEx (r : Str) (h : Gen (fun w r => Fo r w) r) : Ex r := by
  refine induction' _ Ex ?_ r h
  intro u p hp ih
  rcases hp with ⟨k, rfl⟩ | ⟨k, rfl⟩ | ⟨k, rfl⟩ | ⟨k, rfl⟩ | rfl | ⟨a, b, x, rfl⟩ | ⟨a, b, x, rfl⟩ | ⟨k, a, b, x, rfl⟩ | ⟨k, a, b, x, rfl⟩ | ⟨k, a, b, x, rfl⟩
  · exact .var k
  · exact .uni k
  · exact .con k
  · exact .recu k
  · exact .fin
  · exact .app (ih _ x.1).2 (ih _ x.2).2
  · exact .bar (ih _ x.1).2 (ih _ x.2).2
  · exact .lam (ih _ x.1).2 (ih _ x.2).2
  · exact .pi (ih _ x.1).2 (ih _ x.2).2
  · exact .mu (ih _ x.1).2 (ih _ x.2).2
theorem exFo (r : Str) (h : Ex r) : Gen (fun w r => Fo r w) r := by
  have cl := fun u p => closure (fun w r => Fo r w) foMono u p
  have two : ∀ a b : Str, Gen (fun w r => Fo r w) a → Gen (fun w r => Fo r w) b → ∀ q, Occ q (c a (c b e)) → Gen (fun w r => Fo r w) q := by
    rintro a b ha hb q (rfl | rfl | h)
    · exact ha
    · exact hb
    · exact h.elim
  have oc : ∀ a b : Str, Occ a (c a (c b e)) ∧ Occ b (c a (c b e)) := fun a b => ⟨.inl rfl, .inr (.inl rfl)⟩
  induction h with
  | var k => exact cl e _ (fun _ h => h.elim) (.inl ⟨k, rfl⟩)
  | uni k => exact cl e _ (fun _ h => h.elim) (.inr (.inl ⟨k, rfl⟩))
  | con k => exact cl e _ (fun _ h => h.elim) (.inr (.inr (.inl ⟨k, rfl⟩)))
  | recu k => exact cl e _ (fun _ h => h.elim) (.inr (.inr (.inr (.inl ⟨k, rfl⟩))))
  | fin => exact cl e _ (fun _ h => h.elim) (.inr (.inr (.inr (.inr (.inl rfl)))))
  | app _ _ ia ib => exact cl _ _ (two _ _ ia ib) (.inr (.inr (.inr (.inr (.inr (.inl ⟨_, _, oc _ _, rfl⟩))))))
  | bar _ _ ia ib => exact cl _ _ (two _ _ ia ib) (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨_, _, oc _ _, rfl⟩)))))))
  | lam _ _ ia ib => exact cl _ _ (two _ _ ia ib) (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨_, _, _, oc _ _, rfl⟩))))))))
  | pi _ _ ia ib => exact cl _ _ (two _ _ ia ib) (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inl ⟨_, _, _, oc _ _, rfl⟩)))))))))
  | mu _ _ ia ib => exact cl _ _ (two _ _ ia ib) (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr (.inr ⟨_, _, _, oc _ _, rfl⟩)))))))))
end LU

#print axioms succInj
#print axioms lForms
#print axioms lDiff
#print axioms lSplit
#print axioms lSame
#print axioms endInd
#print axioms leTest
#print axioms sameTest
#print axioms occTest
#print axioms closure
#print axioms inversion
#print axioms induction'
#print axioms con4
#print axioms signEq
#print axioms reading
#print axioms unique
#print axioms u3
#print axioms u4
#print axioms u5
#print axioms recEx
#print axioms newL'
#print axioms ren
#print axioms sub
#print axioms forms
#print axioms disj
#print axioms foEx
#print axioms exFo
end T
