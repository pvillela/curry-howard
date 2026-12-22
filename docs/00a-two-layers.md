# Appendix 0.A. Why the description has two layers

This appendix explains why [Chapter 0](00-metatheory.md) describes the metatheory in two layers, and
the choices made in each: the first layer in §0.1, the second in §0.9. Section, theorem and
corollary numbers refer to that chapter.

The appendix has eight parts: the starting point of every description (§0.A.1), signs first
(§0.A.2), why strings are not functions (§0.A.3), why a second layer (§0.A.4), why functions and
membership are primitive (§0.A.5), why conditions are formal (§0.A.6), why recursion is a principle
(§0.A.7), and why the second layer is classical (§0.A.8).

## 0.A.1 Every description has a starting point

A theory such as $\mathbf M$ is described in some language, and about some objects. Not all of these
can be defined, because a definition needs a language and objects already. Set theory is no
exception. The formulas of Zermelo–Fraenkel set theory (ZF) are written signs, and they are
presupposed before any set exists. ZF can later build copies of its formulas from sets, for example
by coding them as numbers, but stating ZF needed the originals. So every foundation takes some
notions as given, and the only question is which.

## 0.A.2 Signs first

We start from written signs and strings of signs, for three reasons:

- $\mathbf M$ and its extensions are theories of strings, so it is natural for their description to
  rest on strings of signs too.
- Writing formulas, checking proofs and extending $\mathbf M$ by definitions refer only to how
  formulas are written. Even whether a string of marks is a formula, and how it is built, is decided
  by inspecting its marks (§0.2.3). So these tasks need nothing beyond recognizing signs, comparing
  strings of signs, counting, and carrying out instructions step by step.
- Every foundation needs signs anyway, as ZF shows (§0.A.1).

This view goes back to Hilbert.

In the first layer, a notation with dots stands for the string of signs that its recursive
definition produces once the numbers are chosen (§0.1, §0.2.5). For $x_1 \cdots x_k,$ we start with
$x_1,$ and concatenate the next $x_j$ to the right, $k - 1$ times. A proof by induction is a method
that gives, for each $k,$ a proof of the statement for $k.$ Neither needs anything to be shown to
exist.

## 0.A.3 Why strings are not functions

A string of signs of length $k$ could be defined as a function from $\lbrace 1, \dots, k \rbrace$ to
a set of signs. We do not do this, for three reasons.

- *It would be circular.* The conditions of the second layer (§0.9) are strings of signs. If strings
  of signs were functions, the principles of the second layer would presuppose the functions that
  they provide. A further layer of finite sets and functions underneath would not help, because it
  would need its own way of saying which functions exist:
  - by conditions, which would be informal, or strings of signs again;
  - or by particular functions taken as given, which would then be presupposed in addition to the
    signs with which we write about them.
- *The dots would need recursion for functions.* Notations with dots would stand for functions. That
  these exist would follow from a principle or theorem of recursion, which would be needed before
  the first formula with dots could be written.
- *The bottom would be heavier.* Checking a proof would need numbers, finite sets and functions,
  and not only the comparison of signs. Concatenation would be a defined operation, and its
  associativity, which is evident from how strings of signs are written, would need a proof.

The second layer does treat finite sequences as functions (principle 7 of §0.9), and it identifies
each string of symbols or of marks with the sequence of its signs. This is not circular, because the
conditions that its principles use have already been described in the first layer, without
functions. So both views are available, each where it is natural.

## 0.A.4 Why a second layer

To define, for all formulas at once, when they are true, we use infinite totalities: the set of all
strings, over which the variables range, its subsets, which the class marks denote (§0.2.1), and
assignments of strings to all variables (§0.10). The first layer has no such totalities. It also
cannot prove that $\mathbf M$ and all its extensions are consistent (Corollary 0.19). By Gödel's
second incompleteness theorem, an extension of $\mathbf M$ that contains arithmetic does not prove
its own consistency (§0.11). On the usual understanding of finitary reasoning, the reasoning of the
first layer can be carried out in such an extension, so it does not prove the consistency either.

## 0.A.5 Why functions, and why membership is primitive

Functions are primitive, and not defined as sets of pairs, because pairs are themselves defined as
functions: they are sequences of length 2 (§0.9). Subsets can then be described by functions into
$\lbrace 0, 1 \rbrace$ (separation, principle 3 of §0.9), and the natural numbers by recursion
(principle 2).

That functions are primitive follows Lawvere's elementary theory of the category of sets (ETCS; see
"Sources" in §0.9). Unlike ETCS, we take membership as primitive: sets have elements, and an element
may belong to several sets. In ETCS, an element belongs to exactly one set, and subsets need
one-to-one functions and inverse images. With membership as primitive, subsets, unions, and the
identification of strings of symbols and of marks with sequences are immediate.

## 0.A.6 Why conditions are formal

Function comprehension (principle 1 of §0.9) turns a condition that determines one value for each
element into a function. If "condition" were left informal, it would be unclear what a condition may
speak of and quantify over. Informal conditions can also lead to paradoxes, such as Berry's: "the
least number that cannot be described in fewer than twenty words" is itself described by these
twelve words. Three ways to avoid informal conditions are:

1. *Formalize the conditions*, and take function comprehension as a schema, with one principle for
   each condition. This is what §0.9 does. Separation in ZF and string induction in $\mathbf M$ and
   its extensions (SI, §0.4) are schemas in the same sense (Definition 0.1): one principle, or one
   axiom, for each instance.
2. *Take particular functions as given*, instead of function comprehension, and prove each instance
   of function comprehension as a theorem.
   - The given functions would be:
     - identities and composition;
     - constant functions;
     - pairing, and the entries of pairs;
     - evaluation and currying for function sets;
     - the test for equality;
     - the functions "and" and "not" on $\lbrace 0, 1 \rbrace;$
     - for each set $S,$ two functions. $\forall_S$ goes from $\lbrace 0, 1 \rbrace^S$ to
       $\lbrace 0, 1 \rbrace,$ and its value is 1 only for the function with constant value 1.
       $\iota_S$ is defined for the functions from $S$ to $\lbrace 0, 1 \rbrace$ that have
       the value 1 for exactly one element, and its value is that element.
   - Each instance of function comprehension would be proved in two steps:
     1. By recursion on how a condition is built, each condition whose free variables range over
        given sets gives a function from the product of these sets to $\lbrace 0, 1 \rbrace.$ For
        example, $\land$ is given by "and", and $\forall v \in S$ by currying followed by
        $\forall_S.$
     2. Suppose that the condition determines one element of $B$ for each element of $A.$ Currying
        gives a function from $A$ to $\lbrace 0, 1 \rbrace^B,$ and $\iota_B$ turns each of
        its values into that element of $B.$ The result is the function from $A$ to $B$ that
        function comprehension provides.
   - *Advantage:* it needs principles for a few kinds of functions only, not one for each
     condition. It is closer to Lawvere and Leinster, who take only particular functions as given.
   - *Disadvantage:* it is longer, and its details are not worked out here.
3. *Formalize the whole second layer*, including its proofs, as a theory like $\mathbf M.$ This is
   the most precise, but that theory would have to be set up first, and the proofs of §0.11 would
   have to be carried out in it.

Conditions are strings of signs, so they come from the first layer, and their formalization is not
circular.

## 0.A.7 Why recursion is a principle

As in Leinster's account of ETCS (see "Sources" in §0.9), the natural numbers are given with
recursion, and induction is derived (§0.9). This is shorter than taking induction as given and
proving recursion, and recursion is what definitions use.

## 0.A.8 Why the second layer is classical

$\mathbf M$ and its extensions are intuitionistic, but the second layer reasons about these theories,
not in them. With classical reasoning, each condition is true or false once its free variables stand
for elements. This is what lets function comprehension turn each condition into a function into
$\lbrace 0, 1 \rbrace,$ and so into a subset.
