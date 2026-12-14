# Specification of the metalanguage

This document fixes exactly what Chapter 1 may use.

**In short.** The objects are finite strings. The logic is intuitionistic. There is
one induction principle, ordinary induction on the natural numbers, and one
principle for defining functions, recursion. Everything else that is assumed is a
simple statement about strings or about expressions.

Items 1–4 describe the language and its logic. Items 5–8 list all other
assumptions. Item 9 lists what is derived from them, with proofs of the induction
principles.

The metalanguage is an open-ended theory. Each inductive definition (item 6) and
each function definition (item 8) adds to it.

The notes in square brackets say where each item comes from. They compare it with
the sources listed in item 12, or say that it is our own choice, which means that
we have not found it in a source in this form. The closest source is a paper by
Feferman, which presents a formal theory called FS₀ for the same purpose.

## 1. Objects

There is one kind of object: ***strings***. Some strings are ***symbols***.

[Corcoran, Frank and Maloney study theories whose objects are strings, as here. The
objects of Feferman's FS₀ are binary trees instead. Feferman mentions strings as
the standard alternative.]

## 2. Variables and metaterms

A ***variable*** is a mark that is not a symbol and can be told apart from every symbol
and every other variable. There are as many variables as needed. A variable stands for
an arbitrary string and never occurs in a string. Chapter 1 also calls it a
*metavariable*.

***Metaterms*** are formed by these rules, and by no others:

1. Every variable, every symbol introduced so far and $\varepsilon$ is a metaterm.
2. If $t$ and $u$ are metaterms, then so is $t\ u.$
3. If $f$ is a function with $n$ arguments, introduced by item 8, or the length of
   item 7, and $t_1, \dots, t_n$ are metaterms, then so is $f(t_1, \dots, t_n).$

When strings are given as the values of its variables, a metaterm has a string as its
value. For a function this is always some string, but something is assumed about it only
for arguments of the stated classes.

Variables and metaterms are what we write. They are not objects, and these rules are not
an inductive definition in the sense of item 6.

## 3. Statements

***Statements*** are formed by these rules, and by no others:

1. If $t$ and $u$ are metaterms, then these are statements, called ***atomic
   statements***: the identity $t \equiv u;$ and the membership statements, which say
   that $t$ is a symbol or, for a class $s$ introduced by item 6, that $t$ is of class
   $s.$
2. Absurdity is a statement.
3. If $\varphi$ and $\psi$ are statements, then so are: $\varphi$ and $\psi;$ $\varphi$
   or $\psi;$ if $\varphi,$ then $\psi.$
4. If $\varphi$ is a statement and $x$ a variable, then so are: for all strings $x,$
   $\varphi;$ there exists a string $x$ such that $\varphi.$

"Not" is "implies absurdity".

[Feferman's FS₀ has the same two kinds of atomic statement: identities
$t_1 = t_2,$ and statements $t \in S,$ which say that an object $t$ belongs to a
class $S.$]

Quantifiers over a class are abbreviations.

- "For all $x$ of class $s,$ $\varphi(x)$" means "for all strings $x,$ if $x$ is of
  class $s,$ then $\varphi(x)$".
- "There exists $x$ of class $s$ such that $\varphi(x)$" means "there exists a
  string $x$ such that $x$ is of class $s$ and $\varphi(x)$".

A ***predicate*** is a statement with variables in it. A name for a predicate or a
metaterm is an abbreviation, and is used only after it has been defined.

There are no variables for classes, functions, predicates or definitions. A
result about all of them is a ***schema***: one result for each definition that is
written down.

[This is our choice. Feferman's FS₀ also has variables that stand for classes and
for functions, so it can say "for every class" within a single statement.]

## 4. Logic

Intuitionistic first-order predicate logic, with reflexivity and substitutivity
for $\equiv.$

[This is the standard logic of intuitionistic arithmetic, which goes back to
Heyting and is presented by Kleene and by Troelstra and van Dalen. Feferman's FS₀
uses classical logic instead.]

## 5. Strings

For all strings $u, v, w$ and all symbols $a, b$:

- **(S1)** $(u\ v)\ w \equiv u\ (v\ w)$ and
  $\varepsilon\ w \equiv w \equiv w\ \varepsilon.$
- **(S2)** If $a\ v \equiv b\ w,$ then $a \equiv b$ and $v \equiv w.$
- **(S3)** $a\ v \not\equiv \varepsilon.$
- **(S4)** $a \equiv b$ or $a \not\equiv b.$
- **(S5)** *Splitting.* Every string is $\varepsilon$ or of the form $a\ v.$

Item 7 adds S6, which says that strings are finite.

[Corcoran, Frank and Maloney compare two axiom systems for strings, one that goes
back to Tarski and one that goes back to Hermes. The second builds strings by
putting symbols in front, as we do in S5. The exact wording of S1–S6 is ours.]

## 6. Inductive definitions

An ***inductive definition*** introduces finitely many new class symbols and
finitely many new constructor symbols $c,$ all different. Each constructor has a
signature $s_1 \times \dots \times s_k \to s,$ which is officially the string
$s\ s_1 \cdots s_k.$ Here $s$ is one of the new classes, and each $s_i$ is a new
class or an earlier one. Three principles come with the definition.

- **New symbols.** Each class symbol and constructor symbol $c$ that it introduces
  is a symbol, and $c \not\equiv d$ for every other such symbol $d$ introduced so
  far.
- **Formation.** For each constructor $c$: if $x_i$ is of class $s_i$ for
  $i = 1, \dots, k,$ then $c\ x_1 \cdots x_k$ is of class $s.$
- **Exhaustion** (F1). Every object of a new class $s$ is $c\ x_1 \cdots x_k$ for
  some constructor $c$ with result class $s$ and some objects $x_1, \dots, x_k$ of
  its argument classes.

Formation says how objects of the new classes are formed, and exhaustion says that
every object of these classes arises in this way. Exhaustion alone does not say that
taking an object apart comes to an end. That follows from the finiteness of strings
(S6), and item 9 uses it to derive structural induction.

[Axiom VI of Feferman's FS₀ consists of formation and an induction principle. Ours
has exhaustion in place of induction. Induction then follows from the finiteness of
strings (item 9). This choice is ours.]

## 7. Natural numbers

The first inductive definition introduces the class $\mathbb{N}$ with the
constructors $\mathsf{0} : \mathbb{N}$ and
$\mathsf{S} : \mathbb{N} \to \mathbb{N}.$ Natural numbers are thus particular
strings. Two further principles are assumed.

- **Induction** (P3). If $\varphi(\mathsf{0})$ holds, and $\varphi(n)$ implies
  $\varphi(\mathsf{S}\ n)$ for all $n$ of class $\mathbb{N},$ then $\varphi(n)$
  holds for all $n$ of class $\mathbb{N}.$ This is a schema: there is one such
  principle for every statement $\varphi,$ including those with quantifiers.
- **(S6)** *Length.* Every string $v$ has a length $|v|$ of class $\mathbb{N},$ with
  $|\varepsilon| \equiv \mathsf{0},$ and $|a\ v| \equiv \mathsf{S}\ |v|$ for every
  symbol $a.$

S6 says that strings are finite. Without it, S1–S5 would also admit infinite
strings, such as a string $v$ with $\mathsf{S}\ v \equiv v.$

At least two assumptions are more than is strictly needed: S3 follows from S6, and
exhaustion for $\mathbb{N}$ follows from induction. We keep them because the list is
easier to read that way.

[Induction for every statement, over intuitionistic logic, is the induction of
Heyting arithmetic. Feferman's FS₀ allows induction for classes only, which makes it
weaker. S6 is our choice.]

## 8. Functions

**Recursion is not induction.** Induction proves a statement that can already be
written down. Recursion gives the meaning of a new function symbol, by clauses such
as $m + \mathsf{0} := m$ and $m + \mathsf{S}\ n := \mathsf{S}\ (m + n).$ It cannot be
replaced by induction here, because functions are not objects: there is no statement
that says "there is a function such that …". So definition by recursion is assumed
as a principle of its own (P2).

For each argument of a function, and for its values, a class is stated. In this item,
the symbols and the strings count as classes too.

**Explicit definition.** $f(x_1, \dots, x_n) := e,$ where $e$ is a metaterm in
$x_1, \dots, x_n.$

**Structural recursion** (P2). Let $s$ be a class and $y$ a list of parameters. For
each constructor $c$ with result class $s$ there is one clause

$$f(y, c\ x_1 \cdots x_k) := e.$$

The metaterm $e$ may use $y,$ $x_1, \dots, x_k,$ earlier functions, and recursive calls
$f(t, x_i),$ where $s_i$ is $s.$ The parameters $t$ may themselves contain recursive
calls. If several classes are defined together, several functions may be defined
together in the same way.

**Recursion on strings.** The clauses are for $f(y, \varepsilon)$ and
$f(y, a\ v),$ with $a$ a symbol. Recursive calls are on $v.$

**Case distinctions.** Instead of a metaterm $e,$ a clause of any kind may have the form
"if $\psi,$ then $e_1,$ and otherwise $e_2$", where $e_1$ and $e_2$ may again have
this form. The statement $\psi$ may contain the same things as $e,$ but a recursive
call in it must not contain a variable bound by a quantifier of $\psi.$

**Conditions.** Replace the recursive calls one after another, innermost first, by
new variables that stand for arbitrary objects of the class stated for the values.
It must have been proved, for all variables of their classes, that

1. $e$ is of the class stated for the values;
2. the parameters $t$ of each call are of the classes stated for them; and
3. $\psi$ or not $\psi,$ for each case distinction.

Everything about $e_1$ may be proved under the assumption $\psi,$ and everything about
$e_2$ under the assumption "not $\psi$".

**What is added.** For all variables of the stated classes, each clause holds as an
identity. A clause with a case distinction gives two principles: if $\psi,$ then the
left-hand side is identical to $e_1;$ and if not $\psi,$ then to $e_2.$

[Axiom IV of Feferman's FS₀ allows recursion on an expression with parameters that
stay the same in every recursive call. We allow more, and this is our choice: the
parameters may change and may contain recursive calls, and a clause may
distinguish cases by any statement that has been proved decidable. Recursion on
strings could be derived from recursion on numbers, if functions that give the first
symbol of a string and the rest were assumed. We prefer one principle for all cases.]

## 9. What is derived

**Facts about numbers.** For all $m, n$ of class $\mathbb{N},$
$\mathsf{S}\ n \not\equiv \mathsf{0},$ and if
$\mathsf{S}\ m \equiv \mathsf{S}\ n,$ then $m \equiv n.$ The second is S2. For the
first, suppose $\mathsf{S}\ n \equiv \mathsf{0} \equiv \mathsf{0}\ \varepsilon.$ Then
$\mathsf{S} \equiv \mathsf{0}$ by S2, but these are different symbols.

**String induction.** If $\varphi(\varepsilon)$ holds, and $\varphi(v)$ implies
$\varphi(a\ v)$ for all symbols $a$ and strings $v,$ then $\varphi(v)$ holds for all
strings $v.$

*Proof.* We prove by induction on $n$ that $\varphi(v)$ holds for all strings $v$
with $|v| \equiv n.$ Every string has a length, so this is enough. By S5, $v$ is
$\varepsilon$ or of the form $a\ u.$

- *Case* $\mathsf{0}.$ If $v \equiv a\ u,$ then
  $\mathsf{0} \equiv |v| \equiv \mathsf{S}\ |u|,$ which is absurd. So
  $v \equiv \varepsilon,$ and $\varphi(\varepsilon)$ holds.
- *Case* $\mathsf{S}\ n.$ If $v \equiv \varepsilon,$ then
  $\mathsf{S}\ n \equiv |v| \equiv \mathsf{0},$ which is absurd. So $v \equiv a\ u,$
  and $\mathsf{S}\ |u| \equiv \mathsf{S}\ n,$ hence $|u| \equiv n.$ By the induction
  hypothesis, $\varphi(u)$ holds. Hence $\varphi(a\ u)$ holds. ∎

**Identity of strings is decidable.** For all strings $v$ and $w,$ $v \equiv w$ or
$v \not\equiv w.$ The proof is by string induction on $v,$ for all $w$ at once, and
uses S2–S5.

**Structural induction.** Choose a statement $\varphi_s(x)$ for each class $s$
introduced by one inductive definition. Suppose that, for each constructor $c$ and
all $x_1, \dots, x_k$ of its argument classes, $\varphi_s(c\ x_1 \cdots x_k)$ follows
from the statements $\varphi_{s_i}(x_i)$ for those $i$ for which $s_i$ is one of these
classes. Then $\varphi_s(x)$ holds for all $x$ of each of these classes $s.$

*Proof.* Call $x$ a *segment* of a string $v$ if $v \equiv u\ x\ w$ for some strings $u$
and $w.$ We prove by string induction on $v$ that $\varphi_s(x)$ holds for each of the
classes $s$ and every $x$ of class $s$ that is a segment of $v.$ This is enough, because
$x \equiv \varepsilon\ x\ \varepsilon.$

- *Case* $\varepsilon.$ By exhaustion, $x$ begins with a constructor symbol, so
  $u\ x\ w$ begins with a symbol and is not $\varepsilon,$ by S3. So there is no such
  $x.$
- *Case* $a\ v.$ Let $a\ v \equiv u\ x\ w.$ By S5, $u$ is $\varepsilon$ or of the form
  $b\ u'.$ If $u \equiv b\ u',$ then $v \equiv u'\ x\ w$ by S2, so $x$ is a segment of
  $v,$ and $\varphi_s(x)$ holds by the induction hypothesis. If
  $u \equiv \varepsilon,$ then $x \equiv c\ x_1 \cdots x_k$ by exhaustion, and
  $v \equiv x_1 \cdots x_k\ w$ by S2. So each $x_i$ is a segment of $v.$ By the
  induction hypothesis, $\varphi_{s_i}(x_i)$ holds for those $i$ for which $s_i$ is
  one of the classes. Hence $\varphi_s(x)$ holds. ∎

**Further consequences.** F2 needs only S2 and the principle about new symbols. The
others use structural induction or exhaustion:

- unique splitting, distinctness (F2) and injectivity (F3) of constructors;
- every object has only one class;
- the values of a function defined by item 8 are of the class stated for them, and
  the clauses determine exactly one value for all arguments of the stated classes
  (by induction on the last argument, for all parameters at once);
- rule induction and inversion, for every rule set.

The order avoids circularity: facts about numbers, string induction, structural
induction, and then the rest. Item 8 is not used before the rest.

## 10. What is excluded

Excluded are excluded middle, quantification over classes or functions, and
recursion whose values are *statements*. A predicate can be defined by recursion
only through a function with values $\mathsf{tt}$ and $\mathsf{ff}.$ Without the
restriction on bound variables in item 8, a case distinction such as "if there
exists $z$ with $f(z, x) \equiv \mathsf{tt}$" would bring this recursion back, and
with it excluded middle for some statements and a strength beyond Heyting
arithmetic.

## 11. Strength

Claim: the theory has the strength of ***Heyting arithmetic*** (HA), which is Peano
arithmetic without excluded middle.

- *At least HA.* The axioms of HA hold for the class $\mathbb{N}$: the facts about
  numbers in item 9, induction, and the equations for addition and multiplication,
  which are instances of item 8.
- *At most HA.* Strings are coded as numbers. Classes become decidable predicates
  on codes. Each recursion has exactly one value for each argument, provably in HA,
  so its function can be added without proving anything new about numbers.

The sources support similar claims, but not exactly this one:

- Kleene proved that adding primitive recursive functions to HA proves nothing new
  about numbers, as reported by Moschovakis.
- The theories of strings compared by Corcoran, Frank and Maloney are equivalent to
  Peano arithmetic, but they use second-order logic.
- Feferman's FS₀ is weaker than our theory. It has the strength of primitive
  recursive arithmetic, because its induction is restricted. Feferman also
  describes an extension, FS₁, which proves the same statements about numbers as
  Peano arithmetic.

The claim for exactly our theory is our own, and is only sketched here. We have not
investigated whether the course could manage with less.

**Machine check.** `lean/audit/Spec.lean` has two parts.

1. It derives string induction, the decidability of identity and structural induction as
   in item 9. The assumptions about strings and classes are hypotheses there, and the
   only induction used is on natural numbers. Lean's own natural numbers stand for the
   class $\mathbb{N},$ so the two facts about numbers in item 9 are not checked.
2. It contains a model of the central parts of items 5–8, for arbitrary signatures:
   S1–S6, again with Lean's natural numbers, formation, exhaustion, and one recursive
   definition whose clauses each make finitely many recursive calls. It proves,
   without the axiom of choice, that such a definition gives exactly one value.

The model supports the consistency of the assumptions, relative to Lean, but it is not
a complete proof. It does not cover case distinctions on a statement that has only been
proved decidable, a sequence of definitions that use each other, or class symbols as
strings.

It also does not check the claim about strength, since Lean is much stronger than HA.

## 12. Sources

| Source | How far it was consulted |
|---|---|
| S. Feferman, "Finitary inductively presented logics", *Logic Colloquium '88*, 1989, pp. 191–220 | Read in full, in the author's online copy |
| R. Harper, *Practical Foundations for Programming Languages*, ch. 2–3 | Relevant sections read, in a 2012 draft |
| J. R. Moschovakis, "The logic of Brouwer and Heyting", 2007 | Section on arithmetic read |
| J. Corcoran, W. Frank, M. Maloney, "String theory", *Journal of Symbolic Logic* 39 (1974), pp. 625–637 | Abstract only |
| S. C. Kleene, *Introduction to Metamathematics*, 1952 | Only as reported by Moschovakis |
| A. S. Troelstra, D. van Dalen, *Constructivism in Mathematics*, 1988 | Not consulted; cited from memory |
| A. Heyting's 1930 papers on intuitionistic logic and arithmetic | Only as reported by Moschovakis |

Judgments, rules, derivations, and derivable and admissible rules (§1.7–1.9 of the
chapter) follow Harper. There is one difference. Harper adds the premises of a rule
to the rule set as temporary axioms. The chapter uses one rule set with lists of
hypotheses, because rule sets are not objects here.
