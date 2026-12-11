# Chapter 1. Metatheory and inductive definitions

## 1.1 What this chapter is for

Every later chapter defines a formal system (a logic or a type system) and then
proves theorems *about* it. This raises two questions that are usually left
unanswered:

1. In what language are those theorems stated, and from what principles are
   they proved?
2. What kind of thing is a formula, a term, a type or a derivation?

This chapter answers both questions once, so that the rest of the text never
has to fall back on "it is well known that". It fixes the objects we reason
about (§1.3) and the principles we reason with (§1.4). It then develops three
tools that every later proof uses: definition by structural recursion (§1.5),
proof by structural induction (§1.6), and judgments, rules and derivations with
their induction principle (§1.7–§1.9).

Nothing in this chapter is specific to the Curry–Howard correspondence. All of
it is used throughout.

## 1.2 Object language and metalanguage

**The distinction.** An *object language* is a formal language under study.
Its expressions (formulas, terms, types) are the objects we study. The
*metalanguage* is the language in which we study them. In this text the
metalanguage is English supplemented by mathematical notation, and it is
restricted as described in §1.4.

Consider the sentence "the formula $p_0 \to p_0$ is derivable". The string
$p_0 \to p_0$ belongs to the object language. The sentence as a whole, which
asserts something about that formula, belongs to the metalanguage. Here the
object language is *mentioned*: it is talked about, not used to make an
assertion.

**Metavariables.** Letters such as $A$, $B$, $C$ (ranging over formulas),
$m$, $n$, $k$ (ranging over natural numbers) and $\Gamma$, $\Delta$ (ranging
over contexts) are *metavariables*. They belong to the metalanguage and stand
for arbitrary objects of the stated kind. They are never symbols of an object
language. So "$A \to A$ is derivable for every formula $A$" is a single
metalanguage statement about infinitely many object-language formulas.

**Connectives at two levels.** Object languages in this text have their own
connectives: $\to$, and later $\wedge$, $\vee$, $\top$, $\bot$, $\forall$,
$\exists$. To keep the two levels apart, metalanguage reasoning uses words
("and", "or", "not", "for all", "there exists") or the symbols $\Rightarrow$
(implies) and $\Leftrightarrow$ (if and only if). The object-level $\to$ never
means "implies" in the metalanguage.

**Identity.** For objects $s$ and $t$ of the same kind, $s \equiv t$ means
that $s$ and $t$ are *the same object*: identical as trees (§1.3). We write
$s \not\equiv t$ for "not $s \equiv t$". The symbol $:=$ marks a definition: its
left side is a new name, or a new defining clause, and its right side is what
it stands for.

**Where the regress stops.** One could try to make the metalanguage itself
formal, by presenting it as a formal theory such as Heyting arithmetic (§1.4).
That theory would then be an object language, and the theorems *about* it
would need a meta-metalanguage. The regress must stop somewhere, and it cannot
stop at a formal language, because every formal language is described in some
other language.

This text stops at an **informal but precisely delimited** metalanguage. It is
informal in that it is not itself presented as a formal system. It is
precisely delimited in four respects:

- (a) **Its objects** are exactly the finite trees given by inductive
  definitions (§1.3).
- (b) **Its reasoning principles** are exactly P1–P3 of §1.4, together with
  rule induction, which §1.8 derives from them.
- (c) **Its notions** are the primitive ones of (a) and (b) together with
  notions explicitly defined in this text.
- (d) **Departures from (b)** are flagged where they occur, with the marker
  **(classical)** for any classical step and a strength note for any step
  needing more than (b).

A proof in this text is correct if it uses nothing outside (a)–(c) without the
flag of (d). That criterion is what replaces the background set theory of a
conventional text.

## 1.3 The objects: finite trees

**Why not sets.** A conventional text would say "let $\mathit{Form}$ be the
least set of strings closed under the following clauses" and rely on
Zermelo–Fraenkel set theory with choice (ZFC) for the existence of that set.
That would place a powerful formal theory in the background of a work whose
purpose is to build formal systems from nothing, and the theory's own
consistency is not provable by elementary means. We do without it.
The only objects of this text are *finite trees*.

**Trees as a primitive notion.** A finite tree has a root labelled by a
*constructor*, and an ordered, finite list of immediate subtrees, each again a
finite tree. We do not define "finite tree" in terms of anything more basic:
it is the primitive notion of the metatheory. What we use about trees is
exactly what Definition 1.1 states.

**Definition 1.1 (inductive definition of syntactic classes).** An *inductive
definition* introduces one or more *syntactic classes* (also called *sorts*)
together with a finite list of *constructors*. Each constructor $c$ has a
*signature*

$$c : s_1 \times \dots \times s_k \to s,$$

where $s$ is one of the classes being defined and each $s_i$ is either one of
those classes or a class defined earlier. A constructor with $k = 0$ is a
*constant*. The *objects of class $s$* are the trees $c(t_1, \dots, t_k)$, where
$c$ is a constructor with target $s$ and each $t_i$ is an object of class
$s_i$. The objects $t_i$ are the *immediate subtrees* of $c(t_1,\dots,t_k)$.
Every inductive definition comes with the following three facts, which
together are called *free generation*.

- **(F1) Exhaustion.** Every object of class $s$ is $c(t_1,\dots,t_k)$ for some
  constructor $c$ with target $s$ and some objects $t_1,\dots,t_k$ of the
  appropriate classes.
- **(F2) Distinctness.** If $c$ and $d$ are different constructors, then
  $c(t_1,\dots,t_k) \not\equiv d(u_1,\dots,u_l)$.
- **(F3) Injectivity.** If $c(t_1,\dots,t_k) \equiv c(u_1,\dots,u_k)$, then
  $t_i \equiv u_i$ for each $i$.

Inductive definitions also come with a recursion principle (P2) and an
induction principle (P3), stated in §1.4.

**Grammars as notation.** We write inductive definitions in BNF notation:
each alternative of a grammar is one constructor. A BNF grammar here describes
trees (*abstract syntax*), not strings. When we write an object as a string,
with infix symbols and parentheses, the string is notation for a tree, and the
parenthesization conventions just say which tree is meant. Consequently we
never need a *unique readability* theorem (that a string parses in only one
way). Free generation, F1–F3, plays its role.

**Definition 1.2 (natural numbers).** The class $\mathbb{N}$ of *natural
numbers* is given by

$$n ::= \mathsf{0} \mid \mathsf{S}\,n,$$

that is, by a constant $\mathsf{0} : \mathbb{N}$ and a constructor
$\mathsf{S} : \mathbb{N} \to \mathbb{N}$ (*successor*). Numerals abbreviate
trees: $1 := \mathsf{S}\,\mathsf{0}$, $2 := \mathsf{S}\,(\mathsf{S}\,\mathsf{0})$,
$3 := \mathsf{S}\,2$, $4 := \mathsf{S}\,3$, and so on.

Note what Definition 1.2 does and does not say. It does not assert that a
completed infinite collection of natural numbers exists. It says what a
natural number is (a tree built from $\mathsf{0}$ and $\mathsf{S}$), and it
licenses statements of the form "for every natural number $n$, …" to be
proved by the principles of §1.4.

**Definition 1.3 (implicational formulas).** The class $\mathit{Form}$ of
*implicational formulas* is given by

$$A ::= p_n \mid A \to A \qquad (n \in \mathbb{N}).$$

There are two constructors. The first, $p : \mathbb{N} \to \mathit{Form}$,
makes the *atom* $p_n$ from a natural number $n$; this is how a class can have
infinitely many atoms with only finitely many constructors. The second,
$\to : \mathit{Form} \times \mathit{Form} \to \mathit{Form}$, makes the
*implication* $A \to B$ from formulas $A$ and $B$. Here "$n \in \mathbb{N}$"
says only that $n$ is an object of class $\mathbb{N}$; it does not refer to
set membership. Implication associates to the right, so $A \to B \to C$ is
notation for $A \to (B \to C)$, and outermost parentheses are omitted.
Metavariables $p$, $q$ range over atoms.

Chapter 2 extends $\mathit{Form}$ with further connectives. Here it serves as
a running example.

**Definition 1.4 (contexts).** The class $\mathit{Ctx}$ of *contexts* is given
by

$$\Gamma ::= \cdot \mid \Gamma, A \qquad (A \in \mathit{Form}).$$

The constant $\cdot$ is the *empty context*. The constructor
$(-,-) : \mathit{Ctx} \times \mathit{Form} \to \mathit{Ctx}$ extends a context
on the right by a formula. A context is thus a finite list of formulas, built
from the right end. We write $\cdot, A, B$ for $(\cdot, A), B$, and we omit the
leading $\cdot$ when the context is nonempty, writing $A, B$.

## 1.4 The reasoning principles

The metalanguage uses exactly the following principles. Each later proof is
an application of them.

### P1. Intuitionistic many-sorted first-order logic with identity

The *statements* of the metalanguage are built from atomic statements using
"and", "or", "implies" ($\Rightarrow$), "absurdity" and the quantifiers "for
all $x$ of class $s$" and "there exists $x$ of class $s$". The atomic
statements are identities $s \equiv t$ and statements formed with predicates
that the text defines explicitly. The sorts are the syntactic classes of §1.3.
"Not $\varphi$" abbreviates "$\varphi$ implies absurdity".

The rules of inference are the introduction and elimination rules of
intuitionistic natural deduction for these connectives and quantifiers.
Chapter 2 states the propositional rules formally for an object language.
In the metalanguage we use them informally, as ordinary mathematical
reasoning. For identity we use reflexivity ($t \equiv t$) and substitutivity
(if $s \equiv t$ and $\varphi(s)$, then $\varphi(t)$).

What P1 *omits* matters as much as what it includes.

- The law of excluded middle ("$\varphi$ or not $\varphi$") is **not** a
  principle. Neither is double-negation elimination (from "not not $\varphi$",
  conclude $\varphi$).
- Proving "not $\varphi$" by assuming $\varphi$ and deriving absurdity is
  allowed: it is the introduction rule for implication. Proving $\varphi$ by
  assuming "not $\varphi$" and deriving absurdity is **not** allowed in
  general: it is double-negation elimination.
- A proof of "there exists $x$ such that $\varphi(x)$" must exhibit an object
  $t$ and a proof of $\varphi(t)$. A proof of "$\varphi$ or $\psi$" must say
  which disjunct holds and prove it.

Any step that uses a principle omitted here is marked **(classical)**. This
chapter contains none.

**Definition 1.5 (decidable predicate).** A predicate $\varphi$ on a class $s$
is *decidable* if we have proved "for all $x$ of class $s$: $\varphi(x)$ or
not $\varphi(x)$". A predicate on several arguments is decidable if the
corresponding statement with all its arguments universally quantified has been
proved.

For a decidable predicate, case analysis on whether $\varphi(x)$ holds is
legitimate under P1: it is elimination of a disjunction that has been proved,
not an appeal to excluded middle. Theorem 1.11 proves that identity on
$\mathbb{N}$ is decidable.

### P2. Definition by structural recursion

Let $s$ be a class given by an inductive definition. A function $f$ from $s$
to a class $r$ may be defined by giving, for each constructor
$c : s_1 \times \dots \times s_k \to s$, exactly one *clause*

$$f(c(x_1,\dots,x_k)) := e,$$

in which $e$ is an expression denoting an object of class $r$. The expression
$e$ may use the variables $x_1,\dots,x_k$, functions defined earlier, and $f$
itself, but $f$ only applied to those $x_i$ whose class is $s$. Extra
parameters are allowed: $f(y, c(x_1,\dots,x_k)) := e$, with recursive calls
$f(y', x_i)$ for any $y'$. When several classes are defined together, several
functions may be defined together in the same way, each recursive call being
on an immediate subtree.

P2 asserts that such a definition introduces a function $f$ that is defined on
every object of class $s$, and that each clause holds as an identity: for all
$x_1,\dots,x_k$, $f(c(x_1,\dots,x_k)) \equiv e$.

In the metatheory a function is a *rule of computation* given by such clauses,
not a set of ordered pairs. Exactly one clause applies to a given object, by
F1 and F2, and the values of its variables are determined, by F3. So
computing $f$ on an object is the mechanical process of matching a clause and
recursing on immediate subtrees. That process terminates because each step
descends to a strictly smaller finite tree.

### P3. Proof by structural induction

Let $s$ be a class given by an inductive definition, and let $\varphi(x)$ be
any statement of the metalanguage with a free variable $x$ of class $s$. If,
for every constructor $c : s_1 \times \dots \times s_k \to s$, we prove

$$\text{for all } x_1, \dots, x_k:\ \ \bigl(\varphi(x_i)\text{ for every } i \text{ with } s_i = s\bigr) \Rightarrow \varphi(c(x_1,\dots,x_k)),$$

then we may conclude "for all $x$ of class $s$, $\varphi(x)$". The assumptions
$\varphi(x_i)$ are the *induction hypotheses*. The case for a constant
($k = 0$) has no induction hypotheses and is a *base case*. For classes
defined together, P3 is applied to one statement per class, simultaneously.

P3 is a **schema**: one principle for each statement $\varphi$. It is not a
single principle that quantifies over all properties. The metalanguage cannot
quantify over properties or sets at all. Chapter 6 shows that this limitation
matters.

Exhaustion (F1) is the special case of P3 in which no induction hypothesis is
used. *Proof by cases* on the constructor of an object is therefore an
instance of P3.

### P4. Rule induction (derived)

Rule induction, the induction principle for inductively defined judgments, is
used constantly from Chapter 2 on. It is not an extra principle: Theorem 1.16
derives it from P3.

### Strength of the metatheory

*Heyting arithmetic* (HA) is the first-order theory with the constants and
functions $0$, $S$, $+$ and $\cdot$, the defining equations of $+$ and $\cdot$,
the axioms $S\,x \neq 0$ and $S\,x = S\,y \Rightarrow x = y$, and the
induction schema for every formula, all over intuitionistic logic. It is Peano
arithmetic without excluded middle.

The metatheory just described can be carried out inside HA. Finite trees can
be coded as natural numbers (*Gödel numbering*), so that each class becomes a
primitive recursive predicate on codes and each constructor becomes a
primitive recursive function. Under this coding, F1–F3 become provable facts
about the coding functions, P2 becomes course-of-values recursion, which
defines a primitive recursive function whenever the clauses are primitive
recursive, and P3 becomes course-of-values induction, which HA proves for every
formula. P1 is the logic of HA.

This is the sense in which the metatheory has "roughly the strength of
Heyting arithmetic". We do not carry out the coding: it is long and routine,
and nothing in the text depends on its details. Whenever a later theorem needs
more than this, its strength note says so.

## 1.5 Definition by structural recursion

**Definition 1.6 (addition).** Addition on $\mathbb{N}$ is defined by
recursion on the second argument, with the first as a parameter:

$$m + \mathsf{0} := m, \qquad m + \mathsf{S}\,n := \mathsf{S}\,(m + n).$$

In particular $m + 1 \equiv m + \mathsf{S}\,\mathsf{0} \equiv \mathsf{S}\,(m + \mathsf{0}) \equiv \mathsf{S}\,m$
for every $m$, by the two clauses in turn.

**Definition 1.7 (counting atoms and implications).** The functions
$\mathrm{atoms}, \mathrm{arrows} : \mathit{Form} \to \mathbb{N}$ count the
occurrences of atoms and of $\to$ in a formula:

$$
\begin{array}{ll}
\mathrm{atoms}(p_n) := 1, & \mathrm{atoms}(A \to B) := \mathrm{atoms}(A) + \mathrm{atoms}(B),\\
\mathrm{arrows}(p_n) := \mathsf{0}, & \mathrm{arrows}(A \to B) := \mathrm{arrows}(A) + \mathrm{arrows}(B) + 1.
\end{array}
$$

The sum $a + b + 1$ means $(a + b) + 1$; $+$ associates to the left.

*Worked example.* Let $A \equiv (p_0 \to p_1) \to p_0$. Each step below applies
one clause of P2:

$$
\begin{array}{rcll}
\mathrm{atoms}(A) & \equiv & \mathrm{atoms}(p_0 \to p_1) + \mathrm{atoms}(p_0) & \text{clause for } \to\\
 & \equiv & (\mathrm{atoms}(p_0) + \mathrm{atoms}(p_1)) + \mathrm{atoms}(p_0) & \text{clause for } \to\\
 & \equiv & (1 + 1) + 1 & \text{clause for } p_n \text{, three times}\\
 & \equiv & 2 + 1 \;\equiv\; 3 & \text{since } m + 1 \equiv \mathsf{S}\,m \text{ (Definition 1.6)}.
\end{array}
$$

Similarly $\mathrm{arrows}(A) \equiv 2$.

**Definition 1.8 (concatenation and length of contexts).** Concatenation
$\Gamma \mathbin{+\!\!+} \Delta$ is defined by recursion on $\Delta$, and length
by recursion on the context:

$$
\begin{array}{ll}
\Gamma \mathbin{+\!\!+} \cdot := \Gamma, & \Gamma \mathbin{+\!\!+} (\Delta, B) := (\Gamma \mathbin{+\!\!+} \Delta), B,\\
\mathrm{length}(\cdot) := \mathsf{0}, & \mathrm{length}(\Gamma, A) := \mathsf{S}\,\mathrm{length}(\Gamma).
\end{array}
$$

Each of these definitions has exactly one clause per constructor, and each
recursive call is on an immediate subtree, as P2 requires.

## 1.6 Proof by structural induction

Every proof in this section writes out each case of P3 in full.

**Lemma 1.9.** For all $m, n \in \mathbb{N}$: $\mathsf{S}\,m + n \equiv \mathsf{S}\,(m + n)$.

*Proof.* Fix $m$. We prove the statement by structural induction on $n$
(P3 on $\mathbb{N}$, with $\varphi(n) := \mathsf{S}\,m + n \equiv \mathsf{S}\,(m + n)$).

- *Case $n \equiv \mathsf{0}$.* By the first clause of Definition 1.6 used
  twice, $\mathsf{S}\,m + \mathsf{0} \equiv \mathsf{S}\,m \equiv \mathsf{S}\,(m + \mathsf{0})$.
- *Case $n \equiv \mathsf{S}\,n'$*, with the induction hypothesis
  $\mathsf{S}\,m + n' \equiv \mathsf{S}\,(m + n')$. Then
  $$\mathsf{S}\,m + \mathsf{S}\,n' \equiv \mathsf{S}\,(\mathsf{S}\,m + n') \equiv \mathsf{S}\,(\mathsf{S}\,(m + n')) \equiv \mathsf{S}\,(m + \mathsf{S}\,n'),$$
  by the second clause of Definition 1.6, then the induction hypothesis
  (substitutivity), then the second clause again, read right to left. ∎

**Theorem 1.10.** For every $A \in \mathit{Form}$: $\mathrm{atoms}(A) \equiv \mathrm{arrows}(A) + 1$.

*Proof.* By structural induction on $A$ (P3 on $\mathit{Form}$). Recall that
$x + 1 \equiv \mathsf{S}\,x$ for every $x$ (Definition 1.6).

- *Case $A \equiv p_n$.* $\mathrm{atoms}(p_n) \equiv 1 \equiv \mathsf{S}\,\mathsf{0} \equiv \mathsf{0} + 1 \equiv \mathrm{arrows}(p_n) + 1$.
- *Case $A \equiv B \to C$*, with induction hypotheses
  $\mathrm{atoms}(B) \equiv \mathrm{arrows}(B) + 1$ and
  $\mathrm{atoms}(C) \equiv \mathrm{arrows}(C) + 1$. Write $b := \mathrm{arrows}(B)$
  and $c := \mathrm{arrows}(C)$. Then
  $$
  \begin{array}{rcll}
  \mathrm{atoms}(B \to C) & \equiv & \mathrm{atoms}(B) + \mathrm{atoms}(C) & \text{Definition 1.7}\\
   & \equiv & (b + 1) + (c + 1) & \text{induction hypotheses}\\
   & \equiv & \mathsf{S}\,b + \mathsf{S}\,c & x + 1 \equiv \mathsf{S}\,x \text{, twice}\\
   & \equiv & \mathsf{S}\,(\mathsf{S}\,b + c) & \text{Definition 1.6, second clause}\\
   & \equiv & \mathsf{S}\,(\mathsf{S}\,(b + c)) & \text{Lemma 1.9}\\
   & \equiv & \mathsf{S}\,((b + c) + 1) & x + 1 \equiv \mathsf{S}\,x\\
   & \equiv & \mathrm{arrows}(B \to C) + 1 & \text{Definition 1.7, then } x + 1 \equiv \mathsf{S}\,x. \quad ∎
  \end{array}
  $$

**Theorem 1.11 (decidability of identity on $\mathbb{N}$).** For all
$m, n \in \mathbb{N}$: $m \equiv n$ or $m \not\equiv n$.

*Proof.* By structural induction on $m$, with
$\varphi(m) := \text{for all } n,\ (m \equiv n \text{ or } m \not\equiv n)$.
Inside each case we argue by cases on $n$ (F1).

- *Case $m \equiv \mathsf{0}$.*
  - If $n \equiv \mathsf{0}$, then $m \equiv n$ by reflexivity.
  - If $n \equiv \mathsf{S}\,n'$, then $m \not\equiv n$ by F2.
- *Case $m \equiv \mathsf{S}\,m'$*, with the induction hypothesis: for all $n$,
  $m' \equiv n$ or $m' \not\equiv n$.
  - If $n \equiv \mathsf{0}$, then $m \not\equiv n$ by F2.
  - If $n \equiv \mathsf{S}\,n'$, apply the induction hypothesis to $n'$.
    If $m' \equiv n'$, then $\mathsf{S}\,m' \equiv \mathsf{S}\,n'$ by
    substitutivity. If $m' \not\equiv n'$, suppose
    $\mathsf{S}\,m' \equiv \mathsf{S}\,n'$; then $m' \equiv n'$ by F3,
    which is absurd, so $\mathsf{S}\,m' \not\equiv \mathsf{S}\,n'$. ∎

> **Strength note (Theorem 1.11).** Constructive. The induction statement
> $\varphi(m)$ contains a universal quantifier, so the proof uses P3 for a
> statement that is not quantifier-free. The proof is also an algorithm: it
> compares two numerals by stripping $\mathsf{S}$ from both until one of them
> is $\mathsf{0}$. Exercise 1.1 asks for the same result for $\mathit{Form}$.
> Identity on every class in this text is decidable by the same method.

## 1.7 Judgments, rules and derivations

Formal systems are presented by *rules* for deriving *judgments*. A
*judgment* is an assertion of a formal system, such as "$n$ is even",
"$A$ occurs in $\Gamma$" or, from Chapter 2 on, "$\Gamma \vdash A$". Judgments
are objects of the metatheory like any others: "$n\ \mathsf{even}$" is a tree
whose root is the constructor $\mathsf{even} : \mathbb{N} \to \mathit{Judg}$
applied to $n$. A *judgment form* is such a constructor, displayed with
metavariables, for example $n\ \mathsf{even}$.

**Definition 1.12 (rules, derivations, derivability).**

1. A *rule* consists of a list of judgment forms $J_1, \dots, J_k$ (the
   *premises*), a judgment form $J$ (the *conclusion*), a name, and optionally
   a decidable *side condition* on the metavariables. It is displayed as
   $$\dfrac{J_1 \quad \cdots \quad J_k}{J}\,(\textsc{name}).$$
   A rule with $k = 0$ is an *axiom*.
2. An *instance* of a rule replaces each metavariable by an object of the
   appropriate class such that the side condition holds. It is displayed the
   same way, with the objects in place of the metavariables. An instance is
   itself an object: the rule's name together with the objects substituted.
3. A *rule set* $\mathcal{R}$ is a finite list of rules.
4. *Pre-derivations* over $\mathcal{R}$ are given by an inductive definition
   with one constructor: if $r$ is an instance of a rule of $\mathcal{R}$ with
   $k$ premises, and $D_1, \dots, D_k$ are pre-derivations, then
   $r(D_1, \dots, D_k)$ is a pre-derivation. The *conclusion* of a
   pre-derivation is given by recursion:
   $\mathrm{concl}(r(D_1, \dots, D_k)) :=$ the conclusion of $r$. The predicate
   *well formed* is also given by recursion: $r(D_1, \dots, D_k)$ is well
   formed when each $D_i$ is well formed and
   $\mathrm{concl}(D_i) \equiv J_i$, where $J_1, \dots, J_k$ are the
   premises of $r$.
5. A *derivation* over $\mathcal{R}$ is a well-formed pre-derivation. It is
   *a derivation of $J$* if its conclusion is $J$.
6. A judgment $J$ is *derivable* in $\mathcal{R}$, written
   $\vdash_{\mathcal{R}} J$ or simply "$J$ holds", if there exists a
   derivation of $J$ over $\mathcal{R}$.

We display a derivation $r(D_1, \dots, D_k)$ as a tree of nested fractions:
the displayed derivations $D_1, \dots, D_k$ sit side by side above the line,
the conclusion of $r$ below it, and the name of $r$ to the right.

Three remarks on Definition 1.12.

- Derivations are finite trees, so §1.5 and §1.6 apply to them. In
  particular, structural induction on pre-derivations is an instance of P3.
- By P1, a proof that $J$ is derivable must exhibit a derivation. Derivability
  is never established by a non-constructive existence argument.
- Being well formed is decidable, because identity of judgments and every side
  condition are decidable. So checking whether a proposed derivation is
  correct is a mechanical task. Nothing later depends on this remark.

**Definition 1.13 (even numbers).** The rule set $\mathcal{R}_{\mathrm{ev}}$
for the judgment form $n\ \mathsf{even}$ ($n \in \mathbb{N}$) consists of

$$\dfrac{}{\mathsf{0}\ \mathsf{even}}\,(\textsc{ev-z}) \qquad\qquad \dfrac{n\ \mathsf{even}}{\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even}}\,(\textsc{ev-ss})$$

**Example 1.14 (a derivation).** Since $4 \equiv \mathsf{S}\,(\mathsf{S}\,2)$
and $2 \equiv \mathsf{S}\,(\mathsf{S}\,\mathsf{0})$, the following is a
derivation of $4\ \mathsf{even}$ over $\mathcal{R}_{\mathrm{ev}}$:

$$\dfrac{\dfrac{\dfrac{}{\mathsf{0}\ \mathsf{even}}\,(\textsc{ev-z})}{2\ \mathsf{even}}\,(\textsc{ev-ss})}{4\ \mathsf{even}}\,(\textsc{ev-ss})$$

As a tree in the sense of Definition 1.12 it is
$\textsc{ev-ss}_{n:=2}(\textsc{ev-ss}_{n:=\mathsf{0}}(\textsc{ev-z}()))$, where
the subscript records the value given to the metavariable. It is well formed:
the inner instance has premise $\mathsf{0}\ \mathsf{even}$, which is the
conclusion of $\textsc{ev-z}()$, and the outer instance has premise
$2\ \mathsf{even}$, which is the conclusion of the inner one.

**Definition 1.15 (membership in a context).** The rule set
$\mathcal{R}_{\in}$ for the judgment form $A \in \Gamma$ ($A \in \mathit{Form}$,
$\Gamma \in \mathit{Ctx}$) consists of

$$\dfrac{}{A \in \Gamma, A}\,(\textsc{here}) \qquad\qquad \dfrac{A \in \Gamma}{A \in \Gamma, B}\,(\textsc{there})$$

The symbol $\in$ here is a judgment form, not set membership. It is the same
symbol used informally in "$n \in \mathbb{N}$" to state the class of an
object, and the two uses never collide: in a judgment, the right-hand side
is always a context. A derivation of $A \in \Gamma$ consists of one use of
$\textsc{here}$ at the top, followed by some number $i$ of uses of
$\textsc{there}$ below it. It
locates an occurrence of $A$ in $\Gamma$ at position $i$, counting from the
right and starting at $\mathsf{0}$. Appendix B returns to this observation.

**Inductive definitions of relations.** A relation such as "$n$ is even" is
*inductively defined* by a rule set when it holds of exactly the derivable
judgments. A conventional text would instead define it as "the least set
closed under the rules", that is, the intersection of all sets closed under
the rules. That definition quantifies over all sets, including the one being
defined, so it is *impredicative*, and our metatheory has no sets to quantify
over. The derivability definition avoids this. It still has the two
properties that the "least closed set" definition is meant to capture:

- The derivable judgments are *closed under the rules*. Given derivations
  $D_1, \dots, D_k$ of the premises of an instance $r$, the tree
  $r(D_1, \dots, D_k)$ is a derivation of its conclusion.
- They are *contained in every property closed under the rules*, for every
  property expressible in the metalanguage. That is rule induction,
  Theorem 1.16.

## 1.8 Rule induction and inversion

**Theorem 1.16 (rule induction).** Let $\mathcal{R}$ be a rule set and
$\varphi(J)$ a statement of the metalanguage about judgments. Suppose that for
every instance of every rule of $\mathcal{R}$, with premises
$J_1, \dots, J_k$ and conclusion $J$:

$$\varphi(J_1) \text{ and } \dots \text{ and } \varphi(J_k)\ \Rightarrow\ \varphi(J).$$

Then $\varphi(J)$ holds for every judgment $J$ derivable in $\mathcal{R}$.

*Proof.* We prove by structural induction on pre-derivations $D$ (P3) that

$$\psi(D) := \text{if } D \text{ is well formed, then } \varphi(\mathrm{concl}(D)).$$

There is a single constructor. Let $D \equiv r(D_1, \dots, D_k)$, where $r$
has premises $J_1, \dots, J_k$ and conclusion $J$, and assume the induction
hypotheses $\psi(D_1), \dots, \psi(D_k)$. Suppose $D$ is well formed. By the
definition of well-formedness, each $D_i$ is well formed and
$\mathrm{concl}(D_i) \equiv J_i$. By $\psi(D_i)$, $\varphi(\mathrm{concl}(D_i))$
holds, hence $\varphi(J_i)$ by substitutivity, for each $i$. The hypothesis of
the theorem then gives $\varphi(J)$, and $J \equiv \mathrm{concl}(D)$. This
proves $\psi(D)$.

Now let $J$ be derivable. By Definition 1.12 there is a derivation $D$ with
$\mathrm{concl}(D) \equiv J$. It is well formed, so $\psi(D)$ gives
$\varphi(\mathrm{concl}(D))$, that is, $\varphi(J)$. ∎

When $\mathcal{R}$ has rules for only one judgment form, as
$\mathcal{R}_{\mathrm{ev}}$ does, we specify $\varphi$ only on judgments of
that form. In practice a proof by rule induction has one case per rule of
$\mathcal{R}$, and in each case the induction hypotheses are $\varphi$ of the
premises. We also call this *induction on the derivation*.

> **Strength note (Theorem 1.16).** Constructive, and an instance of P3. Like
> P3, rule induction is a schema with one instance per statement $\varphi$.
> The proof is uniform in $\varphi$, but the metalanguage cannot state the
> theorem as a single proposition quantifying over all $\varphi$.

**Lemma 1.17 (inversion).** If $J$ is derivable in $\mathcal{R}$, then there is
an instance of a rule of $\mathcal{R}$ whose conclusion is $J$ and each of
whose premises is derivable in $\mathcal{R}$.

*Proof.* Let $D$ be a derivation of $J$. By F1, $D \equiv r(D_1, \dots, D_k)$
for some instance $r$. Since $\mathrm{concl}(D) \equiv J$, the conclusion of
$r$ is $J$. Since $D$ is well formed, each $D_i$ is a derivation of the $i$-th
premise of $r$. ∎

Inversion is how non-derivability is proved: to show that $J$ is not
derivable, show that every rule instance with conclusion $J$ has a premise
that is not derivable. In particular, show this when no rule instance has
conclusion $J$ at all.

**Theorem 1.18.** For every $n \in \mathbb{N}$: $n\ \mathsf{even}$ holds if and
only if there exists $k \in \mathbb{N}$ with $n \equiv k + k$.

*Proof.* First, an identity used in both directions: for every $k$,

$$\mathsf{S}\,k + \mathsf{S}\,k \equiv \mathsf{S}\,(\mathsf{S}\,k + k) \equiv \mathsf{S}\,(\mathsf{S}\,(k + k)) \qquad (*)$$

by the second clause of Definition 1.6 and then Lemma 1.9.

($\Rightarrow$) By rule induction (Theorem 1.16) over $\mathcal{R}_{\mathrm{ev}}$,
with $\varphi(n\ \mathsf{even}) := \text{there exists } k \text{ with } n \equiv k + k$.

- *Case* $\textsc{ev-z}$. The conclusion is $\mathsf{0}\ \mathsf{even}$. Take
  $k := \mathsf{0}$: $\mathsf{0} + \mathsf{0} \equiv \mathsf{0}$ by
  Definition 1.6.
- *Case* $\textsc{ev-ss}$, with premise $n\ \mathsf{even}$ and conclusion
  $\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even}$. The induction hypothesis gives
  $k$ with $n \equiv k + k$. Take $\mathsf{S}\,k$: by substitutivity and $(*)$,
  $\mathsf{S}\,(\mathsf{S}\,n) \equiv \mathsf{S}\,(\mathsf{S}\,(k + k)) \equiv \mathsf{S}\,k + \mathsf{S}\,k$.

($\Leftarrow$) We prove "$k + k\ \mathsf{even}$ holds" for all $k$, by
structural induction on $k$. Then, given $n \equiv k + k$, the judgment
$n\ \mathsf{even}$ holds by substitutivity.

- *Case $k \equiv \mathsf{0}$.* $\mathsf{0} + \mathsf{0} \equiv \mathsf{0}$, and
  $\mathsf{0}\ \mathsf{even}$ holds by $\textsc{ev-z}$.
- *Case $k \equiv \mathsf{S}\,k'$*, with the induction hypothesis that
  $k' + k'\ \mathsf{even}$ holds, witnessed by a derivation $D$. Then
  $\textsc{ev-ss}_{n := k' + k'}(D)$ is a derivation of
  $\mathsf{S}\,(\mathsf{S}\,(k' + k'))\ \mathsf{even}$, and this judgment is
  $\mathsf{S}\,k' + \mathsf{S}\,k'\ \mathsf{even}$ by $(*)$. ∎

> **Strength note (Theorem 1.18).** Constructive. Both directions are
> algorithms: ($\Rightarrow$) computes $k$ from a derivation (Example 1.19),
> and ($\Leftarrow$) builds a derivation from $k$.

**Example 1.19 (the algorithm inside a proof).** Read as a computation, the
($\Rightarrow$) proof of Theorem 1.18 defines a function $\mathrm{half}$ from
derivations of $n\ \mathsf{even}$ to the witness $k$, by recursion on the
derivation:

$$\mathrm{half}(\textsc{ev-z}()) := \mathsf{0}, \qquad \mathrm{half}(\textsc{ev-ss}_{n}(D)) := \mathsf{S}\,\mathrm{half}(D).$$

Applied to the derivation of Example 1.14, it yields
$\mathrm{half}(\textsc{ev-ss}_{2}(\textsc{ev-ss}_{\mathsf{0}}(\textsc{ev-z}()))) \equiv \mathsf{S}\,(\mathsf{S}\,\mathsf{0}) \equiv 2$,
and indeed $4 \equiv 2 + 2$.

This is a first glimpse of the subject of this text. Under P1, a proof of an
existential statement is a method for computing a witness, and a proof by
induction is a program defined by recursion. Chapter 5 makes the analogous
statement precise for object-level proofs and terms, and proves it.

**Example 1.20 (a non-derivable judgment).** The judgment $1\ \mathsf{even}$
is not derivable in $\mathcal{R}_{\mathrm{ev}}$.

*Proof.* Suppose it is derivable. By inversion (Lemma 1.17), some instance of a
rule of $\mathcal{R}_{\mathrm{ev}}$ has conclusion
$1\ \mathsf{even} \equiv \mathsf{S}\,\mathsf{0}\ \mathsf{even}$.

- If the instance is of $\textsc{ev-z}$, then
  $\mathsf{0}\ \mathsf{even} \equiv \mathsf{S}\,\mathsf{0}\ \mathsf{even}$,
  so $\mathsf{0} \equiv \mathsf{S}\,\mathsf{0}$ by F3 for $\mathsf{even}$,
  contradicting F2 for $\mathbb{N}$.
- If it is of $\textsc{ev-ss}$, with some numeral $n$ as the value of its
  metavariable, then
  $\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even} \equiv \mathsf{S}\,\mathsf{0}\ \mathsf{even}$,
  so $\mathsf{S}\,(\mathsf{S}\,n) \equiv \mathsf{S}\,\mathsf{0}$ by F3 for
  $\mathsf{even}$, and $\mathsf{S}\,n \equiv \mathsf{0}$ by F3 for
  $\mathsf{S}$, contradicting F2 for $\mathbb{N}$.

Both cases are absurd, so $1\ \mathsf{even}$ is not derivable. ∎

This proof derives absurdity from an assumption, so it establishes a negation,
which is constructive (P1).

**Theorem 1.21.** For all $A \in \mathit{Form}$ and $\Gamma, \Delta \in \mathit{Ctx}$:
if $A \in \Gamma$ holds, then $A \in \Gamma \mathbin{+\!\!+} \Delta$ holds.

*Proof.* Fix $A$ and $\Gamma$, and assume $A \in \Gamma$ holds. We prove that
$A \in \Gamma \mathbin{+\!\!+} \Delta$ holds for all $\Delta$, by structural
induction on $\Delta$.

- *Case $\Delta \equiv \cdot$.* $\Gamma \mathbin{+\!\!+} \cdot \equiv \Gamma$ by
  Definition 1.8, and $A \in \Gamma$ holds by assumption.
- *Case $\Delta \equiv \Delta', B$*, with the induction hypothesis that
  $A \in \Gamma \mathbin{+\!\!+} \Delta'$ holds. Rule $\textsc{there}$ gives
  $A \in (\Gamma \mathbin{+\!\!+} \Delta'), B$, and
  $(\Gamma \mathbin{+\!\!+} \Delta'), B \equiv \Gamma \mathbin{+\!\!+} (\Delta', B)$
  by Definition 1.8. ∎

The proof is by induction on $\Delta$, not on the derivation of $A \in \Gamma$,
which it never inspects. Theorem 1.21 is a miniature *weakening* lemma:
enlarging a context preserves what holds in it. Weakening for typing and
provability (Chapters 2 and 4) is proved by rule induction instead, because
there the judgment's derivation must be rebuilt.

## 1.9 Derivable and admissible rules

A rule that is not in $\mathcal{R}$ may still be *valid* for $\mathcal{R}$ in
two different senses. The difference recurs throughout the text.

**Definition 1.22 (derivable and admissible rules).** Let $\mathcal{R}$ be a
rule set and $\rho$ a rule, not necessarily in $\mathcal{R}$.

1. $\rho$ is *admissible* in $\mathcal{R}$ if, for every instance of $\rho$
   with premises $J_1, \dots, J_k$ and conclusion $J$: if each $J_i$ is
   derivable in $\mathcal{R}$, then $J$ is derivable in $\mathcal{R}$.
2. For judgments $J_1, \dots, J_k$, let $\mathcal{R} + \{J_1, \dots, J_k\}$
   be the rule set $\mathcal{R}$ extended with one axiom (with no premises
   and no metavariables) for each $J_i$. Then $\rho$ is *derivable* in
   $\mathcal{R}$ if, for every instance of $\rho$ with premises
   $J_1, \dots, J_k$ and conclusion $J$, the judgment $J$ is derivable in
   $\mathcal{R} + \{J_1, \dots, J_k\}$. In other words, $J$ has a derivation
   whose leaves may be the premises themselves, used as hypotheses.

For rule sets $\mathcal{R}$ and $\mathcal{R}'$, write
$\mathcal{R} \subseteq \mathcal{R}'$ if every rule of $\mathcal{R}$ is a rule
of $\mathcal{R}'$.

**Lemma 1.23.**

1. *(Monotonicity.)* If $\mathcal{R} \subseteq \mathcal{R}'$, then every
   derivation over $\mathcal{R}$ is a derivation over $\mathcal{R}'$, with the
   same conclusion.
2. *(Grafting.)* If $J$ is derivable in $\mathcal{R} + \{J_1, \dots, J_k\}$
   and each $J_i$ is derivable in $\mathcal{R}$, then $J$ is derivable in
   $\mathcal{R}$.
3. If $\rho$ is derivable in $\mathcal{R}$ and $\mathcal{R} \subseteq \mathcal{R}'$,
   then $\rho$ is derivable in $\mathcal{R}'$ and admissible in $\mathcal{R}'$.
   In particular, a rule derivable in $\mathcal{R}$ is admissible in
   $\mathcal{R}$.

*Proof.*

1. By structural induction on pre-derivations, with
   $\varphi(D) :=$ "if $D$ is a derivation over $\mathcal{R}$, then $D$ is a
   derivation over $\mathcal{R}'$". There is a single case,
   $D \equiv r(D_1, \dots, D_k)$. If $D$ is a derivation over $\mathcal{R}$,
   then $r$ is an instance of a rule of $\mathcal{R}$, hence of $\mathcal{R}'$.
   Each $D_i$ is a derivation over $\mathcal{R}$, hence over $\mathcal{R}'$ by
   the induction hypothesis. The conditions
   $\mathrm{concl}(D_i) \equiv J_i$ do not mention the rule set. So $D$ is well
   formed over $\mathcal{R}'$, and its conclusion is unchanged, because
   $\mathrm{concl}$ depends only on $r$.
2. Let $E_1, \dots, E_k$ be derivations over $\mathcal{R}$ of
   $J_1, \dots, J_k$, given by the hypothesis. Write $h_i$ for the instance
   of the added axiom for $J_i$. Define $\mathrm{graft}$ on pre-derivations by
   recursion:
   $\mathrm{graft}(h_i()) := E_i$, and
   $\mathrm{graft}(r(D_1, \dots, D_l)) := r(\mathrm{graft}(D_1), \dots, \mathrm{graft}(D_l))$
   for every other instance $r$. We prove by structural induction on $D$:
   if $D$ is a derivation over $\mathcal{R} + \{J_1, \dots, J_k\}$, then
   $\mathrm{graft}(D)$ is a derivation over $\mathcal{R}$ with the same
   conclusion.
   - *Case $D \equiv h_i()$.* $\mathrm{graft}(D) \equiv E_i$ is a derivation
     over $\mathcal{R}$ of $J_i \equiv \mathrm{concl}(D)$.
   - *Case $D \equiv r(D_1, \dots, D_l)$ with $r$ an instance of a rule of
     $\mathcal{R}$.* By the induction hypotheses, each $\mathrm{graft}(D_j)$ is
     a derivation over $\mathcal{R}$ with conclusion
     $\mathrm{concl}(D_j)$, which is the $j$-th premise of $r$ because $D$ is
     well formed. So $r(\mathrm{graft}(D_1), \dots, \mathrm{graft}(D_l))$ is a
     derivation over $\mathcal{R}$ with conclusion that of $r$, which is
     $\mathrm{concl}(D)$.

   Applying this to a derivation of $J$ over
   $\mathcal{R} + \{J_1, \dots, J_k\}$ gives a derivation of $J$ over
   $\mathcal{R}$.
3. Take an instance of $\rho$ with premises $J_1, \dots, J_k$ and
   conclusion $J$. By hypothesis $J$ is derivable in
   $\mathcal{R} + \{J_1, \dots, J_k\}$. Since
   $\mathcal{R} + \{J_1, \dots, J_k\} \subseteq \mathcal{R}' + \{J_1, \dots, J_k\}$,
   part 1 makes $J$ derivable in $\mathcal{R}' + \{J_1, \dots, J_k\}$, so
   $\rho$ is derivable in $\mathcal{R}'$. If moreover each $J_i$ is derivable in
   $\mathcal{R}'$, part 2 makes $J$ derivable in $\mathcal{R}'$, so $\rho$ is
   admissible in $\mathcal{R}'$. The last sentence is the case
   $\mathcal{R}' := \mathcal{R}$. ∎

So a derivable rule survives every extension of the rule set. An admissible
rule need not, as the next theorem shows.

**Theorem 1.24.** In $\mathcal{R}_{\mathrm{ev}}$, consider the rules

$$\dfrac{n\ \mathsf{even}}{\mathsf{S}\,(\mathsf{S}\,(\mathsf{S}\,(\mathsf{S}\,n)))\ \mathsf{even}}\,(\textsc{ev-4}) \qquad\qquad \dfrac{\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even}}{n\ \mathsf{even}}\,(\textsc{ev-inv})$$

1. $\textsc{ev-4}$ is derivable in $\mathcal{R}_{\mathrm{ev}}$.
2. $\textsc{ev-inv}$ is admissible in $\mathcal{R}_{\mathrm{ev}}$.
3. $\textsc{ev-inv}$ is not derivable in $\mathcal{R}_{\mathrm{ev}}$.

*Proof.*

1. Fix $n$ and let $h$ be the added axiom for $n\ \mathsf{even}$. Then
   $$\dfrac{\dfrac{\dfrac{}{n\ \mathsf{even}}\,(h)}{\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even}}\,(\textsc{ev-ss})}{\mathsf{S}\,(\mathsf{S}\,(\mathsf{S}\,(\mathsf{S}\,n)))\ \mathsf{even}}\,(\textsc{ev-ss})$$
   is a derivation over $\mathcal{R}_{\mathrm{ev}} + \{n\ \mathsf{even}\}$.
2. Fix $n$ and suppose $\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even}$ is derivable.
   By inversion, some instance of a rule of $\mathcal{R}_{\mathrm{ev}}$ with
   derivable premises has conclusion $\mathsf{S}\,(\mathsf{S}\,n)\ \mathsf{even}$.
   - It cannot be $\textsc{ev-z}$: by F3 for $\mathsf{even}$, that would need
     $\mathsf{0} \equiv \mathsf{S}\,(\mathsf{S}\,n)$, contradicting F2.
   - If it is $\textsc{ev-ss}$ with metavariable value $m$, then
     $\mathsf{S}\,(\mathsf{S}\,m) \equiv \mathsf{S}\,(\mathsf{S}\,n)$ by F3
     for $\mathsf{even}$, so $m \equiv n$ by F3 for $\mathsf{S}$, twice. Its premise $m\ \mathsf{even}$ is derivable,
     so $n\ \mathsf{even}$ is derivable by substitutivity.
3. Let $\mathcal{R}'$ be $\mathcal{R}_{\mathrm{ev}}$ extended with the axiom
   $$\dfrac{}{3\ \mathsf{even}}\,(\textsc{ev-3}).$$
   Suppose $\textsc{ev-inv}$ were derivable in $\mathcal{R}_{\mathrm{ev}}$. By
   Lemma 1.23(3), it would be admissible in $\mathcal{R}'$. Its instance with
   $n := 1$ has premise $3\ \mathsf{even}$, which is derivable in $\mathcal{R}'$
   by $\textsc{ev-3}$, so $1\ \mathsf{even}$ would be derivable in
   $\mathcal{R}'$. By inversion in $\mathcal{R}'$, some instance of a rule of
   $\mathcal{R}'$ would have conclusion $1\ \mathsf{even}$. The cases
   $\textsc{ev-z}$ and $\textsc{ev-ss}$ are excluded exactly as in
   Example 1.20. For $\textsc{ev-3}$, F3 for $\mathsf{even}$ would give
   $3 \equiv 1$, and then
   $\mathsf{S}\,(\mathsf{S}\,\mathsf{0}) \equiv \mathsf{0}$ by F3 for
   $\mathsf{S}$, contradicting F2. This is absurd, so $\textsc{ev-inv}$ is not derivable in
   $\mathcal{R}_{\mathrm{ev}}$. ∎

> **Strength note (Theorem 1.24).** Constructive. Part 3 proves a negation by
> deriving absurdity, which P1 permits.

**Why the distinction matters.** A derivable rule is justified by a fixed
piece of derivation, valid in every extension of the system. An admissible rule
is justified by an argument over *all* derivations, usually by rule induction
or inversion, and that argument can fail when new rules are added. Weakening,
substitution and cut, in Chapters 2–4 and Appendix A, are admissible rather
than derivable. That is why each extension of a system must re-prove them, and
why the extension chapters list the new cases.

## 1.10 Summary

- The metalanguage is informal but precisely delimited: its objects are finite
  trees given by inductive definitions, and its principles are P1
  (intuitionistic many-sorted logic with identity), P2 (structural recursion)
  and P3 (structural induction). Rule induction is derived. The strength is
  roughly that of Heyting arithmetic.
- Formal systems are rule sets, and a judgment holds when it has a derivation,
  a finite tree that can be checked mechanically.
- Rule induction (Theorem 1.16) and inversion (Lemma 1.17) are the two ways of
  reasoning about all derivations.
- Derivable rules survive extension of the rule set. Admissible rules need not
  (Theorem 1.24).

## Exercises

Solutions are in Appendix D.

**Exercise 1.1.** Prove that identity on $\mathit{Form}$ is decidable: for all
$A, B \in \mathit{Form}$, $A \equiv B$ or $A \not\equiv B$. You may use
Theorem 1.11.

**Exercise 1.2.** Prove that $\mathsf{0} + n \equiv n$ and
$m + n \equiv n + m$ for all $m, n \in \mathbb{N}$. State which induction
hypotheses each proof uses.

**Exercise 1.3.** Prove that $(k + m) + n \equiv k + (m + n)$, and then that
$\mathrm{length}(\Gamma \mathbin{+\!\!+} \Delta) \equiv \mathrm{length}(\Gamma) + \mathrm{length}(\Delta)$.

**Exercise 1.4.** Define $\mathrm{size} : \mathit{Form} \to \mathbb{N}$, the
number of nodes of a formula, by structural recursion. Prove that
$\mathrm{size}(A) \equiv \mathrm{atoms}(A) + \mathrm{arrows}(A)$.

**Exercise 1.5.** The judgment form $m \le n$ ($m, n \in \mathbb{N}$) has the
rules

$$\dfrac{}{n \le n}\,(\textsc{le-refl}) \qquad\qquad \dfrac{m \le n}{m \le \mathsf{S}\,n}\,(\textsc{le-s})$$

1. Prove that $\mathsf{0} \le n$ holds for every $n$.
2. Prove that the rule with premises $k \le m$ and $m \le n$ and conclusion
   $k \le n$ is admissible.
3. Prove that $\mathsf{S}\,\mathsf{0} \le \mathsf{0}$ is not derivable.

**Exercise 1.6.** List every derivation of $p_0 \in p_0, p_0$, and prove that
there are no others.

**Exercise 1.7.** Consider the rule with premise $A \in \Gamma, B$ and
conclusion $A \in \Gamma$.

1. Prove that it is not admissible in $\mathcal{R}_{\in}$.
2. Prove that it becomes admissible when given the side condition
   $A \not\equiv B$. Explain why the side condition is decidable.

**Exercise 1.8.** For each use of F1, F2 and F3 in Example 1.20 and in
Theorem 1.24, say which fact is used about which constructor.

## In Lean 4

*This section illustrates the chapter; it proves nothing that the chapter
relies on.* Lean's foundation is a dependent type theory with a hierarchy of
universes, an impredicative universe `Prop` of propositions, and optional
classical axioms. It is a much stronger metatheory than the one of §1.4.
Chapter 8 surveys it.

The module `lean/CurryHoward/Ch01.lean` mirrors the chapter as follows.

- An `inductive` declaration is an inductive definition in the sense of
  Definition 1.1. Lean generates free generation for it: `N.noConfusion`
  gives distinctness (F2), and `N.succ.inj` gives injectivity (F3).
- Functions defined by pattern matching with recursive calls on immediate
  subterms are structural recursion (P2), and the `induction` tactic is
  structural induction (P3).
- The judgment $n\ \mathsf{even}$ becomes `Even : Nat → Prop`, with one
  constructor per rule. A proof of `Even n` records only *that* the judgment
  holds. Lean's `Nat` is defined by the same two constructors as
  Definition 1.2, and `n + 2` reduces to `Nat.succ (Nat.succ n)`. The module
  uses `Nat` from `Form` onward so that the `omega` tactic can discharge
  arithmetic.
- `EvenDer : Nat → Type` has the same constructors, but lives in `Type`, so
  its elements are data. They are the derivations of Definition 1.12, and
  `EvenDer.half` is the function of Example 1.19.
- The `cases` tactic performs inversion (Lemma 1.17). In `not_even_one`, Lean
  finds that no constructor of `Even` can conclude `Even 1` and closes the
  goal, as in Example 1.20.
- `#print axioms` reports that none of these theorems uses `Classical.choice`.
  A few depend on `propext` or `Quot.sound`, which the `simp`, `omega` and
  `cases` tactics introduce.

```lean
/-!
# Chapter 01 — Metatheory and inductive definitions

Illustrations for `docs/01-metatheory-and-inductive-definitions.md`.
Lean's own foundation is far stronger than the metatheory of the chapter,
so nothing here replaces the proofs in the text.
-/

namespace CurryHoward.Ch01

/-! ## Natural numbers as finite trees (Definition 1.2) -/

inductive N where
  | zero : N
  | succ : N → N
  deriving DecidableEq, Repr

namespace N

/-- Addition by structural recursion on the second argument (Definition 1.6). -/
def add : N → N → N
  | m, zero => m
  | m, succ n => succ (add m n)

/-- Distinctness and injectivity come with every inductive type. -/
example (n : N) : zero ≠ succ n := N.noConfusion

example (m n : N) (h : succ m = succ n) : m = n := N.succ.inj h

/-- Lemma 1.9. -/
theorem succ_add (m n : N) : add (succ m) n = succ (add m n) := by
  induction n with
  | zero => rfl
  | succ n ih => show succ (add (succ m) n) = succ (succ (add m n)); rw [ih]

end N

/-! ## Implicational formulas (Definition 1.3) -/

inductive Form where
  | atom : Nat → Form
  | imp : Form → Form → Form
  deriving DecidableEq, Repr

namespace Form

/-- Number of atom occurrences (Definition 1.7). -/
def atoms : Form → Nat
  | atom _ => 1
  | imp a b => atoms a + atoms b

/-- Number of implication occurrences (Definition 1.7). -/
def arrows : Form → Nat
  | atom _ => 0
  | imp a b => arrows a + arrows b + 1

/-- Theorem 1.10, by structural induction. -/
theorem atoms_eq_arrows_succ (a : Form) : atoms a = arrows a + 1 := by
  induction a with
  | atom _ => rfl
  | imp a b iha ihb => simp only [atoms, arrows, iha, ihb]; omega

end Form

/-! ## The judgment `n even` (Definition 1.13)

Lean's `Prop` records only *that* a judgment holds. -/

inductive Even : Nat → Prop where
  | zero : Even 0
  | ss {n : Nat} : Even n → Even (n + 2)

/-- Theorem 1.18, left to right, by rule induction. -/
theorem Even.double {n : Nat} (h : Even n) : ∃ k, n = k + k := by
  induction h with
  | zero => exact ⟨0, rfl⟩
  | ss _ ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 1, by omega⟩

/-- Theorem 1.18, right to left, by structural induction on `k`. -/
theorem even_double (k : Nat) : Even (k + k) := by
  induction k with
  | zero => exact Even.zero
  | succ k ih =>
    have h : k + 1 + (k + 1) = k + k + 2 := by omega
    rw [h]
    exact Even.ss ih

/-- Example 1.20: inversion shows that `1 even` has no derivation. -/
theorem not_even_one : ¬ Even 1 := by
  intro h
  cases h

/-- Theorem 1.24(a): the rule from `n even` to `n + 4 even` is derivable. -/
theorem Even.four {n : Nat} (h : Even n) : Even (n + 4) :=
  Even.ss (Even.ss h)

/-- Theorem 1.24(b): the rule from `n + 2 even` to `n even` is admissible. -/
theorem Even.inv {n : Nat} (h : Even (n + 2)) : Even n := by
  cases h with
  | ss h' => exact h'

/-! ## Derivations as objects (Definition 1.12)

In `Type` rather than `Prop`, a derivation is data that can be inspected. -/

inductive EvenDer : Nat → Type where
  | zero : EvenDer 0
  | ss {n : Nat} : EvenDer n → EvenDer (n + 2)

/-- The number of rule instances in a derivation. -/
def EvenDer.size : {n : Nat} → EvenDer n → Nat
  | _, .zero => 1
  | _, .ss d => d.size + 1

/-- The derivation of `4 even` from Example 1.14. -/
def fourEven : EvenDer 4 := .ss (.ss .zero)

example : fourEven.size = 3 := rfl

/-- The algorithm inside the proof of Theorem 1.18 (Example 1.19): a
derivation of `n even` yields the `k` with `n = k + k`. -/
def EvenDer.half : {n : Nat} → EvenDer n → Nat
  | _, .zero => 0
  | _, .ss d => d.half + 1

example : fourEven.half = 2 := rfl

/-! ## Contexts and membership (Definitions 1.4 and 1.15) -/

inductive Ctx where
  | empty : Ctx
  | snoc : Ctx → Form → Ctx

namespace Ctx

/-- Concatenation, by recursion on the second argument (Definition 1.8). -/
def append : Ctx → Ctx → Ctx
  | g, empty => g
  | g, snoc d b => snoc (append g d) b

end Ctx

inductive Mem : Form → Ctx → Prop where
  | here {g : Ctx} {a : Form} : Mem a (Ctx.snoc g a)
  | there {g : Ctx} {a b : Form} : Mem a g → Mem a (Ctx.snoc g b)

/-- Theorem 1.21, by structural induction on `d`. -/
theorem Mem.append_right {a : Form} {g : Ctx} (h : Mem a g) :
    ∀ d : Ctx, Mem a (Ctx.append g d) := by
  intro d
  induction d with
  | empty => exact h
  | snoc d _ ih => exact Mem.there ih

end CurryHoward.Ch01
```
