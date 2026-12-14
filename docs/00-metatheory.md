# Chapter 0. The metatheory

The ***metatheory*** is the theory in which we reason about the logics and type systems of
later chapters. Those systems are called ***object-level***. The metatheory has two parts, both of
which are fixed once and for all:

- a theory $\mathbf M,$ which is a first-order intuitionistic theory of strings, with equality. It
  consists of a language (§0.2), rules of logic (§0.3) and axioms (§0.4);
- the forms of definition by which $\mathbf M$ may be extended (§0.5). The natural numbers, and
  the object-level systems of later chapters, are introduced by such definitions.

§0.6 says how proofs are written in English, and §0.7 proves the theorems on which the later
chapters rely. §0.8 proves two facts about $\mathbf M$ and all its extensions: their
interpretation is determined, once the basic marks have their intended meaning and a symbol is
chosen for each other constant, and they are consistent.

*First-order* means that the quantifiers of $\mathbf M$ range over strings only, and not over
classes or functions. *Intuitionistic* means that we do not assume, for every statement, that
it is true or its negation is.

## 0.1 Conventions

**Strings.** $\mathbf M$ is about strings. A ***string*** is a finite sequence of
***symbols***. It may be empty. The ***length*** of a string is the number of its symbols,
and the ***concatenation*** of two strings is the first followed by the second. Any two
symbols can be told apart, and there are always further symbols that we have not used yet.
We do not distinguish a symbol from the string that consists of this symbol alone.

**Classes.** A ***class*** is a collection of strings, given by a condition that says which
strings belong to it. For example, the strings of length 1 form a class. $\mathbf M$ speaks
about strings only. Classes occur in the intended interpretation (§0.2.6), where each class
mark (§0.2.1) denotes a class.

**Marks and schematic letters.** Just as strings are made of symbols, the formulas of
$\mathbf M$ (§0.2.3) are made of ***marks***. ***Schematic letters*** do not occur in formulas of
$\mathbf M.$ They belong to this description, and we use them to talk about the marks,
terms (§0.2.3) and formulas of $\mathbf M.$

**What we presuppose.** We can recognize written signs and tell them apart, write finite
sequences of them, and apply rules finitely often. This is enough to write the formulas of
$\mathbf M$ and to check its proofs (§0.3), because the rules refer only to how formulas are
written, and not to what they mean. To say what they mean (§0.2.6), we also presuppose
strings, classes of strings and functions on strings. §0.8 reasons about these by ordinary
induction.

## 0.2 Language

This section describes the language of $\mathbf M.$ An extension of $\mathbf M$ (§0.5) can have
more marks, but its terms and formulas are formed, read and interpreted in the same way. So everything
in this section and in §0.3 applies to $\mathbf M$ and to all its extensions.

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

Each function mark has an ***arity***, the number of terms that it takes. The basic
vocabulary has this meaning:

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
| $P, Q$ | class marks |
| $D$ | definitions (§0.5) |
| $s, t, e$ | terms (§0.2.3) |
| $\varphi, \psi, \chi, \theta$ | formulas (§0.2.3) |
| $\Gamma$ | finite lists of formulas |
| $a, b$ | strings |
| $\rho$ | assignments (§0.2.6) |
| $h, i, j, k, l, q, r$ | numbers used for counting and indexing |

For example, $(\varphi \Rightarrow \psi)$ is not itself a formula of $\mathbf M.$ It
describes the form of many formulas, one for each choice of $\varphi$ and $\psi.$

A schematic letter with an index or a prime, such as $t_1,$ $\varphi_i$ or $u',$ ranges over the
same things as the letter itself. Letters for variables that differ in the letter, the index or
the prime stand for different variables: $x,$ $y,$ $x_1$ and $x_2$ are four variables. All marks
are written upright, such as $\mathsf{Sym}$ and $\mathsf{cond},$ or are special signs, such as
$\ast.$ The notations $\varphi[t/x]$ (§0.2.4), $\mathrm{val}(t, \rho)$ (§0.2.6) and
$\Gamma \vdash \varphi$ (§0.3) also belong to this description and not to $\mathbf M.$

### 0.2.3 Terms and formulas

Terms and formulas are formed by the following rules. The sign $::=$ is read "has one of
the forms", and $\mid$ separates the forms. Each schematic letter may be replaced by anything
that it ranges over. The terms and formulas used must already be formed.

$$t ::= x \mid c \mid f(t_1, \dots, t_k) \qquad (f \text{ of arity } k)$$

$$\varphi ::= s \equiv t \mid P(t) \mid \sharp \mid (\varphi \curlywedge \psi) \mid (\varphi \curlyvee \psi) \mid (\varphi \Rightarrow \psi) \mid \bigwedge x\ \varphi \mid \bigvee x\ \varphi$$

Formulas are read as follows:

| Formula | Read as |
|---|---|
| $s \equiv t$ | $s$ and $t$ are the same string |
| $P(t)$ | $t$ belongs to the class that $P$ denotes |
| $\sharp$ | absurdity |
| $(\varphi \curlywedge \psi)$ | $\varphi$ and $\psi$ |
| $(\varphi \curlyvee \psi)$ | $\varphi$ or $\psi$ |
| $(\varphi \Rightarrow \psi)$ | if $\varphi,$ then $\psi$ |
| $\bigwedge x\ \varphi$ | for all $x,$ $\varphi$ |
| $\bigvee x\ \varphi$ | there exists $x$ such that $\varphi$ |

For example, $\mathsf{Sym}(t)$ says that $t$ is a symbol.

The logical marks differ from the object-level marks
$\bot, \wedge, \vee, \to, \forall, \exists$ of later chapters.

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
| $(t_1\ t_2 \cdots t_k)$ | $((\dots(t_1\ t_2) \cdots)\ t_k)$ |
| $(s + t)$ | $+(s, t),$ once $+$ is defined (§0.5.2) |
| $\sim\negthinspace\varphi$ | $(\varphi \Rightarrow \sharp)$ |
| $s \not\equiv t$ | $\sim\negthinspace(s \equiv t)$ |
| $(\varphi \Leftrightarrow \psi)$ | $((\varphi \Rightarrow \psi) \curlywedge (\psi \Rightarrow \varphi))$ |
| $\bigwedge x : P\ \ \varphi$ | $\bigwedge x\ (P(x) \Rightarrow \varphi)$ |
| $\bigvee x : P\ \ \varphi$ | $\bigvee x\ (P(x) \curlywedge \varphi)$ |

The outermost parentheses of a term or formula are omitted, and so are those that follow
from this order, from the strongest to the weakest:

- in terms: $s\ t,$ then $s + t;$
- in formulas: $\equiv$ and $\not\equiv,$ then quantifiers and $\sim,$ then $\curlywedge,$
  then $\curlyvee,$ then $\Rightarrow$ and $\Leftrightarrow.$

$\varphi \curlywedge \psi \curlywedge \chi$ stands for
$(\varphi \curlywedge \psi) \curlywedge \chi,$ and likewise for $\curlyvee.$

### 0.2.6 Interpretations

An ***interpretation*** says what each mark of the vocabulary denotes: a string for each
constant, a function on strings for each function mark, with as many arguments as its arity,
and a class for each class mark. It then determines which string a term denotes, and when a
formula is true.

An ***assignment*** $\rho$ gives a string $\rho(x)$ to each variable $x.$ The assignment
$\rho[a/x]$ gives $a$ to $x,$ and agrees with $\rho$ on all other variables.

**Terms.** The ***value*** $\mathrm{val}(t, \rho)$ of a term is a string:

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

A formula is ***true*** in an interpretation if it is true under every assignment.

**The intended interpretation.** $\mathbf M$ and each of its extensions have an ***intended
interpretation***. The marks of the basic vocabulary denote what §0.2.1 says. Each constant added
by a definition denotes a symbol, and different constants denote different symbols, as the
defining stipulations (New a) and (New b) require (§0.5.1). What the class marks and function marks
added by definitions denote is determined by their defining stipulations: there is exactly one
class for each of these class marks and exactly one function for each of these function marks such
that all defining stipulations are true (Theorem 0.12). For example, $\mathsf N$ denotes the class
of natural numbers, and $+$ denotes addition. By Lemma 0.11, every theorem is true.

The interpretation explains why we choose the axioms that we do, but it is not part of
$\mathbf M$ or of its extensions: a proof (§0.3) uses only axioms, defining stipulations and rules.

## 0.3 Logic

$\Gamma \vdash \varphi$ says that $\varphi$ is provable from the assumptions $\Gamma.$
The list $\Gamma$ may be empty. $\Gamma, \varphi$ is the list $\Gamma$ with $\varphi$ added
at the end, and $\vdash \varphi$ means that $\varphi$ is provable from the empty list.

The table defines exactly when $\Gamma \vdash \varphi$ holds. Each row is a rule: if the
premises hold, then so does the conclusion. $\Gamma \vdash \varphi$ holds if it can be
obtained by applying these rules finitely often. Such a sequence of applications is a
***proof***. For a logical mark, an ***introduction*** rule says how to prove a formula formed
with it, and an ***elimination*** rule says how to use one.

For example, the rule $\Rightarrow$ introduction says: if $\psi$ is provable from the
assumptions $\Gamma$ together with $\varphi,$ then $\varphi \Rightarrow \psi$ is provable
from $\Gamma$ alone.

| Rule | Premises | Conclusion |
|---|---|---|
| Assumption | $\varphi$ is in $\Gamma$ | $\Gamma \vdash \varphi$ |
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

What is provable depends on the theory. In $\mathbf M,$ there are no defining stipulations. In an
extension of $\mathbf M,$ there are those of its definitions. A ***theorem*** of $\mathbf M,$ or of
an extension, is a formula $\varphi$ with $\vdash \varphi$ in that theory.

**Three kinds of proof.** The word "proof" can refer to three things, which must be kept apart:

- **Proofs in an object-level logic.** Later chapters call them *derivations*. They are strings,
  and so they are among the things that $\mathbf M$ speaks about.
- **Proofs in** $\mathbf M$ **or in an extension.** They use its axioms, its defining stipulations
  and the rules of logic, and nothing else. The proofs in §0.7 and in later chapters, about strings
  and about object-level systems, are of this kind. They are written in English (§0.6).
- **Proofs about** $\mathbf M$ **and its extensions.** They show something about these theories
  themselves, for example that they are consistent. They use ordinary reasoning, and may refer to
  interpretations. They occur only in §0.8, and in no later chapter.

## 0.4 The axioms

When a formula with free variables is given as an axiom, the axiom is the formula with
$\bigwedge x$ in front for each free variable $x,$ in any order. The same holds for the defining
stipulations in §0.5 and the theorems in §0.7.

Each row below is one axiom, except SI, which is an ***axiom schema***: it gives one axiom for
each formula $\varphi$ in which $z$ is not free. It is the only schema. In an extension of
$\mathbf M,$ it gives one axiom for each such formula of the extension. S1 is short for S1a and
S1b together.

**Fundamental axioms.** They say what strings are.

| Label | Axiom |
|---|---|
| S1a | $(x\ y)\ z \equiv x\ (y\ z)$ |
| S1b | $\epsilon\ x \equiv x$ |
| S2 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$ |
| S3 | $\mathsf{Sym}(x) \Rightarrow x\ u \not\equiv \epsilon$ |
| S4 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \Rightarrow x \equiv y \curlyvee x \not\equiv y$ |
| SI (***string induction***) | $\varphi[\epsilon/x] \curlywedge \bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]) \Rightarrow \bigwedge x\ \varphi$ |

SI says: if $\varphi$ is true for the empty string, and remains true whenever a symbol $z$ is
put in front of a string $x,$ then $\varphi$ is true for every string.

**The axioms for** $\mathsf{cond}.$ They say what this mark means. Unlike the marks that are added
by definitions (§0.5), $\mathsf{cond}$ belongs to $\mathbf M$ itself.

| Label | Axiom |
|---|---|
| Ca | $x \equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv u$ |
| Cb | $x \not\equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv v$ |

## 0.5 Definitions and extensions

$\mathbf M$ itself never changes. Further marks are introduced by ***definitions***. A definition
consists of new marks, and of ***defining stipulations***, or ***stipulations*** for short. These
are formulas that say what the new marks mean. There are two kinds of definitions. Their exact forms
are given in §0.5.1 and §0.5.2.

| Definition | New marks | Defining stipulations |
|---|---|---|
| ***Inductive definition*** (§0.5.1) | class marks and constants | say that the new constants denote new symbols, and how the strings in the classes that the new class marks denote are built, for example $\mathsf N(x) \Rightarrow \mathsf N(\mathsf S\ x)$ |
| ***Function definition*** (§0.5.2) | function marks | say what the values of the functions that the new function marks denote are, for example $m + \mathsf 0 \equiv m$ |

**Extensions.** An ***extension*** of $\mathbf M$ is $\mathbf M$ together with a finite list of
definitions $D_1, \dots, D_n.$ We write $\mathbf M(D_1, \dots, D_n)$ for it. Its vocabulary
consists of the basic vocabulary and the new marks of all these definitions. Each $D_i$ may use
the marks of $\mathbf M(D_1, \dots, D_{i-1}),$ which are called the ***earlier*** marks. Its new
marks must be different from these. We allow $n$ to be 0, so $\mathbf M$ counts as an extension of
itself.

An extension is a fixed theory, like $\mathbf M.$ A further definition does not change it, but gives
another extension. Every theorem of $\mathbf M(D_1, \dots, D_n)$ is also a theorem of
$\mathbf M(D_1, \dots, D_n, D_{n+1})$ (Lemma 0.9). So later chapters can use the results of earlier
ones.

**Axioms and stipulations.** An extension has the axioms of $\mathbf M$ and, in addition, the
cases of SI for formulas that contain new marks. In proofs, axioms and defining stipulations are
used in the same way. But they are different in kind:

- The axioms say what strings are, and what $\mathsf{cond}$ means. We assume them.
- The defining stipulations say what the new marks mean. They are true because we define the marks in
  this way. That this is always possible is Theorem 0.12.

**Object-level systems.** Later chapters introduce each object-level system by definitions: of its
formulas, its rules and its derivations. If the system has axioms of its own, these are strings, and
part of what is defined. They are neither axioms nor defining stipulations of the extension. So we
never assume anything about an object-level system.

### 0.5.1 Inductive definitions

An inductive definition has one or more new class marks. For each new class mark $P,$ it has
defining stipulations that say how the strings in the class that $P$ denotes are built.

**The natural numbers.** The first inductive definition has the new class mark $\mathsf N,$ and
the new constants $\mathsf 0$ and $\mathsf S.$ The strings in the class that $\mathsf N$ denotes
are called ***natural numbers***. They are built in two ways, which two stipulations describe:

$$\mathsf N(\mathsf 0)$$

$$\mathsf N(x) \Rightarrow \mathsf N(\mathsf S\ x)$$

So $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and $\mathsf S\ \mathsf S\ \mathsf 0$ are natural
numbers. A third stipulation says that every natural number is built in one of these ways:

$$\mathsf N(y) \Rightarrow y \equiv \mathsf 0 \curlyvee \bigvee x\ (\mathsf N(x) \curlywedge y \equiv \mathsf S\ x)$$

The others say that $\mathsf 0$ and $\mathsf S$ denote different symbols:

$$\mathsf{Sym}(\mathsf 0) \qquad\qquad \mathsf{Sym}(\mathsf S) \qquad\qquad \mathsf 0 \not\equiv \mathsf S$$

A constant that denotes the first symbol of the strings built in one of these ways is called a
***constructor***. Its ***signature*** is a short way to write the stipulation that says how it
builds strings. The signature $\mathsf 0 : \mathsf N$ stands for the first stipulation above, and
$\mathsf S : \mathsf N \to \mathsf N$ for the second.

**Example.** The formulas of a small object-level logic are to be built in two ways: from a
natural number, giving an atomic formula, and from two formulas, giving an implication. These
object-level formulas are strings, unlike the formulas of $\mathbf M$ and its extensions. We
introduce a class mark $\mathsf{Form},$ and constants $\mathsf p$ and $\mathsf{imp},$ one for each
way. Their signatures are $\mathsf p : \mathsf N \to \mathsf{Form}$ and
$\mathsf{imp} : \mathsf{Form} \times \mathsf{Form} \to \mathsf{Form},$ which stand for these
stipulations:

$$\mathsf N(x) \Rightarrow \mathsf{Form}(\mathsf p\ x)$$

$$\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow \mathsf{Form}(\mathsf{imp}\ x\ y)$$

Again, a third stipulation says that every object-level formula is built in one of these ways:

$$\mathsf{Form}(z) \Rightarrow \bigvee x\ (\mathsf N(x) \curlywedge z \equiv \mathsf p\ x) \curlyvee \bigvee x \bigvee y\ (\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \curlywedge z \equiv \mathsf{imp}\ x\ y)$$

Further stipulations say that $\mathsf p$ and $\mathsf{imp}$ denote symbols, different from each
other and from $\mathsf 0$ and $\mathsf S.$

The signs $:,$ $\times$ and $\to$ in signatures belong to this description. They are neither marks
nor object-level signs.

**General form.** An inductive definition consists of

- new class marks $P_1, \dots, P_r;$
- new constants $c_1, \dots, c_q,$ the constructors;
- for each constructor $c,$ a signature $c : Q_1 \times \dots \times Q_k \to P,$ where $P$ is
  one of $P_1, \dots, P_r,$ and each $Q_j$ is one of them or an earlier class mark.
  If $k$ is 0, then $c$ is applied to nothing, and the signature is written $c : P.$

The signatures determine the defining stipulations:

- (New a) for each constructor $c$:

  $$\mathsf{Sym}(c)$$

- (New b) for each constructor $c$ and each constant $d$ other than $\epsilon$ that is an
  earlier one or comes before $c$ in the list $c_1, \dots, c_q$:

  $$d \not\equiv c$$

- (Formation) for each constructor $c : Q_1 \times \dots \times Q_k \to P$:

  $$Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow P(c\ x_1 \cdots x_k)$$

- (Exhaustion) for each $P$ among $P_1, \dots, P_r,$ a formula that joins by
  $\curlyvee,$ to the right of $\Rightarrow,$ one part for each constructor
  $c : Q_1 \times \dots \times Q_k \to P$:

  $$P(y) \Rightarrow \dots \curlyvee \bigvee x_1 \cdots \bigvee x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge y \equiv c\ x_1 \cdots x_k) \curlyvee \dots$$

For a constructor $c : P,$ Formation is $P(c),$ and the part in Exhaustion is
$y \equiv c.$ If $P$ has no constructor, Exhaustion for $P$ is $P(y) \Rightarrow \sharp.$

In the intended interpretation, $P_1, \dots, P_r$ denote the classes of all strings that can
be formed by finitely many applications of Formation.

### 0.5.2 Function definitions

**Example.** ***Addition*** is the function that the mark $+$ denotes. Its definition has the new
function mark $+$ of arity 2, and three defining stipulations:

$$m + \mathsf 0 \equiv m$$

$$\mathsf N(n) \Rightarrow m + \mathsf S\ n \equiv \mathsf S\ (m + n)$$

$$\sim\negthinspace\mathsf N(n) \Rightarrow m + n \equiv \epsilon$$

The first two determine the value of $m + n$ if $n$ is a natural number. The third says that
the value is $\epsilon$ if $n$ is not a natural number.

**General forms.** There are three forms of function definition. In each, $\vec y$ is a list
of variables $y_1, \dots, y_h,$ called ***parameters***, and $\vec t$ is a list of $h$ terms.
$f(\vec y, x)$ stands for $f(y_1, \dots, y_h, x),$ and for $f(x)$ if $h$ is 0.

The terms $e,$ $e_0,$ $e_1$ and $e_c$ below give the values. A term that begins with a new
function mark and is part of $e_1$ or $e_c$ is called a ***recursive call***. Its terms
$\vec t$ may again contain recursive calls.

**(a) Explicit definition.** It has one new function mark $f,$ of arity $h \ge 1.$ The constants
and function marks of $e$ are earlier ones, and its variables are among $\vec y.$

- (Explicit)

  $$f(\vec y) \equiv e$$

**(b) Recursion on strings.** It has one new function mark $f,$ of arity $h + 1.$ The variables of
$e_0$ are among $\vec y,$ and those of $e_1$ among $\vec y, z, x.$ The constants and function
marks of $e_0$ and $e_1$ are earlier ones, except that $e_1$ may contain recursive calls of
the form $f(\vec t, x).$

- (Empty)

  $$f(\vec y, \epsilon) \equiv e_0$$

- (Symbol)

  $$\mathsf{Sym}(z) \Rightarrow f(\vec y, z\ x) \equiv e_1$$

**(c) Structural recursion.** This form of definition applies to the class marks
$P_1, \dots, P_r$ of one inductive definition.

Structural recursion has one new function mark $f_i$ for each $P_i,$ of arity $h + 1.$ For each
constructor
$c : Q_1 \times \dots \times Q_k \to P_i,$ the variables of $e_c$ are among
$\vec y, x_1, \dots, x_k.$ Its constants and function marks are earlier ones, except that it
may contain recursive calls of the form $f_l(\vec t, x_j),$ where $Q_j$ is $P_l.$

- (Constructor) for each constructor $c : Q_1 \times \dots \times Q_k \to P_i$:

  $$Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow f_i(\vec y, c\ x_1 \cdots x_k) \equiv e_c$$

  If $k$ is 0, the stipulation is $f_i(\vec y, c) \equiv e_c.$

- (Outside) for each $P_i$:

  $$\sim\negthinspace P_i(x) \Rightarrow f_i(\vec y, x) \equiv \epsilon$$

The definition of addition has form (c), for the class mark $\mathsf N,$ with the parameter
$m.$

**Length.** The function mark $\mathsf{len},$ of arity 1, is defined by recursion on strings,
without parameters:

$$\mathsf{len}(\epsilon) \equiv \mathsf 0$$

$$\mathsf{Sym}(z) \Rightarrow \mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$$

In the intended interpretation, its value is the length of a string, as a natural number.

**The arithmetical extension.** The extension of $\mathbf M$ by the definitions of $\mathsf N,$
$+$ and $\mathsf{len},$ in this order, is called the ***arithmetical extension***. All extensions
that are used in later chapters begin with these three definitions.

**Class conditions.** The defining stipulations give every term a value, also for arguments
outside the classes for which the function is meant. Such a value has no significance, and
familiar laws may fail for it. For example, $(\mathsf 0 + \epsilon) + \mathsf S\ \mathsf 0$ has
the value $\mathsf S,$ but $\mathsf 0 + (\epsilon + \mathsf S\ \mathsf 0)$ has the value
$\epsilon.$ Therefore:

- A theorem about a function states the classes of its variables, unless it is true for all
  strings. For example:

  $$\bigwedge x : \mathsf N\ \bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ (x + m) + n \equiv x + (m + n)$$

- The defining stipulations of a function definition do not say to which class the values of the
  function belong. Where we need this, we prove it as a theorem. For example, the sum of two
  natural numbers is a natural number:

  $$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ \mathsf N(m + n)$$

- To say that a string is outside a class, we write $\sim\negthinspace P(x),$ and not
  $f(x) \equiv \epsilon.$

## 0.6 Proofs in English

From here on, and in all later chapters, theorems about strings and their proofs are written in
English mixed with formulas. This is only a more readable way to write formulas and proofs of an
extension of $\mathbf M.$ The extension is always the one by all definitions that have been given
up to that point, apart from those in examples.

**Statements.** Every statement about strings stands for a formula, according to the table in
§0.2.3. In addition, "not" stands for $\sim,$ and "if and only if" for $\Leftrightarrow.$ That
$x$ is a symbol means $\mathsf{Sym}(x),$ and that $x$ is a natural number means
$\mathsf N(x).$ We say that $\varphi$ is true for $t$ when we mean $\varphi[t/x].$ A theorem
that contains schematic letters other than variables is a ***schema***: it is one theorem for
each choice of these letters.

**Proofs.** The steps of a proof stand for applications of the rules of §0.3:

| In English | Rule |
|---|---|
| Suppose $\varphi.$ Then $\psi.$ | $\Rightarrow$ introduction |
| Let $x$ be any string. Then $\varphi.$ | $\bigwedge$ introduction |
| There is an $x$ such that $\varphi.$ Take such an $x.$ | $\bigvee$ elimination |
| Either $\varphi$ or $\psi.$ In the first case … In the second case … | $\curlyvee$ elimination |
| This is absurd. So this case does not occur. | $\sharp$ elimination |
| By string induction on $x$ | SI, with the statement to be proved as $\varphi$ |

In a proof by induction, the assumption that $\varphi$ is true for $x$ is called the
***induction hypothesis***. We use two things without mentioning them:

- S1a, which says that the grouping of concatenations does not matter.
- The laws of equality. Reflexivity and Substitutivity give $t \equiv s$ from $s \equiv t,$ and
  $s \equiv u$ from $s \equiv t$ and $t \equiv u.$ They also allow us to exchange equal terms in
  any formula. We write $s \equiv t \equiv u$ for
  $s \equiv t \curlywedge t \equiv u.$

**What is not allowed.** The logic is intuitionistic, so two familiar steps need a
justification:

- A proof may distinguish the cases $\varphi$ and $\sim\negthinspace\varphi$ only if
  $\varphi \curlyvee \sim\negthinspace\varphi$ has been proved. For $s \equiv t,$ this is
  Theorem 0.3.
- To derive absurdity from $\sim\negthinspace\varphi$ proves
  $\sim\sim\negthinspace\varphi,$ and not $\varphi.$ To derive absurdity from $\varphi$ does
  prove $\sim\negthinspace\varphi,$ since this is what $\sim\negthinspace\varphi$ means.

## 0.7 Consequences

The theorems of §0.7.1 are theorems of $\mathbf M.$ Those of §0.7.2 are theorems of every extension
that contains the definitions they are about, and those of §0.7.3 are theorems of the arithmetical
extension. By Lemma 0.9, all of them are also theorems of every further extension.

### 0.7.1 Strings

**Theorem 0.1.** $x\ \epsilon \equiv x.$

*Proof.* By string induction on $x.$ For $\epsilon,$ it is $\epsilon\ \epsilon \equiv \epsilon,$
which is a case of S1b. Suppose that $x\ \epsilon \equiv x,$ and let $z$ be a symbol. Then
$(z\ x)\ \epsilon \equiv z\ (x\ \epsilon) \equiv z\ x.$ ∎

**Theorem 0.2 (first symbol).** Every string is empty or begins with a symbol:

$$x \equiv \epsilon \curlyvee \bigvee y \bigvee z\ (\mathsf{Sym}(y) \curlywedge x \equiv y\ z)$$

*Proof.* By string induction on $x.$ For $\epsilon,$ the first part is true. For $z\ x,$ where
$z$ is a symbol, the second part is true. ∎

By S3, the two cases exclude each other. By S2, the symbol $y$ and the rest $z$ are determined
by $x.$

**Theorem 0.3 (equality is decidable).** Any two strings are the same or not:

$$x \equiv y \curlyvee x \not\equiv y$$

*Proof.* By string induction on $x,$ we prove
$\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y).$

*For* $\epsilon.$ Let $y$ be any string. By Theorem 0.2, either $y \equiv \epsilon,$ or $y$
begins with a symbol. In the second case, $\epsilon \not\equiv y$ by S3.

*For* $z\ x,$ where $z$ is a symbol. Let $y$ be any string. By Theorem 0.2, there are two cases.

- $y \equiv \epsilon.$ Then $z\ x \not\equiv y$ by S3.
- $y \equiv u\ v,$ where $u$ is a symbol. By S4, $z \equiv u$ or $z \not\equiv u.$ By the
  induction hypothesis, $x \equiv v$ or $x \not\equiv v.$ If $z \equiv u$ and $x \equiv v,$ then
  $z\ x \equiv y.$ In the other cases, $z\ x \not\equiv y$ by S2. ∎

### 0.7.2 Inductive definitions

In this subsection, $P_1, \dots, P_r$ are the class marks of one inductive definition, and
$c_1, \dots, c_q$ are its constructors.

**Theorem 0.4 (structural induction).** Let $\varphi_1, \dots, \varphi_r$ be formulas in which
$x_1, x_2, \dots$ are not free. For each constructor
$c : Q_1 \times \dots \times Q_k \to P_i,$ let $\chi_c$ be the formula

$$\bigwedge x_1 \cdots \bigwedge x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge \psi_1 \curlywedge \dots \curlywedge \psi_k \Rightarrow \varphi_i[c\ x_1 \cdots x_k/x])$$

Here $\psi_j$ is $\varphi_l[x_j/x]$ if $Q_j$ is $P_l,$ and $\psi_j$ is left out if $Q_j$ is an
earlier class mark. If $k$ is 0, $\chi_c$ is $\varphi_i[c/x].$ Then, for each $i$:

$$\chi_{c_1} \curlywedge \dots \curlywedge \chi_{c_q} \Rightarrow \bigwedge x : P_i\ \ \varphi_i$$

If $q$ is 0, the theorem is $\bigwedge x : P_i\ \ \varphi_i.$

In words: suppose that, for each constructor $c : Q_1 \times \dots \times Q_k \to P_i$ and all
$x_1, \dots, x_k$ with $Q_1(x_1), \dots, Q_k(x_k),$ the following holds: if $\varphi_l$ is true
for $x_j$ whenever $Q_j$ is $P_l,$ then $\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Then, for
each $i,$ $\varphi_i$ is true for every $x$ with $P_i(x).$ The formulas $\psi_j$ are the
***induction hypotheses***.

*Proof.* Suppose $\chi_{c_1}, \dots, \chi_{c_q}.$ Let $\theta_i$ be the formula

$$\bigwedge x \bigwedge u \bigwedge v\ (w \equiv u\ x\ v \curlywedge P_i(x) \Rightarrow \varphi_i)$$

The variables $u, v, w,$ and also $y, z$ and $u'$ below, are chosen so that they are not free in
$\varphi_1, \dots, \varphi_r.$ The formula $\theta_i$ says that $\varphi_i$ is true for every part
$x$ of $w$ with $P_i(x).$ We prove $\theta_1 \curlywedge \dots \curlywedge \theta_r$ by string
induction on $w.$ The theorem follows: for $x$ with $P_i(x),$ take $x$ itself for $w,$ and
$\epsilon$ for $u$ and $v.$ By S1b and Theorem 0.1, $x \equiv \epsilon\ x\ \epsilon.$

Suppose $P_i(x).$ By Exhaustion, there are a constructor
$c : Q_1 \times \dots \times Q_k \to P_i$ and $x_1, \dots, x_k$ such that
$x \equiv c\ x_1 \cdots x_k$ and $Q_1(x_1), \dots, Q_k(x_k).$ If $P_i$ has no constructor,
Exhaustion says that this case does not occur. By (New a), $c$ is a symbol. So $x$ begins with a
symbol. If $k$ is 0, this is because $c \equiv c\ \epsilon,$ by Theorem 0.1. We use this in both
parts of the induction.

*For* $\epsilon.$ Suppose $\epsilon \equiv u\ x\ v$ and $P_i(x).$ By Theorem 0.2, $u$ is empty or
begins with a symbol, and $x$ begins with a symbol. In both cases, $u\ x\ v$ begins with a symbol,
which is absurd by S3.

*For* $z\ w,$ where $z$ is a symbol. Suppose $z\ w \equiv u\ x\ v$ and $P_i(x).$ By Theorem 0.2,
there are two cases.

- $u \equiv y\ u',$ where $y$ is a symbol. By S2, $w \equiv u'\ x\ v.$ By the induction hypothesis
  $\theta_i,$ $\varphi_i$ is true for $x.$
- $u \equiv \epsilon.$ Then $z\ w \equiv c\ x_1 \cdots x_k\ v,$ and by S2,
  $w \equiv x_1 \cdots x_k\ v.$ Hence each $x_j$ is a part of $w.$ If $Q_j$ is $P_l,$ then
  $\varphi_l$ is true for $x_j$ by the induction hypothesis $\theta_l,$ and this is $\psi_j.$ So
  all the formulas to the left of $\Rightarrow$ in $\chi_c$ are true, and $\varphi_i$ is true for
  $c\ x_1 \cdots x_k.$ This is $x.$ ∎

A proof that uses this theorem is a proof ***by structural induction*** on $x.$

**Theorem 0.5 (distinctness).** Let $c$ and $d$ be different constants other than $\epsilon.$
Then

$$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l$$

*Proof.* By (New a), $c$ and $d$ are symbols. If $k$ is 0, then $c \equiv c\ \epsilon$ by Theorem
0.1, and likewise for $d$ if $l$ is 0. So if the two strings were the same, then $c \equiv d$ by
S2, against (New b). ∎

**Theorem 0.6 (unique splitting).** Let $Q$ be a class mark. Then

$$Q(x) \curlywedge Q(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$$

*Proof.* For $\mathsf{Sym},$ this is S2. The other class marks are added by inductive
definitions. We go through these in their order. So let $Q$ be one of $P_1, \dots, P_r,$ and
suppose that the theorem has been proved for all earlier class marks. We use structural induction
on $x,$ where $\varphi_i$ is

$$\bigwedge y \bigwedge u \bigwedge v\ (P_i(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v)$$

Let $c : Q_1 \times \dots \times Q_k \to P_i$ be a constructor. Suppose
$Q_1(x_1), \dots, Q_k(x_k)$ and the induction hypotheses. Let $y, u, v$ be strings with $P_i(y)$
and $c\ x_1 \cdots x_k\ u \equiv y\ v.$ By Exhaustion, $y \equiv d\ y_1 \cdots y_l$ for a
constructor $d$ of $P_i,$ where each $y_j$ belongs to the class required by the signature of $d.$
By distinctness, $d$ is $c.$ So $l$ is $k,$ and we have $Q_1(y_1), \dots, Q_k(y_k).$ By (New a)
and S2,

$$x_1\ x_2 \cdots x_k\ u \equiv y_1\ y_2 \cdots y_k\ v$$

If $k \ge 1,$ then unique splitting for $Q_1$ gives $x_1 \equiv y_1,$ and equality of the rests.
It is available for $Q_1$: as an induction hypothesis if $Q_1$ is one of $P_1, \dots, P_r,$ and
as proved before if not. Doing the same for $Q_2, \dots, Q_k$ in turn, we get $x_j \equiv y_j$ for
every $j,$ and finally $u \equiv v.$ So $c\ x_1 \cdots x_k \equiv y$ and $u \equiv v.$ ∎

**Theorem 0.7 (injectivity).** Let $c : Q_1 \times \dots \times Q_k \to P$ be a constructor with
$k \ge 1.$ Then

$$Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge Q_1(y_1) \curlywedge \dots \curlywedge Q_k(y_k) \curlywedge c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

*Proof.* By (New a) and S2, $x_1 \cdots x_k \equiv y_1 \cdots y_k.$ By Theorem 0.1, we may add
$\epsilon$ at the end of both sides. Then unique splitting for $Q_1, \dots, Q_k$ in turn gives
$x_j \equiv y_j$ for every $j.$ ∎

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
3. By (New a) and S2.
4. Suppose $\mathsf N(m).$ By number induction on $n.$ For $\mathsf 0,$
   $m + \mathsf 0 \equiv m,$ which is a natural number. Suppose $\mathsf N(n)$ and
   $\mathsf N(m + n).$ Then $m + \mathsf S\ n \equiv \mathsf S\ (m + n),$ which is a natural
   number by Formation.
5. By string induction on $x.$ For $\epsilon,$ the length is $\mathsf 0.$ If $z$ is a symbol
   and $\mathsf N(\mathsf{len}(x)),$ then
   $\mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ is a natural number by Formation. ∎

## 0.8 Theorems about the metatheory

The theorems of this section are about $\mathbf M$ and its extensions. Their proofs are not proofs in
these theories. They use ordinary reasoning about strings, classes and functions, as announced in
§0.1. For strings $a$ and $b,$ we write $a\ b$ for their concatenation.

**Lemma 0.9 (further definitions).** Every theorem of $\mathbf M(D_1, \dots, D_n)$ is a theorem of
$\mathbf M(D_1, \dots, D_n, D_{n+1}).$

*Proof.* Every formula of the first theory is a formula of the second. So every axiom of the first,
including each case of SI, is an axiom of the second. Every defining stipulation of the first is one
of the second, and the rules are the same. So every proof in the first theory is a proof in the
second. ∎

**Lemma 0.10 (substitution).** Let an interpretation be given. Let $\rho$ be an assignment, $t$ a
term, and $\rho'$ the assignment $\rho[a/x],$ where $a$ is $\mathrm{val}(t, \rho).$ Then:

1. $\mathrm{val}(s[t/x], \rho)$ is $\mathrm{val}(s, \rho').$
2. $\varphi[t/x]$ is true under $\rho$ if and only if $\varphi$ is true under $\rho'.$

*Proof.* The value of a term and the truth of a formula depend only on what the assignment gives
to their free variables. This is clear from the tables in §0.2.6.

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
preserves the property. For Assumption, Axiom and Stipulation, this is clear. For the rules for
$\sharp,$ $\curlywedge,$ $\curlyvee$ and $\Rightarrow,$ and for Reflexivity, it follows directly
from the table in §0.2.6. For the others, let $\rho$ be an assignment under which all formulas of
$\Gamma$ are true.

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

*Definitions.* We go through the definitions in their order. Suppose that what all earlier marks
denote is determined, and that we can tell for each earlier class whether a given string belongs
to it.

*An inductive definition.* (New a) is true, because every constant other than $\epsilon$ denotes a
symbol, and (New b), because different constants have different symbols. Formation and Exhaustion
are true if and only if the classes that $P_1, \dots, P_r$ denote satisfy the following condition,
for each $i$ and each string $a$:

> $a$ belongs to the class of $P_i$ if and only if there are a constructor
> $c : Q_1 \times \dots \times Q_k \to P_i$ and strings $a_1, \dots, a_k,$ such that $a$ is
> $c\ a_1 \cdots a_k,$ and each $a_j$ belongs to the class of $Q_j.$

Formation is the part from right to left, and Exhaustion the part from left to right. Each $a_j$
is shorter than $a,$ because $c$ is a symbol. So the condition says whether $a$ belongs to the
class of $P_i$ as soon as this is known for all shorter strings and all of $P_1, \dots, P_r.$
There are only finitely many ways to write $a$ as $c\ a_1 \cdots a_k,$ so we can tell. By
induction on the length of $a,$ the condition determines the classes, and there are classes that
satisfy it.

*An explicit definition.* The stipulation says what the value of $f$ is for all arguments: the
value of $e.$

*A recursion on strings.* We show by induction on the length of $a$ that the stipulations
determine the value of $f$ with the last argument $a,$ whatever the other arguments are. These
other arguments are given to $\vec y$ in what follows.

- If $a$ is empty, only (Empty) applies. It says that the value is that of $e_0.$
- Otherwise, $a$ is $b\ a'$ in exactly one way, where $b$ is a symbol. Only (Symbol) applies. It says
  that the value is that of $e_1$ when $z$ is given $b,$ and $x$ is given $a'.$ Every recursive call
  in $e_1$ has $x$ as its last argument. Since $a'$ is shorter than $a,$ the value of the call is
  known by the induction hypothesis, whatever its other arguments are. So the value of $e_1$ is
  determined, working from the innermost recursive calls outwards.

*A structural recursion.* We show the same, by induction on the length of the last argument $a,$
for all the functions that $f_1, \dots, f_r$ denote together. We can tell whether $a$ belongs to
the class of $P_i.$

- If it does not, then (Constructor) does not apply, because by Formation a string
  $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j,$ does belong to it. So only
  (Outside) applies, and the value is $\epsilon.$
- If it does, then (Outside) does not apply. By Exhaustion, $a$ is $c\ a_1 \cdots a_k,$ where each
  $a_j$ belongs to the class of $Q_j.$ Here $c$ and $a_1, \dots, a_k$ are determined by $a,$ as
  Theorems 0.5 and 0.7 say. These are theorems of the extension by the definitions before this
  one, and all its axioms and defining stipulations are true. So Lemma 0.11 applies to it, and the
  two theorems are true. Hence (Constructor) applies in exactly one way. It says that the value is
  that of $e_c$ when $x_1, \dots, x_k$ are given $a_1, \dots, a_k.$ Every recursive call in $e_c$
  has some $x_j$ as its last argument, and $a_j$ is shorter than $a.$ So its value is known by the
  induction hypothesis, and the value of $e_c$ is determined as before. ∎

**Corollary 0.13 (consistency).** $\sharp$ is not a theorem of $\mathbf M,$ nor of any extension of
$\mathbf M.$

*Proof.* By Theorem 0.12, there is an interpretation in which all axioms and defining stipulations
are true. By Lemma 0.11, all theorems are true in it. But $\sharp$ is never true. ∎

**Remarks.**

- The theorem justifies the definitions of §0.5: they add no more than names for classes and
  functions that exist, and are completely determined by the defining stipulations.
- The choice of the symbols for the constants does not matter, as long as they are different.
- By definition, the variables range over all strings, and over nothing else. The axioms cannot
  enforce this. If variables may range over other objects than strings, there are further
  interpretations in which all axioms and defining stipulations are true.
- The corollary is a statement about provability. By coding formulas and proofs as strings, it can
  also be stated in an extension of $\mathbf M.$ But by Gödel's second incompleteness theorem, an
  extension that contains arithmetic (§0.9) cannot prove its own consistency.

## 0.9 Strength

***Heyting arithmetic*** is the first-order theory of the natural numbers with addition,
multiplication and induction, in intuitionistic logic. The arithmetical extension contains it once
multiplication is defined too, with $\bigwedge n : \mathsf N$ and $\bigvee n : \mathsf N$ as its
quantifiers. Its axioms follow from the (Constructor) stipulations for the two functions and from
parts 1 to 3 of Theorem 0.8. Its rules for quantifiers also need that the sum and the product of
two natural numbers are natural numbers. For the sum, this is part 4. For the product, it is
proved in the same way.

We expect that no extension of $\mathbf M$ proves more about numbers than Heyting arithmetic does, by
coding strings as numbers. This is not proved here.
