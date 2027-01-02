# How $\mathbf T$ relates to Martin-Löf type theory

Written by Claude on 2027-01-02, as answers to questions of the author: how $\mathbf T$ relates to
Martin-Löf type theory, why it has no universe `Prop`, what this means for System F, whether the book
has chosen the wrong finitary basis, and how one gets from $\mathbf T$ to other theories. It is not
part of the book.

**Sources.** The statements about $\mathbf T$ and the Description are from chapters 0, 3 and 4 of the
book and from [design.md](design.md). The statements about Martin-Löf's versions, about other systems
and about the strength of theories are from memory, and have to be checked before a chapter uses them.

**In short.** $\mathbf T$ is a version of Martin-Löf type theory. More exactly, it is the intensional,
predicative version, with a hierarchy of universes and a general scheme for inductive types and
families. The design notes say so ([design.md](design.md), §10: "It is the theory of the book"), but
chapters 0 to 4 never mention Martin-Löf. That $\mathbf T$ has no `Prop` is a deliberate choice. And
Martin-Löf does not offer another finitary basis: the rules of his theories are finitary in the same
sense as those of $\mathbf T,$ and his reasons for believing them are not finitary. Other theories,
also stronger ones, can be reached from $\mathbf T$ without changing the three levels of the book.

Martin-Löf type theory is a family of theories from the 1970s and 1980s. So the comparison depends on
the version.

## What is the same

- There are dependent function types, with the judgments $a : A$ and $a \equiv b : A$ in a context.
- Propositions are types, and proofs are their elements. There is no separate universe of
  propositions.
- Everything is predicative: $\Pi x : A.\ B$ lies in the larger of the universes of $A$ and $B.$
- There are two equalities: the judgment with $\equiv,$ and the type $\mathrm{Eq}(A, a)\ b.$

## What is different

| | Martin-Löf's presentations | $\mathbf T$ |
|---|---|---|
| Inductive types | A list of type formers, each with its own rules: $\Sigma,$ $+,$ $\mathsf N,$ finite types, $\mathsf W,$ $\mathsf{Id}$ | One form, $\mu x : A.\ B,$ with one set of rules. All of those types are instances of it. |
| Equality type | A family over two elements of $A$ | $a$ is fixed, and only $b$ varies. The form with two elements can also be written in $\mathbf T.$ |
| $a \equiv b$ from a proof of equality | Allowed in the extensional version (1984), not in the intensional ones | Not allowed |
| Universes | Usually cumulative: a type in $\mathsf U_i$ is also in $\mathsf U_{i+1}$ | Not cumulative: there is no such rule, as in Lean |
| That $A$ is a type | A judgment of its own | Expressed by $A : \mathsf U_i$ |
| $f \equiv \lambda x : A.\ f\ x$ | Depends on the version | A rule (*Uniqueness*, §3.2.3 of the book) |
| Names of bound variables | Expressions that differ only in them are usually identified without a rule | Renaming is an explicit rule |

## In terms of other systems

- *Dybjer's inductive families.* The $\mu$-expressions of $\mathbf T$ are closest to these, which
  extended Martin-Löf type theory with a general scheme.
- *Lean and Coq.* $\mathbf T$ is roughly their core without `Prop`. It also leaves out Lean's
  quotients, proof irrelevance, and definitions of several types at once.

## Consequences

- *Function extensionality* cannot be proved in $\mathbf T,$ and neither can the statement that any
  two proofs of an equality are equal. These are known results for intensional Martin-Löf type theory.
  They are expected to carry over to $\mathbf T,$ but the book would need a citation that covers
  $\mathbf T$ exactly.
- *Consistency, normalization and decidability* are proved in the literature for particular versions.
  [design.md](design.md), §2.4, rightly requires an exact statement of which theory each cited result
  is about, because the general scheme of $\mathbf T$ makes it none of the textbook versions.

## Why $\mathbf T$ has no `Prop`

In Lean, `Prop` is the lowest universe. It is also written `Sort 0`, and `Type 0` is `Sort 1`.
$\mathsf U_0$ corresponds to `Type 0`. So $\mathbf T$ has nothing at the level of `Prop`: the types in
$\mathsf U_0$ serve both as types of data and as propositions.

`Prop` is more than a name for the universe of the propositions. It comes with three rules:

| Rule in Lean | In $\mathbf T$ |
|---|---|
| *Impredicativity.* A proposition that begins with "for every proposition" is itself in `Prop`. | A type that begins with $\Pi x : \mathsf U_0.$ is in $\mathsf U_1$ or higher, and not in $\mathsf U_0.$ |
| *Proof irrelevance.* Any two proofs of a proposition are equal by computation. | Different proofs can stay different. |
| *Restricted use.* In general, no data can be computed from a proof. | A proof can be used like any other element. |

**Reasons for leaving it out.**

- *Proof irrelevance and restricted use* work against the subject of the book. The Curry–Howard
  correspondence is about proofs as programs: how they compute, and when two of them are equal. `Prop`
  erases these distinctions.
- *Impredicativity* makes the theory harder to justify. A proposition can then be defined by
  speaking about all propositions, and it is one of them itself.

**What this costs.** Statements about all propositions move up by one universe. And the types of
System F, which is impredicative, cannot be translated directly to types of $\mathbf T.$ For the book,
this changes very little, as the next section explains. `Prop` is a subject of chapter 23
([design.md](design.md), §3).

## What this means for System F

**The direct translation.** It would take the type $\forall X.\ A$ of System F to the type
$\Pi x : \mathsf U_0.\ A'$ of $\mathbf T,$ where $A'$ is the translation of $A.$ This type is in
$\mathsf U_1,$ but $x$ stands only for types in $\mathsf U_0.$ So the translated type cannot be put in
for its own variable, and System F allows exactly this. For example, the identity function of System F
can be applied to its own type, and then to itself. In $\mathbf T,$ this is not possible (§3.3.2 of the
book).

**What still works.**

- *System F can be studied in* $\mathbf T.$ Its types, terms and derivations can be defined as
  inductive types. The correspondence with second-order propositional logic is about these, so it can
  be proved in full, as planned for chapter 17.
- *Consistency of this logic.* Propositions are read as truth values, and "for every $X$" as "for both
  truth values". Then $\forall X.\ X$ is false, and every rule preserves truth.
- *Predicative polymorphism.* If $X$ stands only for types without $\forall,$ the direct translation
  works. The polymorphism of Hindley and Milner (chapter 19) is of this kind.

**What does not work.**

- *The short proof of consistency of chapter 15* maps formulas to types of $\mathbf T.$ It does not
  extend to System F. The argument with truth values takes its place.
- *Strong normalization of System F*, in all likelihood. Girard showed that it implies the consistency
  of full second-order arithmetic. $\mathbf T$ is believed to be weaker than this. If so,
  $\mathbf T$ cannot prove it. [design.md](design.md), §3.1, says that the result is cited, and that
  this expectation has to be checked.
- *Data defined by quantification*, such as the numbers as
  $\forall X.\ (X \to X) \to X \to X.$ In $\mathbf T,$ the translated type is in $\mathsf U_1,$ and
  is much less useful. $\mathbf T$ does not need it, because it has inductive types.

**Would `Prop` change this?** Only in part. Lean can translate $\forall$ into `Prop`. But all proofs of
a proposition are equal there, so the translation loses what the programs compute. What `Prop` adds
is strength: strong normalization of System F can presumably be proved in Lean.

## The deeper difference: justification

Is Martin-Löf's way of developing his theories not finitary, and has the book chosen the wrong
finitary basis? Two things have to be kept apart, stating the rules and justifying them:

| | Martin-Löf | The book |
|---|---|---|
| Stating the rules | Finitary, as for every formal theory: strings of symbols, and rules for them | The same, worked out in full detail |
| Justifying the rules | By *meaning explanations*, which are constructive, but not finitary | Not attempted. The explanations of the rules are only meant to make them plausible (§0.6 of the book). |

**Martin-Löf's justification.** He explains what each judgment means, and the rules are then meant to
be evident from these meanings. The explanations go beyond finitary reasoning. For example, they speak
of a function that gives a value for every element of a type, also if these elements are themselves
functions or infinite trees.

**The book's position.** The book defines $\mathbf T$ purely as rules for strings of symbols. Chapter 3
says that what a judgment says helps the reader to understand the rules, "but the rules do not use it"
(§3.1 of the book).

**Conclusion.** The two approaches answer different questions, and do not compete:

- *The Description* says exactly what $\mathbf T$ is. For this, a finitary basis is the right choice.
- *Meaning explanations* say why one should believe the rules of $\mathbf T.$ No finitary basis can be
  expected to do this completely, because of the argument with Gödel's theorem in §0.6 of the book.

**How finitary the book is.** The Description is finitary only in the wider sense of §0.5.2 of the
book. It has the strength of Heyting arithmetic ([design.md](design.md), §2.2), and is not finitary in
Tait's narrower sense. Reasoning inside $\mathbf T$ is not finitary either, as in Martin-Löf's
theories.

## From $\mathbf T$ to other theories

How can one get from $\mathbf T$ to Lean, System F or the versions of Martin-Löf type theory, and keep
the levels on which the book is built? The lowest level, the Description, is not tied to
$\mathbf T.$ It provides strings of symbols, bound variables, substitution and derivations, and any
formal theory can be described with these. There are two ways.

**First way: the other theory is studied in** $\mathbf T.$ It is then a system on the third level, as
λ→ and ZFC are. Its expressions and derivations are elements of inductive types. This is possible for
every formal theory, however strong it is, because its expressions and derivations are finite.
$\mathbf T$ can prove statements about the theory without accepting its rules. Chapter 17 treats
System F in this way.

**Second way: the rules on the second level are changed.** The Description states a theory
$\mathbf T'$ that consists of $\mathbf T$ and further rules, and one works in $\mathbf T'$:

| Aim | What changes |
|---|---|
| Intensional versions of Martin-Löf type theory | Mostly nothing: $\Sigma,$ $+,$ $\mathsf W$ and $\mathsf{Id}$ can be written as $\mu$-expressions of $\mathbf T.$ Cumulative universes need one more rule. |
| The extensional version (1984) | There is one more rule: from a proof of equality, $a \equiv b$ may be concluded. Derivations can still be checked step by step. But it is no longer decidable whether a judgment is derivable, not even for equations between given expressions. |
| System F | There is an impredicative universe. The use of its elements has to be restricted, because contradictions are known otherwise. |
| Lean | There are `Prop` with its three rules, quotients, more equations by computation, definitions of several types at once, and axioms, among them choice. |

If rules are only added, every derivation in $\mathbf T$ is also a derivation in $\mathbf T'.$ So what
has been proved in $\mathbf T$ stays proved. Theorems about $\mathbf T$ whose proofs go through its
rules need new cases.

**What neither way gives.** By Gödel's theorem, $\mathbf T$ cannot be expected to prove that a stronger
theory, such as Lean's, is consistent. Each rule that is added is a new assumption, and the levels make
this visible. What can be proved by finitary means is a *relative* result: every derivation in one
theory is translated to a derivation in another. $\mathbf T$ was chosen as a part of the theory of Lean
([design.md](design.md), §1). So such a translation should show: if Lean's theory is consistent, then
$\mathbf T$ is consistent. The book has not proved this.

## Suggestions

*The author has not decided these.*

1. *Meaning explanations.* The book says why the rules of $\mathbf T$ are plausible, but not why they
   deserve to be believed beyond that. A short section on Martin-Löf's meaning explanations could be
   added to chapter 10. It would say clearly that they go beyond the Description. The basis of the
   book would not change.
2. *Other theories.* $\mathbf T$ stays as it is. The first way is used for every system that is
   studied, as planned. The second way is used in chapter 23, on the way from $\mathbf T$ to Lean:
   rules are added one after the other. For each of them, the chapter says what it makes possible,
   and what one has to believe in addition.
