# Chapter 0. The metatheory

Later chapters prove theorems about logics and type systems. This chapter sets up the theories in
which these theorems are proved, and says exactly what a proof may use.

A ***theory*** consists of a language, rules of logic and axioms. Its ***language*** consists of
written ***signs***, and of rules by which signs form terms and formulas. Terms and formulas are
finite sequences of signs, or *strings of signs*. Terms name the things the theory speaks about, and
formulas are its statements. The axioms are particular formulas, and the rules of logic say how
formulas are proved from other formulas. The formulas that can be proved from the axioms are the
theorems of the theory. So the language decides which strings of signs are formulas, and the rules
of logic and the axioms decide which formulas are theorems.

A theory can be extended by definitions. A definition adds signs to the language, and formulas
called defining stipulations, which say what the new signs mean and are treated as additional
axioms. The result is again a theory, called an extension of the first. The definition is part of
it: its signs belong to the language of the extension, and its defining stipulations are among the
formulas from which the theorems of the extension are proved.

In formal language theory, a language is a set of strings over an alphabet. The language of a
theory is close to this: its alphabet is its signs, and its terms and formulas are the strings of
signs that its rules form.

The logics and type systems of later chapters are called ***object-level*** systems. We reason
about them in the ***metatheory***. Just as a language consists of signs and of rules that form
formulas from them, the metatheory consists of a theory and of rules that form further theories
from it. Both are fixed once and for all:

- the ***base theory*** $\mathbf M,$ which is a first-order intuitionistic theory of strings, with
  equality;
- the ***forms of definition*** (§0.5), by which $\mathbf M$ is extended. The natural numbers, and
  the object-level systems of later chapters, are introduced by definitions of these forms.

$\mathbf M$ and its extensions are the ***meta-level theories***. To reason in the metatheory is to
prove theorems in one of them.

*First-order* means that the quantifiers of these theories range over strings only, and not over
classes or functions. *Intuitionistic* means that we do not assume, for every statement, that it is
true or its negation is.

This chapter describes the metatheory from the outside. Any such description has to start with
notions that are taken as given, and not built from others. Even set theory presupposes its own
formulas, which are written signs, before any set exists. We therefore put written signs first.
Sets and functions are taken as given only in Part II, where we say what formulas mean.

The signs of the languages of the meta-level theories are called ***marks***. The things that these
theories speak about are strings of other signs, called ***symbols***. So two kinds of strings must
be kept apart:

- strings of marks, such as the terms and formulas of $\mathbf M$ and its extensions;
- strings of symbols, which these terms denote, and about which these formulas say something.

For example, a formula that says that a string consists of one symbol is a string of marks. The
string that it speaks about is a string of symbols. From here on, a ***string*** by itself is a
string of symbols. Strings of other signs, such as the terms and formulas of $\mathbf M$ and its
extensions, are called strings of signs, or strings of marks.

The object-level systems are of interest because they represent theories of logic and mathematics,
with their own languages and rules. The meta-level theories treat the formulas, terms, types and
proofs of an object-level system as strings. Its proofs are called *derivations* (§0.3.3). So the
language of an object-level system is a language in the sense above, whose signs are symbols. An
extension of $\mathbf M$ introduces the system by definitions. An inductive definition says which
strings are, for example, the formulas of a logic, and how they are built from symbols and from
other such strings (§0.5.1). Function definitions add operations on these strings, such as
substitution (§0.5.2). Theorems of the extension can then state facts about the object-level system,
for example that a formula is derivable in it.

What the formulas of an object-level system mean is a separate question. Part II says what the
formulas of $\mathbf M$ and its extensions mean, but for these theories, the formulas of an
object-level system are only strings. An extension of $\mathbf M$ can, however, define what it is
for such a string to be true. For example, a function definition can introduce a sign for the
function whose value is the truth value of a formula of propositional logic under an assignment of
truth values to its atoms. The formula and the assignment are both given as strings. That the
formula is true under the assignment is then a statement about strings, expressed by a formula of
the extension. §0.7.5 carries this out for a small logic.

The notions that this chapter takes as given come in two layers, and the chapter has a part for
each.

- **[Part I](00-1-first-layer.md): the first layer.** It consists of written signs, strings of signs, the natural numbers,
  with which we count, and instructions carried out step by step. It is enough to write the formulas
  of the meta-level theories, to check their proofs, and to introduce definitions. Part I describes
  the layer (§0.1), and then the metatheory: the languages of the meta-level theories (§0.2), their
  rules of logic (§0.3), the axioms (§0.4), and the forms of definition (§0.5). It then says how
  proofs are written in English (§0.6), proves the theorems on which the later chapters rely (§0.7),
  and discusses the strength of the meta-level theories (§0.8).
- **[Part II](00-2-second-layer.md): the second layer.** It consists of sets and functions. Which of them exist is said with
  the help of a small formal language of conditions. The layer is used only to say what the formulas
  of the meta-level theories mean, and to prove facts about these theories. Part II describes the
  layer (§0.9), and defines an *interpretation* of a theory, which says what each mark denotes
  (§0.10). It then proves two facts about $\mathbf M$ and all its extensions (§0.11). First, the
  axioms and defining stipulations determine what the marks denote, once the meaning of the most
  basic marks is fixed, and a symbol is chosen for each mark that a definition introduces as the
  name of a symbol. Second, the theories are *consistent*: absurdity is not a theorem of any of
  them.

[Appendix 0.A](00a-two-layers.md) explains why the description is built in this way.
