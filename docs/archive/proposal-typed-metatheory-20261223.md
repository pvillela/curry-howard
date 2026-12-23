# Proposal: a typed, finitary metatheory

Written on 2026-12-23. Section numbers and line counts refer to chapter 0 as of commit `778e8df`.

**Status.** The base of the book stays finitary: this is decided. The three changes below are
proposed, and nothing in the chapters has been changed yet. §7 lists what has to be decided first.

## 1. Recommendation

1. **Make Part II an appendix.** The chapter itself then takes only signs, lists, numbers and
   step-by-step instructions as given.
2. **Simplify the second layer.** It takes induction and a stronger form of recursion as given,
   instead of proving them from a weaker form.
3. **Give the terms of the meta-level theories types.** Each inductive definition introduces types,
   and no longer classes of strings. The logic stays first-order and intuitionistic.

The changes can be made separately. Item 3 has by far the largest effect, and is the only one that
also simplifies later chapters.

**Alternatives that were considered.**

They concern the present book. A different book, which begins with a type theory and does everything
inside it, is proposed in
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md).

| Alternative | Why it is not recommended |
|---|---|
| A dependent type theory in place of $\mathbf M$ | It is much longer to describe. It would come before the simple types of chapter 4, and with a standard universe it is stronger than Heyting arithmetic. |
| A third layer, with a type theory between signs and $\mathbf M$ | Two formal theories have to be described instead of one. |
| One layer in place of two | Sets would come before $\mathbf M,$ and the base would no longer be finitary. |

## 2. Item 1: Part II becomes an appendix

No proof in Part I uses Part II. I checked this by reading all proofs of Part I. The dependence goes
the other way: the proof of Theorem 0.26 uses theorems of §0.7.

- §0.9 to §0.11 become a new appendix, for example 0.B, with new numbers. Its theorems and
  definitions are renumbered too.
- The chapter no longer needs the division into two parts.
- The introduction describes one layer, and points to the appendix for the exact meaning of formulas
  and for consistency.
- These places mention Part II or its results, and need a new pointer: §0.1.3, §0.2.1.2, §0.2.3.3,
  §0.3.3, §0.5.1, §0.5.3.6, §0.6.2.5 and the remark in §0.8.4.
- §0.5.1 claims that the stipulations have exactly one possible meaning. This claim still rests on
  the appendix, and the text should say so.

## 3. Item 2: a simpler second layer

### 3.1 The new principles

At present, principle 2 of §0.9.3.1 gives only recursion from $k$ to $k + 1.$ Induction (Lemma 0.22)
and recursion with the number of the step (Lemma 0.23) are proved from it, and §0.10.4 then shows
how to use the values for all smaller numbers. Two principles would replace all this. In both, $A$
is a set, and a function from $A$ to $\mathbb N$ gives each element of $A$ a *size*, for example the
length of a string.

- **Induction on the size.** Let $\varphi$ be a condition with the free variable $v.$ Suppose that,
  for each element $a$ of $A,$ $\varphi$ holds for $a$ if it holds for all elements of smaller size.
  Then $\varphi$ holds for every element of $A.$
- **Recursion on the size.** Let $X$ be a set with at least one element, and $H$ a function from
  $A \times X^A$ to $X.$ Suppose that $H(a, G)$ depends only on the values of $G$ for elements
  smaller than $a.$ Then there is exactly one function $F$ from $A$ to $X$ such that $F(a)$ is
  $H(a, F)$ for each $a.$

These are the counterparts of induction and recursion on the length in §0.1.2.3. They add no
strength, because both can be proved from the present principles. What is lost is only that the list
of principles is as short as possible.

### 3.2 Effect on the existing content

| Place | Lines | Effect |
|---|---|---|
| §0.9.3.1, principle 2 | 3 | Replaced by the two principles above. |
| §0.9.5 (Lemmas 0.22 and 0.23) | 60 | Goes. |
| §0.9.6 | 25 | One sentence changes: recursion is no longer Leinster's Axiom 9, but a stronger form of it. |
| §0.10.2, §0.10.3 | 48 | The definitions stay. They cite recursion on the size directly. |
| §0.10.4 | 48 | Mostly goes. What stays: there are sets of all terms, all formulas, all assignments and all proofs. The first two follow from recursion on the size, because §0.2.3.1 defines terms and formulas in this way. |
| §0.11.1, §0.11.2 | 74 | The proofs stay. They cite induction on the size. |
| §0.11.3 | 122 | The paragraphs on the existence of classes and functions become shorter. |
| §0.A.7 | 7 | Rewritten: why both induction and recursion are given. |

Together, about 100 of the 612 lines of Part II go.

## 4. Item 3: what a typed $\mathbf M$ looks like

### 4.1 The main idea

The objects are no longer strings of symbols, but the closed terms that are formed with constructors
only, such as $\mathsf S(\mathsf S(\mathsf 0)).$ These are strings of marks, so the base remains a
theory about finite written signs.

The present chapter proves twice that what is written can be read in only one way:

- from the outside, for terms and formulas (Lemma 0.1);
- inside, for strings that constructors form (Theorem 0.14 and Corollary 0.15).

With closed terms as objects, Lemma 0.1 is enough. This is where most of the simplification comes
from.

### 4.2 The language

- *Types.* A ***type mark*** takes the place of a class mark. It belongs to the vocabulary, but does
  not form formulas.
- *Variables.* Each type has its own list of variables. So a variable shows its type, and a new
  definition does not change the variables of the earlier types.
- *Constructors and functions.* Each has a signature, such as
  $\mathsf S : \mathsf N \to \mathsf N$ or $+ : \mathsf N \times \mathsf N \to \mathsf N.$ The
  terms to which it is applied must have the types that the signature names.
- *Terms.* The first mark of a term shows its type, so each term has exactly one. Whether a string
  of marks is a term is still decided by inspection.
- *Formulas.* $s \equiv t$ is a formula if $s$ and $t$ have the same type. The formulas $P(t)$ go.
  The logical marks stay as they are.
- *What goes.* $\epsilon,$ $\ast,$ $\mathsf{Sym}$ and $\mathsf{cond}.$

There are no types of functions. So variables range only over finite objects, as now.

### 4.3 The logic

The rules of §0.3 stay. Substitution $[t/x]$ requires that $t$ has the type of $x.$

**Every type needs a closed term.** Otherwise, the rules would be unsound. For a variable $x$ of an
empty type, $\bigwedge x\ \sharp$ would be true, and $\bigwedge$ elimination with a variable of this
type would give $\sharp.$ So Definition 0.5 gets a condition, which is checked by inspection. We go
through the new types repeatedly, and mark a type if it has a constructor whose argument types are
all marked or earlier. In the end, all new types must be marked. The definition whose only
constructor is $c : P \to P,$ which is allowed now and gives an empty class, is then excluded.

### 4.4 Definitions

An inductive definition has the following stipulations and axioms. They replace Constant,
Difference, Formation and Exhaustion:

| Label | One for each | What it says |
|---|---|---|
| Distinctness | two different constructors of the same type | $c(x_1, \dots, x_k) \not\equiv d(y_1, \dots, y_l)$ |
| Injectivity | constructor with $k \ge 1$ | $c(x_1, \dots, x_k) \equiv c(y_1, \dots, y_k) \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$ |
| Equality test | new type | A function with values in $\mathsf{Bool},$ whose value is $\mathsf{true}$ if and only if its two arguments are the same |
| Induction | choice of formulas $\varphi_i$ for the new types | Theorem 0.12, without the premises $Q_j(x_j)$ |

- *Induction* is an axiom schema, as SI is now. In an extension, it also has instances for formulas
  with later marks.
- *Exhaustion* follows from Induction.
- *The equality test* takes the place of $\mathsf{cond}$ and of S4. It is needed because chapter 1
  checks derivations by comparing judgments (Definition 1.23).
- *Truth values.* $\mathsf{Bool},$ with the constructors $\mathsf{true}$ and $\mathsf{false},$
  becomes the only type of $\mathbf M$ itself.

There are two forms of function definitions, explicit definition and structural recursion. Each new
function has a signature. The guards $\delta$ and the Outside stipulations go, because a term with
an argument of a wrong type cannot be written.

### 4.5 Example

| | Now | Typed |
|---|---|---|
| Natural numbers | $\mathsf{Sym}(\mathsf 0),$ $\mathsf{Sym}(\mathsf S)$ | not needed |
| | $\mathsf 0 \not\equiv \mathsf S$ | $\mathsf 0 \not\equiv \mathsf S(x_1)$ |
| | $\mathsf N(\mathsf 0),$ and $\mathsf N(x_1) \Rightarrow \mathsf N(\mathsf S\ x_1)$ | given by the signatures |
| | Exhaustion | follows from Induction |
| | injectivity: Theorem 0.17, part 3 | $\mathsf S(x_1) \equiv \mathsf S(y_1) \Rightarrow x_1 \equiv y_1$ |
| | number induction: Theorem 0.17, part 1 | Induction |
| Addition | $\mathsf N(m) \Rightarrow m + \mathsf 0 \equiv m$ | $m + \mathsf 0 \equiv m$ |
| | $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow m + \mathsf S\ n \equiv \mathsf S\ (m + n)$ | $m + \mathsf S(n) \equiv \mathsf S(m + n)$ |
| | $\sim\negthinspace(\mathsf N(m) \curlywedge \mathsf N(n)) \Rightarrow m + n \equiv \epsilon$ | not needed |
| | $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow \mathsf N(m + n)$: Theorem 0.17, part 4 | given by the signature |

### 4.6 What it costs

- *More is stipulated.* Distinctness, injectivity and structural induction are theorems now. They
  become stipulations and axioms, justified in the appendix. This gives up a decision in design.md
  §2.2: that distinctness and injectivity are proved, and not assumed, and that structural induction
  is derived.
- *Less is uniform.* One theorem now decides equality for all strings (0.10), and one function gives
  the length of any string. With types, there is one theorem and one function for each type.
  Likewise, each type of lists needs its own definition.
- *Terms and formulas have a condition on types.* This makes §0.2.3 somewhat longer.
- *Corrected text is rewritten.* The sentence-by-sentence corrections up to §0.5.2.3 are partly
  lost, and the new text needs a new review.

**Strength.** I expect that the typed theories prove the same facts about natural numbers as Heyting
arithmetic. As for the present theories (§0.8.5), this is not proved.

## 5. Item 3: effect on the existing content

The effects are:

- *Stays*: at most a word or an example changes.
- *Adapted*: the structure and the argument stay, but details change.
- *Rewritten*: the purpose stays, but the content is new.
- *Goes*: no counterpart is needed, or only a short one, which the table names.

### 5.1 Introduction

| Section | Effect | Changes |
|---|---|---|
| Lists; Theories; Extending a theory | Stays | |
| Object level and metatheory | Adapted | $\mathbf M$ is no longer "about strings of signs", but about the objects of its types. |
| Marks, symbols and strings | Rewritten | Symbols go. The objects are themselves strings of marks. What must be kept apart now is a term, such as $\mathsf 0 + \mathsf 0,$ and the object that it denotes, $\mathsf 0.$ |
| Object-level systems as strings | Rewritten | The formulas and derivations of an object-level system are objects of a type. |
| The two parts of this chapter | Rewritten | Also because of item 1. |

### 5.2 The first layer and the language (§0.1, §0.2)

| Section | Lines | Effect | Changes |
|---|---|---|---|
| §0.1 | 162 | Stays | In "New signs", only marks are needed. |
| §0.2.1 | 65 | Rewritten | Type marks and constructors are new kinds of marks. The basic vocabulary changes, and marks denote other things. |
| §0.2.2 | 49 | Adapted | $P,$ $Q,$ $R$ range over type marks. For a letter that stands for a variable, its type must be known. |
| §0.2.3.1 | 32 | Rewritten | Terms are defined together with their types. |
| §0.2.3.2 | 61 | Adapted | The procedures also check types. Lemma 0.1 also says that each term has exactly one type. The form $P(t)$ goes. |
| §0.2.3.3, §0.2.3.4 | 62 | Adapted | Readings are about objects of a type. The examples use $\mathsf{Sym}$ and need others. |
| §0.2.4, §0.2.5 | 107 | Adapted | The abbreviations $s\ t,$ $\bigwedge x : P$ and $\bigvee x : P$ go, and so does the notation $x_1 \cdots x_k.$ |
| §0.2.6 | 98 | Adapted | $t$ must have the type of $x,$ and new variables the type of those that they replace. The proofs stay the same. |

### 5.3 Logic and axioms (§0.3, §0.4)

| Section | Lines | Effect | Changes |
|---|---|---|---|
| §0.3.1 | 95 | Adapted | The table of rules stays. The comments and examples use $\mathsf{Sym}$ and $\epsilon.$ The comments explain why every type has a closed term. |
| §0.3.2, §0.3.3 | 71 | Adapted | In Lemma 0.3, the terms have the same type. |
| §0.4.1 | 56 | Adapted | The order of the variables also depends on their types. |
| §0.4.2 | 55 | Rewritten | S1 to S4 go. Structural induction takes the place of SI. The explanation why $z$ must not be free in $\varphi$ is adapted to it. |
| §0.4.3 | 16 | Goes | The equality test of each type replaces $\mathsf{cond}.$ |

All axioms then belong to types. So most of §0.4 may fit better in §0.5.2, after inductive
definitions.

### 5.4 Definitions (§0.5)

| Section | Lines | Effect | Changes |
|---|---|---|---|
| §0.5.1 | 66 | Adapted | Which symbols the new constants denote is no longer left open. |
| §0.5.2.1, §0.5.2.2 | 69 | Rewritten | The stipulations of §4.4, and the condition of §4.3. "Why the classes are determined" goes. |
| §0.5.2.3 | 55 | Rewritten | Much shorter. "Leaving out parentheses" goes. "Only these strings" becomes a remark on closed terms. |
| §0.5.2.4 | 43 | Rewritten | The Difference stipulations for constants of earlier definitions go. |
| §0.5.3.1, §0.5.3.2, §0.5.3.4 | 56 | Rewritten | Signatures replace the guards. The conditions on recursive calls stay. |
| §0.5.3.3 (recursion on strings) | 27 | Goes | |
| §0.5.3.5 (addition) | 39 | Rewritten | Two stipulations in place of three. |
| §0.5.3.6 (length) | 30 | Goes | Where a length or size is needed, it is defined for the type at hand. |
| §0.5.3.7 | 7 | Adapted | The arithmetical extension consists of natural numbers, addition and multiplication (from §0.8.2). |
| §0.5.3.8, §0.5.3.9 | 55 | Goes | |

### 5.5 Proofs in English (§0.6)

| Section | Lines | Effect | Changes |
|---|---|---|---|
| §0.6.1.1 to §0.6.1.4 | 102 | Adapted | "By structural induction" replaces "by string induction". The example of a chain is new. |
| §0.6.1.5 | 73 | Adapted | Lemma 0.5 (regrouping) goes, and Lemma 0.6 (renaming) stays. |
| §0.6.1.6 | 36 | Adapted | The routine step "regrouping" goes. |
| §0.6.1.7 | 28 | Rewritten | A new example is needed, for example that a natural number other than $\mathsf 0$ is a successor. |
| §0.6.1.8, §0.6.1.9 | 41 | Stays | |
| §0.6.2.1, §0.6.2.2, §0.6.2.4, §0.6.2.5 | 94 | Adapted | Genuine schemas are still needed. |
| §0.6.2.3 | 65 | Rewritten | A new example is needed, for example that a function has equal values for equal arguments, for each number $k$ of arguments. |

### 5.6 Consequences (§0.7)

| Section | Lines | Effect | Changes |
|---|---|---|---|
| §0.7.1 (Theorems 0.7, 0.8 and 0.10, Lemma 0.9) | 101 | Goes | That equality is decidable becomes a short schema. For each type, it follows from the equality test and from the two cases for $\mathsf{Bool}.$ |
| §0.7.2.1 (Lemma 0.11) | 53 | Goes | |
| §0.7.2.2 (Theorem 0.12) | 82 | Goes | The statement, its remark and its example move to the axioms. The proof goes. Exhaustion is proved instead. |
| §0.7.2.3 to §0.7.2.5 (Theorems 0.13, 0.14 and 0.16, Corollary 0.15) | 119 | Goes | |
| §0.7.3.1 (Theorem 0.17) | 38 | Goes | Part 1 is an axiom schema, and parts 2 and 3 are stipulations. Parts 4 and 5 are not needed. |
| §0.7.3.2 (Lemma 0.18) | 77 | Goes | |
| §0.7.4 (Lemma 0.19) | 10 | Stays | |
| §0.7.5.1 to §0.7.5.4 | 142 | Rewritten | Truth assignments are lists of truth values, with a type of their own. First element, rest, lookup and truth value are structural recursions without Outside. |
| §0.7.5.5 (Theorem 0.20) | 56 | Adapted | The premises $\mathsf{Form}(x)$ and $\mathsf{Form}(y)$ go. The proof stays much the same. |

### 5.7 What can be proved about natural numbers (§0.8)

| Section | Lines | Effect | Changes |
|---|---|---|---|
| §0.8.1 | 26 | Stays | |
| §0.8.2 | 37 | Adapted | Multiplication moves to §0.5.3. |
| §0.8.3 | 11 | Goes | No translation is needed: the formulas of Heyting arithmetic are formulas of the arithmetical extension. |
| §0.8.4 (Theorem 0.21) | 27 | Rewritten | The theorem also holds for formulas with free variables. Its proof is a comparison of axioms and rules. |
| §0.8.5 | 7 | Adapted | |

### 5.8 Part II and Appendix 0.A

| Section | Effect | Changes |
|---|---|---|
| §0.9.1 to §0.9.3 | Adapted | Principle 4 needs only the set of marks. |
| §0.9.4 | Adapted | Strings of marks stay. "Classes" goes: a type denotes a set of objects. |
| §0.10.1 to §0.10.3 | Adapted | An assignment gives each variable an object of its type. |
| §0.10.5 | Rewritten | The choice of symbols goes. A type denotes the set of its closed terms that are formed with constructors only. |
| §0.11.1, §0.11.2 | Adapted | The proofs stay the same. |
| §0.11.3 (Theorem 0.26) | Rewritten | Distinctness and Injectivity are true by Lemma 0.1, and Induction by induction on the length. The functions are determined as now. The theorems of §0.7 are no longer used. |
| §0.11.4 | Adapted | |
| §0.A.1 | Stays | |
| §0.A.2 | Adapted | The first reason changes, since $\mathbf M$ is no longer a theory of strings of symbols. New symbols are no longer mentioned. |
| §0.A.3 to §0.A.6, §0.A.8, §0.A.9 | Adapted | The arguments stay. They now concern an appendix, and not a second part. |

A new section of the appendix should say why terms have types.

### 5.9 Size

In Part I, about 610 of 2,748 lines go. A further 150 are replaced by other content (§0.4.2,
§0.6.1.7, §0.6.2.3), and other sections become shorter. What has to be added is smaller: types in
§0.2.3, the condition on closed terms, the equality test, and the short schema on equality. I have
not estimated it line by line.

## 6. Effect outside chapter 0

- **Chapter 1** has to be revised after chapter 0 in any case. Its sections on strings, expressions
  and free generation would mostly go. Pre-derivations stay as they are, and become objects of a
  type.
- **Later chapters** need no premises such as $\mathsf{Form}(x),$ no regrouping and no unique
  splitting. Their main content does not change: named variables, substitution, Church–Rosser and
  normalization need much the same proofs.
- **design.md.** §2.2, items 2 and 3, and the table in §7.1.
- **style-rules.md.** §3.3 (strings), §4, §5.2 and §5.6 (the examples of proofs), §7 and §8 (the
  templates for definitions).
- **tools/check.mjs.** The names of the pages, and the lists of words and sentences in it.
- **Lean audit.** Most of `Metatheory.lean` would be replaced. The new audit would be simpler,
  because Lean's own inductive types have distinct and injective constructors and structural
  induction. For the checker of extensions, two of the three reasons against using Lean's
  `inductive` and `def` directly would fall away.

## 7. Decisions needed

1. *Are distinctness, injectivity and structural induction allowed to be stipulated?* This is the
   main question. There are three possible answers:
   - All three may be stipulated. This is what §4.4 describes.
   - Only structural induction may. Then only $\mathsf{true} \not\equiv \mathsf{false}$ is
     stipulated in addition. Distinctness and injectivity are proved from it, with helper functions
     defined by structural recursion: one that tells the constructors apart, and one for each
     argument of a constructor, which gives this argument back. This is possible because every type
     has a closed term, which serves as the value for the other constructors.
   - All three must be proved inside $\mathbf M.$ Then item 3 cannot be carried out, and only items
     1 and 2 of §1 remain. The present proofs use that the objects are strings: $\mathsf S\ x$ is
     the symbol $\mathsf S$ in front of $x,$ so S2 gives injectivity, and SI gives structural
     induction. A typed $\mathbf M$ does not say that its objects are made of symbols. So it has
     nothing more basic from which all three could be proved.

   In the first two cases, what is stipulated can still be justified from the outside, by finitary
   reasoning about how terms are written: Distinctness and Injectivity by Lemma 0.1, and Induction
   by induction on the length.
2. *Equality test.* I propose to stipulate one for each type. The alternative is to define it by
   structural recursion, and to prove what it says. This needs no new stipulation, but several
   helper functions for each type.
3. *Where the axioms go*: in a section of their own, as now, or with inductive definitions.
4. *Notation*: $\mathsf S(\mathsf S(\mathsf 0))$ always, or also a shorter form such as
   $\mathsf S\ \mathsf S\ \mathsf 0.$

## 8. Order of work

1. Until the decision, stop two tasks: working in the findings of `open-findings-20261223.md`, and
   converting the proofs from §0.7.2 on. Much of both concerns text that would go or be rewritten.
2. Write a typed version of §0.4 and §0.5 as a trial, in a separate file, and compare it with the
   present text. This is where the approach shows its advantages and its costs.
3. If the trial convinces, decide the questions of §7. Then amend design.md and style-rules.md.
4. Revise the introduction and Part I in the order of the sections.
5. Make Part II an appendix, and carry out items 1 and 2 together with the changes of §5.8.
6. Go through the open findings that still apply. Update `tools/check.mjs` and the Lean audit.
7. Have the rewritten passages reviewed as review-method.md says.
8. Revise chapter 1.
