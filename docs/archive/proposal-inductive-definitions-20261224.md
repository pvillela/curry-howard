# Proposal: the general form of inductive definitions

**Replaced on 2026-12-27** by [chapter 4](../04-inductive-types.md). The author rejected this
document: it defines "inductive" as a property, uses words such as *list* and *judgment* wrongly or
too early, and does not fit into the build-up of the book. No decision is needed on it. The numbers
of chapters below are those of the earlier plan.

**The purpose.** The theory $\mathbf T$ of the book is to have a general form of inductive
definitions: one form in which types such as the numbers, lists, formulas and derivations can all be
defined. This was decided in
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md) §8, decision 5.
This document proposes the exact form. The author has to make three decisions about it (§11).

**What is already decided.** [design.md](design.md) §2.3 fixes these points:

- A definition may define a single type, or a family of types, such as the lists of $n$ elements for
  each number $n.$
- Each definition defines one type or one family. Several definitions that need each other are not
  allowed.
- Each type has constructors and one recursor. §1.1 and §1.4 explain these words.

**References.** The *trial* is the draft of the first chapters of the book: [chapter
0](../00-theories-and-metatheory.md), [chapter 1](../01-numbers-signs-and-lists.md),
[chapter 2](../02-expressions.md) and [chapter 3](../03-judgments-and-derivations.md). "Trial §2.5" is a section of the trial.
All its definitions and lemmas, such as Lemma 2.3, are cited by their numbers alone, because this
document has no numbered definitions and lemmas of its own. A section number alone, such as §2.2, is
a section of this document. "Chapter 9" is a chapter of the book.

**Contents.**

- *From examples to the definition* (§1): what an inductive type is, developed from the numbers, the
  formulas of a small logic, and a type of trees;
- *New expressions* (§2);
- *Which definitions are allowed* (§3), and why;
- *The type of the recursor* (§4);
- *The equations of the recursor* (§5);
- *The rules* (§6);
- *What can be proved about inductive types* (§7), with the exact form of the definition;
- *What changes in the book* (§8);
- *Comparison with Lean, and other possibilities* (§9);
- *What was checked* (§10);
- *Decisions* (§11);
- *Sources* (§12).

**Which parts the decisions need.** Decision 1 needs §1 and §9.2, decision 2 needs §2.2, and
decision 3 needs §8. The exact definitions in §3 to §6 and the proofs in §7 can be left for later.

## 1. From examples to the definition

An *inductive type* (§1.5) is a type whose elements are all obtained from a few given elements and
functions, each element in only one way. This section leads from three examples to an exact
definition. It has six parts:

- *Three examples* (§1.1);
- *Functions defined by recursion* (§1.2), and what can go wrong with them;
- *The notation* (§1.3);
- *The rule of recursion* (§1.4);
- *The definition* (§1.5);
- *What follows* (§1.6).

All types, elements and functions in this section are those of $\mathbf T.$ Each of them is given by
an expression.

### 1.1 Three examples

**Constructors.** A type of the kind considered here is introduced by a definition. The definition
introduces the new type together with its ***constructors***. Each constructor is an element of the
new type, or a function whose values are elements of the new type. The definition says how many
constructors there are, and which type each of them has. It says nothing else about them. Three
examples are used from here on:

| Type | Constructors | Meaning |
|---|---|---|
| $N,$ the numbers | $\mathsf{zero},$ an element of $N;$ $\mathsf{succ},$ a function from $N$ to $N$ | $\mathsf{succ}\ n$ is the number after $n.$ |
| $\mathsf{Form},$ the formulas of a small logic that has only implication | $\mathsf{atom},$ a function from $N$ to $\mathsf{Form};$ $\mathsf{imp},$ a function that takes two elements of $\mathsf{Form}$ to an element of $\mathsf{Form}$ | $\mathsf{atom}\ n$ is the propositional variable with the number $n.$ $\mathsf{imp}\ a\ b$ is the implication "if $a,$ then $b$". |
| $\mathsf{Tree},$ the trees in which each node, except the leaves, has infinitely many branches, one for each number | $\mathsf{leaf},$ an element of $\mathsf{Tree};$ $\mathsf{node},$ a function that takes each function from $N$ to $\mathsf{Tree}$ to an element of $\mathsf{Tree}$ | $\mathsf{leaf}$ is the tree without branches. The branches of $\mathsf{node}\ h$ are $h\ 0,$ $h\ 1,$ $h\ 2$ and so on. |

We write 0 for $\mathsf{zero},$ 1 for $\mathsf{succ}\ \mathsf{zero},$ and so on. For example,
$\mathsf{imp}\ (\mathsf{atom}\ 0)\ (\mathsf{imp}\ (\mathsf{atom}\ 1)\ (\mathsf{atom}\ 0))$ is a
formula. It says: if the variable 0, then, if the variable 1, then the variable 0.

**Arguments of constructors.** An argument of a constructor is called ***recursive*** if it is an
element of the new type, or a function with values in the new type. The other arguments are called
***ordinary***. The table shows all arguments in the three examples:

| Constructor | Its arguments |
|---|---|
| $\mathsf{zero}$ and $\mathsf{leaf}$ | none |
| $\mathsf{succ}$ | one recursive argument, which is a number |
| $\mathsf{atom}$ | one ordinary argument, which is a number. The new type is $\mathsf{Form},$ and not $N.$ |
| $\mathsf{imp}$ | two recursive arguments, which are formulas |
| $\mathsf{node}$ | one recursive argument, which is a function with values in $\mathsf{Tree}$ |

**What each example adds.**

- *The numbers* are the simplest case. A number is obtained by a chain of steps: $\mathsf{zero},$
  $\mathsf{succ}\ \mathsf{zero},$ and so on.
- *The formulas* have a constructor with an ordinary argument, and one with two recursive arguments.
  So a formula is not obtained by a chain of steps. To obtain $\mathsf{imp}\ a\ b,$ both $a$ and $b$
  have to be obtained before.
- *The trees* have a constructor whose recursive argument is a function. To obtain
  $\mathsf{node}\ h,$ infinitely many trees have to be obtained before: $h\ 0,$ $h\ 1$ and so on.
  Nevertheless, a tree is given by a finite expression, because $h$ is one expression.

### 1.2 Functions defined by recursion

**Example (numbers).** The function $R$ that doubles a number is defined by two equations, one for
each constructor of $N$:

$$R\ \mathsf{zero} = \mathsf{zero} \qquad\qquad R\ (\mathsf{succ}\ n) = \mathsf{succ}\ (\mathsf{succ}\ (R\ n))$$

**Example (formulas).** The function $R$ that increases the number of each variable in a formula by
1 is defined by two equations, one for each constructor of $\mathsf{Form}$:

$$R\ (\mathsf{atom}\ n) = \mathsf{atom}\ (\mathsf{succ}\ n) \qquad\qquad R\ (\mathsf{imp}\ a\ b) = \mathsf{imp}\ (R\ a)\ (R\ b)$$

**Composition.** For a tree $\mathsf{node}\ h,$ the values of $R$ for all branches are needed. They
are the values of one function. Let $h$ be a function with values in a type $M,$ and $R$ a function
on $M.$ Then $R \circ h$ is the function whose value for each $z$ is $R\ (h\ z).$ If $h$ has several
arguments, for example $z$ and $z',$ the value of $R \circ h$ for them is $R\ (h\ z\ z').$

**The general form of the equations.** Let $P$ be the type of the values of $R.$ The table shows
what has to be given to define $R,$ and the equations for $R$:

| Type | Given | Equations |
|---|---|---|
| $N$ | an element $b$ of $P,$ and a function $g$ with values in $P$ | $R\ \mathsf{zero} = b$ and $R\ (\mathsf{succ}\ n) = g\ n\ (R\ n)$ |
| $\mathsf{Form}$ | two functions $f$ and $g$ with values in $P$ | $R\ (\mathsf{atom}\ n) = f\ n$ and $R\ (\mathsf{imp}\ a\ b) = g\ a\ b\ (R\ a)\ (R\ b)$ |
| $\mathsf{Tree}$ | an element $b$ of $P,$ and a function $g$ with values in $P$ | $R\ \mathsf{leaf} = b$ and $R\ (\mathsf{node}\ h) = g\ h\ (R \circ h)$ |

For example, the function that doubles a number has $g\ n\ r = \mathsf{succ}\ (\mathsf{succ}\ r).$
The value of $g$ need not depend on all of its arguments. In this example, it does not depend on
$n.$

**Definition (recursive definition).** Let $M$ and $P$ be types. Let finitely many elements of $M$
and functions with values in $M$ be given. We call them $c_0,$ $c_1$ and so on. For each argument of
these functions that is an element of $M$ or a function with values in $M,$ let it be fixed whether
it is recursive or ordinary. All other arguments are ordinary. A ***recursive definition*** of a
function $R$ from $M$ to $P$ consists of the following, for each $c_j$:

- If $c_j$ has no arguments: an element $g_j$ of $P,$ and the equation $R\ c_j = g_j.$
- If $c_j$ has arguments: a function $g_j$ with values in $P,$ and the equation that says that the
  value of $R$ for the value of $c_j$ is the value of $g_j$ for these arguments, in this order:
  1. all arguments of $c_j;$
  2. for each recursive argument of $c_j,$ either $R\ m,$ if the argument is an element $m$ of $M,$
     or $R \circ h,$ if it is a function $h$ with values in $M.$

A function ***satisfies*** the recursive definition if all of these equations are true for it.

**What can go wrong.** This definition does not require that $c_0,$ $c_1$ and so on are the
constructors of $M.$ So we can ask for which elements and functions such equations define a
function. The next two examples show that they do not always do so.

**Example (no function).** Let $M$ be the type with only one element $\mathsf{star}.$ Let $c_0$ be
$\mathsf{star},$ and let $c_1$ be the identity function $\mathsf{id}$ on $M,$ with a recursive
argument. We take the recursive definition of a function $R$ to the numbers with the equations
$R\ \mathsf{star} = \mathsf{zero}$ and $R\ (\mathsf{id}\ m) = \mathsf{succ}\ (R\ m)$:

1. $R\ \mathsf{star} = \mathsf{zero}$ [first equation].
2. $R\ \mathsf{star} = \mathsf{succ}\ (R\ \mathsf{star})$ [second equation, because
   $\mathsf{id}\ \mathsf{star}$ is $\mathsf{star}$].
3. $\mathsf{zero} = \mathsf{succ}\ \mathsf{zero}$ [from 1 and 2].

This is false, so no function satisfies both equations. The reason is that $\mathsf{star}$ is
reached in two ways: as $c_0,$ and as a value of $c_1.$

**Example (two functions).** Let $M$ be $N.$ Let $c_0$ be $\mathsf{zero},$ and let $c_1$ be the
function that adds 2. We take the recursive definition of a function $R$ to the truth values with
the equations $R\ 0 = \mathsf{yes}$ and $R\ (n + 2) = R\ n.$ Two functions satisfy it:

- the function whose value is always $\mathsf{yes};$
- the function whose value is $\mathsf{yes}$ for even numbers, and $\mathsf{no}$ for odd numbers.

The reason is that the odd numbers are not reached from 0 by adding 2. So the equations say nothing
about their values.

**Two requirements.** The examples show what is needed, so that each recursive definition defines
exactly one function:

- Every element of $M$ is reached.
- No element of $M$ is reached in two ways.

The expressions of $\mathbf T$ meet the same requirements in the Description. Every expression is an
entry of a construction (trial, Definitions 1.17 and 2.1), and it can be read in only one way (Lemma
2.2). From this it follows that functions can be defined by recursion on expressions (Lemma 2.3).

**The way to the definition.** One could call $M$ inductive if every recursive definition of a
function from $M$ to any type $P$ is satisfied by exactly one function. But this would be a
condition on all types and all functions, and these are not given as finite objects. So such a
definition would not be finitary. §1.5 states the two requirements instead, by means of expressions.
For this, a notation (§1.3) and a rule (§1.4) are needed. That each recursive definition defines
exactly one function is then a theorem (§7.3).

### 1.3 The notation

In Lean, the type of the numbers is defined as follows:

```lean
inductive N : Type where
  | zero : N
  | succ : N → N
```

The definition mentions $N$ itself in the types of the constructors. In $\mathbf T,$ the same type
is written as an expression, with a new sign $\mu$:

$$(\mu x : \mathsf U_0.\ x \mid x \to x)$$

The variable $x$ stands for the type that is being defined. So $x$ does here what the name $N$ does
in Lean:

| In Lean | In the expression | Read |
|---|---|---|
| `inductive N : Type` | $\mu x : \mathsf U_0.$ | the type $x$ in $\mathsf U_0$ with these constructors: |
| `zero : N` | $x$ | an element of $x$ |
| | $\mid$ | and |
| `succ : N → N` | $x \to x$ | a function from $x$ to $x$ |

The expressions that are listed after the dot are called the ***constructor types***. The three
examples of §1.1 are written as follows:

| Type | Expression | Constructor types |
|---|---|---|
| $N$ | $(\mu x : \mathsf U_0.\ x \mid x \to x)$ | $x,$ and $x \to x$ |
| $\mathsf{Form}$ | $(\mu x : \mathsf U_0.\ N \to x \mid x \to x \to x)$ | $N \to x,$ and $x \to x \to x$ |
| $\mathsf{Tree}$ | $(\mu x : \mathsf U_0.\ x \mid (N \to x) \to x)$ | $x,$ and $(N \to x) \to x$ |

**Comparison with** $\lambda$ **and** $\Pi.$ All three signs are followed by a bound variable. With
$\lambda$ and $\Pi,$ the variable stands for any element of a type. With $\mu,$ the variable stands
for one thing: the type for which the whole expression stands.

**The constructors have numbers in place of names.** The constructors of $N$ are written
$(\mathsf c_0\ N)$ and $(\mathsf c_1\ N),$ that is, constructor number 0 and constructor number 1 of
$N.$ We name them $\mathsf{zero}$ and $\mathsf{succ}.$ The type of a constructor is found in the
expression. The constructor type with the number 1 is $x \to x,$ and with $N$ in place of $x,$ this
is $N \to N.$

**Families of types.** A definition can also introduce a type for each element of another type. For
example, let $A$ be a type, and consider the lists of $n$ elements of $A,$ for each number $n.$ They
are written as follows:

$$(\mu x : N \to \mathsf U_0.\ x\ \mathsf{zero} \mid \Pi n : N.\ A \to x\ n \to x\ (\mathsf{succ}\ n))$$

Here, $x$ stands for a function whose value for each number $n$ is a type, namely the type of the
lists of $n$ elements. The first constructor is the list without elements. The second one takes a
number $n,$ an element of $A$ and a list of $n$ elements to a list of $\mathsf{succ}\ n$ elements.

**Which expressions stand for types.** Not every expression with $\mu$ stands for a type. Which of
them do is stated by conditions on signs (§3) and by a rule (§6). If $(\mu x : \mathsf U_i.\ B)$ is
one of them, we call it a $\mu$-***type***.

### 1.4 The rule of recursion

The notation only lists the types of the constructors. A rule of $\mathbf T$ gives it its meaning,
as the rules of chapter 3 do for $\lambda.$ The rule says that recursive definitions with the
constructors define functions. It differs from §1.2 in three points:

- *The type of the values may vary.* For each number $n,$ $R\ n$ is an element of a type $p\ n,$ and
  not of one fixed type $P.$ This makes proofs by induction possible, as shown below.
- *The equations hold by computation.* They are judgments with $\equiv.$
- *The rule says only that there is a function* $R.$ That there is only one can be proved. This is
  shown below for the numbers, and in §7.3 in general.

**The rule, for the numbers.** Suppose that the following are given:

- for each number $n,$ a type $p\ n;$
- an element $b$ of $p\ \mathsf{zero};$
- for each number $n$ and each element $r$ of $p\ n,$ an element $g\ n\ r$ of
  $p\ (\mathsf{succ}\ n).$

Then there is a function $R$ whose value for each number $n$ is an element of $p\ n,$ and for which
these two equations hold:

$$R\ \mathsf{zero} \equiv b \qquad\qquad R\ (\mathsf{succ}\ n) \equiv g\ n\ (R\ n)$$

The function $R$ is written $\mathsf r_k\ N\ p\ b\ g.$ The new sign $\mathsf r_k$ is called the
***recursor***, and $k$ is the number of the universe to which the types $p\ n$ belong.

In §6, this rule appears as two rules. *Recursor* says that there is the function $R,$ and
*Computation of recursors* gives the equations. For $N,$ the type of the recursor is:

$$\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$$

**The rule, for the formulas.** Suppose that the following are given:

- for each formula $a,$ a type $p\ a;$
- for each number $n,$ an element $f\ n$ of $p\ (\mathsf{atom}\ n);$
- for all formulas $a$ and $b,$ each element $r$ of $p\ a$ and each element $s$ of $p\ b,$ an
  element $g\ a\ b\ r\ s$ of $p\ (\mathsf{imp}\ a\ b).$

Then there is a function $R$ whose value for each formula $a$ is an element of $p\ a,$ and for which
these two equations hold:

$$R\ (\mathsf{atom}\ n) \equiv f\ n \qquad\qquad R\ (\mathsf{imp}\ a\ b) \equiv g\ a\ b\ (R\ a)\ (R\ b)$$

**Other inductive types.** The rule is similar for them, with one given element or function for each
constructor. §4 gives the types of what must be given, §5 the equations, and §6 the rules.

**Statements in** $\mathbf T.$ A statement about elements and functions, such as "every number is
equal to itself", is written in $\mathbf T$ as an expression that stands for a type. The elements of
this type are the proofs of the statement. In the table, $S$ and $S'$ are statements:

| In words | The type |
|---|---|
| for every element $t$ of $M,$ $S$ | $\Pi t : M.\ S$ |
| if $S,$ then $S'$ | $S \to S'$ |
| $a$ is equal to $b$ | the type for $a$ and $b$ of the family of equalities (§3.2) |
| not $S$ | $S \to \emptyset,$ where $\emptyset$ is the empty type (§3.2) |

That a statement $S$ ***can be proved*** in a context $\Gamma$ means: there is an expression $a$ for
which the judgment $\Gamma \vdash a : S$ can be derived.

**What follows from the rule, for the numbers.** All of the following can be proved in $\mathbf T$:

- *Induction.* Let $p\ n$ be a statement about $n.$ Then $b$ is a proof for $\mathsf{zero},$ and $g$
  gives a proof for $\mathsf{succ}\ n$ from each proof for $n.$ By the rule, $R\ n$ is a proof for
  each $n.$ For the formulas, there are two induction hypotheses in the case of
  $\mathsf{imp}\ a\ b,$ one for $a$ and one for $b.$
- *There is only one such function.* Suppose that $S$ satisfies the same two equations. We prove by
  induction that $R\ n$ is equal to $S\ n.$ For $\mathsf{zero},$ both values are $b.$ For
  $\mathsf{succ}\ n,$ they are $g\ n\ (R\ n)$ and $g\ n\ (S\ n),$ which are equal if $R\ n$ is equal
  to $S\ n.$
- *Zero is not a successor.* Choose a function $R$ whose values are types: $R\ \mathsf{zero}$ is a
  type with an element, and $R\ (\mathsf{succ}\ n)$ is the empty type. If $\mathsf{zero}$ were equal
  to $\mathsf{succ}\ n,$ then these two types would be equal, and the empty type would have an
  element.
- *Different numbers have different successors.* Choose a function $R$ with
  $R\ (\mathsf{succ}\ n) \equiv n.$ If $\mathsf{succ}\ m$ is equal to $\mathsf{succ}\ n,$ then
  $R\ (\mathsf{succ}\ m)$ is equal to $R\ (\mathsf{succ}\ n),$ that is, $m$ is equal to $n.$

In the Description, induction and the last two statements are taken as given (trial §1.1.1). In
$\mathbf T,$ they follow from the one rule.

### 1.5 The definition

This section makes the two requirements of §1.2 exact. The definition is about a type $M$ in a
universe $\mathsf U_i,$ and a list of elements of $M$ and functions with values in $M.$ $M$ need not
be a $\mu$-type, and if it is one, the list need not consist of its constructors. A context $\Gamma$
is fixed, in which $M$ and the entries of the list are given.

**Definition (list for a type).** A ***list for*** $M$ consists of finitely many entries in a
certain order. It is a list of the Description (trial §1.1.1). Each entry consists of two
expressions:

- an expression $c$ that stands for an element of $M$ or for a function with values in $M;$
- a constructor type $C,$ in which the variable $x$ marks the type of the value and of the recursive
  arguments. With $M$ in place of $x,$ $C$ is the type of $c.$

Each such $c$ is called a ***constructor of*** $M$ ***with respect to*** the list. If $M$ is a
$\mu$-type, then the constructors of $M$ without this addition are $(\mathsf c_0\ M),$
$(\mathsf c_1\ M)$ and so on. They form a list for $M,$ together with the constructor types in the
expression $M.$

**Example (lists for** $N$**).** $\mathsf{zero}$ with $x,$ and $\mathsf{succ}$ with $x \to x,$ is
the list of the constructors of $N.$ Another list for $N$ is $\mathsf{zero}$ with $x,$ and the
function that adds 2 with $x \to x.$

**Why the constructor types belong to the list.** They say which arguments are recursive. For
example, the identity function on $N$ can be an entry with the constructor type $x \to x$ or with
$N \to x.$ In both cases, it has the type $N \to N.$ With $x \to x,$ a number has to be reached
before it can be the argument. With $N \to x,$ any number can be the argument.

**The ways to reach an element.** Let a list for $M$ be given. We define a family $W$ of types. For
each element $t$ of $M,$ the elements of $W\ t$ are the ***ways to reach*** $t.$ The family is
written with $\mu,$ and has one constructor for each entry $c$ of the list. The arguments of this
constructor are:

1. all arguments of $c;$
2. for each recursive argument of $c,$ either an element of $W\ m,$ if the argument is an element
   $m$ of $M,$ or a function whose value for each $z$ is an element of $W\ (h\ z),$ if it is a
   function $h$ with values in $M.$

The value of the constructor is an element of $W\ t,$ where $t$ is the value of $c$ for its
arguments. §7.1 gives a function of the Description that calculates the expression $W$ from the
list.

**Example (ways to reach an element).** The table shows $W$ for the constructors of the three types
of §1.1. In $W,$ the bound variable is $y$:

| Type | $W$ |
|---|---|
| $N$ | $(\mu y : N \to \mathsf U_0.\ y\ \mathsf{zero} \mid \Pi n : N.\ y\ n \to y\ (\mathsf{succ}\ n))$ |
| $\mathsf{Form}$ | $(\mu y : \mathsf{Form} \to \mathsf U_0.\ \Pi n : N.\ y\ (\mathsf{atom}\ n) \mid \Pi a : \mathsf{Form}.\ \Pi b : \mathsf{Form}.\ y\ a \to y\ b \to y\ (\mathsf{imp}\ a\ b))$ |
| $\mathsf{Tree}$ | $(\mu y : \mathsf{Tree} \to \mathsf U_0.\ y\ \mathsf{leaf} \mid \Pi h : N \to \mathsf{Tree}.\ (\Pi n : N.\ y\ (h\ n)) \to y\ (\mathsf{node}\ h))$ |

For the formulas, let $\mathsf w_0$ and $\mathsf w_1$ be the two constructors of $W.$ Then
$\mathsf w_0\ 0$ is a way to reach $\mathsf{atom}\ 0,$ and $\mathsf w_0\ 1$ is a way to reach
$\mathsf{atom}\ 1.$ So
$\mathsf w_1\ (\mathsf{atom}\ 0)\ (\mathsf{atom}\ 1)\ (\mathsf w_0\ 0)\ (\mathsf w_0\ 1)$ is a way
to reach $\mathsf{imp}\ (\mathsf{atom}\ 0)\ (\mathsf{atom}\ 1).$

**Definition (inductive).** Let a list for $M$ be given. $M$ is ***inductive with respect to*** the
list if the following statements can be proved in $\Gamma$:

1. *Every element is reached.* For every element $t$ of $M,$ $W\ t$ has an element. That is the type
   $\Pi t : M.\ W\ t.$
2. *Different constructors have different values.* For any two entries $c$ and $c'$ at different
   places of the list, no value of $c$ is equal to a value of $c'.$ If $c$ has no arguments, its
   only value is $c$ itself.
3. *The constructors are injective.* For each entry $c$ that has arguments: if two values of $c$ are
   equal, then its arguments are equal. Several arguments are compared as one tuple.

$M$ is an ***inductive type*** if there is a list with respect to which $M$ is inductive.

The first statement is the first requirement of §1.2. The other two together are the second
requirement. §7.1 writes all three as expressions.

**Why the definition is finitary.** It speaks only about expressions and derivations:

- The list is finite, and its entries are expressions. So there are finitely many statements to be
  proved, and each of them is an expression that can be calculated from the list.
- That $M$ is inductive means that there are certain expressions, the proofs, and derivations of the
  judgments that say so. Whoever claims that $M$ is inductive has to give them.
- "For every element $t$ of $M$" is the part $\Pi t : M$ of an expression. It is not a condition
  that would have to be checked for each single element.

**Why the definition is not circular.** It uses $\mu$ to define $W.$ But what an expression with
$\mu$ is, and which judgments can be derived about it, is said in §2 to §6 by signs and rules alone.
Nothing there uses the words "inductive with respect to".

**Constructions.** If no recursive argument is a function, the first statement can also be expressed
by lists. The lists meant here are those of $\mathbf T,$ whose entries are elements of one type
(§3.2). A ***construction*** is a list $Q$ of elements of $M$ that has one of these two forms:

1. $Q$ is empty.
2. $Q$ consists of an element $t$ and a construction $Q',$ and $t$ is the value of a constructor
   with respect to the given list, for arguments of which all recursive ones are entries of $Q'.$

$W\ t$ has an element if and only if there is a construction that begins with $t.$ This is proved in
§7.5. The word is that of the trial (Definition 1.17). There, the entries stand in the opposite
order.

**Example (constructions).** In both rows, each entry is the value of a constructor, and the
recursive arguments stand after it:

| Type | Construction |
|---|---|
| $N$ | 2, 1, 0 |
| $\mathsf{Form}$ | $\mathsf{imp}\ (\mathsf{atom}\ 0)\ (\mathsf{atom}\ 1),$ $\mathsf{atom}\ 0,$ $\mathsf{atom}\ 1$ |

**Why the definition does not use constructions.** They are not enough for the trees. Let $h$ be a
function from $N$ to $\mathsf{Tree}$ whose values are all different from each other. Before
$\mathsf{node}\ h$ is reached, all of these values have to be reached. But a list has only finitely
many entries. A way to reach $\mathsf{node}\ h$ contains a function instead, whose value for each
$n$ is a way to reach $h\ n.$

**Example (which statements hold).** The numbers in the head of the table are those of the
definition. The function $\mathsf{const}$ on the truth values has the value $\mathsf{no}$ for both
arguments. All functions in the table except $\mathsf{atom}$ have only recursive arguments:

| Type | List | 1 | 2 | 3 | Inductive? |
|---|---|---|---|---|---|
| $N$ | $\mathsf{zero},$ $\mathsf{succ}$ | yes | yes | yes | yes |
| $\mathsf{Form}$ | $\mathsf{atom},$ $\mathsf{imp}$ | yes | yes | yes | yes |
| $\mathsf{Tree}$ | $\mathsf{leaf},$ $\mathsf{node}$ | yes | yes | yes | yes |
| $N$ | 0, 1, the function that adds 2 | yes | yes | yes | yes |
| $N$ | 0, the function that adds 2 | no: 1 is not reached | yes | yes | no |
| $N$ | 0, 1, $\mathsf{succ}$ | yes | no: 1 is also $\mathsf{succ}\ 0$ | yes | no |
| the type with one element | $\mathsf{star},$ $\mathsf{id}$ | yes | no: $\mathsf{star}$ is also $\mathsf{id}\ \mathsf{star}$ | yes | no |
| the truth values | $\mathsf{yes},$ $\mathsf{const}$ | yes | yes | no: $\mathsf{const}\ \mathsf{yes}$ is $\mathsf{const}\ \mathsf{no}$ | no |

The first three rows are cases of the theorem in §7.2. The fourth row is proved as follows.

*Proof that* $N$ *is inductive with respect to 0, 1 and the function that adds 2.*

1. For every $n,$ both $n$ and $\mathsf{succ}\ n$ are reached:
   1. *Zero.* 0 and 1 are reached [each is an entry of the list].
   2. *Successor.* Suppose that $n$ and $\mathsf{succ}\ n$ are reached (the induction hypothesis).
   3. $n + 2$ is reached [value of the third entry for $n,$ from the supposition 1.2].
   4. $\mathsf{succ}\ n$ and $\mathsf{succ}\ (\mathsf{succ}\ n)$ are reached [from the supposition 1.2 and 1.3].
   5. For every $n,$ both $n$ and $\mathsf{succ}\ n$ are reached [induction, which ends the supposition 1.2, from 1.1 and 1.4].
2. Every number is reached [from 1.5].
3. $\mathsf{zero}$ is not equal to 1, and not equal to any $n + 2$ [zero is not a successor (§1.4)].
4. 1 is not equal to any $n + 2$ [otherwise, $\mathsf{zero}$ would be equal to $\mathsf{succ}\ n,$ because different numbers have different successors (§1.4)].
5. If $m + 2$ is equal to $n + 2,$ then $m$ is equal to $n$ [different numbers have different successors (§1.4), twice].
6. The three statements of the definition can be proved [from 2, 3, 4 and 5]. ∎

So a type can be inductive with respect to several lists. The function that adds 2 is a constructor
of $N$ with respect to the list 0, 1 and this function. It is not one of the constructors
$\mathsf{zero}$ and $\mathsf{succ}$ of $N.$

**Remark (reached is more than being a value).** One might replace the first statement by a simpler
one: every element is a value of a constructor. This would not be enough. Take the type whose
elements are the even numbers from 0 on, and all odd integers, also the negative ones. Take the list
of 0 and the function that adds 2. Every element is a value: 0 is an entry, and any other element
$t$ is the value for $t - 2.$ But 1 is not reached, because $-1$ would have to be reached before it,
and $-3$ before $-1,$ and so on without an end.

### 1.6 What follows

**Theorems.** §7 proves these statements about the definition:

- Every $\mu$-type is inductive with respect to its constructors (§7.2). So the rules for $\mu$
  introduce inductive types, as they are meant to.
- If $M$ is inductive with respect to a list, then each recursive definition with this list is
  satisfied by exactly one function (§7.3). If a recursive argument is a function, a supposition is
  needed, which is stated there. A converse also holds (§7.4).
- If two types are inductive with respect to lists with the same constructor types, then the two
  types are the same, except for the names of their elements (§7.6).

**Consequences of the notation.**

- *A new type needs no new rule.* The general rules of §6 hold for all expressions with $\mu.$ To
  define a type, we write down such an expression, and usually give it a name (trial §2.5). So after
  chapter 9, where the general rules are introduced, the rules of $\mathbf T$ do not change any
  more.
- *No list of definitions is needed.* In Lean, the type of $\mathsf{succ}$ is found in a list of the
  definitions that have been made. Here, $\mathsf{succ}$ is only a name for $(\mathsf c_1\ N),$ and
  this expression contains the whole definition of $N.$
- *The constructors belong to the expression.* The expression $M$ determines its constructors. It
  contains only their types. It cannot say, for example, that a constructor adds 2.
- *Parameters need no rules of their own.* A *parameter* is something on which a definition depends,
  such as the type $A$ in "lists of elements of $A$". The type of these lists is
  $(\mu x : \mathsf U_0.\ x \mid A \to x \to x),$ where $A$ is a free variable. The function
  $\lambda A : \mathsf U_0.\ (\mu x : \mathsf U_0.\ x \mid A \to x \to x)$ takes each type $A$ in
  $\mathsf U_0$ to the type of the lists of its elements.
- *Names do not belong to the type.* Two expressions that differ only in the names of bound
  variables stand for the same type. For example, a type of truth values and a type of two
  directions are both $(\mu x : \mathsf U_0.\ x \mid x).$ In Lean, two definitions always give two
  types.

**Not every list of constructor types is possible.** For some lists, a type whose constructors have
the types in the list would lead to a contradiction. §3 says which lists are allowed.

## 2. New expressions

### 2.1 Signs and forms

There is one new sign without a number, $\mu.$ And there are two new families of signs: a sign
$\mathsf c_j$ for each number $j,$ and a sign $\mathsf r_k$ for each number $k.$ The table in
Definition 2.1, which gives the forms of expressions, gets three more rows:

| Form | Name | Stands for |
|---|---|---|
| $\mathsf c_j$ | constructor sign | nothing by itself. $(\mathsf c_j\ M)$ stands for constructor number $j$ of the inductive type $M.$ |
| $\mathsf r_k$ | recursor sign | nothing by itself. $(\mathsf r_k\ M)$ stands for the recursor of $M$ for values in types of $\mathsf U_k.$ |
| $(\mu x : A.\ B)$ | inductive type | the type, or the family of types, whose constructors have the types that are listed in $B$ |

- In $(\mu x : A.\ B),$ $A$ says what is defined. If $A$ is $\mathsf U_0,$ it is a single type in
  $\mathsf U_0.$ If $A$ is $N \to \mathsf U_0,$ it is a family that has one type for each number.
- $(\mathsf c_j\ M)$ and $(\mathsf r_k\ M)$ have the form $(a\ b)$ of an application. So they need
  no row of their own.

### 2.2 The list of constructor types

**The problem.** $B$ has to list any number of types, but it is only one expression.

**The solution.** The types are joined by arrows, and $\mathsf U_0$ marks the end of the list. The
sign $\mid$ belongs only to an abbreviation:

| Number of constructors | We write | It stands for |
|---|---|---|
| two, with the types $C$ and $D$ | $(\mu x : A.\ C \mid D)$ | $(\mu x : A.\ C \to (D \to \mathsf U_0))$ |
| one, with the type $C$ | $(\mu x : A.\ C),$ and we say that $C$ is the only constructor type | $(\mu x : A.\ C \to \mathsf U_0)$ |
| none | $(\mu x : A.\ \mathsf U_0)$ | $(\mu x : A.\ \mathsf U_0)$ |

Three or more types are written and joined in the same way.

- *Meaning of the arrows.* The arrows that join the types do not stand for functions. They only
  separate one constructor type from the next.
- *Strength.* The sign $\mid$ separates more strongly than $\to.$ So $x \mid x \to x$ lists the two
  types $x$ and $x \to x.$
- *One constructor.* Without the words "the only constructor type", $(\mu x : A.\ C)$ could also be
  read as the full expression whose list is $C.$ So the text always adds these words.

**Example.** $(\mu x : \mathsf U_0.\ x \mid x \to x)$ stands for
$(\mu x : \mathsf U_0.\ x \to ((x \to x) \to \mathsf U_0)).$ The arrow in the middle of $x \to x$
belongs to the type of the successor function. The other two only separate.

**Reading the list.** An arrow is an abbreviation for $\Pi$ (trial §2.5). So the full form of a list
with at least one entry is $(\Pi y : C.\ D),$ where $C$ is the first constructor type, and $D$ is
the list of the others. Two functions read the list. $\mathrm{number}(B)$ is the number of its
entries, and $\mathrm{con}(B, j)$ is entry number $j,$ where the first entry has the number 0. They
are defined by recursion on expressions (Lemma 2.3):

| $B$ | $\mathrm{number}(B)$ | $\mathrm{con}(B, 0)$ | $\mathrm{con}(B, j + 1)$ |
|---|---|---|---|
| $(\Pi y : C.\ D)$ | $\mathrm{number}(D) + 1$ | $C$ | $\mathrm{con}(D, j)$ |
| any other form | 0 | $\mathsf U_0$ | $\mathsf U_0$ |

If $j$ is not smaller than $\mathrm{number}(B),$ there is no entry with this number. The value
$\mathsf U_0$ has no meaning then, and is never used.

## 3. Which definitions are allowed

If $x$ is a variable, and $A$ and $B$ are expressions, then $(\mu x : A.\ B)$ is an expression. But
not every such expression stands for a type. This section gives the conditions (§3.1), examples of
what they allow (§3.2), and examples of what they exclude, with the reasons (§3.3).

### 3.1 The conditions

Let $(\mu x : A.\ B)$ be the expression for which the conditions are stated. There are two
conditions: $\mathrm{Kind}(A, i)$ must be true for some number $i,$ and $\mathrm{List}(B, x)$ must
be true. This section defines these two statements, and three others that are used to define
$\mathrm{List}(B, x).$

In the definitions, $i$ stands for any number, $x$ for any variable, and the other letters for any
expressions. All five statements are defined by recursion on expressions, as $\mathrm{Free}(x, e)$
is in Definition 2.4. If a table has no row for some form of expressions, the statement is false for
this form.

**What is defined.** $\mathrm{Kind}(A, i)$ says that $A$ is $\mathsf U_i,$ or the type of a family
of types in $\mathsf U_i$:

| $A$ | $\mathrm{Kind}(A, i)$ |
|---|---|
| $\mathsf U_j$ | $j = i$ |
| $(\Pi y : D.\ E)$ | $\mathrm{Kind}(E, i)$ |

For example, $\mathrm{Kind}(N \to \mathsf U_0, 0)$ is true.

**The new type itself.** $\mathrm{Goal}(C, x)$ says that $C$ is $x,$ or is $x$ applied to one or
more expressions in which $x$ is not free:

| $C$ | $\mathrm{Goal}(C, x)$ |
|---|---|
| a variable $y$ | $y = x$ |
| $(a\ b)$ | $\mathrm{Goal}(a, x) \curlywedge \sim\negthinspace \mathrm{Free}(x, b)$ |

For example, $\mathrm{Goal}(x\ \mathsf{zero}, x)$ is true. If $x$ stands for the family of the lists
of $n$ elements, then $x\ \mathsf{zero}$ stands for the type of the lists without elements.

**Types of recursive arguments.** A constructor may take elements of the new type as arguments, as
$\mathsf{succ}$ does, and also functions whose values are elements of the new type.
$\mathrm{Rec}(D, x)$ says that $D$ is the type of such an argument:

| $D$ | $\mathrm{Rec}(D, x)$ |
|---|---|
| $(\Pi y : E.\ F)$ | $\sim\negthinspace \mathrm{Free}(x, E) \curlywedge y \ne x \curlywedge \mathrm{Rec}(F, x)$ |
| any other form | $\mathrm{Goal}(D, x)$ |

For example, $\mathrm{Rec}(x, x)$ and $\mathrm{Rec}(N \to x, x)$ are true, and
$\mathrm{Rec}(x \to N, x)$ is false.

**Constructor types.** $\mathrm{Con}(C, x)$ says that $C$ may be the type of a constructor:

| $C$ | $\mathrm{Con}(C, x)$ |
|---|---|
| $(\Pi y : D.\ E)$ | $y \ne x \curlywedge \mathrm{Con}(E, x) \curlywedge (\sim\negthinspace \mathrm{Free}(x, D) \curlyvee \mathrm{Rec}(D, x) \curlywedge \sim\negthinspace \mathrm{Free}(y, E))$ |
| any other form | $\mathrm{Goal}(C, x)$ |

In the first row, $D$ is the type of the first argument of the constructor, and $E$ describes the
rest. The row says exactly what the two kinds of arguments of §1.1 are:

- *Ordinary arguments.* $x$ is not free in $D.$ So the type of the argument does not mention the new
  type.
- *Recursive arguments.* $\mathrm{Rec}(D, x)$ holds. Then $y$ must not be free in $E$: the types of
  the later arguments, and the type of the value, do not depend on a recursive argument.

The second row says that the value of a constructor is an element of the new type.

**Lists of constructor types.** $\mathrm{List}(B, x)$ says that each entry of the list $B$ may be
the type of a constructor, and that the list ends with $\mathsf U_0$:

| $B$ | $\mathrm{List}(B, x)$ |
|---|---|
| $\mathsf U_i$ | $i = 0$ |
| $(\Pi y : C.\ D)$ | $\mathrm{Con}(C, x) \curlywedge \sim\negthinspace \mathrm{Free}(y, D) \curlywedge \mathrm{List}(D, x)$ |

Unlike in the tables for $\mathrm{Rec}$ and $\mathrm{Con},$ $y \ne x$ is not required here. The
reason is that the arrows of §2.2 choose the variable $y$ themselves (trial §2.5), and may choose
$x$ if $x$ is not free in $D.$ This does no harm, because each entry of $D$ must contain $x$ free.
So if $y$ is $x,$ then $D$ has no entries.

**Deciding the conditions.** All five statements are decidable, by Lemmas 1.4 and 1.5. So a computer
can check them, and so can a reader who compares signs.

### 3.2 Examples

In the table, $A$ is a type in $\mathsf U_0,$ $a$ is an element of $A,$ and $F$ is a function from
$A$ to $\mathsf U_0.$ $\mathsf{zero}$ and $\mathsf{succ}$ are the constructors of $N.$

| Type or family | Definition | Constructors |
|---|---|---|
| the empty type | $(\mu x : \mathsf U_0.\ \mathsf U_0)$ | none |
| the type of the two truth values | $(\mu x : \mathsf U_0.\ x \mid x)$ | the two truth values |
| the type of the lists of elements of $A$ | $(\mu x : \mathsf U_0.\ x \mid A \to x \to x)$ | the empty list; the function that adds an element to a list |
| the family of the lists of $n$ elements of $A,$ for each number $n$ | $(\mu x : N \to \mathsf U_0.\ x\ \mathsf{zero} \mid \Pi n : N.\ A \to x\ n \to x\ (\mathsf{succ}\ n))$ | the empty list, which has $\mathsf{zero}$ elements; the function that adds an element to a list of $n$ elements, and gives a list of $\mathsf{succ}\ n$ elements |
| the family of the propositions that $a$ is equal to $b,$ for each $b$ in $A$ | $(\mu x : A \to \mathsf U_0.\ x\ a),$ where $x\ a$ is the only constructor type | the proof that $a$ is equal to $a$ |
| the type of the pairs of an element $a$ of $A$ and an element of $F\ a$ | $(\mu x : \mathsf U_0.\ \Pi a : A.\ F\ a \to x),$ where $\Pi a : A.\ F\ a \to x$ is the only constructor type | the function that forms a pair |
| $\mathsf{Tree}$ (§1.1), the type of the trees with infinitely many branches | $(\mu x : \mathsf U_0.\ x \mid (N \to x) \to x)$ | the tree without branches; the function that forms a tree from its branches |

- *Families and indices.* For the lists of $n$ elements, $x$ stands for the whole family, and $x\ n$
  for the type of the lists of $n$ elements. The argument $n$ of $x$ is called an ***index***. The
  index can be a different one in the type of each constructor: it is $\mathsf{zero}$ for the empty
  list, and $\mathsf{succ}\ n$ for a list to which an element was added. For the family of
  equalities, the index is $b.$
- *Parameters.* In the definition of the lists of $n$ elements, $A$ is a parameter (§1.6). It is the
  same in the whole definition. For the family of equalities, $A$ and $a$ are parameters.
- *Functions as recursive arguments.* For the trees, the branches are given by one function from $N$
  to the type of the trees. This function is a recursive argument, with the type $N \to x.$

**Formulas and derivations of a logic** can be defined in the same way. In
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md) §2.3, the
derivations of a small logic are a family with two indices, the context and the formula. Each rule
of the logic is a constructor.

### 3.3 What is not allowed, and why

In the table, $E$ is a type in $\mathsf U_0,$ and $F$ is a function from $\mathsf U_0$ to
$\mathsf U_0.$

| Name of the example | Expression | Why it is not allowed |
|---|---|---|
| Function on the new type | $(\mu x : \mathsf U_0.\ x \mid (x \to E) \to x)$ | An argument of the second constructor is a function *on* the new type. $\mathrm{Rec}(x \to E, x)$ is false. |
| Function on functions on the new type | $(\mu x : \mathsf U_0.\ x \mid ((x \to E) \to E) \to x)$ | The new type occurs in the type of an argument of a function. $\mathrm{Rec}((x \to E) \to E, x)$ is false. |
| New type as an argument | $(\mu x : \mathsf U_0.\ x \mid F\ x \to x)$ | $x$ is an argument of $F.$ $\mathrm{Rec}(F\ x, x)$ is false. |
| Universe too low | $(\mu x : \mathsf U_0.\ x \mid \Pi z : \mathsf U_0.\ z \to x)$ | The conditions of §3.1 are fulfilled. But the second constructor type belongs to $\mathsf U_1,$ and the rule *Inductive type* in §6 requires that it belongs to $\mathsf U_0.$ |

**Function on the new type.** If this were allowed, every type in $\mathsf U_0$ would have an
element, even the empty type. To see this, let $E$ be any type in $\mathsf U_0,$ and let $D$ be the
type whose only constructor type is $(x \to E) \to x.$ Its constructor $c$ is a function from
$D \to E$ to $D.$ With a recursor for $D,$ a function $\mathsf{out}$ from $D$ to $D \to E$ could be
defined for which $\mathsf{out}\ (c\ f) \equiv f.$ Then:

1. Let $w$ be $\lambda d : D.\ \mathsf{out}\ d\ d.$ This is a function from $D$ to $E.$
2. $c\ w$ is an element of $D.$
3. $w\ (c\ w)$ is an element of $E.$

**New type as an argument.** Here, it depends on $F$ whether the definition does harm:

- If $F\ x$ is the type of the lists of elements of $x,$ it is harmless. Lean allows it.
- If $F\ x$ is $x \to E,$ it is the first example in another form, and so it is harmful. Lean
  refuses it.

The proposed form excludes all these definitions, also the harmless ones. The conditions are then
simpler, and one description of the recursor is enough.

**Function on functions on the new type.** This is excluded for the same reason of simplicity. Such
definitions lead to a contradiction in some theories, but, as far as I know, not in all [3]. Lean
refuses them.

**Universe too low.** An element of this type could contain any type of $\mathsf U_0,$ together with
an element of it. But the new type would itself belong to $\mathsf U_0.$ This leads to Girard's
paradox, which trial §3.2.2 mentions [4]. The definition is allowed if the new type belongs to
$\mathsf U_1$: $(\mu x : \mathsf U_1.\ x \mid \Pi z : \mathsf U_0.\ z \to x).$

**Two types that need each other.** An example is a type of terms and a type of lists of terms,
where a term can contain a list of terms. They cannot be defined by two definitions, because each
would have to come before the other. But they can be defined as one family, whose index is a truth
value: the type for one truth value is that of the terms, and the type for the other is that of the
lists of terms. Chapter 18 needs this for function symbols with several arguments.

## 4. The type of the recursor

For the numbers, §1.4 gives the type of the recursor:

$$\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$$

It has these parts, from left to right:

| Part | For $N$ | Defined in |
|---|---|---|
| the type of $p$ | $N \to \mathsf U_k$ | §4.3, by the function $\mathrm{motive}$ |
| for each constructor, the type of what must be given for it. We call it the ***case*** of the constructor. | $p\ \mathsf{zero},$ and $\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)$ | §4.2, by the function $\mathrm{case}$ |
| the type of the function that is obtained | $\Pi n : N.\ p\ n$ | §4.3, by the function $\mathrm{final}$ |

This section defines functions that calculate these parts from any expression $M$ of the form
$(\mu x : A.\ B).$

### 4.1 Letters and new names

**Letters.** In §4 and §5, the letters are used as follows:

| Letter | Stands for |
|---|---|
| $M$ | the expression $(\mu x : A.\ B).$ So $x,$ $A$ and $B$ are the parts of $M.$ |
| $p$ | the expression that gives the types of the values, as $p$ does in §1.4 |
| $k$ | the number of the universe to which these types belong |
| $j$ | the number of a constructor |
| $C$ | the type of a constructor, as it is listed in $B$ |
| $D$ | the type of an argument of a constructor, as it is listed in $B;$ in the first table of §4.3, the type of an index |
| $e$ | an expression. At each step of a calculation, it is applied to one more variable. |
| $w$ | in §4, a list of the types of induction hypotheses; in §5, a list of arguments of a constructor |

"As it is listed in $B$" means that the type contains $x$ where the new type is meant.

**New names.** The functions replace bound variables by new ones, so that no variable is confused
with another. An equation for the form $(\Pi y : D.\ E)$ uses these two abbreviations:

- $z$ is the new variable (Definition 2.3) for the following string: all arguments of the function
  that is being defined, written one after the other. For $\mathrm{hyp}(D, x, p, e),$ these are $D,$
  $x,$ $p$ and $e.$ A list of expressions stands for its entries. Arguments that are numbers are
  left out.
- $E'$ is $E\langle z/y \rangle.$

By Lemma 2.5, $E'$ is an expression and has the same length as $E.$ So $E'$ is shorter than
$(\Pi y : D.\ E),$ and Lemma 2.3 allows the function to be applied to $E'$ in its own definition.

**Rows of the tables.** The first cell of a row gives a form of expressions, or a condition. If no
row applies, the value is $\mathsf U_0.$ This never happens if $\mathrm{Kind}(A, i)$ and
$\mathrm{List}(B, x)$ hold.

### 4.2 The case of one constructor

**Induction hypotheses.** Let $e$ be a recursive argument whose type is listed as $D.$ Then
$\mathrm{hyp}(D, x, p, e)$ is the type of the induction hypothesis for $e$:

| Form of $D,$ or condition | $\mathrm{hyp}(D, x, p, e)$ |
|---|---|
| $\mathrm{Goal}(D, x)$ | $(D[p/x]\ e)$ |
| $(\Pi y : D_1.\ E)$ | $(\Pi z : D_1.\ \mathrm{hyp}(E', x, p, (e\ z)))$ |

**Example (three types of recursive arguments).**

- If $D$ is $x,$ the hypothesis has the type $p\ e.$
- If $D$ is $x\ n,$ it has the type $p\ n\ e.$
- If $D$ is $N \to x,$ then $e$ is a function. The hypothesis has the type $\Pi z : N.\ p\ (e\ z).$
  So it is a function whose value for each $z$ in $N$ is an element of $p\ (e\ z).$

**Several hypotheses.** $\mathrm{arrows}(w, E)$ puts the entries of the list $w$ before $E,$ each
followed by an arrow. It is defined by recursion on $w$:

$$\mathrm{arrows}(\varepsilon, E) = E \qquad\qquad \mathrm{arrows}(D :: w, E) = (D \to \mathrm{arrows}(w, E))$$

For example, $\mathrm{arrows}(D_1 :: (D_2 :: \varepsilon), E)$ is $D_1 \to (D_2 \to E).$

**The case.** The case of the constructor number $j$ is
$\mathrm{case}(C, x, M, p, (\mathsf c_j\ M), \varepsilon),$ where $C$ is $\mathrm{con}(B, j).$ The
function $\mathrm{case}$ goes through the arguments of the constructor. Its argument $e$ is the
constructor, applied to the arguments so far. Its argument $w$ is the list of the types of the
hypotheses for the recursive arguments so far:

| Form of $C,$ or condition | $\mathrm{case}(C, x, M, p, e, w)$ |
|---|---|
| $\mathrm{Goal}(C, x)$ | $\mathrm{arrows}(w, (C[p/x]\ e))$ |
| $(\Pi y : D.\ E),$ where $x$ is not free in $D$ | $(\Pi z : D.\ \mathrm{case}(E', x, M, p, (e\ z), w))$ |
| $(\Pi y : D.\ E),$ where $x$ is free in $D$ | $(\Pi z : D[M/x].\ \mathrm{case}(E', x, M, p, (e\ z), w\ (\mathrm{hyp}(D, x, p, z) :: \varepsilon)))$ |

So the case first has all arguments of the constructor, and then one hypothesis for each recursive
argument. Lean uses the same order.

**Example.** For the constructor $\mathsf{succ}$ of $N,$ $C$ is $x \to x.$ We begin with
$e = \mathsf{succ}$ and $w = \varepsilon.$ To make the example easier to read, the new variable is
called $n$:

| Step | Equation | Reason |
|---|---|---|
| 1 | $\mathrm{case}(x \to x, x, N, p, \mathsf{succ}, \varepsilon) = (\Pi n : N.\ \mathrm{case}(x, x, N, p, \mathsf{succ}\ n, \mathrm{hyp}(x, x, p, n) :: \varepsilon))$ | third row of $\mathrm{case},$ because $x$ is free in $x$ |
| 2 | $\mathrm{hyp}(x, x, p, n) = p\ n$ | first row of $\mathrm{hyp}$ |
| 3 | $\mathrm{case}(x, x, N, p, \mathsf{succ}\ n, p\ n :: \varepsilon) = (p\ n \to p\ (\mathsf{succ}\ n))$ | first row of $\mathrm{case}$ |
| 4 | $\mathrm{case}(x \to x, x, N, p, \mathsf{succ}, \varepsilon) = (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n))$ | from 1, 2 and 3 |

### 4.3 The whole type

**The type of** $p$ **and the type of the result.** Both are calculated from $A.$ At the beginning,
$e$ is $M.$ If $M$ is a family, $e$ is then applied to one variable for each index:

| Form of $A$ | $\mathrm{motive}(A, e, k)$ | $\mathrm{final}(A, e, p)$ |
|---|---|---|
| $\mathsf U_i$ | $(e \to \mathsf U_k)$ | $(\Pi z : e.\ (p\ z)),$ where $z$ is the new variable for the string $e\ p$ |
| $(\Pi y : D.\ E)$ | $(\Pi z : D.\ \mathrm{motive}(E', (e\ z), k))$ | $(\Pi z : D.\ \mathrm{final}(E', (e\ z), (p\ z)))$ |

**All cases.** $\mathrm{cases}(B, j, x, M, p, F)$ puts the cases of all constructors before an
expression $F.$ The number $j$ is the number of the constructor whose type is the first entry of
$B$:

| Form of $B$ | $\mathrm{cases}(B, j, x, M, p, F)$ |
|---|---|
| $\mathsf U_0$ | $F$ |
| $(\Pi y : C.\ D)$ | $(\mathrm{case}(C, x, M, p, (\mathsf c_j\ M), \varepsilon) \to \mathrm{cases}(D, j + 1, x, M, p, F))$ |

**Definition (type of the recursor).** Let $M$ be $(\mu x : A.\ B),$ and let $z$ be the new variable
for $M.$ Then:

$$\mathrm{rectype}(M, k) = (\Pi z : \mathrm{motive}(A, M, k).\ \mathrm{cases}(B, 0, x, M, z, \mathrm{final}(A, M, z)))$$

**Example (types of recursors).** The table shows the type of the recursor for four definitions of
§1.3 and §3.2. The bound variables have been renamed, so that the types are easier to read. The
names stand for the following:

- $L$ is the family of the lists of $n$ elements of $A,$ with the constructors $\mathsf{nil}$ and
  $\mathsf{cons}.$
- $\mathsf{Form}$ and $\mathsf{Tree}$ are the types of §1.1.

| $M$ | $\mathrm{rectype}(M, k)$ |
|---|---|
| $N$ | $\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$ |
| $L$ | $\Pi p : (\Pi n : N.\ L\ n \to \mathsf U_k).\ p\ \mathsf{zero}\ \mathsf{nil} \to (\Pi n : N.\ \Pi a : A.\ \Pi v : L\ n.\ p\ n\ v \to p\ (\mathsf{succ}\ n)\ (\mathsf{cons}\ n\ a\ v)) \to \Pi n : N.\ \Pi v : L\ n.\ p\ n\ v$ |
| $\mathsf{Form}$ | $\Pi p : \mathsf{Form} \to \mathsf U_k.\ (\Pi n : N.\ p\ (\mathsf{atom}\ n)) \to (\Pi a : \mathsf{Form}.\ \Pi b : \mathsf{Form}.\ p\ a \to p\ b \to p\ (\mathsf{imp}\ a\ b)) \to \Pi a : \mathsf{Form}.\ p\ a$ |
| $\mathsf{Tree}$ | $\Pi p : \mathsf{Tree} \to \mathsf U_k.\ p\ \mathsf{leaf} \to (\Pi h : N \to \mathsf{Tree}.\ (\Pi n : N.\ p\ (h\ n)) \to p\ (\mathsf{node}\ h)) \to \Pi t : \mathsf{Tree}.\ p\ t$ |

## 5. The equations of the recursor

For the numbers, §1.4 gives two equations, where $R$ is $\mathsf r_k\ N\ p\ b\ g$:

$$R\ \mathsf{zero} \equiv b \qquad\qquad R\ (\mathsf{succ}\ n) \equiv g\ n\ (R\ n)$$

In general, there is one equation for each constructor. Its left side is $R,$ applied to an element
that is built with this constructor. Its right side is what was given for the constructor, applied
to two groups of arguments:

1. the arguments of the constructor;
2. for each recursive argument $e$ of the constructor, a ***recursive call***. If $e$ is an element
   of the inductive type, the recursive call is the value of $R$ for $e.$ If $e$ is a function, the
   recursive call is the function $R \circ e$ (§1.2). In the second equation for $N,$ the recursive
   call is $R\ n.$

This section first defines the functions that calculate these parts (§5.1), and then the general
equation (§5.2). In §5.1, $R$ stands for any expression. In §5.2, it is the function that is defined
by recursion.

### 5.1 The parts of an equation

**Applying to a list.** $\mathrm{app}(e, w)$ is $e,$ applied to the entries of $w$ one after the
other:

$$\mathrm{app}(e, \varepsilon) = e \qquad\qquad \mathrm{app}(e, a :: w) = \mathrm{app}((e\ a), w)$$

**Giving one argument.** Let $C$ be the type of a constructor. $\mathrm{dom}(C)$ is the type of its
first argument. $\mathrm{inst}(C, a)$ is the type that remains when $a$ is given as the first
argument:

| Form of $C$ | $\mathrm{dom}(C)$ | $\mathrm{inst}(C, a)$ |
|---|---|---|
| $(\Pi y : D.\ E)$ | $D$ | $E[a/y]$ |
| any other form | $\mathsf U_0$ | $\mathsf U_0$ |

**Giving all arguments.** $\mathrm{result}(C, w)$ is the type that remains when all entries of $w$
are given as arguments:

$$\mathrm{result}(C, \varepsilon) = C \qquad\qquad \mathrm{result}(C, a :: w) = \mathrm{result}(\mathrm{inst}(C, a), w)$$

**One recursive call.** Let $e$ be a recursive argument whose type is listed as $D.$ Then
$\mathrm{call}(D, x, R, e)$ is the recursive call for $e.$ In the table, the first row is for an
element $e$ of the inductive type, and the second row for a function $e.$ The table is read as
described in §4.1:

| Form of $D,$ or condition | $\mathrm{call}(D, x, R, e)$ |
|---|---|
| $\mathrm{Goal}(D, x)$ | $(D[R/x]\ e)$ |
| $(\Pi y : D_1.\ E)$ | $(\lambda z : D_1.\ \mathrm{call}(E', x, R, (e\ z)))$ |

**All recursive calls.** $\mathrm{calls}(C, x, R, w)$ is the list of the recursive calls for all
recursive arguments in $w.$ It is defined by recursion on $w$:

| Form of the last argument | Condition | Value of $\mathrm{calls}$ |
|---|---|---|
| $\varepsilon$ | none | $\varepsilon$ |
| $a :: w$ | $x$ is not free in $\mathrm{dom}(C)$ | $\mathrm{calls}(\mathrm{inst}(C, a), x, R, w)$ |
| $a :: w$ | $x$ is free in $\mathrm{dom}(C)$ | $\mathrm{call}(\mathrm{dom}(C), x, R, a) :: \mathrm{calls}(\mathrm{inst}(C, a), x, R, w)$ |

### 5.2 The general equation

**Definition (computes to).** The relation that one expression ***computes to*** another is defined
with the following letters. The first six stand for anything that the table allows:

| Letter | Stands for |
|---|---|
| $M$ | an expression of the form $(\mu x : A.\ B)$ |
| $k$ | a number |
| $p$ | an expression |
| $u$ | a list of $\mathrm{number}(B)$ expressions. Entry number $j$ is what is given for constructor number $j.$ |
| $j$ | a number that is smaller than $\mathrm{number}(B)$ |
| $w$ | a list of expressions, the arguments of constructor number $j$ |

The other four are determined by them:

| Letter | Stands for |
|---|---|
| $g$ | entry number $j$ of $u,$ where the first entry has the number 0. It is a function, or an element if the constructor has no arguments. |
| $C$ | $\mathrm{con}(B, j)$ |
| $G$ | $\mathrm{result}(C, w)$ |
| $R$ | $\mathrm{app}((\mathsf r_k\ M), p :: u)$ |

The first of these two expressions computes to the second:

$$(G[R/x]\ \mathrm{app}((\mathsf c_j\ M), w)) \qquad\qquad \mathrm{app}(\mathrm{app}(g, w), \mathrm{calls}(C, x, R, w))$$

if two conditions are fulfilled:

1. $\mathrm{Goal}(G, x)$ is true. It is false if $w$ has fewer or more entries than the constructor
   has arguments.
2. $x$ does not occur in $p,$ and not in any entry of $u$ or $w.$

**Remarks on this definition.**

- *The first expression.* $G$ is $x,$ applied to the indices of the element that is built. So
  $G[R/x]$ is $R,$ applied to these indices. If $M$ is a single type and not a family, there are no
  indices, and $G[R/x]$ is $R.$
- *The second expression.* $g$ is applied first to the arguments of the constructor, and then to the
  recursive calls. This is the order in which $\mathrm{case}$ lists their types (§4.2).
- *The second condition.* It can always be fulfilled by renaming $x$ in $M.$ Without it, a free
  variable $x$ in an entry of $w$ could be mistaken for the variable $x$ of $M,$ and $R$ would be
  substituted for it.

**Example (lists of** $n$ **elements).** Let $M$ be $L$ (§4.3), and let the constructor be
$\mathsf{cons},$ with the three arguments $n,$ $a$ and $v.$ Then:

| Part | Value |
|---|---|
| $C$ | $\Pi n : N.\ A \to x\ n \to x\ (\mathsf{succ}\ n)$ |
| $G$ | $x\ (\mathsf{succ}\ n)$ |
| the first expression | $R\ (\mathsf{succ}\ n)\ (\mathsf{cons}\ n\ a\ v)$ |
| the only recursive call. It is the one for $v,$ whose type is listed as $x\ n.$ | $R\ n\ v$ |
| the second expression | $g\ n\ a\ v\ (R\ n\ v)$ |

**Example (formulas).** Let $M$ be $\mathsf{Form},$ and let the constructor be $\mathsf{imp},$ with
the two arguments $a$ and $b.$ $C$ is $x \to x \to x,$ and $G$ is $x.$ There are two recursive
calls, $R\ a$ and $R\ b.$ So $R\ (\mathsf{imp}\ a\ b)$ computes to $g\ a\ b\ (R\ a)\ (R\ b).$

**Example (trees).** Let $M$ be $\mathsf{Tree},$ and let the element be $\mathsf{node}\ h.$ The
recursive argument $h$ is a function from $N$ to $\mathsf{Tree}.$ So the recursive call is
$R \circ h,$ written as $\lambda n : N.\ R\ (h\ n).$

## 6. The rules

There are eight new rules. In the table, $M$ is $(\mu x : A.\ B),$ and $M'$ is $(\mu x : A'.\ B').$
The column "Premises" also contains conditions that are not judgments, such as
$\mathrm{List}(B, x).$ They begin with "where".

| Rule | Premises | Conclusion |
|---|---|---|
| Inductive type | $\Gamma \vdash A : \mathsf U_l,$ and $\Gamma, x : A \vdash \mathrm{con}(B, j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where $\mathrm{Kind}(A, i)$ and $\mathrm{List}(B, x)$ | $\Gamma \vdash M : A$ |
| Constructor | $\Gamma \vdash M : A,$ where $j < \mathrm{number}(B)$ | $\Gamma \vdash (\mathsf c_j\ M) : \mathrm{con}(B, j)[M/x]$ |
| Recursor | $\Gamma \vdash M : A$ | $\Gamma \vdash (\mathsf r_k\ M) : \mathrm{rectype}(M, k)$ |
| Computation of recursors | $\Gamma \vdash e : D,$ where $e$ computes to $e'$ (§5.2) | $\Gamma \vdash e \equiv e' : D$ |
| Renaming in inductive types | $\Gamma \vdash M : D,$ where $z$ does not occur in $B$ | $\Gamma \vdash M \equiv (\mu z : A.\ B\langle z/x \rangle) : D$ |
| Equal inductive types | $\Gamma \vdash M : A$ and $\Gamma \vdash M' : A'$ and $\Gamma \vdash A \equiv A' : \mathsf U_l,$ and $\Gamma, x : A \vdash \mathrm{con}(B, j) \equiv \mathrm{con}(B', j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where $\mathrm{Kind}(A, i)$ and $\mathrm{number}(B) = \mathrm{number}(B')$ | $\Gamma \vdash M \equiv M' : A$ |
| Equal constructors | $\Gamma \vdash (\mathsf c_j\ M) : D$ and $\Gamma \vdash M \equiv M' : A$ | $\Gamma \vdash (\mathsf c_j\ M) \equiv (\mathsf c_j\ M') : D$ |
| Equal recursors | $\Gamma \vdash (\mathsf r_k\ M) : D$ and $\Gamma \vdash M \equiv M' : A$ | $\Gamma \vdash (\mathsf r_k\ M) \equiv (\mathsf r_k\ M') : D$ |

**Remarks on single rules.**

- *Inductive type.* Let $\mathsf U_i$ be the universe to which the new type, or each type of the new
  family, belongs. The rule requires that all constructor types belong to $\mathsf U_i$ too. This
  excludes the example "Universe too low" in §3.3. The types of the indices may belong to any
  universe.
- *Recursor.* $k$ can be any number, also one greater than $i.$ So the values of a function that is
  defined by recursion can themselves be types, as in the proof that $\mathsf{zero}$ is not a
  successor (§1.4).

**What the rules do not say.** The following statements are not rules, although one might expect
them:

- Every pair is the pair of its two parts.
- Two functions on $N$ that satisfy the same two equations of §1.4 are equal.
- Two functions with equal values are equal.

The first two can be proved in $\mathbf T,$ with the family of equalities (§3.2). For the third, see
§7.1.

**The number of rules.** The trial has 22 rules. With these eight, $\mathbf T$ has 30. No rules are
added after chapter 9.

**Example.** This is a derivation of the judgments that $N$ is a type in $\mathsf U_0,$ and that its
two constructors have the expected types. In it, $N$ is
$(\mu \mathsf v_0 : \mathsf U_0.\ \mathsf v_0 \mid \mathsf v_0 \to \mathsf v_0),$ and
$\mathsf v_0 \to \mathsf v_0$ stands for $\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0$:

1. $\cdot\ \mathsf{ctx}$ [Empty context].
2. $\vdash \mathsf U_0 : \mathsf U_1$ [Universe, from 1].
3. $\mathsf v_0 : \mathsf U_0\ \mathsf{ctx}$ [Declaration, from 2].
4. $\mathsf v_0 : \mathsf U_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 3].
5. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0\ \mathsf{ctx}$ [Declaration, from 4].
6. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_0 : \mathsf U_0$
   [Variable, from 5].
7. $\mathsf v_0 : \mathsf U_0 \vdash \mathsf v_0 \to \mathsf v_0 : \mathsf U_0$ [Function type, from
   4 and 6].
8. $\vdash N : \mathsf U_0$ [Inductive type, from 2, 4 and 7. Steps 4 and 7 are the premises for the
   two constructor types].
9. $\vdash (\mathsf c_0\ N) : N$ [Constructor, from 8].
10. $\vdash (\mathsf c_1\ N) : (\Pi \mathsf v_1 : N.\ N)$ [Constructor, from 8].

## 7. What can be proved about inductive types

This section states the definition of §1.5 exactly, and proves the theorems announced in §1.6. It
has seven parts:

- *The exact statements* (§7.1);
- *The types defined with* $\mu$ (§7.2);
- *Each recursive definition defines exactly one function* (§7.3);
- *The converse* (§7.4);
- *Constructions* (§7.5);
- *Uniqueness of the type* (§7.6);
- *Comparison with free algebras* (§7.7).

**The theorems are finitary.** Each theorem of §7.1 to §7.6 is a statement about $\mathbf T,$ and is
proved from the outside. It speaks about any given expressions. The proof says how the expressions
and derivations of the conclusion are constructed from those that are given. "Equal" refers to the
family of equalities (§3.2), and "can be proved" has the meaning of §1.4.

**Families.** The definition and the theorems are stated for single types, and not for families. For
a family, one would compare pairs that consist of the indices and an element. This is not carried
out here.

**What is presupposed about derivations.** Some steps below use a fact about all derivations, called
*inversion*: if it can be derived that $(\Pi y : D.\ E)$ belongs to a universe, then it can be
derived in which universes $D$ and $E$ belong. The trial leaves out statements about all derivations
(notes at its end). Inversion has to be proved in the book before it is used there.

### 7.1 The exact statements

**Letters.** In §7, the letters are used as follows:

| Letter | Stands for |
|---|---|
| $\Gamma$ | a context |
| $M$ | an expression with $\Gamma \vdash M : \mathsf U_i$ |
| $x$ | a variable that is not declared in $\Gamma$ |
| $B$ | a list of constructor types, written as one expression (§2.2) |
| $s$ | a list of $\mathrm{number}(B)$ expressions |
| $j$ and $l$ | numbers that are smaller than $\mathrm{number}(B)$ |
| $c_j$ | entry number $j$ of $s$ |
| $C_j$ | $\mathrm{con}(B, j)$ |

**Definition (list for a type, exact form).** $B$ and $s$ are a list for $M$ in $\Gamma$ if these
conditions are fulfilled:

1. $\mathrm{List}(B, x)$ is true.
2. $\Gamma, x : \mathsf U_i \vdash C_j : \mathsf U_i$ can be derived, for each
   $j < \mathrm{number}(B).$
3. $\Gamma \vdash c_j : C_j[M/x]$ can be derived, for each $j < \mathrm{number}(B).$

The first two conditions are those under which $(\mu x : \mathsf U_i.\ B)$ is a type. In the rest of
§7.1, $B$ and $s$ are a list for $M$ in $\Gamma.$

**The ways to reach an element.** The type of what must be given for a constructor is its case
(§4.2). The constructor types of $W$ have the same form, with $W$ in place of $p.$ So the function
$\mathrm{case}$ calculates them. $\mathrm{wayslist}(B, s, x, M, y)$ is the list of these constructor
types, where $y$ stands for $W$:

| Form of $B$ | Form of $s$ | $\mathrm{wayslist}(B, s, x, M, y)$ |
|---|---|---|
| $\mathsf U_0$ | any list | $\mathsf U_0$ |
| $(\Pi z : C.\ D)$ | $c :: s'$ | $(\mathrm{case}(C, x, M, y, c, \varepsilon) \to \mathrm{wayslist}(D, s', x, M, y))$ |

Let $y$ be the new variable for the string that consists of $M,$ $x,$ $B$ and the entries of $s.$
Then $W$ is this expression:

$$(\mu y : M \to \mathsf U_i.\ \mathrm{wayslist}(B, s, x, M, y))$$

**Example.** For the constructors of $N,$ the two values of $\mathrm{case}$ are $y\ \mathsf{zero}$
and $\Pi n : N.\ y\ n \to y\ (\mathsf{succ}\ n).$ The second is calculated in §4.2, with $p$ for
$y.$ So $W$ is the expression in the table of §1.5.

**Lemma (ways).** Let $B'$ be $\mathrm{wayslist}(B, s, x, M, y),$ with this $y.$

1. $\mathrm{Kind}(M \to \mathsf U_i, i) \curlywedge \mathrm{List}(B', y).$
2. $\Gamma \vdash W : M \to \mathsf U_i$ can be derived.

*Proof of part 1.* $y$ does not occur in $M,$ $B$ or $s,$ because it is a new variable (Lemma 2.4).
The functions $\mathrm{hyp}$ and $\mathrm{case}$ choose their variables new for all of their
arguments. $y$ is one of these arguments, and so is $x.$ So all variables that they choose are
different from $y$ and $x.$ Renaming a bound variable of $C$ or $D$ to such a variable does not
change whether $\mathrm{Con}(C, x)$ and $\mathrm{Rec}(D, x)$ are true.

1. *Hypotheses.* If $\mathrm{Rec}(D, x)$ is true, $y$ does not occur in $D,$ and $y$ is not free in $e,$ then $\mathrm{Rec}(\mathrm{hyp}(D, x, y, e), y)$ is true. The proof is by induction on the length of $D.$ The two cases are the two forms in the definition of $\mathrm{hyp}$:
   1. Case: $\mathrm{Goal}(D, x).$
      1. $D$ is $x,$ or $x$ applied to expressions in which $x$ is not free [definition of $\mathrm{Goal}$].
      2. $D[y/x]$ is $y,$ or $y$ applied to the same expressions, in which $y$ does not occur [substitution, from 1.1.1].
      3. $\mathrm{Goal}((D[y/x]\ e), y)$ is true [definition of $\mathrm{Goal},$ from 1.1.2].
      4. $\mathrm{Rec}(\mathrm{hyp}(D, x, y, e), y)$ is true [definitions of $\mathrm{hyp}$ and $\mathrm{Rec},$ from 1.1.3].
   2. Case: $D$ is $(\Pi y' : D_1.\ E).$
      1. $\mathrm{hyp}(D, x, y, e)$ is $(\Pi z : D_1.\ \mathrm{hyp}(E', x, y, (e\ z)))$ [definition of $\mathrm{hyp}$].
      2. $y$ is not free in $D_1,$ and $z$ is not $y$ [because $y$ does not occur in $D,$ and $z$ is a new variable].
      3. $\mathrm{Rec}(\mathrm{hyp}(E', x, y, (e\ z)), y)$ is true [induction hypothesis].
      4. $\mathrm{Rec}(\mathrm{hyp}(D, x, y, e), y)$ is true [definition of $\mathrm{Rec},$ from 1.2.1, 1.2.2 and 1.2.3].
   3. $\mathrm{Rec}(\mathrm{hyp}(D, x, y, e), y)$ is true [both cases end with this statement: 1.1.4 and 1.2.4].
2. *Cases.* If $\mathrm{Con}(C, x)$ is true, $y$ does not occur in $C$ or $M,$ $y$ is not free in $e,$ and $\mathrm{Rec}(D, y)$ is true for each entry $D$ of $w,$ then $\mathrm{Con}(\mathrm{case}(C, x, M, y, e, w), y)$ is true. The proof is by induction on the length of $C.$ The three cases are the three rows in the definition of $\mathrm{case}$:
   1. Case: $\mathrm{Goal}(C, x).$
      1. The value of $\mathrm{case}$ is $\mathrm{arrows}(w, (C[y/x]\ e))$ [definition of $\mathrm{case}$].
      2. $\mathrm{Goal}((C[y/x]\ e), y)$ is true [the steps 1.1.1 to 1.1.3, with $C$ for $D$].
      3. If an entry $D$ of $w$ is put before an expression $E,$ in which $y$ occurs, then the variable of the arrow in $D \to E$ is not free in $E,$ and it is not $y$ [Lemma 2.4].
      4. $\mathrm{Con}$ is true for the value and $y$ [definition of $\mathrm{Con},$ once for each entry of $w,$ from 2.1.2 and 2.1.3].
   2. Case: $C$ is $(\Pi y' : D.\ E),$ and $x$ is not free in $D.$
      1. The value of $\mathrm{case}$ is $(\Pi z : D.\ \mathrm{case}(E', x, M, y, (e\ z), w))$ [definition of $\mathrm{case}$].
      2. $\mathrm{Con}(\mathrm{case}(E', x, M, y, (e\ z), w), y)$ is true [induction hypothesis].
      3. $\mathrm{Con}$ is true for the value and $y$ [definition of $\mathrm{Con},$ from 2.2.1 and 2.2.2, because $y$ is not free in $D,$ and $z$ is not $y$].
   3. Case: $C$ is $(\Pi y' : D.\ E),$ and $x$ is free in $D.$
      1. $\mathrm{Rec}(D, x)$ is true [definition of $\mathrm{Con}$].
      2. The value of $\mathrm{case}$ is $(\Pi z : D[M/x].\ \mathrm{case}(E', x, M, y, (e\ z), w')),$ where $w'$ is $w$ with the additional entry $\mathrm{hyp}(D, x, y, z)$ [definition of $\mathrm{case}$].
      3. $\mathrm{Rec}(\mathrm{hyp}(D, x, y, z), y)$ is true [from 1.3, with $z$ for $e,$ and 2.3.1].
      4. $\mathrm{Con}(\mathrm{case}(E', x, M, y, (e\ z), w'), y)$ is true [induction hypothesis, from 2.3.3].
      5. $\mathrm{Con}$ is true for the value and $y$ [definition of $\mathrm{Con},$ from 2.3.2 and 2.3.4, because $y$ is not free in $D[M/x],$ and $z$ is not $y$].
   4. $\mathrm{Con}(\mathrm{case}(C, x, M, y, e, w), y)$ is true [all three cases end with this statement: 2.1.4, 2.2.3 and 2.3.5].
3. $\mathrm{List}(B', y)$ is true [definition of $\mathrm{List},$ from 2.4, with $c_j$ for $e$ and $\varepsilon$ for $w$].
4. $\mathrm{Kind}(M \to \mathsf U_i, i)$ is true [definition of $\mathrm{Kind},$ because $M \to \mathsf U_i$ has the form $(\Pi z : M.\ \mathsf U_i)$]. ∎

*Proof of part 2.*

1. $\Gamma \vdash (M \to \mathsf U_i) : \mathsf U_{i + 1}$ [rules *Universe* and *Function type*, because $\Gamma \vdash M : \mathsf U_i$].
2. The types of all arguments of $c_j$ belong to universes with a number that is at most $i$ [inversion, from condition 2 for a list for $M$].
3. With $y : M \to \mathsf U_i,$ each hypothesis and each expression $(C[y/x]\ e)$ in a case belongs to $\mathsf U_i$ [rules *Elimination* and *Function type*, from 2].
4. $\Gamma, y : M \to \mathsf U_i \vdash \mathrm{con}(B', j) : \mathsf U_i,$ for each $j$ [rule *Function type*, once for each argument and each hypothesis, from 2 and 3].
5. $\Gamma \vdash W : M \to \mathsf U_i$ [rule *Inductive type*, from 1, 4 and part 1]. ∎

**Tuples of arguments.** To compare all arguments of a constructor at once, they are put into one
tuple. A tuple is built from pairs (§3.2). Let $\mathbf 1$ be $(\mu z : \mathsf U_i.\ z),$ where $z$
is the only constructor type. It has one element. Let $\mathrm{Pair}(A, F)$ be
$(\mu z : \mathsf U_i.\ \Pi a : A.\ F\ a \to z),$ where $\Pi a : A.\ F\ a \to z$ is the only
constructor type, and $z$ is the new variable for $A\ F.$ For a pair $q,$ $\mathsf{fst}\ q$ is its
first part, and $\mathsf{snd}\ q$ its second part. Both functions are obtained by recursion on
pairs. The types on which they depend are left out, because the type of $q$ shows them.

$\mathrm{tuple}(C, x, M)$ is the type of the tuples of arguments for the constructor type $C.$ If
$q$ is such a tuple, then $\mathrm{value}(C, e, q)$ is $e,$ applied to the arguments in $q.$ $E'$ is
formed with the new variable $z$ for $C\ x\ M,$ as in §4.1:

| Form of $C$ | $\mathrm{tuple}(C, x, M)$ | $\mathrm{value}(C, e, q)$ |
|---|---|---|
| $(\Pi y : D.\ E)$ | $\mathrm{Pair}(D[M/x], (\lambda z : D[M/x].\ \mathrm{tuple}(E', x, M)))$ | $\mathrm{value}(E, (e\ (\mathsf{fst}\ q)), (\mathsf{snd}\ q))$ |
| any other form | $\mathbf 1$ | $e$ |

**Example.** For $\mathsf{imp},$ $C$ is $x \to x \to x.$ A tuple $q$ consists of a formula, a second
formula, and the element of $\mathbf 1.$ $\mathrm{value}(C, \mathsf{imp}, q)$ is
$\mathsf{imp}\ (\mathsf{fst}\ q)\ (\mathsf{fst}\ (\mathsf{snd}\ q)).$

**Definition (inductive, exact form).** $M$ is inductive with respect to $B$ and $s$ in $\Gamma$ if
the statements in the table can be proved in $\Gamma.$ $\mathsf{Eq}(a, b)$ is the type for $a$ and
$b$ of the family of equalities, and $T_j$ is $\mathrm{tuple}(C_j, x, M)$:

| Statement | Expression | For |
|---|---|---|
| 1. Every element is reached. | $\Pi t : M.\ W\ t$ | |
| 2. Different constructors have different values. | $\Pi q : T_j.\ \Pi q' : T_l.\ \mathsf{Eq}(\mathrm{value}(C_j, c_j, q), \mathrm{value}(C_l, c_l, q')) \to \emptyset$ | all $j$ and $l$ with $j < l < \mathrm{number}(B)$ |
| 3. The constructors are injective. | $\Pi q : T_j.\ \Pi q' : T_j.\ \mathsf{Eq}(\mathrm{value}(C_j, c_j, q), \mathrm{value}(C_j, c_j, q')) \to \mathsf{Eq}(q, q')$ | all $j < \mathrm{number}(B)$ |

If $C_j$ has no arguments, the third statement is about elements of $\mathbf 1,$ and can always be
proved.

**Definition (recursive definition, exact form).** Let $\Gamma \vdash P : \mathsf U_k,$ and let $p$
be $\lambda t : M.\ P,$ where $t$ is a variable that does not occur in $\Gamma,$ $M$ or $P.$ A
recursive definition of a function from $M$ to $P$ with the list is a list $u$ of
$\mathrm{number}(B)$ expressions. For each $j < \mathrm{number}(B),$ entry number $j$ of $u$ is
called $g_j,$ and has the type $\mathrm{case}(C_j, x, M, p, c_j, \varepsilon)$ in $\Gamma.$

Let $w$ be a list of variables, one for each argument of $c_j.$ The equation for $c_j$ says that
$R\ \mathrm{app}(c_j, w)$ is equal to
$\mathrm{app}(\mathrm{app}(g_j, w), \mathrm{calls}(C_j, x, R, w))$ (§5.1). This is the equation of
§1.2. $R$ satisfies the recursive definition if the equations for all $c_j$ can be proved, for all
arguments.

**Definition (respects equal values).** Let $c_j$ have recursive arguments that are functions. $g_j$
***respects equal values*** if the following can be proved: the value of $g_j$ does not change if
one of its arguments $R \circ h$ is replaced by another function with the same values. More exactly,
let $\rho$ and $\sigma$ be functions of the type of this argument, and suppose that $\rho\ z$ is
equal to $\sigma\ z$ for every $z$ (or, if they have several arguments, that their values are equal
for all of them). Then the value of $g_j$ for $\rho$ is equal to its value for $\sigma,$ where all
other arguments are the same.

**The supposition on** $g_j.$ The theorem in §7.3 supposes that $g_j$ respects equal values if $c_j$
has such arguments, as $\mathsf{node}$ has. In ordinary mathematics, this is always true, because
two functions with equal values are equal. This is called *function extensionality*. $\mathbf T$ has
no rule for it. It is known for theories similar to $\mathbf T$ that it cannot be proved in them. A
source for this still has to be found (§10).

### 7.2 The types defined with $\mu$

**Theorem (types defined with** $\mu$**).** Let $M$ be $(\mu x : \mathsf U_i.\ B),$ and let
$\Gamma \vdash M : \mathsf U_i$ be derived by the rule *Inductive type*. Let $s$ be the list of its
constructors, so that $c_j$ is $(\mathsf c_j\ M).$

1. $B$ and $s$ are a list for $M$ in $\Gamma.$
2. $M$ is inductive with respect to $B$ and $s.$
3. Let $u$ be a recursive definition of a function from $M$ to $P$ with this list. There is an
   expression $R$ with $\Gamma \vdash R : M \to P$ for which all equations hold by computation.

Part 3 needs no supposition on $g_j.$

*Proof of part 1.* Conditions 1 and 2 are premises of the rule *Inductive type*. Condition 3 is the
conclusion of the rule *Constructor*. ∎

*Proof of part 2.*

1. *Every element is reached.* Let $v$ be the list of the constructors of $W,$ so that its entry number $j$ is $(\mathsf c_j\ W).$
   1. $\Gamma \vdash W : M \to \mathsf U_i$ [Lemma (ways), part 2, and part 1 of this theorem].
   2. The type of $(\mathsf c_j\ W)$ is $\mathrm{case}(C_j, x, M, y, c_j, \varepsilon)[W/y]$ [rule *Constructor* and definition of $\mathrm{wayslist},$ from 1.1].
   3. This type is equal to $\mathrm{case}(C_j, x, M, W, c_j, \varepsilon)$ by computation, because the two differ only in the names of bound variables [rules *Renaming in types* and *Equal function types*].
   4. $\Gamma \vdash \mathrm{app}((\mathsf r_i\ M), W :: v) : (\Pi t : M.\ (W\ t))$ [rules *Recursor*, *Elimination* and *Conversion*, from 1.1, 1.2 and 1.3].
2. *A function that gives back the arguments.* Let $T_j$ be $\mathrm{tuple}(C_j, x, M),$ and let $S$ be the sum of the types $T_j.$ That is the $\mu$-type in $\mathsf U_i$ with one constructor type $T_j \to z$ for each $j < \mathrm{number}(B).$ Its constructor number $j$ is called $\iota_j.$
   1. There is a function $K$ from $M$ to $S$ whose value for each element $\mathrm{app}(c_j, w)$ is $\iota_j$ of the tuple of the entries of $w$ [part 3, whose proof does not use part 2].
   2. For every $q$ in $T_j,$ $K\ \mathrm{value}(C_j, c_j, q)$ is equal to $\iota_j\ q$ [induction on the pairs in $q,$ from 2.1].
3. *Different constructors have different values.* Let $j < l,$ and let $q$ be any element of $T_j$ and $q'$ any element of $T_l.$
   1. Suppose that $\mathrm{value}(C_j, c_j, q)$ is equal to $\mathrm{value}(C_l, c_l, q').$
   2. $\iota_j\ q$ is equal to $\iota_l\ q'$ [equality, from 2.2 and the supposition 3.1].
   3. There is a function on $S$ whose values are types: $\mathbf 1$ for each $\iota_j\ r,$ and $\emptyset$ for the values of the other constructors [recursion on $S$].
   4. $\emptyset$ has an element [equality, from 3.2 and 3.3, because $\mathbf 1$ has an element].
   5. If the two values in 3.1 are equal, then $\emptyset$ has an element [rule *Introduction*, which ends the supposition 3.1, from 3.4].
4. *The constructors are injective.* Let $q$ and $q'$ be any elements of $T_j.$
   1. Suppose that $\mathrm{value}(C_j, c_j, q)$ is equal to $\mathrm{value}(C_j, c_j, q').$
   2. $\iota_j\ q$ is equal to $\iota_j\ q'$ [equality, from 2.2 and the supposition 4.1].
   3. There is a function from $S$ to $T_j$ whose value is $r$ for each $\iota_j\ r,$ and $q$ for the values of the other constructors [recursion on $S$].
   4. $q$ is equal to $q'$ [equality, from 4.2 and 4.3].
   5. If the two values in 4.1 are equal, then $q$ is equal to $q'$ [rule *Introduction*, which ends the supposition 4.1, from 4.4].
5. $M$ is inductive with respect to $B$ and $s$ [definition, from 1.4, 3.5 and 4.5]. ∎

*Proof of part 3.* Let $R$ be $\mathrm{app}((\mathsf r_k\ M), p :: u).$

1. $\Gamma \vdash (\mathsf r_k\ M) : \mathrm{rectype}(M, k)$ [rule *Recursor*].
2. $\Gamma \vdash p : M \to \mathsf U_k$ [rules *Weakening* and *Introduction*, from $\Gamma \vdash P : \mathsf U_k$].
3. $\Gamma \vdash R : (\Pi t : M.\ (p\ t))$ [rule *Elimination*, once for $p$ and once for each entry of $u,$ from 1, 2 and the definition of $u$].
4. $p\ t \equiv P,$ for the variable $t$ [rule *Computation*].
5. $\Gamma \vdash R : M \to P$ [rule *Conversion*, from 3 and 4].
6. The equation for each constructor holds by computation [rule *Computation of recursors*, from 5]. ∎

### 7.3 Each recursive definition defines exactly one function

**Theorem (recursion).** Let $M$ be inductive with respect to $B$ and $s$ in $\Gamma.$ Let $u$ be a
recursive definition of a function from $M$ to $P$ with this list. If $c_j$ has recursive arguments
that are functions, suppose that $g_j$ respects equal values.

1. *Existence.* There is an expression $R$ for a function from $M$ to $P$ that satisfies the
   recursive definition.
2. *Uniqueness.* If $R$ and $S$ are expressions for functions from $M$ to $P$ that satisfy the
   recursive definition, then it can be proved that $R\ t$ is equal to $S\ t$ for every element $t$
   of $M.$

**The idea.** In part 1, $M$ has no recursor of its own that could be used, because $M$ need not be
a $\mu$-type. But $W$ has one. So the value for $t$ is calculated by recursion on a way to reach
$t.$ It must not depend on which way is taken. This follows from the second and third statement of
the definition of "inductive".

**Letters.** For each $j,$ $\mathsf w_j$ is constructor number $j$ of $W.$ Its arguments are the
arguments of $c_j$ and, for each recursive argument of $c_j,$ a ***component***: an element $e$ of
$W\ m,$ if the recursive argument is an element $m$ of $M,$ or a function $e$ with $e\ z$ in
$W\ (h\ z)$ for every $z,$ if it is a function $h.$ To save words, statements about $h\ z$ and
$e\ z$ are meant for every $z.$

*Proof of part 1.*

1. There is a function $V$ that gives an element $V\ t\ d$ of $P$ for each element $t$ of $M$ and each $d$ in $W\ t.$ If $d$ is a value of $\mathsf w_j,$ then $V\ t\ d$ is the value of $g_j$ for these arguments: all arguments of $c_j,$ and for each component $e,$ either $V\ m\ e,$ or the function whose value for each $z$ is $V\ (h\ z)\ (e\ z)$ [rules *Recursor* and *Computation of recursors*, for $W$].
2. *The value does not depend on the way.* The statement $Q(t, d)$ is: for every $t'$ and every $d'$ in $W\ t',$ if $t$ is equal to $t',$ then $V\ t\ d$ is equal to $V\ t'\ d'.$ It is proved by induction on $d$:
   1. Let $d$ be the value of any $\mathsf w_j$ for any arguments, and let $q$ be the tuple of the arguments of $c_j$ among them.
   2. Suppose that $Q(m, e)$ is true for each component $e$ for an argument $m,$ and $Q(h\ z, e\ z)$ for each component $e$ for an argument $h$ (the induction hypotheses).
   3. Let $d'$ be the value of any $\mathsf w_l$ for any arguments, and let $q'$ be the tuple of the arguments of $c_l$ among them.
   4. Suppose that $t$ is equal to $t'.$ Here, $t$ is the value of $c_j$ for $q,$ and $t'$ is the value of $c_l$ for $q'.$
   5. Case: $l \ne j.$
      1. $\emptyset$ has an element [second statement for $M,$ from the supposition 2.4].
      2. $V\ t\ d$ is equal to $V\ t'\ d'$ [recursion on $\emptyset,$ from 2.5.1].
   6. Case: $l = j.$
      1. $q$ is equal to $q'$ [third statement for $M,$ from the supposition 2.4].
      2. It is enough to prove the equation for any components in $d',$ if $q'$ is $q$ [recursion on the family of equalities, from 2.6.1].
      3. For each recursive argument $m$ and its components $e$ in $d$ and $e'$ in $d',$ $V\ m\ e$ is equal to $V\ m\ e'$ [the supposition 2.2, because $m$ is equal to $m$].
      4. For each recursive argument $h$ and its components $e$ and $e',$ $V\ (h\ z)\ (e\ z)$ is equal to $V\ (h\ z)\ (e'\ z)$ [the supposition 2.2, because $h\ z$ is equal to $h\ z$].
      5. $V\ t\ d$ is equal to $V\ t'\ d'$ [from 1, by equality for the arguments in 2.6.3, and for those in 2.6.4 because $g_j$ respects equal values].
   7. $V\ t\ d$ is equal to $V\ t'\ d'$ [cases on $l.$ Both cases end with this statement: 2.5.2 and 2.6.5].
   8. If $t$ is equal to $t',$ then $V\ t\ d$ is equal to $V\ t'\ d'$ [rule *Introduction*, which ends the supposition 2.4, from 2.7].
   9. $Q(t, d)$ is true for the $d$ in 2.1 [induction on $d',$ for any $d'$ as in 2.3, from 2.8].
   10. $Q(t, d)$ is true for every $t$ and $d$ [induction on $d,$ which ends the supposition 2.2, from 2.9].
3. Take a function $\gamma$ that gives a way $\gamma\ t$ to reach $t,$ for each element $t$ of $M$ [first statement for $M$]. $R\ t$ stands for $V\ t\ (\gamma\ t).$
4. $R$ satisfies the equation for each $c_j$:
   1. $t$ is the value of $c_j$ for any arguments, and $d$ is the value of $\mathsf w_j$ for these arguments and the components $\gamma\ m$ and $\gamma \circ h$ [definitions of $t$ and $d$].
   2. $V\ t\ (\gamma\ t)$ is equal to $V\ t\ d$ [from 2.10, because $t$ is equal to $t$].
   3. $V\ t\ d$ is the value of $g_j$ for the arguments of $c_j,$ the values $V\ m\ (\gamma\ m),$ and the functions whose value for each $z$ is $V\ (h\ z)\ (\gamma\ (h\ z))$ [from 1].
   4. $R\ t$ is equal to the value of $g_j$ for the arguments of $c_j,$ the values $R\ m,$ and the functions $R \circ h$ [definition of $R$ in 3, from 4.2 and 4.3]. ∎

*Proof of part 2.*

1. For every $t$ and every $d$ in $W\ t,$ $R\ t$ is equal to $S\ t.$ This is proved by induction on $d$:
   1. Let $d$ be the value of any $\mathsf w_j$ for any arguments. $t$ is the value of $c_j$ for the arguments of $c_j$ among them.
   2. Suppose that $R\ m$ is equal to $S\ m$ for each recursive argument $m,$ and that $R\ (h\ z)$ is equal to $S\ (h\ z)$ for each recursive argument $h$ (the induction hypotheses).
   3. $R\ t$ is equal to the value of $g_j$ for the arguments of $c_j,$ the values $R\ m$ and the functions $R \circ h$ [equation for $c_j$].
   4. $S\ t$ is equal to the value of $g_j$ for the arguments of $c_j,$ the values $S\ m$ and the functions $S \circ h$ [equation for $c_j$].
   5. The value of $g_j$ in 1.3 is equal to the one with each $S\ m$ in place of $R\ m$ [equality, from the supposition 1.2].
   6. The value of $g_j$ in 1.5 is equal to the one in 1.4 [because $g_j$ respects equal values, from the supposition 1.2].
   7. $R\ t$ is equal to $S\ t$ [equality, from 1.3, 1.4, 1.5 and 1.6].
   8. $R\ t$ is equal to $S\ t$ for every $t$ and every $d$ in $W\ t$ [induction on $d,$ which ends the supposition 1.2, from 1.7].
2. $W\ t$ has an element for every element $t$ of $M$ [first statement for $M$].
3. $R\ t$ is equal to $S\ t$ for every element $t$ of $M$ [from 1.8 and 2]. ∎

For the numbers, the formulas and the lists, no recursive argument is a function. So the theorem
holds for them without the supposition on $g_j.$

### 7.4 The converse

The theorem in §7.3 says that recursive definitions work if $M$ is inductive. The converse would
begin with "if every recursive definition is satisfied by exactly one function". As §1.2 says, this
is not a finitary condition. But three particular recursive definitions are enough, and in the
second one, only two particular functions are compared. In the theorem, $\Sigma$ is the type of the
pairs of an element $t$ of $M$ and an element of $W\ t,$ and $S$ is the sum of the types
$\mathrm{tuple}(C_j, x, M),$ as in §7.2.

**Theorem (converse).** Let $B$ and $s$ be a list for $M$ in $\Gamma.$ Suppose the following:

1. There is a function $Q$ from $M$ to $\Sigma$ that satisfies this recursive definition: if $t$ is
   the value of $c_j$ for certain arguments, then $Q\ t$ is the pair of
   - the value of $c_j$ for the same arguments, but with $\mathsf{fst}\ (Q\ m)$ in place of each
     recursive argument $m,$ and $\mathsf{fst} \circ (Q \circ h)$ in place of each recursive
     argument $h;$
   - the value of $\mathsf w_j$ for the same arguments as in the first part of the pair, and the
     components $\mathsf{snd}\ (Q\ m)$ and $\mathsf{snd} \circ (Q \circ h).$
2. The functions $\mathsf{fst} \circ Q$ and the identity function on $M$ have equal values if both
   satisfy this recursive definition of a function $R$ from $M$ to $M$: the value of $R$ for the
   value of $c_j$ for certain arguments is the value of $c_j$ for the same arguments, but with
   $R\ m$ in place of each recursive argument $m,$ and $R \circ h$ in place of each recursive
   argument $h.$
3. There is a function $K$ from $M$ to $S$ whose value for the value of $c_j$ for certain arguments
   is $\iota_j$ of the tuple of these arguments.

Then $M$ is inductive with respect to $B$ and $s.$

*Proof.*

1. The function $\mathsf{fst} \circ Q$ satisfies the recursive definition in 2 [supposition 1, first part of the pair].
2. The identity function on $M$ satisfies it too [rule *Computation*. For a recursive argument $h,$ also the rule *Uniqueness*, by which $h$ is equal to the function whose value for each $z$ is $h\ z$].
3. $\mathsf{fst}\ (Q\ t)$ is equal to $t$ for every $t$ [supposition 2, from 1 and 2].
4. $\mathsf{snd}\ (Q\ t)$ is an element of $W\ (\mathsf{fst}\ (Q\ t))$ [supposition 1].
5. $W\ t$ has an element for every $t$ [equality, from 3 and 4]. This is the first statement of the definition.
6. The second and the third statement can be proved [steps 2.2 to 4.5 of the proof of part 2 in §7.2, where supposition 3 gives the function $K$ of step 2.1]. ∎

So for lists without functions as recursive arguments, the definition of §1.5 is equivalent to the
property that was discussed in §1.2: one direction is the theorem of §7.3 for each given recursive
definition, and the other is this theorem.

### 7.5 Constructions

In this section, no recursive argument of a constructor type in $B$ is a function. Lists of elements
of $M$ are elements of the type $\mathsf{List}$ of $\mathbf T$ (§3.2), with the constructors
$\mathsf{nil}$ and $\mathsf{cons}.$

**Definition (construction, exact form).** That $t$ is an entry of the list $Q,$ and that $Q$ is a
construction, are statements of $\mathbf T.$ They are families that are defined with $\mu$:

| Family | Its constructors |
|---|---|
| that $t$ is an entry of $Q$ | $t$ is an entry of $\mathsf{cons}\ t\ Q$ |
| | if $t$ is an entry of $Q,$ then it is an entry of $\mathsf{cons}\ a\ Q$ |
| that $Q$ is a construction | $\mathsf{nil}$ is a construction |
| | for each $j$: if $Q$ is a construction, and each recursive argument in certain arguments of $c_j$ is an entry of $Q,$ then $\mathsf{cons}\ t\ Q$ is a construction, where $t$ is the value of $c_j$ for these arguments |

**Theorem (constructions).** For every element $t$ of $M,$ these two statements imply each other,
and this can be proved in $\mathbf T$:

- $W\ t$ has an element.
- There is a construction with $t$ as its first entry.

*Proof that the second statement implies the first.* We show for every construction $Q$ that $W\ t$
has an element for every entry $t$ of $Q.$ The proof is by induction on the proof that $Q$ is a
construction.

1. *The empty list.* The statement is true for $\mathsf{nil}$ [because $\mathsf{nil}$ has no entries].
2. *A longer list.* Let $Q$ be any construction, and let $a$ be the value of any $c_j$ for arguments of which all recursive ones are entries of $Q.$
   1. Suppose that $W\ t$ has an element for every entry $t$ of $Q$ (the induction hypothesis).
   2. $W\ m$ has an element for each recursive argument $m$ of $c_j$ [the supposition 2.1].
   3. $W\ a$ has an element [value of $\mathsf w_j,$ from 2.2].
   4. Every entry of $\mathsf{cons}\ a\ Q$ is equal to $a$ or is an entry of $Q$ [definition of the entries].
   5. $W\ t$ has an element for every entry $t$ of $\mathsf{cons}\ a\ Q$ [from 2.3, 2.4 and the supposition 2.1].
3. $W\ t$ has an element for every entry $t$ of a construction [induction, which ends the supposition 2.1, from 1 and 2.5]. ∎

*Proof that the first statement implies the second.* $Q\ Q'$ stands for $Q$ followed by $Q'.$

1. Every entry of $Q$ and every entry of $Q'$ is an entry of $Q\ Q'$ [induction on $Q$].
2. If $Q$ and $Q'$ are constructions, then $Q\ Q'$ is a construction [induction on the proof that $Q$ is a construction. By 1, the recursive arguments that are entries of the rest of $Q$ are also entries of this rest followed by $Q'$].
3. For every $t$ and every element of $W\ t,$ there is a construction with $t$ as its first entry. This is proved by induction on the element of $W\ t$:
   1. Let the element be the value of any $\mathsf w_j$ for any arguments. $t$ is the value of $c_j$ for the arguments of $c_j$ among them.
   2. Suppose that for each recursive argument $m,$ there is a construction with $m$ as its first entry (the induction hypotheses).
   3. Let $Q$ be these constructions, one after the other in the order of the arguments, and $\mathsf{nil}$ if there are no recursive arguments.
   4. $Q$ is a construction, and each recursive argument is an entry of $Q$ [from 1, 2 and the supposition 3.2].
   5. $\mathsf{cons}\ t\ Q$ is a construction [definition, from 3.4].
   6. For every $t$ and every element of $W\ t,$ there is a construction with $t$ as its first entry [induction, which ends the supposition 3.2, from 3.5]. ∎

### 7.6 Uniqueness of the type

**Theorem (uniqueness of the type).** Let $M$ and $M'$ be types in $\Gamma$ that are inductive with
respect to lists with the same constructor types $B.$ Let no recursive argument be a function. Then
there are functions $F$ from $M$ to $M'$ and $H$ from $M'$ to $M$ for which it can be proved that
$H\ (F\ t)$ is equal to $t$ for every $t$ of $M,$ and $F\ (H\ t')$ is equal to $t'$ for every $t'$
of $M'.$

*Proof.* $c_j$ is constructor number $j$ of $M$ with respect to its list, and $c_j'$ that of $M'.$

1. Let $F$ be the function that satisfies this recursive definition: the value of $F$ for the value of $c_j$ is the value of $c_j'$ for the same ordinary arguments, with $F\ m$ in place of each recursive argument $m$ [§7.3, part 1].
2. Let $H$ be the function from $M'$ to $M$ that is defined in the same way, with $c_j'$ and $c_j$ exchanged [§7.3, part 1].
3. $H \circ F$ satisfies the recursive definition in supposition 2 of §7.4: its value for the value of $c_j$ is the value of $c_j$ for the same ordinary arguments, with $H\ (F\ m)$ in place of $m$ [from 1 and 2].
4. The identity function on $M$ satisfies it too [rule *Computation*].
5. $H\ (F\ t)$ is equal to $t$ for every $t$ [§7.3, part 2, from 3 and 4].
6. $F\ (H\ t')$ is equal to $t'$ for every $t'$ [steps 3 to 5, with $M$ and $M'$ exchanged, $F$ and $H$ exchanged, and $c_j$ and $c_j'$ exchanged]. ∎

So $M$ and $M'$ are the same, except for the names of their elements. For example, each type in
$\mathsf U_0$ that is inductive with respect to a list with the constructor types $x$ and $x \to x$
corresponds to $N$ in this way.

### 7.7 Comparison with free algebras

This section compares inductive types with a notion of algebra. It is an explanation, and no
definition or proof uses it. It is not finitary, because it speaks about all algebras of a certain
kind. It uses the language of $\mathbf T,$ with types in place of sets. We consider only lists in
which no recursive argument is a function. So the trees are left out until the end of the section.

**Algebras.** Let $M$ be a type, and let a list for $M$ be given (§1.5). An ***algebra*** of this
kind is a type $P$ together with one element or function for each entry $c$ of the list. We write it
$c_P$:

- If $c$ has no arguments, $c_P$ is an element of $P.$
- If $c$ has arguments, $c_P$ is a function with values in $P.$ It has the same ordinary arguments
  as $c,$ and an element of $P$ in place of each recursive argument.

For example, let $M$ be $\mathsf{Form},$ with its constructors. Then an algebra is a type $P$ with a
function from $N$ to $P,$ and a function that takes two elements of $P$ to an element of $P.$ The
type $M$ with the entries of the list is itself an algebra.

**Homomorphisms.** A ***homomorphism*** from $M$ to $P$ is a function $R$ from $M$ to $P$ that takes
each $c$ to $c_P$:

- If $c$ has no arguments: $R\ c = c_P.$
- If $c$ has arguments: the value of $R$ for the value of $c$ is the value of $c_P$ for the same
  ordinary arguments, and with $R\ m$ in place of each recursive argument $m.$

For $\mathsf{Form},$ the equations are
$R\ (\mathsf{atom}\ n) = \mathop{\mathsf{atom}}\nolimits_{P}\ n$ and
$R\ (\mathsf{imp}\ a\ b) = \mathop{\mathsf{imp}}\nolimits_{P}\ (R\ a)\ (R\ b).$

**Initial algebras.** The type $M$ with the list is an ***initial algebra*** if there is exactly one
homomorphism from $M$ to every algebra $P$ of the same kind. $M$ is an initial algebra if and only
if it is inductive with respect to the list:

- *If* $M$ *is inductive, it is an initial algebra.* The equations of a homomorphism are a recursive
  definition in which the value of $g_j$ does not depend on the recursive arguments $m,$ but only on
  the values $R\ m.$ By §7.3, exactly one function satisfies it.
- *If* $M$ *is an initial algebra, it is inductive.* It is enough that each recursive definition is
  satisfied by exactly one function (§7.4). We show this for a list with one element $z$ of $M$ and
  one function $s$ from $M$ to $M.$ Let $b$ and $g$ be given. The pairs of an element of $M$ and an
  element of $P$ are an algebra with the element $(z, b)$ and the function that takes $(m, r)$ to
  $(s\ m, g\ m\ r).$ So there is exactly one homomorphism $Q$ from $M$ to the pairs. The first part
  of $Q\ m$ gives a homomorphism from $M$ to $M.$ The identity function is one too, so the first
  part of $Q\ m$ is $m.$ Hence the second part satisfies the recursive definition. If $S$ also
  satisfies it, then the function that takes $m$ to $(m, S\ m)$ is a homomorphism to the pairs. So
  it is equal to $Q,$ and $S\ m$ is the second part of $Q\ m.$

**Free algebras.** In algebra, one considers algebras with given operations that satisfy given laws.
For example, groups have the unit, the product and the inverse, and satisfy the group laws. Let $F$
be such an algebra, and let a type $X$ be given whose elements are also elements of $F.$ They are
called generators. $F$ is ***free*** on $X$ if every function from $X$ to such an algebra $G$ can be
extended to exactly one homomorphism from $F$ to $G.$ If there are no laws, $F$ is called a ***term
algebra***. Its elements are the terms that are built from the generators with the operations, and
different terms are different elements. The inductive types considered here correspond to the term
algebras:

| Term algebra | Inductive type |
|---|---|
| an operation | a constructor |
| an operation without arguments, that is, a constant | a constructor without arguments |
| the generators | one more constructor, whose only argument is ordinary, an element of $X$ |
| Every element is the value of a term. | Every element is reached (first statement in §1.5). |
| Different terms have different values. | Different constructors have different values, and the constructors are injective (second and third statement). |
| exactly one homomorphism to each algebra that extends a given function on the generators | exactly one function for each recursive definition |

So the constructors correspond to the operations, and not to the generators. $N$ is the term algebra
with one constant and one operation with one argument, on no generators. $\mathsf{Form}$ is the term
algebra with one operation with two arguments, $\mathsf{imp}.$ Its generators are the propositional
variables, and $\mathsf{atom}$ takes the number of a variable to a formula.

**The two examples of §1.2.** Both are algebras of the same kind as $N,$ but not initial algebras.
They fail for the two reasons for which an algebra can fail to be free:

| Example | What fails | In the language of algebra |
|---|---|---|
| the type with only one element $\mathsf{star},$ with the identity function | For some recursive definitions, there is no function. | An equation holds that no law requires: $\mathsf{id}\ \mathsf{star} = \mathsf{star}.$ |
| $N$ with 0 and the function that adds 2 | For some recursive definitions, there is more than one function. | The algebra is not generated by its operations: no term has the value 1. |

**Free groups.** A free group is free with laws. For example, the terms $x\ x^{-1}$ and $y\ y^{-1}$
are different, but they have the same value, the unit. So the free group is not a term algebra. An
inductive definition cannot require that two different terms give equal elements. So a free group is
not directly an inductive type with the unit, the product, the inverse and the generators as
constructors. In $\mathbf T,$ which has no quotients, it can be described by reduced words, that is,
words in which no generator stands next to its inverse.

**What goes beyond term algebras.** Inductive types are more general in three ways:

- *Ordinary arguments beside recursive ones.* The constructor $\mathsf{cons}$ of the lists has an
  element $a$ of $A$ and a list as arguments. In a term algebra, there would be one operation for
  each $a.$
- *Functions as recursive arguments.* For the trees, $\mathsf{node}$ corresponds to an operation
  with infinitely many arguments, one for each number. The operations of algebra usually have
  finitely many.
- *Families.* One definition can give many types together, such as the lists of $n$ elements for all
  $n.$

## 8. What changes in the book

The sections in this table are sections of the trial:

| Place in the book | Change |
|---|---|
| §1.1.1 | The signs $\mu,$ $\mathsf c_j$ and $\mathsf r_k$ are added. There are then ten signs without a number, and four families of signs with a number. |
| §1.1.5.1 and §1.3.2 | The new signs are added to the given statements about signs, to the statement $\mathrm{Plain}(p),$ and to the function $\mathrm{class}.$ |
| §2.3 | Definition 2.1 has eight forms of expressions in place of five. |
| §2.4 to §2.7 | Every definition and every proof by recursion or induction on expressions gets cases for the three new forms. The cases for $\mathsf c_j$ and $\mathsf r_k$ are like the one for $\mathsf U_i.$ The case for $\mu$ is like the one for $\Pi.$ In the proof of Lemma 2.2, any two different forms are compared. With eight forms, there are 28 such pairs in place of 10. |
| Chapter 3 | The rules stay as they are. The text says that the three new forms are used only in later chapters. |
| Chapters 4 to 8 | Each type is introduced with rules of its own, as planned: for the type, its constructors, its recursor and the equations. The text says that $N,$ $\mathsf{zero}$ and the other names are abbreviations for expressions, and that chapter 9 gives these expressions. In chapter 4, a remark uses the two examples of §1.2 of this document, in which no function or two functions satisfy the equations, to show why the rule of recursion describes exactly the numbers. |
| Before chapter 9 | Inversion (§7 of this document) is proved, by induction on derivations. |
| Chapter 9 | The chapter begins with §1 of this document, which leads from examples to the definition of an inductive type. It then contains §2 to §6, and the theorems of §7 with the comparison with free algebras. It shows that the rules for the types of chapters 4 to 8 are special cases of the eight general rules. So these earlier rules are not needed any more. |
| Chapter 25 | After functors have been defined, the comparison of §7.7 of this document is made exact: an inductive type is an initial algebra of a functor. |

**Why chapter 2 changes.** The new forms could also be introduced only in chapter 9. But then unique
reading, renaming and substitution would have to be treated a second time there. This is decision 3
(§11).

## 9. Comparison with Lean, and other possibilities

### 9.1 Lean

- *From* $\mathbf T$ *to Lean.* A definition of the proposed form can be written in Lean as an
  `inductive` with the same constructors. Its free variables become the parameters of the
  `inductive`. Lean's recursor then has the same type, and satisfies the same equations by
  computation. This was tested for 19 definitions (§10), and is not proved.
- *What only Lean allows.* Lean allows several types that are defined together, and the new type as
  an argument of another inductive type, such as the lists of its own elements. It also has
  equations by computation that $\mathbf T$ lacks. For example, every pair is equal to the pair of
  its two parts.
- *What only* $\mathbf T$ *allows.* If two types have the same definition, they are one type in
  $\mathbf T$ (§1.6), and two types in Lean. So a proof in $\mathbf T$ that uses an element of one
  as an element of the other is not accepted by Lean. The book does not define the same type under
  two names. If this happened by mistake, Lean would report it.

### 9.2 Other possibilities

| Possibility | Advantages | Disadvantages |
|---|---|---|
| **The proposed form.** A type is written as an expression with $\mu.$ | A new type needs no new rule, and the judgments keep their form. Parameters need no rules of their own. | The expressions are long when they are written in full. Types with the same definition are equal, even if they are meant for different things. |
| **Declared types,** as in Lean. The declaration of a type adds new signs to $\mathbf T$ for the type, its constructors and its recursor. Every judgment depends on the list of the declarations that have been made. | The book is closer to Lean. Expressions are short even without abbreviations. | The list of declarations is a second kind of context, with rules of its own. It has to be written in every rule and in every judgment of a derivation. Parameters need rules of their own. Trial §0.3.3 would have to say that each declaration extends $\mathbf T.$ |
| **A fixed list of types,** from which all others are built. The main one is a general type of trees. | The rules are few and short. | It was excluded by the decision for a general form (decision 5 of the earlier proposal). Also, if $N$ is built from trees, the usual equations of its recursor cannot be proved without a further assumption: that two functions are equal if all their values are equal (§7.1). $\mathbf T$ has no rule for this. |

The proposed form is not new. An early form of the theory behind Coq, now called Rocq, wrote
inductive types as expressions in a similar way [2]. The conditions in §3.1 are close to those for
Dybjer's inductive families [1].

## 10. What was checked

I wrote a program that carries out the functions of §2 to §5 exactly as they are defined here, and
used it for the following checks. The program is not part of the repository.

- *Comparison with Lean.* The program was given 19 definitions. It wrote each of them as an
  `inductive` in Lean, and calculated the type of the recursor and the equations. Lean accepted all
  104 tests. The tests cover, for each definition and for $k = 0$ and $k = 1,$ the type of the
  recursor and the equation of each constructor.
- *The 19 definitions.* These are $N,$ the seven examples of §3.2, the type with one element, sums
  of two types, the formulas, contexts and derivations of a small logic, a definition of
  well-founded relations, a type in $\mathsf U_1,$ and definitions made to test special cases, such
  as bound variables with the same name.
- *Wrong input.* Lean refused a wrong type of a recursor, and a wrong equation. So the tests can
  fail.
- *Forbidden definitions.* The program refuses the first three examples of §3.3. Lean refuses all
  four, where $F$ is a variable in the third.
- *Names of variables.* In 114 comparisons, expressions were substituted that contain variables with
  the same names as bound variables. The types and equations stayed correct.
- *The element of every type* (§3.3). The three steps of the reasoning were written in Lean, where
  the constructor and the recursor of the forbidden type were assumed.
- *The theorems of §7.2 to §7.4.* They were proved in Lean in a general form, in which a constructor
  has one ordinary argument and one recursive argument, which is a function with values in $M.$
  Several arguments are put together into one. Equality was defined anew there, and used only by
  means of its recursor, because Lean's own equality has more rules than that of $\mathbf T.$ The
  proofs use no axioms.
- *Direct recursive arguments.* For a type with two constructors like $\mathsf{atom}$ and
  $\mathsf{imp},$ Lean accepts a proof that each recursive definition is satisfied by exactly one
  function, without a supposition on the given functions, and a proof of the theorem of §7.6.
- *The theorem of §7.5.* It was proved in Lean for any finite number of recursive arguments. The
  proof uses no axioms.
- *The exact form of the definition (§7.1).* A second program, which is not part of the repository
  either, calculates $W$ and the second and third statement as they are defined here. It was given
  eight lists: those of the constructors of $N,$ $\mathsf{Form},$ $\mathsf{Tree},$ the lists of
  numbers, the empty type and a type with an ordinary argument on which later types depend, the list
  0, 1 and the function that adds 2, and the list $\mathsf{star}$ and $\mathsf{id}.$ In all cases,
  $W$ fulfills the conditions of §3.1, and Lean accepts $W$ and the statements. In the first six
  cases, Lean also accepts the proof of the first statement by the recursor (§7.2).
- *The examples of §1.2 and §1.5.* The entries "yes" and "no" in the table of §1.5, and the example
  of the even numbers and the odd integers, were checked in Lean.
- *The comparison in §7.7.* For a list with one element and one function, Lean accepts the proof
  that $M$ is an initial algebra if and only if each recursive definition is satisfied by exactly
  one function. It was also proved for the formulas with one operation that they are free on their
  variables, and that the type with one element is not an initial algebra. The general equivalence
  was not checked.
- *The derivation in §6.* The program confirms that $N$ fulfills the conditions, and that the types
  in steps 9 and 10 are right. I compared the other steps with the rules by reading.

**What was not checked.**

- The three rules for equality and the rule for renaming in §6 were not checked by the program.
- The lemma of §7.1 (ways) was checked only for the eight lists above, and not in general.
- Inversion, which §7 presupposes, is not proved.
- That function extensionality cannot be proved in $\mathbf T$ (§7.1) is from memory, and is known
  to me only for similar theories. No proof in this document uses it.
- It is not proved here that $\mathbf T$ with these rules is consistent. Chapter 10 will cite a
  source for this, as was decided. I have not yet found a source for exactly this form.

## 11. Decisions

The author has to decide three questions. For each of them, the possibilities are compared, and one
is recommended.

1. *How does a new type, such as the type of the numbers, get into* $\mathbf T$? There are two
   possibilities:

   | | Proposed: the type is written as an expression (§1.3) | As in Lean: the type is declared (§9.2) |
   |---|---|---|
   | What we write | the expression $(\mu x : \mathsf U_0.\ x \mid x \to x)$ | a declaration: there is a new type $\mathsf N,$ with the constructors $\mathsf{zero} : \mathsf N$ and $\mathsf{succ} : \mathsf N \to \mathsf N$ |
   | What $N$ or $\mathsf N$ is | $N$ is an abbreviation, which we may replace by the expression. | $\mathsf N$ is a new sign of $\mathbf T.$ |
   | What happens to $\mathbf T$ | nothing. The expression and the rules for it were there before. | $\mathbf T$ is extended by new signs, and by rules for them. |
   | What a judgment depends on | its context | its context, and the list of all declarations made so far |

   I recommend the first, because $\mathbf T$ then stays the same when a type is defined, and
   because the form of the judgments does not change. The price is that expressions are long when
   they are written in full, and that types with the same definition are equal (§9.2).
2. *How are the types of the constructors listed inside this expression?* After the dot in
   $(\mu x : A.\ B),$ any number of types must follow, but each form of expressions in chapter 2 has
   a fixed number of direct parts. There are two possibilities:

   | | Proposed: with the arrow, which $\mathbf T$ already has (§2.2) | With new forms of expressions for lists |
   |---|---|---|
   | The numbers, written in full | $(\mu x : \mathsf U_0.\ x \to ((x \to x) \to \mathsf U_0))$ | for example $(\mu x : \mathsf U_0.\ [x, [(x \to x), \mathsf{end}]])$ |
   | New signs, besides $\mu,$ $\mathsf c_j$ and $\mathsf r_k$ | none | signs for the empty list, and for adding a type to a list |
   | Advantage | The definitions and proofs of chapter 2 get no further cases. | The list looks like a list. |
   | Disadvantage | The outer arrows do not stand for functions here. They only separate the types, and $\mathsf U_0$ only marks the end. | Every definition and proof by recursion or induction on expressions gets two more cases. |

   In both cases, we would usually write $(\mu x : \mathsf U_0.\ x \mid x \to x),$ as an
   abbreviation. So the difference is seen only where an expression is written in full. I recommend
   the first, because it keeps chapter 2 shorter.
3. *When does the reader meet the new forms of expressions?* There are two possibilities:

   - *Proposed: from chapter 2 on* (§8). The three new forms are in the list of the forms of
     expressions from the beginning, and all lemmas of chapter 2 are proved for them. The text says
     that they are used and explained later, in full in chapter 9.
   - *Only in chapter 9.* Chapter 2 then has five forms of expressions, as now. But in chapter 9,
     there are more expressions than before. So unique reading, renaming and substitution have to be
     defined and proved again for all eight forms.

   I recommend the first, because nothing has to be proved twice. Its price is that the reader of
   chapter 2 sees three forms whose use is not yet clear.

When these questions are decided, the next step is to change chapters 1 and 2 of the trial
accordingly.

## 12. Sources

I have read only abstracts and summaries of these works, found by a web search. What is said about
them has to be checked before a chapter uses it.

1. P. Dybjer, [Inductive families](https://link.springer.com/doi/10.1007/BF01211308), *Formal
   Aspects of Computing* 6 (1994), 440–465.
2. C. Paulin-Mohring, [Inductive definitions in the system Coq: rules and
   properties](https://www.doi.org/10.1007/BFB0037116), TLCA 1993. That it writes inductive types as
   expressions is from memory.
3. T. Coquand and C. Paulin, "Inductively defined types", COLOG-88. That it treats the second
   example of §3.3 is from memory.
4. Y. Huang and J. Yallop, [Defunctionalization with dependent
   types](https://arxiv.org/pdf/2304.04574), 2023, on the paradoxes that arise without the
   conditions that exclude the examples of §3.3.
5. S. Burris and H. P. Sankappanavar, [A Course in Universal
   Algebra](https://math.uwaterloo.ca/~snburris/htdocs/ualg.html), 1981, chapter II, §10, on term
   algebras and free algebras.
6. S. Awodey, N. Gambino and K. Sojakova, [Inductive types in homotopy type
   theory](https://arxiv.org/abs/1201.3898), 2012, on inductive types as initial algebras. The
   authors replaced it by [Homotopy-initial algebras in type
   theory](https://arxiv.org/abs/1504.05531).
