# Appendix 0.A. Why the description has two layers

This appendix explains why [Chapter 0](00-metatheory.md) describes the metatheory in two layers, and
the choices made in each: the first layer in §0.1, the second in §0.9. Section, theorem and
corollary numbers refer to that chapter.

**Every description has a starting point.** A theory such as $\mathbf M$ is described in some
language, and about some objects. Not all of these can be defined, because a definition needs a
language and objects already. Set theory is no exception. The formulas of Zermelo–Fraenkel set
theory (ZF) are written signs, and they are presupposed before any set exists. ZF can later build
copies of its formulas from sets, for example by coding them as numbers, but stating ZF needed the
originals. So every foundation takes some notions as given, and the only question is which.

**Signs first.** We start from written signs and strings of signs, for three reasons.
$\mathbf M$ is a theory of strings, so it is natural for its description to rest on strings of
signs too. Writing formulas, checking proofs and extending $\mathbf M$ by definitions refer only to
how formulas are written. They need nothing beyond recognizing signs, comparing strings of signs
and carrying out instructions finitely often. And every foundation needs signs anyway, as ZF shows.
This view goes back to Hilbert.

In the first layer, notations with dots, recursion and induction are procedures. The notation
$x_1 \cdots x_k$ is an instruction that is followed $k$ times. A proof by induction is a method
that produces, for each $k,$ the statement for $k.$ Nothing needs to be shown to exist.

**Why strings are not functions.** A string of signs of length $n$ could be defined as a function
from $\lbrace 1, \dots, n \rbrace$ to a set of signs. We do not do this, for three reasons.

- *It would be circular.* The conditions of the second layer are strings of signs. If strings of
  signs were functions, the principles of the second layer would presuppose the functions they
  provide. A further layer of finite sets and functions underneath would need its own way of saying
  which functions exist. Its conditions would be either informal, or strings of signs again.
- *The dots would need a theorem.* Notations with dots would stand for functions that must be
  shown to exist, by a recursion theorem whose steps are given by functions. That theorem would be
  needed at the bottom, before any functions are available.
- *The bottom would be heavier.* Checking a proof would need numbers, finite sets and functions,
  and not only the comparison of signs. Concatenation would be a defined operation, and its
  associativity, which is evident from how strings of signs are written, would need a proof.

The second layer does treat finite sequences as functions (principle 7 of §0.9), and the strings
of symbols and of marks of the first layer correspond to them. So both views are available, each
where it is natural.

**Why a second layer.** To say what formulas mean, we need infinite totalities: the set of all
strings, over which the variables range, its subsets, which the class marks denote, and
assignments of strings to all variables. The first layer has no such totalities. It also cannot
prove that $\mathbf M$ is consistent (Corollary 0.13). By Gödel's second incompleteness theorem,
an extension of $\mathbf M$ that contains arithmetic does not prove its own consistency (§0.11). On
the usual understanding of finitary reasoning, the reasoning of the first layer can be carried out
in such an extension, so it does not prove the consistency either.

**Why functions, and why membership is primitive.** With functions as primitive, and not defined
as sets of pairs, subsets can be described by functions into $\lbrace 0, 1 \rbrace$ (separation),
and the natural numbers by recursion. This follows Lawvere's ETCS. Unlike ETCS, we take membership
as primitive: sets have elements, and an element may belong to several sets. In ETCS, an element
belongs to exactly one set, and subsets need one-to-one functions and inverse images. With
membership as primitive, subsets, unions, and the identification of strings of symbols and of
marks with sequences are immediate.

**Why conditions are formal.** Function comprehension turns a condition that determines one value
for each element into a function. If "condition" were left informal, it would be unclear what a
condition may speak of and quantify over. Without limits, conditions lead to paradoxes such as
Russell's. There are three ways to make conditions precise:

1. Formalize the conditions, and take function comprehension as a schema, with one principle for
   each condition. This is what §0.9 does. Separation in ZF and string induction in $\mathbf M$
   (SI, §0.4) are schemas in the same way.
2. Take particular functions as given in place of function comprehension, and prove each instance
   of it as a theorem. The functions would be identities and composition, constant functions,
   pairing and the entries of pairs, evaluation and currying for function sets, the test for
   equality, the functions "and" and "not" on $\lbrace 0, 1 \rbrace,$ and, for each set $S,$ the
   function from $\lbrace 0, 1 \rbrace^S$ to $\lbrace 0, 1 \rbrace$ whose value is 1 only for the
   function with constant value 1. Each instance would be proved by recursion on how its condition
   is built. A condition whose free variables range over given sets would give a function from the
   product of these sets to $\lbrace 0, 1 \rbrace,$ built from the listed functions. For example,
   $\land$ is given by "and", and $\forall v \in S$ by currying followed by the function for $S.$
   This assumes less, and is closer to Lawvere and Leinster, who take only particular functions as
   given. But it is longer, and its details are not worked out here.
3. Formalize the whole second layer, including its proofs, as a theory like $\mathbf M.$ This is
   the most precise, but the proofs of §0.11 would become proofs in that theory.

Conditions are strings of signs, so they come from the first layer, and their formalization is not
circular.

**Why recursion is a principle.** As in Leinster's account of ETCS, the natural numbers are given
with recursion, and induction is derived (§0.9). This is shorter than taking induction as given
and proving recursion, and recursion is what definitions use.

**Why the second layer is classical.** $\mathbf M$ is intuitionistic, but the second layer reasons
about $\mathbf M,$ not in it. With classical reasoning, each condition is true or false once its
free variables stand for elements. This is what lets function comprehension turn each condition
into a function into $\lbrace 0, 1 \rbrace,$ and so into a subset.
