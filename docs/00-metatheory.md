# Chapter 0. The metatheory

This chapter says how facts are proved in the later chapters, and exactly what may be used to prove
them.

## Lists

A ***list*** consists of finitely many things, its ***entries***, in a definite order. The same
thing may be an entry more than once. We do not define lists by simpler notions, but take them as
given, because everything that follows is built on them.

## Theories

A ***theory*** consists of three things:

- Its ***language*** consists of written ***signs***, and of rules by which signs form ***terms***
  and ***formulas***. A list of signs is called a ***string of signs***. Its signs are written one
  after the other. Terms and formulas are strings of signs. Terms ***denote*** the things that the
  theory speaks about, and formulas are its statements.
- Some of its formulas may be used without being proved, such as its ***axioms***.
- Its ***rules of logic*** say how formulas are proved from other formulas.

A ***proof*** of a formula leads to it from formulas that may be used without being proved, in steps
that follow the rules of logic. The formulas that have a proof are the ***theorems*** of the theory.
So the language decides which strings of signs are formulas, and the other two decide which formulas
are theorems.

This use of the word "language" is close to that of formal language theory, where a language is
given by an alphabet and by certain strings of its signs. Here, the alphabet is the signs, and the
strings of signs are the terms and formulas.

## Extending a theory

A ***definition*** adds signs to the language of a theory, and formulas called ***defining
stipulations***, or ***stipulations*** for short. They say what the new signs mean. Like axioms,
they may be used without being proved. The result is again a theory, called an ***extension*** of
the first. It can also have further axioms, about formulas that contain the new signs (§0.5.1).

The word "definition" is also used in its ordinary sense, for an explanation of a word or a
notation, as in Definition 0.1. Such a definition adds nothing to a theory.

## Object level and metatheory

Later chapters study two kinds of systems. A ***logic*** has formulas, and rules by which they are
proved. A ***type system*** has terms and ***types***, and rules that say which types a term has. We
call these systems ***object-level***, and reason about them in the ***metatheory***. Just as a
language consists of signs and of rules that form formulas from them, the metatheory consists of a
theory and of rules that form further theories from it. Both are fixed once and for all:

- the ***base theory*** $\mathbf M,$ which is a theory about strings of signs;
- the ***forms of definition***, by which $\mathbf M$ is extended. There are two: *inductive
  definitions* (Definition 0.5) and *function definitions* (§0.5.3).

$\mathbf M$ and its extensions by such definitions are the ***meta-level theories***. To reason in
the metatheory is to prove theorems in one of them. The object-level systems of later chapters are
introduced by definitions of these two forms.

**First-order and intuitionistic.** The meta-level theories are both.

- ***First-order*** means that they can say "*for every*" and "*there is*" only about the things
  that they speak about, here strings of signs, and not, for example, about collections of them or
  operations on them.
- ***Intuitionistic*** means that we do not assume, for every statement, that it is true or that it
  is not true.

**Where the description begins.** This chapter describes the metatheory from the outside. Any such
description has to start with notions that are taken as given, and not built from others. Even set
theory presupposes its own formulas, which are written signs, before it can speak of its objects. We
therefore put written signs first. *Sets* (§0.9.1), and *functions* (§0.2.1.2) as objects, are taken
as given only in Part II, where we say what formulas mean.

## Marks, symbols and strings

The signs of the languages of the meta-level theories are called ***marks***. The things that these
theories speak about are strings of other signs, called ***symbols***. So two kinds of strings of
signs must be kept apart:

- strings of marks, such as the terms and formulas of $\mathbf M$ and its extensions;
- strings of symbols, which these terms denote, and about which these formulas say something.

From here on, a ***string*** by itself is a string of symbols. Strings of other signs, such as the
terms and formulas of $\mathbf M$ and its extensions, are called strings of signs, or strings of
marks.

**Example.** A formula that says that a string consists of one symbol is a string of marks. The
string that it speaks about is a string of symbols.

## Object-level systems as strings

The meta-level theories treat the formulas and proofs of an object-level system, and everything else
that belongs to it, as strings. Its proofs are called *derivations* (§0.3.3). An extension of
$\mathbf M$ introduces the system by definitions:

- An *inductive definition* (Definition 0.5) says which strings are, for example, the formulas of a
  logic, and how they are built from symbols and from other such strings.
- *Function definitions* (§0.5.3) add operations on these strings, such as putting one string in
  place of another.

Theorems of the extension can then state facts about the object-level system, for example that a
certain formula can be proved in the system.

**What object-level formulas mean.** This is a separate question. Part II says what the formulas of
$\mathbf M$ and its extensions mean, but for these theories, the formulas of an object-level system
are only strings. An extension of $\mathbf M$ can, however, define what it is for such a string to
be true. For example, it can have a sign for an operation on two strings, an object-level formula
and a *truth assignment* (Definition 0.9), that gives the *truth value* of the formula (§0.7.5.1).
That the formula is true is then a statement about strings, expressed by a formula of the extension.

## The two parts of this chapter

The notions that this chapter takes as given come in two layers, and the chapter has a part for
each.

**[Part I](00-1-first-layer.md)** is about the ***first layer***. This layer consists of what §0.1
takes as given: lists, in particular strings of written signs, the *natural numbers* (§0.1.1), with
which we count, and instructions carried out step by step. It is enough to write the formulas of the
meta-level theories, to check their proofs, and to introduce definitions. Part I has eight sections:

- *What the first layer presupposes* (§0.1);
- *Language* (§0.2), on the languages of the meta-level theories;
- *Logic* (§0.3), on their rules of logic;
- *The axioms* (§0.4);
- *Definitions and extensions* (§0.5), on the forms of definition;
- *Proofs in English* (§0.6), on how proofs are written in this and all later chapters;
- *Consequences* (§0.7), with the theorems on which the later chapters rely;
- *What can be proved about natural numbers* (§0.8).

**[Part II](00-2-second-layer.md)** is about the ***second layer***. This layer consists of *sets*
(§0.9.1), and of *functions* (§0.2.1.2) as objects. It is used only to say what the formulas of the
meta-level theories mean, and to prove facts about these theories. Part II has three sections:

- *What the second layer presupposes* (§0.9). A small formal language of *conditions* (§0.9.2) is
  used to say what this layer contains.
- *Interpretations* (§0.10). An *interpretation* (Definition 0.10) of a theory says what the marks
  of its *vocabulary* (§0.2.1.1) denote.
- *Soundness, interpretation and consistency* (§0.11). This section proves two facts about
  $\mathbf M$ and all its extensions:
  - The axioms and stipulations determine what these marks denote, once the meaning of three of them
    is fixed, and a symbol is chosen for each *constant* (§0.2.1.1) that a definition introduces, a
    different one for each.
  - The theories are *consistent* (§0.11.4), which means that *absurdity* (§0.2.3.3), a statement
    that is never true, is not a theorem of any of them.

[Appendix 0.A](00a-two-layers.md) explains why the description is built in this way.
