# Chapter 0. The metatheory

This chapter says how facts are proved in the later chapters, and exactly what may be used to prove
them. It also shows that no contradiction can be proved in this way.

## Lists

A ***list*** consists of finitely many things, its ***entries***, in a definite order. The same
thing may be an entry more than once. We do not define lists by simpler notions, but take them as
given: any explanation is itself made of words in a definite order, and so already uses a list.

## Theories

A ***theory*** consists of three things:

- Its ***language*** consists of written ***signs***, and of rules that say which strings of these
  signs are ***terms***, and which are ***formulas***. A ***string of signs*** is a list of signs,
  written one after the other. A term ***denotes*** one of the things that the theory speaks about,
  that is, it is a name for this thing. A formula says something about these things.
- Its ***axioms*** are formulas that may be used without being proved.
- Its ***rules of logic*** say how a formula is proved from other formulas.

A ***proof*** is a list of steps. Each step either follows from earlier steps by a rule of logic, or
needs no earlier step: for example, it may state an axiom. The last step states the formula that is
proved. A formula that has a proof is a ***theorem*** of the theory. For the theories of this
chapter, §0.3 says exactly what a proof is.

## Extending a theory

A ***definition*** adds signs to the language of a theory, and formulas called ***defining
stipulations***, or ***stipulations*** for short. They say what the new signs mean. Like axioms,
they may be used without being proved. The result is again a theory, called an ***extension*** of
the first.

In the theories of this chapter, some axioms are given by a form: every formula of this form is an
axiom. In an extension, formulas with new signs can have this form too. They are then also axioms of
the extension (§0.5.1).

The word "definition" is also used in its ordinary sense, for an explanation of a word or a notation
of this text. For example, Definition 0.1 explains two words. Such a definition adds no signs to a
theory.

## Object level and metatheory

Later chapters study two kinds of systems:

- A ***logic*** has formulas, and rules by which they are proved.
- A ***type system*** has terms, and expressions of another kind, called ***types***. Its rules say
  which terms have which types.

We call these systems ***object-level***, because they are what we study. A logic can look like a
theory as described above. The difference lies in its role: facts about a logic are not proved in
the logic itself, but in other theories, called the ***meta-level theories***. They are:

- the ***base theory*** $\mathbf M,$ which is a theory about strings of signs;
- the extensions of $\mathbf M$ by definitions. Only two kinds of definitions are allowed:
  *inductive definitions* (Definition 0.5) and *function definitions* (§0.5.3). The object-level
  systems of later chapters are introduced by such definitions.

The theory $\mathbf M$ and the two kinds of definitions by which it is extended are fixed once and
for all. Together, they are called the ***metatheory***. A fact about an object-level system is
proved in the metatheory if a formula that states it is a theorem of one of the meta-level theories.

**First-order and intuitionistic.** The meta-level theories have two further properties:

- They are ***first-order***: in their formulas, "*for every*" and "*there is*" refer to single
  strings of signs. A formula can say that something is true for every string of signs. But no
  formula says that something is true for every collection of strings of signs, or for every
  operation on them.
- They are ***intuitionistic***: the principle that every statement is true or not true is not one
  of their axioms or rules of logic. If a proof distinguishes the cases that a certain statement is
  true, and that it is not true, then it must first be proved that one of these cases holds.

**Where the description begins.** This chapter describes the metatheory from the outside. Any such
description has to start with notions that are taken as given, and not built from others. We could
start with collections of things. But a theory about them is itself given by formulas and rules.
These are written signs, and would have to be described before. So we start with written signs, and
with what is needed to describe how formulas and proofs are written. Only Part II, which says what
formulas mean, also takes *sets* (§0.9.1) as given.

## Marks, symbols and strings

The signs of the languages of the meta-level theories are called ***marks***. The things that these
theories speak about are strings of other signs, called ***symbols***. So two kinds of strings of
signs must be kept apart:

- strings of marks, such as the terms and formulas of $\mathbf M$ and its extensions;
- strings of symbols, which these terms denote, and about which these formulas say something.

From here on, the word ***string*** by itself always means a string of symbols. We say "string of
marks" for the other kind, and "string of signs" where the signs may be of any kind.

**Example.** The string of marks $\mathsf{Sym}(\mathsf v_0)$ consists of four marks: the mark
$\mathsf{Sym},$ an opening parenthesis, the mark $\mathsf v_0,$ and a closing parenthesis. It is a
formula of all meta-level theories, and says that a string, for which $\mathsf v_0$ stands, consists
of one symbol. This string is not written in the formula. It is what the formula speaks about.

## Object-level systems as strings

In the meta-level theories, the formulas or terms of an object-level system are strings, and so are
its proofs, which are called *derivations* (§0.3.3). An extension of $\mathbf M$ introduces the
system by definitions:

- An *inductive definition* (Definition 0.5) says which strings are, for example, the formulas of a
  logic, and how they are built from symbols and from other such strings.
- *Function definitions* (§0.5.3) say what results from an operation on strings. For example, the
  operation can replace a part of a formula by something else.

Theorems of the extension can then state facts about the object-level system, for example that a
certain formula can be proved in the system.

**What object-level formulas mean.** That a string is a formula of a logic does not say what the
string means, or whether it is true. If this matters, it is defined too. For example, §0.7.5 treats
a small logic whose formulas are built from simplest formulas. A *truth assignment* (Definition 0.9)
is a string that says for each of these whether it counts as true. The definition in §0.7.5.4 then
says for every formula of the logic, and for every such string, whether the formula is true. So this
is again a statement about strings, which a formula of the extension can express.

## The two parts of this chapter

What this chapter takes as given comes in two layers, and the chapter has a part for each.

**[Part I](00-1-first-layer.md)** describes the meta-level theories: how their formulas are written,
how their proofs are checked, and how definitions are added. For this, it takes only the ***first
layer*** as given. It consists of written signs, lists, the *natural numbers* (§0.1.1), and
instructions that are carried out step by step. Part I has eight sections:

- *What the first layer contains* (§0.1);
- *Language* (§0.2), on the languages of the meta-level theories;
- *Logic* (§0.3), on their rules of logic;
- *The axioms* (§0.4) of $\mathbf M$ and its extensions;
- *Definitions and extensions* (§0.5), on the two kinds of definitions;
- *Proofs in English* (§0.6), on how proofs in these theories are written from there on;
- *Consequences* (§0.7), with the theorems on which the later chapters rely;
- *What can be proved about natural numbers* (§0.8) in an extension of $\mathbf M.$

**[Part II](00-2-second-layer.md)** says what the formulas of the meta-level theories mean, and
proves facts about these theories. For this, it also takes the ***second layer*** as given, which
consists of *sets* (§0.9.1), and of *functions* (§0.2.1.2) that are treated as objects. The proofs
in later chapters do not use this layer. Part II has three sections:

- *What the second layer contains* (§0.9);
- *Interpretations* (§0.10). An *interpretation* (Definition 0.10) of a theory says what its marks
  denote, so that each formula becomes a statement about strings.
- *Soundness, interpretation and consistency* (§0.11). This section shows for $\mathbf M$ and each
  of its extensions:

  - If all axioms and stipulations become true statements in this way, then so do all theorems
    (§0.11.2).
  - The marks can be given a meaning for which all axioms and stipulations become true statements
    (§0.11.3).
  - *Absurdity* (§0.2.3.3), a statement that is never true, is not a theorem (§0.11.4).

[Appendix 0.A](00a-two-layers.md) explains why the description is built in this way.
