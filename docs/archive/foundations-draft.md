# The metatheory as a formal theory (draft)

The ***metatheory*** is the theory in which we reason about the logics and type systems of
later chapters. Those systems are called ***object-level***. The metatheory is called
$\mathbf M$ below. It is a first-order intuitionistic theory of strings, with equality. It
consists of a language (§1), rules of logic (§2), and axioms: the basic ones (§3), and
those added by definitions (§4). §5 says what follows.

*First-order* means that the quantifiers of $\mathbf M$ range over strings only, and not over
classes or functions. *Intuitionistic* means that we do not assume, for every statement, that
it is true or its negation is.

## 0. Conventions

**Strings.** $\mathbf M$ is about strings. A ***string*** is a finite sequence of
***symbols***. It may be empty. The ***length*** of a string is the number of its symbols,
and the ***concatenation*** of two strings is the first followed by the second. Any two
symbols can be told apart, and there are always further symbols that we have not used yet.
We do not distinguish a symbol from the string that consists of this symbol alone.

**Classes.** A ***class*** is a collection of strings, given by a condition that says which
strings belong to it. For example, the strings of length 1 form a class. $\mathbf M$ speaks
about strings only. Classes occur in the intended interpretation (§1.6), where each class
mark (§1.1) denotes a class.

**Marks and schematic letters.** Just as strings are made of symbols, the formulas of
$\mathbf M$ (§1.3) are made of ***marks***. ***Schematic letters*** do not occur in formulas of
$\mathbf M.$ They belong to this description, and we use them to talk about the marks,
terms and formulas of $\mathbf M.$

**What we presuppose.** We can recognize written signs and tell them apart, write finite
sequences of them, and apply rules finitely often. This is enough to write the formulas of
$\mathbf M$ and to check its proofs (§2), because the rules refer only to how formulas are
written, and not to what they mean. To say what they mean (§1.6), we also presuppose
strings, classes of strings and functions on strings. To see that the theorems are true, we
reason about these by ordinary induction.

## 1. Language

### 1.1 Marks

Marks are used to form ***terms***, which denote strings, and ***formulas***, which say
something about strings. §1.3 gives the exact rules. There are seven kinds of marks. Those
of the second, third and fourth kind form the ***vocabulary*** of $\mathbf M.$ The table
shows the ***basic vocabulary***. Definitions (§4) add further marks to it.

| Kind | Used to | Marks |
|---|---|---|
| ***Variables*** | stand for an arbitrary string | $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ |
| ***Constants*** | denote one particular string | $\epsilon, \mathsf 0, \mathsf S$ |
| ***Function marks*** | form a term from one or more terms | $\mathsf{len}, \ast, \mathsf{cond}$ |
| ***Class marks*** | form a formula from one term | $\mathsf{Sym}, \mathsf N$ |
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
| $\mathsf 0, \mathsf S$ | | two different symbols, each as a string of length 1 |
| $\mathsf N$ | | the class of ***natural numbers***: the strings that consist of any number of symbols $\mathsf S,$ possibly none, followed by one $\mathsf 0$ |
| $\mathsf{len}$ | 1 | the length of a string, as a natural number |
| $\ast$ | 2 | the concatenation of two strings |
| $\mathsf{cond}$ | 4 | its third argument if the first two are the same string, and otherwise its fourth |
| $\mathsf{Sym}$ | | the class of strings that consist of one symbol |

### 1.2 Schematic letters

| Schematic letters | Range over |
|---|---|
| $x, y, z, u, v, w, m, n$ | variables |
| $c, d$ | constants |
| $f, g$ | function marks |
| $P, Q$ | class marks |
| $s, t, e$ | terms (§1.3) |
| $\varphi, \psi, \chi, \theta$ | formulas (§1.3) |
| $\Gamma$ | finite lists of formulas |
| $a$ | strings |
| $\rho$ | assignments (§1.6) |
| $h, i, j, k, l, q, r$ | numbers used for counting and indexing |

For example, $(\varphi \Rightarrow \psi)$ is not itself a formula of $\mathbf M.$ It
describes the form of many formulas, one for each choice of $\varphi$ and $\psi.$

A schematic letter with an index, such as $t_1$ or $\varphi_i,$ ranges over the same things as
the letter itself. Letters for variables that differ in the letter or in the index stand for
different variables: $x,$ $y,$ $x_1$ and $x_2$ are four variables. All marks are written
upright, such as $\mathsf S$ and $\mathsf{len},$ or are special signs, such as $\ast.$ The
notations $\varphi[t/x]$ (§1.4), $\mathrm{val}(t, \rho)$ (§1.6) and
$\Gamma \vdash \varphi$ (§2) also belong to this description and not to $\mathbf M.$

### 1.3 Terms and formulas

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

For example, $\mathsf N(t)$ says that $t$ is a natural number.

The logical marks differ from the object-level marks
$\bot, \wedge, \vee, \to, \forall, \exists$ of later chapters.

### 1.4 Free variables and substitution

In $\bigwedge x\ \varphi$ and $\bigvee x\ \varphi,$ the quantifier ***binds*** $x$: every
occurrence of $x$ in these formulas is ***bound***. An occurrence of a variable that is not
bound by any quantifier is ***free***. A variable is ***free in*** a formula if it has a free
occurrence there, and it is free in $\Gamma$ if it is free in some formula of $\Gamma.$
Every variable in a term is free in that term.

***Substitution*** replaces the free occurrences of a variable by a term. For a term $s,$
$s[t/x]$ is $s$ with $t$ in place of every occurrence of $x.$ For a formula $\varphi,$
$\varphi[t/x]$ is defined by the form of $\varphi.$ The notation $[t/x]$ applies only to what
stands directly before it, so $\bigwedge y\ \varphi[t/x]$ is $\bigwedge y\ (\varphi[t/x]).$

- If $\varphi$ begins with no quantifier, the substitution is carried out in each of its parts.
- $(\bigwedge x\ \varphi)[t/x]$ is $\bigwedge x\ \varphi,$ because $x$ is not free in it.
- $(\bigwedge y\ \varphi)[t/x]$ is $\bigwedge y\ \varphi[t/x],$ if $y$ is not free in $t$ or $x$
  is not free in $\varphi.$
- Otherwise, $(\bigwedge y\ \varphi)[t/x]$ is $\bigwedge z\ \varphi[z/y][t/x],$ where $z$ is the
  first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that is different from $x$ and occurs
  neither in $\varphi$ nor in $t.$ This keeps the variable $y$ of $t$ from being bound.
- The same holds for $\bigvee.$

### 1.5 Abbreviations

| Abbreviation | Stands for |
|---|---|
| $(s\ t)$ | $\ast(s, t)$ |
| $(t_1\ t_2 \cdots t_k)$ | $((\dots(t_1\ t_2) \cdots)\ t_k)$ |
| $(s + t)$ | $+(s, t),$ once $+$ is defined (§4.2) |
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

### 1.6 Intended interpretation

The ***intended interpretation*** says which string a term denotes, and when a formula is
true. An ***assignment*** $\rho$ gives a string $\rho(x)$ to each variable $x.$ The assignment
$\rho[a/x]$ gives $a$ to $x,$ and agrees with $\rho$ on all other variables.

**Marks.** The marks of the basic vocabulary denote what §1.1 says. Each constant added by a
definition denotes a symbol, and different constants denote different strings. The classes
that new class marks denote are described in §4.1, and the functions that new function marks
denote in §4.2.

**Terms.** The ***value*** $\mathrm{val}(t, \rho)$ of a term is a string:

| Term | Value |
|---|---|
| $x$ | $\rho(x)$ |
| $c$ | what $c$ denotes |
| $f(t_1, \dots, t_k)$ | the function that $f$ denotes, applied to $\mathrm{val}(t_1, \rho), \dots, \mathrm{val}(t_k, \rho)$ |

A term without variables is called ***closed***. Its value does not depend on $\rho.$ For
example, $\epsilon\ \mathsf 0$ and $\mathsf 0$ are different closed terms with the same value.

**Formulas.** Each formula is ***true*** under $\rho$ in exactly this case:

| Formula | True under $\rho$ if |
|---|---|
| $s \equiv t$ | $\mathrm{val}(s, \rho)$ and $\mathrm{val}(t, \rho)$ are the same string |
| $P(t)$ | $\mathrm{val}(t, \rho)$ belongs to the class that $P$ denotes |
| $\sharp$ | never |
| $\varphi \curlywedge \psi$ | $\varphi$ is true under $\rho,$ and $\psi$ is true under $\rho$ |
| $\varphi \curlyvee \psi$ | $\varphi$ is true under $\rho,$ or $\psi$ is true under $\rho$ |
| $\varphi \Rightarrow \psi$ | if $\varphi$ is true under $\rho,$ then $\psi$ is true under $\rho$ |
| $\bigwedge x\ \varphi$ | for every string $a,$ $\varphi$ is true under $\rho[a/x]$ |
| $\bigvee x\ \varphi$ | for some string $a,$ $\varphi$ is true under $\rho[a/x]$ |

The axioms are chosen to be true under every assignment. Every rule of §2 preserves this
property of $\Gamma \vdash \varphi$: under each assignment under which all formulas of
$\Gamma$ are true, $\varphi$ is true. So every theorem is true under every assignment. The
interpretation explains the choice of the axioms, but it is not part of $\mathbf M$: proofs
use only the axioms and rules.

## 2. Logic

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
| Axiom | $\varphi$ is an axiom (§3, §4) | $\Gamma \vdash \varphi$ |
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

A ***theorem*** of $\mathbf M$ is a formula $\varphi$ with $\vdash \varphi.$

## 3. Basic axioms

When a formula with free variables is given as an axiom, the axiom is the formula with
$\bigwedge x$ in front for each free variable $x,$ in any order. The same holds for the axioms
in §4 and the theorems in §5.

Each row below is one axiom, except N3, which is an ***axiom schema***: it gives one axiom
for each formula $\varphi.$ It is the only schema among the basic axioms. S1 is short for
S1a, S1b and S1c together, and likewise for the other labels with letters.

**Strings**

| Label | Axiom |
|---|---|
| S1a | $(x\ y)\ z \equiv x\ (y\ z)$ |
| S1b | $\epsilon\ x \equiv x$ |
| S1c | $x\ \epsilon \equiv x$ |
| S2 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$ |
| S3 | $\mathsf{Sym}(x) \Rightarrow x\ u \not\equiv \epsilon$ |
| S4 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \Rightarrow x \equiv y \curlyvee x \not\equiv y$ |
| S5 | $x \equiv \epsilon \curlyvee \bigvee y \bigvee z\ (\mathsf{Sym}(y) \curlywedge x \equiv y\ z)$ |

**Case distinction**

| Label | Axiom |
|---|---|
| Ca | $x \equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv u$ |
| Cb | $x \not\equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv v$ |

**Natural numbers**

| Label | Axiom |
|---|---|
| N1a | $\mathsf{Sym}(\mathsf 0)$ |
| N1b | $\mathsf{Sym}(\mathsf S)$ |
| N1c | $\mathsf 0 \not\equiv \mathsf S$ |
| N2a | $\mathsf N(\mathsf 0)$ |
| N2b | $\mathsf N(n) \Rightarrow \mathsf N(\mathsf S\ n)$ |
| N3 (***induction***) | $\varphi[\mathsf 0/n] \curlywedge \bigwedge n : \mathsf N\ \ (\varphi \Rightarrow \varphi[\mathsf S\ n/n]) \Rightarrow \bigwedge n : \mathsf N\ \ \varphi$ |

**Length**

| Label | Axiom |
|---|---|
| S6a | $\mathsf N(\mathsf{len}(x))$ |
| S6b | $\mathsf{len}(\epsilon) \equiv \mathsf 0$ |
| S6c | $\mathsf{Sym}(y) \Rightarrow \mathsf{len}(y\ x) \equiv \mathsf S\ \mathsf{len}(x)$ |

## 4. Extensions

$\mathbf M$ starts with the basic vocabulary of §1.1 and the axioms of §3, and is extended
step by step. Each step is a definition, which adds new marks and new axioms about them.
There are two kinds:

| Definition | New marks | New axioms |
|---|---|---|
| ***Inductive definition*** (§4.1) | class marks and constants | say that the new constants denote new symbols, and how the strings in the classes that the new class marks denote are built, for example $\mathsf N(x) \Rightarrow \mathsf{Form}(\mathsf p\ x)$ |
| ***Function definition*** (§4.2) | function marks | say what the values of the functions that the new function marks denote are, for example $m + \mathsf 0 \equiv m$ |

***Earlier*** marks are those that are in the vocabulary before the step.

**Induction and new marks.** N3 gives one axiom for each formula of $\mathbf M.$ After a
definition, there are more formulas, because the new marks may occur in them. N3 then
applies to these formulas too. This is so for both kinds of definition, and it comes in
addition to the axioms in the table.

### 4.1 Inductive definitions

An inductive definition adds one or more class marks to $\mathbf M.$ For each new class mark
$P,$ it also adds axioms that say how the strings in the class that $P$ denotes are built.
For the class mark $\mathsf N,$ the basic axioms N2a and N2b already do this: $\mathsf 0$ is
a natural number, and $\mathsf S\ n$ is a natural number whenever $n$ is.

**Example.** The formulas of a small object-level logic are to be built in two ways: from a
natural number, giving an atomic formula, and from two formulas, giving an implication.
These object-level formulas are strings, unlike the formulas of $\mathbf M.$ We add a class
mark $\mathsf{Form},$ and constants $\mathsf p$ and $\mathsf{imp},$ one for each way.
Two axioms say how object-level formulas are built:

$$\mathsf N(x) \Rightarrow \mathsf{Form}(\mathsf p\ x)$$

$$\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow \mathsf{Form}(\mathsf{imp}\ x\ y)$$

A third says that every object-level formula is built in one of these ways:

$$\mathsf{Form}(z) \Rightarrow \bigvee x\ (\mathsf N(x) \curlywedge z \equiv \mathsf p\ x) \curlyvee \bigvee x \bigvee y\ (\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \curlywedge z \equiv \mathsf{imp}\ x\ y)$$

A constant that denotes the first symbol of the strings built in this way is called a
***constructor***. Its ***signature*** is a short way to write the axiom that says how it
builds strings. The signature $\mathsf p : \mathsf N \to \mathsf{Form}$ stands for the first
axiom above, and $\mathsf{imp} : \mathsf{Form} \times \mathsf{Form} \to \mathsf{Form}$ for
the second. The signs $:,$ $\times$ and $\to$ in signatures belong to this description. They
are neither marks of $\mathbf M$ nor object-level marks.

**General form.** An inductive definition consists of

- new class marks $P_1, \dots, P_r;$
- new constants $c_1, \dots, c_q,$ the constructors;
- for each constructor $c,$ a signature $c : Q_1 \times \dots \times Q_k \to P,$ where $P$ is
  one of $P_1, \dots, P_r,$ and each $Q_j$ is one of them or an earlier class mark.
  If $k$ is 0, then $c$ is applied to nothing, and the signature is written $c : P.$

The signatures determine the axioms of the definition:

- (New a) for each constructor $c$:

  $$\mathsf{Sym}(c)$$

- (New b) for each constructor $c$ and each other constant $d,$ earlier or new:

  $$c \not\equiv d$$

- (Formation) for each constructor $c : Q_1 \times \dots \times Q_k \to P$:

  $$Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow P(c\ x_1 \cdots x_k)$$

- (Exhaustion) for each $P$ among $P_1, \dots, P_r,$ a formula that joins by
  $\curlyvee,$ to the right of $\Rightarrow,$ one part for each constructor
  $c : Q_1 \times \dots \times Q_k \to P$:

  $$P(y) \Rightarrow \dots \curlyvee \bigvee x_1 \cdots \bigvee x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge y \equiv c\ x_1 \cdots x_k) \curlyvee \dots$$

For a constructor $c : P,$ the Formation axiom is $P(c),$ and the part in Exhaustion is
$y \equiv c.$ If $P$ has no constructor, its Exhaustion axiom is $P(y) \Rightarrow \sharp.$

In the intended interpretation, $P_1, \dots, P_r$ denote the classes of all strings that can
be formed by finitely many applications of Formation. In particular, these strings satisfy
Exhaustion.

In the example, the first two axioms are Formation, and the third is Exhaustion. (New a) and
(New b) say that $\mathsf p$ and $\mathsf{imp}$ denote symbols, different from each other and
from what all earlier constants denote.

### 4.2 Function definitions

**Example.** ***Addition*** is the function that the mark $+$ denotes. Its definition adds
the function mark $+$ of arity 2, with three axioms:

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

**(a) Explicit definition.** It adds one function mark $f,$ of arity $h \ge 1.$ The constants
and function marks of $e$ are earlier ones, and its variables are among $\vec y.$

- (Explicit)

  $$f(\vec y) \equiv e$$

**(b) Recursion on strings.** It adds one function mark $f,$ of arity $h + 1.$ The variables of
$e_0$ are among $\vec y,$ and those of $e_1$ among $\vec y, z, x.$ The constants and function
marks of $e_0$ and $e_1$ are earlier ones, except that $e_1$ may contain recursive calls of
the form $f(\vec t, x).$

- (Empty)

  $$f(\vec y, \epsilon) \equiv e_0$$

- (Symbol)

  $$\mathsf{Sym}(z) \Rightarrow f(\vec y, z\ x) \equiv e_1$$

**(c) Structural recursion.** This form of definition applies to the class marks
$P_1, \dots, P_r$ of one inductive definition. It also applies when $P_1$ is $\mathsf N,$
which was introduced in §1.1, with its axioms in §3. In that case, $r$ is 1, and the
constructors are $\mathsf 0 : \mathsf N$ (axiom N2a) and
$\mathsf S : \mathsf N \to \mathsf N$ (axiom N2b).

Structural recursion adds one function mark $f_i$ for each $P_i,$ of arity $h + 1.$ For each
constructor
$c : Q_1 \times \dots \times Q_k \to P_i,$ the variables of $e_c$ are among
$\vec y, x_1, \dots, x_k.$ Its constants and function marks are earlier ones, except that it
may contain recursive calls of the form $f_j(\vec t, x_l),$ where $Q_l$ is $P_j.$

- (Constructor) for each constructor $c : Q_1 \times \dots \times Q_k \to P_i$:

  $$Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow f_i(\vec y, c\ x_1 \cdots x_k) \equiv e_c$$

  If $k$ is 0, the axiom is $f_i(\vec y, c) \equiv e_c.$

- (Outside) for each $P_i$:

  $$\sim\negthinspace P_i(x) \Rightarrow f_i(\vec y, x) \equiv \epsilon$$

The definition of addition has form (c), for the class mark $\mathsf N,$ with the parameter
$m.$

In the intended interpretation, the new function marks denote the functions on strings for
which these axioms are true. There is exactly one choice of such functions, for two reasons:

- For all arguments, exactly one axiom applies, in exactly one way. In (a), there is only one
  axiom. In (b), this follows from S2, S3 and S5. In (c), the last argument belongs to the
  class that $P_i$ denotes or it does not. If it does, it is built by exactly one constructor
  from exactly one list of strings, by Exhaustion, distinctness and injectivity (§5). For
  $\mathsf N,$ Exhaustion follows from N3. If it does not, only (Outside) applies, by
  Formation.
- Every recursive call has a shorter string as its last argument, whatever its other arguments
  are.

**Class conditions.** The axioms give every term a value, also for arguments outside the
classes for which the function is meant. Such a value has no significance, and familiar laws
may fail for it. For example, $(\mathsf 0 + \epsilon) + \mathsf S\ \mathsf 0$ has the value
$\mathsf S,$ but $\mathsf 0 + (\epsilon + \mathsf S\ \mathsf 0)$ has the value $\epsilon.$
Therefore:

- A theorem about a function states the classes of its variables, unless it is true for all
  strings. For example:

  $$\bigwedge x : \mathsf N\ \bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ (x + m) + n \equiv x + (m + n)$$

- The axioms of a function definition do not say to which class the values of the function
  belong. Where we need this, we prove it as a theorem. For example, the sum of two natural
  numbers is a natural number:

  $$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ \mathsf N(m + n)$$

- To say that a string is outside a class, we write $\sim\negthinspace P(x),$ and not
  $f(x) \equiv \epsilon.$

## 5. Consequences

Each of the following is proved from the axioms and from those before it. The proofs are only
indicated.

1. **String induction.** Let $\varphi$ be a formula in which $z$ is not free. Then this is a
   theorem:

   $$\varphi[\epsilon/x] \curlywedge \bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]) \Rightarrow \bigwedge x\ \varphi$$

   It says: if $\varphi$ is true for the empty string, and remains true when any symbol $z$ is
   put in front of $x,$ then $\varphi$ is true for every string $x.$

   *Proof.* By N3 for the formula $\bigwedge x\ (\mathsf{len}(x) \equiv n \Rightarrow \varphi),$
   where $n$ is not free in $\varphi,$ with S5 and S6.

2. **Equality is decidable.** This is a theorem:

   $$x \equiv y \curlyvee x \not\equiv y$$

   *Proof.* By string induction for the formula
   $\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y),$ with S4.

3. **Structural induction.** Let $P_1, \dots, P_r$ be the class marks of one inductive
   definition, with the constructors $c_1, \dots, c_q,$ and let $\varphi_1, \dots, \varphi_r$ be
   formulas in which $x_1, x_2, \dots$ are not free. For each constructor
   $c : Q_1 \times \dots \times Q_k \to P_i,$ let $\chi_c$ be the formula

   $$\bigwedge x_1 \cdots \bigwedge x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge \psi_1 \curlywedge \dots \curlywedge \psi_k \Rightarrow \varphi_i[c\ x_1 \cdots x_k/x])$$

   Here $\psi_j$ is $\varphi_l[x_j/x]$ if $Q_j$ is $P_l,$ and $\psi_j$ is left out if $Q_j$ is an
   earlier class mark. If $k$ is 0, $\chi_c$ is $\varphi_i[c/x].$ Then this is a theorem for
   each $i$:

   $$\chi_{c_1} \curlywedge \dots \curlywedge \chi_{c_q} \Rightarrow \bigwedge x : P_i\ \ \varphi_i$$

   If $q$ is 0, the theorem is $\bigwedge x : P_i\ \ \varphi_i.$

   *Proof.* Let $\theta_i$ be the formula
   $\bigwedge x \bigwedge u \bigwedge v\ (w \equiv u\ x\ v \curlywedge P_i(x) \Rightarrow \varphi_i),$
   where $u, v, w$ are not free in $\varphi_1, \dots, \varphi_r.$ By string induction on $w$ for
   $\theta_1 \curlywedge \dots \curlywedge \theta_r,$ with Exhaustion. Then we take $x$ for $w,$
   and $\epsilon$ for $u$ and $v.$

   For $\mathsf N,$ with the constructors $\mathsf 0$ and $\mathsf S,$ the theorem follows from
   N3.

4. **Distinctness.** Let $c$ and $d$ be different constants other than $\epsilon.$ Then this is
   a theorem:

   $$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l$$

   *Proof.* By S1 and S2, with New or N1.

5. **Unique splitting.** Let $Q$ be a class mark. Then this is a theorem:

   $$Q(x) \curlywedge Q(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$$

   *Proof.* For $\mathsf{Sym},$ this is S2. For the others, by structural induction, first for
   $\mathsf N$ and then for the inductive definitions in their order, with Exhaustion and
   distinctness. For $\mathsf N,$ Exhaustion follows from N3.

6. **Injectivity.** Let $c : Q_1 \times \dots \times Q_k \to P$ be a constructor with $k \ge 1.$
   Then this is a theorem:

   $$Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge Q_1(y_1) \curlywedge \dots \curlywedge Q_k(y_k) \curlywedge c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

   *Proof.* By S1, S2 and unique splitting.

Chapter 1, §1.7 and §1.8, defines rule sets and derivations, and proves rule induction and
inversion from these theorems.

**Strength.** ***Heyting arithmetic*** is the first-order theory of the natural numbers with
addition, multiplication and induction, in intuitionistic logic. $\mathbf M$ contains it once
addition and multiplication are defined, with $\bigwedge n : \mathsf N$ and
$\bigvee n : \mathsf N$ as its quantifiers. We expect $\mathbf M$ to prove no more about
numbers than Heyting arithmetic does, by coding strings as numbers. This is not proved here.
