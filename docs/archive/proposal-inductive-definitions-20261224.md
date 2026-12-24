# Proposal: the general form of inductive definitions

$\mathbf T$ is to have a general form of inductive definitions
([proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md) §8, decision 5).
Its direction is decided in [design.md](design.md) §2.3: families with parameters and indices, one
type at a time, each with constructors and one recursor. This document writes the form out. Section
and lemma numbers such as §2.3 and Lemma 2.3 are those of the
[trial](trial-type-theory-first-20261223.md), except where a document is named.

- *The idea* (§1), with the natural numbers as the example;
- *New expressions* (§2);
- *What is allowed* (§3), and why;
- *The type of the recursor* (§4);
- *Computation* (§5);
- *The rules* (§6);
- *What changes in the book* (§7);
- *Comparison with Lean, and other possibilities* (§8);
- *What was checked* (§9);
- *Decisions* (§10).

## 1. The idea

**A definition is an expression.** An inductive type is written with a new sign $\mu,$ in the same
shape as $\lambda$ and $\Pi.$ For example, this is the type of the natural numbers:

$$(\mu x : \mathsf U_0.\ x \mid x \to x)$$

It is read as follows:

- $x$ stands for the type that is being defined.
- $\mathsf U_0$ is the universe to which it belongs.
- After the dot come the types of the constructors, separated by $\mid.$ The first constructor is an
  element of $x.$ The second is a function from $x$ to $x.$

A *constructor* is an element or function that builds elements of the new type. Let $N$ be a name
for this expression. Then its constructors are $(\mathsf c_0\ N)$ and $(\mathsf c_1\ N),$ which we
name $\mathsf{zero}$ and $\mathsf{succ}.$

**The recursor.** Functions on $N$ are given by one more expression, the *recursor*
$(\mathsf r_k\ N).$ Its type is:

$$\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$$

If $p\ n$ is read as a statement about $n,$ this is induction. If $p\ n$ is the same type for every
$n,$ it is recursion. The universe $\mathsf U_k$ in which the values of $p$ lie can be any universe.

**Three consequences.**

- *The rules never change.* A new type is a new expression, and no new rule. This is what §0.3.3
  says about $\mathbf T.$ To define a type is to give a name to an expression.
- *Parameters need no treatment of their own.* The type of lists of elements of $A$ is
  $(\mu x : \mathsf U_0.\ x \mid A \to x \to x).$ Here, $A$ is a free variable, and
  $\lambda A : \mathsf U_0.\ (\mu x : \mathsf U_0.\ x \mid A \to x \to x)$ takes each $A$ to its
  type of lists.
- *Types with the same definition are the same type.* If two types are given by the same expression,
  up to the names of bound variables, they are equal. In Lean, two definitions always give two
  types.

## 2. New expressions

### 2.1 Signs and forms

There is one new sign without a number, $\mu,$ and there are two new families, $\mathsf c_j$ and
$\mathsf r_k,$ for all numbers $j$ and $k.$ Definition 2.1 gets three more rows:

| Form | Name | Stands for |
|---|---|---|
| $\mathsf c_j$ | constructor sign | nothing by itself; $(\mathsf c_j\ M)$ stands for the constructor with the number $j$ of the inductive type $M$ |
| $\mathsf r_k$ | recursor sign | nothing by itself; $(\mathsf r_k\ M)$ stands for the recursor of $M$ with values in types of $\mathsf U_k$ |
| $(\mu x : A.\ B)$ | inductive type | the type, or family of types, whose constructors have the types that are listed in $B$ |

$(\mathsf c_j\ M)$ and $(\mathsf r_k\ M)$ are applications, so they need no form of their own.

### 2.2 The list of constructor types

$B$ has to list any number of expressions. So that $\mu$ keeps the shape of $\lambda$ and $\Pi,$ the
list is written as one expression, with arrows between the entries and $\mathsf U_0$ as the mark of
its end:

| Written | Stands for |
|---|---|
| $(\mu x : A.\ C \mid D)$ | $(\mu x : A.\ C \to (D \to \mathsf U_0))$ |
| $(\mu x : A.\ C)$ with one constructor type $C$ | $(\mu x : A.\ C \to \mathsf U_0)$ |
| $(\mu x : A.\ \mathsf U_0)$ | itself: there are no constructors |

These arrows do not stand for functions. They only separate the entries. In the abbreviation, $\mid$
reaches further than $\to.$ To avoid two readings, the abbreviation is used only where $\mid$ is
written, or where the text says that $C$ is the only constructor type.

The functions $\mathrm{number}$ and $\mathrm{con}$ give the number of entries of $B,$ and the entry
with the number $j,$ counted from 0. They are defined by recursion on expressions (Lemma 2.3):

| $B$ | $\mathrm{number}(B)$ | $\mathrm{con}(B, 0)$ | $\mathrm{con}(B, j + 1)$ |
|---|---|---|---|
| $(\Pi y : C.\ D)$ | $\mathrm{number}(D) + 1$ | $C$ | $\mathrm{con}(D, j)$ |
| any other form | 0 | $\mathsf U_0$ | $\mathsf U_0$ |

## 3. What is allowed

Not every expression $(\mu x : A.\ B)$ may be a type. This section gives the conditions, examples,
and the reason for each condition.

### 3.1 The conditions

Each condition is a statement that is defined by recursion on expressions, as $\mathrm{Free}$ is in
Definition 2.4. For the forms that a table does not name, the statement is $\sharp.$

**Kinds.** $\mathrm{Kind}(A, i)$ says that $A$ is $\mathsf U_i,$ or the type of a family of types in
$\mathsf U_i$:

| $A$ | $\mathrm{Kind}(A, i)$ |
|---|---|
| $\mathsf U_j$ | $j = i$ |
| $(\Pi y : D.\ E)$ | $\mathrm{Kind}(E, i)$ |

**Uses of the new type.** $\mathrm{Goal}(C, x)$ says that $C$ is $x,$ applied to any number of
expressions in which $x$ is not free:

| $C$ | $\mathrm{Goal}(C, x)$ |
|---|---|
| a variable $y$ | $y = x$ |
| $(d\ f)$ | $\mathrm{Goal}(d, x) \curlywedge \sim\negthinspace \mathrm{Free}(x, f)$ |

**Arguments from the new type.** $\mathrm{Rec}(D, x)$ says that $D$ may be the type of an argument
that uses the new type. $D$ is such a use, or a type of functions whose values are in it:

| $D$ | $\mathrm{Rec}(D, x)$ |
|---|---|
| $(\Pi y : E.\ F)$ | $\sim\negthinspace \mathrm{Free}(x, E) \curlywedge y \ne x \curlywedge \mathrm{Rec}(F, x)$ |
| any other form | $\mathrm{Goal}(D, x)$ |

**Constructor types.** $\mathrm{Con}(C, x)$ says that $C$ may be the type of a constructor:

| $C$ | $\mathrm{Con}(C, x)$ |
|---|---|
| $(\Pi y : D.\ E)$ | $y \ne x \curlywedge \mathrm{Con}(E, x) \curlywedge (\sim\negthinspace \mathrm{Free}(x, D) \curlyvee \mathrm{Rec}(D, x) \curlywedge \sim\negthinspace \mathrm{Free}(y, E))$ |
| any other form | $\mathrm{Goal}(C, x)$ |

An argument whose type fulfills $\mathrm{Rec}(D, x)$ is called a *recursive argument*. Its type
contains $x,$ and the types of the other arguments do not. The last condition says that nothing
after a recursive argument depends on it.

**Lists.** $\mathrm{List}(B, x)$ says that $B$ is a list of constructor types:

| $B$ | $\mathrm{List}(B, x)$ |
|---|---|
| $\mathsf U_i$ | $i = 0$ |
| $(\Pi y : C.\ D)$ | $\mathrm{Con}(C, x) \curlywedge \sim\negthinspace \mathrm{Free}(y, D) \curlywedge \mathrm{List}(D, x)$ |

In the last table, $y$ may be $x.$ If it is, then $x$ is not free in $D,$ so $D$ has no entries. This
occurs in the example of §6, because the arrows of §2.2 choose the name $y$ themselves.

All these statements are decidable, by Lemmas 1.4 and 1.5. So a computer can check them, and so can
a reader who compares signs.

### 3.2 Examples

In the table, $A$ is a variable or expression for a type in $\mathsf U_0,$ and $\mathsf{zero}$ and
$\mathsf{succ}$ are the constructors of $N.$

| Type | Definition | Constructors |
|---|---|---|
| the empty type | $\mu x : \mathsf U_0.\ \mathsf U_0$ | none |
| truth values | $\mu x : \mathsf U_0.\ x \mid x$ | two elements |
| lists of elements of $A$ | $\mu x : \mathsf U_0.\ x \mid A \to x \to x$ | the empty list; adding an element |
| lists of $n$ elements of $A,$ for each $n$ | $\mu x : N \to \mathsf U_0.\ x\ \mathsf{zero} \mid \Pi n : N.\ A \to x\ n \to x\ (\mathsf{succ}\ n)$ | the same, with the length |
| equality with $a,$ for each $b$ in $A$ | $\mu x : A \to \mathsf U_0.\ x\ a,$ with the only constructor type $x\ a$ | that $a$ is equal to $a$ |
| pairs of an $a$ in $A$ and an element of $F\ a,$ where $F : A \to \mathsf U_0$ | $\mu x : \mathsf U_0.\ \Pi a : A.\ F\ a \to x,$ with this only constructor type | the pair |
| trees with one branch for each number | $\mu x : \mathsf U_0.\ x \mid (N \to x) \to x$ | a leaf; a node with the function that gives its branches |

- In the fourth and fifth row, $x$ stands for a family of types, one for each $n$ or $b.$ These
  expressions are called *indices*. They may differ from constructor to constructor. $A$ and $a$ are
  *parameters*: they are the same in the whole definition.
- In the last row, the argument $N \to x$ is recursive. It is a function whose values are in the new
  type.

**The formulas and derivations of a logic** are defined in the same way. In the example of
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md) §2.3, the
derivations are a family with two indices, the context and the formula. Each rule of the logic is a
constructor.

### 3.3 What is not allowed, and why

| Expression | What fails |
|---|---|
| $\mu x : \mathsf U_0.\ x \mid (x \to A) \to x$ | In $x \to A,$ the new type is the type of an argument of a function. |
| $\mu x : \mathsf U_0.\ x \mid ((x \to A) \to A) \to x$ | the same, one level deeper |
| $\mu x : \mathsf U_0.\ x \mid F\ x \to x$ | $x$ is an argument of $F.$ |
| $\mu x : \mathsf U_0.\ x \mid \Pi z : \mathsf U_0.\ z \to x$ | The conditions of §3.1 are fulfilled. But the second constructor type is in $\mathsf U_1,$ and not in $\mathsf U_0,$ which a rule requires (§6). |

**The first row** would make every type have an element. Let $E$ be any type in $\mathsf U_0,$ and
let $D$ be the type whose only constructor type is $(x \to E) \to x.$ Its constructor $c$ is a
function from $D \to E$ to $D.$ Its recursor would give a function $\mathsf{out}$ from $D$ to
$D \to E$ that takes $c\ f$ to $f.$ Now consider:

1. $w = \lambda d : D.\ \mathsf{out}\ d\ d.$ This is a function from $D$ to $E.$
2. $c\ w$ is an element of $D.$
3. $w\ (c\ w)$ is an element of $E.$

So even the empty type would have an element.

**The second and third row.** Whether such definitions do harm depends on the case. For example, if
$F\ x$ is the type of lists of elements of $x,$ the third row would be harmless. Lean allows this.
The form leaves out all of them, because the conditions are then simpler and the recursor has one
description.

**The last row** would put a type into $\mathsf U_0$ whose elements contain every type of
$\mathsf U_0.$ The paradox mentioned in §3.2.2 can then be written down [4]. The definition is
allowed with $\mathsf U_1$ in place of the first $\mathsf U_0.$

**Two types at the same time.** Two types that need each other, such as terms and lists of terms,
cannot be defined together. They can be written as one family over a type with two elements: one
index gives the terms, and the other the lists of terms. Chapter 18 will need this for function
symbols with several arguments.

## 4. The type of the recursor

The type of $(\mathsf r_k\ M)$ is calculated from $M$ by functions that are defined by recursion on
expressions.

**New names.** In these functions, a bound variable must not have the name of a variable that is
already used. So each equation for $(\Pi y : D.\ E)$ begins in the same way: $z$ is the new variable
(Definition 2.3) for the string that consists of all arguments of the function, and $E'$ is
$E\langle z/y \rangle.$ By Lemma 2.5, $E'$ has the length of $E,$ so Lemma 2.3 allows the equation.

**Letters.** $M$ is $(\mu x : A.\ B).$ $p$ is an expression that takes the place of the function to
be defined. $e$ is an expression that is applied to one more variable at each step. $w$ is a list of
expressions.

### 4.1 One constructor

**The hypothesis for a recursive argument.** $\mathrm{hyp}(D, x, p, e)$ is the type of the
induction hypothesis for an argument $e$ of the type $D$:

| $D$ | $\mathrm{hyp}(D, x, p, e)$ |
|---|---|
| $\mathrm{Goal}(D, x)$ | $(D[p/x]\ e)$ |
| $(\Pi y : D_1.\ E)$ | $(\Pi z : D_1.\ \mathrm{hyp}(E', x, p, (e\ z)))$ |

For example, if $D$ is $x\ n,$ the value is $p\ n\ e.$ If $D$ is $N \to x,$ it is
$\Pi z : N.\ p\ (e\ z).$

**The case of a constructor.** $\mathrm{case}(C, x, M, p, e, w)$ is the type of what has to be given
for a constructor with the type $C.$ The list $w$ collects the hypotheses. If it is
$D_1 :: (D_2 :: \varepsilon),$ then $\mathrm{arrows}(w, E)$ is $D_1 \to (D_2 \to E)$:

$$\mathrm{arrows}(\varepsilon, E) = E \qquad\qquad \mathrm{arrows}(D :: w, E) = (D \to \mathrm{arrows}(w, E))$$

| $C$ | $\mathrm{case}(C, x, M, p, e, w)$ |
|---|---|
| $\mathrm{Goal}(C, x)$ | $\mathrm{arrows}(w, (C[p/x]\ e))$ |
| $(\Pi y : D.\ E),$ and $x$ is not free in $D$ | $(\Pi z : D.\ \mathrm{case}(E', x, M, p, (e\ z), w))$ |
| $(\Pi y : D.\ E),$ and $x$ is free in $D$ | $(\Pi z : D[M/x].\ \mathrm{case}(E', x, M, p, (e\ z), w\ \mathrm{hyp}(D, x, p, z)))$ |

So first come all arguments of the constructor, and then one hypothesis for each recursive argument.
This is the order of Lean.

**Example.** For the second constructor of $N,$ $C$ is $x \to x,$ and $e$ is $\mathsf{succ}$:

| Step | Value | Reason |
|---|---|---|
| 1 | $\Pi n : N.\ \mathrm{case}(x, x, N, p, \mathsf{succ}\ n, \mathrm{hyp}(x, x, p, n))$ | third row, with $n$ for $z$ |
| 2 | $\mathrm{hyp}(x, x, p, n) = p\ n$ | first row of $\mathrm{hyp}$ |
| 3 | $\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)$ | first row, from 1 and 2 |

### 4.2 The whole type

**The types of** $p$ **and of the result.** They are calculated from $A$:

| $A$ | $\mathrm{motive}(A, e, k)$ | $\mathrm{final}(A, e, p)$ |
|---|---|---|
| $\mathsf U_i$ | $(e \to \mathsf U_k)$ | $(\Pi z : e.\ (p\ z)),$ where $z$ is the new variable for $e\ p$ |
| $(\Pi y : D.\ E)$ | $(\Pi z : D.\ \mathrm{motive}(E', (e\ z), k))$ | $(\Pi z : D.\ \mathrm{final}(E', (e\ z), (p\ z)))$ |

**All cases.** $\mathrm{cases}(B, j, x, M, p, F)$ puts the case of each entry of $B$ before the
expression $F.$ The first entry has the number $j$:

| $B$ | $\mathrm{cases}(B, j, x, M, p, F)$ |
|---|---|
| $\mathsf U_0$ | $F$ |
| $(\Pi y : C.\ D)$ | $(\mathrm{case}(C, x, M, p, (\mathsf c_j\ M), \varepsilon) \to \mathrm{cases}(D, j + 1, x, M, p, F))$ |

**Definition (type of the recursor).** Let $M$ be $(\mu x : A.\ B),$ and let $z$ be the new variable
for $M.$ Then:

$$\mathrm{rectype}(M, k) = (\Pi z : \mathrm{motive}(A, M, k).\ \mathrm{cases}(B, 0, x, M, z, \mathrm{final}(A, M, z)))$$

**Example.** The table shows the type of the recursor for three definitions of §3.2. The names of
the bound variables are changed, so that the types are easier to read. $L$
is the family of the lists of $n$ elements of $A,$ and $T$ is the type of trees in §3.2.

| Type | $\mathrm{rectype}(M, k)$ |
|---|---|
| $N$ | $\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$ |
| $L$ | $\Pi p : (\Pi n : N.\ L\ n \to \mathsf U_k).\ p\ \mathsf{zero}\ \mathsf{nil} \to (\Pi n : N.\ \Pi a : A.\ \Pi v : L\ n.\ p\ n\ v \to p\ (\mathsf{succ}\ n)\ (\mathsf{cons}\ n\ a\ v)) \to \Pi n : N.\ \Pi v : L\ n.\ p\ n\ v$ |
| $T$ | $\Pi p : T \to \mathsf U_k.\ p\ \mathsf{leaf} \to (\Pi h : N \to T.\ (\Pi n : N.\ p\ (h\ n)) \to p\ (\mathsf{node}\ h)) \to \Pi t : T.\ p\ t$ |

## 5. Computation

The recursor of $N$ has these two equations, where $R$ is $\mathsf r_k\ N\ p\ f\ g$:

$$R\ \mathsf{zero} \equiv f \qquad\qquad R\ (\mathsf{succ}\ n) \equiv g\ n\ (R\ n)$$

In general, there is one equation for each constructor. This section describes it for the
constructor with the number $j.$ Its arguments are the entries of a list $w.$

**Applying to a list.** $\mathrm{app}(e, w)$ is $e,$ applied to the entries of $w$ one after the
other:

$$\mathrm{app}(e, \varepsilon) = e \qquad\qquad \mathrm{app}(e, a :: w) = \mathrm{app}((e\ a), w)$$

**The type after the arguments.** $\mathrm{dom}(C)$ and $\mathrm{inst}(C, a)$ are the type of the
first argument, and what remains when $a$ is given for it. For $(\Pi y : D.\ E),$ they are $D$ and
$E[a/y],$ and $\mathsf U_0$ for all other forms. $\mathrm{goal}(C, w)$ is what remains after all
arguments in $w$:

$$\mathrm{goal}(C, \varepsilon) = C \qquad\qquad \mathrm{goal}(C, a :: w) = \mathrm{goal}(\mathrm{inst}(C, a), w)$$

**The recursive calls.** $\mathrm{call}(D, x, R, e)$ is the value of $R$ for a recursive argument
$e$ of the type $D.$ If $D$ is a type of functions, it is the function that gives the value of $R$
for each value of $e$:

| $D$ | $\mathrm{call}(D, x, R, e)$ |
|---|---|
| $\mathrm{Goal}(D, x)$ | $(D[R/x]\ e)$ |
| $(\Pi y : D_1.\ E)$ | $(\lambda z : D_1.\ \mathrm{call}(E', x, R, (e\ z)))$ |

$\mathrm{calls}(C, x, R, w)$ is the list of the recursive calls for all recursive arguments. It is
defined by recursion on $w.$ $\mathrm{calls}(C, x, R, \varepsilon)$ is $\varepsilon,$ and for
$a :: w$:

| Condition | $\mathrm{calls}(C, x, R, a :: w)$ |
|---|---|
| $x$ is not free in $\mathrm{dom}(C)$ | $\mathrm{calls}(\mathrm{inst}(C, a), x, R, w)$ |
| otherwise | $\mathrm{call}(\mathrm{dom}(C), x, R, a) :: \mathrm{calls}(\mathrm{inst}(C, a), x, R, w)$ |

**Definition (computation step).** Let $M$ be $(\mu x : A.\ B),$ and let $u$ be a list with
$\mathrm{number}(B)$ entries, one for each constructor. Let $j$ be smaller than
$\mathrm{number}(B),$ and $f$ the entry with the number $j$ of $u.$ Let $C$ be $\mathrm{con}(B, j),$
and $G$ be $\mathrm{goal}(C, w),$ and $R$ be $\mathrm{app}((\mathsf r_k\ M), p :: u).$ There are two
conditions:

1. $\mathrm{Goal}(G, x).$ This fails if $w$ has fewer or more entries than the constructor has arguments.
2. $x$ does not occur in $p,$ $u$ or $w.$

Then the expression on the left ***computes to*** the one on the right:

$$(G[R/x]\ \mathrm{app}((\mathsf c_j\ M), w)) \qquad\qquad \mathrm{app}(\mathrm{app}(f, w), \mathrm{calls}(C, x, R, w))$$

- $G$ is $x$ with the indices of the constructed element. So $G[R/x]$ is $R$ with these indices.
- The right side is $f,$ applied first to the arguments of the constructor, and then to the
  recursive calls. This is the order of $\mathrm{case}.$
- Condition 2 can always be fulfilled by renaming $x$ in $M.$ Without it, $R$ would also be put for
  a free variable of $w$ that has the same name.

**Example.** For the lists $L$ and the constructor $\mathsf{cons},$ $w$ consists of $n,$ $a$ and
$v.$ $C$ is $\Pi n : N.\ A \to x\ n \to x\ (\mathsf{succ}\ n).$

| Part | Value |
|---|---|
| $G$ | $x\ (\mathsf{succ}\ n)$ |
| left side | $R\ (\mathsf{succ}\ n)\ (\mathsf{cons}\ n\ a\ v)$ |
| recursive calls | only one, for $v,$ whose type is $x\ n$: $R\ n\ v$ |
| right side | $f\ n\ a\ v\ (R\ n\ v)$ |

For the trees $T$ and $\mathsf{node}\ h,$ the recursive call is $\lambda n : N.\ R\ (h\ n).$

## 6. The rules

In the rules, $M$ is $(\mu x : A.\ B),$ and $M'$ is $(\mu x : A'.\ B').$

| Rule | Premises | Conclusion |
|---|---|---|
| Inductive type | $\Gamma \vdash A : \mathsf U_l,$ and $\Gamma, x : A \vdash \mathrm{con}(B, j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where $\mathrm{Kind}(A, i)$ and $\mathrm{List}(B, x)$ | $\Gamma \vdash M : A$ |
| Constructor | $\Gamma \vdash M : A,$ where $j < \mathrm{number}(B)$ | $\Gamma \vdash (\mathsf c_j\ M) : \mathrm{con}(B, j)[M/x]$ |
| Recursor | $\Gamma \vdash M : A$ | $\Gamma \vdash (\mathsf r_k\ M) : \mathrm{rectype}(M, k)$ |
| Computation of recursors | $\Gamma \vdash e : D,$ where $e$ computes to $e'$ | $\Gamma \vdash e \equiv e' : D$ |
| Renaming in inductive types | $\Gamma \vdash M : D,$ and $z$ does not occur in $B$ | $\Gamma \vdash M \equiv (\mu z : A.\ B\langle z/x \rangle) : D$ |
| Equal inductive types | $\Gamma \vdash M : A$ and $\Gamma \vdash M' : A'$ and $\Gamma \vdash A \equiv A' : \mathsf U_l,$ and $\Gamma, x : A \vdash \mathrm{con}(B, j) \equiv \mathrm{con}(B', j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where $\mathrm{Kind}(A, i)$ and $\mathrm{number}(B) = \mathrm{number}(B')$ | $\Gamma \vdash M \equiv M' : A$ |
| Equal constructors | $\Gamma \vdash (\mathsf c_j\ M) : D$ and $\Gamma \vdash M \equiv M' : A$ | $\Gamma \vdash (\mathsf c_j\ M) \equiv (\mathsf c_j\ M') : D$ |
| Equal recursors | $\Gamma \vdash (\mathsf r_k\ M) : D$ and $\Gamma \vdash M \equiv M' : A$ | $\Gamma \vdash (\mathsf r_k\ M) \equiv (\mathsf r_k\ M') : D$ |

- *Inductive type.* The universe of the constructor types is the one to which the new type belongs.
  This excludes the last row of the table in §3.3. The universe of an index does not matter.
- *Recursor.* $k$ can be any number. So types, too, can be defined by recursion, as the meaning of a
  formula is in [proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md)
  §2.3.
- *Uniqueness.* There is no rule that says that every pair is the pair of its parts, or that a
  function on $N$ with the two equations is the one given by the recursor. Such statements are
  proved with the type of equalities, as far as they can be proved.

The trial has 22 rules. With these eight, $\mathbf T$ has 30, and no more are added later.

**Example.** The derivation of $N : \mathsf U_0$ and of its constructors has ten steps. Here,
$\mathsf v_0$ is the bound variable $x$ of $N,$ and $\mathsf v_0 \to \mathsf v_0$ stands for
$\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0$:

1. $\cdot\ \mathsf{ctx}$ [Empty context].
2. $\vdash \mathsf U_0 : \mathsf U_1$ [Universe, from 1].
3. $\mathsf v_0 : \mathsf U_0\ \mathsf{ctx}$ [Declaration, from 2].
4. $\mathsf v_0 : \mathsf U_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 3].
5. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0\ \mathsf{ctx}$ [Declaration, from 4].
6. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 5].
7. $\mathsf v_0 : \mathsf U_0 \vdash \mathsf v_0 \to \mathsf v_0 : \mathsf U_0$ [Function type, from 4 and 6].
8. $\vdash N : \mathsf U_0$ [Inductive type, from 2, 4 and 7].
9. $\vdash (\mathsf c_0\ N) : N$ [Constructor, from 8].
10. $\vdash (\mathsf c_1\ N) : (\Pi \mathsf v_1 : N.\ N)$ [Constructor, from 8].

## 7. What changes in the book

| Place | Change |
|---|---|
| §1.1.1 | The sign $\mu,$ and the signs $\mathsf c_k$ and $\mathsf r_k.$ There are then ten signs without a number, and four families with one. |
| §1.1.5.1, §1.3.2 | The given statements about signs, the statement $\mathrm{Plain}(p),$ and the numbers of the function $\mathrm{class}$ are extended. |
| §2.3 | Definition 2.1 has eight forms in place of five. |
| §2.4 to §2.7 | Every definition and proof by recursion or induction on expressions gets the new forms. $\mathsf c_j$ and $\mathsf r_k$ are treated like $\mathsf U_i,$ and $\mu$ like $\Pi.$ So the proofs only grow by "the same steps with $\mu$ for $\Pi$". In Lemma 2.2, there are 28 pairs of forms in place of 10. |
| Chapter 3 | Nothing in the rules. The text says that three forms are used only later. |
| Chapters 4 to 8 | Each type is introduced with its own rules, as planned: its type, its constructors, its recursor and the equations. The names $N,$ $\mathsf{zero}$ and so on are said to stand for expressions that chapter 9 gives. |
| Chapter 9 | The content of §2 to §6 above. It shows that the rules of the earlier types are cases of the general rules. |

The new forms have to be in chapter 2 from the beginning. Otherwise, unique reading and
substitution would have to be proved a second time in chapter 9.

## 8. Comparison with Lean, and other possibilities

### 8.1 Lean

- *Every definition of this form can be written in Lean* as an `inductive` with the same
  constructors. Free variables become its parameters. Lean's recursor then has the same type, and
  the same equations by `rfl`. This was tested for 19 definitions (§9).
- *Lean allows more*: several types at the same time, the new type as an argument of another
  inductive type, and parameters that are found automatically. It also has equations that
  $\mathbf T$ lacks, for example for pairs.
- *One point goes the other way.* Two definitions with the same signs are one type here, and two
  types in Lean. A proof that uses this would not pass Lean. The book gives each type one name and
  one definition, so this case does not come up. If it does, Lean finds it.

### 8.2 Other possibilities

| Possibility | For it | Against it |
|---|---|---|
| **The proposed form** | The rules and the judgments stay as they are. A definition is an expression, and a name is an abbreviation. Parameters come for free. | The full expressions are long. Types with the same definition are equal. |
| **A list of definitions,** as in Lean. Each definition adds new signs for the type, its constructors and its recursor, and every judgment names the list. | It is closer to Lean. Expressions stay short without abbreviations. | A second kind of context, with its own rules. Every rule and derivation carries it. Parameters need their own treatment. §0.3.3 would have to say that definitions add to the theory. |
| **A fixed list of types** from which the others are built, with trees as the main one. | The rules are few and short. | Decision 5 excludes it. Also, the usual equations for $N,$ if it is built from trees, need a statement about functions that $\mathbf T$ does not prove. |

The proposed form is not new. An early form of the theory behind Coq, now called Rocq, wrote
inductive types as expressions in a similar way [2], and the conditions are close to those of
Dybjer's inductive families [1].

## 9. What was checked

A program carries out the functions of §2 to §5 exactly as they are defined here. It is not part of
the repository.

- *Against Lean.* The program was given 19 definitions, and wrote each of them as an `inductive`,
  with the recursor types and the equations that it had calculated. The definitions are $N$ and
  those of §3.2, the type with one element, sums, formulas, contexts and derivations of a small
  logic, an inductive definition of well-founded relations, a type in $\mathsf U_1,$ and three that
  test clashing names of bound variables and other combinations. Lean accepted all 104 tests: for
  each definition and for $k = 0$ and $k = 1,$ the type of the recursor, and the equation of each
  constructor.
- *Controls.* Lean refused a wrong recursor type and a wrong equation. It also refused the
  definitions in the first, second and last row of §3.3, with the reasons given there. The program
  refuses the first three rows.
- *Names.* In 114 comparisons, the equations and types stayed correct when expressions with clashing
  variable names were put for letters.
- *The element of every type* in §3.3 was written in Lean, with the constructor and the recursor as
  assumptions.
- *The derivation in §6.* The program confirms that $N$ fulfills the conditions, and that steps 9
  and 10 have the right types. The other steps were compared with the rules by reading.
- *Not checked:* the rules in §6 about renaming and equality. That $\mathbf T$ with these rules is
  consistent is cited in chapter 10, as decided. The exact source for this form still has to be
  found.

## 10. Decisions

1. *A definition is an expression* (§1). The other possibility is a list of definitions as in Lean
   (§8.2). I recommend the expression, because the judgments and the rules for functions stay as
   they are.
2. *The list of constructor types is written with arrows* (§2.2). The other possibility is a form of
   its own for lists, with one or two more signs. It would be more natural to read without the
   abbreviation, but every proof in chapter 2 would get more cases. I recommend the arrows, because
   the abbreviation $\mid$ hides them.
3. *The new forms are added to chapters 1 and 2 now* (§7), and explained only in chapter 9. I
   recommend this, because otherwise the proofs of chapter 2 have to be repeated.

If these are accepted, the next step is to change chapters 1 and 2 of the trial accordingly.

## 11. Sources

I have read only abstracts and summaries of these works, found by a web search. What is said about
them has to be checked before a chapter uses it.

1. P. Dybjer, [Inductive families](https://link.springer.com/doi/10.1007/BF01211308), *Formal
   Aspects of Computing* 6 (1994), 440–465.
2. C. Paulin-Mohring, [Inductive definitions in the system Coq: rules and
   properties](https://www.doi.org/10.1007/BFB0037116), TLCA 1993. That it writes inductive types as
   expressions is from memory.
3. T. Coquand and C. Paulin, "Inductively defined types", COLOG-88.
4. Y. Huang and J. Yallop, [Defunctionalization with dependent
   types](https://arxiv.org/pdf/2304.04574), 2023, on the paradoxes that arise without the two
   conditions of §3.3. 