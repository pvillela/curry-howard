# How Lean checks the metatheory

Status as of 2026-12-22. The Lean proofs date from 2026-12-15, except those about the truth example
(§0.7.5), which were added on 2026-12-22. This note describes what `lean/audit/Metatheory.lean`
checks about chapter 0 (`docs/00-1-first-layer.md` and `docs/00-2-second-layer.md`), what it does
not check, and how the gaps could be closed. It is kept for later exploration.

The audit has two parts. They correspond to the two kinds of proof in Chapter 0: proofs in
$\mathbf M$ and its extensions (§0.7), and proofs about these theories (§0.11).

## Part 1: theorems derived from the axioms (§0.7)

Lean is not told what a string is. The audit declares an abstract structure `Strings`, with a
type `Str`, a predicate `Sym`, an element `e` for $\epsilon,$ and an operation `app` for
$\ast.$ Its fields include the axioms S1a, S1b, S2, S3 and SI as hypotheses. S4 is an extra
hypothesis of each theorem that needs it. The structures `Classes`, `Numbers` and `Truth` add, in
the same way, the defining stipulations of inductive definitions, those of $\mathsf N,$ $+$ and
$\mathsf{len},$ and those of $\mathsf{Form},$ $\mathsf{hd},$ $\mathsf{tl},$ $\mathsf{at}$ and
$\mathsf{tr}$ (§0.7.5), with the axioms Ca and Cb.

Theorems 0.7, 0.8, 0.10, 0.12 to 0.14, 0.16 and 0.17, Lemma 0.11 (the empty string), Corollary 0.15
(all classes split uniquely), Lemma 0.18 (being a natural number is decidable), Theorem 0.20
(implication), the examples about functions meant for certain classes (§0.5.3.8 and §0.5.3.9), and
the examples of §0.7.5 are proved in Lean from these hypotheses alone. Since `Str` is arbitrary, a
Lean proof cannot use any property of strings that the axioms do not state.

The command `#print axioms` lists the axioms of Lean itself that each proof uses. None of the
proofs in this part uses `Classical.choice`, so none uses excluded middle, as an
intuitionistic theory requires. Some use `propext` and `Quot.sound`, which are harmless here.

**Limits.**

- Lean's logic is much stronger than first-order logic. In Lean, SI is assumed for every
  predicate on `Str`, while in $\mathbf M$ it holds only for formulas. So the check shows that a
  theorem follows from the axioms, but not that its proof uses induction only on formulas. That
  is checked by reading the proofs.
- The statements in Lean are matched with those in the chapter by hand, not mechanically.

## Part 2: the steps of Theorem 0.26 (§0.11)

Here Lean reasons about strings, as §0.11 does. Strings are modelled concretely, as lists of
symbols with decidable equality. For this model, the audit proves the steps of the proof of
Theorem 0.26:

- the fundamental axioms are true;
- the axioms for $\mathsf{cond}$ determine it;
- an inductive definition determines its classes, and they exist;
- the strings in these classes split uniquely, and membership in them can be decided;
- for each of the three forms of function definition, exactly one function, or family of
  functions, satisfies the stipulations, both with and without classes of parameters.

Proofs about $\mathbf M$ may use ordinary reasoning, including classical logic. So the use of
`Classical.choice` in the proof for structural recursion is allowed.

**Limits.**

- The terms $e_0,$ $e_1$ and $e_c$ are modelled as computations that evaluate their recursive
  calls from the inside out. They are not terms of $\mathbf M.$
- In structural recursion, the parameters of all functions have one common type. A separate
  condition for each function says which lists of parameters it accepts: those of the right
  length, with the parameters in their classes. That this suffices is argued in the comment of
  `structural_recursion_classes`, and not checked.
- In the same way, a structural recursion for only some of the classes is covered by the case of
  all classes: for each missing class, a function with the value $\epsilon$ everywhere is added.
- Each step is checked by itself. The whole sequence of definitions is not assembled into one
  model.

## Not checked

Lemmas 0.24 (substitution) and 0.25 (soundness) are about the formulas and proofs of
$\mathbf M$ as syntax. The audit has no representation of this syntax, so neither lemma is
checked. This gap, together with the restriction of SI to formulas in part 1, is the largest.

Also not checked:

- Lemmas 0.2 (substituting variables) and 0.6 (renaming bound variables), which are about the syntax
  of formulas, and Lemma 0.4 (order of quantifiers), which holds for the logic of Lean itself.
- Lemma 0.3, about the rules for equality. Lean's own equality is used instead.
- Lemma 0.5 (regrouping). In Lean, `cat` groups to the right, so the lemma is not needed there. That
  the groupings agree is not shown.
- Lemma 0.1 (unique reading), which is about the marks of terms and formulas.
- Lemma 0.19 (further definitions) and Theorem 0.21 (Heyting arithmetic), which are about proofs.
- Lemmas 0.22 and 0.23 (induction and recursion on numbers), which derive from the principles of the
  second layer what Lean has already.
- The part of the proof of Theorem 0.26 which shows that the classes of an inductive definition
  consist of the strings that can be built by finitely many applications of Formation.

Lemma 0.9 has no Lean theorem of its own. Its case distinction is part of the proof of
`equality_decidable` (Theorem 0.10).

## Possible extension

To close the gap, the terms, formulas and proofs of $\mathbf M$ and its extensions would be
defined in Lean as data, and the following would be proved there:

- the substitution lemma and the soundness lemma, for the interpretation over lists of symbols;
- the theorems of §0.7 as proofs in $\mathbf M,$ so that SI is used only for formulas;
- Theorem 0.26 for the whole sequence of definitions, with right-hand sides that are terms of
  $\mathbf M.$

This is a substantial piece of work, but feasible. Its size has not been estimated.

## A checker for extensions

A smaller step, useful by itself: Lean code that checks mechanically that the definitions of an
extension of $\mathbf M$ are well-formed. It takes the results about $\mathbf M$ as given, in
particular Theorem 0.26, which says that every well-formed extension has exactly one intended
interpretation. It only checks that a given extension is well-formed, and computes its
stipulations.

**What it checks.** For an extension $\mathbf M(D_1, \dots, D_n),$ the checker goes through the
definitions in order. It keeps track of the vocabulary so far, with the kind and arity of each
mark, and checks each $D_i$ against it:

- Every definition: its new marks are different from the earlier ones and from each other.
- An inductive definition: in each signature $c : Q_1 \times \dots \times Q_k \to P,$ the mark
  $P$ is new, and each $Q_j$ is new or an earlier class mark.
- A function definition:
  - the class mark of each parameter is an earlier one;
  - in each of $e,$ $e_0,$ $e_1$ and $e_c,$ the variables are among those allowed, and the
    constants and function marks are earlier ones or, where allowed, new ones;
  - the terms are formed correctly, with the right number of arguments for each function mark;
  - in (b), every occurrence of $f$ in $e_1$ has the variable $x$ as its last argument;
  - in (c), every occurrence of a new $f_l$ in $e_c$ has as its last argument a variable $x_j$
    such that $Q_j$ is $P_l.$

**Stipulations are computed, not checked.** The stipulations of a definition are determined by
it: Constant, Difference, Formation and Exhaustion for an inductive definition, and Explicit,
Empty, Symbol, Constructor and Outside, with $\delta$ or $\delta_i,$ for a function definition.
The checker computes them from the definition. This rules out errors such as a missing
Difference stipulation or a wrong $\delta.$

**Design.**

- The terms and formulas of $\mathbf M,$ and definitions in the forms of §0.5, are ordinary Lean
  data types. Marks are named by strings.
- A function `wellFormed` checks a list of definitions and returns true or false, with a message
  for the first violation. A function `stipulations` computes the stipulations of a definition.
- Each extension that a chapter uses is written once as Lean data and checked with `#guard`.
  Ill-formed definitions are checked to be rejected, for example a recursive call
  $f(y_1, f(y_1, x)).$
- Optionally, Lean renders the stipulations in the notation of the chapters, as rows of the
  tables, and a test compares them with the tables in the Markdown files. The column "Meaning"
  is prose and is not compared.

Lean's own `inductive` and `def` are not suitable for this. Lean checks its definitions by its
own rules, which differ from those of §0.5: it has types instead of classes, accepts forms of
recursion that §0.5 does not allow, and has no value $\epsilon$ for arguments outside their
class. A script that reads the Markdown tables is not suitable either: it would have to parse
LaTeX, and it would check the stipulations as written, not as they follow from the definition.

**Estimate.**

| Part | Lean lines | Notes |
|---|---|---|
| Syntax: marks, vocabulary, terms, formulas, definitions | 100–150 | |
| Well-formedness checks | 150–200 | Mostly the conditions on terms |
| Computing the stipulations | 120–180 | Exhaustion and $\delta$ need the most care |
| $D_{\mathsf N},$ $D_{\mathsf{Form}},$ $D_+,$ $D_{\mathsf{len}}$ as data, and tests, including rejected definitions | 80–120 | |
| Core in total | 450–650 | One to two working sessions |
| Optional: rendering and comparison with the Markdown tables | 150–250 | One further session |

Two questions decide much of the effort of the optional part:

- **Names of variables.** The chapters choose the variables of stipulations by hand, for
  example $y$ and $x$ in Exhaustion for $\mathsf N.$ Either the data of a definition fixes
  these names, or the comparison works up to renaming of variables. The first is simpler.
- **Layout of the tables.** The chapters sometimes put several stipulations in one row, as
  Constant does for $\mathsf 0$ and $\mathsf S.$ The rendering has to follow the same rules.

The checker is also the first half of the possible extension above. Once the syntax exists as
Lean data, Lemmas 0.24 and 0.25 and Theorem 0.26 can later be proved for all well-formed
definitions at once.

## Running the audit

From `lean/`, run `lake env lean audit/Metatheory.lean`. It must finish without errors. The
output of `#print axioms` shows which axioms of Lean each proof uses.
