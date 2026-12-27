# Proposal: the general form of inductive definitions

**The purpose.** The theory $\mathbf T$ of the book is to have a general form of inductive
definitions: one form in which types such as the numbers, lists, formulas and derivations can all be
defined. This was decided in
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md) §8, decision 5.
This document proposes the exact form. The author has to make three decisions about it (§10).

**What is already decided.** [design.md](design.md) §2.3 fixes these points:

- A definition may define a single type, or a family of types, such as the lists of $n$ elements for
  each number $n.$
- Each definition defines one type or one family. Several definitions that need each other are not
  allowed.
- Each type has constructors and one recursor. §1.1 and §1.3 explain these words.

**References.** The *trial* is the draft of the first chapters of the book: [chapter
0](trial-type-theory-first-ch0-20261224.md), [chapter 1](trial-type-theory-first-ch1-20261223.md),
and [chapters 2 and 3](trial-type-theory-first-20261223.md). "Trial §2.5" is a section of the trial.
All its definitions and lemmas, such as Lemma 2.3, are cited by their numbers alone, because this
document has no numbered definitions and lemmas of its own. A section number alone, such as §2.2, is
a section of this document. "Chapter 9" is a chapter of the book.

**Contents.**

- *The idea* (§1), with the natural numbers as the example;
- *New expressions* (§2);
- *Which definitions are allowed* (§3), and why;
- *The type of the recursor* (§4);
- *The equations of the recursor* (§5);
- *The rules* (§6);
- *What changes in the book* (§7);
- *Comparison with Lean, and other possibilities* (§8);
- *What was checked* (§9);
- *Decisions* (§10);
- *Sources* (§11).

**Which parts the decisions need.** Decision 1 needs §1 and §8.2, decision 2 needs §2.2, and
decision 3 needs §7. The exact definitions in §3 to §6 can be left for later.

## 1. The idea

This section explains the idea, mostly with one example, the natural numbers. It has four parts:

- *What an inductive type is* (§1.1);
- *The notation* (§1.2);
- *The rule of recursion* (§1.3);
- *Consequences* (§1.4).

### 1.1 What an inductive type is

This section explains what inductive types are meant to be. All types and functions in it are types
and functions of $\mathbf T.$ The explanation is informal: it speaks about what the expressions of
$\mathbf T$ stand for, and about all types and all functions. So it is not finitary. No rule and no
proof of this document rests on it. §5.3 takes over only the form of the equations, and states them
for expressions of $\mathbf T.$ The finitary definition is at the end of the section.

**Constructors.** The definition of an inductive type introduces a new type together with its
***constructors***. Each constructor is an element of the new type, or a function whose values are
elements of the new type. For example, the definition of the type $N$ of the numbers introduces $N$
and two constructors:

- $\mathsf{zero},$ which is an element of $N;$
- $\mathsf{succ},$ which is a function from $N$ to $N.$ It takes each number to the next one.

The definition says how many constructors there are, and which type each of them has. It says
nothing else about them.

Only what the definition of a type introduces is called a constructor of this type. For example, the
function that adds 2 is also a function from $N$ to $N,$ but it is not a constructor of $N.$

**The idea.** A function $R$ on the numbers can be defined by two equations: one for
$R\ \mathsf{zero},$ and one that calculates $R\ (\mathsf{succ}\ n)$ from $n$ and $R\ n.$ Exactly one
function satisfies both equations, for two reasons:

- *The equations determine* $R\ n$ *for every number* $n,$ because every number is reached from
  $\mathsf{zero}$ by applying $\mathsf{succ}$ some number of times.
- *The equations never contradict each other,* because no number is reached in two ways:
  $\mathsf{zero}$ is not a successor, and $\mathsf{succ}\ m$ is equal to $\mathsf{succ}\ n$ only if
  $m$ is equal to $n.$

Defining a function by two such equations is definition by recursion, as in chapter 1 (trial
§1.1.3.4). An inductive type is meant to be a type on which functions can be defined by recursion,
with one equation for each constructor. The following definitions make this exact. They are stated
for any elements and functions, and not only for constructors, so that we can also ask whether other
equations define a function.

**What is meant by a list here.** Let $M$ be a type. In the rest of this section, a *list for* $M$
consists of finitely many expressions in a certain order, each of which stands for an element of $M$
or for a function with values in $M.$ For example, $\mathsf{zero}, \mathsf{succ}$ is a list for $N.$

- It is a list in the Description (trial §1.1.1). There, all entries of a list must be of the same
  kind. This condition is fulfilled, because all entries are expressions, that is, strings of signs.
- It is not a list in $\mathbf T.$ The entries of a list in $\mathbf T$ are elements of one type
  $A,$ and $\mathsf{zero}$ and $\mathsf{succ}$ have the different types $N$ and $N \to N.$

**Recursive definitions.** Let $M$ and $P$ be types, and let a list for $M$ be given. A ***recursive
definition*** of a function $R$ from $M$ to $P$ with this list consists of the following, for each
entry $c$ of the list:

- If $c$ has no arguments: an element $b$ of $P,$ and the equation $R\ c = b.$
- If $c$ has arguments: a function $g$ with values in $P$ and with the arguments listed below,
  together with the equation that says that the value of $R$ for the element given by $c$ is the
  value of $g$ for its arguments. The arguments of $g$ are:
  - each argument of $c;$
  - $R\ m,$ for each argument $m$ of $c$ that is an element of $M;$
  - $R \circ h,$ for each argument $h$ of $c$ that is a function with values in $M$ (in addition to
    $h$ itself, which is an argument of $g$ by the first item, because the value of $R$ may depend
    on $h$ and not only on $R \circ h$).

**Example (an equation).** Let $c$ have three arguments: an element $a$ of another type, an element
$m$ of $M,$ and a function $h$ with values in $M.$ Then the equation for $c$ is:

$$R\ (c\ a\ m\ h) = g\ a\ m\ h\ (R\ m)\ (R \circ h)$$

**Remark (arguments that are left out).** If the value of $g$ does not depend on some of its
arguments, these arguments may be left out when the equation is written. For example, the function
that doubles a number has the equation
$R\ (\mathsf{succ}\ n) = \mathsf{succ}\ (\mathsf{succ}\ (R\ n)).$ Its right side is $g'\ (R\ n),$
where $g'$ is the function that adds 2. In full, it is $g\ n\ (R\ n),$ where
$g$ is the function with $g\ n\ r = g'\ r.$

**Inductive with a list.** We say that $M$ is ***inductive with*** a list for $M$ if the following
holds: for every type $P,$ every recursive definition of a function from $M$ to $P$ with this list
is satisfied by exactly one function.

**What an inductive type is meant to be.** An inductive type is meant to be inductive with the list
of its constructors. This has to be proved, as for any other list. The difference is in what has to
be done:

- *For the constructors,* there is one proof for all inductive types. It is the proof of the theorem
  in §5.3. That there is a function which satisfies the equations follows directly from the rules of
  $\mathbf T$ for recursion, which are chosen for this purpose. That there is only one is proved by
  induction. If an argument of a constructor is a function with values in the new type, as for the
  trees below, this second part needs a supposition, which is stated there.
- *For any other list for* $M,$ there is no general theorem. Some lists have the property and others
  do not, as the examples below show. So each list needs its own proof or counterexample.

**Example (recursive definitions with the constructors).** The table shows the form of the equations
for four types. The letters $b$ and $b'$ stand for elements of $P,$ and $g$ stands for a function
with values in $P$:

| Type | Constructors | Equations |
|---|---|---|
| truth values | $\mathsf{yes}$ and $\mathsf{no}$ | $R\ \mathsf{yes} = b$ and $R\ \mathsf{no} = b'$ |
| numbers | $\mathsf{zero}$ and $\mathsf{succ}$ | $R\ \mathsf{zero} = b$ and $R\ (\mathsf{succ}\ n) = g\ n\ (R\ n)$ |
| lists of elements of $A$ | $\mathsf{nil},$ the empty list, and $\mathsf{cons},$ which adds an element $a$ of $A$ to a list $v$ | $R\ \mathsf{nil} = b$ and $R\ (\mathsf{cons}\ a\ v) = g\ a\ v\ (R\ v)$ |
| trees in which each node, except the leaves, has infinitely many branches, one for each number | $\mathsf{leaf},$ the tree without branches, and $\mathsf{node},$ which forms a tree from a function $h$ from $N$ to the trees. The branches of $\mathsf{node}\ h$ are $h\ 0,$ $h\ 1,$ $h\ 2$ and so on. | $R\ \mathsf{leaf} = b$ and $R\ (\mathsf{node}\ h) = g\ h\ (R \circ h)$ |

**Remarks on the trees.**

- *Why this example is used.* It is the simplest one in which an argument of a constructor is a
  function with values in the new type. If each node had two branches, $\mathsf{node}$ would have
  two trees $s$ and $t$ as arguments, and the equation would be
  $R\ (\mathsf{node}\ s\ t) = g\ s\ t\ (R\ s)\ (R\ t),$ without a composition.
- *The trees are still given by finite expressions.* The infinitely many branches of
  $\mathsf{node}\ h$ are not listed. They are the values of the function $h,$ and $h$ is one
  expression.
- *Every path ends.* From any tree, one can go to one of its branches, then to a branch of this
  branch, and so on. Each such path reaches a $\mathsf{leaf}$ after finitely many steps, although
  there may be no number that limits the length of all paths of a tree.

**Example (other lists for the numbers).** The number 1 is $\mathsf{succ}\ \mathsf{zero},$ and the
function that adds 2 takes $n$ to $\mathsf{succ}\ (\mathsf{succ}\ n).$ The first row is about the
constructors of $N.$ The other rows are about other lists for $N$:

| List | Is $N$ inductive with this list? |
|---|---|
| $\mathsf{zero}$ and $\mathsf{succ}$ | Yes, by the theorem in §5.3, because these are the constructors of $N.$ |
| $\mathsf{zero},$ 1, and the function that adds 2 | Yes. Every number is reached in exactly one way: the even numbers from $\mathsf{zero},$ and the odd numbers from 1. |
| $\mathsf{zero},$ and the function that adds 2 | No. The odd numbers are not reached, so the equations do not determine the values for them. |
| $\mathsf{zero},$ 1, $\mathsf{succ},$ and the function that adds 2 | No. The number 1 is reached in two ways: as the entry 1, and by applying $\mathsf{succ}$ to $\mathsf{zero}.$ So the equations can require two different values for it. |

The second row needs a proof of its own. The result does not make 1 and the function that adds 2
constructors of $N.$

**Example (no function satisfies the equations).** Take the type with only one element
$\mathsf{star},$ and the list of $\mathsf{star}$ and the identity function. Consider the recursive
definition of a function $R$ to the numbers with the equations $R\ \mathsf{star} = \mathsf{zero}$
and $R\ (\mathsf{id}\ m) = \mathsf{succ}\ (R\ m),$ where $\mathsf{id}$ is the identity function:

1. $R\ \mathsf{star} = \mathsf{zero}$ [first equation].
2. $R\ \mathsf{star} = \mathsf{succ}\ (R\ \mathsf{star})$ [second equation, because
   $\mathsf{id}\ \mathsf{star}$ is $\mathsf{star}$].

No function satisfies both. The two entries of the list give the same element, and the equations
require different values for it. So the type is not inductive with this list.

**Example (two functions satisfy the equations).** Take the type whose elements are the even numbers
from 0 on, and all odd integers, also the negative ones. Take the list of 0 and the function that
adds 2. Consider the recursive definition of a function $R$ to the truth values with the equations
$R\ 0 = \mathsf{yes}$ and $R\ (n + 2) = R\ n.$ Two functions satisfy it:

- the function whose value is always $\mathsf{yes};$
- the function whose value is $\mathsf{yes}$ for even numbers, and $\mathsf{no}$ for odd numbers.

The odd numbers cannot be reached from 0 by adding 2, so the equations do not determine their values.
So this type is not inductive with this list either.

**Uniqueness of the type.** Let $M$ and $K$ be two inductive types whose constructors have the same
types, except that $K$ is in the place of $M.$ Then $M$ and $K$ are the same, except for the names
of their elements: the recursive definition that takes each constructor of $M$ to the corresponding
one of $K$ gives a function from $M$ to $K.$ In the same way, there is a function from $K$ to $M,$
and the two functions are inverse to each other. So we can speak of *the* inductive type for a given
list of constructor types.

**Not every list of constructor types is possible.** For some lists, an inductive type whose
constructors have the types in the list would lead to a contradiction. §3 says which lists are
allowed.

**Definition (inductive type).** An ***inductive type*** of $\mathbf T$ in a context $\Gamma$ is an
expression $M$ of the form $(\mu x : A.\ B)$ (§1.2) for which $\Gamma \vdash M : A$ can be derived
by the rule *Inductive type* (§6).

**The constructors belong to the expression.** $B$ is the list of the types of the constructors, and
the constructors themselves are written $(\mathsf c_0\ M),$ $(\mathsf c_1\ M)$ and so on (§1.2). So
the expression $M$ determines its constructors. A definition contains only their types. It cannot
say, for example, that a constructor adds 2.

**Why this definition is finitary.** It speaks only about strings of signs and derivations. What an
inductive type is meant to be is then expressed in two ways:

- The rules of §6 say how such expressions are used.
- The theorem of §5.3 shows that these rules do what is meant. For uniqueness, it needs a
  supposition if an argument of a constructor is a function with values in $M.$ From an expression
  $M,$ an expression $P$ and the expressions for a recursive definition, its proof constructs an
  expression for the function $R.$ So the theorem speaks about any given expressions, and not about
  the totality of all types and functions.

### 1.2 The notation

In Lean, the type of the numbers is defined as follows:

```lean
inductive N : Type where
  | zero : N
  | succ : N → N
```

The definition mentions $N$ itself in the types of the constructors. In $\mathbf T,$ the same type is
written as an expression, with a new sign $\mu$:

$$(\mu x : \mathsf U_0.\ x \mid x \to x)$$

The variable $x$ stands for the type that is being defined. So $x$ does here what the name $N$ does in
Lean:

| In Lean | In the expression | Read |
|---|---|---|
| `inductive N : Type` | $\mu x : \mathsf U_0.$ | the inductive type $x$ in $\mathsf U_0$ with these constructors: |
| `zero : N` | $x$ | an element of $x$ |
| | $\mid$ | and |
| `succ : N → N` | $x \to x$ | a function from $x$ to $x$ |

**Comparison with** $\lambda$ **and** $\Pi.$ All three signs are followed by a bound variable. With
$\lambda$ and $\Pi,$ the variable stands for any element of a type. With $\mu,$ the variable stands
for one thing: the type for which the whole expression stands.

**The constructors have numbers in place of names.** Let $N$ be a name for the expression above. Its
constructors are written $(\mathsf c_0\ N)$ and $(\mathsf c_1\ N),$ that is, constructor number 0 and
constructor number 1 of $N.$ We name them $\mathsf{zero}$ and $\mathsf{succ}.$ The type of a
constructor is found in the expression: the type with the number 1 is $x \to x,$ and with $N$ in place
of $x,$ this is $N \to N.$

**What the notation does not say.** The expression only lists the types of the constructors. That it
stands for the inductive type with these constructors is the meaning of the sign $\mu.$ The rule in
§1.3 gives the sign this meaning. In the same way, the sign $\lambda$ stands for functions only
because of the rules of chapter 3.

### 1.3 The rule of recursion

In $\mathbf T,$ a rule says that recursive definitions define functions. It differs from the
explanation in §1.1 in three points:

- *The type of the values may vary.* For each number $n,$ $R\ n$ is an element of a type $p\ n,$ and
  not of one fixed type $P.$ This makes proofs by induction possible, as shown below.
- *The equations hold by computation.* They are judgments with $\equiv.$
- *The rule says only that there is a function* $R.$ That there is only one can be proved. This is
  shown below for the numbers, and in §5.3 for all types of this kind.

**The rule, for the numbers.** Suppose that the following are given:

- for each number $n,$ a type $p\ n;$
- an element $b$ of $p\ \mathsf{zero};$
- for each number $n$ and each element $r$ of $p\ n,$ an element $g\ n\ r$ of $p\ (\mathsf{succ}\ n).$

Then there is a function $R$ whose value for each number $n$ is an element of $p\ n,$ and for which
these two equations hold:

$$R\ \mathsf{zero} \equiv b \qquad\qquad R\ (\mathsf{succ}\ n) \equiv g\ n\ (R\ n)$$

The function $R$ is written $\mathsf r_k\ N\ p\ b\ g.$ The new sign $\mathsf r_k$ is called the
***recursor***, and $k$ is the number of the universe to which the types $p\ n$ belong.

In §6, this rule appears as two rules. *Recursor* says that there is the function $R,$ and
*Computation of recursors* gives the equations. For $N,$ the type of the recursor is:

$$\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$$

**What follows from the rule.** All of the following can be proved in $\mathbf T$:

- *Induction.* Let $p\ n$ be a proposition about $n,$ understood as a type. Its elements are its
  proofs. So $b$ is a proof for $\mathsf{zero},$ and $g$ gives a proof for $\mathsf{succ}\ n$ from
  each proof for $n.$ By the rule, $R\ n$ is a proof for each $n.$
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

**Other inductive types.** The rule is similar for them, with one given element or function for each
constructor. §4 gives the types of what must be given, §5 the equations, and §6 the rules.

### 1.4 Consequences

- *A new type needs no new rule.* The general rules of §6 hold for all expressions with $\mu.$ To
  define a type, we write down such an expression, and usually give it a name (trial §2.5). So after
  chapter 9, where the general rules are introduced, the rules of $\mathbf T$ do not change any more.
- *No list of definitions is needed.* In Lean, the type of $\mathsf{succ}$ is found in a list of the
  definitions that have been made. Here, $\mathsf{succ}$ is only a name for
  $(\mathsf c_1\ N),$ and this expression contains the whole definition of $N.$
- *Parameters need no rules of their own.* A *parameter* is something on which a definition depends,
  such as the type $A$ in "lists of elements of $A$". The type of these lists is
  $(\mu x : \mathsf U_0.\ x \mid A \to x \to x),$ where $A$ is a free variable. The function
  $\lambda A : \mathsf U_0.\ (\mu x : \mathsf U_0.\ x \mid A \to x \to x)$ takes each type $A$ in
  $\mathsf U_0$ to the type of the lists of its elements.
- *Names do not belong to the type.* Two expressions that differ only in the names of bound
  variables stand for the same type. For example, a type of truth values and a type of two
  directions are both $(\mu x : \mathsf U_0.\ x \mid x).$ In Lean, two definitions always give two
  types.

**Families of types.** This section speaks only about a single type. The lists of $n$ elements, for
each number $n,$ are a family of types. A function on a family is also defined by one equation for
each constructor, but for all types of the family together: a list with $n + 1$ elements is built
from a list with $n$ elements, which belongs to another type of the family.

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
- $(\mathsf c_j\ M)$ and $(\mathsf r_k\ M)$ have the form $(a\ b)$ of an application. So they need no
  row of their own.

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
with at least one entry is $(\Pi y : C.\ D),$ where $C$ is the first constructor type, and $D$ is the
list of the others. Two functions read the list. $\mathrm{number}(B)$ is the number of its entries,
and $\mathrm{con}(B, j)$ is entry number $j,$ where the first entry has the number 0. They are defined
by recursion on expressions (Lemma 2.3):

| $B$ | $\mathrm{number}(B)$ | $\mathrm{con}(B, 0)$ | $\mathrm{con}(B, j + 1)$ |
|---|---|---|---|
| $(\Pi y : C.\ D)$ | $\mathrm{number}(D) + 1$ | $C$ | $\mathrm{con}(D, j)$ |
| any other form | 0 | $\mathsf U_0$ | $\mathsf U_0$ |

If $j$ is not smaller than $\mathrm{number}(B),$ there is no entry with this number. The value
$\mathsf U_0$ has no meaning then, and is never used.

## 3. Which definitions are allowed

Every string of the form $(\mu x : A.\ B)$ is an expression, but not every such expression stands
for a type. This section gives the conditions (§3.1), examples of what they allow (§3.2), and
examples of what they exclude, with the reasons (§3.3).

### 3.1 The conditions

Let $(\mu x : A.\ B)$ be the expression for which the conditions are stated. There are two conditions:
$\mathrm{Kind}(A, i)$ must be true for some number $i,$ and $\mathrm{List}(B, x)$ must be true. This
section defines these two statements, and three others that are used to define $\mathrm{List}(B, x).$

In the definitions, $i$ stands for any number, $x$ for any variable, and the other letters for any
expressions. All five statements are defined by recursion on expressions, as $\mathrm{Free}(x, e)$
is in Definition 2.4. If a table has no row for some form of expressions, the statement is false for
this form.

**What is defined.** $\mathrm{Kind}(A, i)$ says that $A$ is $\mathsf U_i,$ or the type of a family of
types in $\mathsf U_i$:

| $A$ | $\mathrm{Kind}(A, i)$ |
|---|---|
| $\mathsf U_j$ | $j = i$ |
| $(\Pi y : D.\ E)$ | $\mathrm{Kind}(E, i)$ |

For example, $\mathrm{Kind}(N \to \mathsf U_0, 0)$ is true.

**The new type itself.** $\mathrm{Goal}(C, x)$ says that $C$ is $x,$ or is $x$ applied to one or more
expressions in which $x$ is not free:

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
rest. The row says that a constructor has two kinds of arguments:

- *Ordinary arguments.* $x$ is not free in $D.$ So the type of the argument does not mention the new
  type.
- ***Recursive arguments.*** $\mathrm{Rec}(D, x)$ holds. Then $y$ must not be free in $E$: the
  types of the later arguments, and the type of the value, do not depend on a recursive argument.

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
| the type of the trees in which each node, except the leaves, has infinitely many branches, one for each number | $(\mu x : \mathsf U_0.\ x \mid (N \to x) \to x)$ | the tree without branches; the function that forms a tree from its branches |

- *Families and indices.* For the lists of $n$ elements, $x$ stands for the whole family, and $x\ n$
  for the type of the lists of $n$ elements. The argument $n$ of $x$ is called an ***index***. The
  index can be a different one in the type of each constructor: it is $\mathsf{zero}$ for the empty
  list, and $\mathsf{succ}\ n$ for a list to which an element was added. For the family of
  equalities, the index is $b.$
- *Parameters.* In the definition of the lists of $n$ elements, $A$ is a parameter (§1.4). It is the
  same in the whole definition. For the family of equalities, $A$ and $a$ are parameters.
- *Functions as recursive arguments.* For the trees, the branches are given by one function from $N$
  to the type of the trees. This function is a recursive argument, with the type $N \to x.$

**Formulas and derivations of a logic** can be defined in the same way. In
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md) §2.3, the
derivations of a small logic are a family with two indices, the context and the formula. Each rule of
the logic is a constructor.

### 3.3 What is not allowed, and why

In the table, $E$ is a type in $\mathsf U_0,$ and $F$ is a function from $\mathsf U_0$ to
$\mathsf U_0.$

| Name of the example | Expression | Why it is not allowed |
|---|---|---|
| Function on the new type | $(\mu x : \mathsf U_0.\ x \mid (x \to E) \to x)$ | An argument of the second constructor is a function *on* the new type. $\mathrm{Rec}(x \to E, x)$ is false. |
| Function on functions on the new type | $(\mu x : \mathsf U_0.\ x \mid ((x \to E) \to E) \to x)$ | The new type occurs in the type of an argument of a function. $\mathrm{Rec}((x \to E) \to E, x)$ is false. |
| New type as an argument | $(\mu x : \mathsf U_0.\ x \mid F\ x \to x)$ | $x$ is an argument of $F.$ $\mathrm{Rec}(F\ x, x)$ is false. |
| Universe too low | $(\mu x : \mathsf U_0.\ x \mid \Pi z : \mathsf U_0.\ z \to x)$ | The conditions of §3.1 are fulfilled. But the second constructor type belongs to $\mathsf U_1,$ and the rule *Inductive type* in §6 requires that it belongs to $\mathsf U_0.$ |

**Function on the new type.** If this were allowed, every type in $\mathsf U_0$ would have an element,
even the empty type. To see this, let $E$ be any type in $\mathsf U_0,$ and let $D$ be the type whose
only constructor type is $(x \to E) \to x.$ Its constructor $c$ is a function from $D \to E$ to $D.$
With a recursor for $D,$ a function $\mathsf{out}$ from $D$ to $D \to E$ could be defined for which
$\mathsf{out}\ (c\ f) \equiv f.$ Then:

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

For the numbers, §1.3 gives the type of the recursor:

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
| $p$ | the expression that gives the types of the values, as $p$ does in §1.3 |
| $k$ | the number of the universe to which these types belong |
| $j$ | the number of a constructor |
| $C$ | the type of a constructor, as it is listed in $B$ |
| $D$ | the type of an argument of a constructor, as it is listed in $B;$ in the first table of §4.3, the type of an index |
| $e$ | an expression. At each step of a calculation, it is applied to one more variable. |
| $w$ | in §4, a list of the types of induction hypotheses; in §5, a list of arguments of a constructor |

"As it is listed in $B$" means that the type contains $x$ where the new type is meant.

**New names.** The functions replace bound variables by new ones, so that no variable is confused with
another. An equation for the form $(\Pi y : D.\ E)$ uses these two abbreviations:

- $z$ is the new variable (Definition 2.3) for the following string: all arguments of the
  function that is being defined, written one after the other. For $\mathrm{hyp}(D, x, p, e),$ these
  are $D,$ $x,$ $p$ and $e.$ A list of expressions stands for its entries. Arguments that are numbers
  are left out.
- $E'$ is $E\langle z/y \rangle.$

By Lemma 2.5, $E'$ is an expression and has the same length as $E.$ So $E'$ is shorter than
$(\Pi y : D.\ E),$ and Lemma 2.3 allows the function to be applied to $E'$ in its own definition.

**Rows of the tables.** The first cell of a row gives a form of expressions, or a condition. If no row
applies, the value is $\mathsf U_0.$ This never happens if $\mathrm{Kind}(A, i)$ and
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

**Example (types of recursors).** The table shows the type of the recursor for three definitions of
§3.2. The bound variables have been renamed, so that the types are easier to read. The names stand
for the following:

- $L$ is the family of the lists of $n$ elements of $A,$ with the constructors $\mathsf{nil}$ and
  $\mathsf{cons}.$
- $T$ is the type of the trees, with the constructors $\mathsf{leaf}$ and $\mathsf{node}.$

| $M$ | $\mathrm{rectype}(M, k)$ |
|---|---|
| $N$ | $\Pi p : N \to \mathsf U_k.\ p\ \mathsf{zero} \to (\Pi n : N.\ p\ n \to p\ (\mathsf{succ}\ n)) \to \Pi n : N.\ p\ n$ |
| $L$ | $\Pi p : (\Pi n : N.\ L\ n \to \mathsf U_k).\ p\ \mathsf{zero}\ \mathsf{nil} \to (\Pi n : N.\ \Pi a : A.\ \Pi v : L\ n.\ p\ n\ v \to p\ (\mathsf{succ}\ n)\ (\mathsf{cons}\ n\ a\ v)) \to \Pi n : N.\ \Pi v : L\ n.\ p\ n\ v$ |
| $T$ | $\Pi p : T \to \mathsf U_k.\ p\ \mathsf{leaf} \to (\Pi h : N \to T.\ (\Pi n : N.\ p\ (h\ n)) \to p\ (\mathsf{node}\ h)) \to \Pi t : T.\ p\ t$ |

## 5. The equations of the recursor

For the numbers, §1.3 gives two equations, where $R$ is $\mathsf r_k\ N\ p\ b\ g$:

$$R\ \mathsf{zero} \equiv b \qquad\qquad R\ (\mathsf{succ}\ n) \equiv g\ n\ (R\ n)$$

In general, there is one equation for each constructor. Its left side is $R,$ applied to an element
that is built with this constructor. Its right side is what was given for the constructor, applied
to two groups of arguments:

1. the arguments of the constructor;
2. for each recursive argument $e$ of the constructor, a ***recursive call***. If $e$ is an element
   of the inductive type, the recursive call is the value of $R$ for $e.$ If $e$ is a function, the
   recursive call is the function $R \circ e$ (§1.1). In the second equation for $N,$ the
   recursive call is $R\ n.$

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

**Example (trees).** Let $M$ be $T$ (§4.3), and let the element be $\mathsf{node}\ h.$ The recursive
argument $h$ is a function from $N$ to $T.$ So the recursive call is $R \circ h,$ written as
$\lambda n : N.\ R\ (h\ n).$

### 5.3 Each recursive definition defines exactly one function

**Definition (recursive definition in** $\mathbf T$**).** Let $M$ be an inductive type
$(\mu x : \mathsf U_i.\ B)$ in a context $\Gamma,$ and let $\Gamma \vdash P : \mathsf U_k.$ Let $p$
be $\lambda t : M.\ P,$ where $t$ is a variable that does not occur in $\Gamma,$ $M$ or $P.$ A
recursive definition of a function from $M$ to $P$ is a list $u$ of $\mathrm{number}(B)$
expressions. For each $j < \mathrm{number}(B),$ entry number $j$ of $u$ has the case of constructor
number $j$ (§4.2) as its type in $\Gamma.$

The entries of $u$ are the elements $b$ and the functions $g$ of §1.1. That a function ***satisfies
the equations*** means: for each constructor, the equation of §1.1 can be proved in $\mathbf T,$
with the family of equalities (§3.2).

**Theorem (recursion).** Let $M,$ $P$ and $u$ be as in this definition.

1. *Existence.* There is an expression $R$ with $\Gamma \vdash R : M \to P$ for which the equation for
   each constructor holds by computation.
2. *Uniqueness.* Let $R$ and $S$ be expressions for functions from $M$ to $P$ that satisfy the
   equations. If a constructor has recursive arguments that are functions, suppose that the function
   $g$ for this constructor respects equal values: if $k$ and $l$ are functions with $k\ z$ equal to
   $l\ z$ for every $z,$ then the value of $g$ does not change when $k$ is replaced by $l.$ Then
   $R\ t$ is equal to $S\ t$ for every element $t$ of $M.$

In part 2, all statements are statements of $\mathbf T,$ and "equal" refers to the family of
equalities. Proofs in $\mathbf T$ of what is supposed are given, and a proof in $\mathbf T$ of the
conclusion is constructed.

**The theorem is finitary.** It is a statement about $\mathbf T,$ and is proved from the outside.
Its proof says how the expressions and derivations of the conclusion are constructed from those that
are given.

*Proof of part 1.* Let $R$ be $\mathrm{app}((\mathsf r_k\ M), p :: u).$

1. $\Gamma \vdash (\mathsf r_k\ M) : \mathrm{rectype}(M, k)$ [rule *Recursor*].
2. $\Gamma \vdash p : M \to \mathsf U_k$ [rules *Weakening* and *Introduction*, from
   $\Gamma \vdash P : \mathsf U_k$].
3. $\Gamma \vdash R : (\Pi t : M.\ (p\ t))$ [rule *Elimination*, once for $p$ and once for each
   entry of $u,$ from 1, 2 and the definition of $u$].
4. $p\ t \equiv P,$ for the variable $t$ [rule *Computation*].
5. $\Gamma \vdash R : M \to P$ [rule *Conversion*, from 3 and 4].
6. The equation for each constructor holds by computation [rule *Computation of recursors*, from 5]. ∎

*Proof of part 2.* We use induction, that is, the rule of recursion, where $p\ t$ is the proposition
that $R\ t$ is equal to $S\ t.$

1. *Constructors without arguments.* $R\ c$ is equal to $S\ c,$ because both are equal to $b$
   [equation for $c,$ for $R$ and for $S$].
2. *Constructors with arguments.*
   1. Let $c$ be such a constructor, and let $t$ be the element that $c$ gives for any arguments.
      Suppose that $R\ m$ is equal to $S\ m$ for each argument $m$ of $c$ that is an element of $M,$
      and that $R\ (h\ z)$ is equal to $S\ (h\ z)$ for every $z$ and for each argument $h$ of $c$
      that is a function with values in $M$ (the induction hypotheses).
   2. $R\ t$ is equal to the value of $g$ for the arguments of $c,$ the values $R\ m$ and the
      functions $R \circ h$ [equation for $c$].
   3. $S\ t$ is equal to the value of $g$ for the arguments of $c,$ the values $S\ m$ and the
      functions $S \circ h$ [equation for $c$].
   4. The value of $g$ does not change when each $R\ m$ is replaced by $S\ m$ [equality, from the
      supposition 2.1].
   5. The value of $g$ does not change when each $R \circ h$ is replaced by $S \circ h$ [what is
      supposed about $g$ in the theorem, from the supposition 2.1].
   6. $R\ t$ is equal to $S\ t$ [equality, from 2.2, 2.3, 2.4 and 2.5].
   7. If the induction hypotheses hold, then $R\ t$ is equal to $S\ t$ [rule *Introduction*, which
      ends the supposition 2.1, from 2.6].
   8. The same for every constructor $c$ with arguments, and for all its arguments [rule
      *Introduction* for the arguments, announced in 2.1, from 2.7].
3. $R\ t$ is equal to $S\ t$ for every element $t$ of $M$ [induction, from 1 and 2.8]. ∎

**The supposition on** $g.$ It is needed only if a constructor has a recursive argument that is a
function, as for the trees. For truth values, numbers, lists and formulas, part 2 holds without it.
In ordinary mathematics, the supposition is always true, because two functions with equal values are
equal. This is called *function extensionality*. $\mathbf T$ does not prove it.

**Families.** For a family of types, the theorem and its proof are similar. The function then has the
indices as further arguments.

### 5.4 Comparison with free algebras

This section compares inductive types with a notion of algebra. It is informal, as §1.1 is, and no
proof uses it. It uses the language of $\mathbf T,$ with types in place of sets. We consider only
inductive types for which no argument of a constructor is a function with values in the new type. So
the trees are left out until the end of the section.

**Algebras.** Let $M$ be a type, and let a list for $M$ be given (§1.1). An ***algebra*** of this
kind is a type $P$ together with one element or function for each entry $c$ of the list. We write it
$c_P$:

- If $c$ has no arguments, $c_P$ is an element of $P.$
- If $c$ has arguments, $c_P$ is a function with values in $P.$ It has the same arguments as $c,$
  but with an element of $P$ in place of each element of $M.$

For example, let $M$ be $N,$ with its constructors. Then an algebra is a type $P$ with an element
$b$ of $P$ and a function $h$ from $P$ to $P.$ The type $M$ with the entries of the list is itself
an algebra.

**Homomorphisms.** A ***homomorphism*** from $M$ to $P$ is a function $R$ from $M$ to $P$ that takes
each $c$ to $c_P$:

- If $c$ has no arguments: $R\ c = c_P.$
- If $c$ has arguments: the value of $R$ for the element given by $c$ is the value of $c_P$ for the
  same arguments, but with $R\ m$ in place of each argument $m$ that is an element of $M.$

For $N,$ the equations are $R\ \mathsf{zero} = b$ and $R\ (\mathsf{succ}\ n) = h\ (R\ n).$

**Initial algebras.** The type $M$ with the list is an ***initial algebra*** if there is exactly one
homomorphism from $M$ to every algebra $P$ of the same kind. This is almost the statement that $M$
is inductive with the list. The only difference is that in a recursive definition, the function $g$
also has the elements $m$ as arguments, and $c_P$ has only the values $R\ m.$ In ordinary
mathematics, the two statements are equivalent. The following argument shows this for a list with
one element $z$ of $M$ and one function $s$ from $M$ to $M$:

- *If* $M$ *is inductive with the list, it is an initial algebra.* Let $b$ and $h$ be given. The
  equations of a homomorphism are the recursive definition with $b$ and the function $g$ for which
  $g\ m\ r = h\ r.$
- *If* $M$ *is an initial algebra, it is inductive with the list.* Let $b$ and $g$ be given. The
  pairs of an element of $M$ and an element of $P$ are an algebra with the element $(z, b)$ and the
  function that takes $(m, r)$ to $(s\ m, g\ m\ r).$ So there is exactly one homomorphism $Q$ from
  $M$ to the pairs. The first part of $Q\ m$ gives a homomorphism from $M$ to $M.$ The identity
  function is one too, so the first part of $Q\ m$ is $m.$ Hence the second part satisfies the
  recursive definition. If $S$ also satisfies it, then the function that takes $m$ to $(m, S\ m)$ is
  a homomorphism to the pairs. So it is equal to $Q,$ and $S\ m$ is the second part of $Q\ m.$

**Free algebras.** In algebra, one considers algebras with given operations that satisfy given laws.
For example, groups have the unit, the product and the inverse, and satisfy the group laws. Let $F$
be such an algebra, and let a type $S$ be given whose elements are also elements of $F.$ They are
called generators. $F$ is ***free*** on $S$ if every function from $S$ to such an algebra $G$ can be
extended to exactly one homomorphism from $F$ to $G.$ If there are no laws, $F$ is called a ***term
algebra***. Its elements are the terms that are built from the generators with the operations, and
different terms are different elements. The inductive types considered here correspond to the term
algebras:

| Term algebra | Inductive type |
|---|---|
| an operation | a constructor |
| an operation without arguments, that is, a constant | a constructor without arguments |
| the generators | one more constructor, whose argument is an element of $S$ |
| exactly one homomorphism to each algebra that extends a given function on the generators | exactly one function for each recursive definition |

So the constructors correspond to the operations, and not to the generators. $N$ is the term algebra
with one constant and one operation with one argument, on no generators. The formulas of a small
logic are the term algebra with the logical signs as operations. The variables are the generators,
and there is a constructor that takes the number of a variable to a formula.

**The two examples of §1.1.** Both are algebras of the same kind as $N,$ but not initial algebras.
They fail for the two reasons for which an algebra can fail to be free:

| Example | What fails | In the language of algebra |
|---|---|---|
| the type with only one element $\mathsf{star},$ with the identity function | For some recursive definitions, there is no function. | An equation holds that no law requires: $\mathsf{id}\ \mathsf{star} = \mathsf{star}.$ |
| the even numbers from 0 on and all odd integers, with 0 and the function that adds 2 | For some recursive definitions, there is more than one function. | The algebra is not generated by its operations: no term has the value 1. |

**Free groups.** A free group is free with laws. For example, the terms $x\ x^{-1}$ and $y\ y^{-1}$
are different, but they have the same value, the unit. So the free group is not a term algebra. An
inductive definition cannot require that two different terms give equal elements. So a free group is
not directly an inductive type with the unit, the product, the inverse and the generators as
constructors. In $\mathbf T,$ which has no quotients, it can be described by reduced words, that is,
words in which no generator stands next to its inverse.

**What goes beyond term algebras.** Inductive types are more general in three ways:

- *Arguments of other types.* The constructor $\mathsf{cons}$ has an element $a$ of $A$ as an
  argument. In a term algebra, there would be one operation for each $a.$
- *Functions as recursive arguments.* For the trees, $\mathsf{node}$ corresponds to an operation
  with infinitely many arguments, one for each number. The operations of algebra usually have
  finitely many.
- *Families.* One definition can give many types together, such as the lists of $n$ elements for all
  $n.$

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
  successor (§1.3).

**What the rules do not say.** The following statements are not rules, although one might expect them:

- Every pair is the pair of its two parts.
- Two functions on $N$ that satisfy the same two equations of §1.3 are equal.

What is true of such statements in $\mathbf T$ has to be proved, with the family of equalities (§3.2).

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

## 7. What changes in the book

The sections in this table are sections of the trial:

| Place in the book | Change |
|---|---|
| §1.1.1 | The signs $\mu,$ $\mathsf c_j$ and $\mathsf r_k$ are added. There are then ten signs without a number, and four families of signs with a number. |
| §1.1.5.1 and §1.3.2 | The new signs are added to the given statements about signs, to the statement $\mathrm{Plain}(p),$ and to the function $\mathrm{class}.$ |
| §2.3 | Definition 2.1 has eight forms of expressions in place of five. |
| §2.4 to §2.7 | Every definition and every proof by recursion or induction on expressions gets cases for the three new forms. The cases for $\mathsf c_j$ and $\mathsf r_k$ are like the one for $\mathsf U_i.$ The case for $\mu$ is like the one for $\Pi.$ In the proof of Lemma 2.2, any two different forms are compared. With eight forms, there are 28 such pairs in place of 10. |
| Chapter 3 | The rules stay as they are. The text says that the three new forms are used only in later chapters. |
| Chapters 4 to 8 | Each type is introduced with rules of its own, as planned: for the type, its constructors, its recursor and the equations. The text says that $N,$ $\mathsf{zero}$ and the other names are abbreviations for expressions, and that chapter 9 gives these expressions. In chapter 4, a remark uses the two examples of §1.1, in which no function or two functions satisfy the equations, to show why the rule of recursion describes exactly the numbers. |
| Chapter 9 | The chapter begins with §1.1 of this document, which explains what an inductive type is. It then contains §2 to §6, with the theorem of §5.3 that each recursive definition defines exactly one function, and the comparison with free algebras (§5.4). It shows that the rules for the types of chapters 4 to 8 are special cases of the eight general rules. So these earlier rules are not needed any more. |
| Chapter 25 | After functors have been defined, the comparison of §5.4 is made exact: an inductive type is an initial algebra of a functor. |

**Why chapter 2 changes.** The new forms could also be introduced only in chapter 9. But then unique
reading, renaming and substitution would have to be treated a second time there. This is decision 3
(§10).

## 8. Comparison with Lean, and other possibilities

### 8.1 Lean

- *From* $\mathbf T$ *to Lean.* A definition of the proposed form can be written in Lean as an
  `inductive` with the same constructors. Its free variables become the parameters of the `inductive`.
  Lean's recursor then has the same type, and satisfies the same equations by computation. This was
  tested for 19 definitions (§9), and is not proved.
- *What only Lean allows.* Lean allows several types that are defined together, and the new type as an
  argument of another inductive type, such as the lists of its own elements. It also has equations by
  computation that $\mathbf T$ lacks. For example, every pair is equal to the pair of its two parts.
- *What only* $\mathbf T$ *allows.* If two types have the same definition, they are one type in
  $\mathbf T$ (§1.4), and two types in Lean. So a proof in $\mathbf T$ that uses an element of one
  as an element of the other is not accepted by Lean. The book does not define the same type under
  two names. If this happened by mistake, Lean would report it.

### 8.2 Other possibilities

| Possibility | Advantages | Disadvantages |
|---|---|---|
| **The proposed form.** A type is written as an expression with $\mu.$ | A new type needs no new rule, and the judgments keep their form. Parameters need no rules of their own. | The expressions are long when they are written in full. Types with the same definition are equal, even if they are meant for different things. |
| **Declared types,** as in Lean. The declaration of a type adds new signs to $\mathbf T$ for the type, its constructors and its recursor. Every judgment depends on the list of the declarations that have been made. | The book is closer to Lean. Expressions are short even without abbreviations. | The list of declarations is a second kind of context, with rules of its own. It has to be written in every rule and in every judgment of a derivation. Parameters need rules of their own. Trial §0.3.3 would have to say that each declaration extends $\mathbf T.$ |
| **A fixed list of types,** from which all others are built. The main one is a general type of trees. | The rules are few and short. | It was excluded by the decision for a general form (decision 5 of the earlier proposal). Also, if $N$ is built from trees, the usual equations of its recursor cannot be proved without a further assumption: that two functions are equal if all their values are equal (§5.3). $\mathbf T$ does not prove this. |

The proposed form is not new. An early form of the theory behind Coq, now called Rocq, wrote
inductive types as expressions in a similar way [2]. The conditions in §3.1 are close to those for
Dybjer's inductive families [1].

## 9. What was checked

I wrote a program that carries out the functions of §2 to §5 exactly as they are defined here, and
used it for the following checks. The program is not part of the repository.

- *Comparison with Lean.* The program was given 19 definitions. It wrote each of them as an
  `inductive` in Lean, and calculated the type of the recursor and the equations. Lean accepted all
  104 tests. The tests cover, for each definition and for $k = 0$ and $k = 1,$ the type of the
  recursor and the equation of each constructor.
- *The 19 definitions.* These are $N,$ the seven examples of §3.2, the type with one element, sums of
  two types, the formulas, contexts and derivations of a small logic, a definition of well-founded
  relations, a type in $\mathsf U_1,$ and definitions made to test special cases, such as bound
  variables with the same name.
- *Wrong input.* Lean refused a wrong type of a recursor, and a wrong equation. So the tests can fail.
- *Forbidden definitions.* The program refuses the first three examples of §3.3. Lean refuses all
  four, where $F$ is a variable in the third.
- *Names of variables.* In 114 comparisons, expressions were substituted that contain variables with
  the same names as bound variables. The types and equations stayed correct.
- *The element of every type* (§3.3). The three steps of the reasoning were written in Lean, where
  the constructor and the recursor of the forbidden type were assumed.
- *The theorem of §5.3.* The proof of part 2 was written in Lean for the numbers, for lists and for
  trees, with recursors only. The supposition on $g$ was needed for the trees. The general theorem
  was not checked by computer.
- *The comparison in §5.4.* For a list with one element and one function, both directions of the
  equivalence were proved in Lean. It was also proved for the formulas with one operation that they
  are free on their variables, and that the type with one element is not an initial algebra. The
  general equivalence was not checked.
- *The derivation in §6.* The program confirms that $N$ fulfills the conditions, and that the types in
  steps 9 and 10 are right. I compared the other steps with the rules by reading.

**What was not checked.**

- The three rules for equality and the rule for renaming in §6 were not checked by the program.
- It is not proved here that $\mathbf T$ with these rules is consistent. Chapter 10 will cite a
  source for this, as was decided. I have not yet found a source for exactly this form.

## 10. Decisions

The author has to decide three questions. For each of them, the possibilities are compared, and one is
recommended.

1. *How does a new type, such as the type of the numbers, get into* $\mathbf T$? There are two
   possibilities:

   | | Proposed: the type is written as an expression (§1.2) | As in Lean: the type is declared (§8.2) |
   |---|---|---|
   | What we write | the expression $(\mu x : \mathsf U_0.\ x \mid x \to x)$ | a declaration: there is a new type $\mathsf N,$ with the constructors $\mathsf{zero} : \mathsf N$ and $\mathsf{succ} : \mathsf N \to \mathsf N$ |
   | What $N$ or $\mathsf N$ is | $N$ is an abbreviation, which we may replace by the expression. | $\mathsf N$ is a new sign of $\mathbf T.$ |
   | What happens to $\mathbf T$ | nothing. The expression and the rules for it were there before. | $\mathbf T$ is extended by new signs, and by rules for them. |
   | What a judgment depends on | its context | its context, and the list of all declarations made so far |

   I recommend the first, because $\mathbf T$ then stays the same when a type is defined, and because
   the form of the judgments does not change. The price is that expressions are long when they are
   written in full, and that types with the same definition are equal (§8.2).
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

   - *Proposed: from chapter 2 on* (§7). The three new forms are in the list of the forms of
     expressions from the beginning, and all lemmas of chapter 2 are proved for them. The text says
     that they are used and explained later, in full in chapter 9.
   - *Only in chapter 9.* Chapter 2 then has five forms of expressions, as now. But in chapter 9,
     there are more expressions than before. So unique reading, renaming and substitution have to be
     defined and proved again for all eight forms.

   I recommend the first, because nothing has to be proved twice. Its price is that the reader of
   chapter 2 sees three forms whose use is not yet clear.

When these questions are decided, the next step is to change chapters 1 and 2 of the trial
accordingly.

## 11. Sources

I have read only abstracts and summaries of these works, found by a web search. What is said about
them has to be checked before a chapter uses it.

1. P. Dybjer, [Inductive families](https://link.springer.com/doi/10.1007/BF01211308), *Formal
   Aspects of Computing* 6 (1994), 440–465.
2. C. Paulin-Mohring, [Inductive definitions in the system Coq: rules and
   properties](https://www.doi.org/10.1007/BFB0037116), TLCA 1993. That it writes inductive types as
   expressions is from memory.
3. T. Coquand and C. Paulin, "Inductively defined types", COLOG-88. That it treats the second example
   of §3.3 is from memory.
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
