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
proofs of an object-level system as strings. Its proofs are called *derivations* (§0.3). So the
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
the extension. §0.5.2 carries this out for a small logic ("Example: truth of object-level
formulas").

The notions that this chapter takes as given come in two layers, and the chapter has a part for
each.

- **Part I: the first layer.** It consists of written signs, strings of signs, the natural numbers,
  with which we count, and instructions carried out step by step. It is enough to write the formulas
  of the meta-level theories, to check their proofs, and to introduce definitions. Part I describes
  the layer (§0.1), and then the metatheory: the languages of the meta-level theories (§0.2), their
  rules of logic (§0.3), the axioms (§0.4), and the forms of definition (§0.5). It then says how
  proofs are written in English (§0.6), proves the theorems on which the later chapters rely (§0.7),
  and discusses the strength of the meta-level theories (§0.8).
- **Part II: the second layer.** It consists of sets and functions. Which of them exist is said with
  the help of a small formal language of conditions. The layer is used only to say what the formulas
  of the meta-level theories mean, and to prove facts about these theories. Part II describes the
  layer (§0.9), and defines an *interpretation* of a theory, which says what each mark denotes
  (§0.10). It then proves two facts about $\mathbf M$ and all its extensions (§0.11). First, the
  axioms and defining stipulations determine what the marks denote, once the meaning of the most
  basic marks is fixed, and a symbol is chosen for each mark that a definition introduces as the
  name of a symbol. Second, the theories are *consistent*: absurdity is not a theorem of any of
  them.

[Appendix 0.A](00a-two-layers.md) explains why the description is built in this way.

## Part I. The first layer: signs and strings of signs

## 0.1 What the first layer presupposes

**Signs and strings of signs.** We can recognize written signs and tell any two of them
apart. We can write finite sequences of signs, called ***strings of signs***, put two of them
together, and compare two of them sign by sign. One of them is the empty string of signs, which has
no signs. The ***concatenation*** of two strings of signs is the first followed by the second.

**Natural numbers.** We can count: the ***natural numbers*** $0, 1, 2, \dots$ are given, and each
number $k$ is followed by the next, $k + 1.$ The ***length*** of a string of signs is the number of
its signs: the empty string of signs has length 0, and a string of signs with one sign more than
one of length $k$ has length $k + 1.$

**Instructions.** We can carry out an instruction step by step, a given number of times. We use this
in two ways.

- ***Recursion*** defines a notation that depends on a number $k.$ We say what it stands for in a
  first case, and how to get what it stands for with $k + 1$ from what it stands for with $k.$ For
  example, the notation $x_1 \cdots x_k$ for a concatenation (§0.2.5) stands for $x_1$ if $k$ is 1,
  and $x_1 \cdots x_{k+1}$ stands for $(x_1 \cdots x_k)\ x_{k+1}.$ For $k$ equal to 3, we get first
  $x_1,$ then $x_1\ x_2,$ and then $(x_1\ x_2)\ x_3.$ In the same way, for any given $k,$ the
  notation stands for one definite string of signs.
- ***Induction*** proves a statement about every number $k.$ We prove it for a first case, and we
  prove that if it is true for $k,$ then it is true for $k + 1.$ If the first case is 1, then for
  $k$ equal to 3, we get the statement for 1, then for 2, and then for 3. In the same way, we get
  it for any given $k.$ An example is the statement about regrouping in §0.6.1.

**Symbols.** However many symbols have been used, there is always another one. So a definition can
always introduce new symbols (§0.5.1). We do not distinguish a symbol from the string that consists
of this symbol alone.

**Schematic letters.** To speak about marks, terms, formulas, strings and numbers in general, we use
letters such as $x,$ $t,$ $\varphi$ and $k,$ called ***schematic letters***. They belong to this
description, and do not occur in the formulas of the meta-level theories. §0.2.2 lists what each
letter ranges over.

**Outside and inside.** Two kinds of reasoning must be kept apart: ours about the meta-level
theories, and that of the proofs in these theories.

- *Outside*, when we describe the meta-level theories, we use the numbers, strings of signs and
  induction of this section, and in Part II also sets and functions. With them, we speak of the
  length of a formula, the steps of a proof, or what a formula means.
- *Inside*, a proof in a meta-level theory uses only the axioms, the defining stipulations and the
  rules of logic of that theory (§0.3). It uses none of the things just named.

Some of the things outside have counterparts inside. The counterpart of induction on numbers is
string induction, an axiom schema of every meta-level theory, with which statements about all
strings are proved (§0.4). The counterparts of the numbers are the strings that represent them, in
the extensions with the class mark $\mathsf N$ (§0.5.1).

## 0.2 Language

This section describes the languages of $\mathbf M$ and its extensions. The first layer has no sets,
so the formulas of a language are not given as a set. They are given by the rules of §0.2.3, which
let us check, for any given string of marks, whether it is a formula. An extension (§0.5) can have
more marks than $\mathbf M,$ but its terms and formulas are formed, read and interpreted in the same
way. So everything in this section and in §0.3 applies to $\mathbf M$ and to all its extensions.

### 0.2.1 Marks

Marks are used to form ***terms***, which denote strings, and ***formulas***, which say something
about strings. §0.2.3 gives the exact rules. There are seven kinds of marks. Those of the second,
third and fourth kind form the ***vocabulary***. The table shows the vocabulary of $\mathbf M,$
which is called the ***basic vocabulary***. An extension of $\mathbf M$ can have further marks of
these three kinds, for example those for the natural numbers.

| Kind | Used to | Marks |
|---|---|---|
| ***Variables*** | stand for an arbitrary string | $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ |
| ***Constants*** | denote one particular string | $\epsilon$ |
| ***Function marks*** | form a term from one or more terms | $\ast, \mathsf{cond}$ |
| ***Class marks*** | form a formula from one term | $\mathsf{Sym}$ |
| ***Equality*** | form a formula from two terms | $\equiv$ |
| ***Logical marks*** | form formulas from formulas | $\sharp, \curlywedge, \curlyvee, \Rightarrow, \bigwedge, \bigvee$ |
| ***Punctuation*** | show how terms and formulas are built | parentheses and the comma |

The marks $\bigwedge$ and $\bigvee$ are called ***quantifiers***. They form a formula from a
variable and a formula. The mark $\sharp$ is a formula by itself.

Each function mark has an ***arity***, the number of terms that it takes.

**Meanings.** Each mark of the vocabulary has a meaning. For the marks of the basic vocabulary, it
is stated in English in the table below. For the marks that a definition adds, the defining
stipulations state it (§0.5). A constant denotes a string. A function mark denotes a ***function***
on strings: a description that says, for given strings, which string results. A class mark denotes a
***class*** of strings: a property of strings. A string ***belongs*** to the class if it has the
property. For example, to say that a string belongs to the class that $\mathsf{Sym}$ denotes is to
say that it consists of one symbol. In Part I, a class or a function is no more than such a
description. Only Part II treats classes and functions as objects (§0.9), in order to prove facts
about a meta-level theory as a whole, such as its consistency.

The basic vocabulary has this meaning:

| Mark | Arity | Meaning |
|---|---|---|
| $\epsilon$ | | the empty string |
| $\ast$ | 2 | the concatenation of two strings |
| $\mathsf{cond}$ | 4 | its third argument if the first two are the same string, and otherwise its fourth |
| $\mathsf{Sym}$ | | the class of strings that consist of one symbol |

### 0.2.2 Schematic letters

| Schematic letters | Range over |
|---|---|
| $x, y, z, u, v, w, m, n$ | variables |
| $c, d$ | constants |
| $f, g$ | function marks |
| $P, Q, R$ | class marks |
| $D$ | definitions (§0.5) |
| $s, t, e$ | terms (§0.2.3) |
| $\varphi, \psi, \chi, \theta, \delta$ | formulas (§0.2.3) |
| $\Gamma, \Delta$ | finite lists of formulas |
| $a, b$ | strings |
| $h, i, j, k, l, p, q, r$ | numbers used for counting and indexing |

For example, $(\varphi \Rightarrow \psi)$ is not itself a formula of $\mathbf M$ or of one of its
extensions. It describes the form of many formulas, one for each choice of $\varphi$ and $\psi.$ The
same holds for the letters that range over variables: $x \equiv y$ is not a formula of these
theories either. It describes one formula for each choice of two variables, such as
$\mathsf v_0 \equiv \mathsf v_1.$ By the convention below, $x$ and $y$ are different variables.

A schematic letter with an index or a prime, such as $t_1,$ $\varphi_i$ or $u',$ ranges over the
same things as the letter itself.

**Same or different.** Letters for variables that differ in the letter, the index or the prime stand
for different variables: $x,$ $y,$ $x_1$ and $x_2$ are four variables. There is one exception: a
letter that is defined as a particular variable, such as $z$ in §0.2.4. Whether it differs from
another variable must then be shown, as in the proof of Lemma 0.10. Other schematic letters may
stand for the same thing. For example, $s$ and $t$ may be the same term, and $Q_1$ and $Q_2$ the
same class mark. Where they must differ, this is said, as for $c$ and $d$ in Theorem 0.5.

**Telling letters from marks.** All marks are written upright, such as $\mathsf{Sym}$ and
$\mathsf{cond},$ or are special signs, such as $\ast.$ The notations $\varphi[t/x]$ (§0.2.4) and
$\Gamma \vdash \varphi$ (§0.3) also belong to this description, and not to the languages of the
meta-level theories.

**Lists.** The letters that range over numbers give the lengths of lists, and positions in them. A
notation with dots stands for one definite string of signs once these numbers are chosen. It is
defined by recursion on $k$ (§0.1):

| Notation | First case | For $k + 1$ |
|---|---|---|
| $t_1, \dots, t_k$ | $k$ is 0: nothing | $t_1, \dots, t_k,$ followed by a comma and $t_{k+1}$ (no comma if $k$ is 0) |
| $\bigwedge x_1 \cdots \bigwedge x_k\ \varphi$ (§0.2.3) | $k$ is 0: $\varphi$ | $\bigwedge x_1 \cdots \bigwedge x_k\ (\bigwedge x_{k+1}\ \varphi)$ |
| $x_1 \cdots x_k$ (§0.2.5) | $k$ is 1: $x_1$ | $(x_1 \cdots x_k)\ x_{k+1}$ |
| $\varphi_1 \curlywedge \dots \curlywedge \varphi_k$ (§0.2.3) | $k$ is 1: $\varphi_1$ | $(\varphi_1 \curlywedge \dots \curlywedge \varphi_k) \curlywedge \varphi_{k+1}$ |

For example, for $k$ equal to 2, they are $t_1, t_2$ and $\bigwedge x_1 \bigwedge x_2\ \varphi$ and
$x_1\ x_2$ and $\varphi_1 \curlywedge \varphi_2.$ What the last two notations mean when $k$ is 0 is
said where they are used.

- The same notations are used with other letters, and for lists that begin at another position, such
  as $x_j \cdots x_k.$
- A list may be put together from several parts. For example, $c\ x_1 \cdots x_k$ is the
  concatenation of the list $c, x_1, \dots, x_k,$ and
  $\varphi_1 \curlywedge \dots \curlywedge \varphi_k \curlywedge \psi$ is the conjunction of the
  list $\varphi_1, \dots, \varphi_k, \psi.$
- A list may be given by a description, such as "one part for each constructor" in §0.5.1. Its
  length is then the number of things described.

A formula of a meta-level theory contains a definite list, and never a letter such as $k.$

### 0.2.3 Terms and formulas

Terms and formulas are formed by the following rules. The sign $::=$ is read "has one of
the forms", and $\mid$ separates the forms. Each schematic letter may be replaced by anything
that it ranges over. The terms and formulas used must already be formed.

$$t ::= x \mid c \mid f(t_1, \dots, t_k) \qquad (f \text{ of arity } k)$$

$$\varphi ::= s \equiv t \mid P(t) \mid \sharp \mid (\varphi \curlywedge \psi) \mid (\varphi \curlyvee \psi) \mid (\varphi \Rightarrow \psi) \mid \bigwedge x\ \varphi \mid \bigvee x\ \varphi$$

For example, $\mathsf{Sym}(\mathsf v_0)$ is a formula by the second form, and so
$\bigwedge \mathsf v_0\ \mathsf{Sym}(\mathsf v_0)$ is a formula by the form before the last. The
parts from which a term or formula is formed are shorter than the whole. So for any given string of
marks, we can find out whether it is a term or a formula, by trying the forms on it and then on its
parts. Because of the parentheses and commas, at most one form fits, with only one choice of parts.
So a definition can go by the form of a term or formula, as that of substitution does (§0.2.4).

Formulas are read as follows:

| Formula | Read as |
|---|---|
| $s \equiv t$ | $s$ and $t$ are the same string |
| $P(t)$ | $t$ belongs to the class that $P$ denotes |
| $\sharp$ | absurdity |
| $(\varphi \curlywedge \psi)$ | $\varphi$ and $\psi$ |
| $(\varphi \curlyvee \psi)$ | $\varphi$ or $\psi$ |
| $(\varphi \Rightarrow \psi)$ | if $\varphi,$ then $\psi$ |
| $\bigwedge x\ \varphi$ | for every string $x,$ $\varphi$ |
| $\bigvee x\ \varphi$ | there is a string $x$ such that $\varphi$ |

For example, $\mathsf{Sym}(t)$ says that $t$ is a symbol. With these readings and the meanings of
the marks (§0.2.1), each formula says something about strings. The meanings help to read formulas,
but a proof in a meta-level theory never uses them: it uses only axioms, defining stipulations and
rules of logic (§0.3). Part II makes the meanings precise, and proves facts about them.

The logical marks must not be confused with the signs $\bot, \wedge, \vee, \to, \forall, \exists,$
which later chapters use in the formulas of object-level systems.

### 0.2.4 Free variables and substitution

In $\bigwedge x\ \varphi$ and $\bigvee x\ \varphi,$ the quantifier ***binds*** $x$: every
occurrence of $x$ in these formulas is ***bound***. An occurrence of a variable that is not
bound by any quantifier is ***free***. A variable is ***free in*** a formula if it has a free
occurrence there, and it is free in $\Gamma$ if it is free in some formula of $\Gamma.$
Every variable in a term is free in that term.

***Substitution*** replaces the free occurrences of a variable by a term. For a term $s,$
$s[t/x]$ is $s$ with $t$ in place of every occurrence of $x.$ For a formula $\varphi,$ there are
two cases. If $x$ is not free in $\varphi,$ then $\varphi[t/x]$ is $\varphi.$ If $x$ is free in
$\varphi,$ then $\varphi[t/x]$ is defined by the form of $\varphi$:

- If $\varphi$ begins with no quantifier, the substitution is carried out in each of its parts.
- If $\varphi$ is $\bigwedge y\ \psi$ and $y$ is not free in $t,$ then $\varphi[t/x]$ is
  $\bigwedge y\ \psi[t/x].$
- If $\varphi$ is $\bigwedge y\ \psi$ and $y$ is free in $t,$ then $\varphi[t/x]$ is
  $\bigwedge z\ \psi[z/y][t/x],$ where $z$ is the first of the variables
  $\mathsf v_0, \mathsf v_1, \dots$ that occurs neither in $\psi$ nor in $t.$ This keeps the
  variable $y$ of $t$ from being bound.
- The same holds for $\bigvee.$

The notation $[t/x]$ applies only to what stands directly before it, so
$\bigwedge y\ \psi[t/x]$ is $\bigwedge y\ (\psi[t/x]).$

### 0.2.5 Abbreviations

| Abbreviation | Stands for |
|---|---|
| $(s\ t)$ | $\ast(s, t)$ |
| $(s + t)$ | $+(s, t),$ once $+$ is defined (§0.5.2) |
| $\sim\negthinspace\varphi$ | $(\varphi \Rightarrow \sharp)$ |
| $s \not\equiv t$ | $\sim\negthinspace(s \equiv t)$ |
| $(\varphi \Leftrightarrow \psi)$ | $((\varphi \Rightarrow \psi) \curlywedge (\psi \Rightarrow \varphi))$ |
| $\bigwedge x : P\ \ \varphi$ | $\bigwedge x\ (P(x) \Rightarrow \varphi)$ |
| $\bigvee x : P\ \ \varphi$ | $\bigvee x\ (P(x) \curlywedge \varphi)$ |

**Omitting parentheses.** The outermost parentheses of a term or formula are omitted. Inner
parentheses are omitted if the strength of the signs shows where they belong. From the strongest to
the weakest, the signs are:

- in terms: $s\ t,$ then $s + t;$
- in formulas: $\equiv$ and $\not\equiv,$ then quantifiers and $\sim,$ then $\curlywedge,$ then
  $\curlyvee,$ then $\Rightarrow$ and $\Leftrightarrow.$

A part that stands between two signs belongs to the stronger one. So the parentheses are restored
around the stronger sign first. In particular, a quantifier or $\sim$ applies only to the shortest
formula that follows it. For example:

| Written | Stands for | Not for |
|---|---|---|
| $s\ t + e$ | $((s\ t) + e)$ | $(s\ (t + e))$ |
| $\varphi \curlywedge \psi \Rightarrow \chi$ | $((\varphi \curlywedge \psi) \Rightarrow \chi)$ | $(\varphi \curlywedge (\psi \Rightarrow \chi))$ |
| $\bigwedge x\ \varphi \curlywedge \psi$ | $((\bigwedge x\ \varphi) \curlywedge \psi)$ | $\bigwedge x\ (\varphi \curlywedge \psi)$ |
| $\sim\negthinspace\varphi \curlyvee \psi$ | $((\sim\negthinspace\varphi) \curlyvee \psi)$ | $\sim\negthinspace(\varphi \curlyvee \psi)$ |

In the last two rows, the parentheses around $\bigwedge x\ \varphi$ and $\sim\negthinspace\varphi$
only show the grouping.

$\varphi \curlywedge \psi \curlywedge \chi$ stands for
$(\varphi \curlywedge \psi) \curlywedge \chi,$ and likewise for $\curlyvee.$ In the same way,
$t_1\ t_2\ t_3$ stands for $(t_1\ t_2)\ t_3,$ and $t_1 + t_2 + t_3$ for $(t_1 + t_2) + t_3.$

## 0.3 Logic

$\Gamma \vdash \varphi$ says that $\varphi$ is provable from the assumptions $\Gamma.$
The list $\Gamma$ may be empty. $\Gamma, \varphi$ is the list $\Gamma$ with $\varphi$ added
at the end, and $\vdash \varphi$ means that $\varphi$ is provable from the empty list.

The table defines exactly when $\Gamma \vdash \varphi$ holds. Each row is a rule: if the premises
hold, then so does the conclusion. $\Gamma \vdash \varphi$ holds if it can be obtained by applying
these rules finitely often. A ***proof*** is such a sequence of applications, in which each one uses
only premises that have been obtained before. For a logical mark, an ***introduction*** rule says
how to prove a formula formed with it, and an ***elimination*** rule says how to use one.

For example, the rule $\Rightarrow$ introduction says: if $\psi$ is provable from the
assumptions $\Gamma$ together with $\varphi,$ then $\varphi \Rightarrow \psi$ is provable
from $\Gamma$ alone.

| Rule | Premises | Conclusion |
|---|---|---|
| Assumption | $\varphi$ is in $\Gamma$ | $\Gamma \vdash \varphi$ |
| Weakening | $\Gamma \vdash \varphi,$ and every formula of $\Gamma$ is in $\Delta$ | $\Delta \vdash \varphi$ |
| Axiom | $\varphi$ is an axiom (§0.4) | $\Gamma \vdash \varphi$ |
| Stipulation | $\varphi$ is a defining stipulation (§0.5) | $\Gamma \vdash \varphi$ |
| $\sharp$ elimination | $\Gamma \vdash \sharp$ | $\Gamma \vdash \varphi$ |
| $\curlywedge$ introduction | $\Gamma \vdash \varphi$ and $\Gamma \vdash \psi$ | $\Gamma \vdash \varphi \curlywedge \psi$ |
| $\curlywedge$ elimination | $\Gamma \vdash \varphi \curlywedge \psi$ | $\Gamma \vdash \varphi;$ also $\Gamma \vdash \psi$ |
| $\curlyvee$ introduction | $\Gamma \vdash \varphi,$ or $\Gamma \vdash \psi$ | $\Gamma \vdash \varphi \curlyvee \psi$ |
| $\curlyvee$ elimination | $\Gamma \vdash \varphi \curlyvee \psi$ and $\Gamma, \varphi \vdash \chi$ and $\Gamma, \psi \vdash \chi$ | $\Gamma \vdash \chi$ |
| $\Rightarrow$ introduction | $\Gamma, \varphi \vdash \psi$ | $\Gamma \vdash \varphi \Rightarrow \psi$ |
| $\Rightarrow$ elimination | $\Gamma \vdash \varphi \Rightarrow \psi$ and $\Gamma \vdash \varphi$ | $\Gamma \vdash \psi$ |
| $\bigwedge$ introduction | $\Gamma \vdash \varphi,$ with $x$ not free in $\Gamma$ | $\Gamma \vdash \bigwedge x\ \varphi$ |
| $\bigwedge$ elimination | $\Gamma \vdash \bigwedge x\ \varphi$ | $\Gamma \vdash \varphi[t/x]$ |
| $\bigvee$ introduction | $\Gamma \vdash \varphi[t/x]$ | $\Gamma \vdash \bigvee x\ \varphi$ |
| $\bigvee$ elimination | $\Gamma \vdash \bigvee x\ \varphi$ and $\Gamma, \varphi \vdash \chi,$ with $x$ not free in $\Gamma, \chi$ | $\Gamma \vdash \chi$ |
| Reflexivity | none | $\Gamma \vdash t \equiv t$ |
| Substitutivity | $\Gamma \vdash s \equiv t$ and $\Gamma \vdash \varphi[s/x]$ | $\Gamma \vdash \varphi[t/x]$ |

Weakening says that further assumptions do no harm. In particular, what is provable from the empty
list may be used under any assumptions.

Whether a step of a proof follows a rule can be seen from how its formulas are written. For example,
$\Rightarrow$ elimination leads from $\varphi \Rightarrow \psi$ and $\varphi$ to $\psi,$ whatever
$\varphi$ and $\psi$ say, and whether they are true or not. So proofs can be checked without knowing
what the formulas mean, and the first layer is enough for this.

In natural deduction, the usual name for systems of rules like these, Substitutivity is often called
the elimination rule for equality, and Reflexivity its introduction rule.

What is provable depends on the theory. In $\mathbf M,$ there are no defining stipulations. In an
extension of $\mathbf M,$ there are those of its definitions. A ***theorem*** of $\mathbf M,$ or of
an extension, is a formula $\varphi$ with $\vdash \varphi$ in that theory.

**Three kinds of proof.** The word "proof" can refer to three things, which must be kept apart:

- **Proofs in an object-level logic.** Later chapters call them *derivations*. They are strings, and
  so they are among the things that the meta-level theories speak about.
- **Proofs in** $\mathbf M$ **or in an extension.** They use its axioms, its defining stipulations
  and the rules of logic, and nothing else. The proofs of Theorems 0.1 to 0.8 in §0.7, and those in
  later chapters, are of this kind. They are written in English (§0.6). The proof of a schema is a
  pattern for such proofs, one for each choice of what its letters stand for (§0.6.2).
- **Proofs that belong to the description.** They show something about the meta-level theories
  themselves, or about the notions with which we describe them. Some need only the first layer, such
  as the proof of Lemma 0.9, and the proof about regrouping in §0.6.1. The proofs in §0.9 and §0.11
  use the second layer, for example to show that the meta-level theories are consistent.

## 0.4 The axioms

When a formula with free variables is given as an axiom, the axiom is the formula with
$\bigwedge x$ in front for each free variable $x,$ in any order. The same holds for the defining
stipulations in §0.5 and the theorems in §0.7.

Each row below is an ***axiom schema***: it gives one axiom for each choice of variables for its
letters (§0.2.2). SI also contains the letter $\varphi$: it gives one axiom for each choice of
variables and each formula $\varphi$ in which $z$ is not free. In an extension of $\mathbf M,$
$\varphi$ ranges over the formulas of the extension. Those defining stipulations of §0.5 that
contain schematic letters are schemas in the same way. S1 is short for S1a and S1b together.

**Fundamental axioms.** They state the basic facts about strings, from which other facts about
strings are proved (§0.7.1).

| Label | Axiom |
|---|---|
| S1a | $(x\ y)\ z \equiv x\ (y\ z)$ |
| S1b | $\epsilon\ x \equiv x$ |
| S2 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$ |
| S3 | $\mathsf{Sym}(x) \Rightarrow x\ u \not\equiv \epsilon$ |
| S4 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \Rightarrow x \equiv y \curlyvee x \not\equiv y$ |
| SI (***string induction***) | $\varphi[\epsilon/x] \curlywedge \bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]) \Rightarrow \bigwedge x\ \varphi$ |

In words:

- S1a: the grouping of concatenations does not matter. S1b: the empty string in front of a string
  changes nothing.
- S2: if two strings that begin with a symbol are the same, then they begin with the same symbol,
  and what follows it is the same too.
- S3: a string that begins with a symbol is not empty.
- S4: two symbols are the same or not. The rules of logic do not give this, because they are
  intuitionistic.
- SI: if $\varphi$ is true for the empty string, and remains true whenever a symbol $z$ is put in
  front of a string $x,$ then $\varphi$ is true for every string.

**The axioms for** $\mathsf{cond}.$ They say what this mark means. Unlike the marks that are added
by definitions (§0.5), $\mathsf{cond}$ belongs to $\mathbf M$ itself.

| Label | Axiom |
|---|---|
| Ca | $x \equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv u$ |
| Cb | $x \not\equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv v$ |

## 0.5 Definitions and extensions

$\mathbf M$ itself never changes. Further marks are introduced by ***definitions***. A definition
consists of new marks, and of ***defining stipulations***, or ***stipulations*** for short. These
are formulas that say what the new marks mean. There are two kinds of definitions:

| Definition | New marks | Defining stipulations |
|---|---|---|
| ***Inductive definition*** (§0.5.1) | class marks and constants | say that the new constants denote new symbols, and how the strings in the classes that the new class marks denote are built |
| ***Function definition*** (§0.5.2) | function marks | say what the values of the functions that the new function marks denote are |

Their exact forms are given in §0.5.1 and §0.5.2. The stipulations of each definition are set out in
a table, and each has a label, by which proofs refer to it.

**Extensions.** An ***extension*** of $\mathbf M$ is $\mathbf M$ together with a finite list of
definitions $D_1, \dots, D_k.$ We write $\mathbf M(D_1, \dots, D_k)$ for it. Its vocabulary
consists of the basic vocabulary and the new marks of all these definitions. Each $D_i$ may use
the marks of $\mathbf M(D_1, \dots, D_{i-1}),$ which are called the ***earlier*** marks. Its new
marks must be different from these. So the extension is built step by step: $\mathbf M(D_1)$ extends
$\mathbf M,$ $\mathbf M(D_1, D_2)$ extends $\mathbf M(D_1),$ and so on. We allow $k$ to be 0, so
$\mathbf M$ counts as an extension of itself.

For example, $\mathbf M(D_{\mathsf N}, D_+)$ is the extension by the definition $D_{\mathsf N}$ of
the natural numbers (§0.5.1) and the definition $D_+$ of addition (§0.5.2). Addition uses the marks
for the natural numbers, so its definition comes later in the list.

An extension is a fixed theory, like $\mathbf M.$ A further definition does not change it, but gives
another extension. Every theorem of $\mathbf M(D_1, \dots, D_k)$ is also a theorem of
$\mathbf M(D_1, \dots, D_k, D_{k+1})$ (Lemma 0.9). So later chapters can use the results of earlier
ones.

**Axioms and stipulations.** An extension has the axioms of $\mathbf M$ and, in addition, the
cases of SI for formulas that contain new marks. In proofs, axioms and defining stipulations are
used in the same way. But they are different in kind:

- The axioms state the basic facts about strings, and say what $\mathsf{cond}$ means. We assume
  them.
- The defining stipulations say what the new marks mean. They are not assumptions about strings: we
  give the new marks a meaning for which the stipulations are true. Not every formula can be made
  true in this way. For example, no meaning of a class mark $P$ makes
  $P(\epsilon) \curlywedge \sim\negthinspace P(\epsilon)$ true. But for definitions of the forms in
  §0.5.1 and §0.5.2, there is always such a meaning. This is part of Theorem 0.12.

**Object-level systems.** Later chapters introduce each object-level system by definitions: of its
formulas, its rules and its derivations. If the system has axioms of its own, these are strings, and
part of what is defined. They are neither axioms nor defining stipulations of the extension.
Introducing a system adds only definitions. What an extension proves about the system follows from
these definitions and from the axioms, and not from assumptions about the system.

### 0.5.1 Inductive definitions

An inductive definition has one or more new class marks. For each new class mark $P,$ it has
defining stipulations that say how the strings in the class that $P$ denotes are built.

**The natural numbers.** The first definition is inductive. It has the new class mark $\mathsf N,$
and the new constants $\mathsf 0$ and $\mathsf S.$ The strings in the class that $\mathsf N$ denotes
are the natural numbers of the meta-level theories that have this mark. They are strings, and differ
from the natural numbers of §0.1, which belong to the description ("Outside and inside" in §0.1).
Where no confusion is possible, we call them simply natural numbers.

**Definition** $D_{\mathsf N}$ (natural numbers), added to $\mathbf M$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constant | $\mathsf{Sym}(\mathsf 0),$ $\mathsf{Sym}(\mathsf S)$ | $\mathsf 0$ and $\mathsf S$ denote symbols. |
| Difference | $\mathsf 0 \not\equiv \mathsf S$ | These symbols are different. |
| Formation for $\mathsf 0$ | $\mathsf N(\mathsf 0)$ | $\mathsf 0$ is a natural number. |
| Formation for $\mathsf S$ | $\mathsf N(x) \Rightarrow \mathsf N(\mathsf S\ x)$ | If $x$ is a natural number, then so is $\mathsf S\ x.$ |
| Exhaustion | $\mathsf N(y) \Rightarrow y \equiv \mathsf 0 \curlyvee \bigvee x\ (\mathsf N(x) \curlywedge y \equiv \mathsf S\ x)$ | Every natural number is built as one of the two Formation stipulations says. |

Here $\mathsf S\ x$ is the concatenation of $\mathsf S$ and $x$ (§0.2.5), that is, the string $x$
with the symbol $\mathsf S$ in front. So $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and
$\mathsf S\ \mathsf S\ \mathsf 0$ are natural numbers.

**Which string represents which number.** The strings $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and
$\mathsf S\ \mathsf S\ \mathsf 0$ ***represent*** the numbers 0, 1 and 2 of §0.1. In general, the
number $k$ is represented by the string in which $k$ symbols $\mathsf S$ are followed by the symbol
$\mathsf 0.$ Putting one more $\mathsf S$ in front leads from $k$ to $k + 1.$ In the intended
interpretation (§0.10), the class that $\mathsf N$ denotes consists of exactly these strings, so
each number of §0.1 is represented by exactly one string of the class.

Induction on natural numbers is not among the stipulations. It does not have to be assumed, because
it can be proved from string induction (Theorem 0.4 and Theorem 0.8, part 1).

Each Formation stipulation describes one way to build natural numbers. The first builds the string
$\mathsf 0,$ and the second builds the string $\mathsf S\ x$ from a natural number $x.$ Each of these
strings begins with the symbol that one of the new constants denotes: $\mathsf 0$ in the first case,
$\mathsf S$ in the second. Such a constant is called a ***constructor***. Its ***signature*** is a
short way to write its Formation stipulation: $\mathsf 0 : \mathsf N$ stands for the first one, and
$\mathsf S : \mathsf N \to \mathsf N$ for the second.

**Example.** The formulas of a small object-level logic are to be built in two ways: from a
natural number, giving an atomic formula, and from two formulas, giving an implication. The atomic
formulas are the propositional variables of this logic, numbered by the natural numbers. These
object-level formulas are strings, unlike the formulas of $\mathbf M$ and its extensions. We
introduce a class mark $\mathsf{Form},$ and constants $\mathsf p$ and $\mathsf{imp},$ one for each
way. Their signatures are $\mathsf p : \mathsf N \to \mathsf{Form}$ and
$\mathsf{imp} : \mathsf{Form} \times \mathsf{Form} \to \mathsf{Form}.$

This definition, $D_{\mathsf{Form}},$ gives the extension
$\mathbf M(D_{\mathsf N}, D_{\mathsf{Form}}).$ There is no extension
$\mathbf M(D_{\mathsf{Form}}),$ because $D_{\mathsf{Form}}$ uses the class mark $\mathsf N,$ which
is not a mark of $\mathbf M.$ A definition of $\mathsf{Form}$ that is added to $\mathbf M$
directly would have to introduce $\mathsf N$ as well.

The earlier constants, apart from $\epsilon,$ are $\mathsf 0$ and $\mathsf S,$ so Difference also
says that the new symbols differ from these.

**Definition** $D_{\mathsf{Form}}$ (formulas of a small logic), added to $\mathbf M(D_{\mathsf N})$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constant | $\mathsf{Sym}(\mathsf p),$ $\mathsf{Sym}(\mathsf{imp})$ | $\mathsf p$ and $\mathsf{imp}$ denote symbols. |
| Difference | $\mathsf 0 \not\equiv \mathsf p,$ $\mathsf S \not\equiv \mathsf p,$ $\mathsf 0 \not\equiv \mathsf{imp},$ $\mathsf S \not\equiv \mathsf{imp},$ $\mathsf p \not\equiv \mathsf{imp}$ | These symbols are different from each other and from the earlier ones. |
| Formation for $\mathsf p$ | $\mathsf N(x) \Rightarrow \mathsf{Form}(\mathsf p\ x)$ | If $x$ is a natural number, then $\mathsf p\ x$ is an object-level formula. |
| Formation for $\mathsf{imp}$ | $\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow \mathsf{Form}(\mathsf{imp}\ x\ y)$ | If $x$ and $y$ are object-level formulas, then so is $\mathsf{imp}\ x\ y.$ |
| Exhaustion | $\mathsf{Form}(z) \Rightarrow \bigvee x\ (\mathsf N(x) \curlywedge z \equiv \mathsf p\ x) \curlyvee \bigvee x \bigvee y\ (\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \curlywedge z \equiv \mathsf{imp}\ x\ y)$ | Every object-level formula is built as one of the two Formation stipulations says. |

The signs $:,$ $\times$ and $\to$ in signatures belong to this description. They are neither marks
nor symbols.

**General form.** An inductive definition consists of

- new class marks $P_1, \dots, P_r;$
- new constants $c_1, \dots, c_q,$ the constructors;
- for each constructor $c,$ a signature $c : Q_1 \times \dots \times Q_k \to P,$ where $P$ is
  one of $P_1, \dots, P_r,$ and each $Q_j$ is one of them or an earlier class mark, such as
  $\mathsf{Sym}.$
  If $k$ is 0, then $c$ is applied to nothing, and the signature is written $c : P.$

For each of $P_1, \dots, P_r,$ there is at least one constructor whose signature ends in it. Without
this condition, there could be a class mark without constructors. No string could be built for its
class, and its Exhaustion stipulation below would have nothing to the right of $\Rightarrow.$ A
class can still be empty: for example, if the only constructor for $P$ is $c : P \to P.$

The signatures determine the defining stipulations:

| Label | One for each | Stipulation |
|---|---|---|
| Constant | constructor $c$ | $\mathsf{Sym}(c)$ |
| Difference | constructor $c$ and constant $d$ other than $\epsilon$ that is an earlier one or comes before $c$ in the list $c_1, \dots, c_q$ | $d \not\equiv c$ |
| Formation | constructor $c : Q_1 \times \dots \times Q_k \to P$ | $Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow P(c\ x_1 \cdots x_k)$ |
| Exhaustion | class mark $P$ among $P_1, \dots, P_r$ | $P(y) \Rightarrow \dots \curlyvee \bigvee x_1 \cdots \bigvee x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge y \equiv c\ x_1 \cdots x_k) \curlyvee \dots$ |

To the right of $\Rightarrow,$ Exhaustion joins by $\curlyvee$ one part for each constructor
$c : Q_1 \times \dots \times Q_k \to P.$ The table shows one such part.

For a constructor $c : P,$ Formation is $P(c),$ and the part in Exhaustion is
$y \equiv c.$

In the intended interpretation (§0.10), $P_1, \dots, P_r$ denote the classes of all strings that can
be formed by finitely many applications of Formation.

### 0.5.2 Function definitions

A function definition introduces function marks, and says which values the functions have that these
marks denote. We begin with two examples, and then give the general forms.

**Addition.** ***Addition*** is the function that the mark $+,$ of arity 2, denotes. Its definition
follows the way in which the second argument is built as a natural number: as $\mathsf 0,$ or as
$\mathsf S\ n$ from a natural number $n.$ In the second case, the value is obtained from the value
for $n.$ The variables range over all strings, so the definition must also say what the value is if
one of the arguments is not a natural number. It is then $\epsilon.$

**Definition** $D_+$ (addition), added to $\mathbf M(D_{\mathsf N})$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constructor for $\mathsf 0$ | $\mathsf N(m) \Rightarrow m + \mathsf 0 \equiv m$ | If $m$ is a natural number, the value for $m$ and $\mathsf 0$ is $m.$ |
| Constructor for $\mathsf S$ | $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow m + \mathsf S\ n \equiv \mathsf S\ (m + n)$ | If $m$ and $n$ are natural numbers, the value for $m$ and $\mathsf S\ n$ is the value for $m$ and $n,$ with $\mathsf S$ in front. |
| Outside | $\sim\negthinspace(\mathsf N(m) \curlywedge \mathsf N(n)) \Rightarrow m + n \equiv \epsilon$ | If $m$ and $n$ are not both natural numbers, the value is $\epsilon.$ |

**Length.** The function mark $\mathsf{len}$ has arity 1. Its definition follows the way in which
any string is built: it is empty, or it is a string $x$ with a symbol $z$ in front.

**Definition** $D_{\mathsf{len}}$ (length), added to $\mathbf M(D_{\mathsf N}, D_+)$:

| Label | Stipulation | Meaning |
|---|---|---|
| Empty | $\mathsf{len}(\epsilon) \equiv \mathsf 0$ | The empty string has length $\mathsf 0.$ |
| Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ | A symbol in front of $x$ increases the length by one. |

In the intended interpretation (§0.10), the value of $\mathsf{len}(x)$ is the string that represents
the length of $x$ (§0.5.1). For example, if $x$ consists of two symbols, the value is
$\mathsf S\ \mathsf S\ \mathsf 0.$

**The arithmetical extension.** The extension $\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}})$ is
called the ***arithmetical extension***. All extensions that are used in later chapters begin with
these three definitions.

**General forms.** There are three forms of function definition. In each, $\vec y$ is a list of
variables $y_1, \dots, y_h,$ called ***parameters***. In (c), each new function mark has its own
list.

**Classes of parameters.** Each parameter $y$ among $y_1, \dots, y_h$ may be given an earlier
class mark $R.$ This is written $y : R,$ and means that the function is meant only for arguments
in the class that $R$ denotes. A parameter without a class mark may be any string. $\delta$ stands
for the conjunction of the formulas $R(y),$ one for each parameter that has a class mark. The
stipulations say that the value is $\epsilon$ if $\delta$ is not true. In (c), $\delta_i$ is
formed in the same way from the parameters of $f_i.$

**(a) Explicit definition.** It has one new function mark $f,$ of arity $h \ge 1.$ $f(\vec y)$
stands for $f(y_1, \dots, y_h).$ The term $e$ gives the value of $f(\vec y).$ Its constants and
function marks are earlier ones, and its variables are among $\vec y.$

| Label | Stipulation |
|---|---|
| Explicit | $\delta \Rightarrow f(\vec y) \equiv e$ |
| Outside | $\sim\negthinspace\delta \Rightarrow f(\vec y) \equiv \epsilon$ |

If no parameter has a class mark, $\delta$ and Outside are left out, since Explicit then covers all
arguments.

**(b) Recursion on strings.** It has one new function mark $f,$ of arity $h + 1.$ Its last
argument, $x,$ is called the ***recursion argument***. It is not a parameter. $f(\vec y, x)$
stands for $f(y_1, \dots, y_h, x),$ and for $f(x)$ if $h$ is 0.

The terms $e_0$ and $e_1$ give the values of $f(\vec y, \epsilon)$ and $f(\vec y, z\ x).$ They must
satisfy these conditions:

- The variables of $e_0$ are among $\vec y,$ and those of $e_1$ among $\vec y, z, x.$
- The constants and function marks of $e_0$ are earlier ones, and those of $e_1$ are earlier ones
  or $f.$
- The recursion argument of each occurrence of $f$ in $e_1$ is the variable $x$ itself.

A term that begins with $f$ is called a ***recursive call***. For example, if $h$ is 1, then $e_1$
may contain $f(f(y_1, x), x),$ but not $f(y_1, f(y_1, x)).$ The condition on recursive calls makes
sure that the value for $z\ x$ depends only on values for the shorter string $x.$

| Label | Stipulation |
|---|---|
| Empty | $\delta \Rightarrow f(\vec y, \epsilon) \equiv e_0$ |
| Symbol | $\delta \curlywedge \mathsf{Sym}(z) \Rightarrow f(\vec y, z\ x) \equiv e_1$ |
| Outside | $\sim\negthinspace\delta \Rightarrow f(\vec y, x) \equiv \epsilon$ |

If no parameter has a class mark, $\delta$ and Outside are left out, since every string is $\epsilon$
or begins with a symbol, so Empty and Symbol then cover all arguments.

The definition of $\mathsf{len}$ has this form, with no parameters.

**(c) Structural recursion.** This form of definition applies to the class marks $P_1, \dots, P_r$
of one inductive definition. It has a new function mark $f_i$ for some of the class marks $P_i,$ at
least one. Each $f_i$ has its own parameters $\vec y,$ a list of $h_i$ variables, and its own
$\delta_i.$ The arity of $f_i$ is $h_i + 1.$ As in (b), the last argument, $x,$ is called the
recursion argument. It is not a parameter, and $f_i$ is meant for recursion arguments in the class
that $P_i$ denotes. $f_i(\vec y, x)$ stands for $f_i(y_1, \dots, y_{h_i}, x),$ and for $f_i(x)$ if
$h_i$ is 0.

For each constructor $c : Q_1 \times \dots \times Q_k \to P_i,$ the term $e_c$ gives the value of
$f_i(\vec y, c\ x_1 \cdots x_k).$ It must satisfy these conditions:

- Its variables are among $\vec y, x_1, \dots, x_k,$ where $\vec y$ are the parameters of $f_i.$
- Its constants and function marks are earlier ones or new function marks $f_l.$
- The recursion argument of each occurrence of a new function mark $f_l$ is the variable $x_j$
  itself, for some $j$ such that $Q_j$ is $P_l.$

As in (b), a term that begins with a new function mark is called a recursive call.

| Label | One for each | Stipulation |
|---|---|---|
| Constructor | new function mark $f_i$ and constructor $c : Q_1 \times \dots \times Q_k \to P_i$ | $\delta_i \curlywedge Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow f_i(\vec y, c\ x_1 \cdots x_k) \equiv e_c$ |
| Outside | new function mark $f_i$ | $\sim\negthinspace(\delta_i \curlywedge P_i(x)) \Rightarrow f_i(\vec y, x) \equiv \epsilon$ |

If $k$ is 0, the Constructor stipulation is $\delta_i \Rightarrow f_i(\vec y, c) \equiv e_c.$

If no parameter of $f_i$ has a class mark, $\delta_i$ is left out. Outside remains, with the
condition $\sim\negthinspace P_i(x).$

The definition of $+$ has this form, for the class mark $\mathsf N,$ with the parameter
$m : \mathsf N$ and the recursion argument $n.$

**Arguments outside the intended class.** Many functions are meant only for strings of certain
classes, as addition is for natural numbers. But the variables range over all strings. So the
defining stipulations also say what the value is if an argument is outside its class. It is then
$\epsilon.$

The value $\epsilon$ is then passed on. No class that a class mark denotes contains $\epsilon,$
because $\epsilon$ is not a symbol, and the strings of an inductively defined class begin with the
symbol of a constructor. So if $\epsilon$ is in turn the argument of a function that is meant only
for such a class, the value is $\epsilon$ again. For example,
$(\mathsf 0 + \epsilon) + \mathsf S\ \mathsf 0$ has the value $\epsilon.$

The functions that $\ast$ and $\mathsf{cond}$ denote are meant for all strings. Their value need not
be $\epsilon$ if an argument is $\epsilon.$ For example, $\mathsf S\ \epsilon,$ which is short for
$\ast(\mathsf S, \epsilon),$ has the value $\mathsf S.$ This is not $\epsilon,$ but it is not a
natural number either. So a value that is not $\epsilon$ can still be outside the intended class.

When we work with functions that are meant for certain classes, we have to keep three things in
mind:

- A theorem about a function states the classes of its variables, unless it is true for all
  strings. For example:

  $$\bigwedge n : \mathsf N\ \ \mathsf 0 + n \equiv n$$

  This is not true for all strings: $\mathsf 0 + \mathsf S$ has the value $\epsilon,$ and not
  $\mathsf S.$

  Some laws, however, hold for all strings, because $\epsilon$ is passed on. For example,
  $(x + m) + n \equiv x + (m + n)$ is true for all strings: if $x,$ $m$ or $n$ is not a natural
  number, both sides have the value $\epsilon.$ A proof of this has to distinguish whether each of
  them is a natural number. This is allowed (§0.6.1), because
  $\mathsf N(x) \curlyvee \sim\negthinspace\mathsf N(x)$ can be proved by string induction.

- The defining stipulations of a function definition do not say to which class the values of the
  function belong. Where we need this, we prove it as a theorem. For example, the sum of two
  natural numbers is a natural number (Theorem 0.8, part 4):

  $$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ \mathsf N(m + n)$$

- To say that a string is outside a class, we write $\sim\negthinspace P(x),$ and not
  $f(x) \equiv \epsilon$ for a function mark $f$ that is meant for the class of $P.$ The reason is
  that a function can have the value $\epsilon$ for strings inside the class too.

**Example: truth of object-level formulas.** For the meta-level theories, the object-level formulas
of the example in §0.5.1, which make up the class that $\mathsf{Form}$ denotes, are only strings.
Function definitions can say when such a string counts as true.

Whether an object-level formula is true depends on which atomic formulas are true. As truth values
we use two symbols that we already have: $\mathsf S$ for true and $\mathsf 0$ for false. A ***truth
assignment*** is a string $v$ of such symbols. Its last symbol is the truth value of
$\mathsf p\ \mathsf 0,$ the symbol before it is the truth value of
$\mathsf p\ \mathsf S\ \mathsf 0,$ and so on. So if $n$ represents the number $k,$ then the truth
value of $\mathsf p\ n$ is the symbol of $v$ that is followed by exactly $k$ symbols. If $v$ has no
such symbol, $\mathsf p\ n$ counts as false.

*Lookup.* The value of $\mathsf{at}(n, v)$ is the truth value that the truth assignment $v$ gives to
$\mathsf p\ n.$ The function mark $\mathsf{at}$ is defined by recursion on strings (form (b)), with
the parameter $n$ and the recursion argument $v.$ Suppose that a truth assignment is $z\ v,$ where
$z$ is its first symbol. The number of symbols that follow $z$ is the length of $v,$ which
$\mathsf{len}(v)$ represents. So $z$ is the value we look for if $n$ is $\mathsf{len}(v),$ and
otherwise we have to look in $v.$

**Definition** $D_{\mathsf{at}}$ (lookup), added to
$\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_{\mathsf{Form}})$:

| Label | Stipulation | Meaning |
|---|---|---|
| Empty | $\mathsf{at}(n, \epsilon) \equiv \mathsf 0$ | The empty truth assignment has no symbol for $\mathsf p\ n,$ so the value is false. |
| Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{at}(n, z\ v) \equiv \mathsf{cond}(n, \mathsf{len}(v), z, \mathsf{at}(n, v))$ | If $n$ is the length of $v,$ the value is $z.$ Otherwise it is the value that $v$ gives. |

*Truth value.* The value of $\mathsf{tr}(v, x)$ is the truth value of the object-level formula $x$
under the truth assignment $v.$ The function mark $\mathsf{tr}$ is defined by structural recursion
(form (c)) for the class mark $\mathsf{Form},$ with the parameter $v$ and the recursion argument
$x.$

**Definition** $D_{\mathsf{tr}}$ (truth value), added to
$\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_{\mathsf{Form}}, D_{\mathsf{at}})$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constructor for $\mathsf p$ | $\mathsf N(n) \Rightarrow \mathsf{tr}(v, \mathsf p\ n) \equiv \mathsf{at}(n, v)$ | The truth value of the atomic formula $\mathsf p\ n$ is the one that $v$ gives to it. |
| Constructor for $\mathsf{imp}$ | $\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow \mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf{cond}(\mathsf{tr}(v, x), \mathsf S, \mathsf{tr}(v, y), \mathsf S)$ | If $x$ is true under $v,$ then $\mathsf{imp}\ x\ y$ has the truth value of $y.$ Otherwise it is true. |
| Outside | $\sim\negthinspace\mathsf{Form}(x) \Rightarrow \mathsf{tr}(v, x) \equiv \epsilon$ | If $x$ is not an object-level formula, the value is $\epsilon.$ |

For example, let $v$ be the truth assignment $\mathsf S\ \mathsf 0.$

- $\mathsf{tr}(v, \mathsf p\ \mathsf 0)$ is $\mathsf 0,$ the last symbol of $v.$ So
  $\mathsf p\ \mathsf 0$ is false under $v.$
- $\mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0)$ is $\mathsf S,$ the symbol before it. So
  $\mathsf p\ \mathsf S\ \mathsf 0$ is true under $v.$
- $\mathsf{imp}\ (\mathsf p\ \mathsf 0)\ (\mathsf p\ \mathsf S\ \mathsf 0)$ is true under $v,$
  because $\mathsf p\ \mathsf 0$ is not true.
- $\mathsf{imp}\ (\mathsf p\ \mathsf S\ \mathsf 0)\ (\mathsf p\ \mathsf 0)$ is false under $v,$
  because $\mathsf p\ \mathsf S\ \mathsf 0$ is true, so that the value is that of
  $\mathsf p\ \mathsf 0.$

*In what sense this gives a meaning.* The stipulations say what the new marks $\mathsf{at}$ and
$\mathsf{tr}$ mean. They say nothing about the meaning of an object-level formula $x$ itself, which
remains a string. But with the new marks, the extension has the formula
$\mathsf{tr}(v, x) \equiv \mathsf S,$ which says that $x$ is true under $v.$ In this sense, the
definitions give a meaning to object-level formulas: they say under which truth assignments each of
them is true. The following theorem of the extension shows that $\mathsf{imp}$ then means "if …,
then …":

$$\bigwedge v \bigwedge x : \mathsf{Form}\ \bigwedge y : \mathsf{Form}\ \ (\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf S \Leftrightarrow (\mathsf{tr}(v, x) \equiv \mathsf S \Rightarrow \mathsf{tr}(v, y) \equiv \mathsf S))$$

*Proof.* By Theorem 0.3, $\mathsf{tr}(v, x)$ is $\mathsf S$ or not.

- If $\mathsf{tr}(v, x) \equiv \mathsf S,$ then
  $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf{tr}(v, y)$ by the stipulation for
  $\mathsf{imp}$ and Ca. So both sides of $\Leftrightarrow$ say that
  $\mathsf{tr}(v, y) \equiv \mathsf S.$
- If $\mathsf{tr}(v, x) \not\equiv \mathsf S,$ then
  $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf S$ by the stipulation for $\mathsf{imp}$ and
  Cb, so the left side is true. The right side is true because its condition is not. ∎

Truth under a truth assignment is defined inside an extension of $\mathbf M$ and concerns
object-level formulas, which are strings of symbols. It must not be confused with truth in an
interpretation (§0.10). That belongs to the description of the metatheory, and concerns the formulas
of $\mathbf M$ and its extensions, which are strings of marks.

## 0.6 Proofs in English

From here on, and in all later chapters, theorems about strings and their proofs are written in
English mixed with formulas. This is only a more readable way to write formulas and proofs of an
extension of $\mathbf M.$

### 0.6.1 Statements and proofs

**Statements.** Every statement about strings stands for a formula, according to the table in
§0.2.3. In addition, "not" stands for $\sim,$ and "if and only if" for $\Leftrightarrow.$ That $x$
is a symbol means $\mathsf{Sym}(x),$ and that $x$ is a natural number means $\mathsf N(x).$ When a
formula $\varphi$ is used as a statement about a variable $x,$ we say that $\varphi$ is true for $t$
when we mean $\varphi[t/x].$ Which variable is meant is said where $\varphi$ is introduced, as in
Theorem 0.4, or can be seen from the substitutions. In SI, it is $x,$ because SI contains
$\varphi[\epsilon/x].$ In number induction (Theorem 0.8, part 1), it is $n,$ because this contains
$\varphi[\mathsf 0/n].$

**Proofs.** The steps of a proof stand for applications of the rules of §0.3:

| In English | Rule |
|---|---|
| Suppose $\varphi.$ Then $\psi.$ | $\Rightarrow$ introduction |
| Let $x$ be any string. Then $\varphi.$ | $\bigwedge$ introduction |
| There is an $x$ such that $\varphi.$ Take such an $x.$ | $\bigvee$ elimination |
| Either $\varphi$ or $\psi.$ In the first case … In the second case … | $\curlyvee$ elimination |
| This is absurd. So this case does not occur. | $\sharp$ elimination |
| By string induction on $x$ | SI, with the statement to be proved as $\varphi$ |

**Variables and assumptions in a proof.** A variable such as $x$ does not stand for a particular
string in a proof. It is a variable that is free in some of the formulas of the proof. At each
point, some assumptions are in force. When we say at that point that a formula $\varphi$ is true, we
mean $\Gamma \vdash \varphi,$ where $\Gamma$ is the list of these assumptions.

- "Suppose $P(x)$" adds the formula $P(x)$ to the assumptions. The assumption ends when
  $\Rightarrow$ introduction is used.
- "Let $x$ be any string" adds nothing. It announces that $\bigwedge$ introduction will be used for
  $x.$ So $x$ must not be free in the assumptions that are in force when this rule is used (§0.3).

For example, we prove that no natural number is the empty string. Let $x$ be any string, and suppose
$\mathsf N(x).$ By Exhaustion, $x$ is $\mathsf 0$ or $\mathsf S\ y$ for some $y.$ So $x$ begins with
a symbol, by (Constant), and $x \not\equiv \epsilon,$ by S3. For $\mathsf 0,$ we write
$\mathsf 0 \equiv \mathsf 0\ \epsilon$ (Theorem 0.1) to apply S3. The steps at the end are:

| Step | Reason |
|---|---|
| $\mathsf N(x) \vdash x \not\equiv \epsilon$ | $\mathsf N(x)$ is in force. |
| $\vdash \mathsf N(x) \Rightarrow x \not\equiv \epsilon$ | $\Rightarrow$ introduction. The assumption $\mathsf N(x)$ has ended. |
| $\vdash \bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon)$ | $\bigwedge$ introduction. No assumption is left in which $x$ is free. |

In a proof by induction, the assumption that $\varphi$ is true for $x$ is called the
***induction hypothesis***.

**Steps that are left out.** Three kinds of steps occur so often that proofs in English usually do
not mention them. In a proof in the extension, they have to be carried out:

- Regrouping by S1a, which says that the grouping of concatenations does not matter. For example,
  for every $k \ge 2,$ $x_1 \cdots x_k \equiv x_1\ (x_2 \cdots x_k).$ This is shown by induction on
  $k$ (§0.1). For $k = 2,$ the two sides are the same term. From $k$ to $k + 1,$ the left side is
  $(x_1 \cdots x_k)\ x_{k+1}$ (§0.2.2), and the claim for $k$ and one use of S1a give

  $$(x_1 \cdots x_k)\ x_{k+1} \equiv (x_1\ (x_2 \cdots x_k))\ x_{k+1} \equiv x_1\ ((x_2 \cdots x_k)\ x_{k+1})$$

  The last term is $x_1\ (x_2 \cdots x_{k+1}).$
- Steps by the laws of equality. Reflexivity and Substitutivity give $t_2 \equiv t_1$ from
  $t_1 \equiv t_2,$ and $t_1 \equiv t_3$ from $t_1 \equiv t_2$ and $t_2 \equiv t_3.$ They also allow
  us to exchange equal terms in any formula. We write $t_1 \equiv t_2 \equiv t_3$ for
  $t_1 \equiv t_2 \curlywedge t_2 \equiv t_3.$
- Renaming of bound variables. If $z$ does not occur in $\varphi,$ then $\bigwedge x\ \varphi$ and
  $\bigwedge z\ \varphi[z/x]$ can be proved from each other by the rules for $\bigwedge,$ and
  likewise for $\bigvee.$ So we may exchange formulas that differ only in their bound variables.

**What needs a justification.** The logic is intuitionistic. So two familiar ways of arguing are not
available in general:

- *Distinguishing the cases* $\varphi$ *and* $\sim\negthinspace\varphi.$ This is $\curlyvee$
  elimination, which needs $\varphi \curlyvee \sim\negthinspace\varphi$ as a premise. So this
  formula has to be proved first. For $s \equiv t,$ it is Theorem 0.3.
- *Proving* $\varphi$ *by contradiction.* If absurdity follows from $\sim\negthinspace\varphi,$ then
  $\Rightarrow$ introduction gives $\sim\sim\negthinspace\varphi,$ and not $\varphi.$ To conclude
  $\varphi,$ we also need $\sim\sim\negthinspace\varphi \Rightarrow \varphi.$ This follows if
  $\varphi \curlyvee \sim\negthinspace\varphi$ has been proved: in the first case, $\varphi$ is
  true, and the second case contradicts $\sim\sim\negthinspace\varphi.$ For some formulas, it can be
  proved in another way.

By contrast, to prove $\sim\negthinspace\varphi,$ we may always suppose $\varphi$ and derive
absurdity, since this is what $\sim\negthinspace\varphi$ means (§0.2.5).

### 0.6.2 Schemas and their proofs

A theorem written with schematic letters is a ***schema***: it is one theorem for each choice of
what its letters stand for. Each of Theorems 0.1 to 0.8 is a schema, since it is written with
letters such as $x,$ never with the variables $\mathsf v_0, \mathsf v_1, \dots$ themselves. The same
holds for the axioms (§0.4), and for those defining stipulations that contain schematic letters
(§0.5). A stipulation without them, such as $\mathsf N(\mathsf 0),$ is a single formula. There are
two kinds of schema:

- In Theorem 0.1, $x\ \epsilon \equiv x,$ the only letters range over variables. The theorems for
  different choices differ only in their variables, and so do their proofs, which have the same
  steps.
- Theorems 0.4 to 0.7 and part 1 of Theorem 0.8 also contain letters that range over other things:
  for example, $\varphi_i$ over formulas, $c$ over constants, $D$ over definitions, and $k$ over
  numbers. What these letters stand for can change the number and the kind of the steps of a proof.

What follows is mainly about schemas of the second kind.

**The proof of a schema is a pattern.** It contains the letters of the schema, and so it is not
itself a proof in the extension. For each choice of what the letters stand for, filling it in
gives a proof in the extension of the theorem for that choice. A proof that uses a schema uses the
theorem for the choice at hand, just as a proof by string induction uses one axiom of SI.

For example, let $k \ge 1.$ Then

$$\mathsf{Sym}(x_1) \curlywedge \dots \curlywedge \mathsf{Sym}(x_k) \curlywedge \mathsf{Sym}(y_1) \curlywedge \dots \curlywedge \mathsf{Sym}(y_k) \curlywedge x_1 \cdots x_k \equiv y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

In words: if two strings of $k$ symbols each are the same, then they have the same symbols in the
same places. The idea of the proof is to remove the first symbol from both sides, again and again.

*For* $k$ *equal to 3,* suppose that $x_1, x_2, x_3, y_1, y_2, y_3$ are symbols, and that
$x_1\ x_2\ x_3 \equiv y_1\ y_2\ y_3.$

1. The left side is the symbol $x_1$ followed by $x_2\ x_3,$ and the right side is the symbol $y_1$
   followed by $y_2\ y_3.$ So, by S2, $x_1 \equiv y_1$ and $x_2\ x_3 \equiv y_2\ y_3.$
2. In the second of these equations, the left side is the symbol $x_2$ followed by $x_3,$ and the
   right side is the symbol $y_2$ followed by $y_3.$ So, by S2, $x_2 \equiv y_2$ and
   $x_3 \equiv y_3.$

This gives $x_1 \equiv y_1,$ $x_2 \equiv y_2$ and $x_3 \equiv y_3.$ ∎

*For any* $k,$ the proof is a pattern. Suppose that $x_1, \dots, x_k, y_1, \dots, y_k$ are symbols,
and that $x_1 \cdots x_k \equiv y_1 \cdots y_k.$ We call $x_j \cdots x_k \equiv y_j \cdots y_k$
***equation*** $j.$ So equation 1 is the one we have supposed, and equation $k$ is
$x_k \equiv y_k.$

For $j = 1, \dots, k - 1$ in turn, we get $x_j \equiv y_j$ and equation $j + 1$ from equation $j.$
In equation $j,$ the left side is the symbol $x_j$ followed by $x_{j+1} \cdots x_k,$ and the right
side is the symbol $y_j$ followed by $y_{j+1} \cdots y_k.$ So S2 gives $x_j \equiv y_j$ and
$x_{j+1} \cdots x_k \equiv y_{j+1} \cdots y_k,$ which is equation $j + 1.$

These steps give $x_1 \equiv y_1, \dots, x_{k-1} \equiv y_{k-1},$ and the last one also gives
equation $k,$ $x_k \equiv y_k.$ If $k$ is 1, there are no steps, and equation 1 is already
$x_1 \equiv y_1.$ ∎

For $k$ equal to 3, "for $j = 1, \dots, k - 1$ in turn" becomes the two steps 1 and 2 above.

**What the steps of a pattern become.** Filling in the letters turns each step of a pattern into
definite steps:

| In the pattern | In the proof, once the letters are filled in |
|---|---|
| a notation with dots (§0.2.2) | a definite list |
| a description, such as "for each constructor" | one part for each thing described |
| "for $j = 1, \dots, k$ in turn" | $k$ steps, one after the other |
| a condition on the letters, such as "if $k$ is 1", or "if $d$ is not $c$" for constructors $d$ and $c$ | only the part of the pattern for the case that applies |

A condition on the letters is not a statement about strings. It is not proved, and it is not a
case distinction by $\curlyvee$ elimination (§0.6.1). It is settled when the letters are filled
in, by looking at what has been filled in.

**Checking a pattern.** A proof is correct if each of its steps follows a rule (§0.3). So to check a
pattern, we check each of its steps once, with the letters left open. In the example, we check the
step for $j,$ where $j$ may be any of the numbers $1, \dots, k - 1.$ Filling in the letters then
gives a correct proof, because each of its steps is a case of a step that has been checked. A proof
with a letter such as $\varphi$ is checked in the same way: once, for any formula $\varphi.$

Some steps of a pattern rely on a fact about a notation with dots that holds for every $k.$ An
example is the fact about regrouping in §0.6.1. Such facts are proved by induction on $k$ (§0.1).

**Why a schema is not a single theorem.** That filling in the letters always gives a proof is a
statement about formulas and proofs of the extension. It belongs to the description ("Outside and
inside" in §0.1). There are two reasons why the extension has no theorem that says it, such as one
that begins with "for every $k$":

- The variables of the extension range over strings of symbols. Its formulas and proofs are strings
  of marks.
- The letter $k$ in the example is not a variable of the extension. A different $k$ gives a
  different formula, with a different number of variables, and not a different value of a variable.

There is an indirect way. One can represent each formula and each proof of an extension by a string
of symbols, and then state facts about the strings that represent them. This is called ***coding***.
We do not use it in this chapter, and mention it only in the last remark of §0.11.

## 0.7 Consequences

The theorems of §0.7.1 are theorems of $\mathbf M.$ Those of §0.7.2 are schemas that apply to any
given extension of $\mathbf M,$ and are theorems of that extension. Those of §0.7.3 are theorems of
the arithmetical extension. By Lemma 0.9, all of them are also theorems of every further extension.
In part 1 of Theorem 0.8, $\varphi$ may then be any formula of the further extension, because
Theorem 0.4, from which it follows, applies to every extension.

### 0.7.1 Strings

**Theorem 0.1.** $x\ \epsilon \equiv x.$

*Proof.* By string induction on $x.$ For $\epsilon,$ it is $\epsilon\ \epsilon \equiv \epsilon,$
which is a case of S1b. Suppose that $x\ \epsilon \equiv x,$ and let $z$ be a symbol. Then
$(z\ x)\ \epsilon \equiv z\ (x\ \epsilon) \equiv z\ x.$ ∎

**Theorem 0.2 (first symbol).** Every string is empty or begins with a symbol:

$$x \equiv \epsilon \curlyvee \bigvee y \bigvee z\ (\mathsf{Sym}(y) \curlywedge x \equiv y\ z)$$

*Proof.* By string induction on $x.$ For $\epsilon,$ the first part is true. For $z\ x,$ where
$z$ is a symbol, the second part is true. ∎

In Theorem 0.2, the two cases exclude each other: by S3, a string $y\ z,$ where $y$ is a symbol, is
not $\epsilon.$ In the second case, $y$ and $z$ are determined by $x$: by S2, if $x \equiv y\ z$ and
$x \equiv y'\ z',$ where $y$ and $y'$ are symbols, then $y \equiv y'$ and $z \equiv z'.$

**Theorem 0.3 (equality is decidable).** Any two strings are the same or not:

$$x \equiv y \curlyvee x \not\equiv y$$

*Proof.* By string induction on $x,$ we prove
$\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y).$

*For* $\epsilon.$ Let $y$ be any string. By Theorem 0.2, either $y \equiv \epsilon,$ or
$y \equiv u\ v$ where $u$ is a symbol. In the second case, $\epsilon \not\equiv y$ by S3.

*For* $z\ x,$ where $z$ is a symbol. Let $y$ be any string. By Theorem 0.2, there are two cases.

- $y \equiv \epsilon.$ Then $z\ x \not\equiv y$ by S3.
- $y \equiv u\ v,$ where $u$ is a symbol. By S4, $z \equiv u$ or $z \not\equiv u.$ By the
  induction hypothesis, $x \equiv v$ or $x \not\equiv v.$ If $z \equiv u$ and $x \equiv v,$ then
  $z\ x \equiv y.$ In the other cases, $z\ x \not\equiv y$ by S2. ∎

### 0.7.2 Inductive definitions

**Theorem 0.4 (structural induction).** Let an extension of $\mathbf M$ be given, and let
$P_1, \dots, P_r$ be the class marks of one of its inductive definitions. Let formulas
$\varphi_i$ of this extension, statements about the variable $x,$ be given for some of the class
marks $P_i,$ at least one, such that $x_1, x_2, \dots$ are not free in them. For each constructor
$c : Q_1 \times \dots \times Q_k \to P_i$ of a class mark $P_i$ for which $\varphi_i$ is given,
let $\chi_c$ be the formula

$$\bigwedge x_1 \cdots \bigwedge x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge \psi_1 \curlywedge \dots \curlywedge \psi_k \Rightarrow \varphi_i[c\ x_1 \cdots x_k/x])$$

Here $\psi_j$ is $\varphi_l[x_j/x]$ if $Q_j$ is a class mark $P_l$ for which $\varphi_l$ is given,
and $\psi_j$ is left out otherwise. If $k$ is 0, $\chi_c$ is $\varphi_i[c/x].$ Let
$d_1, \dots, d_p$ be the constructors of all class marks for which a formula is given. Then, for
each $i$ for which $\varphi_i$ is given:

$$\chi_{d_1} \curlywedge \dots \curlywedge \chi_{d_p} \Rightarrow \bigwedge x : P_i\ \ \varphi_i$$

The premises are $\chi_c$ for the constructors of all class marks for which a formula is given, not
only for those of $P_i.$ The reason is that a constructor $c$ of $P_i$ may have an argument $x_j$
whose class mark $Q_j$ is another such class mark $P_l.$ Its induction hypothesis $\psi_j$ is then
$\varphi_l[x_j/x],$ and this is justified only by the premises for the constructors of $P_l.$

In words: suppose that, for each constructor $c : Q_1 \times \dots \times Q_k \to P_i$ of a class
mark with a formula, and all $x_1, \dots, x_k$ with $Q_1(x_1), \dots, Q_k(x_k),$ the following
holds: if $\varphi_l$ is true for $x_j$ whenever $Q_j$ is a class mark $P_l$ with a formula, then
$\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Then, for each $i$ for which $\varphi_i$ is given,
$\varphi_i$ is true for every $x$ with $P_i(x).$ The formulas $\psi_j$ are the ***induction
hypotheses***.

For example, take $D_{\mathsf{Form}}$ (§0.5.1) and one formula $\varphi$ for $\mathsf{Form}.$ There
are two premises: $\varphi$ is true for $\mathsf p\ x_1$ for every natural number $x_1,$ and if
$x_1$ and $x_2$ are object-level formulas for which $\varphi$ is true, then $\varphi$ is true for
$\mathsf{imp}\ x_1\ x_2.$ If both are true, then $\varphi$ is true for every object-level formula.

*Proof.* Suppose $\chi_{d_1}, \dots, \chi_{d_p}.$ For each $i$ for which $\varphi_i$ is given,
let $\theta_i$ be the formula

$$\bigwedge x'' \bigwedge u \bigwedge v\ (w \equiv u\ x''\ v \curlywedge P_i(x'') \Rightarrow \varphi_i[x''/x])$$

The variables $u, v, w, x'',$ and also $y, z$ and $u'$ below, are chosen so that they do not occur
in the given formulas. The formula $\theta_i$ says that $\varphi_i$ is true for every part $x''$ of
$w$ with $P_i(x'').$

*Plan.* We prove the conjunction of the formulas $\theta_i$ by string induction on $w.$ The theorem
follows from it. For let $x$ be a string with $P_i(x).$ In $\theta_i,$ take $x$ for $w$ and for
$x'',$ and $\epsilon$ for $u$ and $v.$ By S1b and Theorem 0.1, $x \equiv \epsilon\ x\ \epsilon.$ So
$\varphi_i[x''/x][x/x'']$ is true, and this is $\varphi_i,$ since $x''$ does not occur in
$\varphi_i.$

*Preparation.* Both parts of the induction on $w,$ for $\epsilon$ and for $z\ w,$ use the following.
Suppose $P_i(x'').$ By Exhaustion, there are a constructor $c : Q_1 \times \dots \times Q_k \to P_i$
and $x_1, \dots, x_k$ such that $x'' \equiv c\ x_1 \cdots x_k$ and $Q_1(x_1), \dots, Q_k(x_k).$ By
(Constant), $c$ is a symbol. So $x'' \equiv c\ s,$ where $s$ is the term $x_1 \cdots x_k,$ and
$\epsilon$ if $k$ is 0 (by Theorem 0.1, $c \equiv c\ \epsilon$).

*For* $\epsilon.$ Suppose $\epsilon \equiv u\ x''\ v$ and $P_i(x'').$ By Theorem 0.2,
$u \equiv \epsilon,$ or $u \equiv y\ u'$ where $y$ is a symbol. Then $u\ x''\ v \equiv c\ (s\ v),$
or $u\ x''\ v \equiv y\ (u'\ x''\ v).$ By S3, neither is $\epsilon.$ This contradicts
$\epsilon \equiv u\ x''\ v.$ So $\varphi_i$ is true for $x''$ by $\sharp$ elimination, and
$\theta_i$ is true for $\epsilon.$

*For* $z\ w,$ where $z$ is a symbol. Suppose $z\ w \equiv u\ x''\ v$ and $P_i(x'').$ By Theorem
0.2, there are two cases.

- $u \equiv y\ u',$ where $y$ is a symbol. By S2, $w \equiv u'\ x''\ v.$ By the induction
  hypothesis $\theta_i,$ $\varphi_i$ is true for $x''.$
- $u \equiv \epsilon.$ Then $z\ w \equiv c\ x_1 \cdots x_k\ v,$ and by S2,
  $w \equiv x_1 \cdots x_k\ v.$ Hence each $x_j$ is a part of $w.$ If $Q_j$ is a class mark $P_l$
  for which $\varphi_l$ is given, then $\varphi_l$ is true for $x_j$ by the induction hypothesis
  $\theta_l,$ and this is $\psi_j.$ So all the formulas to the left of $\Rightarrow$ in $\chi_c$
  are true, and $\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Since $x'' \equiv c\ x_1 \cdots x_k,$
  $\varphi_i$ is true for $x''.$

In both cases, that $\varphi_i$ is true for $x''$ follows from $z\ w \equiv u\ x''\ v$ and
$P_i(x'').$ So $\theta_i$ is true for $z\ w.$ ∎

A proof that uses this theorem is a proof ***by structural induction*** on $x.$

**Theorem 0.5 (distinctness).** Let $c$ and $d$ be different constants of an extension of
$\mathbf M,$ other than $\epsilon.$ Then

$$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l$$

*Proof.* The only constant in the basic vocabulary is $\epsilon,$ and function definitions add no
constants. So $c$ and $d$ are constructors of inductive definitions. By the (Constant)
stipulations of these definitions, $c$ and $d$ are symbols. One of $c$ and $d$ is added after the
other: by a later definition, or by the same definition but later in its list of constructors. The
(Difference) stipulations for that constant give $c \not\equiv d$ or $d \not\equiv c,$ and so
$c \not\equiv d.$

Suppose $c\ x_1 \cdots x_k \equiv d\ y_1 \cdots y_l.$ Let $s$ be the term $x_1 \cdots x_k,$ and
$\epsilon$ if $k$ is 0, and likewise $t$ for $y_1 \cdots y_l.$ By Theorem 0.1, $c\ s \equiv d\ t.$
By S2,
$c \equiv d.$ This contradicts $c \not\equiv d.$ So
$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l.$ ∎

**Theorem 0.6 (unique splitting).** Let an extension of $\mathbf M$ be given. For a class mark
$Q$ of the extension, let $U_Q$ be the formula

$$\bigwedge x \bigwedge y \bigwedge u \bigwedge v\ (Q(x) \curlywedge Q(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v)$$

The formula $U_Q$ says that a string can begin with a string of the class of $Q$ in at most one way.
This is not clear by itself, because a concatenation does not show where one part ends and the next
begins. For example, $\mathsf S\ \mathsf S\ \mathsf 0$ is the concatenation of $\mathsf S$ and
$\mathsf S\ \mathsf 0,$ and also that of $\mathsf S\ \mathsf S$ and $\mathsf 0.$ So for arbitrary
strings, $x_1\ x_2 \equiv y_1\ y_2$ does not give $x_1 \equiv y_1.$

We need this conclusion for the arguments of constructors. From $c\ x_1\ x_2 \equiv c\ y_1\ y_2,$ S2
gives only $x_1\ x_2 \equiv y_1\ y_2.$ If $Q(x_1),$ $Q(y_1)$ and $U_Q$ are true, then
$x_1 \equiv y_1$ and $x_2 \equiv y_2$ follow.

Let $D$ be one of the inductive definitions of the extension, with class marks
$P_1, \dots, P_r,$ and let $R_1, \dots, R_p$ be the class marks of earlier definitions that occur
in the signatures of the constructors of $D.$ Then, for each $i$:

$$U_{R_1} \curlywedge \dots \curlywedge U_{R_p} \Rightarrow U_{P_i}$$

If $p$ is 0, this is $U_{P_i}.$

*Proof.* Suppose $U_{R_1}, \dots, U_{R_p}.$ For each $i,$ let $\varphi_i$ be the formula

$$\bigwedge y \bigwedge u \bigwedge v\ (P_i(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v)$$

By Theorem 0.4, with a formula for every class mark of $D,$ it suffices to prove $\chi_c$ for each
constructor $c$ of $D.$ Then $\bigwedge x : P_i\ \ \varphi_i$ is true for each $i,$ and this gives
$U_{P_i}.$

So let $c : Q_1 \times \dots \times Q_k \to P_i$ be a constructor of $D.$ Suppose
$Q_1(x_1), \dots, Q_k(x_k)$ and the induction hypotheses. For each $j$ such that $Q_j$ is a class
mark $P_l$ of $D,$ the induction hypothesis is that $\varphi_l$ is true for $x_j$:

$$\bigwedge y \bigwedge u \bigwedge v\ (P_l(y) \curlywedge x_j\ u \equiv y\ v \Rightarrow x_j \equiv y \curlywedge u \equiv v)$$

We show that $\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Let $y, u$ and $v$ be strings with
$P_i(y)$ and $c\ x_1 \cdots x_k\ u \equiv y\ v.$ By the Exhaustion stipulation of $D,$
$y \equiv d\ y_1 \cdots y_h$ for a constructor $d$ of $P_i,$ where each $y_j$ belongs to the class
that the signature of $d$ requires. If $d$ is not $c,$ distinctness gives
$c\ x_1 \cdots x_k\ u \not\equiv d\ y_1 \cdots y_h\ v.$ This contradicts
$c\ x_1 \cdots x_k\ u \equiv y\ v,$ so this case does not occur. So $d$ is $c,$ $h$ is $k,$ and
$Q_1(y_1), \dots, Q_k(y_k).$ By the Constant stipulation of $D,$ $c$ is a symbol, and by S2,

$$x_1 \cdots x_k\ u \equiv y_1 \cdots y_k\ v$$

If $k$ is 0, this is $u \equiv v.$ Otherwise, for $j = 1, \dots, k$ in turn, we derive
$x_j \equiv y_j$ and $x_{j+1} \cdots x_k\ u \equiv y_{j+1} \cdots y_k\ v,$ which for $j = k$ is
$u \equiv v.$ Suppose $x_j \cdots x_k\ u \equiv y_j \cdots y_k\ v.$ For $j = 1,$ this is the
equation above, and for each later $j,$ the previous step gave it. We have $Q_j(x_j)$ and
$Q_j(y_j).$

- If $Q_j$ is a class mark $P_l$ of $D,$ we use the induction hypothesis for $x_j,$ with $y_j$ for
  $y,$ $x_{j+1} \cdots x_k\ u$ for $u,$ and $y_{j+1} \cdots y_k\ v$ for $v.$
- Otherwise, $Q_j$ is $\mathsf{Sym}$ or one of $R_1, \dots, R_p.$ We use S2 or $U_{Q_j},$
  respectively, with the same strings.

In both cases, $x_j \equiv y_j$ and $x_{j+1} \cdots x_k\ u \equiv y_{j+1} \cdots y_k\ v.$

So $x_j \equiv y_j$ for every $j,$ and $u \equiv v.$ Then
$c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \equiv y.$ ∎

S2 is $U_{\mathsf{Sym}}.$ For example, the signatures of $D_{\mathsf N}$ contain only $\mathsf N,$
so Theorem 0.6 gives $U_{\mathsf N}.$ For $D_{\mathsf{Form}},$ it gives
$U_{\mathsf N} \Rightarrow U_{\mathsf{Form}},$ and so $U_{\mathsf{Form}}.$

**Theorem 0.7 (injectivity).** Let $c : Q_1 \times \dots \times Q_k \to P,$ with $k \ge 1,$ be a
constructor of an inductive definition in an extension of $\mathbf M.$ Then, with $U_Q$ as in
Theorem 0.6:

$$U_{Q_1} \curlywedge \dots \curlywedge U_{Q_k} \curlywedge Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge Q_1(y_1) \curlywedge \dots \curlywedge Q_k(y_k) \curlywedge c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

*Proof.* By the Constant stipulation of the definition and S2,
$x_1 \cdots x_k \equiv y_1 \cdots y_k.$ By Theorem 0.1, we may add $\epsilon$ at the end of both
sides. Then $U_{Q_1}, \dots, U_{Q_k}$ in turn give $x_j \equiv y_j$ for every $j.$ ∎

In a given extension, the premises $U_{Q_1}, \dots, U_{Q_k}$ are always theorems. For
$\mathsf{Sym},$ this is S2. For the other class marks, we apply Theorem 0.6 to the inductive
definitions of the extension in their order: the premises of each application are conclusions of
earlier ones.

### 0.7.3 Natural numbers

**Theorem 0.8.**

1. (***Number induction***) For every formula $\varphi$:

   $$\varphi[\mathsf 0/n] \curlywedge \bigwedge n : \mathsf N\ \ (\varphi \Rightarrow \varphi[\mathsf S\ n/n]) \Rightarrow \bigwedge n : \mathsf N\ \ \varphi$$

2. $\mathsf S\ n \not\equiv \mathsf 0$
3. $\mathsf S\ m \equiv \mathsf S\ n \Rightarrow m \equiv n$
4. $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow \mathsf N(m + n)$
5. $\mathsf N(\mathsf{len}(x))$

*Proof.*

1. This is structural induction for $\mathsf N,$ whose constructors are $\mathsf 0 : \mathsf N$
   and $\mathsf S : \mathsf N \to \mathsf N.$
2. By distinctness.
3. By (Constant) and S2.
4. Suppose $\mathsf N(m).$ By number induction on $n.$ For $\mathsf 0,$
   $m + \mathsf 0 \equiv m,$ which is a natural number. Suppose $\mathsf N(n)$ and
   $\mathsf N(m + n).$ Then $m + \mathsf S\ n \equiv \mathsf S\ (m + n),$ which is a natural
   number by Formation.
5. By string induction on $x.$ For $\epsilon,$ the length is $\mathsf 0.$ If $z$ is a symbol
   and $\mathsf N(\mathsf{len}(x)),$ then
   $\mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ is a natural number by Formation. ∎

### 0.7.4 Further definitions

**Lemma 0.9 (further definitions).** Every theorem of $\mathbf M(D_1, \dots, D_k)$ is a theorem of
$\mathbf M(D_1, \dots, D_k, D_{k+1}).$

*Proof.* Every formula of the first theory is a formula of the second. So every axiom of the first,
including each case of SI, is an axiom of the second. Every defining stipulation of the first is one
of the second, and the rules are the same. So every proof in the first theory is a proof in the
second. ∎

## 0.8 Strength

How much can the meta-level theories prove about natural numbers? We compare them with ***Heyting
arithmetic***, the usual first-order intuitionistic theory of the natural numbers. We show that an
extension of $\mathbf M$ proves every theorem of Heyting arithmetic, once the theorem is translated
into the language of the extension. We expect that the meta-level theories prove nothing more about
numbers.

**Heyting arithmetic.** Its variables range over the natural numbers only. We write it with marks
that we already have, and with $\cdot$ for multiplication. Its terms are formed from variables and
$\mathsf 0$ with $\mathsf S,$ $+$ and $\cdot,$ where $\mathsf S\ t$ is the ***successor*** of $t,$
the number that follows it. Its formulas are formed from equations $s \equiv t$ between such terms,
with the logical marks. Its rules of logic are those of §0.3, without Stipulation. Its axioms are:

| Axiom | In words |
|---|---|
| $\mathsf S\ n \not\equiv \mathsf 0$ | 0 is not a successor. |
| $\mathsf S\ m \equiv \mathsf S\ n \Rightarrow m \equiv n$ | Numbers with the same successor are the same. |
| $m + \mathsf 0 \equiv m$ and $m + \mathsf S\ n \equiv \mathsf S\ (m + n)$ | How to compute sums |
| $m \cdot \mathsf 0 \equiv \mathsf 0$ and $m \cdot \mathsf S\ n \equiv (m \cdot n) + m$ | How to compute products |
| $\varphi[\mathsf 0/n] \curlywedge \bigwedge n\ (\varphi \Rightarrow \varphi[\mathsf S\ n/n]) \Rightarrow \bigwedge n\ \varphi$ | Induction, for each formula $\varphi$ of Heyting arithmetic |

In terms, $\cdot$ is stronger than $+$ and weaker than concatenation, so $m \cdot \mathsf S\ n$ is
$m \cdot (\mathsf S\ n).$

**Multiplication in an extension.** The arithmetical extension has no mark for multiplication. We
extend it by a definition of the function mark $\cdot,$ of the same form as that of $+.$ Its
(Constructor) stipulations are:

$$\mathsf N(m) \Rightarrow m \cdot \mathsf 0 \equiv \mathsf 0 \qquad\qquad \mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow m \cdot \mathsf S\ n \equiv (m \cdot n) + m$$

**Translation.** The variables of the extension range over all strings, and not only over numbers.
So to translate a formula of Heyting arithmetic, we replace each $\bigwedge n$ by
$\bigwedge n : \mathsf N,$ and each $\bigvee n$ by $\bigvee n : \mathsf N.$ Everything else stays as
it is. For example, the translation of $\bigwedge m \bigwedge n\ \ m + n \equiv n + m$ is:

$$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ m + n \equiv n + m$$

**If a formula without free variables is a theorem of Heyting arithmetic, then its translation is a
theorem of the extension with multiplication.** The formula must not have free variables, because
the translation does not restrict these to numbers. For example, $n + \mathsf 0 \equiv n$ is a
theorem of Heyting arithmetic. But in the extension, it would have to be true for all strings $n,$
and it is not: $\mathsf S + \mathsf 0$ has the value $\epsilon.$

To see that the claim is true, take a proof in Heyting arithmetic, and translate each of its
formulas. In the steps of the proof, formulas can have free variables. There we add the assumption
$\mathsf N(x)$ for each free variable $x.$ The steps of the proof are then justified in the
extension as follows.

- *The axioms.* The first two are parts 2 and 3 of Theorem 0.8. Those for sums and products are the
  (Constructor) stipulations of $+$ and $\cdot,$ with $\mathsf N(m)$ and $\mathsf N(n)$ among the
  assumptions. The translation of induction for $\varphi$ is part 1 of Theorem 0.8 for the
  translation of $\varphi.$
- $\bigwedge$ *introduction and* $\bigvee$ *elimination.* $\bigwedge n : \mathsf N\ \ \varphi$
  stands for $\bigwedge n\ (\mathsf N(n) \Rightarrow \varphi),$ and
  $\bigvee n : \mathsf N\ \ \varphi$ for $\bigvee n\ (\mathsf N(n) \curlywedge \varphi)$ (§0.2.5).
  So both rules allow us to use the assumption $\mathsf N(n)$ that we have added for $n.$
- $\bigwedge$ *elimination and* $\bigvee$ *introduction.* These rules put a term $t$ for $n.$ For
  the same reason, they now also need $\mathsf N(t).$ So we have to show that every term of Heyting
  arithmetic denotes a natural number if its variables do. For $\mathsf 0$ and $\mathsf S\ t,$ this
  is Formation for $\mathsf N.$ For sums, it is part 4 of Theorem 0.8. For products, it is proved
  like part 4, by number induction on $n$: $m \cdot \mathsf 0$ is $\mathsf 0,$ and
  $m \cdot \mathsf S\ n$ is the sum of the natural numbers $m \cdot n$ and $m.$
- *The other rules.* The translation does not change the marks that these rules are about, so the
  same rules apply.

After a step, an assumption $\mathsf N(x)$ may be left over for a variable $x$ that is no longer
free in the conclusion or in the other assumptions. We remove it before the next step: we put
$\mathsf 0$ for $x,$ and $\mathsf N(\mathsf 0)$ is a stipulation. So after each step, there is an
assumption $\mathsf N(x)$ only for the variables $x$ that are free there. Since the theorem has no
free variables, none is left at the end.

**The converse.** We expect that the meta-level theories prove nothing more about numbers: if the
translation of a formula without free variables is a theorem of an extension in which $\cdot$ is
defined in this way, then the formula is a theorem of Heyting arithmetic. To show this, one would
represent each string by a number, and replace statements about strings by statements about the
numbers that represent them. This is not done here.

## Part II. The second layer: sets and functions

## 0.9 What the second layer presupposes

The second layer is needed only to say what formulas mean (§0.10), and to reason about this
(§0.11). In this section, some of the letters of §0.2.2 are used for other things. What each letter
stands for is said where it is used. The second layer speaks of the following.

- ***Sets*** and their ***elements***. An element may belong to several sets. A set $S$ is a
  ***subset*** of a set $A$ if every element of $S$ is an element of $A.$ Two sets are the same if
  they have the same elements.
- ***Functions***. A function $F$ has a set $A$ as its ***domain***, and gives each element $a$ of
  $A$ exactly one ***value*** $F(a).$ If all its values are elements of a set $B,$ it is a function
  from $A$ to $B.$ Two functions are the same if they have the same domain and the same value for
  each element of it. A function may itself be an element of a set.
- The natural numbers of §0.1 form a set $\mathbb N,$ with 0, the function $\mathit{succ}$ from
  $\mathbb N$ to $\mathbb N$ that takes each $k$ to $k + 1,$ and the order $\le.$ For all numbers
  $k$ and $l,$ $k + 1$ is not 0, and $k + 1$ is $l + 1$ only if $k$ is $l.$ Also, $k \le 0$ exactly
  when $k$ is 0, and $k \le l + 1$ exactly when $k \le l$ or $k$ is $l + 1.$ The numbers 0 and 1
  form a set $\lbrace 0, 1 \rbrace.$

**Conditions.** The principles below use ***conditions***. A condition is a string of signs, written
in a small formal language. So the first layer is enough to say what the conditions are. It has
variables of its own, for which we write letters such as $v$ and $w,$ with different letters for
different variables, and it has ***names*** for given elements and sets. An element or a set is
***given*** if it has been obtained before the condition is used. A given function counts as a given
element. A ***term*** is a variable or a name of an element. We write $s, t$ and $u$ for terms, $S$
for a name of a set, and $\varphi$ and $\psi$ for conditions. The conditions are the following:

| Condition | Says that |
|---|---|
| $s = t$ | $s$ and $t$ are the same |
| $s \in S$ | $s$ is an element of $S$ |
| $s \le t$ | $s$ and $t$ are numbers, and $s \le t$ |
| $t(s) = u$ | $t$ is a function, $s$ is in its domain, and its value for $s$ is $u$ |
| $(\varphi \land \psi), (\varphi \lor \psi), \lnot \varphi, (\varphi \to \psi)$ | and, or, not, if … then |
| $\forall v \in S\ \varphi, \exists v \in S\ \varphi$ | for every, or for some, element $v$ of $S,$ $\varphi$ |

The signs $\land, \lor, \lnot, \to, \forall, \exists$ are not marks. Free and bound variables are as
for the formulas of $\mathbf M$ and its extensions (§0.2.4). A condition whose free variables are
among $v$ and $w$ ***holds for*** elements $a$ and $b$ if it is true when $v$ stands for $a$ and $w$
for $b.$

A condition quantifies only over the elements of given sets, never over all sets. Reasoning in this
layer is ***classical***: a condition is true or false once its free variables stand for elements.
The meta-level theories are intuitionistic (§0.3). The classical reasoning of this layer is about
these theories, not in them.

**Principles.** We take as given:

1. ***Function comprehension***. Let $A$ and $B$ be given sets, and $\varphi$ a condition whose
   free variables are among $v$ and $w.$ If, for each element $a$ of $A,$ exactly one element $b$
   of $B$ is such that $\varphi$ holds for $a$ and $b,$ then there is a function $F$ from $A$ to
   $B$ such that $\varphi$ holds for $a$ and $F(a),$ for each element $a$ of $A.$ This is a schema,
   with one principle for each condition, as SI is (§0.4).
2. *Recursion on* $\mathbb N.$ Let $X$ be a set, $E$ an element of $X,$ and $R$ a function from $X$
   to $X.$ Then there is exactly one function $F$ from $\mathbb N$ to $X$ such that $F(0)$ is $E,$
   and $F(k + 1)$ is $R(F(k))$ for every $k.$
3. ***Separation***. If $P$ is a function from a set $A$ to $\lbrace 0, 1 \rbrace,$ then there is a
   subset of $A$ whose elements are exactly the elements $a$ of $A$ with $P(a) = 1.$
4. The symbols form a set, and so do the marks (§0.2.1). There is a function from $\mathbb N$ to the
   set of marks that takes each $k$ to the variable $\mathsf v_k.$ It gives the order of the
   variables, which substitution uses (§0.2.4).
5. For all sets $A$ and $B,$ there is a set $A \cup B$ whose elements are exactly the elements of
   $A$ and the elements of $B.$
6. For all sets $A$ and $B,$ there is a set $B^A$ whose elements are exactly the functions from $A$
   to $B.$
7. For every set $A,$ there is a set $A^\ast$ whose elements are exactly the functions from
   $\lbrace 1, \dots, k \rbrace$ to $A,$ for all numbers $k.$ Here $\lbrace 1, \dots, k \rbrace$ is
   the subset of $\mathbb N$ whose elements are the numbers $i$ with $1 \le i \le k.$ It
   is obtained from the condition $(1 \le v \land v \le k)$ in the way described after this list.

By 1 and 3, each condition $\varphi$ whose free variable is $v$ gives a subset of a given set $A,$
whose elements are those for which $\varphi$ holds. Function comprehension, applied to the condition
$((\varphi \land w = 1) \lor (\lnot \varphi \land w = 0)),$ gives a function $P$ from $A$ to
$\lbrace 0, 1 \rbrace,$ and separation gives the subset. Conversely, for each subset of $A,$ there
is exactly one function from $A$ to $\lbrace 0, 1 \rbrace$ that has the value 1 for its elements,
and 0 for all others. So where we would need a set of all subsets of $A,$ we use the set
$\lbrace 0, 1 \rbrace^A$ of these functions.

Some sets are given, such as $\mathbb N,$ the set of symbols and the set of marks. Every other set
is formed from sets that we already have. In particular, separation only selects elements from a
given set $A,$ and no principle gives a set of all sets.

This avoids ***Russell's paradox***. Suppose that there were a set of all sets, and that we could
select from it the sets that are not elements of themselves. The set of these would be an element of
itself if and only if it is not, which is a contradiction. Here, neither is possible: there is no
set of all sets, and the conditions above cannot say of a variable $v$ that it is not an element of
itself, because in $s \in S,$ $S$ is the name of a given set.

**Sequences, strings and pairs.** A function from $\lbrace 1, \dots, k \rbrace$ to $A$ is a
***finite sequence*** of length $k$ of elements of $A.$ Its value for $i$ is its $i$-th ***entry***.
For $k$ equal to 0, $\lbrace 1, \dots, k \rbrace$ is empty, and the only such function is the
***empty sequence***.

Let $A$ be the set of symbols. A string of length $k$ corresponds to the sequence of length $k$
whose $i$-th entry is the $i$-th symbol of the string. This sequence is an element of $A^\ast.$ The
concatenation of two strings corresponds to the sequence whose entries are those of the first,
followed by those of the second. The same holds for strings of marks. So the two layers speak of the
same strings of symbols and of marks, and we identify each of them with its sequence. In particular,
a symbol, as a string, is the sequence of length 1 whose entry is that symbol (§0.1).

The ***ordered pair*** $(a, b)$ of elements $a$ and $b$ is the sequence of length 2 with the
entries $a$ and $b.$ For sets $A$ and $B,$ the pairs with first entry in $A$ and second entry in
$B$ form a subset $A \times B$ of $(A \cup B)^\ast.$ For a function $F$ from $A \times B,$ we write
$F(a, b)$ for $F((a, b)).$

**Classes.** In this layer, a class is a subset of the set of all strings, which is $A^\ast$ for $A$
the set of symbols. For example, the strings of length 1 form a class. The variables of the
meta-level theories range over strings, and never over classes. Classes are what the class marks
(§0.2.1) denote in an interpretation (§0.10).

**Induction on** $\mathbb N.$ If $P$ is a function from $\mathbb N$ to $\lbrace 0, 1 \rbrace$
with $P(0) = 1,$ and $P(k + 1) = 1$ whenever $P(k) = 1,$ then $P(k) = 1$ for every $k.$

*Proof.*

- By separation, there is a subset $A$ of $\mathbb N$ whose elements are the numbers $k$ with
  $P(k) = 1.$ It contains 0, and with each $k$ it contains $k + 1.$
- By function comprehension with the condition $\mathit{succ}(v) = w,$ there is a function $R$
  from $A$ to $A$ that takes each $k$ to $k + 1.$
- By recursion on $\mathbb N,$ there is a function $G$ from $\mathbb N$ to $A$ with $G(0) = 0,$ and
  $G(k + 1) = R(G(k))$ for every $k.$ All its values are in $A,$ and so in $\mathbb N.$ So $G$ is
  also a function from $\mathbb N$ to $\mathbb N,$ with $G(k + 1) = G(k) + 1$ for every $k.$
- By function comprehension with the condition $v = w,$ there is a function from $\mathbb N$ to
  $\mathbb N$ that takes each $k$ to itself. It has the value 0 for 0, and the value $k + 1$ for
  $k + 1.$
- By the uniqueness in recursion on $\mathbb N,$ with $\mathbb N$ as $X,$ 0 as $E$ and
  $\mathit{succ}$ as $R,$ these two functions are the same. So each $k$ is $G(k),$ which is an
  element of $A.$ That is, $P(k) = 1.$ ∎

**Recursion with the number of the step.** Let $X$ be a set, $E$ an element of $X,$ and $H$ a
function from $\mathbb N \times X$ to $X.$ Then there is exactly one function $F$ from
$\mathbb N$ to $X$ such that $F(0)$ is $E,$ and $F(k + 1)$ is $H(k, F(k))$ for every $k.$

*Proof.*

- *Existence.* By function comprehension, there is a function from $\mathbb N \times X$ to
  $\mathbb N \times X$ that takes each pair $(k, Y)$ to $(k + 1, H(k, Y)).$ (The conditions used
  in this proof can be written in the language of conditions, but they are long, so we do not
  write them out.) Recursion on $\mathbb N,$ applied to this function and the pair $(0, E),$ gives
  a function $G$ from $\mathbb N$ to $\mathbb N \times X$ with $G(0) = (0, E),$ and
  $G(k + 1) = (j + 1, H(j, Y))$ whenever $G(k) = (j, Y).$
  - By function comprehension, there is a function from $\mathbb N$ to $\mathbb N$ that takes each
    $k$ to the first entry of $G(k).$ It has the value 0 for 0, and the value $j + 1$ for $k + 1$
    whenever its value for $k$ is $j.$ By the uniqueness in recursion on $\mathbb N,$ as in the
    proof of induction, it takes each $k$ to itself. By function comprehension, there is also a
    function $F$ from $\mathbb N$ to $X$ that takes each $k$ to the second entry of $G(k).$ So
    $G(k) = (k, F(k))$ for every $k.$
  - Then $F(0)$ is $E,$ and $G(k + 1)$ is $(k + 1, H(k, F(k))).$ So $F(k + 1)$ is $H(k, F(k)).$
- *Uniqueness.* If $F'$ also has the two properties, then the function that takes each $k$ to
  $(k, F'(k))$ has the properties of $G.$ By the uniqueness in recursion on $\mathbb N,$ it is $G.$
  So $F'$ is $F.$ ∎

**How §0.10 and §0.11 use recursion and induction.** The number $k$ is often the length of a string,
the number of logical marks in a formula, or the number of applications of rules in a proof. Both
methods may then use all smaller numbers, and not only the one before:

- A proof by induction may suppose that the statement is true for all smaller numbers. This is
  induction for the statement that $P(l) = 1$ for every $l \le k.$
- A definition by recursion may use the values for all smaller numbers. For example, the value of a
  term (§0.10) is defined from the values of its parts, which are shorter. Let $X$ be the set of the
  functions that give a string to each pair of a term and an assignment, and let $F(k)$ be the
  element of $X$ that gives every term of length at most $k$ its value, and every longer term the
  value $\epsilon.$ Then $F(k + 1)$ is obtained from $k$ and $F(k),$ so this is recursion with the
  number of the step.

The other definitions by recursion are obtained in the same way. For the truth of formulas (§0.10),
$k$ is the number of logical marks, and $F(k)$ is a function to $\lbrace 0, 1 \rbrace$: it gives 1
to a formula with at most $k$ logical marks and an assignment under which it is true, and 0 to all
other pairs of a formula and an assignment. In the proof of Theorem 0.12, $k$ is the length of a
string. There, $F(k)$ says which strings of length at most $k$ belong to the classes that are being
defined, or which values the functions that are being defined have for last arguments of length at
most $k.$

**Sources.** The second layer is a light version of the ***elementary theory of the category of
sets*** (ETCS) of Lawvere. As in ETCS, functions are central, subsets correspond to functions into
a two-element set, and the natural numbers are given by recursion: recursion on $\mathbb N$ is
Leinster's Axiom 9. Unlike ETCS, membership is primitive, and an element may belong to several
sets. In ETCS, an element of a set is a function into it from a one-element set, and subsets are
described by one-to-one functions. ETCS also takes only particular functions as given, in place of
function comprehension ([Appendix 0.A](00a-two-layers.md) outlines this alternative), and it
includes the axiom of choice, which we do not need. Leinster gives a short and readable account.

- F. William Lawvere, "An elementary theory of the category of sets", *Proceedings of the National
  Academy of Sciences of the USA* 52 (1964), 1506–1511. A long version, with commentary by Colin
  McLarty and the author, is in *Reprints in Theory and Applications of Categories* 11 (2005),
  1–35: [free PDF](https://tac.mta.ca/tac/reprints/articles/11/tr11.pdf).
- Tom Leinster, "Rethinking set theory", *American Mathematical Monthly* 121 (2014), 403–415:
  [arXiv:1212.6543](https://arxiv.org/abs/1212.6543), with a
  [free PDF](https://arxiv.org/pdf/1212.6543).

## 0.10 Interpretations

An ***interpretation*** says what each mark of the vocabulary denotes: a string for each constant, a
function on strings for each function mark, with as many arguments as its arity, and a class for
each class mark. Once each variable is also given a string, this determines which string each term
denotes, and whether each formula is true.

An ***assignment*** $\rho$ gives a string $\rho(x)$ to each variable $x.$ The assignment $\rho[a/x]$
gives $a$ to $x,$ and agrees with $\rho$ on all other variables. The letter $\rho,$ which ranges
over assignments, and the notation $\mathrm{val}(t, \rho)$ below belong to this description, and not
to the languages of the meta-level theories (§0.2.2).

**Terms.** The ***value of a term*** $t$ under $\rho$ is a string, written $\mathrm{val}(t, \rho)$:

| Term | Value |
|---|---|
| $x$ | $\rho(x)$ |
| $c$ | what $c$ denotes |
| $f(t_1, \dots, t_k)$ | the function that $f$ denotes, applied to $\mathrm{val}(t_1, \rho), \dots, \mathrm{val}(t_k, \rho)$ |

A term without variables is called ***closed***. Its value does not depend on $\rho.$ For
example, $\epsilon\ \epsilon$ and $\epsilon$ are different closed terms with the same value.

**Formulas.** The table defines when a formula is ***true*** under $\rho$:

| Formula | True under $\rho$ if and only if |
|---|---|
| $s \equiv t$ | $\mathrm{val}(s, \rho)$ and $\mathrm{val}(t, \rho)$ are the same string |
| $P(t)$ | $\mathrm{val}(t, \rho)$ belongs to the class that $P$ denotes |
| $\sharp$ | ($\sharp$ is never true) |
| $\varphi \curlywedge \psi$ | $\varphi$ is true under $\rho,$ and $\psi$ is true under $\rho$ |
| $\varphi \curlyvee \psi$ | $\varphi$ is true under $\rho,$ or $\psi$ is true under $\rho$ |
| $\varphi \Rightarrow \psi$ | if $\varphi$ is true under $\rho,$ then $\psi$ is true under $\rho$ |
| $\bigwedge x\ \varphi$ | for every string $a,$ $\varphi$ is true under $\rho[a/x]$ |
| $\bigvee x\ \varphi$ | for some string $a,$ $\varphi$ is true under $\rho[a/x]$ |

The table for terms defines values by recursion on the length of the term. The table for formulas
defines truth by recursion on the number of logical marks in the formula. A formula is ***true in an
interpretation*** if it is true under every assignment.

Reasoning in the second layer is classical. So every formula
$\varphi \curlyvee \sim\negthinspace\varphi$ is true in every interpretation. This does not make all
these formulas theorems of the meta-level theories. Their rules are intuitionistic (§0.3), and not
every true formula can be proved by them.

**The intended interpretation.** $\mathbf M$ and each of its extensions have an ***intended
interpretation***. It is fixed in three steps:

- The marks of the basic vocabulary denote what §0.2.1 says.
- Each constant added by a definition denotes a symbol, and different constants denote different
  symbols, as the defining stipulations (Constant) and (Difference) require (§0.5.1). Which symbols
  these are is left open. We suppose that they have been chosen.
- The class marks and function marks added by definitions denote the classes and functions for which
  all defining stipulations are true. There is exactly one such class for each of these class marks,
  and exactly one such function for each of these function marks (Theorem 0.12).

For example, $\mathsf N$ denotes the class of the strings in which any number of symbols
$\mathsf S,$ possibly none, is followed by the symbol $\mathsf 0.$ The function that $+$ denotes
takes the strings that represent $k$ and $l$ (§0.5.1) to the string that represents $k + l.$ If one
of its arguments does not belong to the class, its value is $\epsilon.$

If $T$ is $\mathbf M$ or an extension of $\mathbf M,$ then every theorem of $T$ is true in the
intended interpretation of $T$ (Lemma 0.11).

The interpretation explains why we choose the axioms that we do, but it is not part of
$\mathbf M$ or of its extensions: a proof (§0.3) uses only axioms, defining stipulations and rules.

## 0.11 Soundness, interpretation and consistency

The theorems of this section are about $\mathbf M$ and its extensions. Their proofs are not proofs
in these theories. They use the second layer (§0.9): sets, functions and classical reasoning.
For strings $a$ and $b,$ we write $a\ b$ for their concatenation. Where a statement in
this section speaks of the axioms, the defining stipulations or the theorems, it speaks of every
instance of their schemas (§0.6.2). The proofs are written with the schematic letters, and so they
check an arbitrary instance.

**Lemma 0.10 (substitution).** Let an interpretation be given. Let $\rho$ be an assignment, $t$ a
term, and $\rho'$ the assignment $\rho[a/x],$ where $a$ is $\mathrm{val}(t, \rho).$ Then:

1. $\mathrm{val}(s[t/x], \rho)$ is $\mathrm{val}(s, \rho').$
2. $\varphi[t/x]$ is true under $\rho$ if and only if $\varphi$ is true under $\rho'.$

*Proof.* The value of a term and the truth of a formula depend only on what the assignment gives
to their free variables. This is clear from the tables in §0.10.

Part 1 is clear from the table for terms. Part 2 is proved by induction on the number of logical
marks in $\varphi.$ If $\varphi$ is $s \equiv t'$ or $P(s),$ it follows from part 1. If $\varphi$
is $\sharp,$ then so is $\varphi[t/x],$ and $\sharp$ is never true. If $\varphi$ is formed by
$\curlywedge,$ $\curlyvee$ or $\Rightarrow,$ it follows from the induction hypothesis for the
parts. If $x$ is not free in $\varphi,$ then $\varphi[t/x]$ is $\varphi,$ and $\rho'$
differs from $\rho$ only for $x.$ There remains the case that $\varphi$ is $\bigwedge y\ \psi,$
where $x$ is free in $\psi.$ For $\bigvee,$ replace "every" by "some".

- $y$ is not free in $t.$ Then $\bigwedge y\ \psi[t/x]$ is true under $\rho$ if and only if, for
  every string $b,$ $\psi[t/x]$ is true under $\rho[b/y].$ The value of $t$ under $\rho[b/y]$ is
  still $a,$ and $\rho[b/y][a/x]$ is $\rho'[b/y].$ So, by the induction hypothesis, this means that
  $\psi$ is true under $\rho'[b/y]$ for every $b.$
- $y$ is free in $t.$ Then $\varphi[t/x]$ is $\bigwedge z\ \psi[z/y][t/x],$ where $z$
  occurs neither in $\psi$ nor in $t.$ So $z$ is not $x,$ because $x$ occurs in $\psi.$ The formula
  $\varphi[t/x]$ is true under $\rho$ if and only if, for every string
  $b,$ $\psi[z/y][t/x]$ is true under $\rho[b/z].$ The value of $t$ under $\rho[b/z]$ is still $a.$
  By the induction hypothesis for $\psi[z/y],$ which has as many logical marks as $\psi,$ this means
  that $\psi[z/y]$ is true under $\rho[b/z][a/x].$ The value of $z$ under this assignment is $b.$ By
  the induction hypothesis for $\psi,$ it means that $\psi$ is true under $\rho[b/z][a/x][b/y].$
  Since $z$ does not occur in $\psi,$ it means that $\psi$ is true under $\rho'[b/y].$ ∎

**Lemma 0.11 (soundness).** Let an interpretation of an extension of $\mathbf M$ be given in which
all axioms and all defining stipulations are true. If $\Gamma \vdash \varphi,$ then $\varphi$ is
true under every assignment under which all formulas of $\Gamma$ are true. In particular, all
theorems are true.

*Proof.* By induction on the number of applications of rules. We check that each rule of §0.3
preserves the property. For Assumption, Weakening, Axiom and Stipulation, this is clear. For the
rules for $\sharp,$ $\curlywedge,$ $\curlyvee$ and $\Rightarrow,$ and for Reflexivity, it follows
directly from the table in §0.10. For the others, let $\rho$ be an assignment under which all
formulas of $\Gamma$ are true.

- $\bigwedge$ introduction. Let $a$ be any string. Since $x$ is not free in $\Gamma,$ all formulas
  of $\Gamma$ are true under $\rho[a/x].$ So $\varphi$ is true under $\rho[a/x].$
- $\bigwedge$ elimination. $\varphi$ is true under $\rho[a/x]$ for every string $a,$ in particular
  for $\mathrm{val}(t, \rho).$ By Lemma 0.10, $\varphi[t/x]$ is true under $\rho.$
- $\bigvee$ introduction. By Lemma 0.10, $\varphi$ is true under $\rho[a/x],$ where $a$ is
  $\mathrm{val}(t, \rho).$
- $\bigvee$ elimination. There is a string $a$ such that $\varphi$ is true under $\rho[a/x].$ Since
  $x$ is not free in $\Gamma,$ all formulas of $\Gamma, \varphi$ are true under $\rho[a/x].$ So
  $\chi$ is true under $\rho[a/x],$ and, since $x$ is not free in $\chi,$ also under $\rho.$
- Substitutivity. $s$ and $t$ have the same value $a$ under $\rho.$ By Lemma 0.10, both
  $\varphi[s/x]$ and $\varphi[t/x]$ are true under $\rho$ if and only if $\varphi$ is true under
  $\rho[a/x].$ ∎

**Theorem 0.12 (interpretation).** Let an extension of $\mathbf M$ be given. Let a symbol be given
for each of its constants other than $\epsilon,$ and let different constants have different
symbols. Then there is exactly one interpretation such that

- $\epsilon,$ $\ast$ and $\mathsf{Sym}$ denote what §0.2.1 says,
- every other constant denotes its symbol, and
- all axioms and all defining stipulations are true.

*Proof.* It remains to show that the axioms and the defining stipulations determine what
$\mathsf{cond},$ the class marks other than $\mathsf{Sym},$ and the other function marks except
$\ast$ denote: for each of them, exactly one class or function makes them true. We write $c$ also
for the symbol that a constant $c$ denotes.

*The fundamental axioms* (S1 to S4 and SI) are true, whatever these marks denote. For S1 to S4,
this is clear from what strings are, and from the fact that any two symbols can be told apart. For
SI, let $\rho$ be an assignment under which the two premises are true. We show, by induction on
the length of $a,$ that $\varphi$ is true under $\rho[a/x]$ for every string $a.$ So
$\bigwedge x\ \varphi$ is true under $\rho.$

- If $a$ is empty, this is the first premise, by Lemma 0.10.
- Otherwise, $a$ is $b\ a',$ where $b$ is a symbol. By the induction hypothesis, $\varphi$ is true
  under $\rho[a'/x].$ Since $z$ is not free in $\varphi,$ it is also true under $\rho[b/z][a'/x].$
  So by the second premise, $\varphi[z\ x/x]$ is true under $\rho[b/z][a'/x].$ The value of
  $z\ x$ under this assignment is $a.$ By Lemma 0.10, $\varphi$ is true under $\rho[b/z][a/x],$ and
  so under $\rho[a/x].$

*The axioms for* $\mathsf{cond}.$ Any two strings are the same or not. So Ca and Cb say exactly
what the value is, for all arguments.

*Definitions.* We go through the definitions in their order. Suppose that it has been shown for all
earlier marks that what they denote exists and is determined.

*An inductive definition.* (Constant) is true, because every constant other than $\epsilon$
denotes a symbol, and (Difference), because different constants have different symbols. Formation
and Exhaustion are true if and only if the classes that $P_1, \dots, P_r$ denote satisfy the
following condition, for each $i$ and each string $a$:

> $a$ belongs to the class of $P_i$ if and only if there are a constructor
> $c : Q_1 \times \dots \times Q_k \to P_i$ and strings $a_1, \dots, a_k,$ such that $a$ is
> $c\ a_1 \cdots a_k,$ and each $a_j$ belongs to the class of $Q_j.$

Formation is the part from right to left, and Exhaustion the part from left to right. Each $a_j$ is
shorter than $a,$ because $c$ is a symbol. So the condition says whether $a$ belongs to the class of
$P_i$ as soon as this is settled for all shorter strings and all of $P_1, \dots, P_r.$ Hence there
are classes that satisfy the condition, by recursion on the length of $a$ (§0.9), and only one for
each $P_i,$ by induction on the length of $a.$

*Function definitions.* The class marks in $\delta$ and $\delta_i$ are earlier ones. So for any
given parameters, it is settled whether $\delta$ or $\delta_i$ is true. If it is left out, it counts
as true. For each form, we show that for any given arguments exactly one stipulation applies, and
which value it requires. At the end, we conclude that there is exactly one such function for each
new function mark.

*An explicit definition.* If $\delta$ is true, only (Explicit) applies, and says that the value of
$f$ is that of $e.$ Otherwise, only (Outside) applies, and the value is $\epsilon.$

*A recursion on strings.* We show by induction on the length of $a$ that the stipulations
determine the value of $f$ with the last argument $a,$ whatever the other arguments are. These
other arguments are given to $\vec y$ in what follows.

- If $\delta$ is not true, only (Outside) applies, and the value is $\epsilon.$
- If $\delta$ is true and $a$ is empty, only (Empty) applies. It says that the value is that of
  $e_0.$
- Otherwise, $\delta$ is true, and $a$ is $b\ a'$ in exactly one way, where $b$ is a symbol. Only
  (Symbol) applies. It says that the value is that of $e_1$ when $z$ is given $b,$ and $x$ is
  given $a'.$ Every recursive call in $e_1$ has $x$ as its last argument. Since $a'$ is shorter
  than $a,$ the value of the call is known by the induction hypothesis, whatever its other
  arguments are. So the value of $e_1$ is determined, working from the innermost recursive calls
  outwards.

*A structural recursion.* We show the same, by induction on the length of the last argument $a,$ for
all the functions that the new function marks denote together. Either $a$ belongs to the class of
$P_i$ or it does not.

- If $\delta_i$ is not true, then (Constructor) does not apply. So only (Outside) applies, and the
  value is $\epsilon.$
- If $a$ does not belong to the class, then (Constructor) does not apply either, because by
  Formation a string $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j,$ does
  belong to it. So only (Outside) applies, and the value is $\epsilon.$
- If $\delta_i$ is true and $a$ belongs to the class, then (Outside) does not apply. By Exhaustion,
  $a$ is $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j.$ Here $c$ and
  $a_1, \dots, a_k$ are determined by $a,$ as Theorems 0.5 and 0.7 say. These are theorems of the
  extension by the definitions before this one. So are the premises $U_Q$ that Theorem 0.7 needs, as
  explained after that theorem. All axioms and defining stipulations of this extension are true. So
  Lemma 0.11 applies to it, and these theorems are true. Hence (Constructor) applies in exactly one
  way. It says that the value is that of $e_c$ when $x_1, \dots, x_k$ are given $a_1, \dots, a_k.$
  Every recursive call in $e_c$ has some $x_j$ as its last argument, and $a_j$ is shorter than $a.$
  So its value is known by the induction hypothesis, and the value of $e_c$ is determined as before.

*Existence and uniqueness of the functions.* The stipulations of a function definition are true if
and only if the value for each choice of arguments is the one that we have just found.

- In an explicit definition, this value is described directly, by $\delta$ and $e.$ So there is
  exactly one function with these values, by function comprehension (§0.9).
- In the two forms of recursion, the value for a last argument $a$ is described from values for last
  arguments that are shorter than $a.$ So there are functions with these values, by recursion on the
  length of the last argument (§0.9). There is only one for each new function mark, by the induction
  above. ∎

**Corollary 0.13 (consistency).** $\sharp$ is not a theorem of $\mathbf M,$ nor of any extension of
$\mathbf M.$

*Proof.* Let an extension of $\mathbf M$ be given, possibly $\mathbf M$ itself. Choose a different
symbol for each of its constants other than $\epsilon.$ By Theorem 0.12, the extension has an
interpretation in which all its axioms and defining stipulations are true. By Lemma 0.11, all its
theorems are true in this interpretation. But $\sharp$ is never true. ∎

**Remarks.**

- Theorem 0.12 justifies the definitions of §0.5. The defining stipulations of an extension can all
  be true together. Once the symbols for the constants are chosen, there is exactly one class for
  each new class mark, and exactly one function for each new function mark, for which they are true.
- It does not depend on the choice of the symbols which formulas are true, as long as different
  constants have different symbols. Another choice only exchanges some symbols for others in all
  strings.
- By definition, the variables range over all strings, and over nothing else. The axioms cannot
  enforce this. If variables may range over other objects than strings, there are further
  interpretations in which all axioms and defining stipulations are true.
- Corollary 0.13 is a statement about provability. By coding formulas and proofs as strings
  (§0.6.2), it can also be stated in an extension of $\mathbf M.$ But by Gödel's second
  incompleteness theorem, an extension in which $+$ and $\cdot$ are defined (§0.8) cannot prove its
  own consistency.
