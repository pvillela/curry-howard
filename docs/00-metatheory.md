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
  example, for a string of signs $a,$ the notation $a^k$ stands for $a$ if $k$ is 1, and $a^{k+1}$
  stands for the concatenation of $a^k$ and $a.$ For $k$ equal to 3, we get first $a,$ then
  $a\ a,$ and then $a\ a\ a.$ In the same way, for any given $k,$ the notation stands for one
  definite string of signs.
- ***Induction*** proves a statement about every number $k.$ We prove it for a first case, and we
  prove that if it is true for $k,$ then it is true for $k + 1.$ If the first case is 1, then for
  $k$ equal to 3, we get the statement for 1, then for 2, and then for 3. In the same way, we get
  it for any given $k.$ An example is the lemma on regrouping (Lemma 0.4, §0.6.1.4). What is
  supposed for $k$ is called the ***induction hypothesis***.

Both can also go back further than to the number before.

- In the step of an induction, we may suppose the statement for all numbers from the first case up to
  $k,$ and not only for $k.$ This is induction for the statement "it is true for all numbers up to
  $k$". So a proof by induction on the length of a string of signs may suppose the statement for all
  shorter strings of signs. An example is the proof of Lemma 0.1 (§0.2.6).
- In the same way, a recursion may use what has been fixed for all smaller numbers. For example,
  substitution in a formula is defined from substitution in its parts, which are shorter (§0.2.6).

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

The section has six parts: marks (§0.2.1), schematic letters (§0.2.2), terms and formulas (§0.2.3),
abbreviations (§0.2.4), notations with dots (§0.2.5), and free variables and substitution (§0.2.6).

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

A schematic letter with an index or a prime, such as $t_1,$ $\varphi_i$ or $u',$ ranges over the
same things as the letter itself.

**Definition 0.1 (schema, instance).** A string of signs written with schematic letters is a
***schema***. Each choice of what its letters stand for gives an ***instance*** of it. A schema is
not itself a formula of $\mathbf M$ or of one of its extensions, because the letters are not marks.
For example, $(\varphi \Rightarrow \psi)$ is a schema, with one instance for each choice of two
formulas $\varphi$ and $\psi.$ Likewise, $x \equiv y$ is a schema, and $\mathsf v_0 \equiv \mathsf v_1$
is one of its instances. By the convention below, $x$ and $y$ are different variables.

**Same or different.** Letters for variables that differ in the letter, the index or the prime stand
for different variables: $x,$ $y,$ $x_1$ and $x_2$ are four variables. There is one exception: a
letter that is defined as a particular variable, such as $z$ in §0.2.6. Whether it differs from
another variable must then be shown, as in the proof of Lemma 0.17. Other schematic letters may
stand for the same thing. For example, $s$ and $t$ may be the same term, and $Q_1$ and $Q_2$ the
same class mark. Where they must differ, this is said, as for $c$ and $d$ in Theorem 0.11.

**Telling letters from marks.** Marks are printed in sans-serif type, such as $\mathsf{Sym},$
$\mathsf{cond},$ $\mathsf v_0$ and $\mathsf N,$ or are special signs, such as $\ast,$ $\equiv$ and
$\curlywedge.$ Schematic letters are printed in italic, such as $x,$ $t$ and $P,$ or are Greek
letters, such as $\varphi$ and $\Gamma.$ For example, $\mathsf p$ (sans-serif) is a constant of
§0.5.1, while $p$ (italic) is a schematic letter for numbers. The notations $\varphi[t/x]$
(§0.2.6) and $\Gamma \vdash \varphi$ (§0.3) also belong to the description, and not to the
languages of the meta-level theories.

**Lists.** A ***list*** is a finite sequence of things of one kind (terms, variables or formulas),
written with one schematic letter and the indices $1, \dots, k$: for example, $t_1, \dots, t_k$ is
a list of $k$ terms. Like the strings of signs of §0.1, lists belong to the description. The number
$k$ is the length of the list. It may be 0 only where this is said. Written out,
$t_1, \dots, t_k$ is the terms one after the other, separated by commas. For $k$ equal to 0, it is
nothing. Other notations for lists are defined in §0.2.5.

### 0.2.3 Terms and formulas

Terms and formulas are formed by the following rules. The sign $::=$ is read "has one of
the forms", and $\mid$ separates the forms. Each schematic letter may be replaced by anything
that it ranges over. The terms and formulas used must already be formed.

$$t ::= x \mid c \mid f(t_1, \dots, t_k) \qquad (f \text{ of arity } k)$$

$$\varphi ::= s \equiv t \mid P(t) \mid \sharp \mid (\varphi \curlywedge \psi) \mid (\varphi \curlyvee \psi) \mid (\varphi \Rightarrow \psi) \mid \bigwedge x\ \varphi \mid \bigvee x\ \varphi$$

Here $t_1, \dots, t_k$ is a list of $k$ terms (§0.2.2). For example, $\mathsf{Sym}(\mathsf v_0)$ is
a formula by the second form, and so $\bigwedge \mathsf v_0\ \mathsf{Sym}(\mathsf v_0)$ is a formula
by the form before the last.

**Reading a string of marks.** The following steps decide whether a given string of marks is a term
or a formula, and find its parts. This matters for two reasons. The first layer has no sets, so the
formulas exist only through such a procedure. And proofs are checked by inspecting their formulas
(§0.3), which presupposes that formulas can be recognized.

- *The first mark decides the form.*
  - For a term: a variable or a constant must be the whole string. A function mark $f$ begins the
    form $f(\dots).$
  - For a formula: a class mark $P$ begins $P(\dots).$ The mark $\sharp$ must be the whole string.
    An opening parenthesis begins one of $(\varphi \curlywedge \psi),$ $(\varphi \curlyvee \psi)$
    and $(\varphi \Rightarrow \psi).$ A quantifier begins a quantified formula. Any other first mark
    (a variable, a constant or a function mark) can only begin $s \equiv t.$
- *Counting parentheses finds the parts.* The ***depth*** of a mark in a string is the number of
  opening parentheses before it, minus the number of closing ones.
  - In $f(t_1, \dots, t_k),$ the commas between the $t_j$ are those at depth 1. Commas inside a
    $t_j$ are deeper.
  - In the three forms with two formulas, the mark between $\varphi$ and $\psi$ is the only
    $\curlywedge,$ $\curlyvee$ or $\Rightarrow$ at depth 1. Every such mark inside $\varphi$ or
    $\psi$ comes with its own pair of parentheses, and so is deeper.
  - In $s \equiv t,$ the mark $\equiv$ is the only one in the string, since terms contain no
    $\equiv.$
  - In $\bigwedge x\ \varphi$ and $\bigvee x\ \varphi,$ the variable is the second mark, and
    $\varphi$ is the rest.
- *Repeat on the parts.* Each part is shorter than the whole, so the procedure ends.

At each stage, only one form and one way of splitting are possible. So every term and formula is
formed in exactly one way. This is called ***unique reading***. It is what makes definitions by the
form of a formula possible, such as those of free variables and substitution (§0.2.6): for each
formula, exactly one clause applies, with one choice of parts. The facts about depth used above
(the parentheses of every term and formula are balanced, and the parts lie at the depths stated)
are proved by induction on the length of the term or formula (§0.1).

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

### 0.2.4 Abbreviations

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

| Written | With its parentheses restored | Not |
|---|---|---|
| $s\ t + e$ | $((s\ t) + e)$ | $(s\ (t + e))$ |
| $\varphi \curlywedge \psi \Rightarrow \chi$ | $((\varphi \curlywedge \psi) \Rightarrow \chi)$ | $(\varphi \curlywedge (\psi \Rightarrow \chi))$ |
| $\bigwedge x\ \varphi \curlywedge \psi$ | $(\bigwedge x\ \varphi \curlywedge \psi)$ | $\bigwedge x\ (\varphi \curlywedge \psi)$ |
| $\sim\negthinspace\varphi \curlyvee \psi$ | $(\sim\negthinspace\varphi \curlyvee \psi)$ | $\sim\negthinspace(\varphi \curlyvee \psi)$ |

$\varphi \curlywedge \psi \curlywedge \chi$ stands for
$(\varphi \curlywedge \psi) \curlywedge \chi,$ and likewise for $\curlyvee.$ In the same way,
$t_1\ t_2\ t_3$ stands for $(t_1\ t_2)\ t_3,$ and $t_1 + t_2 + t_3$ for $(t_1 + t_2) + t_3.$

### 0.2.5 Notations with dots

The letters that range over numbers give the lengths of lists (§0.2.2), and positions in them. A
notation with dots stands for one string of marks once these numbers are chosen. It is defined by
recursion on $k$ (§0.1). The last column writes every parenthesis, without the conventions of
§0.2.4:

| Notation | Smallest case | From $k$ to $k + 1$ | For $k = 3,$ with all parentheses |
|---|---|---|---|
| $\bigwedge x_1 \cdots \bigwedge x_k\ \varphi$ | $k = 0$: $\varphi$ | $\varphi$ replaced by $\bigwedge x_{k+1}\ \varphi$ | $\bigwedge x_1 \bigwedge x_2 \bigwedge x_3\ \varphi$ |
| $\bigvee x_1 \cdots \bigvee x_k\ \varphi$ | $k = 0$: $\varphi$ | $\varphi$ replaced by $\bigvee x_{k+1}\ \varphi$ | $\bigvee x_1 \bigvee x_2 \bigvee x_3\ \varphi$ |
| $x_1 \cdots x_k$ | $k = 1$: $x_1$ | $(x_1 \cdots x_k)\ x_{k+1}$ | $\ast(\ast(x_1, x_2), x_3)$ |
| $\varphi_1 \curlywedge \dots \curlywedge \varphi_k$ | $k = 1$: $\varphi_1$ | $(\varphi_1 \curlywedge \dots \curlywedge \varphi_k) \curlywedge \varphi_{k+1}$ | $((\varphi_1 \curlywedge \varphi_2) \curlywedge \varphi_3)$ |
| $\varphi_1 \curlyvee \dots \curlyvee \varphi_k$ | $k = 1$: $\varphi_1$ | $(\varphi_1 \curlyvee \dots \curlyvee \varphi_k) \curlyvee \varphi_{k+1}$ | $((\varphi_1 \curlyvee \varphi_2) \curlyvee \varphi_3)$ |

For example, for $k$ equal to 2, with the abbreviations of §0.2.4, the notations stand for
$\bigwedge x_1 \bigwedge x_2\ \varphi,$ $\bigvee x_1 \bigvee x_2\ \varphi,$ $x_1\ x_2,$
$\varphi_1 \curlywedge \varphi_2$ and $\varphi_1 \curlyvee \varphi_2.$ The same notations are used
with other letters, and for lists that begin at another position, such as $x_j \cdots x_k.$

**Lists made of parts.** A list may be written as several parts in a row, such as
$c, x_1, \dots, x_k$ or $\varphi_1, \dots, \varphi_k, \psi.$ It is then the list of the members of
the parts, in that order, numbered again from 1. A notation with dots for such a list means that
notation for the renumbered list. For example, $c\ x_1 \cdots x_k$ is $u_1 \cdots u_{k+1},$ where
$u_1$ is $c$ and $u_{j+1}$ is $x_j.$ So it is $c$ if $k$ is 0, and $(c\ x_1)\ x_2$ if $k$ is 2.
Likewise, $\varphi_1 \curlywedge \dots \curlywedge \varphi_k \curlywedge \psi$ is $\psi$ if $k$ is 0,
and $(\varphi_1 \curlywedge \varphi_2) \curlywedge \psi$ if $k$ is 2.

**No premises.** The formula $\varphi_1 \curlywedge \dots \curlywedge \varphi_k \Rightarrow \psi$
with $k$ equal to 0 is $\psi.$ Apart from this case and lists made of parts, concatenation and
$\curlywedge$ are used only with lists of length at least 1.

A formula of a meta-level theory never contains a letter such as $k.$ Once the numbers are chosen,
a notation with dots stands for the string of marks that its recursive definition produces.

### 0.2.6 Free variables and substitution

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

Two facts about substitution are used later. They are proved by induction on the length of the
formula (§0.1), and belong to the description.

**Lemma 0.1 (substituting variables).** Let $\varphi$ be a formula, and $x$ a variable.

1. $\varphi[x/x]$ is $\varphi.$
2. If $z$ is a variable that does not occur in $\varphi,$ then $\varphi[z/x][x/z]$ is $\varphi.$

*Proof.* By induction on the length of $\varphi.$ For terms, both parts are clear: a variable
replaced by itself gives the same term, and if $z$ does not occur in $s,$ replacing $x$ by $z$ and
then $z$ by $x$ gives $s$ back.

1. If $x$ is not free in $\varphi,$ then $\varphi[x/x]$ is $\varphi$ by definition. Otherwise, by
   the form of $\varphi$:
   1. $\varphi$ begins with no quantifier. The substitution is carried out in each part, and each
      part stays the same, for terms as just said, and for formulas by the induction hypothesis.
   2. $\varphi$ is $\bigwedge y\ \psi.$ Since $x$ is free in $\varphi,$ $y$ is not $x,$ and so $y$
      is not free in the term $x.$ So $\varphi[x/x]$ is $\bigwedge y\ \psi[x/x],$ which is
      $\varphi$ by the induction hypothesis. The same holds for $\bigvee.$
2. If $x$ is not free in $\varphi,$ then $\varphi[z/x]$ is $\varphi.$ Since $z$ does not occur in
   $\varphi,$ it is not free in it either, and so $\varphi[x/z]$ is $\varphi.$ Otherwise, by the
   form of $\varphi$:
   1. $\varphi$ begins with no quantifier. The two substitutions are carried out in each part, and
      give the part back, for terms as just said, and for formulas by the induction hypothesis.
   2. $\varphi$ is $\bigwedge y\ \psi.$ Then $y$ is not $x,$ as in part 1, and $y$ is not $z,$
      since $z$ does not occur in $\varphi.$ So $y$ is free neither in $z$ nor in $x,$ and the
      third clause of substitution never applies. Hence $\varphi[z/x][x/z]$ is
      $\bigwedge y\ \psi[z/x][x/z],$ which is $\varphi$ by the induction hypothesis. The same holds
      for $\bigvee.$ ∎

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

The section has three parts: the rules (§0.3.1), derived rules for equality (§0.3.2), and the kinds
of proof that must be kept apart (§0.3.3).

### 0.3.1 The rules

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

Assumption, Axiom, Stipulation and Reflexivity have no premise of the form $\Gamma \vdash \psi.$
Axiom, Stipulation and Reflexivity are stated for any $\Gamma.$ Stating them for the empty list
alone would give the same theorems, by Weakening.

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

### 0.3.2 Derived rules for equality

In the proofs of Lemmas 0.2 and 0.3, each step states what is provable. The brackets after it name
the rule, and the earlier steps that it uses.

**Lemma 0.2 (symmetry and transitivity).** In $\mathbf M$ and in each of its extensions:

1. If $\Gamma \vdash s \equiv t,$ then $\Gamma \vdash t \equiv s.$
2. If $\Gamma \vdash e \equiv s$ and $\Gamma \vdash s \equiv t,$ then $\Gamma \vdash e \equiv t.$
3. If $\Gamma \vdash s \not\equiv t,$ then $\Gamma \vdash t \not\equiv s.$

*Proof.*

1. Choose a variable $x$ that does not occur in $s,$ and let $\varphi$ be $x \equiv s.$ Then
   $\varphi[s/x]$ is $s \equiv s,$ and $\varphi[t/x]$ is $t \equiv s.$
   1. $\Gamma \vdash s \equiv s$ [Reflexivity].
   2. $\Gamma \vdash t \equiv s$ [Substitutivity, from $\Gamma \vdash s \equiv t$ and 1.1].
2. Choose a variable $x$ that does not occur in $e,$ and let $\varphi$ be $e \equiv x.$ Then
   $\varphi[s/x]$ is $e \equiv s,$ and $\varphi[t/x]$ is $e \equiv t.$
   1. $\Gamma \vdash e \equiv t$ [Substitutivity, from $\Gamma \vdash s \equiv t$ and
      $\Gamma \vdash e \equiv s$].
3. By §0.2.4, $s \not\equiv t$ is $s \equiv t \Rightarrow \sharp,$ and $t \not\equiv s$ is
   $t \equiv s \Rightarrow \sharp.$
   1. $\Gamma, t \equiv s \vdash t \equiv s$ [Assumption].
   2. $\Gamma, t \equiv s \vdash s \equiv t$ [part 1, from 3.1].
   3. $\Gamma, t \equiv s \vdash s \not\equiv t$ [Weakening, from $\Gamma \vdash s \not\equiv t$].
   4. $\Gamma, t \equiv s \vdash \sharp$ [by $\Rightarrow$ elimination, from 3.3 and 3.2].
   5. $\Gamma \vdash t \not\equiv s$ [by $\Rightarrow$ introduction, from 3.4]. ∎

A statement of this kind is a ***derived rule***. Each use of it stands for the steps of its proof.
Part 1 is called ***Symmetry***, and part 2 ***Transitivity***. Part 3 is Symmetry for
$\not\equiv.$

### 0.3.3 Three kinds of proof

The word "proof" can refer to three things, which must be kept apart:

- **Proofs in an object-level logic.** Later chapters call them *derivations*. They are strings, and
  so they are among the things that the meta-level theories speak about.
- **Proofs in** $\mathbf M$ **or in an extension.** They use its axioms, its defining stipulations
  and the rules of logic, and nothing else. The proofs of the theorems in §0.7, and those in later
  chapters, are of this kind. They are written in English (§0.6).
- **Proofs that belong to the description.** They show something about the meta-level theories
  themselves, or about the notions with which we describe them. Some need only the first layer, such
  as the proofs of Lemmas 0.1 to 0.5 and of Lemma 0.15. The proofs in §0.9 and §0.11 use the second
  layer, for example to show that the meta-level theories are consistent.

## 0.4 The axioms

**Closures.** When a formula $\varphi$ with free variables is given as an axiom, the axiom is its
***closure***: $\varphi$ with $\bigwedge x$ in front for each free variable $x,$ the one with the
lowest index outermost. For example, if $\mathsf v_3$ and $\mathsf v_1$ are free in $\varphi,$ the
closure is $\bigwedge \mathsf v_1 \bigwedge \mathsf v_3\ \varphi.$ The same holds for the defining
stipulations in §0.5 and the theorems in §0.7.

Another order would give the same theorems. Any two orders can be turned into each other by
exchanging neighbouring quantifiers, and Lemma 0.3 shows that one exchange does not change what can
be proved. For an exchange further inside, first remove the outer quantifiers by $\bigwedge$
elimination, and afterwards put them back by $\bigwedge$ introduction.

**Lemma 0.3 (order of quantifiers).** In $\mathbf M$ and in each of its extensions,
$\bigwedge x \bigwedge y\ \varphi$ and $\bigwedge y \bigwedge x\ \varphi$ can be proved from each
other.

*Proof.* Let $\Gamma$ be the list whose only formula is $\bigwedge x \bigwedge y\ \varphi.$ We prove
$\Gamma \vdash \bigwedge y \bigwedge x\ \varphi.$ The converse is the same, with $x$ and $y$
exchanged. By Lemma 0.1, part 1, substituting a variable for itself changes nothing.

1. $\Gamma \vdash \bigwedge x \bigwedge y\ \varphi$ [Assumption].
2. $\Gamma \vdash \bigwedge y\ \varphi$ [by $\bigwedge$ elimination, with $x$ for $x,$ from 1].
3. $\Gamma \vdash \varphi$ [by $\bigwedge$ elimination, with $y$ for $y,$ from 2].
4. $\Gamma \vdash \bigwedge x\ \varphi$ [by $\bigwedge$ introduction, from 3. The variable $x$ is
   not free in $\Gamma$].
5. $\Gamma \vdash \bigwedge y \bigwedge x\ \varphi$ [by $\bigwedge$ introduction, from 4. The
   variable $y$ is not free in $\Gamma$]. ∎

**Axiom schemas.** Each row below is an ***axiom schema***: it gives one axiom for each of its
instances (Definition 0.1). In SI, $\varphi$ may be any formula in which $z$ is not free. In an
extension of $\mathbf M,$ it may be any such formula of the extension. Those defining stipulations
of §0.5 that contain schematic letters are schemas in the same way. S1 is short for S1a and S1b
together.

**Fundamental axioms.** They state the basic facts about strings, from which other facts about
strings are proved (§0.7.1).

| Label | Axiom |
|---|---|
| S1a | $(x\ y)\ z \equiv x\ (y\ z)$ |
| S1b | $\epsilon\ x \equiv x$ |
| S2 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$ |
| S3 | $\mathsf{Sym}(x) \Rightarrow x\ u \not\equiv \epsilon$ |
| S4 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \Rightarrow x \equiv y \curlyvee x \not\equiv y$ |
| SI (***string induction***) | $\varphi[\epsilon/x] \curlywedge \bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]) \Rightarrow \bigwedge x\ \varphi,$ where $z$ is not free in $\varphi$ |

In words:

- S1a: the grouping of concatenations does not matter. S1b: the empty string in front of a string
  changes nothing.
- S2: if two strings that begin with a symbol are the same, then they begin with the same symbol,
  and what follows it is the same too.
- S3: a string that begins with a symbol is not empty.
- S4: two symbols are the same or not. The rules of logic do not give this, because they are
  intuitionistic.
- SI: if $\varphi$ is true for the empty string, and remains true whenever a symbol $z$ is put in
  front of a string $x,$ then $\varphi$ is true for every string. Here $z$ must not be free in
  $\varphi.$ It stands for an arbitrary symbol, and $\bigwedge z$ would otherwise also bind the $z$
  of $\varphi.$ For example, let $\varphi$ be $x \equiv \epsilon \curlyvee \bigvee u\ (x \equiv z\ u),$
  which says that $x$ is empty or begins with $z.$ Without the condition, both premises would be
  provable, the second because $z\ x$ begins with $z.$ The conclusion would say that every string is
  empty or begins with $z,$ whatever string $z$ is. This is false as soon as there are two
  different symbols: a string that consists of one of them does not begin with the other.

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
| *Inductive definition* (§0.5.1) | class marks and constants | say that the new constants denote new symbols, and how the strings in the classes that the new class marks denote are built |
| *Function definition* (§0.5.2) | function marks | say what the values of the functions that the new function marks denote are |

Their exact forms are given in §0.5.1 and §0.5.2. The stipulations of each definition are set out in
a table, and each has a label, by which proofs refer to it.

**Definition 0.2 (extension).** An ***extension*** of $\mathbf M$ is $\mathbf M$ together with a
finite list of definitions $D_1, \dots, D_k.$ We write $\mathbf M(D_1, \dots, D_k)$ for it. Its
vocabulary consists of the basic vocabulary and the new marks of all these definitions. Each $D_i$
may use the marks of $\mathbf M(D_1, \dots, D_{i-1}),$ which are called the ***earlier*** marks. Its
new marks must be different from these. So the extension is built step by step:
$\mathbf M(D_1)$ extends $\mathbf M,$ $\mathbf M(D_1, D_2)$ extends $\mathbf M(D_1),$ and so on. We
allow $k$ to be 0, so $\mathbf M$ counts as an extension of itself.

For example, $\mathbf M(D_{\mathsf N}, D_+)$ is the extension by the definition $D_{\mathsf N}$ of
the natural numbers (§0.5.1) and the definition $D_+$ of addition (§0.5.2). Addition uses the marks
for the natural numbers, so its definition comes later in the list.

An extension is a fixed theory, like $\mathbf M.$ A further definition does not change it, but gives
another extension. Every theorem of $\mathbf M(D_1, \dots, D_k)$ is also a theorem of
$\mathbf M(D_1, \dots, D_k, D_{k+1})$ (Lemma 0.15). So later chapters can use the results of earlier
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
  §0.5.1 and §0.5.2, there is always such a meaning. This is part of Theorem 0.19.

**Only one possible meaning.** The stipulations of a definition also leave only one possible meaning
for its class marks and function marks. We say this under two conditions:

- the marks $\epsilon,$ $\ast$ and $\mathsf{Sym}$ have the meaning stated in §0.2.1;
- for each constant other than $\epsilon,$ a symbol has been chosen that it denotes, and different
  constants denote different symbols.

Then there is exactly one class for each class mark, and exactly one function for each function mark,
for which all the stipulations are true (Theorem 0.19).

**Object-level systems.** Later chapters introduce each object-level system by definitions: of its
formulas, its rules and its derivations. If the system has axioms of its own, these are strings, and
part of what is defined. They are neither axioms nor defining stipulations of the extension.
Introducing a system adds definitions only, never axioms. So every fact that an extension proves
about the system, for example that a certain formula is derivable in it, follows from the
definitions of the system and the axioms of $\mathbf M.$ Nothing is assumed about the system, not
even that it is consistent.

### 0.5.1 Inductive definitions

An inductive definition introduces new class marks, and says how the strings in the classes that
they denote are built. This subsection has four parts: constructors and signatures (§0.5.1.1), the
defining stipulations (§0.5.1.2), the natural numbers (§0.5.1.3), and an example, the formulas of a
small logic (§0.5.1.4).

#### 0.5.1.1 Constructors and signatures

**Definition 0.3 (inductive definition, constructor, signature).** An ***inductive definition***
introduces:

- new class marks $P_1, \dots, P_r;$
- new constants $c_1, \dots, c_q,$ called its ***constructors***;
- for each constructor $c,$ a ***signature*** $c : Q_1 \times \dots \times Q_k \to P.$ Here $P$ is
  one of $P_1, \dots, P_r,$ and each $Q_j$ is one of them or an earlier class mark, such as
  $\mathsf{Sym}.$ The signature says what $c$ builds: from strings $x_1, \dots, x_k$ in the classes
  of $Q_1, \dots, Q_k,$ the string $c\ x_1 \cdots x_k$ in the class of $P.$ If $k$ is 0, the
  signature is written $c : P,$ and $c$ itself is in the class of $P.$

Each of $P_1, \dots, P_r$ must have at least one constructor whose signature ends in it (§0.5.1.2
says why).

The signs $:,$ $\times$ and $\to$ belong to this description: they are neither marks nor symbols.
A signature is not a formula. The signatures determine all the defining stipulations of the
definition (§0.5.1.2).

For example, the definition of the natural numbers (§0.5.1.3) has one class mark, $\mathsf N,$ and
two constructors, with the signatures $\mathsf 0 : \mathsf N$ and
$\mathsf S : \mathsf N \to \mathsf N.$ The first says that $\mathsf 0$ is in the class of
$\mathsf N.$ The second says that $\mathsf S\ x_1$ is in it if $x_1$ is.

#### 0.5.1.2 The defining stipulations

For each constructor $c : Q_1 \times \dots \times Q_k \to P,$ let $\alpha_c$ be the formula

$$\bigvee x_1 \cdots \bigvee x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge y \equiv c\ x_1 \cdots x_k)$$

It says that $y$ is built by $c.$ If $k$ is 0, $\alpha_c$ is $y \equiv c,$ by the rules for lists
made of parts (§0.2.5). The signatures determine the following defining stipulations:

| Label | One for each | Stipulation | Meaning |
|---|---|---|---|
| Constant | constructor $c$ | $\mathsf{Sym}(c)$ | $c$ denotes a symbol. |
| Difference | constructor $c,$ and constant $d$ other than $\epsilon$ that is an earlier one or comes before $c$ in the list $c_1, \dots, c_q$ | $d \not\equiv c$ | Different constants denote different symbols. |
| Formation | constructor $c : Q_1 \times \dots \times Q_k \to P$ | $Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow P(c\ x_1 \cdots x_k)$ | $c$ builds strings of the class of $P,$ as its signature says. |
| Exhaustion | class mark $P$ among $P_1, \dots, P_r,$ whose constructors are $d_1, \dots, d_l$ in the order of the list $c_1, \dots, c_q$ | $P(y) \Rightarrow \alpha_{d_1} \curlyvee \dots \curlyvee \alpha_{d_l}$ | Every string of the class of $P$ is built by one of its constructors. |

For a constructor $c : P,$ Formation is $P(c),$ because the list of premises is empty (§0.2.5), and
$\alpha_c$ is $y \equiv c.$

For example, for the signatures $\mathsf 0 : \mathsf N$ and $\mathsf S : \mathsf N \to \mathsf N$
of §0.5.1.1, $\alpha_{\mathsf 0}$ is $y \equiv \mathsf 0,$ and $\alpha_{\mathsf S}$ is
$\bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf S\ x_1).$ So Exhaustion for $\mathsf N$
is $\mathsf N(y) \Rightarrow y \equiv \mathsf 0 \curlyvee \bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf S\ x_1).$

The condition of §0.5.1.1, that each class mark has a constructor, is needed for Exhaustion: without
it, the list $\alpha_{d_1}, \dots, \alpha_{d_l}$ could be empty, and the stipulation would have
nothing to the right of $\Rightarrow.$ A class can still be empty: for example, if the only
constructor for $P$ is $c : P \to P.$

The stipulations leave only one possible meaning for $P_1, \dots, P_r$ (§0.5): the classes of the
strings that can be built by finitely many applications of Formation. The proof of Theorem 0.19
shows this.

#### 0.5.1.3 The natural numbers

The first definition is inductive. It has the class mark $\mathsf N$ and the constructors
$\mathsf 0 : \mathsf N$ and $\mathsf S : \mathsf N \to \mathsf N.$ The strings in the class that
$\mathsf N$ denotes are the natural numbers of the meta-level theories that have this mark. They are
strings, and differ from the natural numbers of §0.1, which belong to the description ("Outside and
inside" in §0.1). Where no confusion is possible, we call them simply natural numbers.

**Stipulations of** $D_{\mathsf N}$ (natural numbers), added to $\mathbf M$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constant | $\mathsf{Sym}(\mathsf 0),$ $\mathsf{Sym}(\mathsf S)$ | $\mathsf 0$ and $\mathsf S$ denote symbols. |
| Difference | $\mathsf 0 \not\equiv \mathsf S$ | These symbols are different. |
| Formation for $\mathsf 0$ | $\mathsf N(\mathsf 0)$ | $\mathsf 0$ is a natural number. |
| Formation for $\mathsf S$ | $\mathsf N(x_1) \Rightarrow \mathsf N(\mathsf S\ x_1)$ | If $x_1$ is a natural number, then so is $\mathsf S\ x_1.$ |
| Exhaustion | $\mathsf N(y) \Rightarrow y \equiv \mathsf 0 \curlyvee \bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf S\ x_1)$ | Every natural number is built as one of the two Formation stipulations says. |

There are no earlier constants other than $\epsilon,$ so Difference says only that $\mathsf 0$ and
$\mathsf S$ differ. Here $\mathsf S\ x_1$ is the concatenation of $\mathsf S$ and $x_1$ (§0.2.4),
that is, the string $x_1$ with the symbol $\mathsf S$ in front. So $\mathsf 0,$ $\mathsf S\ \mathsf 0$
and $\mathsf S\ (\mathsf S\ \mathsf 0)$ are natural numbers.

By §0.2.4, $\mathsf S\ \mathsf S\ \mathsf 0$ stands for $(\mathsf S\ \mathsf S)\ \mathsf 0,$ which is
a different term from $\mathsf S\ (\mathsf S\ \mathsf 0).$ By S1a, the two terms are equal. So
$\mathsf S\ \mathsf S\ \mathsf 0$ is a natural number too, and we usually write it without the inner
parentheses.

**Which string represents which number.** The strings $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and
$\mathsf S\ \mathsf S\ \mathsf 0$ ***represent*** the numbers 0, 1 and 2 of §0.1. In general, the
number $k$ is represented by the string in which $k$ symbols $\mathsf S$ are followed by the symbol
$\mathsf 0.$ Putting one more $\mathsf S$ in front leads from $k$ to $k + 1.$ The stipulations
leave only one possible meaning for $\mathsf N$ (§0.5): the class of these strings. Formation puts
each of them into the class. Exhaustion keeps every other string out, because a member is
$\mathsf 0,$ or $\mathsf S\ x_1$ for a shorter member $x_1,$ and strings are finite. The proof of
Theorem 0.19 shows this for every inductive definition. So each number of §0.1 is represented by
exactly one string of the class.

Induction on natural numbers is not among the stipulations. It does not have to be assumed, because
it can be proved from string induction (Theorem 0.10 and Theorem 0.14, part 1).

#### 0.5.1.4 Example: formulas of a small logic

The formulas of a small object-level logic are to be built in two ways: from a natural number,
giving an atomic formula, and from two formulas, giving an implication. The atomic formulas are the
propositional variables of this logic, numbered by the natural numbers. These object-level formulas
are strings, unlike the formulas of $\mathbf M$ and its extensions.

The definition $D_{\mathsf{Form}}$ has the class mark $\mathsf{Form}$ and one constructor for each
way (Definition 0.3):

- $\mathsf p : \mathsf N \to \mathsf{Form}$ builds the atomic formula $\mathsf p\ x_1$ from a natural
  number $x_1;$
- $\mathsf{imp} : \mathsf{Form} \times \mathsf{Form} \to \mathsf{Form}$ builds the implication
  $\mathsf{imp}\ x_1\ x_2$ from object-level formulas $x_1$ and $x_2.$

It gives the extension $\mathbf M(D_{\mathsf N}, D_{\mathsf{Form}}).$ There is no extension
$\mathbf M(D_{\mathsf{Form}}),$ because $D_{\mathsf{Form}}$ uses the class mark $\mathsf N,$ which
is not a mark of $\mathbf M.$ A definition of $\mathsf{Form}$ that is added to $\mathbf M$ directly
would have to introduce $\mathsf N$ as well.

**Stipulations of** $D_{\mathsf{Form}}$ (formulas of a small logic), added to
$\mathbf M(D_{\mathsf N})$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constant | $\mathsf{Sym}(\mathsf p),$ $\mathsf{Sym}(\mathsf{imp})$ | $\mathsf p$ and $\mathsf{imp}$ denote symbols. |
| Difference | $\mathsf 0 \not\equiv \mathsf p,$ $\mathsf S \not\equiv \mathsf p,$ $\mathsf 0 \not\equiv \mathsf{imp},$ $\mathsf S \not\equiv \mathsf{imp},$ $\mathsf p \not\equiv \mathsf{imp}$ | These symbols are different from each other and from the earlier ones. |
| Formation for $\mathsf p$ | $\mathsf N(x_1) \Rightarrow \mathsf{Form}(\mathsf p\ x_1)$ | If $x_1$ is a natural number, then $\mathsf p\ x_1$ is an object-level formula. |
| Formation for $\mathsf{imp}$ | $\mathsf{Form}(x_1) \curlywedge \mathsf{Form}(x_2) \Rightarrow \mathsf{Form}(\mathsf{imp}\ x_1\ x_2)$ | If $x_1$ and $x_2$ are object-level formulas, then so is $\mathsf{imp}\ x_1\ x_2.$ |
| Exhaustion | $\mathsf{Form}(y) \Rightarrow \bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf p\ x_1) \curlyvee \bigvee x_1 \bigvee x_2\ (\mathsf{Form}(x_1) \curlywedge \mathsf{Form}(x_2) \curlywedge y \equiv \mathsf{imp}\ x_1\ x_2)$ | Every object-level formula is built as one of the two Formation stipulations says. |

The earlier constants other than $\epsilon$ are $\mathsf 0$ and $\mathsf S,$ from $D_{\mathsf N}.$
So Difference also makes $\mathsf p$ and $\mathsf{imp}$ differ from them. Exhaustion is
$\mathsf{Form}(y) \Rightarrow \alpha_{\mathsf p} \curlyvee \alpha_{\mathsf{imp}}$ (§0.5.1.2).

### 0.5.2 Function definitions

A ***function definition*** introduces function marks, and says which values the functions have that
these marks denote. There are three forms of function definition: (a) explicit definition, (b)
recursion on strings, and (c) structural recursion. This subsection has eight parts: what the three
forms have in common (§0.5.2.1), the forms themselves (§0.5.2.2 to §0.5.2.4), addition (§0.5.2.5),
length (§0.5.2.6), the arithmetical extension (§0.5.2.7), and functions that are meant only for
certain classes (§0.5.2.8).

#### 0.5.2.1 The recursion argument, parameters and their classes

- In forms (b) and (c), the value is given by going through the way in which one of the arguments is
  built. This argument is always the last one, and is called the ***recursion argument***. Form (a)
  has none.
- The other arguments of a new function mark are variables $y_1, \dots, y_h,$ called
  ***parameters***. We write $\vec y$ for $y_1, \dots, y_h.$
- A parameter $y$ may be given an earlier class mark $R.$ This is written $y : R,$ and says that the
  function is meant only for arguments in the class of $R.$ A parameter without a class mark may be
  any string. Like $:$ in signatures, $y : R$ belongs to the description.
- $\delta$ is the conjunction of the formulas $R(y),$ one for each parameter $y : R,$ in the order of
  the parameters. It says that all parameters are in their classes.
- Each form has a stipulation, labeled Outside, that makes the value $\epsilon$ when $\delta$ is not
  true. If no parameter has a class mark, $\delta$ is left out, and so is Outside in forms (a) and
  (b).

#### 0.5.2.2 Form (a): explicit definition

It has one new function mark $f,$ of arity $h \ge 1.$ $f(\vec y)$ stands for $f(y_1, \dots, y_h).$
The term $e$ gives the value of $f(\vec y).$ Its constants and function marks are earlier ones, and
its variables are among $\vec y.$

| Label | Stipulation |
|---|---|
| Explicit | $\delta \Rightarrow f(\vec y) \equiv e$ |
| Outside | $\sim\negthinspace\delta \Rightarrow f(\vec y) \equiv \epsilon$ |

If no parameter has a class mark, Explicit covers all arguments.

#### 0.5.2.3 Form (b): recursion on strings

It has one new function mark $f,$ of arity $h + 1.$ The recursion argument is $x.$ The notation
$f(\vec y, x)$ stands for $f(y_1, \dots, y_h, x),$ and for $f(x)$ if $h$ is 0.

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

If no parameter has a class mark, Empty and Symbol cover all arguments, since every string is
$\epsilon$ or begins with a symbol (Theorem 0.7).

#### 0.5.2.4 Form (c): structural recursion

This form applies to the class marks $P_1, \dots, P_r$ of one inductive definition. It has a new
function mark $f_i$ for some of the class marks $P_i,$ at least one. Each $f_i$ has its own
parameters $\vec y,$ a list of $h_i$ variables, and its own $\delta_i,$ formed from them as in
§0.5.2.1. The arity of $f_i$ is $h_i + 1.$ The recursion argument is $x,$ and $f_i$ is meant for
recursion arguments in the class that $P_i$ denotes. The notation $f_i(\vec y, x)$ stands for
$f_i(y_1, \dots, y_{h_i}, x),$ and for $f_i(x)$ if $h_i$ is 0.

For each constructor $c : Q_1 \times \dots \times Q_k \to P_i,$ the term $e_c$ gives the value of
$f_i(\vec y, c\ x_1 \cdots x_k).$ It must satisfy these conditions:

- Its variables are among $\vec y, x_1, \dots, x_k,$ where $\vec y$ are the parameters of $f_i.$
- Its constants and function marks are earlier ones or new function marks $f_l.$
- The recursion argument of each occurrence of a new function mark $f_l$ is the variable $x_j$
  itself, for some $j$ such that $Q_j$ is $P_l.$

As in form (b), a term that begins with a new function mark is called a recursive call.

| Label | One for each | Stipulation |
|---|---|---|
| Constructor | new function mark $f_i$ and constructor $c : Q_1 \times \dots \times Q_k \to P_i$ | $\delta_i \curlywedge Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow f_i(\vec y, c\ x_1 \cdots x_k) \equiv e_c$ |
| Outside | new function mark $f_i$ | $\sim\negthinspace(\delta_i \curlywedge P_i(x)) \Rightarrow f_i(\vec y, x) \equiv \epsilon$ |

If $k$ is 0, the Constructor stipulation is $\delta_i \Rightarrow f_i(\vec y, c) \equiv e_c.$ If no
parameter of $f_i$ has a class mark, $\delta_i$ is left out. Outside remains, with the condition
$\sim\negthinspace P_i(x).$

#### 0.5.2.5 Addition

- *Purpose.* $m + n$ is the sum of the natural numbers $m$ and $n.$ The function mark $+$ has arity
  2.
- *Idea.* Follow the way in which $n$ is built as a natural number:
  - if $n$ is $\mathsf 0,$ the value is $m;$
  - if $n$ is $\mathsf S\ n'$ for a natural number $n',$ the value is $m + n'$ with $\mathsf S$ in
    front.

  The variables range over all strings, so the definition must also say what the value is if one of
  the arguments is not a natural number. It is then $\epsilon.$
- *Form.* Structural recursion (form (c)) for $\mathsf N,$ with the parameter $m : \mathsf N$ and
  the recursion argument $n.$
- *Stipulations.*

  **Stipulations of** $D_+$ (addition), added to $\mathbf M(D_{\mathsf N})$:

  | Label | Stipulation | Meaning |
  |---|---|---|
  | Constructor for $\mathsf 0$ | $\mathsf N(m) \Rightarrow m + \mathsf 0 \equiv m$ | If $m$ is a natural number, the value for $m$ and $\mathsf 0$ is $m.$ |
  | Constructor for $\mathsf S$ | $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow m + \mathsf S\ n \equiv \mathsf S\ (m + n)$ | If $m$ and $n$ are natural numbers, the value for $m$ and $\mathsf S\ n$ is the value for $m$ and $n,$ with $\mathsf S$ in front. |
  | Outside | $\sim\negthinspace(\mathsf N(m) \curlywedge \mathsf N(n)) \Rightarrow m + n \equiv \epsilon$ | If $m$ and $n$ are not both natural numbers, the value is $\epsilon.$ |

- *Example.* $\mathsf S\ \mathsf 0 + \mathsf S\ \mathsf 0,$ where $\mathsf 0$ and $\mathsf S\ \mathsf 0$
  are natural numbers by Formation:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf S\ \mathsf 0 + \mathsf S\ \mathsf 0$ | |
  | $\equiv \mathsf S\ (\mathsf S\ \mathsf 0 + \mathsf 0)$ | Constructor for $\mathsf S,$ with $\mathsf S\ \mathsf 0$ for $m$ and $\mathsf 0$ for $n$ |
  | $\equiv \mathsf S\ \mathsf S\ \mathsf 0$ | Constructor for $\mathsf 0,$ with $\mathsf S\ \mathsf 0$ for $m;$ then S1a, since this gives $\mathsf S\ (\mathsf S\ \mathsf 0)$ |

#### 0.5.2.6 Length

- *Purpose.* $\mathsf{len}(x)$ is the string that represents the length of $x$ (§0.5.1.3). The
  function mark $\mathsf{len}$ has arity 1.
- *Idea.* Follow the way in which any string is built:
  - if it is empty, its length is $\mathsf 0;$
  - if it is a string $x$ with a symbol $z$ in front, its length is that of $x,$ with $\mathsf S$ in
    front.
- *Form.* Recursion on strings (form (b)), with no parameters.
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{len}}$ (length), added to $\mathbf M(D_{\mathsf N}, D_+)$:

  | Label | Stipulation | Meaning |
  |---|---|---|
  | Empty | $\mathsf{len}(\epsilon) \equiv \mathsf 0$ | The empty string has length $\mathsf 0.$ |
  | Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ | A symbol in front of $x$ increases the length by one. |

- *Example.* The string $\mathsf S\ \mathsf 0$ consists of two symbols:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf{len}(\mathsf S\ \mathsf 0)$ | |
  | $\equiv \mathsf S\ \mathsf{len}(\mathsf 0)$ | Symbol, with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |
  | $\equiv \mathsf S\ \mathsf S\ \mathsf{len}(\epsilon)$ | Symbol, with $\mathsf 0$ for $z$ and $\epsilon$ for $x,$ since $\mathsf 0 \equiv \mathsf 0\ \epsilon$ (Theorem 0.6); then S1a, since this gives $\mathsf S\ (\mathsf S\ \mathsf{len}(\epsilon))$ |
  | $\equiv \mathsf S\ \mathsf S\ \mathsf 0$ | Empty |

The stipulations leave only one possible meaning for $+$ and for $\mathsf{len}$ (§0.5). The value of
$\mathsf{len}(x)$ is the string that represents the length of $x.$

#### 0.5.2.7 The arithmetical extension

**Definition 0.4 (arithmetical extension).** The extension
$\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}})$ is called the ***arithmetical extension***.

All extensions that are used in later chapters begin with these three definitions.

#### 0.5.2.8 Functions meant for certain classes

Many functions are meant only for strings of certain classes, as addition is for natural numbers.
But the variables range over all strings. So the defining stipulations also say what the value is if
an argument is outside its class. It is then $\epsilon.$

**The value** $\epsilon$ **is passed on.** No class of an inductive definition contains $\epsilon,$
and neither does the class of symbols. $\sim\negthinspace\mathsf{Sym}(\epsilon)$ can be proved from
S3 and S1b. For each class mark $P$ of an inductive definition, $\sim\negthinspace P(\epsilon)$ can
be proved in a similar way. By Exhaustion, a string of the class is $c\ x_1 \cdots x_k$ for a
constructor $c,$ which is a symbol by Constant. If $k$ is 0, the string is $c,$ and is not
$\epsilon,$ as just shown for symbols. Otherwise, it is $c\ (x_1 \cdots x_k)$ by regrouping (Lemma
0.4), and is not $\epsilon$ by S3. So if $\epsilon$ is in turn the argument of a function that is
meant only for such a class, the value is $\epsilon$ again. For example,
$(\mathsf 0 + \epsilon) + \mathsf S\ \mathsf 0 \equiv \epsilon$: by Outside,
$\mathsf 0 + \epsilon \equiv \epsilon,$ and then $\epsilon + \mathsf S\ \mathsf 0 \equiv \epsilon.$

**The value** $\epsilon$ **does not show membership.**

- A value other than $\epsilon$ can lie outside the intended class. $\ast$ and $\mathsf{cond}$ are
  meant for all strings, and do not pass $\epsilon$ on. For example, $\mathsf S\ \epsilon,$ short for
  $\ast(\mathsf S, \epsilon),$ is $\mathsf S$ (Theorem 0.6), which is not $\epsilon$ and not a
  natural number.
- The value $\epsilon$ can occur for arguments inside the class. Nothing prevents a function from
  having the value $\epsilon$ for some of them.
- So to say that a string is in a class, or outside it, we write $P(t)$ or
  $\sim\negthinspace P(t),$ and never $f(t) \not\equiv \epsilon$ or $f(t) \equiv \epsilon.$

**Theorems about such functions.**

- A theorem about a function states the classes of its variables, unless it is true for all
  strings. For example:

  $$\bigwedge n : \mathsf N\ \ \mathsf 0 + n \equiv n$$

  This is not true for all strings: $\mathsf S$ is not a natural number, so
  $\mathsf 0 + \mathsf S \equiv \epsilon$ by Outside, and $\epsilon$ is not $\mathsf S.$

  Some laws, however, hold for all strings, because $\epsilon$ is passed on. For example,
  $(x + m) + n \equiv x + (m + n)$ is true for all strings: if $x,$ $m$ or $n$ is not a natural
  number, both sides are $\epsilon.$ A proof of this has to distinguish whether each of them is a
  natural number. This is allowed (§0.6.1.5), because $\mathsf N(x) \curlyvee \sim\negthinspace\mathsf N(x)$
  can be proved by string induction.

- The defining stipulations of a function definition do not say to which class the values of the
  function belong. Where we need this, we prove it as a theorem. For example, the sum of two
  natural numbers is a natural number (Theorem 0.14, part 4):

  $$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ \mathsf N(m + n)$$

## 0.6 Proofs in English

From here on, and in all later chapters, theorems about strings and their proofs are written in
English mixed with formulas. This is only a more readable way to write formulas and proofs of an
extension of $\mathbf M.$ §0.6.1 says how statements and proofs are written, and §0.6.2 how schemas
are proved.

### 0.6.1 Statements and proofs

This subsection has five parts: statements (§0.6.1.1), the layout of a proof (§0.6.1.2), chains
(§0.6.1.3), routine steps (§0.6.1.4), and what needs a justification (§0.6.1.5).

#### 0.6.1.1 Statements

Every statement about strings stands for a formula, according to the table in §0.2.3. In addition,
"not" stands for $\sim,$ and "if and only if" for $\Leftrightarrow.$ That $x$ is a symbol means
$\mathsf{Sym}(x),$ and that $x$ is a natural number means $\mathsf N(x).$ When a formula $\varphi$
is used as a statement about a variable $x,$ we say that $\varphi$ is true for $t$ when we mean
$\varphi[t/x].$ Which variable is meant is said where $\varphi$ is introduced, as in Theorem 0.10,
or can be seen from the substitutions. In SI, it is $x,$ because SI contains $\varphi[\epsilon/x].$
In number induction (Theorem 0.14, part 1), it is $n,$ because this contains $\varphi[\mathsf 0/n].$

#### 0.6.1.2 The layout of a proof

**English phrases and rules.** The steps of a proof stand for applications of the rules of §0.3:

| In English | Rule |
|---|---|
| Suppose $\varphi.$ Then $\psi.$ | $\Rightarrow$ introduction |
| Let $x$ be any string. Then $\varphi.$ | $\bigwedge$ introduction |
| There is an $x$ such that $\varphi.$ Take such an $x.$ | $\bigvee$ elimination |
| Either $\varphi$ or $\psi.$ In the first case … In the second case … | $\curlyvee$ elimination |
| This is absurd. So this case does not occur. | $\sharp$ elimination |
| By string induction on $x$ | SI, with the statement to be proved as $\varphi$ |

In a proof by string induction, the assumption that $\varphi$ is true for $x$ is the induction
hypothesis, as in §0.1.

**Variables and assumptions in a proof.** A variable such as $x$ does not stand for a particular
string in a proof. It is a variable that is free in some of the formulas of the proof. At each
point, some assumptions are in force. When we say at that point that a formula $\varphi$ is true, we
mean $\Gamma \vdash \varphi,$ where $\Gamma$ is the list of these assumptions.

- "Suppose $\varphi$" adds the formula $\varphi$ to the assumptions. The assumption ends when
  $\Rightarrow$ introduction is used.
- "Case $\varphi$" adds the formula $\varphi,$ which is one of the two formulas joined by
  $\curlyvee.$ The assumption ends when $\curlyvee$ elimination closes the cases.
- "There is an $x$ such that $\varphi.$ Take such an $x$" adds the formula $\varphi$ to the
  assumptions. The assumption ends when $\bigvee$ elimination is used. The rule requires that $x$
  not be free in the other assumptions in force, so we take a variable for which this is so.
- A case can itself say that there is an $x$ such that $\varphi.$ If we then take such an $x,$ both
  formulas are added, and "the case" refers to either of them.
- "Let $x$ be any string" adds no assumption. It announces that the proof will end with
  $\bigwedge$ introduction for $x.$ That rule requires that $x$ not be free in the assumptions in
  force when it is used (§0.3.1).
- "A symbol $x$" means a variable $x$ for which $\mathsf{Sym}(x)$ is in force.

**Layout.** A proof begins with an italic label, such as *Proof.*, and ends with ∎.

- The proof is a numbered list of steps. Each step states one formula, in English or in symbols,
  and gives its justification in brackets: a rule of §0.3, a derived rule (§0.3.2), the label of an
  axiom or stipulation, a theorem, or the numbers of earlier steps. Each bracket names the rule of
  one step, apart from the routine steps of §0.6.1.4. A justification that would begin with a
  formula begins with "by", as in [by $\Rightarrow$ introduction].
- An axiom or stipulation used with particular terms says which, as in [S3, with $\mathsf S$ for $x$
  and $y$ for $u$].
- A case opens an indented sub-list, numbered 3.1, 3.2, and so on. So do the parts of a proof by
  induction.
- A supposition, "let $x$ be any string" or "take such a $y$" at the beginning of a proof or of a
  sub-list stays on the level of the steps that follow it. Several of them may stand there, one
  after another. One that comes later opens an indented sub-list of its own.
- The step that ends a supposition, a case, "let $x$ be any string" or "take such a $y$" names the
  rule: $\Rightarrow$ introduction, $\curlyvee$ elimination, $\bigwedge$ introduction or $\bigvee$
  elimination.
- A theorem that is stated with free variables is the closure of the formula shown (§0.4). So its
  proof ends with the closure. This is the result of $\bigwedge$ introduction for these variables,
  or of SI, whose conclusion begins with $\bigwedge x.$
- Each case of a $\curlyvee$ elimination ends with the formula to be proved. The step that closes
  the cases cites $\curlyvee$ elimination, and the last step of each case.
- Where an $x$ has been taken, the last step of the sub-list states the formula proved there again,
  and cites $\bigvee$ elimination. It says that $x$ is not free in this formula, as the rule
  requires.
- A proof by induction has a part *Base* and a part *Step*, and ends with the step that applies the
  induction axiom or theorem.

**Example.** No natural number is the empty string:
$\bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon).$

*Proof.*

1. Let $x$ be any string, and suppose $\mathsf N(x).$ We show $x \not\equiv \epsilon.$
2. $x \equiv \mathsf 0,$ or there is an $x_1$ with $\mathsf N(x_1)$ and $x \equiv \mathsf S\ x_1$
   [Exhaustion of $D_{\mathsf N},$ with $x$ for $y$].
3. Case $x \equiv \mathsf 0.$ We first show $\mathsf 0 \not\equiv \epsilon.$
   1. Suppose $\mathsf 0 \equiv \epsilon.$
   2. $\mathsf{Sym}(\mathsf 0)$ [Constant], so $\mathsf{Sym}(\epsilon)$ [Substitutivity, with the supposition 3.1], so $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$].
   3. $\epsilon\ \epsilon \equiv \epsilon$ [S1b, with $\epsilon$ for $x$].
   4. $\sharp$ [by $\Rightarrow$ elimination, from 3.2 and 3.3].
   5. $\mathsf 0 \not\equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   6. $x \not\equiv \epsilon$ [equality, from the case and 3.5].
4. Case: there is an $x_1$ with $\mathsf N(x_1)$ and $x \equiv \mathsf S\ x_1.$ Take such an $x_1.$
   1. $\mathsf{Sym}(\mathsf S)$ [Constant], so $\mathsf S\ x_1 \not\equiv \epsilon$ [S3, with $\mathsf S$ for $x$ and $x_1$ for $u$], so $x \not\equiv \epsilon$ [equality, with the case].
   2. $x \not\equiv \epsilon$ [by $\bigvee$ elimination, from 4.1. The variable $x_1$ is not free in this formula].
5. $x \not\equiv \epsilon$ [by $\curlyvee$ elimination on 2. Both cases end with this formula: 3.6 and 4.2].
6. $\mathsf N(x) \Rightarrow x \not\equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition of step 1].
7. $\bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon)$ [by $\bigwedge$ introduction, announced in step 1. No assumption is left, so $x$ is not free in any]. ∎

Step 3.4 uses the meaning of $\not\equiv$: by §0.2.4, $\epsilon\ \epsilon \not\equiv \epsilon$ is
$\epsilon\ \epsilon \equiv \epsilon \Rightarrow \sharp.$ Steps 3.2 and 4.1 are chains (§0.6.1.3).

#### 0.6.1.3 Chains

Several steps may share one numbered line, as a ***chain***: $\varphi$ [rule], so $\psi$ [rule], so
$\chi$ [rule]. Each step of a chain still has its own bracket. A chain is allowed under these
conditions:

- each step, after the first, uses the step just before it;
- apart from that, a step uses only axioms, stipulations, theorems and the assumptions in force,
  never another numbered step;
- no step of the chain begins or ends a supposition or a case.

A chain is only a shorter way of writing steps. To write it out, start a new numbered step at each
"so", and cite the step it uses by its number. For example, step 3.2 of the proof above,

> $\mathsf{Sym}(\mathsf 0)$ [Constant], so $\mathsf{Sym}(\epsilon)$ [Substitutivity, with the supposition 3.1], so $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$],

stands for these three steps:

> 1. $\mathsf{Sym}(\mathsf 0)$ [Constant].
> 2. $\mathsf{Sym}(\epsilon)$ [Substitutivity, from step 1 and the supposition 3.1].
> 3. $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u,$ from step 2].

#### 0.6.1.4 Routine steps

Five kinds of steps are so common that proofs in English usually do not show them. They are still
steps of the formal proof for which the English proof stands, and the reader can supply them. Where
one of them is merged into another step, the bracket names it.

- *Conjunctions.* A step or an assumption written as $\varphi$ and $\psi$ stands for
  $\varphi \curlywedge \psi,$ and also for each of $\varphi$ and $\psi.$ Passing between them, by
  $\curlywedge$ introduction and elimination, is not written as a step. So the parts of a
  conjunction that is in force are themselves in force.
- *Using an axiom, a stipulation or a theorem.* The bracket names it, and the terms put for its
  variables. The step then stands for several steps of the formal proof. For example,
  $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$] stands for:
  - the closure of S3 (§0.4), by the rule Axiom. For a stipulation, the rule is Stipulation. For a
    theorem, it is the last step of its proof;
  - $\mathsf{Sym}(\epsilon) \Rightarrow \epsilon\ \epsilon \not\equiv \epsilon,$ by $\bigwedge$
    elimination, once for each variable;
  - $\epsilon\ \epsilon \not\equiv \epsilon,$ by $\Rightarrow$ elimination. The premise,
    $\mathsf{Sym}(\epsilon),$ must be in force or proved before. If the formula has no premises,
    this step is left out.
- *Regrouping* [regrouping], by S1a, which says that the grouping of concatenations does not
  matter. Lemma 0.4 below gives the form in which it is used.
- *Equality* [equality]: Reflexivity, the three parts of Lemma 0.2, and Substitutivity, which allows
  us to exchange equal terms in any formula. We write $t_1 \equiv t_2 \equiv t_3$ for
  $t_1 \equiv t_2 \curlywedge t_2 \equiv t_3.$
- *Renaming of bound variables* [renaming], by Lemma 0.5 below.

**Lemma 0.4 (regrouping).** For every number $k \ge 2,$ the formula

$$x_1 \cdots x_k \equiv x_1\ (x_2 \cdots x_k)$$

is a theorem of $\mathbf M$ and of each of its extensions. The same holds with other letters, and
for lists that begin at another position. By $\bigwedge$ elimination, it also holds with terms in
place of the variables, as in $c\ x_1\ x_2 \equiv c\ (x_1\ x_2)$ for a constant $c.$

*Proof.* By induction on $k$ (§0.1). This proof belongs to the description: for each $k,$ it gives
a proof in $\mathbf M$ and in each of its extensions. We prove the formula from no assumptions. Its
closure then follows by $\bigwedge$ introduction.

1. *Base:* $k$ is 2. Both sides are the term $x_1\ x_2,$ so the formula holds by Reflexivity.
2. *Step:* suppose the formula is a theorem for $k.$ By §0.2.5, the left side for $k + 1$ is
   $(x_1 \cdots x_k)\ x_{k+1},$ and the right side is $x_1\ ((x_2 \cdots x_k)\ x_{k+1}).$
   1. $x_1 \cdots x_k \equiv x_1\ (x_2 \cdots x_k)$ [the formula for $k$], so $(x_1 \cdots x_k)\ x_{k+1} \equiv (x_1\ (x_2 \cdots x_k))\ x_{k+1}$ [equality].
   2. $(x_1\ (x_2 \cdots x_k))\ x_{k+1} \equiv x_1\ ((x_2 \cdots x_k)\ x_{k+1})$ [S1a, with $x_1,$ $x_2 \cdots x_k$ and $x_{k+1}$ for $x,$ $y$ and $z$].
   3. $(x_1 \cdots x_k)\ x_{k+1} \equiv x_1\ ((x_2 \cdots x_k)\ x_{k+1})$ [Transitivity, from 2.1 and 2.2]. This is the formula for $k + 1.$ ∎

**Lemma 0.5 (renaming bound variables).** Let $z$ be a variable that does not occur in $\varphi.$
Then, in $\mathbf M$ and in each of its extensions, $\bigwedge x\ \varphi$ and
$\bigwedge z\ \varphi[z/x]$ can be proved from each other, and so can $\bigvee x\ \varphi$ and
$\bigvee z\ \varphi[z/x].$

*Proof.* We use Lemma 0.1, part 2: $\varphi[z/x][x/z]$ is $\varphi.$ We also use that $x$ is not
free in $\varphi[z/x],$ since every free $x$ of $\varphi$ has been replaced by $z.$

1. From $\bigwedge x\ \varphi$ to $\bigwedge z\ \varphi[z/x].$
   1. Suppose $\bigwedge x\ \varphi.$
   2. $\varphi[z/x]$ [by $\bigwedge$ elimination, with $z$ for $x$], so $\bigwedge z\ \varphi[z/x]$ [by $\bigwedge$ introduction]. This is allowed: $z$ is not free in the assumption, since it does not occur in $\varphi.$
2. From $\bigwedge z\ \varphi[z/x]$ to $\bigwedge x\ \varphi.$
   1. Suppose $\bigwedge z\ \varphi[z/x].$
   2. $\varphi[z/x][x/z],$ which is $\varphi$ [by $\bigwedge$ elimination, with $x$ for $z$], so $\bigwedge x\ \varphi$ [by $\bigwedge$ introduction]. This is allowed: $x$ is not free in the assumption.
3. From $\bigvee x\ \varphi$ to $\bigvee z\ \varphi[z/x].$
   1. Suppose $\bigvee x\ \varphi.$ There is an $x$ such that $\varphi.$ Take such an $x.$
   2. $\bigvee z\ \varphi[z/x]$ [by $\bigvee$ introduction, with $x$ for $z,$ since $\varphi[z/x][x/z]$ is $\varphi$].
   3. $\bigvee z\ \varphi[z/x]$ [by $\bigvee$ elimination, from 3.2. The variable $x$ is free neither in this formula nor in the supposition 3.1].
4. From $\bigvee z\ \varphi[z/x]$ to $\bigvee x\ \varphi.$
   1. Suppose $\bigvee z\ \varphi[z/x].$ There is a $z$ such that $\varphi[z/x].$ Take such a $z.$
   2. $\bigvee x\ \varphi$ [by $\bigvee$ introduction, with $z$ for $x$].
   3. $\bigvee x\ \varphi$ [by $\bigvee$ elimination, from 4.2. The variable $z$ is free neither in this formula nor in the supposition 4.1]. ∎

So in a proof, a formula may be replaced by one that differs from it only in the variable of its
outermost quantifier, if the new variable does not occur in the formula.

#### 0.6.1.5 What needs a justification

The logic is intuitionistic. So two familiar ways of arguing are not available in general:

- *Distinguishing the cases* $\varphi$ *and* $\sim\negthinspace\varphi.$ This is $\curlyvee$
  elimination, which needs $\varphi \curlyvee \sim\negthinspace\varphi$ as a premise. So this
  formula has to be proved first. For $s \equiv t,$ it is Theorem 0.9.
- *Proving* $\varphi$ *by contradiction.* If absurdity follows from $\sim\negthinspace\varphi,$ then
  $\Rightarrow$ introduction gives $\sim\sim\negthinspace\varphi,$ and not $\varphi.$ To conclude
  $\varphi,$ we also need $\sim\sim\negthinspace\varphi \Rightarrow \varphi.$ This follows if
  $\varphi \curlyvee \sim\negthinspace\varphi$ has been proved: in the first case, $\varphi$ is
  true, and the second case contradicts $\sim\sim\negthinspace\varphi.$ For some formulas,
  $\sim\sim\negthinspace\varphi \Rightarrow \varphi$ can be proved in another way. This is so if
  $\varphi$ is itself a negation, as the example below shows.

By contrast, to prove $\sim\negthinspace\varphi,$ we may always suppose $\varphi$ and derive
absurdity, since this is what $\sim\negthinspace\varphi$ means (§0.2.4).

**Example.** For every formula $\psi,$ $\sim\sim\sim\negthinspace\psi \Rightarrow \sim\negthinspace\psi$
is provable.

*Proof.*

1. Suppose $\sim\sim\sim\negthinspace\psi,$ and suppose $\psi.$
2. Suppose $\sim\negthinspace\psi.$
   1. $\sharp$ [by $\Rightarrow$ elimination, from the suppositions 2 and $\psi$].
3. $\sim\sim\negthinspace\psi$ [by $\Rightarrow$ introduction, which ends the supposition 2].
4. $\sharp$ [by $\Rightarrow$ elimination, from the supposition $\sim\sim\sim\negthinspace\psi$ and 3].
5. $\sim\negthinspace\psi$ [by $\Rightarrow$ introduction, which ends the supposition $\psi$].
6. $\sim\sim\sim\negthinspace\psi \Rightarrow \sim\negthinspace\psi$ [by $\Rightarrow$ introduction, which ends the supposition $\sim\sim\sim\negthinspace\psi$]. ∎

### 0.6.2 Schemas and their proofs

Theorems are often schemas (Definition 0.1). This subsection has five parts: which schemas count as
single theorems (§0.6.2.1), what a schema proof is (§0.6.2.2), an example (§0.6.2.3), how a schema
proof is filled in and checked (§0.6.2.4), and why a schema is not a single theorem (§0.6.2.5).

#### 0.6.2.1 Two kinds of schema

The theorems of §0.7, the axioms (§0.4), and the defining stipulations that contain schematic
letters (§0.5) are schemas. A stipulation without them, such as $\mathsf N(\mathsf 0),$ is a single
formula. There are two kinds of schema:

- *Letters for variables only.* In a theorem, letters for variables stand for fixed variables. So a
  theorem whose only letters range over variables, such as Theorem 0.6, $x\ \epsilon \equiv x,$ is
  a single theorem: for example $\bigwedge \mathsf v_0\ (\mathsf v_0\ \epsilon \equiv \mathsf v_0).$
  With other variables, it follows by $\bigwedge$ elimination, with the new variables for the old
  ones, and then $\bigwedge$ introduction. For example, $\bigwedge$ elimination with $\mathsf v_1$
  for $\mathsf v_0$ gives $\mathsf v_1\ \epsilon \equiv \mathsf v_1,$ and $\bigwedge$ introduction
  gives $\bigwedge \mathsf v_1\ (\mathsf v_1\ \epsilon \equiv \mathsf v_1).$
- *Other letters.* Theorems 0.10 to 0.13 and part 1 of Theorem 0.14 also contain letters that range
  over other things: for example, $\varphi_i$ over formulas, $c$ over constants, $D$ over
  definitions, and $k$ over numbers. What these letters stand for can change the number and the kind
  of the steps of a proof. Such a theorem is a genuine schema.

What follows is about genuine schemas. Each is presented in this order: a line *Letters* that lists
its letters and what they range over; one small instance, written in full; the general statement;
the proof of the instance; and the schema proof.

#### 0.6.2.2 Schema proofs

**Definition 0.5 (schema proof).** Let a theorem be a schema. A ***schema proof*** of it is a text
written with the same schematic letters such that, for every instance, filling in the letters gives
a proof of that instance in the extension. Because it contains letters, a schema proof is not itself
a proof in the extension.

A proof that uses a schema uses the theorem for the choice at hand, just as a proof by string
induction uses one axiom of SI.

#### 0.6.2.3 Example

*Letters:* $k \ge 1,$ a number; $x_1, \dots, x_k, y_1, \dots, y_k,$ variables.

*Instance for* $k = 3$:

$$\mathsf{Sym}(x_1) \curlywedge \mathsf{Sym}(x_2) \curlywedge \mathsf{Sym}(x_3) \curlywedge \mathsf{Sym}(y_1) \curlywedge \mathsf{Sym}(y_2) \curlywedge \mathsf{Sym}(y_3) \curlywedge x_1\ x_2\ x_3 \equiv y_1\ y_2\ y_3 \Rightarrow x_1 \equiv y_1 \curlywedge x_2 \equiv y_2 \curlywedge x_3 \equiv y_3$$

*Statement:*

$$\mathsf{Sym}(x_1) \curlywedge \dots \curlywedge \mathsf{Sym}(x_k) \curlywedge \mathsf{Sym}(y_1) \curlywedge \dots \curlywedge \mathsf{Sym}(y_k) \curlywedge x_1 \cdots x_k \equiv y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

In words: if two strings of $k$ symbols each are the same, then they have the same symbols in the
same places. The idea of the proof is to remove the first symbol from both sides, again and again.
The premises $\mathsf{Sym}(x_k)$ and $\mathsf{Sym}(y_k)$ are not needed, but make the statement
easier to read.

*Proof for* $k = 3.$

1. Suppose $\mathsf{Sym}(x_1),$ $\mathsf{Sym}(x_2),$ $\mathsf{Sym}(x_3),$ $\mathsf{Sym}(y_1),$
   $\mathsf{Sym}(y_2),$ $\mathsf{Sym}(y_3)$ and $x_1\ x_2\ x_3 \equiv y_1\ y_2\ y_3.$
2. $x_1\ (x_2\ x_3) \equiv y_1\ (y_2\ y_3)$ [regrouping, on both sides of the supposed equation].
3. $x_1 \equiv y_1$ and $x_2\ x_3 \equiv y_2\ y_3$ [S2, with $x_1,$ $y_1,$ $x_2\ x_3$ and $y_2\ y_3$ for $x,$ $y,$ $u$ and $v,$ from 2].
4. $x_2 \equiv y_2$ and $x_3 \equiv y_3$ [S2, with $x_2,$ $y_2,$ $x_3$ and $y_3$ for $x,$ $y,$ $u$ and $v,$ from 3].
5. $x_1 \equiv y_1 \curlywedge x_2 \equiv y_2 \curlywedge x_3 \equiv y_3$ [conjunctions, from 3 and 4].
6. The formula shown above for $k = 3$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. Its closure, which is the instance [by $\bigwedge$ introduction, once for each variable. No assumption is left]. ∎

S2 applies in step 3 because of regrouping: $x_1\ x_2\ x_3$ is $(x_1\ x_2)\ x_3$ (§0.2.5), and S2
needs a concatenation whose left part is a symbol. It applies in step 4 directly, since
$x_2\ x_3$ already has the symbol $x_2$ as its left part.

*Schema proof* (any $k \ge 1$).

1. Suppose $\mathsf{Sym}(x_1), \dots, \mathsf{Sym}(x_k),$ $\mathsf{Sym}(y_1), \dots, \mathsf{Sym}(y_k)$
   and $x_1 \cdots x_k \equiv y_1 \cdots y_k.$ For each $j$ from 1 to $k,$ equation $j$ is
   $x_j \cdots x_k \equiv y_j \cdots y_k.$ Equation 1 is supposed. Equation $k$ is
   $x_k \equiv y_k.$
2. *Step* $j,$ a template, for each $j$ from 1 to $k - 1.$ From equation $j,$ we get
   $x_j \equiv y_j$ and equation $j + 1$:
   1. $x_j\ (x_{j+1} \cdots x_k) \equiv y_j\ (y_{j+1} \cdots y_k)$ [regrouping, on both sides of
      equation $j$].
   2. $x_j \equiv y_j$ and $x_{j+1} \cdots x_k \equiv y_{j+1} \cdots y_k$ [S2, with $x_j,$ $y_j,$
      $x_{j+1} \cdots x_k$ and $y_{j+1} \cdots y_k$ for $x,$ $y,$ $u$ and $v$]. The second equation
      is equation $j + 1.$
3. *Conclusion.* The steps for $j = 1, \dots, k - 1$ give $x_1 \equiv y_1, \dots, x_{k-1} \equiv y_{k-1},$
   and equation $k,$ which is $x_k \equiv y_k.$ If $k$ is 1, there are no such steps, and equation
   1 is $x_1 \equiv y_1.$ These equations give the conclusion (§0.6.1.4). Then $\Rightarrow$
   introduction ends the supposition 1, and $\bigwedge$ introduction, once for each variable, gives
   the closure. ∎

*How to read it.* For a particular $k,$ the proof consists of step 1, then step $j$ written out
$k - 1$ times, with $j$ replaced by $1, 2, \dots, k - 1,$ and then the conclusion. For $k = 3$:

| Step of the schema proof | Step of the proof for $k = 3$ |
|---|---|
| Step 1 | step 1 |
| Step $j$ for $j = 1,$ part 1 | step 2: $x_1\ (x_2\ x_3) \equiv y_1\ (y_2\ y_3)$ |
| Step $j$ for $j = 1,$ part 2 | step 3: $x_1 \equiv y_1$ and $x_2\ x_3 \equiv y_2\ y_3$ |
| Step $j$ for $j = 2,$ part 1 | nothing to regroup: $x_2\ x_3$ already has the symbol $x_2$ as its left part |
| Step $j$ for $j = 2,$ part 2 | step 4: $x_2 \equiv y_2$ and $x_3 \equiv y_3$ |
| Conclusion | steps 5, 6 and 7 |

#### 0.6.2.4 Filling in and checking a schema proof

**What the steps become.** Filling in the letters turns each step of a schema proof into definite
steps:

| In the schema proof | In the proof, once the letters are filled in |
|---|---|
| a notation with dots (§0.2.5) | the string of marks that its recursive definition produces for the chosen numbers |
| a description, such as "for each constructor" | one part for each thing described |
| "for each $j$ from 1 to $k - 1$" | $k - 1$ steps, one after the other |
| a condition on the letters, such as "if $k$ is 1", or "if $d$ is not $c$" for constructors $d$ and $c$ | only the part of the schema proof for the case that applies |

**Two kinds of "if".**

- *A condition on the letters*, such as "if $k$ is 1" or "if $d$ is not $c$". It concerns what the
  letters stand for: a number, or two constants as marks. It is not a formula, and it is not proved.
  It is settled before the proof is written out: once $k$ is chosen, $k$ is 1 or it is not, and only
  the part of the schema proof for that case is kept.
- *A case distinction in the proof*, such as "if $x \equiv y$". It concerns strings, which the
  variables stand for. It is a step of the proof ($\curlyvee$ elimination), and needs
  $x \equiv y \curlyvee x \not\equiv y$ as a premise (§0.6.1.5).

**Checking a schema proof.** A schema proof is checked once, not instance by instance: there are
infinitely many instances, whether the letter is $k,$ $j$ or $\varphi.$ For each step, we check that
it follows a rule of §0.3, whatever the letters stand for. This is possible because a rule applies
by the shape of its formulas (§0.3.1), and a step written with letters shows that shape. For
example, $\Rightarrow$ elimination leads from $\varphi \Rightarrow \psi$ and $\varphi$ to $\psi,$
whatever formulas $\varphi$ and $\psi$ are. Where the check depends on a fact about all choices of a
letter, the fact is proved by induction outside the theory: on the number $k,$ as for regrouping
(Lemma 0.4), or on the length of a formula, as for substitution (Lemma 0.1).

#### 0.6.2.5 Why a schema is not a single theorem

That filling in the letters always gives a proof is a statement about formulas and proofs of the
extension. It belongs to the description ("Outside and inside" in §0.1). There are two reasons why
the extension has no theorem that says it, such as one that begins with "for every $k$":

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
the arithmetical extension. By Lemma 0.15 (§0.7.4), all of them are also theorems of every further
extension. §0.7.5 gives an example of what an extension can define and prove: the truth of
object-level formulas.

### 0.7.1 Strings

**Theorem 0.6 (empty string on the right).** $x\ \epsilon \equiv x.$

*Proof.* By string induction on $x,$ with $\varphi$ the formula $x\ \epsilon \equiv x.$

1. *Base:* $\epsilon\ \epsilon \equiv \epsilon$ [S1b, with $\epsilon$ for $x$].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $x\ \epsilon \equiv x$ (the induction hypothesis).
   2. $(z\ x)\ \epsilon \equiv z\ (x\ \epsilon)$ [S1a, with $z,$ $x$ and $\epsilon$ for $x,$ $y$ and $z$], so $(z\ x)\ \epsilon \equiv z\ x$ [equality, with the induction hypothesis].
   3. $\mathsf{Sym}(z) \curlywedge x\ \epsilon \equiv x \Rightarrow (z\ x)\ \epsilon \equiv z\ x$ [by $\Rightarrow$ introduction, which ends the supposition of 2.1].
   4. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge x\ \epsilon \equiv x \Rightarrow (z\ x)\ \epsilon \equiv z\ x)$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ (x\ \epsilon \equiv x)$ [by $\Rightarrow$ elimination, with SI, from 1 and 2.4]. ∎

**Theorem 0.7 (first symbol).** Every string is empty or begins with a symbol:

$$x \equiv \epsilon \curlyvee \bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge x \equiv u\ v)$$

*Proof.* By string induction on $x,$ with $\varphi$ this formula.

1. *Base:* $\epsilon \equiv \epsilon$ [Reflexivity], so $\varphi[\epsilon/x]$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $\varphi$ (the induction hypothesis, which is not needed).
   2. $z\ x \equiv z\ x$ [Reflexivity], so $\bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge z\ x \equiv u\ v)$ [by $\bigvee$ introduction, twice, with $z$ for $u$ and $x$ for $v,$ using $\mathsf{Sym}(z)$], so $\varphi[z\ x/x]$ [by $\curlyvee$ introduction].
   3. $\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]$ [by $\Rightarrow$ introduction, which ends the supposition of 2.1].
   4. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x])$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ \varphi$ [by $\Rightarrow$ elimination, with SI, from 1 and 2.4]. ∎

**Lemma 0.8 (comparing strings that begin with a symbol).** To compare $z\ x$ and $u\ v$ for symbols
$z$ and $u,$ it is enough to be able to compare $x$ and $v$:

$$\mathsf{Sym}(z) \curlywedge \mathsf{Sym}(u) \curlywedge (x \equiv v \curlyvee x \not\equiv v) \Rightarrow z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$$

*Proof.*

1. Let $z, u, x$ and $v$ be any strings, and suppose $\mathsf{Sym}(z),$ $\mathsf{Sym}(u)$ and $x \equiv v \curlyvee x \not\equiv v.$
2. $z \equiv u \curlyvee z \not\equiv u$ [S4, with $z$ for $x$ and $u$ for $y$]. We prove $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ in each case.
3. Case $z \equiv u.$ By the supposition 1, there are two cases again.
   1. Case $x \equiv v.$
      1. $z\ x \equiv u\ v$ [equality, with the cases $z \equiv u$ and $x \equiv v$], so $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ introduction].
   2. Case $x \not\equiv v.$
      1. Suppose $z\ x \equiv u\ v.$
      2. $z \equiv u$ and $x \equiv v$ [S2, with $z,$ $u,$ $x$ and $v$ for $x,$ $y,$ $u$ and $v$], so $\sharp$ [by $\Rightarrow$ elimination, with the case $x \not\equiv v$].
      3. $z\ x \not\equiv u\ v$ [by $\Rightarrow$ introduction, which ends the supposition 3.2.1].
      4. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ introduction, from 3.2.3].
   3. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ elimination on the supposition 1. Both cases end with this formula: 3.1.1 and 3.2.4].
4. Case $z \not\equiv u.$
   1. Suppose $z\ x \equiv u\ v.$
   2. $z \equiv u$ and $x \equiv v$ [S2, with $z,$ $u,$ $x$ and $v$ for $x,$ $y,$ $u$ and $v$], so $\sharp$ [by $\Rightarrow$ elimination, with the case $z \not\equiv u$].
   3. $z\ x \not\equiv u\ v$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   4. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ introduction, from 4.3].
5. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ elimination on 2. Both cases end with this formula: 3.3 and 4.4].
6. $\mathsf{Sym}(z) \curlywedge \mathsf{Sym}(u) \curlywedge (x \equiv v \curlyvee x \not\equiv v) \Rightarrow z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\Rightarrow$ introduction, which ends the suppositions of step 1].
7. The closure of this formula, which is the lemma [by $\bigwedge$ introduction, four times, announced in step 1. No assumption is left]. ∎

**Theorem 0.9 (equality is decidable).** Any two strings are the same or not:

$$x \equiv y \curlyvee x \not\equiv y$$

*Proof.* By string induction on $x,$ with $\varphi$ the formula
$\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y).$

1. *Base:* $\bigwedge y\ (\epsilon \equiv y \curlyvee \epsilon \not\equiv y).$
   1. Let $y$ be any string.
   2. $y \equiv \epsilon \curlyvee \bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge y \equiv u\ v)$ [Theorem 0.7, with $y$ for $x$]. We prove $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ in each case.
   3. Case $y \equiv \epsilon.$
      1. $\epsilon \equiv y$ [Symmetry, from the case], so $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\curlyvee$ introduction].
   4. Case: there are $u$ and $v$ with $\mathsf{Sym}(u)$ and $y \equiv u\ v.$ Take such $u$ and $v.$
      1. $u\ v \not\equiv \epsilon$ [S3, with $u$ for $x$ and $v$ for $u$], so $\epsilon \not\equiv y$ [equality, with the case], so $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\curlyvee$ introduction].
      2. $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\bigvee$ elimination, twice, from 1.4.1. Neither $u$ nor $v$ is free in this formula].
   5. $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\curlyvee$ elimination on 1.2. Both cases end with this formula: 1.3.1 and 1.4.2].
   6. $\bigwedge y\ (\epsilon \equiv y \curlyvee \epsilon \not\equiv y)$ [by $\bigwedge$ introduction, announced in 1.1].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y)$ (the induction hypothesis).
   2. Let $y$ be any string.
   3. $y \equiv \epsilon \curlyvee \bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge y \equiv u\ v)$ [Theorem 0.7, with $y$ for $x$]. We prove $z\ x \equiv y \curlyvee z\ x \not\equiv y$ in each case.
   4. Case $y \equiv \epsilon.$
      1. $z\ x \not\equiv \epsilon$ [S3, with $z$ for $x$ and $x$ for $u$], so $z\ x \not\equiv y$ [equality, with the case], so $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [by $\curlyvee$ introduction].
   5. Case: there are $u$ and $v$ with $\mathsf{Sym}(u)$ and $y \equiv u\ v.$ Take such $u$ and $v.$
      1. $x \equiv v \curlyvee x \not\equiv v$ [by $\bigwedge$ elimination on the induction hypothesis, with $v$ for $y$], so $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [Lemma 0.8], so $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [equality, with the case].
      2. $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [by $\bigvee$ elimination, twice, from 2.5.1. Neither $u$ nor $v$ is free in this formula].
   6. $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [by $\curlyvee$ elimination on 2.3. Both cases end with this formula: 2.4.1 and 2.5.2].
   7. $\bigwedge y\ (z\ x \equiv y \curlyvee z\ x \not\equiv y),$ which is $\varphi[z\ x/x]$ [by $\bigwedge$ introduction, announced in 2.2].
   8. $\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]$ [by $\Rightarrow$ introduction, which ends the supposition of 2.1].
   9. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x])$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ \varphi,$ which is $\bigwedge x \bigwedge y\ (x \equiv y \curlyvee x \not\equiv y)$ [by $\Rightarrow$ elimination, with SI, from 1.6 and 2.9]. ∎

### 0.7.2 Inductive definitions

**Theorem 0.10 (structural induction).** Let an extension of $\mathbf M$ be given, and let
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
$x'',$ and $\epsilon$ for $u$ and $v.$ By S1b and Theorem 0.6, $x \equiv \epsilon\ x\ \epsilon.$ So
$\varphi_i[x''/x][x/x'']$ is true, and this is $\varphi_i,$ since $x''$ does not occur in
$\varphi_i.$

*Preparation.* Both parts of the induction on $w,$ for $\epsilon$ and for $z\ w,$ use the following.
Suppose $P_i(x'').$ By Exhaustion, there are a constructor $c : Q_1 \times \dots \times Q_k \to P_i$
and $x_1, \dots, x_k$ such that $x'' \equiv c\ x_1 \cdots x_k$ and $Q_1(x_1), \dots, Q_k(x_k).$ By the
Constant stipulation, $c$ is a symbol. So $x'' \equiv c\ s,$ where $s$ is the term $x_1 \cdots x_k,$ and
$\epsilon$ if $k$ is 0 (by Theorem 0.6, $c \equiv c\ \epsilon$).

*For* $\epsilon.$ Suppose $\epsilon \equiv u\ x''\ v$ and $P_i(x'').$ By Theorem 0.7,
$u \equiv \epsilon,$ or $u \equiv y\ u'$ where $y$ is a symbol. Then $u\ x''\ v \equiv c\ (s\ v),$
or $u\ x''\ v \equiv y\ (u'\ x''\ v).$ By S3, neither is $\epsilon.$ This contradicts
$\epsilon \equiv u\ x''\ v.$ So $\varphi_i$ is true for $x''$ by $\sharp$ elimination, and
$\theta_i$ is true for $\epsilon.$

*For* $z\ w,$ where $z$ is a symbol. Suppose $z\ w \equiv u\ x''\ v$ and $P_i(x'').$ By Theorem
0.7, there are two cases.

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

**Theorem 0.11 (distinctness).** Let $c$ and $d$ be different constants of an extension of
$\mathbf M,$ other than $\epsilon.$ Then

$$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l$$

*Proof.* The only constant in the basic vocabulary is $\epsilon,$ and function definitions add no
constants. So $c$ and $d$ are constructors of inductive definitions. By the Constant
stipulations of these definitions, $c$ and $d$ are symbols. One of $c$ and $d$ is added after the
other: by a later definition, or by the same definition but later in its list of constructors. The
Difference stipulations for that constant give $c \not\equiv d$ or $d \not\equiv c.$ In both cases,
$c \not\equiv d,$ by Lemma 0.2, part 3.

Suppose $c\ x_1 \cdots x_k \equiv d\ y_1 \cdots y_l.$ Let $s$ be the term $x_1 \cdots x_k,$ and
$\epsilon$ if $k$ is 0, and likewise $t$ for $y_1 \cdots y_l.$ By Theorem 0.6, $c\ s \equiv d\ t.$
By S2,
$c \equiv d.$ This contradicts $c \not\equiv d.$ So
$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l.$ ∎

**Theorem 0.12 (unique splitting).** Let an extension of $\mathbf M$ be given. For a class mark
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

By Theorem 0.10, with a formula for every class mark of $D,$ it suffices to prove $\chi_c$ for each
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
so Theorem 0.12 gives $U_{\mathsf N}.$ For $D_{\mathsf{Form}},$ it gives
$U_{\mathsf N} \Rightarrow U_{\mathsf{Form}},$ and so $U_{\mathsf{Form}}.$

**Theorem 0.13 (injectivity).** Let $c : Q_1 \times \dots \times Q_k \to P,$ with $k \ge 1,$ be a
constructor of an inductive definition in an extension of $\mathbf M.$ Then, with $U_Q$ as in
Theorem 0.12:

$$U_{Q_1} \curlywedge \dots \curlywedge U_{Q_k} \curlywedge Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge Q_1(y_1) \curlywedge \dots \curlywedge Q_k(y_k) \curlywedge c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

*Proof.* By the Constant stipulation of the definition and S2,
$x_1 \cdots x_k \equiv y_1 \cdots y_k.$ By Theorem 0.6, we may add $\epsilon$ at the end of both
sides. Then $U_{Q_1}, \dots, U_{Q_k}$ in turn give $x_j \equiv y_j$ for every $j.$ ∎

In a given extension, the premises $U_{Q_1}, \dots, U_{Q_k}$ are always theorems. For
$\mathsf{Sym},$ this is S2. For the other class marks, we apply Theorem 0.12 to the inductive
definitions of the extension in their order: the premises of each application are conclusions of
earlier ones.

### 0.7.3 Natural numbers

**Theorem 0.14 (natural numbers).**

1. (***Number induction***) For every formula $\varphi$:

   $$\varphi[\mathsf 0/n] \curlywedge \bigwedge n : \mathsf N\ \ (\varphi \Rightarrow \varphi[\mathsf S\ n/n]) \Rightarrow \bigwedge n : \mathsf N\ \ \varphi$$

   Here $\varphi$ is any formula of the extension at hand: the arithmetical extension or any
   further extension. For a formula with marks of a further extension, this does not follow from
   Lemma 0.15. It follows because the proof below, from Theorem 0.10, works in every extension.

2. $\mathsf S\ n \not\equiv \mathsf 0$
3. $\mathsf S\ m \equiv \mathsf S\ n \Rightarrow m \equiv n$
4. $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow \mathsf N(m + n)$
5. $\mathsf N(\mathsf{len}(x))$

*Proof.*

1. This is structural induction for $\mathsf N,$ whose constructors are $\mathsf 0 : \mathsf N$
   and $\mathsf S : \mathsf N \to \mathsf N.$
2. By distinctness.
3. By the Constant stipulation and S2.
4. Suppose $\mathsf N(m).$ By number induction on $n.$ For $\mathsf 0,$
   $m + \mathsf 0 \equiv m,$ which is a natural number. Suppose $\mathsf N(n)$ and
   $\mathsf N(m + n).$ Then $m + \mathsf S\ n \equiv \mathsf S\ (m + n),$ which is a natural
   number by Formation.
5. By string induction on $x.$ For $\epsilon,$ the length is $\mathsf 0.$ If $z$ is a symbol
   and $\mathsf N(\mathsf{len}(x)),$ then
   $\mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ is a natural number by Formation. ∎

### 0.7.4 Further definitions

**Lemma 0.15 (further definitions).** Every theorem of $\mathbf M(D_1, \dots, D_k)$ is a theorem of
$\mathbf M(D_1, \dots, D_k, D_{k+1}).$

*Proof.* Every formula of the first theory is a formula of the second. So every axiom of the first,
including each case of SI, is an axiom of the second. Every defining stipulation of the first is one
of the second, and the rules are the same. So every proof in the first theory is a proof in the
second. ∎

### 0.7.5 Example: truth of object-level formulas

For the meta-level theories, the object-level formulas of §0.5.1.4, which make up the class that
$\mathsf{Form}$ denotes, are only strings. This subsection shows how an extension can say when such
a string counts as true, and proves that $\mathsf{imp}$ then behaves as "if …, then …". It has five
parts: truth assignments (§0.7.5.1), two helper functions (§0.7.5.2), lookup (§0.7.5.3), the truth
value (§0.7.5.4), and the theorem (§0.7.5.5).

**The extension used.** We start from the arithmetical extension, and add $D_{\mathsf{Form}}$ to it.
In §0.5.1.4, $D_{\mathsf{Form}}$ was added to $\mathbf M(D_{\mathsf N}).$ Its stipulations are the
same here. They depend on the earlier marks only through Difference, which compares the new
constants with the earlier ones, and $D_+$ and $D_{\mathsf{len}}$ add no constants.

#### 0.7.5.1 Truth values and truth assignments

As truth values, we use two symbols that we already have: $\mathsf S$ for true, and $\mathsf 0$ for
false.

**Definition 0.6 (truth assignment).** A ***truth assignment*** is a string $v$ whose symbols are
truth values. Its symbols are numbered from the front, starting with 0. The symbol at position $k$
is the truth value of the atomic formula $\mathsf p\ n,$ where $n$ represents $k$ (§0.5.1.3). If $v$
has no symbol at position $k,$ then $\mathsf p\ n$ is false.

For example, let $v$ be $\mathsf S\ \mathsf 0.$ Then:

- $\mathsf p\ \mathsf 0$ is true: position 0 holds $\mathsf S;$
- $\mathsf p\ \mathsf S\ \mathsf 0$ is false: position 1 holds $\mathsf 0;$
- $\mathsf p\ \mathsf S\ \mathsf S\ \mathsf 0$ is false: there is no position 2.

Here $\mathsf p\ \mathsf S\ \mathsf 0$ is $\mathsf p\ n$ with $\mathsf S\ \mathsf 0$ for $n,$ because
$\mathsf p\ \mathsf S\ \mathsf 0 \equiv \mathsf p\ (\mathsf S\ \mathsf 0)$ by regrouping (§0.6.1.4).
The same holds for $\mathsf p\ \mathsf S\ \mathsf S\ \mathsf 0.$

#### 0.7.5.2 Helpers: first symbol and rest

- *Purpose.* $\mathsf{hd}(x)$ is the first symbol of $x,$ and $\mathsf{tl}(x)$ is the rest of $x.$
  Both function marks have arity 1.
- *Idea.* A string that is not empty is $z\ x$ for a symbol $z$ (Theorem 0.7). Its first symbol is
  $z,$ and its rest is $x.$ The empty string has no first symbol. We let $\mathsf{hd}(\epsilon)$ be
  $\mathsf 0,$ so that positions past the end of a truth assignment count as false.
- *Form.* Recursion on strings (form (b)), with no parameters. Neither definition has a recursive
  call.
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{hd}}$ (first symbol), added to
  $\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_{\mathsf{Form}})$:

  | Label | Stipulation |
  |---|---|
  | Empty | $\mathsf{hd}(\epsilon) \equiv \mathsf 0$ |
  | Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{hd}(z\ x) \equiv z$ |

  **Stipulations of** $D_{\mathsf{tl}}$ (rest), added after $D_{\mathsf{hd}}$:

  | Label | Stipulation |
  |---|---|
  | Empty | $\mathsf{tl}(\epsilon) \equiv \epsilon$ |
  | Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{tl}(z\ x) \equiv x$ |

- *Example.* $\mathsf{hd}(\mathsf S\ \mathsf 0) \equiv \mathsf S$ and
  $\mathsf{tl}(\mathsf S\ \mathsf 0) \equiv \mathsf 0$ [Symbol, with $\mathsf S$ for $z$ and
  $\mathsf 0$ for $x$].

#### 0.7.5.3 Lookup

- *Purpose.* $\mathsf{at}(v, n)$ is the truth value that the truth assignment $v$ gives to the atomic
  formula $\mathsf p\ n.$ The function mark $\mathsf{at}$ has arity 2.
- *Idea.* Step along $v$ while counting $n$ down:
  - if $n$ is $\mathsf 0,$ the value is the first symbol of $v,$ that is, $\mathsf{hd}(v);$
  - if $n$ is $\mathsf S\ m$ for a natural number $m,$ drop the first symbol of $v,$ and look up $m$
    in the rest: the value is $\mathsf{at}(\mathsf{tl}(v), m).$
- *Form.* Structural recursion (form (c)) for $\mathsf N,$ with the parameter $v$ and the recursion
  argument $n.$ The conditions of form (c) hold: the only recursive call,
  $\mathsf{at}(\mathsf{tl}(v), m),$ has the variable $m$ itself as its recursion argument, and the
  signature $\mathsf S : \mathsf N \to \mathsf N$ gives $m$ the class mark $\mathsf N.$
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{at}}$ (lookup), added after $D_{\mathsf{tl}}$:

  | Label | Stipulation |
  |---|---|
  | Constructor for $\mathsf 0$ | $\mathsf{at}(v, \mathsf 0) \equiv \mathsf{hd}(v)$ |
  | Constructor for $\mathsf S$ | $\mathsf N(m) \Rightarrow \mathsf{at}(v, \mathsf S\ m) \equiv \mathsf{at}(\mathsf{tl}(v), m)$ |
  | Outside | $\sim\negthinspace\mathsf N(n) \Rightarrow \mathsf{at}(v, n) \equiv \epsilon$ |

- *Example.* The value of $\mathsf p\ \mathsf S\ \mathsf 0$ under $\mathsf S\ \mathsf 0$:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf{at}(\mathsf S\ \mathsf 0, \mathsf S\ \mathsf 0)$ | |
  | $\equiv \mathsf{at}(\mathsf{tl}(\mathsf S\ \mathsf 0), \mathsf 0)$ | Constructor for $\mathsf S,$ with $\mathsf 0$ for $m$ |
  | $\equiv \mathsf{at}(\mathsf 0, \mathsf 0)$ | Symbol of $D_{\mathsf{tl}},$ with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |
  | $\equiv \mathsf{hd}(\mathsf 0)$ | Constructor for $\mathsf 0$ |
  | $\equiv \mathsf 0$ | Symbol of $D_{\mathsf{hd}},$ with $\mathsf 0$ for $z$ and $\epsilon$ for $x,$ since $\mathsf 0 \equiv \mathsf 0\ \epsilon$ (Theorem 0.6) |

  So $\mathsf p\ \mathsf S\ \mathsf 0$ is false under $\mathsf S\ \mathsf 0,$ as in the example of
  §0.7.5.1.

#### 0.7.5.4 The truth value

- *Purpose.* $\mathsf{tr}(v, x)$ is the truth value of the object-level formula $x$ under the truth
  assignment $v.$ The function mark $\mathsf{tr}$ has arity 2.
- *Idea.* Follow the way in which $x$ is built as an object-level formula:
  - an atomic formula $\mathsf p\ n$ has the truth value that $v$ gives to it, $\mathsf{at}(v, n);$
  - an implication $\mathsf{imp}\ x\ y$ has the truth value of $y$ if $x$ is true, and is true
    otherwise.
- *Form.* Structural recursion (form (c)) for $\mathsf{Form},$ with the parameter $v$ and the
  recursion argument $x.$ The second case uses $\mathsf{cond}$: its value is its third argument if
  the first two are the same, and its fourth otherwise (§0.4).
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{tr}}$ (truth value), added after $D_{\mathsf{at}}$:

  | Label | Stipulation |
  |---|---|
  | Constructor for $\mathsf p$ | $\mathsf N(n) \Rightarrow \mathsf{tr}(v, \mathsf p\ n) \equiv \mathsf{at}(v, n)$ |
  | Constructor for $\mathsf{imp}$ | $\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow \mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf{cond}(\mathsf{tr}(v, x), \mathsf S, \mathsf{tr}(v, y), \mathsf S)$ |
  | Outside | $\sim\negthinspace\mathsf{Form}(x) \Rightarrow \mathsf{tr}(v, x) \equiv \epsilon$ |

- *Example.* Let $v$ be $\mathsf S\ \mathsf 0,$ as in §0.7.5.1:

  | Object-level formula | Value | Stipulations used |
  |---|---|---|
  | $\mathsf p\ \mathsf 0$ | $\mathsf S$ (true) | Constructor for $\mathsf p;$ Constructor for $\mathsf 0$ of $D_{\mathsf{at}};$ Symbol of $D_{\mathsf{hd}}$ |
  | $\mathsf p\ \mathsf S\ \mathsf 0$ | $\mathsf 0$ (false) | regrouping; Constructor for $\mathsf p;$ the example of §0.7.5.3 |
  | $\mathsf{imp}\ (\mathsf p\ \mathsf 0)\ (\mathsf p\ \mathsf S\ \mathsf 0)$ | $\mathsf 0$ (false) | Constructor for $\mathsf{imp};$ Ca, since $\mathsf p\ \mathsf 0$ has the value $\mathsf S$ |
  | $\mathsf{imp}\ (\mathsf p\ \mathsf S\ \mathsf 0)\ (\mathsf p\ \mathsf 0)$ | $\mathsf S$ (true) | Constructor for $\mathsf{imp};$ Cb, since $\mathsf p\ \mathsf S\ \mathsf 0$ has the value $\mathsf 0,$ and $\mathsf 0 \not\equiv \mathsf S$ by Difference of $D_{\mathsf N}$ |

All these definitions together give the extension
$\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_{\mathsf{Form}}, D_{\mathsf{hd}}, D_{\mathsf{tl}}, D_{\mathsf{at}}, D_{\mathsf{tr}}).$

#### 0.7.5.5 Implication

The stipulations say what the new marks mean. They say nothing about the meaning of an object-level
formula $x$ itself, which remains a string. But with the new marks, the extension has the formula
$\mathsf{tr}(v, x) \equiv \mathsf S,$ which says that $x$ is true under $v.$ In this sense, the
definitions give a meaning to object-level formulas: they say under which truth assignments each of
them is true. The following theorem shows that $\mathsf{imp}$ then means "if …, then …".

**Theorem 0.16 (implication).** In the extension above:

$$\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow (\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf S \Leftrightarrow (\mathsf{tr}(v, x) \equiv \mathsf S \Rightarrow \mathsf{tr}(v, y) \equiv \mathsf S))$$

*Proof.* Let $\chi$ be $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf S,$ and $\theta$ be
$\mathsf{tr}(v, x) \equiv \mathsf S \Rightarrow \mathsf{tr}(v, y) \equiv \mathsf S.$ By §0.2.4,
$\chi \Leftrightarrow \theta$ is
$(\chi \Rightarrow \theta) \curlywedge (\theta \Rightarrow \chi).$ Let $t$ be the term
$\mathsf{cond}(\mathsf{tr}(v, x), \mathsf S, \mathsf{tr}(v, y), \mathsf S).$

1. Suppose $\mathsf{Form}(x)$ and $\mathsf{Form}(y).$
2. $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv t$ [Constructor for $\mathsf{imp}$ of $D_{\mathsf{tr}},$ with the supposition 1].
3. $\mathsf{tr}(v, x) \equiv \mathsf S \curlyvee \mathsf{tr}(v, x) \not\equiv \mathsf S$ [Theorem 0.9, with $\mathsf{tr}(v, x)$ for $x$ and $\mathsf S$ for $y$]. We prove $\chi \Leftrightarrow \theta$ in each case.
4. Case $\mathsf{tr}(v, x) \equiv \mathsf S.$
   1. $t \equiv \mathsf{tr}(v, y)$ [Ca, with $\mathsf{tr}(v, x),$ $\mathsf S,$ $\mathsf{tr}(v, y)$ and $\mathsf S$ for $x,$ $y,$ $u$ and $v,$ using the case].
   2. $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf{tr}(v, y)$ [Transitivity, from 2 and 4.1].
   3. Suppose $\chi.$
      1. Suppose $\mathsf{tr}(v, x) \equiv \mathsf S.$
      2. $\mathsf{tr}(v, y) \equiv \mathsf S$ [equality, from 4.2 and the supposition 4.3].
      3. $\theta$ [by $\Rightarrow$ introduction, which ends the supposition 4.3.1].
   4. $\chi \Rightarrow \theta$ [by $\Rightarrow$ introduction, which ends the supposition 4.3].
   5. Suppose $\theta.$
      1. $\mathsf{tr}(v, y) \equiv \mathsf S$ [by $\Rightarrow$ elimination, from the supposition 4.5 and the case].
      2. $\chi$ [equality, from 4.2 and 4.5.1].
   6. $\theta \Rightarrow \chi$ [by $\Rightarrow$ introduction, which ends the supposition 4.5].
   7. $\chi \Leftrightarrow \theta$ [by $\curlywedge$ introduction, from 4.4 and 4.6].
5. Case $\mathsf{tr}(v, x) \not\equiv \mathsf S.$
   1. $t \equiv \mathsf S$ [Cb, with the same terms as in 4.1, using the case].
   2. $\chi$ [Transitivity, from 2 and 5.1].
   3. Suppose $\mathsf{tr}(v, x) \equiv \mathsf S.$
      1. $\sharp$ [by $\Rightarrow$ elimination, from the case and the supposition 5.3].
      2. $\mathsf{tr}(v, y) \equiv \mathsf S$ [by $\sharp$ elimination].
   4. $\theta$ [by $\Rightarrow$ introduction, which ends the supposition 5.3].
   5. Suppose $\chi.$
      1. $\theta$ [5.4].
   6. $\chi \Rightarrow \theta$ [by $\Rightarrow$ introduction, which ends the supposition 5.5].
   7. Suppose $\theta.$
      1. $\chi$ [5.2].
   8. $\theta \Rightarrow \chi$ [by $\Rightarrow$ introduction, which ends the supposition 5.7].
   9. $\chi \Leftrightarrow \theta$ [by $\curlywedge$ introduction, from 5.6 and 5.8].
6. $\chi \Leftrightarrow \theta$ [by $\curlyvee$ elimination on 3. Both cases end with this formula: 4.7 and 5.9].
7. $\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow (\chi \Leftrightarrow \theta)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. The closure of this formula, which is the theorem [by $\bigwedge$ introduction, once for each of $v,$ $x$ and $y.$ No assumption is left, so they are not free in any]. ∎

In case 5, steps 5.5 and 5.7 suppose a formula and then repeat a formula that is already true. This
is how $\Rightarrow$ introduction gives $\varphi \Rightarrow \psi$ when $\psi$ is true anyway.

**Two kinds of truth.** Truth under a truth assignment is defined inside an extension of
$\mathbf M,$ and concerns object-level formulas, which are strings of symbols. It must not be
confused with truth in an interpretation (§0.10). That belongs to the description of the
metatheory, and concerns the formulas of $\mathbf M$ and its extensions, which are strings of marks.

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
Constructor stipulations are:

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

- *The axioms.* The first two are parts 2 and 3 of Theorem 0.14. Those for sums and products are the
  Constructor stipulations of $+$ and $\cdot,$ with $\mathsf N(m)$ and $\mathsf N(n)$ among the
  assumptions. The translation of induction for $\varphi$ is part 1 of Theorem 0.14 for the
  translation of $\varphi.$
- $\bigwedge$ *introduction and* $\bigvee$ *elimination.* $\bigwedge n : \mathsf N\ \ \varphi$
  stands for $\bigwedge n\ (\mathsf N(n) \Rightarrow \varphi),$ and
  $\bigvee n : \mathsf N\ \ \varphi$ for $\bigvee n\ (\mathsf N(n) \curlywedge \varphi)$ (§0.2.4).
  So both rules allow us to use the assumption $\mathsf N(n)$ that we have added for $n.$
- $\bigwedge$ *elimination and* $\bigvee$ *introduction.* These rules put a term $t$ for $n.$ For
  the same reason, they now also need $\mathsf N(t).$ So we have to show that every term of Heyting
  arithmetic denotes a natural number if its variables do. For $\mathsf 0$ and $\mathsf S\ t,$ this
  is Formation for $\mathsf N.$ For sums, it is part 4 of Theorem 0.14. For products, it is proved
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
for the formulas of $\mathbf M$ and its extensions (§0.2.6). A condition whose free variables are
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
   variables, which substitution uses (§0.2.6).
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
other pairs of a formula and an assignment. In the proof of Theorem 0.19, $k$ is the length of a
string. There, $F(k)$ says which strings of length at most $k$ belong to the classes that are being
defined, or which values the functions that are being defined have for last arguments of length at
most $k.$

**Sources.** The second layer is a light version of the ***elementary theory of the category of
sets*** (ETCS) of Lawvere. As in ETCS, functions are central, subsets correspond to functions into
a two-element set, and the natural numbers are given by recursion: recursion on $\mathbb N$ is
Leinster's Axiom 9. Unlike ETCS, membership is primitive, and an element may belong to several
sets. In ETCS, an element of a set is a function into it from a one-element set, and subsets are
described by one-to-one functions. ETCS also takes only particular functions as given, in place of
function comprehension (§0.A.6 in [Appendix 0.A](00a-two-layers.md) outlines this alternative), and
it includes the axiom of choice, which we do not need. Leinster gives a short and readable account.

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
  symbols, as the defining stipulations Constant and Difference require (§0.5.1). Which symbols
  these are is left open. We suppose that they have been chosen.
- The class marks and function marks added by definitions denote the classes and functions for which
  all defining stipulations are true. There is exactly one such class for each of these class marks,
  and exactly one such function for each of these function marks (Theorem 0.19).

For example, $\mathsf N$ denotes the class of the strings in which any number of symbols
$\mathsf S,$ possibly none, is followed by the symbol $\mathsf 0.$ The function that $+$ denotes
takes the strings that represent $k$ and $l$ (§0.5.1) to the string that represents $k + l.$ If one
of its arguments does not belong to the class, its value is $\epsilon.$

If $T$ is $\mathbf M$ or an extension of $\mathbf M,$ then every theorem of $T$ is true in the
intended interpretation of $T$ (Lemma 0.18).

The interpretation explains why we choose the axioms that we do, but it is not part of
$\mathbf M$ or of its extensions: a proof (§0.3) uses only axioms, defining stipulations and rules.

## 0.11 Soundness, interpretation and consistency

The theorems of this section are about $\mathbf M$ and its extensions. Their proofs are not proofs
in these theories. They use the second layer (§0.9): sets, functions and classical reasoning.
For strings $a$ and $b,$ we write $a\ b$ for their concatenation. Where a statement in
this section speaks of the axioms, the defining stipulations or the theorems, it speaks of every
instance of their schemas (§0.6.2). The proofs are written with the schematic letters, and so they
check an arbitrary instance.

**Lemma 0.17 (substitution).** Let an interpretation be given. Let $\rho$ be an assignment, $t$ a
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

**Lemma 0.18 (soundness).** Let an interpretation of an extension of $\mathbf M$ be given in which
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
  for $\mathrm{val}(t, \rho).$ By Lemma 0.17, $\varphi[t/x]$ is true under $\rho.$
- $\bigvee$ introduction. By Lemma 0.17, $\varphi$ is true under $\rho[a/x],$ where $a$ is
  $\mathrm{val}(t, \rho).$
- $\bigvee$ elimination. There is a string $a$ such that $\varphi$ is true under $\rho[a/x].$ Since
  $x$ is not free in $\Gamma,$ all formulas of $\Gamma, \varphi$ are true under $\rho[a/x].$ So
  $\chi$ is true under $\rho[a/x],$ and, since $x$ is not free in $\chi,$ also under $\rho.$
- Substitutivity. $s$ and $t$ have the same value $a$ under $\rho.$ By Lemma 0.17, both
  $\varphi[s/x]$ and $\varphi[t/x]$ are true under $\rho$ if and only if $\varphi$ is true under
  $\rho[a/x].$ ∎

**Theorem 0.19 (interpretation).** Let an extension of $\mathbf M$ be given. Let a symbol be given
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

- If $a$ is empty, this is the first premise, by Lemma 0.17.
- Otherwise, $a$ is $b\ a',$ where $b$ is a symbol. By the induction hypothesis, $\varphi$ is true
  under $\rho[a'/x].$ Since $z$ is not free in $\varphi,$ it is also true under $\rho[b/z][a'/x].$
  So by the second premise, $\varphi[z\ x/x]$ is true under $\rho[b/z][a'/x].$ The value of
  $z\ x$ under this assignment is $a.$ By Lemma 0.17, $\varphi$ is true under $\rho[b/z][a/x],$ and
  so under $\rho[a/x].$

*The axioms for* $\mathsf{cond}.$ Any two strings are the same or not. So Ca and Cb say exactly
what the value is, for all arguments.

*Definitions.* We go through the definitions in their order. Suppose that it has been shown for all
earlier marks that what they denote exists and is determined.

*An inductive definition.* Constant is true, because every constant other than $\epsilon$
denotes a symbol, and Difference, because different constants have different symbols. Formation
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

These classes consist of the strings that can be built by finitely many applications of Formation:

- Every string that can be built in this way belongs to its class, by the condition from right to
  left, used once for each application.
- Conversely, every $a$ in the class of $P_i$ can be built in this way. We show this by induction on
  the length of $a.$ By the condition, $a$ is $c\ a_1 \cdots a_k.$ Each $a_j$ for which $Q_j$ is one
  of $P_1, \dots, P_r$ is shorter than $a,$ so it can be built. One more application of Formation
  then builds $a.$

*Function definitions.* The class marks in $\delta$ and $\delta_i$ are earlier ones. So for any
given parameters, it is settled whether $\delta$ or $\delta_i$ is true. If it is left out, it counts
as true. For each form, we show that for any given arguments exactly one stipulation applies, and
which value it requires. At the end, we conclude that there is exactly one such function for each
new function mark.

*An explicit definition.* If $\delta$ is true, only Explicit applies, and says that the value of
$f$ is that of $e.$ Otherwise, only Outside applies, and the value is $\epsilon.$

*A recursion on strings.* We show by induction on the length of $a$ that the stipulations
determine the value of $f$ with the last argument $a,$ whatever the other arguments are. These
other arguments are given to $\vec y$ in what follows.

- If $\delta$ is not true, only Outside applies, and the value is $\epsilon.$
- If $\delta$ is true and $a$ is empty, only Empty applies. It says that the value is that of
  $e_0.$
- Otherwise, $\delta$ is true, and $a$ is $b\ a'$ in exactly one way, where $b$ is a symbol. Only
  Symbol applies. It says that the value is that of $e_1$ when $z$ is given $b,$ and $x$ is
  given $a'.$ Every recursive call in $e_1$ has $x$ as its last argument. Since $a'$ is shorter
  than $a,$ the value of the call is known by the induction hypothesis, whatever its other
  arguments are. So the value of $e_1$ is determined, working from the innermost recursive calls
  outwards.

*A structural recursion.* We show the same, by induction on the length of the last argument $a,$ for
all the functions that the new function marks denote together. Either $a$ belongs to the class of
$P_i$ or it does not.

- If $\delta_i$ is not true, then Constructor does not apply. So only Outside applies, and the
  value is $\epsilon.$
- If $a$ does not belong to the class, then Constructor does not apply either, because by
  Formation a string $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j,$ does
  belong to it. So only Outside applies, and the value is $\epsilon.$
- If $\delta_i$ is true and $a$ belongs to the class, then Outside does not apply. By Exhaustion,
  $a$ is $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j.$ Here $c$ and
  $a_1, \dots, a_k$ are determined by $a,$ as Theorems 0.11 and 0.13 say. These are theorems of the
  extension by the definitions before this one. So are the premises $U_Q$ that Theorem 0.13 needs, as
  explained after that theorem. All axioms and defining stipulations of this extension are true. So
  Lemma 0.18 applies to it, and these theorems are true. Hence Constructor applies in exactly one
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

**Corollary 0.20 (consistency).** $\sharp$ is not a theorem of $\mathbf M,$ nor of any extension of
$\mathbf M.$

*Proof.* Let an extension of $\mathbf M$ be given, possibly $\mathbf M$ itself. Choose a different
symbol for each of its constants other than $\epsilon.$ By Theorem 0.19, the extension has an
interpretation in which all its axioms and defining stipulations are true. By Lemma 0.18, all its
theorems are true in this interpretation. But $\sharp$ is never true. ∎

**Remarks.**

- Theorem 0.19 justifies the definitions of §0.5. The defining stipulations of an extension can all
  be true together. Once the symbols for the constants are chosen, there is exactly one class for
  each new class mark, and exactly one function for each new function mark, for which they are true.
- It does not depend on the choice of the symbols which formulas are true, as long as different
  constants have different symbols. Another choice only exchanges some symbols for others in all
  strings.
- By definition, the variables range over all strings, and over nothing else. The axioms cannot
  enforce this. If variables may range over other objects than strings, there are further
  interpretations in which all axioms and defining stipulations are true.
- Corollary 0.20 is a statement about provability. By coding formulas and proofs as strings
  (§0.6.2.5), it can also be stated in an extension of $\mathbf M.$ But by Gödel's second
  incompleteness theorem, an extension in which $+$ and $\cdot$ are defined (§0.8) cannot prove its
  own consistency.
