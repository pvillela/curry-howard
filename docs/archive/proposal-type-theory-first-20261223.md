# Proposal: a book that begins with one type theory

Written on 2026-12-23. "The present book" means the book as it was planned then, with a metatheory
as its base. Section numbers with a 0 in front, such as §0.1, refer to its chapter 0 as of commit
`778e8df`, which is on the branch `metatheory`.

**In short.** The book describes one type theory, $\mathbf T,$ with signs, lists and step-by-step
instructions as its only basis. All later definitions, theorems and proofs are made in $\mathbf T.$
Logics, λ-calculi and set theory are then objects that $\mathbf T$ speaks about. $\mathbf T$ is
chosen as a part of Lean, so that Lean can check the whole book.

**Status.** On 2026-12-24, the author decided that the main branch follows this proposal until
further notice. On the same day, the author accepted the recommendations in §8. The other proposal,
[proposal-typed-metatheory-20261223.md](https://github.com/pvillela/curry-howard/blob/typed-metatheory/docs/archive/proposal-typed-metatheory-20261223.md),
keeps the earlier book and changes its base. It is on the branch `typed-metatheory`.

## 1. In which sense the base is finitary

Lean's terms and rules are finite written signs, and its proofs are checked by carrying out steps.
So Lean can be described from a finitary base. The same is true of every formal theory, including
$\mathbf M$ and ZFC. Three questions have to be kept apart:

| Question | $\mathbf M$ | $\mathbf T$ | Lean |
|---|---|---|---|
| Is the theory described, and are its proofs checked, with signs, lists and steps only? | yes | yes | yes, but see the remark |
| How much can it prove? | about as much as Heyting arithmetic (§0.8) | much more | about as much as ZFC with infinitely many inaccessible cardinals [1, 2] |
| Can the base show that it is consistent? | probably not (§0.A.4) | probably not, by the same argument | probably not, by the same argument |

- *The base is the same.* §0.1 can be used for $\mathbf T$ without a change. No sets and no other
  theory are needed.
- *The reasoning inside is not finitary.* This is a difference of degree. Heyting arithmetic already
  goes further than finitary reasoning, if Tait's thesis is right (§0.A.4). $\mathbf T$ goes much
  further.
- *Consistency.* By Gödel's theorem, $\mathbf T$ cannot prove its own consistency either. The book
  says so, and cites proofs that use stronger means.

**Remark.** In Lean, no procedure can decide in every case whether a term has a given type [1, 3].
So for Lean, a term alone is not always enough for a check. $\mathbf T$ avoids the problem: its
proofs are lists of judgments, in which each step names its rule (§3.2). Whether a step follows is
seen from how it is written.

So this book meets the requirement that everything is built from lists of signs. It does not meet a
stricter one, that the theory should be no stronger than arithmetic.

## 2. What would be different

### 2.1 The base is the subject

In the present book, $\mathbf M$ is a tool. The reader learns it in order to study type theories
later, and it has no use outside the book. Here, the first chapters teach type theory itself. What
is said about contexts, variables, substitution, functions and inductive types is what the book is
about.

### 2.2 The correspondence appears three times

| Where | What it is |
|---|---|
| Chapter 6 | First a discovery about a small logic, proved from outside $\mathbf T.$ Then a definition: in $\mathbf T,$ a proposition is a type, and a proof is an element of it. The book works in this way from then on. |
| Chapter 14 | A theorem inside $\mathbf T$ about two objects of study: the derivations of a small logic correspond one to one to the typed terms of a λ-calculus. |
| Chapter 15 | A translation: a formula of the logic is mapped to a type of $\mathbf T,$ and a derivation to an element of it. |

**The definition and the theorem are different things.** To state and prove anything inside
$\mathbf T,$ we have to say what a proposition is, because $\mathbf T$ has no separate logic. That a
proposition is a type is this definition. There is nothing about it to be proved, and no later proof
relies on a theorem that has not been proved yet. The theorem compares two systems that are defined
independently of each other.

**The discovery comes before the definition.** Chapter 6 has four steps:

1. It describes a small logic with $\to,$ $\land,$ $\lor$ and $\bot$ from signs, without
   mentioning types.
2. It puts the rules of this logic next to those of $\mathbf T$ for functions, pairs, sums and the
   empty type, which are known from chapters 3 and 4. The rules match.
3. It proves the correspondence for this small logic, from the outside. The proof translates
   derivations into terms and back, step by step. It needs only signs, lists and induction.
4. It adopts the definition, and extends it to $\forall$ and $\exists$ with the dependent types of
   chapter 5.

Chapter 14 then proves the correspondence inside $\mathbf T,$ where Lean checks it, and adds that
simplifying a derivation corresponds to computing with a term.

### 2.3 An example: a small logic is consistent

The following is a complete proof, in Lean, that absurdity has no derivation in a small logic. In
the present book, chapter 7 is to obtain consistency from normalization. Here, it takes one
definition for formulas and one for derivations:

```lean
inductive Empty₀ : Type
inductive Unit₀ : Type | star
inductive Pair (A B : Type) : Type | mk (a : A) (b : B)
inductive N : Type | zero | succ (n : N)

-- Formulas, contexts, and derivations of a small logic, as data
inductive Form : Type | atom (n : N) | bot | imp (A B : Form)
inductive Ctx : Type | nil | cons (Γ : Ctx) (A : Form)
inductive In : Ctx → Form → Type
  | here (Γ A) : In (.cons Γ A) A
  | there (Γ A B) (i : In Γ A) : In (.cons Γ B) A
inductive Der : Ctx → Form → Type
  | ass (Γ A) (i : In Γ A) : Der Γ A
  | botE (Γ A) (d : Der Γ .bot) : Der Γ A
  | impI (Γ A B) (d : Der (.cons Γ A) B) : Der Γ (.imp A B)
  | impE (Γ A B) (d : Der Γ (.imp A B)) (e : Der Γ A) : Der Γ B

-- What formulas and contexts mean: types, by recursion into the universe
noncomputable def meanF : Form → Type :=
  Form.rec (fun _ => Unit₀) Empty₀ (fun _ _ a b => a → b)
noncomputable def meanC : Ctx → Type :=
  Ctx.rec Unit₀ (fun _ A g => Pair g (meanF A))

-- What derivations mean: functions, by recursion on the derivation
noncomputable def meanI {Γ A} (i : In Γ A) : meanC Γ → meanF A :=
  In.rec (motive := fun Γ A _ => meanC Γ → meanF A)
    (fun _ _ g => Pair.rec (fun _ a => a) g)
    (fun _ _ _ _ h g => Pair.rec (fun g' _ => h g') g) i
noncomputable def meanD {Γ A} (d : Der Γ A) : meanC Γ → meanF A :=
  Der.rec (motive := fun Γ A _ => meanC Γ → meanF A)
    (fun _ _ i => meanI i)
    (fun _ _ _ h g => Empty₀.rec (fun _ => _) (h g))
    (fun _ _ _ _ h g a => h (.mk g a))
    (fun _ _ _ _ _ h₁ h₂ g => h₁ g (h₂ g)) d

-- Absurdity has no derivation
noncomputable def consistent (d : Der .nil .bot) : Empty₀ := meanD d .star
```

I compiled this with the Lean version of this repository. It uses no axioms. A small script that
follows all constants on which the proof depends found nothing from Lean's `Prop`. So the proof
stays within the part of Lean from which $\mathbf T$ is to be chosen.

The recursion that gives `meanF` has types as its values. This needs a universe, and is not possible
in $\mathbf M.$

**What this shows, and what not.** That this small logic is consistent has an equally simple proof
in $\mathbf M,$ with truth values in place of types, as in §0.7.5. The difference is what else one
gets. Here, each derivation becomes a function that can be computed with. This is the correspondence
at work, and truth values do not show it.

## 3. The type theory

### 3.1 What it contains

- *Functions*: the types $\Pi x{:}A.\ B,$ with $A \to B$ as the case in which $x$ does not occur in
  $B.$
- *Universes*: $\mathsf U_0, \mathsf U_1, \dots,$ where $\mathsf U_i$ is an element of
  $\mathsf U_{i+1}.$ They are needed early: without a universe, it cannot be proved that 0 is not a
  successor [4].
- *Inductive types and families*: natural numbers, truth values, pairs, sums, lists, equality, and
  later formulas and derivations. Each comes with constructors, and with one rule for recursion and
  induction together.
- *Definitions*: a name may be given to a term.

**What it leaves out.** Lean's `Prop`, with proof irrelevance and quantification over all
propositions, quotients, and the classical axioms. Chapter 23 adds and discusses them.

**Why these choices.**

- A proposition is simply a type, so the correspondence is seen in its plainest form.
- Every proof can be computed with.
- It stays much weaker than Lean. With one universe and general inductive types, it is still strong:
  such a theory proves the consistency of a strong part of second-order arithmetic [5].

### 3.2 How it is described

The description follows the pattern of chapter 0, and has three steps:

1. *Expressions* are certain strings of signs, defined by recursion on the length. Types and terms
   are expressions of the same kind. That each can be read in only one way is proved as in Lemma
   0.1.
2. *Judgments* take the place of formulas. There are three forms:
   - $\Gamma\ \mathsf{ctx}$: the list $\Gamma$ of variables with their types is in order;
   - $\Gamma \vdash a : A$: $a$ has the type $A;$
   - $\Gamma \vdash a \equiv b : A$: $a$ and $b$ are equal elements of $A$ by computation.
3. *A derivation* is a list of judgments, in which each follows by a rule from earlier ones. This is
   Definition 0.3 with other rules.

The rules for functions show the pattern:

| Rule | Premises | Conclusion |
|---|---|---|
| Variable | $\Gamma\ \mathsf{ctx},$ and $x : A$ is in $\Gamma$ | $\Gamma \vdash x : A$ |
| Function type | $\Gamma \vdash A : \mathsf U_i$ and $\Gamma, x : A \vdash B : \mathsf U_j$ | $\Gamma \vdash \Pi x{:}A.\ B : \mathsf U_k,$ where $k$ is the larger of $i$ and $j$ |
| Introduction | $\Gamma, x : A \vdash b : B$ | $\Gamma \vdash \lambda x{:}A.\ b : \Pi x{:}A.\ B$ |
| Elimination | $\Gamma \vdash f : \Pi x{:}A.\ B$ and $\Gamma \vdash a : A$ | $\Gamma \vdash f\ a : B[a/x]$ |
| Computation | $\Gamma, x : A \vdash b : B$ and $\Gamma \vdash a : A$ | $\Gamma \vdash (\lambda x{:}A.\ b)\ a \equiv b[a/x] : B[a/x]$ |
| Conversion | $\Gamma \vdash a : A$ and $\Gamma \vdash A \equiv B : \mathsf U_i$ | $\Gamma \vdash a : B$ |

- *Weakening and substitution are rules*, as Weakening is now. So the book can use them without
  first proving facts about all derivations.
- *Equality by computation is written out step by step.* This keeps the check simple. That a
  computer can find these steps by itself is explained later, and rests on normalization. For a
  smaller theory with one universe, functions and natural numbers, this has been proved, and the
  proof has been checked by a computer [6].

### 3.3 One theory, introduced in stages

The theory is fixed from the start, but its rules are introduced over chapters 3 to 9. Each stage is
usable by itself:

| Stage | New | What can be done |
|---|---|---|
| 1 | functions without dependence | the simplest programs |
| 2 | data types and recursion | computing with numbers and lists |
| 3 | universes, dependent functions, induction | general statements |
| 4 | equality | proofs about programs |
| 5 | inductive families in general | logics and λ-calculi as objects of study |

Chapter 9 gives the general form of an inductive definition. Before it, each type is introduced with
its own rules, which later turn out to be instances of this form.

## 4. Outline of the book

### 4.1 Part I. The type theory

| Chapter | Content | What can be reused |
|---|---|---|
| 0. Theories and metatheory | What a theory is; $\mathbf T,$ its description, and the systems studied in it; where the description begins. Added on 2026-12-24 | The introduction of chapter 0, and §0.A.1 and §0.A.2 |
| 1. Signs and lists | What is taken as given | §0.1, with few changes |
| 2. Expressions | Strings of signs as expressions, unique reading, bound variables, substitution | The method of §0.2.3 and §0.2.6 |
| 3. Judgments and derivations | Contexts, functions, equality by computation, how a derivation is checked | The form of §0.3 |
| 4. Data and recursion | Truth values, natural numbers, pairs, sums, lists, the empty type | Examples from §0.5.3 |
| 5. Dependent types | Universes, families of types, $\Pi$ and $\Sigma,$ induction as recursion with dependent types | |
| 6. Propositions as types | A small logic, its correspondence with $\mathbf T,$ and then the logical signs as types (§2.2); what is not provable without further axioms | The motivation planned for chapter 2 |
| 7. Proofs in English | How a written proof stands for a term, and how it looks in Lean | §0.6.1, adapted |
| 8. Equality | The type of equalities, 0 is not a successor, deciding equality, what cannot be proved about functions | Examples from §0.7 |
| 9. Inductive definitions | The general form, families, rule induction, inversion | §1.7 to §1.9 |
| 10. What $\mathbf T$ is and is not | Consistency, strength, normalization, what the base can show; with citations | §0.A.1, §0.A.2, §0.A.4 |

### 4.2 Part II. Logics and λ-calculi

| Chapter | Planned at present as | What changes |
|---|---|---|
| 11. Natural deduction | 2 | Derivations are an inductive family, as in §2.3. No check for well-formed derivations is needed. |
| 12. Untyped λ-calculus | 3 | Little. Names, substitution and Church–Rosser need the same proofs. |
| 13. Simply typed λ-calculus | 4 | Little |
| 14. The correspondence | 5 | Little. Terms and derivations are defined separately, as planned, so that the theorem says something. |
| 15. Normalization and consistency | 7 | The short proof of consistency comes first. Tait's method is one proof for all types, and not one for each. |
| 16. Cartesian closed categories | 6 | Little |
| 17. System F | 8 | Little. Strong normalization is still cited. |
| 18. Dependent types as an object | 9 | First-order logic and a smaller type theory, λP, are defined inside $\mathbf T$ and compared, as planned. The reader already knows dependent types. Chapter 24 uses this first-order logic for ZFC. |
| 19, 20. Type inference | 10, 11 | Little. The chapter also explains how $\mathbf T$ itself is checked by a computer. |

### 4.3 Part III. Beyond the theory

| Chapter | Planned at present as | What changes |
|---|---|---|
| 21. Classical logic | 12 | Little |
| 22. Hilbert systems and combinators | 13 | Little |
| 23. From $\mathbf T$ to Lean | part of 9 | `Prop`, proof irrelevance, quotients, choice, and what each of them adds |
| 24. Set theory | 14 | ZFC stays an object of study. In addition, sets can be built in $\mathbf T$ as trees, which gives a model of a constructive set theory [7]. |
| 25. Category theory | 15 | Developed in $\mathbf T$ directly, and no longer in ZFC. The arrows between two objects need an equality of their own, because $\mathbf T$ does not prove that functions with equal values are equal. |

The appendices on the sequent calculus and de Bruijn indices, and the solutions, stay. The appendix
on a classical metatheory becomes part of chapter 21.

## 5. Checking the book with Lean

At present, the Lean sections illustrate the text, and the audit covers a part of chapter 0. Here,
every definition and theorem from chapter 4 on can have a counterpart that Lean checks. This would
find gaps that human and AI readers miss.

**What has to be checked in addition.** Lean accepts more than $\mathbf T$ allows. A script would
check, for each theorem:

- that it uses no axioms;
- that nothing on which it depends belongs to `Prop`.

I tried such a script on small examples, with this result:

- *Proofs written with recursors pass.* These were the proof of §2.3, the proof that 0 is not a
  successor, and induction as one theorem about all predicates.
- *Proofs by pattern matching can fail.* Lean translates `match` with the help of its own equality,
  which belongs to `Prop`. In this way, Lean accepted a proof that any two proofs of the same
  equality are equal. With the plain rules for equality, this cannot be proved [8]. Pattern matching
  makes it provable [9].

So either the Lean code uses recursors, which are harder to read, or $\mathbf T$ gets a further rule
(§8, decision 3, which chooses recursors).

**What the check does not show.** Lean treats more terms as equal by computation than $\mathbf T$
may, for example any two elements of a type with a single constructor without arguments. The script
does not notice such uses.

**Cost.** Much of Lean's automation, such as `simp` and `rw`, works with Lean's own equality. It is
not available for the equality of $\mathbf T.$

## 6. What becomes simpler, and what harder

**Simpler:**

- There is one language for definitions, statements and proofs. The strings of $\mathbf M,$ and the
  distinction between marks and symbols, are not needed.
- Most schemas become single theorems, because $\mathbf T$ can speak about all predicates on a type.
  Schemas remain for statements about all universes, and about all inductive definitions.
- Derivations are objects with a type of their own.
- Categories can be studied without developing them in ZFC first.
- What the reader learns can be used in Lean at once.

**Harder:**

- *The way to the logics is long.* A small logic appears in chapter 6, but ten chapters come before
  logics are studied inside $\mathbf T.$ In the present plan, they are the subject of chapter 2.
- *The rules are more involved.* Types can contain terms, so the rules for terms and types depend on
  each other. $\mathbf M$ has 17 rules, and formulas and terms are separate.
- *Two levels of the same kind.* The type theory in which the book works, and those that it studies,
  look alike. The present book has this difficulty only between marks and symbols.
- *More is assumed.* The strength notes would compare theorems with a stronger theory. Heyting
  arithmetic would still be worth mentioning where a proof needs no more.
- *Consistency is cited.* Corollary 0.27 proves it for $\mathbf M.$ For $\mathbf T,$ a proof in the
  book would need a much stronger second layer.

## 7. Comparison and recommendation

| | Present book | Present book with a typed $\mathbf M$ | This book |
|---|---|---|---|
| Taken as given | signs, lists, steps | the same | the same |
| Strength of the base theory | Heyting arithmetic | Heyting arithmetic (expected) | much more |
| Its consistency | proved, with sets | proved, with sets | cited |
| The foundation is | a tool | a tool | the subject |
| The correspondence | discovered and proved in chapter 5 | the same | discovered and proved for a small logic in chapter 6, then used, and proved inside $\mathbf T$ in chapter 14 |
| Checked by Lean | in part | in part | from chapter 4 on |
| Work that can be kept | all | most | §0.1, methods and style, the plans for later chapters |

**Recommendation.** design.md states three things: the goal is a rigorous account of the
correspondence, type theory is constructed and not assumed, and the reader learns Lean in parallel.
For these, this book is the better design. The effort spent on the foundation then teaches the
subject, and Lean checks the result. In the earlier discussion I advised against a dependent type
theory. That was about putting it under the present book, where it would only be a larger tool.

The typed $\mathbf M$ is the better choice if one of these matters more:

- that the base theory is as weak as possible, and its consistency is proved in the book;
- that the work done on chapter 0 is kept.

## 8. Decisions

These were open questions. The author accepted the recommendation for each of them on 2026-12-24.

1. *Strength.* It is acceptable that $\mathbf T$ is much stronger than arithmetic, as long as it is
   built from signs. The description of $\mathbf T$ stays finitary.
2. *Order.* Chapter 6 proves the correspondence for a small logic from the outside, before
   $\mathbf T$ adopts it as a definition. This costs one proof outside $\mathbf T,$ and the theorem
   is proved again in chapter 14.
3. *Recursors.* The rules contain recursors, and the text derives equations from them. There is no
   further rule for equality that would make pattern matching available as in Lean.
4. *Names.* The bound variables of $\mathbf T$ have names, and not de Bruijn indices. Terms that
   differ only in the names of bound variables are equal by computation.
5. *A general form of inductive definitions.* $\mathbf T$ has a general form, as in §0.5 and in
   Lean, and not a fixed list of types.

## 9. A trial

Before a decision, a trial can show whether the approach works for the reader. It has two parts:

1. *Chapters 1 to 3 in miniature*, from signs to a checked derivation. This is the counterpart of
   §0.1 to §0.3, and can be compared with them:
   1. signs and lists: §0.1, changed only where this is needed;
   2. expressions: only variables, functions, function types and universes, with unique reading and
      substitution;
   3. judgments and the rules for these expressions, including dependent function types, which make
      the rules heavy;
   4. one derivation, written out in full and checked step by step.
2. *The example of §2.3 in English*, as chapter 15 would present it. This shows what is gained.

The trial begins with signs, and not with chapter 3, because chapter 3 cannot be read without the
chapters before it. It also tests the main claim of this proposal: that a type theory can be built
from lists of signs in a way that the reader can follow.

On 2026-12-24, the author chose this approach, and [design.md](design.md) was rewritten for it. Where
the two differ on the plan of the book, design.md wins. Part 2 of the trial has not been written.

## 10. Sources

I have not read these works for this proposal. What is said about them rests on abstracts and
summaries found by a web search, and has to be checked before a chapter uses it. That strong
normalization of System F cannot be proved in $\mathbf T$ (§4.2) is my expectation, and also has to
be checked.

1. M. Carneiro, *The Type Theory of Lean*, thesis, 2019. See also
   [Lean4Lean](https://arxiv.org/abs/2403.14064).
2. Bresolin and Mamino, [paper at ICMS
   2026](https://icms-conference.org/2026/papers/paper46/main.pdf), on the strength of Lean.
3. [Discussion of Lean's type checking by
   Carneiro](https://leanprover-community.github.io/archive/stream/270676-lean4/topic/Can.20we.20prove.20the.20Lean.20type.20checker.20is.20undecidable.20in.20lean.3F.html),
   2025.
4. J. M. Smith, [The independence of Peano's fourth axiom from Martin-Löf's type theory without
   universes](https://www.cse.chalmers.se/~smith/JSLPeano.pdf), *Journal of Symbolic Logic* 53
   (1988), 840–845.
5. E. Griffor and M. Rathjen, [The strength of some Martin-Löf type
   theories](https://link.springer.com/article/10.1007/BF01278464), 1994.
6. A. Abel, J. Öhman and A. Vezzosi, [Decidability of conversion for type theory in type
   theory](https://www.cse.chalmers.se/~abela/popl18.pdf), POPL 2018.
7. P. Aczel, "The type theoretic interpretation of constructive set theory", 1978; presented in
   [Gambino and Aczel](https://eprints.whiterose.ac.uk/id/eprint/113161/8/27588436.pdf).
8. M. Hofmann and T. Streicher, [The groupoid model refutes uniqueness of identity
   proofs](https://lics.siglog.org/1994/HofmannStreicher-Thegroupoidmodelref.html), LICS 1994.
9. H. Goguen, C. McBride and J. McKinna, [Eliminating dependent pattern
   matching](https://link.springer.com/doi/10.1007/11780274_27), 2006.
