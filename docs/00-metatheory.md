# Chapter 0. The metatheory

Later chapters prove facts about logics and type systems. This chapter says how these facts
are proved, and exactly what may be used to prove them.

## Theories

A ***theory*** consists of a language, axioms and rules of logic:

- Its ***language*** consists of written ***signs***, and of rules by which signs form ***terms***
  and ***formulas***. A finite sequence of signs is called a ***string of signs***. Terms and
  formulas are strings of signs. Terms name the things the theory speaks about, and formulas are its
  statements.
- Its ***axioms*** are particular formulas, which may be used without being proved.
- Its ***rules of logic*** say how formulas are proved from other formulas.

A ***proof*** of a formula leads to it from axioms, in steps that follow the rules of logic. The
formulas that have a proof are the ***theorems*** of the theory. So the language decides which
strings of signs are formulas, and the axioms and the rules of logic decide which formulas are
theorems.

This use of the word "language" is close to that of formal language theory, where a language is
given by an alphabet and by certain finite sequences of its signs. Here, the alphabet is the signs,
and the sequences are the terms and formulas.

## Extending a theory

A ***definition*** adds signs to the language of a theory, and formulas called ***defining
stipulations***, or ***stipulations*** for short. They say what the new signs mean, and may be used
in proofs like axioms. The result is again a theory, called an ***extension*** of the first. The
definition is part of it: its signs belong to the language of the extension, and its stipulations
are among the formulas from which the theorems of the extension are proved.

## Object level and metatheory

The logics and type systems of later chapters are called ***object-level*** systems. We reason about
them in the ***metatheory***. Just as a language consists of signs and of rules that form formulas
from them, the metatheory consists of a theory and of rules that form further theories from it. Both
are fixed once and for all:

- the ***base theory*** $\mathbf M,$ which is a theory about strings of signs;
- the ***forms of definition***, by which $\mathbf M$ is extended. There are two: *inductive
  definitions* (§0.5.1) and *function definitions* (§0.5.2).

$\mathbf M$ and its extensions by such definitions are the ***meta-level theories***. To reason in
the metatheory is to prove theorems in one of them. The object-level systems of later chapters are
introduced by definitions of these two forms.

**First-order and intuitionistic.** The meta-level theories are both.

- ***First-order*** means that they can say "for every" and "there is" about strings of signs only,
  and not, for example, about collections of them or operations on them.
- ***Intuitionistic*** means that we do not assume, for every statement, that it is true or that it
  is not true.

**Where the description begins.** This chapter describes the metatheory from the outside. Any such
description has to start with notions that are taken as given, and not built from others. Even set
theory presupposes its own formulas, which are written signs, before it can speak of its objects. We
therefore put written signs first. *Sets* and *functions* (§0.9.1) are taken as given only in
Part II, where we say what formulas mean.

## Marks, symbols and strings

The signs of the languages of the meta-level theories are called ***marks***. The things that these
theories speak about are strings of other signs, called ***symbols***. So two kinds of strings must
be kept apart:

- strings of marks, such as the terms and formulas of $\mathbf M$ and its extensions;
- strings of symbols, which these terms denote, and about which these formulas say something.

For example, a formula that says that a string consists of one symbol is a string of marks. The
string that it speaks about is a string of symbols. From here on, a ***string*** by itself is a
string of symbols. Strings of other signs, such as the terms and formulas of $\mathbf M$ and its
extensions, are called strings of signs, or strings of marks.

## Object-level systems as strings

The meta-level theories treat the formulas, terms, types and proofs of an object-level system as
strings. Its proofs are called *derivations* (§0.3.3). So the language of an object-level system is
a language in the sense above, whose signs are symbols. An extension of $\mathbf M$ introduces the
system by definitions:

- An *inductive definition* (§0.5.1) says which strings are, for example, the formulas of a logic,
  and how they are built from symbols and from other such strings.
- *Function definitions* (§0.5.2) add operations on these strings, such as putting one string in
  place of another.

Theorems of the extension can then state facts about the object-level system, for example that a
certain formula can be derived in it.

**What object-level formulas mean.** This is a separate question. Part II says what the formulas of
$\mathbf M$ and its extensions mean, but for these theories, the formulas of an object-level system
are only strings. An extension of $\mathbf M$ can, however, define what it is for such a string to
be true. For example, it can have a sign for an operation on two strings, an object-level formula
and a *truth assignment*, that gives the *truth value* of the formula (§0.7.5). That the formula is
true is then a statement about strings, expressed by a formula of the extension.

## The two parts of this chapter

The notions that this chapter takes as given come in two layers, and the chapter has a part for
each.

- **[Part I](00-1-first-layer.md)** is about the ***first layer***. This layer consists of strings
  of written signs, of the *natural numbers* (§0.1), with which we count, and of instructions
  carried out step by step. It is enough to write the formulas of the meta-level theories, to check
  their proofs, and to introduce definitions. Part I describes the layer (§0.1), and then the
  metatheory: the languages of the meta-level theories (§0.2), their rules of logic (§0.3), the
  axioms (§0.4), and the forms of definition (§0.5). It then says how proofs are written in English
  (§0.6), proves the theorems on which the later chapters rely (§0.7), and discusses the strength of
  the meta-level theories (§0.8).
- **[Part II](00-2-second-layer.md)** is about the ***second layer***. This layer consists of *sets*
  and *functions* (§0.9.1). Which of them exist is said with the help of a small formal language of
  *conditions* (§0.9.2). The layer is used only to say what the formulas of the meta-level theories
  mean, and to prove facts about these theories. Part II describes the layer (§0.9), and defines an
  *interpretation* of a theory, which says what each mark denotes (§0.10.1). It then proves two
  facts about $\mathbf M$ and all its extensions (§0.11):
  - The axioms and stipulations determine what the marks denote, once the meaning of the most basic
    marks is fixed, and a symbol is chosen for each mark that a definition introduces as the name of
    a symbol.
  - The theories are *consistent*, which means that *absurdity* (§0.2.3), a statement that is never
    true, is not a theorem of any of them (§0.11).

[Appendix 0.A](00a-two-layers.md) explains why the description is built in this way.
