/-!
# Check of §4.5: built elements, numerals, and recursion on numerals

The expressions of 𝐓 are the elements of the type `E`, with one constructor for each form of
Definition 2.1 (the three forms that bind a variable are taken together). That this gives the same
as strings of symbols is Lemma 2.2, which is checked in `Chapters1And2.lean`. `Der` is the inductive
definition of the derivable judgments. It has the 22 rules of chapter 3 and the eight rules of
chapter 4, in the form of §4.6.2.

This file is not quoted in the book, and `lake build` does not cover it. To check it, run this command
in the folder `lean`: `lake env lean audit/Chapter4.lean`

It uses the numbers and lists of Lean, and the tactics `simp` and `omega`. An inductive definition of
the book is written as an inductive definition of Lean. That the two agree is Lemma 1.15.
-/
namespace T

/-! ## Expressions (Definitions 2.1, 2.3 to 2.6) -/

inductive Q | lam | pi | mu
  deriving DecidableEq, Repr

inductive E
  | v (k : Nat) | U (i : Nat) | cc (j : Nat) | rr (k : Nat) | fin
  | app (a b : E) | bar (C B : E) | bnd (q : Q) (x : Nat) (A b : E)
  deriving DecidableEq, Repr

namespace E
abbrev lam := bnd .lam
abbrev pi := bnd .pi
abbrev mu := bnd .mu

def size : E → Nat
  | app a b => size a + size b + 1
  | bar a b => size a + size b + 1
  | bnd _ _ A b => size A + size b + 1
  | _ => 1

/-- `Free x e` -/
def free (x : Nat) : E → Bool
  | v y => y == x
  | app a b => free x a || free x b
  | bar a b => free x a || free x b
  | bnd _ y A b => free x A || (y != x && free x b)
  | _ => false

/-- The variable `x` is one of the symbols of `e`. -/
def occurs (x : Nat) : E → Bool
  | v y => y == x
  | app a b => occurs x a || occurs x b
  | bar a b => occurs x a || occurs x b
  | bnd _ y A b => y == x || occurs x A || occurs x b
  | _ => false

/-- The number of the new variable (Definition 2.3). For several strings, the maximum is taken. -/
def new : E → Nat
  | v k => k + 1
  | app a b => max (new a) (new b)
  | bar a b => max (new a) (new b)
  | bnd _ y A b => max (y + 1) (max (new A) (new b))
  | _ => 0

/-- `ren z y b` is `b⟨z/y⟩`. -/
def ren (z y : Nat) : E → E
  | v x => if x = y then v z else v x
  | app a b => app (ren z y a) (ren z y b)
  | bar a b => bar (ren z y a) (ren z y b)
  | bnd q x A d => if x = y then bnd q x (ren z y A) d else bnd q x (ren z y A) (ren z y d)
  | e => e

theorem size_ren (z y : Nat) (e : E) : size (ren z y e) = size e := by
  induction e with
  | v x => simp only [ren]; split <;> rfl
  | bnd q x A d ih1 ih2 => simp only [ren]; split <;> simp [size, ih1, ih2]
  | _ => simp_all [ren, size]

/-- `sub c x a` is `a[c/x]`. -/
def sub (c : E) (x : Nat) (a : E) : E :=
  if free x a = false then a else
  match a with
  | app d f => app (sub c x d) (sub c x f)
  | bar C B => bar (sub c x C) (sub c x B)
  | bnd q y A b =>
    if y = x ∨ free x b = false then bnd q y (sub c x A) b
    else if free y c = false then bnd q y (sub c x A) (sub c x b)
    else bnd q (max (new b) (new c)) (sub c x A) (sub c x (ren (max (new b) (new c)) y b))
  | _ => c
termination_by size a
decreasing_by all_goals simp only [size, size_ren]; omega

theorem sub_not_free {c a : E} {x : Nat} (h : free x a = false) : sub c x a = a := by
  rw [sub.eq_def, ite_eq_left h]
theorem sub_var (c : E) (x : Nat) : sub c x (v x) = c := by
  rw [sub.eq_def]; simp [free]
theorem sub_app (c a b : E) (x : Nat) : sub c x (app a b) = app (sub c x a) (sub c x b) := by
  by_cases h : free x (app a b) = false
  · have h' := h; simp only [free, Bool.or_eq_false_iff] at h'
    rw [sub_not_free h, sub_not_free h'.1, sub_not_free h'.2]
  · rw [sub.eq_def, ite_eq_right h]
/-- Condition 2 of Definition 2.6 -/
theorem sub_bnd {c A b : E} {x y : Nat} {q : Q} (h1 : y ≠ x) (h2 : free y c = false) :
    sub c x (bnd q y A b) = bnd q y (sub c x A) (sub c x b) := by
  by_cases h : free x (bnd q y A b) = false
  · have h' := h; simp only [free, Bool.or_eq_false_iff, Bool.and_eq_false_iff] at h'
    have hb : free x b = false := h'.2.resolve_left (by simp [h1])
    rw [sub_not_free h, sub_not_free h'.1, sub_not_free hb]
  · rw [sub.eq_def, ite_eq_right h]
    by_cases hb : free x b = false
    · simp only [hb, or_true, ite_true]; rw [sub_not_free hb]
    · have hc : ¬ (y = x ∨ free x b = false) := fun k => k.elim h1 hb
      simp only []; rw [ite_eq_right hc, ite_eq_left h2]

theorem free_new {e : E} {n : Nat} (h : new e ≤ n) : free n e = false := by
  induction e with
  | v k => simp only [new] at h; simp only [free, beq_eq_false_iff_ne]; omega
  | app a b iha ihb => simp only [new] at h; simp [free, iha (by omega), ihb (by omega)]
  | bar a b iha ihb => simp only [new] at h; simp [free, iha (by omega), ihb (by omega)]
  | bnd q y A b iha ihb => simp only [new] at h; simp [free, iha (by omega), ihb (by omega)]
  | _ => rfl
theorem free_occurs {e : E} {n : Nat} (h : occurs n e = false) : free n e = false := by
  induction e with
  | app a b iha ihb => simp_all [free, occurs]
  | bar a b iha ihb => simp_all [free, occurs]
  | bnd q y A b iha ihb => simp_all [free, occurs]
  | _ => simp_all [free, occurs]

/-- `A → B` -/
def arrow (A B : E) : E := pi (new B) A B

/-! ## Constructor lists and the type of the recursor (§4.1.4, §4.2, §4.3, §4.6.2) -/

def number : E → Nat | bar _ D => number D + 1 | _ => 0
def con : E → Nat → E | bar C _, 0 => C | bar _ D, j + 1 => con D j | _, _ => U 0
def arity : E → Nat | bnd .pi _ _ E => arity E + 1 | _ => 0

def Kind (i : Nat) : E → Bool | U j => j == i | bnd .pi _ _ E => Kind i E | _ => false
def Goal (x : Nat) : E → Bool | v y => y == x | app a b => Goal x a && !free x b | _ => false
def Rec (x : Nat) : E → Bool
  | bnd .pi y A E => !free x A && y != x && Rec x E
  | D => Goal x D
def Con (x : Nat) : E → Bool
  | bnd .pi y D E => y != x && Con x E && (!free x D || Rec x D && !free y E)
  | C => Goal x C
def Lst (x : Nat) : E → Bool | bar C D => Con x C && Lst x D | B => B == fin

def hyp (D : E) (x : Nat) (P e : E) : E :=
  if Goal x D then app (sub P x D) e else
  match D with
  | bnd .pi y A E =>
    let z := max (max (new D) (x + 1)) (max (new P) (new e))
    pi z A (hyp (ren z y E) x P (app e (v z)))
  | _ => U 0
termination_by size D
decreasing_by simp only [size, size_ren]; omega

def case (C : E) (x : Nat) (M P e : E) : E :=
  if Goal x C then app (sub P x C) e else
  match C with
  | bnd .pi y D E =>
    let z := max (max (new C) (x + 1)) (max (new M) (max (new P) (new e)))
    if free x D = false then pi z D (case (ren z y E) x M P (app e (v z)))
    else pi z (sub M x D) (arrow (hyp D x P (v z)) (case (ren z y E) x M P (app e (v z))))
  | _ => U 0
termination_by size C
decreasing_by all_goals simp only [size, size_ren]; omega

def cases (B : E) (j : Nat) (x : Nat) (M P A : E) : E :=
  match B with
  | bar C D => arrow (case C x M P (app (cc j) M)) (cases D (j + 1) x M P A)
  | _ => A

def motive (A e : E) (k : Nat) : E :=
  match A with
  | U _ => arrow e (U k)
  | bnd .pi y D E => let z := max (new A) (new e); pi z D (motive (ren z y E) (app e (v z)) k)
  | _ => U 0
termination_by size A
decreasing_by simp only [size, size_ren]; omega

def final (A e P : E) : E :=
  match A with
  | U _ => let z := max (new e) (new P); pi z e (app P (v z))
  | bnd .pi y D E =>
    let z := max (new A) (max (new e) (new P)); pi z D (final (ren z y E) (app e (v z)) (app P (v z)))
  | _ => U 0
termination_by size A
decreasing_by simp only [size, size_ren]; omega

/-- The type of the recursor of `μ x : A. B`. -/
def rectype (x : Nat) (A B : E) (k : Nat) : E :=
  let M := mu x A B; let z := new M
  pi z (motive A M k) (cases B 0 x M (v z) (final A M (v z)))

/-! ## The equations of the recursor (§4.3.2, §4.6.2) -/

/-- `app(e, w)` -/
def apps : E → List E → E | e, [] => e | e, a :: w => apps (app e a) w

def call (D : E) (x : Nat) (R e : E) : E :=
  if Goal x D then app (sub R x D) e else
  match D with
  | bnd .pi y A E =>
    let z := max (max (new D) (x + 1)) (max (new R) (new e))
    lam z A (call (ren z y E) x R (app e (v z)))
  | _ => U 0
termination_by size D
decreasing_by simp only [size, size_ren]; omega

def result (x : Nat) (R : E) : E → E → List E → E
  | _, g, [] => g
  | bnd .pi y D E, g, a :: w =>
    if free x D = false then result x R (sub a y E) (app g a) w
    else result x R E (app (app g a) (call D x R a)) w
  | _, _, _ => U 0

/-- The type of the value of a constructor for the arguments `w`. -/
def goal : E → List E → E
  | C, [] => C
  | bnd .pi y _ E, a :: w => goal (sub a y E) w
  | _, _ => U 0
end E
open E

/-! ## Judgments and rules (Definitions 3.1 to 3.3, §3.2, §4.4, §4.6.2) -/

abbrev Ctx := List (Nat × E)
def declared (x : Nat) (Γ : Ctx) : Prop := ∃ A, (x, A) ∈ Γ

inductive J | el (a A : E) | eq (a b A : E)
def J.sub (c : E) (x : Nat) : J → J
  | el a A => el (E.sub c x a) (E.sub c x A)
  | eq a b A => eq (E.sub c x a) (E.sub c x b) (E.sub c x A)

inductive Judgment | ctx (Γ : Ctx) | jd (Γ : Ctx) (j : J)
open Judgment J

/-- The function `R` in *Computation of recursors* -/
abbrev recFun (x : Nat) (A B : E) (k : Nat) (P : E) (u : List E) : E :=
  apps (app (rr k) (mu x A B)) (P :: u)
/-- The left side of the equation in *Computation of recursors* -/
abbrev leftSide (x : Nat) (A B : E) (k : Nat) (P : E) (u : List E) (j : Nat) (w : List E) : E :=
  app (E.sub (recFun x A B k P u) x (goal (con B j) w)) (apps (app (cc j) (mu x A B)) w)

inductive Der : Judgment → Prop
  -- §3.2.1
  | empty : Der (ctx [])
  | declaration {Γ x A i} : Der (jd Γ (el A (U i))) → ¬ declared x Γ → Der (ctx (Γ ++ [(x, A)]))
  | variable {Γ x A} : Der (ctx Γ) → (x, A) ∈ Γ → Der (jd Γ (el (v x) A))
  | weakening {Γ Δ j} : Der (jd Γ j) → Der (ctx Δ) → (∀ p, p ∈ Γ → p ∈ Δ) → Der (jd Δ j)
  | substitution {Γ x A j c} : Der (jd (Γ ++ [(x, A)]) j) → Der (jd Γ (el c A)) → Der (jd Γ (j.sub c x))
  -- §3.2.2
  | universe {Γ i} : Der (ctx Γ) → Der (jd Γ (el (U i) (U (i + 1))))
  | piType {Γ x A B i j} : Der (jd Γ (el A (U i))) → Der (jd (Γ ++ [(x, A)]) (el B (U j))) →
      Der (jd Γ (el (pi x A B) (U (max i j))))
  | conversion {Γ a A B i} : Der (jd Γ (el a A)) → Der (jd Γ (eq A B (U i))) → Der (jd Γ (el a B))
  -- §3.2.3
  | intro {Γ x A b B} : Der (jd (Γ ++ [(x, A)]) (el b B)) → Der (jd Γ (el (lam x A b) (pi x A B)))
  | elim {Γ f x A B a} : Der (jd Γ (el f (pi x A B))) → Der (jd Γ (el a A)) →
      Der (jd Γ (el (app f a) (E.sub a x B)))
  | computation {Γ x A b B a} : Der (jd (Γ ++ [(x, A)]) (el b B)) → Der (jd Γ (el a A)) →
      Der (jd Γ (eq (app (lam x A b) a) (E.sub a x b) (E.sub a x B)))
  | uniqueness {Γ f x A B} : Der (jd Γ (el f (pi x A B))) → free x f = false →
      Der (jd Γ (eq f (lam x A (app f (v x))) (pi x A B)))
  -- §3.2.4
  | refl {Γ a A} : Der (jd Γ (el a A)) → Der (jd Γ (eq a a A))
  | symm {Γ a b A} : Der (jd Γ (eq a b A)) → Der (jd Γ (eq b a A))
  | trans {Γ a b c A} : Der (jd Γ (eq a b A)) → Der (jd Γ (eq b c A)) → Der (jd Γ (eq a c A))
  | right {Γ a b A} : Der (jd Γ (eq a b A)) → Der (jd Γ (el b A))
  | convEq {Γ a b A B i} : Der (jd Γ (eq a b A)) → Der (jd Γ (eq A B (U i))) → Der (jd Γ (eq a b B))
  | renLam {Γ x A b C z} : Der (jd Γ (el (lam x A b) C)) → occurs z b = false →
      Der (jd Γ (eq (lam x A b) (lam z A (ren z x b)) C))
  | renPi {Γ x A B C z} : Der (jd Γ (el (pi x A B) C)) → occurs z B = false →
      Der (jd Γ (eq (pi x A B) (pi z A (ren z x B)) C))
  | eqApp {Γ f g x A B a b} : Der (jd Γ (eq f g (pi x A B))) → Der (jd Γ (eq a b A)) →
      Der (jd Γ (eq (app f a) (app g b) (E.sub a x B)))
  | eqLam {Γ x A A' b b' B i} : Der (jd Γ (eq A A' (U i))) → Der (jd (Γ ++ [(x, A)]) (eq b b' B)) →
      Der (jd Γ (eq (lam x A b) (lam x A' b') (pi x A B)))
  | eqPi {Γ x A A' B B' i j} : Der (jd Γ (eq A A' (U i))) → Der (jd (Γ ++ [(x, A)]) (eq B B' (U j))) →
      Der (jd Γ (eq (pi x A B) (pi x A' B') (U (max i j))))
  -- chapter 4
  | muType {Γ x A B i l} : Der (jd Γ (el A (U l))) →
      (∀ j, j < number B → Der (jd (Γ ++ [(x, A)]) (el (con B j) (U i)))) →
      Kind i A = true → Lst x B = true → Der (jd Γ (el (mu x A B) A))
  | constructor {Γ x A B j} : Der (jd Γ (el (mu x A B) A)) → j < number B →
      Der (jd Γ (el (app (cc j) (mu x A B)) (E.sub (mu x A B) x (con B j))))
  | recursor {Γ x A B k} : Der (jd Γ (el (mu x A B) A)) →
      Der (jd Γ (el (app (rr k) (mu x A B)) (rectype x A B k)))
  | compRec {Γ x A B k P u j w C} :
      Der (jd Γ (el (leftSide x A B k P u j w) C)) → u.length = number B → j < number B → w.length = arity (con B j) →
      (∀ a, a ∈ w → free x a = false) →
      Der (jd Γ (eq (leftSide x A B k P u j w)
        (result x (recFun x A B k P u) (con B j) (u.getD j (U 0)) w) C))
  | renMu {Γ x A B C z} : Der (jd Γ (el (mu x A B) C)) → occurs z B = false →
      Der (jd Γ (eq (mu x A B) (mu z A (ren z x B)) C))
  | eqMu {Γ x A A' B B' i l} : Der (jd Γ (el (mu x A B) A)) → Der (jd Γ (el (mu x A' B') A')) →
      Der (jd Γ (eq A A' (U l))) →
      (∀ j, j < number B → Der (jd (Γ ++ [(x, A)]) (eq (con B j) (con B' j) (U i)))) →
      Kind i A = true → number B = number B' → Der (jd Γ (eq (mu x A B) (mu x A' B') A))
  | eqCon {Γ x A B x' A' B' j C} : Der (jd Γ (el (app (cc j) (mu x A B)) C)) →
      Der (jd Γ (eq (mu x A B) (mu x' A' B') A)) →
      Der (jd Γ (eq (app (cc j) (mu x A B)) (app (cc j) (mu x' A' B')) C))
  | eqRec {Γ x A B x' A' B' k C} : Der (jd Γ (el (app (rr k) (mu x A B)) C)) →
      Der (jd Γ (eq (mu x A B) (mu x' A' B') A)) →
      Der (jd Γ (eq (app (rr k) (mu x A B)) (app (rr k) (mu x' A' B')) C))

/-! ## Lemma 4.1 (values of constructors) -/

theorem apps_end (e : E) (w : List E) (a : E) : apps e (w ++ [a]) = app (apps e w) a := by
  induction w generalizing e with
  | nil => rfl
  | cons b w ih => exact ih (app e b)

theorem list_end (w : List E) : w = [] ∨ ∃ t a, w = t ++ [a] := by
  induction w with
  | nil => exact .inl rfl
  | cons b w ih =>
    rcases ih with rfl | ⟨t, a, rfl⟩
    · exact .inr ⟨[], b, rfl⟩
    · exact .inr ⟨b :: t, a, rfl⟩

theorem apps_ne_cc (j l : Nat) (M : E) (w : List E) : apps (app (cc j) M) w ≠ cc l := by
  rcases list_end w with rfl | ⟨t, a, rfl⟩
  · intro h; cases h
  · rw [apps_end]; intro h; cases h

theorem lemma_4_1 (j l : Nat) (M M' : E) : ∀ (n : Nat) (w w' : List E), w.length = n →
    apps (app (cc j) M) w = apps (app (cc l) M') w' → j = l ∧ M = M' ∧ w = w' := by
  intro n
  induction n with
  | zero =>
    intro w w' hn h
    obtain rfl := List.length_eq_zero_iff.1 hn
    rcases list_end w' with rfl | ⟨t, a, rfl⟩
    · cases h; exact ⟨rfl, rfl, rfl⟩
    · rw [apps_end] at h; injection h with h _; exact (apps_ne_cc _ _ _ _ h.symm).elim
  | succ n ih =>
    intro w w' hn h
    rcases list_end w with rfl | ⟨t, a, rfl⟩
    · cases hn
    rw [apps_end] at h
    rcases list_end w' with rfl | ⟨t', b, rfl⟩
    · injection h with h _; exact (apps_ne_cc _ _ _ _ h).elim
    · rw [apps_end] at h; injection h with h1 h2
      obtain ⟨a1, a2, a3⟩ := ih t t' (by simpa using hn) h1
      exact ⟨a1, a2, by rw [a3, h2]⟩

/-! ## Built elements (Definition 4.5) -/

def inner (x : Nat) (M : E) : E → List E → List E
  | bnd .pi y D E, a :: w => if D = v x then a :: inner x M E w else inner x M (sub a y E) w
  | _, _ => []
def outer (x : Nat) (M : E) : E → List E → List (E × E)
  | bnd .pi y D E, a :: w =>
    if D = v x then outer x M E w else (a, sub M x D) :: outer x M (sub a y E) w
  | _, _ => []

inductive Built (Γ : Ctx) (x i : Nat) (B : E) : E → Prop
  | mk (j : Nat) (w : List E) : j < number B → w.length = arity (con B j) →
      (∀ a, a ∈ w → free x a = false) →
      (∀ a, a ∈ inner x (mu x (U i) B) (con B j) w → Built Γ x i B a) →
      (∀ p, p ∈ outer x (mu x (U i) B) (con B j) w → Der (jd Γ (el p.1 p.2))) →
      Built Γ x i B (apps (app (cc j) (mu x (U i) B)) w)

/-! ## The numbers: the derivation in §4.4 and Theorem 4.2 -/

def NB : E := bar (v 0) (bar (pi 1 (v 0) (v 0)) fin)
def N : E := mu 0 (U 0) NB
def zero : E := app (cc 0) N
def succ : E := app (cc 1) N
def num : Nat → E | 0 => zero | n + 1 => app succ (num n)

/-- `N` is written with arrows as in the book. -/
example : NB = bar (v 0) (bar (arrow (v 0) (v 0)) fin) := rfl

theorem nType : Der (jd [] (el N (U 0))) := by
  have s1 := Der.empty
  have s2 : Der (jd [] (el (U 0) (U 1))) := .universe s1
  have s3 : Der (ctx [(0, U 0)]) := .declaration s2 (by rintro ⟨_, h⟩; cases h)
  have s4 : Der (jd [(0, U 0)] (el (v 0) (U 0))) := .variable s3 (by simp)
  have s5 : Der (ctx [(0, U 0), (1, v 0)]) := .declaration s4 (by rintro ⟨_, h⟩; simp at h)
  have s6 : Der (jd [(0, U 0), (1, v 0)] (el (v 0) (U 0))) := .variable s5 (by simp)
  have s7 : Der (jd [(0, U 0)] (el (pi 1 (v 0) (v 0)) (U 0))) := .piType s4 s6
  refine .muType (i := 0) s2 ?_ (by decide) (by decide)
  intro j hj
  match j, hj with
  | 0, _ => exact s4
  | 1, _ => exact s7
  | j + 2, hj => simp only [NB, number] at hj; omega

theorem zeroType : Der (jd [] (el zero N)) := by
  have h := Der.constructor (j := 0) nType (by decide)
  have e : E.sub N 0 (con NB 0) = N := sub_var _ _
  exact e ▸ h
theorem succType : Der (jd [] (el succ (pi 1 N N))) := by
  have h := Der.constructor (j := 1) nType (by decide)
  have e : E.sub N 0 (con NB 1) = pi 1 N N := by
    show E.sub N 0 (pi 1 (v 0) (v 0)) = _
    rw [sub_bnd (by decide) (by decide), sub_var]
  exact e ▸ h

theorem free_num (x n : Nat) : free x (num n) = false := by
  induction n with
  | zero => simp [num, zero, N, NB, free]; omega
  | succ n ih => simp [num, succ, N, NB, free, ih]; omega
theorem free_N (x : Nat) : free x N = false := by simp [N, NB, free]; omega

/-- Theorem 4.2, part 1 -/
theorem theorem_4_2_1 {Γ : Ctx} (h : Der (ctx Γ)) (n : Nat) : Der (jd Γ (el (num n) N)) := by
  induction n with
  | zero => exact .weakening zeroType h (by simp)
  | succ n ih =>
    have := Der.elim (.weakening succType h (by simp)) ih
    rwa [sub_not_free (free_N 1)] at this

/-- Theorem 4.2, part 2 -/
theorem theorem_4_2_2 (Γ : Ctx) (e : E) : Built Γ 0 0 NB e ↔ ∃ n, e = num n := by
  constructor
  · intro h
    induction h with
    | mk j w hj hw _ _ _ ih =>
      match j, hj with
      | 0, _ =>
        obtain rfl := List.length_eq_zero_iff.1 hw
        exact ⟨0, rfl⟩
      | 1, _ =>
        match w, hw with
        | [a], _ =>
          obtain ⟨n, rfl⟩ := ih a (by simp [NB, con, inner])
          exact ⟨n + 1, rfl⟩
      | j + 2, hj => simp only [NB, number] at hj; omega
  · rintro ⟨n, rfl⟩
    induction n with
    | zero => exact .mk 0 [] (by decide) rfl (by simp) (by simp [NB, con, inner]) (by simp [NB, con, outer])
    | succ n ih =>
      refine .mk 1 [num n] (by decide) rfl (by simp [free_num]) ?_ ?_
      · simp only [NB, con, inner, ite_true]; intro a ha; simp at ha; exact ha ▸ ih
      · simp [NB, con, outer]

/-- Theorem 4.2, part 3 -/
theorem theorem_4_2_3 : ∀ j k : Nat, num j = num k → j = k := by
  intro j
  induction j with
  | zero => intro k h; cases k with
    | zero => rfl
    | succ k => exact absurd (lemma_4_1 0 1 N N 0 [] [num k] rfl h).1 (by decide)
  | succ j ih => intro k h; cases k with
    | zero => exact absurd (lemma_4_1 1 0 N N 1 [num j] [] rfl h).1 (by decide)
    | succ k => injection h with _ h; rw [ih k h]

/-! ## Theorem 4.3 (recursion on numerals) -/

def val (b g : E) : Nat → E | 0 => b | n + 1 => app (app g (num n)) (val b g n)

theorem theorem_4_3 {Γ : Ctx} {k n : Nat} {P b g : E} (hn : occurs n P = false)
    (s1 : Der (ctx Γ)) (s2 : Der (jd Γ (el b (app P zero))))
    (s3 : Der (jd Γ (el g (pi n N (arrow (app P (v n)) (app P (app succ (v n))))))))
    (s4 : Der (jd Γ (el (apps (app (rr k) N) [P, b, g]) (pi n N (app P (v n)))))) (m : Nat) :
    Der (jd Γ (eq (app (apps (app (rr k) N) [P, b, g]) (num m)) (val b g m) (app P (num m)))) := by
  have hP : free n P = false := free_occurs hn
  have hs : free n succ = false := by simp [succ, N, NB, free]; omega
  have a2 : ∀ m, Der (jd Γ (el (app (apps (app (rr k) N) [P, b, g]) (num m)) (app P (num m)))) := by
    intro m
    have := Der.elim s4 (theorem_4_2_1 s1 m)
    rwa [sub_app, sub_not_free hP, sub_var] at this
  have key : Der (jd Γ (eq (app (apps (app (rr k) N) [P, b, g]) (num m)) (val b g m) (app P (num m)))) ∧
      Der (jd Γ (el (val b g m) (app P (num m)))) := by
    induction m with
    | zero =>
      refine ⟨?_, s2⟩
      have := Der.compRec (Γ := Γ) (x := 0) (A := U 0) (B := NB) (k := k) (P := P) (u := [b, g])
        (j := 0) (w := []) (C := app P zero)
        (by show Der (jd Γ (el (app (E.sub _ 0 (v 0)) _) _)); rw [sub_var]; exact a2 0)
        rfl (by decide) rfl (by simp)
      have e : E.sub (apps (app (rr k) N) [P, b, g]) 0 (goal (con NB 0) []) = apps (app (rr k) N) [P, b, g] := sub_var _ _
      change Der (jd Γ (eq (app (E.sub (apps (app (rr k) N) [P, b, g]) 0 (goal (con NB 0) [])) zero) b _)) at this
      rwa [e] at this
    | succ m ih =>
      obtain ⟨i1, i2⟩ := ih
      have e : E.sub (apps (app (rr k) N) [P, b, g]) 0 (goal (con NB 1) [num m]) = apps (app (rr k) N) [P, b, g] := by
        show E.sub _ 0 (E.sub (num m) 1 (v 0)) = _
        rw [sub_not_free (a := v 0) (by decide), sub_var]
      have r : result 0 (apps (app (rr k) N) [P, b, g]) (con NB 1) g [num m]
          = app (app g (num m)) (app (apps (app (rr k) N) [P, b, g]) (num m)) := by
        show (if free 0 (v 0) = false then _ else app (app g (num m)) (call (v 0) 0 _ (num m))) = _
        rw [ite_eq_right (by decide), call.eq_def, ite_eq_left (by decide), sub_var]
      have c1 := Der.compRec (Γ := Γ) (x := 0) (A := U 0) (B := NB) (k := k) (P := P) (u := [b, g])
        (j := 1) (w := [num m]) (C := app P (num (m + 1)))
        (by
          show Der (jd Γ (el (app (E.sub (apps (app (rr k) N) [P, b, g]) 0 (goal (con NB 1) [num m])) (num (m + 1))) _))
          rw [e]; exact a2 (m + 1))
        rfl (by decide) rfl (by simp [free_num])
      change Der (jd Γ (eq (app (E.sub (apps (app (rr k) N) [P, b, g]) 0 (goal (con NB 1) [num m])) (num (m + 1)))
        (result 0 (apps (app (rr k) N) [P, b, g]) (con NB 1) g [num m]) _)) at c1
      rw [e, r] at c1
      have c2 := Der.elim s3 (theorem_4_2_1 s1 m)
      have hz : new (app P (app succ (v n))) ≠ n := by simp only [new]; omega
      rw [arrow, sub_bnd hz (free_num _ _), sub_app, sub_app, sub_app, sub_not_free hP, sub_not_free hs, sub_var] at c2
      have c3 := Der.eqApp (.refl c2) i1
      have hf : free (new (app P (app succ (v n)))) (app P (app succ (num m))) = false := by
        have h1 : free (new (app P (app succ (v n)))) P = false := free_new (by simp only [new]; omega)
        have h2 : free (new (app P (app succ (v n)))) succ = false := by simp [succ, N, NB, free]; omega
        simp only [free, h1, h2, free_num, Bool.or_self]
      rw [sub_not_free hf] at c3
      have c4 := Der.trans c1 c3
      exact ⟨c4, .right c4⟩
  exact key.1

/-! ## Contexts of derivable judgments declare no variable twice (Definition 3.1) -/

def Judgment.context : Judgment → Ctx | ctx Γ => Γ | jd Γ _ => Γ
theorem der_nodup {r : Judgment} (h : Der r) : (r.context.map Prod.fst).Nodup := by
  induction h with
  | empty => exact List.nodup_nil
  | @declaration Γ x A i _ hx ih =>
    simp only [Judgment.context, List.map_append, List.map_cons, List.map_nil]
    refine List.nodup_append.2 ⟨ih, by simp, ?_⟩
    intro a ha b hb hab
    simp at hb; subst hb; subst hab
    obtain ⟨⟨y, C⟩, hm, rfl⟩ := List.mem_map.1 ha
    exact hx ⟨C, hm⟩
  | substitution _ _ _ ih => exact ih
  | intro _ ih =>
    simp only [Judgment.context, List.map_append] at ih
    exact (List.nodup_append.1 ih).1
  | _ => assumption

/-! ## Examples: the type of a recursor (§4.3.1) and values of `result` -/

/-- Equality up to the names of bound variables, for the examples only -/
def same (n : Nat) : List (Nat × Nat) → E → E → Bool
  | l, v x, v y => match l.find? (fun p => p.1 == x || p.2 == y) with
    | some p => p.1 == x && p.2 == y | none => x == y
  | l, app a b, app c d => same n l a c && same n l b d
  | l, bar a b, bar c d => same n l a c && same n l b d
  | l, bnd q x A b, bnd q' y C d => q == q' && same n l A C && same n ((x, y) :: l) b d
  | _, a, b => a == b
#guard same 0 [] (rectype 0 (U 0) NB 0)
  (pi 9 (pi 8 N (U 0)) (pi 8 (app (v 9) zero) (pi 8 (pi 7 N (pi 6 (app (v 9) (v 7)) (app (v 9) (app succ (v 7)))))
    (pi 7 N (app (v 9) (v 7))))))
#guard !same 0 [] (rectype 0 (U 0) NB 0) (rectype 0 (U 0) NB 1)

#print axioms lemma_4_1
#print axioms theorem_4_2_1
#print axioms theorem_4_2_2
#print axioms theorem_4_2_3
#print axioms theorem_4_3
#print axioms der_nodup
end T
