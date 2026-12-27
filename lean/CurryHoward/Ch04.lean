/-!
# Chapter 4. Inductive types

The definitions and proofs of §4.1, §4.6.3 and §4.7, written with recursors. Section 4.9 of the book
quotes this file.
-/
namespace CurryHoward.Ch04

/-! ## The numbers and the formulas (§4.1) -/

inductive N : Type
  | zero : N
  | succ : N → N

inductive Form : Type
  | atom : N → Form
  | imp : Form → Form → Form

open N Form

/-- The function that doubles a number. -/
noncomputable def double : N → N :=
  N.rec (motive := fun _ => N) zero (fun _ z => succ (succ z))

example : double zero = zero := rfl
example (a : N) : double (succ a) = succ (succ (double a)) := rfl

/-! ## Types of §4.2.2 -/

inductive Empty : Type

inductive Unit : Type
  | star : Unit

inductive Tree : Type
  | leaf : Tree
  | node : (N → Tree) → Tree

/-- The lists of `n` elements of `A` (§4.6.1). -/
inductive Vec (A : Type) : N → Type
  | nil : Vec A zero
  | cons : (y : N) → A → Vec A y → Vec A (succ y)

/-! ## Equality (§4.6.3) -/

inductive Equal {A : Type} (a : A) : A → Type
  | refl : Equal a a

open Equal

noncomputable def sym {A : Type} {a b : A} (e : Equal a b) : Equal b a :=
  Equal.rec (motive := fun y _ => Equal y a) refl e

noncomputable def trans {A : Type} {a b c : A} (d : Equal a b) (e : Equal b c) : Equal a c :=
  Equal.rec (motive := fun y _ => Equal a y) d e

noncomputable def cong {A B : Type} (f : A → B) {a b : A} (e : Equal a b) : Equal (f a) (f b) :=
  Equal.rec (motive := fun y _ => Equal (f a) (f y)) refl e

/-! ## The numbers are freely generated (Theorem 4.4) -/

noncomputable def F : N → Type :=
  N.rec (motive := fun _ => Type) Unit (fun _ _ => Empty)

noncomputable def pred : N → N :=
  N.rec (motive := fun _ => N) zero (fun y _ => y)

noncomputable def induction (P : N → Type) (b : P zero) (g : (y : N) → P y → P (succ y)) :
    (y : N) → P y :=
  N.rec (motive := P) b g

noncomputable def zero_ne_succ (x : N) (e : Equal zero (succ x)) : Empty :=
  Equal.rec (a := zero) (motive := fun y _ => F y) Unit.star e

noncomputable def succ_injective (x y : N) (e : Equal (succ x) (succ y)) : Equal x y :=
  cong pred e

/-! ## The formulas are freely generated (Theorem 4.5) -/

noncomputable def G : Form → Type :=
  Form.rec (motive := fun _ => Type) (fun _ => Unit) (fun _ _ _ _ => Empty)

noncomputable def arg : Form → N :=
  Form.rec (motive := fun _ => N) (fun y => y) (fun _ _ _ _ => zero)

noncomputable def left : Form → Form :=
  Form.rec (motive := fun _ => Form) atom (fun x _ _ _ => x)

noncomputable def right : Form → Form :=
  Form.rec (motive := fun _ => Form) atom (fun _ y _ _ => y)

noncomputable def atom_ne_imp (n : N) (x y : Form) (e : Equal (atom n) (imp x y)) : Empty :=
  Equal.rec (a := atom n) (motive := fun x' _ => G x') Unit.star e

noncomputable def atom_injective (n n' : N) (e : Equal (atom n) (atom n')) : Equal n n' :=
  cong arg e

noncomputable def imp_injective_left (x y x' y' : Form) (e : Equal (imp x y) (imp x' y')) :
    Equal x x' :=
  cong left e

noncomputable def imp_injective_right (x y x' y' : Form) (e : Equal (imp x y) (imp x' y')) :
    Equal y y' :=
  cong right e

/-! ## Only one function (Theorem 4.6) -/

noncomputable def only_one {A : Type} (b : A) (g : N → A → A) (f f' : N → A)
    (d : Equal (f zero) b) (d' : Equal (f' zero) b)
    (e : (y : N) → Equal (f (succ y)) (g y (f y)))
    (e' : (y : N) → Equal (f' (succ y)) (g y (f' y))) :
    (y : N) → Equal (f y) (f' y) :=
  N.rec (motive := fun y => Equal (f y) (f' y))
    (trans d (sym d'))
    (fun y z => trans (trans (e y) (cong (g y) z)) (sym (e' y)))

end CurryHoward.Ch04
