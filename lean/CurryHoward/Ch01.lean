/-!
# Chapter 01 — Metatheory and inductive definitions

Illustrations for `docs/01-metatheory-and-inductive-definitions.md`.
Lean's own foundation is far stronger than the metatheory of the chapter,
so nothing here replaces the proofs in the text.
-/

namespace CurryHoward.Ch01

/-! ## Natural numbers (Definition 1.10) -/

inductive N where
  | zero : N
  | succ : N → N
  deriving DecidableEq, Repr

namespace N

/-- Addition by structural recursion on the second argument (Definition 1.16). -/
def add : N → N → N
  | m, zero => m
  | m, succ n => succ (add m n)

/-- Distinctness and injectivity come with every inductive type. -/
example (n : N) : zero ≠ succ n := N.noConfusion

example (m n : N) (h : succ m = succ n) : m = n := N.succ.inj h

/-- Lemma 1.19. -/
theorem succ_add (m n : N) : add (succ m) n = succ (add m n) := by
  induction n with
  | zero => rfl
  | succ n ih => show succ (add (succ m) n) = succ (succ (add m n)); rw [ih]

end N

/-! ## Implicational formulas (Definition 1.11) -/

inductive Form where
  | atom : Nat → Form
  | imp : Form → Form → Form
  deriving DecidableEq, Repr

namespace Form

/-- Number of atom occurrences (Definition 1.17). -/
def atoms : Form → Nat
  | atom _ => 1
  | imp a b => atoms a + atoms b

/-- Number of implication occurrences (Definition 1.17). -/
def arrows : Form → Nat
  | atom _ => 0
  | imp a b => arrows a + arrows b + 1

/-- Theorem 1.20, by structural induction. -/
theorem atoms_eq_arrows_succ (a : Form) : atoms a = arrows a + 1 := by
  induction a with
  | atom _ => rfl
  | imp a b iha ihb => simp only [atoms, arrows, iha, ihb]; omega

end Form

/-! ## The judgment `n even` (Definition 1.24)

Lean's `Prop` records only *that* a judgment holds. -/

inductive Even : Nat → Prop where
  | zero : Even 0
  | ss {n : Nat} : Even n → Even (n + 2)

/-- Theorem 1.29, left to right, by rule induction. -/
theorem Even.double {n : Nat} (h : Even n) : ∃ k, n = k + k := by
  induction h with
  | zero => exact ⟨0, rfl⟩
  | ss _ ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 1, by omega⟩

/-- Theorem 1.29, right to left, by structural induction on `k`. -/
theorem even_double (k : Nat) : Even (k + k) := by
  induction k with
  | zero => exact Even.zero
  | succ k ih =>
    have h : k + 1 + (k + 1) = k + k + 2 := by omega
    rw [h]
    exact Even.ss ih

/-- Example 1.31: inversion shows that `1 even` has no derivation. -/
theorem not_even_one : ¬ Even 1 := by
  intro h
  cases h

/-- Theorem 1.36(1): the rule from `n even` to `n + 4 even` is derivable. The type
alone says only that the rule is admissible. That it is derivable shows in the
proof, which applies constructors to `h` and does not inspect it. -/
theorem Even.four {n : Nat} (h : Even n) : Even (n + 4) :=
  Even.ss (Even.ss h)

/-- Theorem 1.36(2): the rule from `n + 2 even` to `n even` is admissible. -/
theorem Even.inv {n : Nat} (h : Even (n + 2)) : Even n := by
  cases h with
  | ss h' => exact h'

/-! ## Derivations as objects (Definition 1.23)

In `Type` rather than `Prop`, a derivation is data that can be inspected. -/

inductive EvenDer : Nat → Type where
  | zero : EvenDer 0
  | ss {n : Nat} : EvenDer n → EvenDer (n + 2)

/-- The number of rule instances in a derivation. -/
def EvenDer.size : {n : Nat} → EvenDer n → Nat
  | _, .zero => 1
  | _, .ss d => d.size + 1

/-- The derivation of `4 even` from Example 1.25. -/
def fourEven : EvenDer 4 := .ss (.ss .zero)

example : fourEven.size = 3 := rfl

/-- The algorithm inside the proof of Theorem 1.29 (Example 1.30): a
derivation of `n even` yields the `k` with `n = k + k`. -/
def EvenDer.half : {n : Nat} → EvenDer n → Nat
  | _, .zero => 0
  | _, .ss d => d.half + 1

example : fourEven.half = 2 := rfl

/-! ## Contexts and membership (Definitions 1.12 and 1.26) -/

inductive Ctx where
  | empty : Ctx
  | snoc : Ctx → Form → Ctx

namespace Ctx

/-- Concatenation, by recursion on the second argument (Definition 1.18). -/
def append : Ctx → Ctx → Ctx
  | g, empty => g
  | g, snoc d b => snoc (append g d) b

end Ctx

inductive Mem : Form → Ctx → Prop where
  | here {g : Ctx} {a : Form} : Mem a (Ctx.snoc g a)
  | there {g : Ctx} {a b : Form} : Mem a g → Mem a (Ctx.snoc g b)

/-- Theorem 1.32, by structural induction on `d`. -/
theorem Mem.append_right {a : Form} {g : Ctx} (h : Mem a g) :
    ∀ d : Ctx, Mem a (Ctx.append g d) := by
  intro d
  induction d with
  | empty => exact h
  | snoc d _ ih => exact Mem.there ih

end CurryHoward.Ch01
