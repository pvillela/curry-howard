# Appendix 0.A. Why the description has two layers

This appendix explains why [Chapter 0](00-metatheory.md) describes the metatheory in two layers, and
the choices made in each: the first layer in §0.1, the second in §0.9. Numbers that begin with 0.A
refer to this appendix, and all other numbers to that chapter.

The appendix has nine parts: *Every description has a starting point* (§0.A.1), *Signs first*
(§0.A.2), *Why strings are not functions* (§0.A.3), *Why a second layer* (§0.A.4), *Why functions
and membership are taken as given* (§0.A.5), *Why conditions are formal* (§0.A.6), *Why recursion is
a principle* (§0.A.7), *Why the second layer is classical* (§0.A.8), and *Sources* (§0.A.9).

## 0.A.1 Every description has a starting point

A theory such as $\mathbf M$ is described in some language, and about some objects. Not all of these
can be defined, because a definition needs a language and objects already. Set theory is no
exception. The formulas of Zermelo–Fraenkel set theory (ZF) are written signs, and they are
presupposed before any set exists. ZF can later build copies of its formulas from sets, for example
by coding them as numbers, but stating ZF needed the originals. So every description takes some
notions as given, and the only question is which.

## 0.A.2 Signs first

We start from written signs and strings of signs, for three reasons:

- $\mathbf M$ and its extensions are theories of strings, so it is natural for their description to
  rest on strings of signs too.
- Writing formulas, checking proofs and extending $\mathbf M$ by definitions refer only to how
  formulas are written. Even whether a string of marks is a formula, and how it is built, is decided
  by inspecting its marks (§0.2.3). So these tasks need only what §0.1 takes as given:
  - recognizing signs;
  - forming lists, such as strings of signs, and comparing them entry by entry;
  - counting;
  - carrying out instructions step by step;
  - new symbols when they are needed.
- Every description of a theory needs signs anyway, as ZF shows (§0.A.1).

This view goes back to Hilbert (§0.A.9).

The recursion and induction of the first layer (§0.1.2) do not presuppose sets or functions either:

- A definition by recursion is an instruction. For each given number or string of signs, it produces
  what the notation stands for, in finitely many steps. For example, for $x_1 \cdots x_k$ (§0.2.5),
  we start with the term $x_1,$ and then $k - 1$ times form the term $(s\ x_j)$ from the term $s$
  that we have and the next variable $x_j.$
- A proof by induction is a method that gives a proof of the statement for each given number or
  string of signs.

## 0.A.3 Why strings are not functions

A string of signs of length $k$ could be defined as a function from $\lbrace 1, \dots, k \rbrace$ to
a set of signs. We do not do this, for three reasons.

- *It would be circular.* The conditions of the second layer (§0.9.2) are strings of signs. If
  strings of signs were functions, the principles of the second layer would presuppose the functions
  that they provide. A further layer of finite sets and functions underneath would not help, because
  it would need its own way of saying which functions exist:
  - by conditions, which would be informal, or strings of signs again;
  - or by particular functions taken as given, which would then be presupposed in addition to the
    signs with which we write about them.
- *The dots would need recursion for functions.* Notations with dots would stand for functions. That
  these exist would follow from a principle or theorem of recursion, which would be needed before
  the first formula with dots could be written.
- *The bottom would be heavier.* Checking a proof would need numbers, finite sets and functions,
  and not only the comparison of signs. Concatenation would be a defined operation, and its
  associativity, which is evident from how strings of signs are written, would need a proof.

The second layer does treat finite sequences as functions (principle 7 of §0.9.3), and it identifies
each string of symbols or of marks with the sequence of its signs. This is not circular, because the
conditions that its principles use have already been described in the first layer, without
functions. So both views are available, each where it is natural.

## 0.A.4 Why a second layer

The second layer has two purposes:

- *Saying when formulas are true.* To define this for all formulas at once, we use infinite
  totalities: the set of all strings, over which the variables range, its subsets, which the class
  marks denote (§0.2.1), and assignments of strings to all variables (§0.10.1). The first layer has
  no such totalities.
- *Proving consistency.* Corollary 0.27 says that $\mathbf M$ and all its extensions are consistent.
  There is a strong reason to think that the first layer is not enough to prove this:
  1. By Gödel's second incompleteness theorem, an extension in which $+$ and $\cdot$ are defined
     does not prove its own consistency (§0.11.4).
  2. The reasoning of the first layer is ***finitary***: it uses no infinite totalities, but only
     speaks of given numbers and strings of signs, one at a time. Tait argues that finitary
     reasoning goes no further than primitive recursive arithmetic, a theory of the natural numbers
     whose formulas have no quantifiers. It proves fewer facts about numbers than Heyting arithmetic
     (§0.8.1). This is a thesis about an informal notion, and not a theorem, and it has been
     disputed (§0.A.9).
  3. Such an extension proves the theorems of Heyting arithmetic, translated as in §0.8.3 (Theorem 0.21). So if the thesis is right, it proves, by coding (§0.6.2.5), whatever the first layer proves. So the first layer does not prove the consistency of the extension either.

## 0.A.5 Why functions and membership are taken as given

**Functions.** The main principles of the second layer are about functions: function comprehension
(principle 1 of §0.9.3.1) says which functions exist, and recursion (principle 2) defines functions
on $\mathbb N.$ So we take functions as given, and describe other things with them:

- subsets, by functions into $\lbrace 0, 1 \rbrace$ (separation, principle 3 of §0.9.3.1);
- pairs, as sequences of length 2, which are functions (§0.9.4).

**Compared with set theory.** Set theory usually goes the other way: pairs are particular sets, and
functions are sets of pairs. That would serve too, but it would put a construction between the
principles and what they are about. To take functions as given follows Lawvere's elementary theory
of the category of sets (ETCS; see §0.9.6).

**Membership.** Unlike ETCS, we take membership as given: sets have elements, and an element may
belong to several sets. In ETCS, an element belongs to exactly one set, and subsets need one-to-one
functions and inverse images. With membership as given, subsets and unions can be described by their
elements (principles 3 and 5 of §0.9.3.1).

## 0.A.6 Why conditions are formal

This section has three parts: *Problems with informal conditions* (§0.A.6.1), *Three ways to avoid
these problems* (§0.A.6.2), and *Particular functions instead of function comprehension* (§0.A.6.3).

### 0.A.6.1 Problems with informal conditions

Function comprehension (principle 1 of §0.9.3.1) turns a condition that determines one value for
each element into a function. Informal conditions would have two problems:

- It would be unclear what a condition may speak of and quantify over.
- Informal conditions can lead to paradoxes, such as Berry's: "the least number that cannot be
  described in fewer than twenty words" is itself described by these twelve words. The formal
  conditions of §0.9.2 avoid this. The table there fixes what they can say, and none of its forms
  says that something can be described.

### 0.A.6.2 Three ways to avoid these problems

1. *Formalize the conditions*, and take function comprehension as a schema, with one principle for
   each condition. This is what §0.9 does. Separation in ZF and string induction in $\mathbf M$ and
   its extensions (SI, §0.4) are schemas in the same sense (Definition 0.1): one principle, or one
   axiom, for each instance.
2. *Take particular functions as given*, instead of function comprehension, and prove each instance
   of function comprehension as a theorem. §0.A.6.3 describes this.
   - *Advantage:* it needs principles for a few kinds of functions only, not one for each condition.
     It is closer to Lawvere and Leinster, who take only particular functions as given.
   - *Disadvantage:* it is longer.
3. *Formalize the whole second layer*, including its proofs, as a theory like $\mathbf M.$ This is
   the most precise, but that theory would have to be set up first, and the proofs of §0.11 would
   have to be carried out in it.

Conditions are strings of signs, so they come from the first layer, and their formalization is not
circular.

### 0.A.6.3 Particular functions instead of function comprehension

The details of the second way are not worked out here, so the following list of functions may not be
complete. The given functions would be:

- identities and composition;
- constant functions;
- pairing, and the entries of pairs;
- evaluation, which takes a function $F$ from $A$ to $B$ and an element $a$ of $A$ to $F(a);$
- ***currying***, which turns a function $F$ from $A \times B$ to $C$ into the function from $A$ to
  $C^B$ whose value for $a$ is the function that takes $b$ to $F(a, b);$
- a test for each of the conditions in the first four rows of the table in §0.9.2. The conditions
  with $\lor,$ $\to$ and $\exists$ can be expressed by the others. For example, for given sets $A$
  and $S,$ the test for membership goes from $A$ to $\lbrace 0, 1 \rbrace,$ and its value is 1
  exactly for the elements of $A$ that are elements of $S;$
- the functions "*and*" and "*not*" on $\lbrace 0, 1 \rbrace;$
- for each set $S,$ two functions:
  - $\mathrm{all}(S)$ goes from $\lbrace 0, 1 \rbrace^S$ to $\lbrace 0, 1 \rbrace,$ and its value is
    1 only for the function with constant value 1;
  - $\mathrm{the}(S)$ is defined for the functions from $S$ to $\lbrace 0, 1 \rbrace$ that have the
    value 1 for exactly one element, and its value is that element.

Each instance of function comprehension would be proved in two steps:

1. By recursion on how a condition is built, each condition whose free variables range over given
   sets gives a function from the product of these sets to $\lbrace 0, 1 \rbrace.$ For example,
   $s = t$ is given by the test for equality, $\land$ by "*and*", and $\forall v \in S$ by currying
   followed by $\mathrm{all}(S).$
2. Suppose that the condition determines one element of $B$ for each element of $A.$ Currying gives
   a function from $A$ to $\lbrace 0, 1 \rbrace^B,$ and $\mathrm{the}(B)$ turns each of its values
   into that element of $B.$ The result is the function from $A$ to $B$ that function comprehension
   provides.

## 0.A.7 Why recursion is a principle

As in Leinster's account of ETCS (see §0.9.6), the natural numbers are given with recursion, and
induction for statements about sets and functions is proved (Lemma 0.22). The induction of §0.1.2
covers only statements of the first layer (§0.9.5). This is shorter than taking induction as given
and proving recursion, and recursion is what definitions use.

## 0.A.8 Why the second layer is classical

$\mathbf M$ and its extensions are intuitionistic, but the second layer reasons about these
theories, not in them. With classical reasoning, each condition is true or false once its free
variables stand for elements. This is what lets function comprehension turn each condition into a
function into $\lbrace 0, 1 \rbrace,$ and so into a subset.

## 0.A.9 Sources

The sources for ETCS are given in §0.9.6. Those for §0.A.2 and §0.A.4 are:

- Kurt Gödel, "Über formal unentscheidbare Sätze der Principia Mathematica und verwandter Systeme
  I", *Monatshefte für Mathematik und Physik* 38 (1931), 173–198. The second incompleteness theorem
  is Theorem XI there.
- David Hilbert, "Über das Unendliche", *Mathematische Annalen* 95 (1926), 161–190. English
  translation: "On the infinite", in Jean van Heijenoort (ed.), *From Frege to Gödel*, Harvard
  University Press, 1967, 367–392.
- William W. Tait, "Finitism", *The Journal of Philosophy* 78 (1981), 524–546.
- Matthias Schirn and Karl-Georg Niebergall, "Finitism = PRA? On a thesis of W. W. Tait", *Reports
  on Mathematical Logic* 39 (2005), 3–26. They dispute Tait's thesis.
