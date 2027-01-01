# Chapter 4. Inductive types

The rules of chapter 3 are about universes and functions. There is no rule yet for a type of
numbers, of formulas or of lists. This chapter adds the rules for all such types. They are called
*inductive types* (Definition 4.4). With these rules, $\mathbf T$ is complete: the later chapters
define many types, but they add no rule.

The chapter keeps three things apart:

- *The rules.* They say which judgments can be derived about each of these types. They are calculated
  from a finite string of symbols, the expression for the type.
- *What the Description proves about the rules.* Certain elements of the type, the *built elements*
  (Definition 4.5), are obtained in finitely many steps, and each of them in only one way.
- *What* $\mathbf T$ *proves about all elements of the type.* This includes elements that are given
  by a variable, or by a calculation that has not been carried out. It is proved for the numbers and
  the formulas (§4.7). §4.8.2 says what would be needed for all types at once.

It has nine sections:

- *Two examples* (§4.1);
- *Types of constructors* (§4.2), where a *constructor* (§4.1.1) is an element or function with
  which a type is introduced;
- *The recursor* (§4.3), by which functions on the type are defined (§4.1.1);
- *The rules* (§4.4);
- *Elements built with the constructors* (§4.5);
- *Families of types* (§4.6);
- *All elements of the type* (§4.7);
- *What is proved, and what is not* (§4.8);
- *In Lean 4* (§4.9).

**Letters.** The letters are those of the table in §1.1.1.3. $M$ is used for the new types, $V$ for
functions whose values are types, and $h$ for functions that are described by equations. $s,$ $t,$
$u$ and $w$ stand for lists of expressions. $\mathsf N$ is the name of the type of the numbers.

## 4.1 Two examples

This section has four parts: *The numbers* (§4.1.1), *Why the recursor is needed* (§4.1.2), *The
formulas of a small logic* (§4.1.3), and *What the examples have in common* (§4.1.4). §4.1.1 to
§4.1.3 only explain, and no definition or proof uses them. §4.1.4 introduces the notation. The exact
rules follow in §4.4.

### 4.1.1 The numbers

**The type and its constructors.** A type is introduced together with certain elements of the type
and functions with values in the type. They are called the ***constructors*** of the type. For the
numbers, we want a type $\mathsf N$ in $\mathsf U_0$ with an element $\mathsf{zero}$ and a function
$\mathsf{succ}$ from $\mathsf N$ to $\mathsf N$ as its constructors. $\mathsf{zero}$ stands for the
number $0,$ and $\mathsf{succ}\ a$ for the number after $a.$

**Functions on the numbers.** The function $h$ that doubles a number is described by two equations,
one for each constructor:

$$h\ \mathsf{zero} \equiv \mathsf{zero} \qquad\qquad h\ (\mathsf{succ}\ a) \equiv \mathsf{succ}\ (\mathsf{succ}\ (h\ a))$$

In general, the values of $h$ may lie in different types. To describe $h,$ three things are given:

- a function $V$ from $\mathsf N$ to $\mathsf U_k,$ where $V\ a$ is the type of the value for $a;$
- an element $b$ of $V\ \mathsf{zero},$ the value for $\mathsf{zero};$
- a function $g$ that takes each $a$ in $\mathsf N$ and each element of $V\ a$ to an element of
  $V\ (\mathsf{succ}\ a).$

The equations are then:

$$h\ \mathsf{zero} \equiv b \qquad\qquad h\ (\mathsf{succ}\ a) \equiv g\ a\ (h\ a)$$

For the function that doubles a number, $V$ is $\lambda y : \mathsf N.\ \mathsf N,$ $b$ is
$\mathsf{zero},$ and $g$ is
$\lambda y : \mathsf N.\ \lambda z : \mathsf N.\ \mathsf{succ}\ (\mathsf{succ}\ z).$

**The recursor.** A new symbol $\mathsf r_k$ is used to write $h$ as an expression. $h$ is
$\mathsf r_k\ \mathsf N\ V\ b\ g,$ and $\mathsf r_k\ \mathsf N$ is called a ***recursor*** of
$\mathsf N.$ It is a function whose arguments are $V,$ $b,$ $g$ and the number for which the value
is wanted. So its type is:

$$\Pi z : \mathsf N \to \mathsf U_k.\ z\ \mathsf{zero} \to (\Pi y : \mathsf N.\ z\ y \to z\ (\mathsf{succ}\ y)) \to \Pi y : \mathsf N.\ z\ y$$

**Induction is recursion.** If $V\ a$ is a type whose elements are the proofs of a statement about
$a,$ then $b$ is a proof for $\mathsf{zero},$ and $g$ gives a proof for $\mathsf{succ}\ a$ from each
proof for $a.$ The function $h$ gives a proof for every number. So the one recursor serves for
definitions and for proofs.

### 4.1.2 Why the recursor is needed

The rules never say that $\mathsf N$ has no other elements than those obtained from $\mathsf{zero}$
and $\mathsf{succ},$ or that different numbers are different. Both have to follow from the rules.
They do not follow from the rules for the constructors alone. Two examples show this:

| What $\mathsf N$ could be, if there were only the constructors | What is wrong |
|---|---|
| a type with a single element, where $\mathsf{zero}$ is this element, and $\mathsf{succ}$ takes it to itself | $\mathsf{zero}$ is a successor. |
| the numbers and one more element $\infty,$ where $\mathsf{succ}$ takes $\infty$ to itself | $\infty$ is not obtained from $\mathsf{zero}$ by $\mathsf{succ}.$ |

The recursor excludes both:

- *The first.* By recursion, there is a function $h$ from $\mathsf N$ to $\mathsf U_0$ for which
  $h\ \mathsf{zero}$ is a type with an element, and $h\ (\mathsf{succ}\ a)$ is a type without
  elements. If $\mathsf{zero}$ were a successor, these two types would be the same.
- *The second.* What holds for $\mathsf{zero},$ and passes from each $a$ to $\mathsf{succ}\ a,$
  holds for every element. The property of being different from $\infty$ would be such a property.

A type is often said to be *freely generated* by its constructors if every element is obtained with
them, and in only one way. In this chapter, this is not a part of a definition. It is proved, in two
forms: for strings of symbols in §4.5, and in $\mathbf T$ in §4.7.

### 4.1.3 The formulas of a small logic

The numbers do not show everything that can occur. The next example is the type $\mathsf{Form}$ of
the formulas of a logic that has only implication. It has two constructors:

| Constructor | Type | Meaning |
|---|---|---|
| $\mathsf{atom}$ | $\mathsf N \to \mathsf{Form}$ | $\mathsf{atom}\ a$ is the propositional variable with the number $a.$ |
| $\mathsf{imp}$ | $\mathsf{Form} \to \mathsf{Form} \to \mathsf{Form}$ | $\mathsf{imp}\ a\ b$ is the formula "if $a,$ then $b$". |

Two things are new:

- The argument of $\mathsf{atom}$ is not a formula, but an element of a type that was there before.
- $\mathsf{imp}$ has two arguments that are formulas. So a formula is not reached by a chain of
  steps, as a number is, but has the form of a tree.

**Functions on the formulas.** To describe a function $h$ on $\mathsf{Form},$ a function $V$ from
$\mathsf{Form}$ to $\mathsf U_k$ is given, and one function for each constructor:

$$h\ (\mathsf{atom}\ a) \equiv f\ a \qquad\qquad h\ (\mathsf{imp}\ a\ b) \equiv g\ a\ (h\ a)\ b\ (h\ b)$$

After each argument that is a formula, $g$ has one more argument: the value of $h$ for this formula.
The types of $f$ and $g$ are:

$$\Pi y : \mathsf N.\ V\ (\mathsf{atom}\ y) \qquad\qquad \Pi y : \mathsf{Form}.\ V\ y \to \Pi z : \mathsf{Form}.\ V\ z \to V\ (\mathsf{imp}\ y\ z)$$

**Example.** The function that adds $1$ to the number of each variable has these equations:

$$h\ (\mathsf{atom}\ a) \equiv \mathsf{atom}\ (\mathsf{succ}\ a) \qquad\qquad h\ (\mathsf{imp}\ a\ b) \equiv \mathsf{imp}\ (h\ a)\ (h\ b)$$

So $f$ is $\lambda y : \mathsf N.\ \mathsf{atom}\ (\mathsf{succ}\ y).$ And $g$ takes four arguments,
and its value depends only on the second and the fourth.

### 4.1.4 What the examples have in common

In both examples, everything can be calculated from the types of the constructors: the type of the
recursor, and the equations. So one general form of the rules is enough. It needs a way of writing a
type together with the list of its constructors.

**Notation.** The types of the constructors are written with a variable in place of the new type:

| Type | Types of its constructors, with $x$ for the new type | Written as an expression |
|---|---|---|
| $\mathsf N$ | $x,$ and $x \to x$ | $\mu x : \mathsf U_0.\ x \mid x \to x \mid \mathsf{end}$ |
| $\mathsf{Form}$ | $\mathsf N \to x,$ and $x \to x \to x$ | $\mu x : \mathsf U_0.\ \mathsf N \to x \mid x \to x \to x \mid \mathsf{end}$ |

The expression for $\mathsf N$ is read: the type $x$ in $\mathsf U_0$ that has an element of $x$ and
a function from $x$ to $x$ as its constructors. The symbol $\mu$ binds the variable $x,$ as $\lambda$
and $\Pi$ do. The constructors are numbered, beginning with $0$: $\mathsf{zero}$ is written
$\mathsf c_0\ \mathsf N,$ and $\mathsf{succ}$ is written $\mathsf c_1\ \mathsf N.$

**The forms of expressions.** Definition 2.1 has five forms that have not been used so far. The
table says what they are for:

| Form | What it stands for |
|---|---|
| $\mathsf{end}$ | nothing by itself. It is a list of constructor types that has no entries. |
| $(C \mid B)$ | nothing by itself. It is a list of constructor types with the first entry $C,$ followed by the entries of $B.$ |
| $(\mu x : A.\ B)$ | the type, or the family of types, whose constructors have the types that are listed in $B$ |
| $\mathsf c_j$ | nothing by itself. $(\mathsf c_j\ M)$ stands for constructor number $j$ of $M.$ |
| $\mathsf r_k$ | nothing by itself. $(\mathsf r_k\ M)$ stands for the recursor of $M$ for values in types of $\mathsf U_k.$ |

An expression of one of the first two forms is called a ***constructor list***. It is an expression,
and not a list in the sense of §1.1.6.2. The reason is that it has to be a part of a longer
expression.

$(\mathsf c_j\ M)$ and $(\mathsf r_k\ M)$ are applications. So they need no forms of their own.

**Abbreviations.** $C \mid D \mid \mathsf{end}$ stands for $(C \mid (D \mid \mathsf{end})),$ and
longer constructor lists are written in the same way. Each entry ends before the next $\mid.$ So
$x \mid x \to x \mid \mathsf{end}$ has the two entries $x$ and $x \to x.$

**Reading a constructor list.** $\mathrm{number}(B)$ is the number of entries of $B,$ and
$\mathrm{con}(B, j)$ is entry number $j,$ where the first entry has the number $0.$ Both functions
are defined by recursion on expressions (Lemma 2.3):

| $B$ | $\mathrm{number}(B)$ | $\mathrm{con}(B, 0)$ | $\mathrm{con}(B, j + 1)$ |
|---|---|---|---|
| $(C \mid D)$ | $\mathrm{number}(D) + 1$ | $C$ | $\mathrm{con}(D, j)$ |
| any other form | $0$ | $\mathsf U_0$ | $\mathsf U_0$ |

For example, let $B$ be the constructor list $x \mid x \to x \mid \mathsf{end}$ of $\mathsf N.$ Then
$\mathrm{number}(B)$ is $2,$ $\mathrm{con}(B, 0)$ is $x,$ and $\mathrm{con}(B, 1)$ is $x \to x.$ If
$j$ is not smaller than $\mathrm{number}(B),$ the value $\mathsf U_0$ has no meaning, and is never
used.

**Constructors and recursors of an expression.** Let $M$ be $(\mu x : A.\ B).$ For
$j < \mathrm{number}(B),$ constructor number $j$ of $M$ is the expression $(\mathsf c_j\ M).$ For
each number $k,$ $(\mathsf r_k\ M)$ is a recursor of $M.$

## 4.2 Types of constructors

This section has three parts: *The conditions* (§4.2.1), *Examples* (§4.2.2), and *What the
conditions exclude* (§4.2.3).

Not every constructor list may be used. The conditions say which ones are allowed.

### 4.2.1 The conditions

An argument of a constructor is of one of two kinds:

- a ***recursive argument*** is an element of the new type, or a function whose values are elements
  of the new type;
- an ***ordinary argument*** has a type in which the new type is not mentioned.

The next definition states this for strings of symbols. $D$ is the type of an argument, and $C$ is the
type of a constructor. Both are written with the variable $x$ for the new type.

**Definition 4.1 (allowed constructor list).** The statements $\mathrm{Rec}(D, x),$
$\mathrm{Con}(C, x)$ and $\mathrm{List}(B, x)$ are defined by recursion on expressions, as
$\mathrm{Free}(x, e)$ is in Definition 2.4. $B$ is an ***allowed constructor list*** for $x$ if
$\mathrm{List}(B, x).$

| Statement | Form of the expression | It stands for |
|---|---|---|
| $\mathrm{Rec}(D, x)$ | $D$ is $(\Pi y : A.\ E)$ | $\sim\negthinspace \mathrm{Free}(x, A) \curlywedge y \ne x \curlywedge \mathrm{Rec}(E, x)$ |
| | $D$ has any other form | $D = x$ |
| $\mathrm{Con}(C, x)$ | $C$ is $(\Pi y : D.\ E)$ | $y \ne x \curlywedge \mathrm{Con}(E, x) \curlywedge (\sim\negthinspace \mathrm{Free}(x, D) \curlyvee \mathrm{Rec}(D, x) \curlywedge \sim\negthinspace \mathrm{Free}(y, E))$ |
| | $C$ has any other form | $C = x$ |
| $\mathrm{List}(B, x)$ | $B$ is $(C \mid D)$ | $\mathrm{Con}(C, x) \curlywedge \mathrm{List}(D, x)$ |
| | $B$ has any other form | $B = \mathsf{end}$ |

In words:

- $\mathrm{Rec}(D, x)$ says that $D$ is the type of a recursive argument: it is $x,$ or a type of
  functions with values in $x.$
- $\mathrm{Con}(C, x)$ says that each argument is ordinary or recursive, and that the value is an
  element of $x.$ The types of later arguments may depend on an ordinary argument, but not on a
  recursive one.

All three statements are decidable, by Lemmas 1.5, 1.6 and 1.12. So it can be found out by comparing
symbols whether a constructor list is allowed.

### 4.2.2 Examples

In the following table, $A$ is a type in $\mathsf U_0,$ and $f$ is a function from $A$ to $\mathsf U_0.$ In
all rows, the constructor list is allowed:

| Type | Expression | Constructors |
|---|---|---|
| the ***empty type*** $\emptyset$ | $\mu x : \mathsf U_0.\ \mathsf{end}$ | none |
| the ***unit type*** $\mathbf 1$ | $\mu x : \mathsf U_0.\ x \mid \mathsf{end}$ | its element $\mathsf{star}$ |
| the truth values | $\mu x : \mathsf U_0.\ x \mid x \mid \mathsf{end}$ | the two truth values |
| the lists of elements of $A$ | $\mu x : \mathsf U_0.\ x \mid A \to x \to x \mid \mathsf{end}$ | the empty list; the function that puts an element in front of a list |
| the pairs of an element $a$ of $A$ and an element of $f\ a$ | $\mu x : \mathsf U_0.\ \Pi y : A.\ f\ y \to x \mid \mathsf{end}$ | the function that forms a pair |
| the trees in which each node, except the leaves, has one branch for each number | $\mu x : \mathsf U_0.\ x \mid (\mathsf N \to x) \to x \mid \mathsf{end}$ | the leaf; the function that forms a tree from its branches |

- *Pairs.* The first argument is ordinary, and the type $f\ y$ of the second argument depends on it.
- *Trees.* The argument of the second constructor is a function from $\mathsf N$ to the new type. It
  is a recursive argument, because $\mathrm{Rec}(\mathsf N \to x, x)$ is true.
- *Parameters.* $A$ and $f$ are free variables of the expressions. So no rules for parameters are
  needed. For example,
  $\lambda \mathsf v_0 : \mathsf U_0.\ \mu x : \mathsf U_0.\ x \mid \mathsf v_0 \to x \to x \mid \mathsf{end}$
  takes each type in $\mathsf U_0$ to the type of the lists of its elements.

### 4.2.3 What the conditions exclude

**A function on the new type as an argument.** Let $E$ be a type in $\mathsf U_0.$ The constructor
list $(x \to E) \to x \mid \mathsf{end}$ is not allowed, because $x \to E$ is neither ordinary nor
recursive. If it were allowed, every type $E$ in $\mathsf U_0$ would have an element, also the empty
type. To see this, let $D$ be the new type, and $c$ its constructor, a function from $D \to E$ to
$D.$ By recursion, there would be a function $f$ from $D$ to $D \to E$ with $f\ (c\ g) \equiv g.$
Then:

1. $\lambda y : D.\ f\ y\ y$ is a function from $D$ to $E.$ We call it $g.$
2. $c\ g$ is an element of $D.$
3. $g\ (c\ g)$ is an element of $E.$

**A universe as the type of an argument.** The constructor list
$\Pi y : \mathsf U_0.\ y \to x \mid \mathsf{end}$ is allowed. But the rule *Inductive type* in §4.4
has one more condition: the types of the constructors must belong to the universe of the new type.
So the new type can be an element of $\mathsf U_1,$ but not of $\mathsf U_0.$ Without this
condition, a contradiction could be derived, as with $\mathsf U_0 : \mathsf U_0$ (§3.2.2). We do not
prove this here.

## 4.3 The recursor

This section has two parts: *The type of the recursor* (§4.3.1) and *The equations* (§4.3.2). Both
are calculated from a $\mu$-expression. It treats the expressions $(\mu x : \mathsf U_i.\ B),$ which
stand for single types. Families of types follow in §4.6.

**New names.** The functions of this section replace bound variables by new ones, so that no two
variables are confused. If the left column of a table shows the form $(\Pi y : D.\ E)$ or
$(\Pi y : A.\ E),$ the right column uses these abbreviations:

- $z$ is the new variable (Definition 2.3) for the string that consists of all arguments of the
  function, written one after the other. Arguments that are numbers are left out.
- $E'$ is $E\langle z/y \rangle.$

By Lemma 2.5, $E'$ is an expression with the same length as $E.$ So it is shorter than the
expression in the left column, and Lemma 2.3 allows the function to be applied to $E'.$

If no row of a table applies, the value is $\mathsf U_0.$ For allowed constructor lists, this does
not happen.

### 4.3.1 The type of the recursor

For each constructor, something has to be given: for $\mathsf{zero},$ an element of
$V\ \mathsf{zero},$ and for $\mathsf{succ},$ a function of the type
$\Pi y : \mathsf N.\ V\ y \to V\ (\mathsf{succ}\ y).$ The type of what is given is called the
***case*** of the constructor. It is calculated by going through the arguments. After each recursive
argument, the type of the value for this argument is inserted.

**Definition 4.2 (case, type of the recursor).** The functions $\mathrm{hyp}$ and $\mathrm{case}$
are defined by recursion on their first argument.

$\mathrm{hyp}(D, x, V, e)$ is the type of the value for the recursive argument $e,$ whose type is
listed as $D$:

| Form of $D$ | $\mathrm{hyp}(D, x, V, e)$ |
|---|---|
| $x$ | $(V\ e)$ |
| $(\Pi y : A.\ E)$ | $(\Pi z : A.\ \mathrm{hyp}(E', x, V, (e\ z)))$ |

$\mathrm{case}(C, x, M, V, e)$ is the case of a constructor whose type is listed as $C.$ At the
beginning, $e$ is the constructor. At each step, $e$ is applied to one more argument:

| Form of $C,$ and condition | $\mathrm{case}(C, x, M, V, e)$ |
|---|---|
| $x$ | $(V\ e)$ |
| $(\Pi y : D.\ E),$ where $\sim\negthinspace \mathrm{Free}(x, D)$ | $(\Pi z : D.\ \mathrm{case}(E', x, M, V, (e\ z)))$ |
| $(\Pi y : D.\ E),$ where $\mathrm{Free}(x, D)$ | $(\Pi z : D[M/x].\ (\mathrm{hyp}(D, x, V, z) \to \mathrm{case}(E', x, M, V, (e\ z))))$ |

$\mathrm{cases}(B, j, x, M, V, A)$ puts the cases of all constructors before the type $A.$ The first
entry of $B$ is the type of constructor number $j$:

| Form of $B$ | $\mathrm{cases}(B, j, x, M, V, A)$ |
|---|---|
| $\mathsf{end}$ | $A$ |
| $(C \mid D)$ | $(\mathrm{case}(C, x, M, V, (\mathsf c_j\ M)) \to \mathrm{cases}(D, j + 1, x, M, V, A))$ |

Let $M$ be $(\mu x : \mathsf U_i.\ B),$ $z$ the new variable for $M,$ and $z'$ the new variable for
$M\ z.$ The type of the recursor is:

$$\mathrm{rectype}(M, k) = (\Pi z : (M \to \mathsf U_k).\ \mathrm{cases}(B, 0, x, M, z, (\Pi z' : M.\ (z\ z'))))$$

**Example (the successor).** $C$ is $x \to x,$ and $e$ is $\mathsf{succ}.$ The new variable is
written $y$:

1. $\mathrm{case}(x \to x, x, \mathsf N, V, \mathsf{succ}) = (\Pi y : \mathsf N.\ (\mathrm{hyp}(x, x, V, y) \to \mathrm{case}(x, x, \mathsf N, V, \mathsf{succ}\ y)))$ [third row of $\mathrm{case},$ because $x$ is free in $x$].
2. $\mathrm{hyp}(x, x, V, y) = V\ y$ [first row of $\mathrm{hyp}$].
3. $\mathrm{case}(x, x, \mathsf N, V, \mathsf{succ}\ y) = V\ (\mathsf{succ}\ y)$ [first row of $\mathrm{case}$].
4. $\mathrm{case}(x \to x, x, \mathsf N, V, \mathsf{succ}) = \Pi y : \mathsf N.\ V\ y \to V\ (\mathsf{succ}\ y)$ [from 1, 2 and 3].

**Example (cases).** The following table shows the cases of the constructors of §4.1 and of the trees
(§4.2.2). $\mathsf{Tree}$ is the type of the trees, and $\mathsf{node}$ is its second constructor.
The bound variables are renamed, to make the types easier to read:

| Constructor | Type, as it is listed | Case |
|---|---|---|
| $\mathsf{zero}$ | $x$ | $V\ \mathsf{zero}$ |
| $\mathsf{succ}$ | $x \to x$ | $\Pi y : \mathsf N.\ V\ y \to V\ (\mathsf{succ}\ y)$ |
| $\mathsf{atom}$ | $\mathsf N \to x$ | $\Pi y : \mathsf N.\ V\ (\mathsf{atom}\ y)$ |
| $\mathsf{imp}$ | $x \to x \to x$ | $\Pi y : \mathsf{Form}.\ V\ y \to \Pi z : \mathsf{Form}.\ V\ z \to V\ (\mathsf{imp}\ y\ z)$ |
| $\mathsf{node}$ | $(\mathsf N \to x) \to x$ | $\Pi y : \mathsf N \to \mathsf{Tree}.\ (\Pi z : \mathsf N.\ V\ (y\ z)) \to V\ (\mathsf{node}\ y)$ |

### 4.3.2 The equations

**Lists of expressions.** A list $w$ of strings of symbols is a list of expressions if
$\bigwedge r\ (\mathrm{Occurs}(r, w) \Rightarrow \mathrm{Expr}(r)).$ In this chapter, $\bigwedge w$
and $\bigvee w$ are abbreviations, as $\bigwedge a$ and $\bigvee a$ are in §2.3: they speak only
about lists of expressions. By Lemma 1.13, $\varepsilon$ is such a list. $a :: w$ and $w\ a$ are such
lists if and only if $a$ is an expression and $w$ is such a list. So Induction on lists and Lemmas
1.8, 1.10 and 1.11 can be used with this meaning. For Induction on lists and for induction from the
end (Lemma 1.11), the property is then: if $w$ is a list of expressions, then $P(w).$

**Applying to a list.** $\mathrm{app}(e, w)$ is $e,$ applied to the entries of $w$ one after the
other. It is defined by recursion on $w$:

$$\mathrm{app}(e, \varepsilon) = e \qquad\qquad \mathrm{app}(e, a :: w) = \mathrm{app}((e\ a), w)$$

$\mathrm{item}(u, j)$ is entry number $j$ of the list $u,$ where the first entry has the number $0.$
It is defined by recursion on $u$:

$$\mathrm{item}(\varepsilon, j) = \mathsf U_0 \qquad\qquad \mathrm{item}(a :: u, 0) = a \qquad\qquad \mathrm{item}(a :: u, j + 1) = \mathrm{item}(u, j)$$

The number of arguments of a constructor, $\mathrm{arity}(C),$ is defined by recursion on
expressions. It is $\mathrm{arity}(E) + 1$ if $C$ is $(\Pi y : D.\ E),$ and $0$ if $C$ has any other
form.

**Definition 4.3 (result).** Let $h$ be the function that is to be described.
$\mathrm{call}(D, x, h, e)$ is its value for the recursive argument $e,$ whose type is listed as
$D.$ If $e$ is a function, this value is the function that gives the value of $h$ for each value of
$e.$ $\mathrm{call}$ is defined by recursion on $D$:

| Form of $D$ | $\mathrm{call}(D, x, h, e)$ |
|---|---|
| $x$ | $(h\ e)$ |
| $(\Pi y : A.\ E)$ | $(\lambda z : A.\ \mathrm{call}(E', x, h, (e\ z)))$ |

$\mathrm{result}(C, x, h, g, w)$ is the value of $h$ for the element that a constructor gives for
the arguments $w.$ $C$ is the type of the constructor, as it is listed, and $g$ is what is given for
the constructor. $\mathrm{result}$ is defined by recursion on $w$:

| $w$ | Form of $C,$ and condition | $\mathrm{result}(C, x, h, g, w)$ |
|---|---|---|
| $\varepsilon$ | any form | $g$ |
| $a :: w'$ | $(\Pi y : D.\ E),$ where $\sim\negthinspace \mathrm{Free}(x, D)$ | $\mathrm{result}(E[a/y], x, h, (g\ a), w')$ |
| $a :: w'$ | $(\Pi y : D.\ E),$ where $\mathrm{Free}(x, D)$ | $\mathrm{result}(E, x, h, ((g\ a)\ \mathrm{call}(D, x, h, a)), w')$ |

**Example.** The following table shows the values of $\mathrm{result}$ for four constructors. $g$ is what is
given for the constructor:

| Element | $w$ | $\mathrm{result}$ |
|---|---|---|
| $\mathsf{zero}$ | $\varepsilon$ | $g$ |
| $\mathsf{succ}\ a$ | $a :: \varepsilon$ | $g\ a\ (h\ a)$ |
| $\mathsf{imp}\ a\ b$ | $a :: (b :: \varepsilon)$ | $g\ a\ (h\ a)\ b\ (h\ b)$ |
| $\mathsf{node}\ a$ | $a :: \varepsilon$ | $g\ a\ (\lambda z : \mathsf N.\ h\ (a\ z))$ |

These are the right sides of the equations in §4.1.

## 4.4 The rules

There are eight new rules. The names of three of them contain the words *inductive type*, which are
defined after the following table (Definition 4.4). In the table, $M$ is $(\mu x : \mathsf U_i.\ B),$ and $M'$
is $(\mu x : \mathsf U_i.\ B').$ The conditions on strings of symbols and numbers come last in the
second column, after "where":

| Rule | Premises | Conclusion |
|---|---|---|
| Inductive type | $\Gamma\ \mathsf{ctx},$ and $\Gamma, x : \mathsf U_i \vdash \mathrm{con}(B, j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where $\mathrm{List}(B, x)$ | $\Gamma \vdash M : \mathsf U_i$ |
| Constructor | $\Gamma \vdash M : \mathsf U_i,$ where $j < \mathrm{number}(B)$ | $\Gamma \vdash (\mathsf c_j\ M) : \mathrm{con}(B, j)[M/x]$ |
| Recursor | $\Gamma \vdash M : \mathsf U_i$ | $\Gamma \vdash (\mathsf r_k\ M) : \mathrm{rectype}(M, k)$ |
| Computation of recursors | $\Gamma \vdash (h\ \mathrm{app}((\mathsf c_j\ M), w)) : A,$ where the four conditions below are fulfilled | $\Gamma \vdash (h\ \mathrm{app}((\mathsf c_j\ M), w)) \equiv \mathrm{result}(\mathrm{con}(B, j), x, h, \mathrm{item}(u, j), w) : A$ |
| Renaming in inductive types | $\Gamma \vdash M : A,$ where $z$ does not occur in $B$ | $\Gamma \vdash M \equiv (\mu z : \mathsf U_i.\ B\langle z/x \rangle) : A$ |
| Equal inductive types | $\Gamma \vdash M : \mathsf U_i$ and $\Gamma \vdash M' : \mathsf U_i,$ and $\Gamma, x : \mathsf U_i \vdash \mathrm{con}(B, j) \equiv \mathrm{con}(B', j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where $\mathrm{number}(B) = \mathrm{number}(B')$ | $\Gamma \vdash M \equiv M' : \mathsf U_i$ |
| Equal constructors | $\Gamma \vdash (\mathsf c_j\ M) : A$ and $\Gamma \vdash M \equiv M' : \mathsf U_i$ | $\Gamma \vdash (\mathsf c_j\ M) \equiv (\mathsf c_j\ M') : A$ |
| Equal recursors | $\Gamma \vdash (\mathsf r_k\ M) : A$ and $\Gamma \vdash M \equiv M' : \mathsf U_i$ | $\Gamma \vdash (\mathsf r_k\ M) \equiv (\mathsf r_k\ M') : A$ |

In *Computation of recursors*, $h$ is $\mathrm{app}((\mathsf r_k\ M), V :: u).$ The four conditions
are:

1. $u$ has $\mathrm{number}(B)$ entries. Entry number $j$ is what is given for constructor number $j.$
2. $j < \mathrm{number}(B).$
3. $w$ has $\mathrm{arity}(\mathrm{con}(B, j))$ entries.
4. $x$ is not free in any entry of $w.$ If it is, $x$ is first renamed in $M,$ by *Renaming in inductive types*.

**Definition 4.4 (inductive type).** $M$ is an ***inductive type*** in the context $\Gamma$ if $M$
is $(\mu x : \mathsf U_i.\ B)$ for some $x,$ $i$ and $B,$ and $\Gamma \vdash M : \mathsf U_i$ is
derivable.

**Why this is finitary.** An inductive type is a string of symbols together with a derivation, and a
derivation is a list. To check it, one compares symbols, and calculates values of the functions of
§4.2 and §4.3. Nothing is said about a totality of types or of elements. What the elements are like
is not a part of the definition. It is proved in §4.5 and §4.7.

**The number of rules.** Chapter 3 has 22 rules. With these eight, $\mathbf T$ has 30. §4.6 extends
the eight rules to families of types.

**Example (the numbers).** This is a derivation of the judgments that $\mathsf N$ is a type, and
that its constructors have the expected types. In it, $\mathsf N$ is
$(\mu \mathsf v_0 : \mathsf U_0.\ \mathsf v_0 \mid \mathsf v_0 \to \mathsf v_0 \mid \mathsf{end}),$
and $\mathsf v_0 \to \mathsf v_0$ stands for $\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0$:

1. $\cdot\ \mathsf{ctx}$ [Empty context].
2. $\vdash \mathsf U_0 : \mathsf U_1$ [Universe, from 1].
3. $\mathsf v_0 : \mathsf U_0\ \mathsf{ctx}$ [Declaration, from 2].
4. $\mathsf v_0 : \mathsf U_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 3].
5. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0\ \mathsf{ctx}$ [Declaration, from 4].
6. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 5].
7. $\mathsf v_0 : \mathsf U_0 \vdash (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0) : \mathsf U_0$ [Function type, from 4 and 6].
8. $\vdash \mathsf N : \mathsf U_0$ [Inductive type, from 1, 4 and 7].
9. $\vdash \mathsf{zero} : \mathsf N$ [Constructor, from 8].
10. $\vdash \mathsf{succ} : (\Pi \mathsf v_1 : \mathsf N.\ \mathsf N)$ [Constructor, from 8].
11. $\vdash (\mathsf{succ}\ \mathsf{zero}) : \mathsf N$ [Elimination, from 10 and 9].

In step 8, the premises for the two entries of the constructor list are steps 4 and 7.

## 4.5 Elements built with the constructors

This section has three parts: *Built elements* (§4.5.1), *Each built element is built in only one
way* (§4.5.2), and *The numerals* (§4.5.3).

It speaks about the elements of an inductive type that are written with its constructors, such as
$\mathsf{succ}\ \mathsf{zero}.$ All proofs are proofs of the Description.

**Derivable.** $\mathrm{Der}(r)$ says that the judgment $r$ is derivable. It is the statement
$\mathrm{Ind}(r)$ for Definition 3.3.

### 4.5.1 Built elements

**The idea.** The formula
$\mathsf{imp}\ (\mathsf{atom}\ \mathsf{zero})\ (\mathsf{atom}\ \mathsf{zero})$ is built from
$\mathsf{atom}\ \mathsf{zero},$ which has to be built first. This is an inductive definition in the
sense of Definition 1.18. What has to be built first are the arguments that are elements of the new
type. For all other arguments, a judgment has to be derivable that says that they have the right
type.

**Two lists.** Let $w$ be a list of arguments for a constructor whose type is listed as $C.$
$\mathrm{inner}(C, x, M, w)$ is the list of the arguments in $w$ that are elements of the new type.
$\mathrm{outer}(C, x, M, w)$ is a list of strings $a : A.$ It contains each of the other arguments
$a$ with the type $A$ that it must have. Both functions are defined by recursion on $w.$ For
$\varepsilon,$ both values are $\varepsilon.$ For $a :: w',$ $C$ has to be $(\Pi y : D.\ E),$ and
the values are:

| Condition | $\mathrm{inner}(C, x, M, a :: w')$ | $\mathrm{outer}(C, x, M, a :: w')$ |
|---|---|---|
| $D = x$ | $a :: \mathrm{inner}(E, x, M, w')$ | $\mathrm{outer}(E, x, M, w')$ |
| $D \ne x$ | $\mathrm{inner}(E[a/y], x, M, w')$ | $(a : D[M/x]) :: \mathrm{outer}(E[a/y], x, M, w')$ |

If $C$ has any other form, both values are $\varepsilon.$

**Definition 4.5 (built element).** Let $M$ be $(\mu x : \mathsf U_i.\ B),$ and let $\Gamma$ be a
context. The ***built elements*** of $M$ in $\Gamma$ are defined inductively (Definition 1.18). An
expression $e$ follows from a list $s$ of expressions if there are a number $j$ and a list $w$ for
which these six statements are true, where $C$ is $\mathrm{con}(B, j)$:

1. $j < \mathrm{number}(B).$
2. $w$ has $\mathrm{arity}(C)$ entries.
3. $e = \mathrm{app}((\mathsf c_j\ M), w).$
4. $\bigwedge a\ (\mathrm{Occurs}(a, w) \Rightarrow \sim\negthinspace \mathrm{Free}(x, a)).$
5. $\bigwedge a\ (\mathrm{Occurs}(a, \mathrm{inner}(C, x, M, w)) \Rightarrow \mathrm{Occurs}(a, s)).$
6. $\bigwedge a \bigwedge A\ (\mathrm{Occurs}((a : A), \mathrm{outer}(C, x, M, w)) \Rightarrow \mathrm{Der}(\Gamma \vdash a : A)).$

The list $s$ occurs only in statement 5. So the condition in Definition 1.18 is fulfilled: if every
entry of $s$ is an entry of $t,$ then $e$ also follows from $t.$ By statement 3, everything that
follows from a list is an expression. So every built element is an expression.

**Constructions.** By Definition 1.19, $e$ is a built element if it is an entry of a construction: a
finite list of expressions in which each entry is the value of a constructor, for arguments that
stand before it or are not elements of the new type.

**Example (constructions).** In both rows, the context is empty:

| Type | Construction | Constructors used, in this order |
|---|---|---|
| $\mathsf N$ | $\mathsf{zero},$ $\mathsf{succ}\ \mathsf{zero},$ $\mathsf{succ}\ (\mathsf{succ}\ \mathsf{zero})$ | $\mathsf{zero},$ $\mathsf{succ},$ $\mathsf{succ}$ |
| $\mathsf{Form}$ | $\mathsf{atom}\ \mathsf{zero},$ $\mathsf{atom}\ (\mathsf{succ}\ \mathsf{zero}),$ $\mathsf{imp}\ (\mathsf{atom}\ \mathsf{zero})\ (\mathsf{atom}\ (\mathsf{succ}\ \mathsf{zero}))$ | $\mathsf{atom},$ $\mathsf{atom},$ $\mathsf{imp}$ |

In the second row, $\mathsf{zero}$ and $\mathsf{succ}\ \mathsf{zero}$ are not entries. They are
ordinary arguments of $\mathsf{atom}.$ For them, statement 6 requires that
$\vdash \mathsf{zero} : \mathsf N$ and $\vdash \mathsf{succ}\ \mathsf{zero} : \mathsf N$ are
derivable.

**Functions as arguments.** For the trees of §4.2.2, the argument of $\mathsf{node}$ is a function,
and not an element of the new type. So statement 6 applies to it, and nothing is said about its
values. There may be infinitely many different ones, and no finite list contains them all. §4.7
speaks about all elements of a type, and has no such limit.

### 4.5.2 Each built element is built in only one way

**Lemma 4.1 (a value of a constructor determines the constructor and the arguments).**

1. *An argument can be added at the end:* $\mathrm{app}(e, w\ a) = (\mathrm{app}(e, w)\ a).$
2. *The constructor and its arguments are determined:* $\mathrm{app}((\mathsf c_j\ M), w) = \mathrm{app}((\mathsf c_l\ M'), w') \Rightarrow j = l \curlywedge M = M' \curlywedge w = w'.$

In part 1, $w\ a$ on the left side is the list $w$ with $a$ added at the end (§1.4.2), and the right
side is an application. Part 2 says: different constructors have different values, and a value of a
constructor determines the arguments.

*Approach.* Induction on $w,$ for all $e$ and $a$ at once, because the first argument of $\mathrm{app}$ changes in its
equation.

*Proof of part 1.* By Induction on lists, where $Q(w)$ is:
$\bigwedge e \bigwedge a\ \mathrm{app}(e, w\ a) = (\mathrm{app}(e, w)\ a).$

1 *Base.*

> 2 **Any** expressions $e$ and $a.$
>
> 3 $\varepsilon\ a = a :: \varepsilon$ [Definition 1.16].
>
> 4 $\mathrm{app}(e, a :: \varepsilon) = \mathrm{app}((e\ a), \varepsilon)$ [definition of $\mathrm{app}$].
>
> 5 $\mathrm{app}(e, \varepsilon\ a) = \mathrm{app}((e\ a), \varepsilon)$ [equality, from 3 and 4].
>
> 6 $\mathrm{app}((e\ a), \varepsilon) = (e\ a)$ and $\mathrm{app}(e, \varepsilon) = e$ [definition of $\mathrm{app},$ twice].
>
> 7 $\mathrm{app}(e, \varepsilon\ a) = (\mathrm{app}(e, \varepsilon)\ a)$ [equality, from 5 and 6].

8 $Q(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

9 *Step.*

> 10 **Any** expression $b$ and any list of expressions $w.$
>
> > 11 **Suppose** $Q(w)$ (the induction hypothesis).
> >
> > > 12 **Any** expressions $e$ and $a.$
> > >
> > > 13 $(b :: w)\ a = b :: (w\ a)$ [Definition 1.16].
> > >
> > > 14 $\mathrm{app}(e, b :: (w\ a)) = \mathrm{app}((e\ b), w\ a)$ [definition of $\mathrm{app}$].
> > >
> > > 15 $\mathrm{app}(e, (b :: w)\ a) = \mathrm{app}((e\ b), w\ a)$ [equality, from 13 and 14].
> > >
> > > 16 $\mathrm{app}((e\ b), w\ a) = (\mathrm{app}((e\ b), w)\ a)$ [by $\bigwedge$ elimination, with $(e\ b)$ for $e,$ from the supposition 11].
> > >
> > > 17 $\mathrm{app}(e, b :: w) = \mathrm{app}((e\ b), w)$ [definition of $\mathrm{app}$].
> > >
> > > 18 $\mathrm{app}(e, (b :: w)\ a) = (\mathrm{app}(e, b :: w)\ a)$ [equality, from 15, 16 and 17].
> >
> > 19 $Q(b :: w)$ [by $\bigwedge$ introduction, which ends 12].
>
> 20 $Q(w) \Rightarrow Q(b :: w)$ [by $\Rightarrow$ introduction, which ends 11].

21 $\bigwedge b \bigwedge w\ (Q(w) \Rightarrow Q(b :: w))$ [by $\bigwedge$ introduction, which ends 10].

22 $\bigwedge w\ Q(w)$ [Induction on lists (§1.1), from 8 and 21]. ∎

*Approach.* Induction from the end, because part 1 separates the last argument. If one list is empty and the other one
is not, a constructor symbol would be an application. If both have a last argument, it is removed from both sides.

*Proof of part 2.* $e$ stands for the expression $(\mathsf c_j\ M),$ and $e'$ for $(\mathsf c_l\ M').$ $Q(w)$ is
$\bigwedge w'\ (\mathrm{app}(e, w) = \mathrm{app}(e', w') \Rightarrow j = l \curlywedge M = M' \curlywedge w = w').$
Let $j$ and $l$ be any numbers, and $M$ and $M'$ any expressions. The proof is by induction from the end (Lemma 1.11)
for the property $Q(w).$

1 *A constructor symbol is not an application.*

2 $\bigwedge a \bigwedge b\ (\mathsf c_j \ne (a\ b) \curlywedge \mathsf c_l \ne (a\ b))$ [Lemma 2.2, parts 2 and 3].

3 *An application to a list of arguments is an application.*

> 4 **Any** expressions $f$ and $g$ and any list of expressions $t.$
>
> 5 $t = \varepsilon \curlyvee \bigvee u \bigvee a\ t = u\ a$ [Lemma 1.8, part 1, and Lemma 1.10, part 1].
>
> > 6 **Case** $t = \varepsilon.$
> >
> > 7 $\mathrm{app}((f\ g), \varepsilon) = (f\ g)$ [definition of $\mathrm{app}$].
> >
> > 8 $\mathrm{app}((f\ g), t) = (f\ g)$ [equality, from 7 and the case 6].
> >
> > 9 $\bigvee b \bigvee d\ \mathrm{app}((f\ g), t) = (b\ d)$ [by $\bigvee$ introduction, twice, with $f$ for $b$ and $g$ for $d,$ from 8].
>
> > 10 **Case** $\bigvee u \bigvee a\ t = u\ a.$
> >
> > > 11 **Some** $u$ and $a$ such that $t = u\ a.$
> > >
> > > 12 $\mathrm{app}((f\ g), u\ a) = (\mathrm{app}((f\ g), u)\ a)$ [part 1, with $(f\ g)$ for $e$ and $u$ for $w$].
> > >
> > > 13 $\mathrm{app}((f\ g), t) = (\mathrm{app}((f\ g), u)\ a)$ [equality, from 12 and the choice in 11].
> > >
> > > 14 $\bigvee b \bigvee d\ \mathrm{app}((f\ g), t) = (b\ d)$ [by $\bigvee$ introduction, twice, with $\mathrm{app}((f\ g), u)$ for $b$ and $a$ for $d,$ from 13].
> >
> > 15 $\bigvee b \bigvee d\ \mathrm{app}((f\ g), t) = (b\ d)$ [by $\bigvee$ elimination on the case 10, twice, which ends 11. The letters $u$ and $a$ are not free in this statement].
>
> 16 $\bigvee b \bigvee d\ \mathrm{app}((f\ g), t) = (b\ d)$ [by $\curlyvee$ elimination on 5, which ends 6 and 10].

17 $\bigwedge f \bigwedge g \bigwedge t \bigvee b \bigvee d\ \mathrm{app}((f\ g), t) = (b\ d)$ [by $\bigwedge$ introduction, which ends 4].

18 *Base.*

> 19 **Any** list of expressions $w'.$
>
> > 20 **Suppose** $\mathrm{app}(e, \varepsilon) = \mathrm{app}(e', w').$
> >
> > 21 $\mathrm{app}(e, \varepsilon) = e$ [definition of $\mathrm{app}$].
> >
> > 22 $e = \mathrm{app}(e', w')$ [equality, from 21 and the supposition 20].
> >
> > 23 $w' = \varepsilon \curlyvee \bigvee t \bigvee a\ w' = t\ a$ [Lemma 1.8, part 1, and Lemma 1.10, part 1].
> >
> > > 24 **Case** $w' = \varepsilon.$
> > >
> > > 25 $\mathrm{app}(e', \varepsilon) = e'$ [definition of $\mathrm{app}$].
> > >
> > > 26 $e = e'$ [equality, from 22, 25 and the case 24].
> > >
> > > 27 $\mathsf c_j = \mathsf c_l \curlywedge M = M'$ [Lemma 2.2, part 4, from 26].
> > >
> > > 28 $j = l$ [by $\curlywedge$ elimination on 27, then Symbols (§1.1)].
> > >
> > > 29 $\varepsilon = w'$ [equality, from the case 24].
> > >
> > > 30 $j = l \curlywedge M = M' \curlywedge \varepsilon = w'$ [by $\curlywedge$ elimination on 27, then $\curlywedge$ introduction, twice, from 28 and 29].
> >
> > > 31 **Case** $\bigvee t \bigvee a\ w' = t\ a.$
> > >
> > > > 32 **Some** $t$ and $a$ such that $w' = t\ a.$
> > > >
> > > > 33 $\mathrm{app}(e', t\ a) = (\mathrm{app}(e', t)\ a)$ [part 1, with $e'$ for $e$ and $t$ for $w$].
> > > >
> > > > 34 $e = (\mathrm{app}(e', t)\ a)$ [equality, from 22, 33 and the choice in 32].
> > > >
> > > > 35 $\mathsf c_j = \mathrm{app}(e', t) \curlywedge M = a$ [Lemma 2.2, part 4, from 34].
> > > >
> > > > 36 $\bigvee b \bigvee d\ \mathrm{app}(e', t) = (b\ d)$ [by $\bigwedge$ elimination, with $\mathsf c_l$ for $f$ and $M'$ for $g,$ from 17].
> > > >
> > > > > 37 **Some** $b$ and $d$ such that $\mathrm{app}(e', t) = (b\ d).$
> > > > >
> > > > > 38 $\mathsf c_j = (b\ d)$ [by $\curlywedge$ elimination on 35, then equality, from the choice in 37].
> > > > >
> > > > > 39 $\mathsf c_j \ne (b\ d) \curlywedge \mathsf c_l \ne (b\ d)$ [by $\bigwedge$ elimination, twice, with $b$ for $a$ and $d$ for $b,$ from 2].
> > > > >
> > > > > 40 $\sharp$ [by $\curlywedge$ elimination on 39, then $\Rightarrow$ elimination, from 38].
> > > >
> > > > 41 $\sharp$ [by $\bigvee$ elimination on 36, twice, which ends 37].
> > > >
> > > > 42 $j = l \curlywedge M = M' \curlywedge \varepsilon = w'$ [by $\sharp$ elimination, from 41].
> > >
> > > 43 $j = l \curlywedge M = M' \curlywedge \varepsilon = w'$ [by $\bigvee$ elimination on the case 31, twice, which ends 32. The letters $t$ and $a$ are not free in this statement].
> >
> > 44 $j = l \curlywedge M = M' \curlywedge \varepsilon = w'$ [by $\curlyvee$ elimination on 23, which ends 24 and 31].
>
> 45 $\mathrm{app}(e, \varepsilon) = \mathrm{app}(e', w') \Rightarrow j = l \curlywedge M = M' \curlywedge \varepsilon = w'$ [by $\Rightarrow$ introduction, which ends 20].

46 $Q(\varepsilon)$ [by $\bigwedge$ introduction, which ends 19].

47 *Step.*

> 48 **Any** list of expressions $w$ and any expression $a.$
>
> > 49 **Suppose** $Q(w)$ (the induction hypothesis).
> >
> > > 50 **Any** list of expressions $w'.$
> > >
> > > > 51 **Suppose** $\mathrm{app}(e, w\ a) = \mathrm{app}(e', w').$
> > > >
> > > > 52 $\mathrm{app}(e, w\ a) = (\mathrm{app}(e, w)\ a)$ [part 1].
> > > >
> > > > 53 $(\mathrm{app}(e, w)\ a) = \mathrm{app}(e', w')$ [equality, from 52 and the supposition 51].
> > > >
> > > > 54 $w' = \varepsilon \curlyvee \bigvee t \bigvee b\ w' = t\ b$ [Lemma 1.8, part 1, and Lemma 1.10, part 1].
> > > >
> > > > > 55 **Case** $w' = \varepsilon.$
> > > > >
> > > > > 56 $\mathrm{app}(e', \varepsilon) = e'$ [definition of $\mathrm{app}$].
> > > > >
> > > > > 57 $(\mathrm{app}(e, w)\ a) = e'$ [equality, from 53, 56 and the case 55].
> > > > >
> > > > > 58 $\mathrm{app}(e, w) = \mathsf c_l \curlywedge a = M'$ [Lemma 2.2, part 4, from 57].
> > > > >
> > > > > 59 $\bigvee b \bigvee d\ \mathrm{app}(e, w) = (b\ d)$ [by $\bigwedge$ elimination, with $\mathsf c_j$ for $f,$ $M$ for $g$ and $w$ for $t,$ from 17].
> > > > >
> > > > > > 60 **Some** $b$ and $d$ such that $\mathrm{app}(e, w) = (b\ d).$
> > > > > >
> > > > > > 61 $\mathsf c_l = (b\ d)$ [by $\curlywedge$ elimination on 58, then equality, from the choice in 60].
> > > > > >
> > > > > > 62 $\mathsf c_j \ne (b\ d) \curlywedge \mathsf c_l \ne (b\ d)$ [by $\bigwedge$ elimination, twice, with $b$ for $a$ and $d$ for $b,$ from 2].
> > > > > >
> > > > > > 63 $\sharp$ [by $\curlywedge$ elimination on 62, then $\Rightarrow$ elimination, from 61].
> > > > >
> > > > > 64 $\sharp$ [by $\bigvee$ elimination on 59, twice, which ends 60].
> > > > >
> > > > > 65 $j = l \curlywedge M = M' \curlywedge w\ a = w'$ [by $\sharp$ elimination, from 64].
> > > >
> > > > > 66 **Case** $\bigvee t \bigvee b\ w' = t\ b.$
> > > > >
> > > > > > 67 **Some** $t$ and $b$ such that $w' = t\ b.$
> > > > > >
> > > > > > 68 $\mathrm{app}(e', t\ b) = (\mathrm{app}(e', t)\ b)$ [part 1, with $e',$ $t$ and $b$ for $e,$ $w$ and $a$].
> > > > > >
> > > > > > 69 $(\mathrm{app}(e, w)\ a) = (\mathrm{app}(e', t)\ b)$ [equality, from 53, 68 and the choice in 67].
> > > > > >
> > > > > > 70 $\mathrm{app}(e, w) = \mathrm{app}(e', t) \curlywedge a = b$ [Lemma 2.2, part 4, from 69].
> > > > > >
> > > > > > 71 $j = l \curlywedge M = M' \curlywedge w = t$ [by $\curlywedge$ elimination on 70, then $\bigwedge$ elimination, with $t$ for $w',$ from the supposition 49].
> > > > > >
> > > > > > 72 $w\ a = w'$ [by $\curlywedge$ elimination on 70 and 71, then equality, from the choice in 67].
> > > > > >
> > > > > > 73 $j = l \curlywedge M = M' \curlywedge w\ a = w'$ [by $\curlywedge$ elimination on 71, then $\curlywedge$ introduction, twice, from 72].
> > > > >
> > > > > 74 $j = l \curlywedge M = M' \curlywedge w\ a = w'$ [by $\bigvee$ elimination on the case 66, twice, which ends 67. The letters $t$ and $b$ are not free in this statement].
> > > >
> > > > 75 $j = l \curlywedge M = M' \curlywedge w\ a = w'$ [by $\curlyvee$ elimination on 54, which ends 55 and 66].
> > >
> > > 76 $\mathrm{app}(e, w\ a) = \mathrm{app}(e', w') \Rightarrow j = l \curlywedge M = M' \curlywedge w\ a = w'$ [by $\Rightarrow$ introduction, which ends 51].
> >
> > 77 $Q(w\ a)$ [by $\bigwedge$ introduction, which ends 50].
>
> 78 $Q(w) \Rightarrow Q(w\ a)$ [by $\Rightarrow$ introduction, which ends 49].

79 $\bigwedge w \bigwedge a\ (Q(w) \Rightarrow Q(w\ a))$ [by $\bigwedge$ introduction, which ends 48].

80 $\bigwedge w\ Q(w)$ [Lemma 1.11, from 46 and 79].

81 $\bigwedge j \bigwedge l \bigwedge M \bigwedge M' \bigwedge w\ Q(w)$ [by $\bigwedge$ introduction, which ends the scope of $j,$ $l,$ $M$ and $M'$]. ∎

So the built elements of every inductive type are freely generated, in this sense:

- *Every built element is reached.* It is an entry of a construction [Definitions 1.19 and
  4.5]. So a statement about all built elements can be proved by induction [Lemma 1.15, part 3].
- *It is reached in only one way.* Its last constructor and the arguments are determined [Lemma 4.1,
  part 2].

Both are facts about strings of symbols. The rules of $\mathbf T$ were used only to say which other
arguments are allowed.

### 4.5.3 The numerals

For $\mathsf N,$ there are no other arguments. So the built elements can be listed.

**Definition 4.6 (numeral).** The ***numeral*** $\mathrm{num}(n)$ is an expression. It is defined by
recursion on $n$:

$$\mathrm{num}(0) = \mathsf{zero} \qquad\qquad \mathrm{num}(n + 1) = (\mathsf{succ}\ \mathrm{num}(n))$$

For example, $\mathrm{num}(2)$ is $\mathsf{succ}\ (\mathsf{succ}\ \mathsf{zero}).$

**Theorem 4.2 (the built elements of $\mathsf N$ are the numerals).** Let $\Gamma$ be a context, and let $\mathrm{Built}(e)$ say that $e$ is a
built element of $\mathsf N$ in $\Gamma.$

1. *Numerals are derivable:* $\mathrm{Der}(\Gamma\ \mathsf{ctx}) \Rightarrow \mathrm{Der}(\Gamma \vdash \mathrm{num}(n) : \mathsf N).$
2. *The built elements are the numerals:* $\mathrm{Built}(e) \Leftrightarrow \bigvee n\ e = \mathrm{num}(n).$
3. *Different numbers have different numerals:* $\mathrm{num}(j) = \mathrm{num}(k) \Rightarrow j = k.$

So the built elements of $\mathsf N$ correspond to the numbers of the Description, one to one.

*Approach.* Induction on $n,$ with the rule *Elimination* in the step.

*Proof of part 1.* $Q(n)$ is $\mathrm{Der}(\Gamma \vdash \mathrm{num}(n) : \mathsf N).$ Suppose that
$\mathrm{Der}(\Gamma\ \mathsf{ctx}).$

1 $\mathrm{Der}(\Gamma \vdash \mathsf{zero} : \mathsf N) \curlywedge \mathrm{Der}(\Gamma \vdash \mathsf{succ} : (\Pi \mathsf v_1 : \mathsf N.\ \mathsf N))$ [rule *Weakening*, twice, from the supposition of the proof and the derivation in §4.4, in which these two judgments are derived for the empty context].

2 $Q(0)$ [by $\curlywedge$ elimination on 1, then Definition 4.6].

3 *Step.*

> 4 **Any** number $n.$
>
> > 5 **Suppose** $Q(n)$ (the induction hypothesis).
> >
> > 6 $\mathrm{Der}(\Gamma \vdash (\mathsf{succ}\ \mathrm{num}(n)) : \mathsf N[\mathrm{num}(n)/\mathsf v_1])$ [by $\curlywedge$ elimination on 1, then rule *Elimination*, from the supposition 5].
> >
> > 7 $\mathsf N[\mathrm{num}(n)/\mathsf v_1] = \mathsf N$ [Definition 2.6, because $\mathsf v_1$ is not free in $\mathsf N$ (Definition 2.4)].
> >
> > 8 $\mathrm{Der}(\Gamma \vdash (\mathsf{succ}\ \mathrm{num}(n)) : \mathsf N)$ [equality, from 6 and 7].
> >
> > 9 $Q(n + 1)$ [Definition 4.6, from 8].
>
> 10 $Q(n) \Rightarrow Q(n + 1)$ [by $\Rightarrow$ introduction, which ends 5].

11 $\bigwedge n\ (Q(n) \Rightarrow Q(n + 1))$ [by $\bigwedge$ introduction, which ends 4].

12 $\bigwedge n\ Q(n)$ [Induction on numbers (§1.1), from 2 and 11].

13 $\mathrm{Der}(\Gamma\ \mathsf{ctx}) \Rightarrow \bigwedge n\ Q(n)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* We first write out what Definition 4.5 says for $\mathsf N.$ Then each direction is an induction: from
left to right on the construction of $e,$ and from right to left on $n.$

*Proof of part 2.* $\mathrm{Num}(e)$ is $\bigvee n\ e = \mathrm{num}(n).$ $P(e, s)$ is
$e = \mathsf{zero} \curlyvee \bigvee a\ (\mathrm{Occurs}(a, s) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, a) \curlywedge e = (\mathsf{succ}\ a)).$
$\mathrm{Follows}(e, s)$ is the property of Definition 4.5 for $\mathsf N.$ In $\mathsf N,$ the bound variable of the
$\mu$-expression is $\mathsf v_0.$ So $\mathrm{con}(B, 0)$ is $\mathsf v_0,$ and $\mathrm{con}(B, 1)$ is
$(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0).$

1 We show that $\bigwedge e \bigwedge s\ (\mathrm{Follows}(e, s) \Leftrightarrow P(e, s)).$ "The six statements" are those of Definition 4.5.

> 2 **Any** expression $e$ and any list of expressions $s.$
>
> 3 $\mathrm{number}(B) = 2 \curlywedge \mathrm{arity}(\mathrm{con}(B, 0)) = 0 \curlywedge \mathrm{arity}(\mathrm{con}(B, 1)) = 1$ [definitions of $\mathrm{number}$ and $\mathrm{arity}$].
>
> 4 $\bigwedge j\ (j < 2 \Leftrightarrow j = 0 \curlyvee j = 1)$ [Lemma 1.3, parts 1, 6, 7 and 8].
>
> 5 If $j$ is $0,$ there is a list $w$ for which the six statements are true if and only if $e = \mathsf{zero}$ [by $\curlywedge$ elimination on 3. By the second statement, $w$ has no entries, and is $\varepsilon$ (Definition 1.14). Then the third statement is $e = \mathsf{zero}.$ The first one is true, and the last three are true because $\varepsilon$ has no entries (Lemma 1.13, part 1)].
>
> 6 If $j$ is $1,$ there is a list $w$ for which the six statements are true if and only if $\bigvee a\ (\mathrm{Occurs}(a, s) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, a) \curlywedge e = (\mathsf{succ}\ a))$ [by $\curlywedge$ elimination on 3. By the second statement, $w$ is $a :: \varepsilon$ for some expression $a$ (Definition 1.14). Its only entry is $a$ (Lemma 1.13, parts 1 and 2). Then the third statement is $e = (\mathsf{succ}\ a),$ and the fourth one is $\sim\negthinspace \mathrm{Free}(\mathsf v_0, a).$ $\mathrm{inner}$ gives $a :: \varepsilon,$ and the fifth statement is $\mathrm{Occurs}(a, s).$ $\mathrm{outer}$ gives $\varepsilon,$ and the sixth statement is true. The first one is true too].
>
> 7 $\mathrm{Follows}(e, s)$ if and only if there are a number $j$ and a list $w$ for which the six statements are true [Definition 4.5].
>
> 8 $\mathrm{Follows}(e, s) \Leftrightarrow P(e, s)$ [by $\curlywedge$ elimination on 3, then equivalence, from 4, 5, 6 and 7].

9 $\bigwedge e \bigwedge s\ (\mathrm{Follows}(e, s) \Leftrightarrow P(e, s))$ [by $\bigwedge$ introduction, which ends 2].

10 *From left to right.* We use Lemma 1.15, part 3, where the property is $\mathrm{Num}(e).$

> 11 **Any** expression $e$ and any list of expressions $s.$
>
> > 12 **Suppose** $\mathrm{Follows}(e, s) \curlywedge \bigwedge a\ (\mathrm{Occurs}(a, s) \Rightarrow \mathrm{Built}(a) \curlywedge \mathrm{Num}(a)).$
> >
> > 13 $P(e, s)$ [by $\curlywedge$ elimination on the supposition 12, then equivalence, from 9].
> >
> > > 14 **Case** $e = \mathsf{zero}.$
> > >
> > > 15 $e = \mathrm{num}(0)$ [Definition 4.6, from the case 14].
> > >
> > > 16 $\mathrm{Num}(e)$ [by $\bigvee$ introduction, with $0$ for $n,$ from 15].
> >
> > > 17 **Case** $\bigvee a\ (\mathrm{Occurs}(a, s) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, a) \curlywedge e = (\mathsf{succ}\ a)).$
> > >
> > > > 18 **Some** $a$ such that $\mathrm{Occurs}(a, s) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, a) \curlywedge e = (\mathsf{succ}\ a).$
> > > >
> > > > 19 $\mathrm{Built}(a) \curlywedge \mathrm{Num}(a)$ [by $\curlywedge$ elimination on the supposition 12 and the choice in 18, then $\bigwedge$ elimination].
> > > >
> > > > 20 $\bigvee n\ a = \mathrm{num}(n)$ [by $\curlywedge$ elimination, from 19].
> > > >
> > > > > 21 **Some** $n$ such that $a = \mathrm{num}(n).$
> > > > >
> > > > > 22 $e = (\mathsf{succ}\ \mathrm{num}(n))$ [by $\curlywedge$ elimination on the choice in 18, then equality, from the choice in 21].
> > > > >
> > > > > 23 $e = \mathrm{num}(n + 1)$ [Definition 4.6, from 22].
> > > > >
> > > > > 24 $\mathrm{Num}(e)$ [by $\bigvee$ introduction, with $n + 1$ for $n,$ from 23].
> > > >
> > > > 25 $\mathrm{Num}(e)$ [by $\bigvee$ elimination on 20, which ends 21. The letters $a$ and $n$ are not free in this statement].
> > >
> > > 26 $\mathrm{Num}(e)$ [by $\bigvee$ elimination on the case 17, which ends 18. The letters $a$ and $n$ are not free in this statement].
> >
> > 27 $\mathrm{Num}(e)$ [by $\curlyvee$ elimination on 13, which ends 14 and 17].
>
> 28 $\mathrm{Follows}(e, s) \curlywedge \bigwedge a\ (\mathrm{Occurs}(a, s) \Rightarrow \mathrm{Built}(a) \curlywedge \mathrm{Num}(a)) \Rightarrow \mathrm{Num}(e)$ [by $\Rightarrow$ introduction, which ends 12].

29 $\bigwedge e \bigwedge s\ (\mathrm{Follows}(e, s) \curlywedge \bigwedge a\ (\mathrm{Occurs}(a, s) \Rightarrow \mathrm{Built}(a) \curlywedge \mathrm{Num}(a)) \Rightarrow \mathrm{Num}(e))$ [by $\bigwedge$ introduction, which ends 11].

30 $\bigwedge e\ (\mathrm{Built}(e) \Rightarrow \mathrm{Num}(e))$ [Lemma 1.15, part 3, from 29].

31 *From right to left.* We use Induction on $n,$ where $P'(n)$ is $\mathrm{Built}(\mathrm{num}(n)) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, \mathrm{num}(n)).$

32 $\mathrm{Built}(\mathsf{zero})$ [Lemma 1.15, part 1, with $\varepsilon$ for $s,$ from 9 and Lemma 1.13, part 1].

33 $\sim\negthinspace \mathrm{Free}(\mathsf v_0, \mathsf{zero})$ [Definition 2.4].

34 $\mathrm{Built}(\mathsf{zero}) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, \mathsf{zero})$ [by $\curlywedge$ introduction, from 32 and 33].

35 $P'(0)$ [Definition 4.6, from 34].

> 36 **Any** number $n.$
>
> > 37 **Suppose** $\mathrm{Built}(\mathrm{num}(n)) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, \mathrm{num}(n))$ (the induction hypothesis).
> >
> > 38 $\mathrm{Built}(\mathrm{num}(n + 1))$ [by $\curlywedge$ elimination on the supposition 37, then Lemma 1.15, part 1, with $\mathrm{num}(n) :: \varepsilon$ for $s,$ from 9, Definition 4.6 and Lemma 1.13, parts 1 and 2].
> >
> > 39 $\sim\negthinspace \mathrm{Free}(\mathsf v_0, \mathrm{num}(n + 1))$ [by $\curlywedge$ elimination on the supposition 37, then Definition 2.4 and Definition 4.6].
> >
> > 40 $P'(n + 1)$ [by $\curlywedge$ introduction, from 38 and 39].
>
> 41 $P'(n) \Rightarrow P'(n + 1)$ [by $\Rightarrow$ introduction, which ends 37].

42 $\bigwedge n\ (P'(n) \Rightarrow P'(n + 1))$ [by $\bigwedge$ introduction, which ends 36].

43 $\bigwedge n\ P'(n)$ [Induction on numbers (§1.1), from 35 and 42].

> 44 **Any** expression $e.$
>
> > 45 **Suppose** $\mathrm{Num}(e).$
> >
> > > 46 **Some** $n$ such that $e = \mathrm{num}(n).$
> > >
> > > 47 $\mathrm{Built}(\mathrm{num}(n)) \curlywedge \sim\negthinspace \mathrm{Free}(\mathsf v_0, \mathrm{num}(n))$ [by $\bigwedge$ elimination, from 43].
> > >
> > > 48 $\mathrm{Built}(e)$ [by $\curlywedge$ elimination on 47, then equality, from the choice in 46].
> >
> > 49 $\mathrm{Built}(e)$ [by $\bigvee$ elimination on the supposition 45, which ends 46. The letter $n$ is not free in this statement].
>
> 50 $\mathrm{Num}(e) \Rightarrow \mathrm{Built}(e)$ [by $\Rightarrow$ introduction, which ends 45].
>
> 51 $\mathrm{Built}(e) \Rightarrow \mathrm{Num}(e)$ [by $\bigwedge$ elimination, from 30].
>
> 52 $\mathrm{Built}(e) \Leftrightarrow \mathrm{Num}(e)$ [by $\curlywedge$ introduction, from 51 and 50].

53 $\bigwedge e\ (\mathrm{Built}(e) \Leftrightarrow \mathrm{Num}(e))$ [by $\bigwedge$ introduction, which ends 44]. ∎

*Approach.* Induction on $j,$ for all $k$ at once. A numeral for $0$ is not an application of $\mathsf{succ},$ and
from two such applications, $\mathsf{succ}$ can be removed.

*Proof of part 3.* By Induction on $j,$ where $Q(j)$ is:
$\bigwedge k\ (\mathrm{num}(j) = \mathrm{num}(k) \Rightarrow j = k).$

1 *Zero is not a successor numeral.*

> 2 **Any** number $n.$
>
> > 3 **Suppose** $\mathsf{zero} = (\mathsf{succ}\ \mathrm{num}(n)).$
> >
> > 4 $0 = 1 \curlywedge \mathsf N = \mathsf N \curlywedge \varepsilon = \mathrm{num}(n) :: \varepsilon$ [Lemma 4.1, part 2, with $\varepsilon$ and $\mathrm{num}(n) :: \varepsilon$ for $w$ and $w',$ from the supposition 3].
> >
> > 5 $\sharp$ [by $\curlywedge$ elimination on 4, then $\Rightarrow$ elimination, from Numbers (§1.1)].
>
> 6 $\mathsf{zero} \ne (\mathsf{succ}\ \mathrm{num}(n))$ [by $\Rightarrow$ introduction, which ends 3].

7 $\bigwedge n\ \mathsf{zero} \ne (\mathsf{succ}\ \mathrm{num}(n))$ [by $\bigwedge$ introduction, which ends 2].

8 *Base.*

9 $0 = 0$ [equality].

10 $\mathrm{num}(0) = \mathrm{num}(0) \Rightarrow 0 = 0$ [by $\Rightarrow$ introduction, from 9].

> 11 **Any** number $n.$
>
> > 12 **Suppose** $\mathrm{num}(0) = \mathrm{num}(n + 1).$
> >
> > 13 $\mathsf{zero} = (\mathsf{succ}\ \mathrm{num}(n))$ [Definition 4.6, from the supposition 12].
> >
> > 14 $\mathsf{zero} \ne (\mathsf{succ}\ \mathrm{num}(n))$ [by $\bigwedge$ elimination, from 7].
> >
> > 15 $\sharp$ [by $\Rightarrow$ elimination, from 14 and 13].
> >
> > 16 $0 = n + 1$ [by $\sharp$ elimination, from 15].
>
> 17 $\mathrm{num}(0) = \mathrm{num}(n + 1) \Rightarrow 0 = n + 1$ [by $\Rightarrow$ introduction, which ends 12].

18 $\bigwedge n\ (\mathrm{num}(0) = \mathrm{num}(n + 1) \Rightarrow 0 = n + 1)$ [by $\bigwedge$ introduction, which ends 11].

> 19 **Any** number $k.$
>
> 20 $k = 0 \curlyvee \bigvee n\ k = n + 1$ [Lemma 1.1, part 1, with $k$ for $n$ and $n$ for $k$].
>
> > 21 **Case** $k = 0.$
> >
> > 22 $\mathrm{num}(0) = \mathrm{num}(k) \Rightarrow 0 = k$ [equality, from 10 and the case 21].
>
> > 23 **Case** $\bigvee n\ k = n + 1.$
> >
> > > 24 **Some** $n$ such that $k = n + 1.$
> > >
> > > 25 $\mathrm{num}(0) = \mathrm{num}(n + 1) \Rightarrow 0 = n + 1$ [by $\bigwedge$ elimination, from 18].
> > >
> > > 26 $\mathrm{num}(0) = \mathrm{num}(k) \Rightarrow 0 = k$ [equality, from 25 and the choice in 24].
> >
> > 27 $\mathrm{num}(0) = \mathrm{num}(k) \Rightarrow 0 = k$ [by $\bigvee$ elimination on the case 23, which ends 24. The letter $n$ is not free in this statement].
>
> 28 $\mathrm{num}(0) = \mathrm{num}(k) \Rightarrow 0 = k$ [by $\curlyvee$ elimination on 20, which ends 21 and 23].

29 $Q(0)$ [by $\bigwedge$ introduction, which ends 19].

30 *Step.*

> 31 **Any** number $j.$
>
> > 32 **Suppose** $Q(j)$ (the induction hypothesis).
> >
> > > 33 **Suppose** $\mathrm{num}(j + 1) = \mathrm{num}(0).$
> > >
> > > 34 $(\mathsf{succ}\ \mathrm{num}(j)) = \mathsf{zero}$ [Definition 4.6, from the supposition 33].
> > >
> > > 35 $\mathsf{zero} = (\mathsf{succ}\ \mathrm{num}(j))$ [equality, from 34].
> > >
> > > 36 $\mathsf{zero} \ne (\mathsf{succ}\ \mathrm{num}(j))$ [by $\bigwedge$ elimination, with $j$ for $n,$ from 7].
> > >
> > > 37 $\sharp$ [by $\Rightarrow$ elimination, from 36 and 35].
> > >
> > > 38 $j + 1 = 0$ [by $\sharp$ elimination, from 37].
> >
> > 39 $\mathrm{num}(j + 1) = \mathrm{num}(0) \Rightarrow j + 1 = 0$ [by $\Rightarrow$ introduction, which ends 33].
> >
> > > 40 **Any** number $n.$
> > >
> > > > 41 **Suppose** $\mathrm{num}(j + 1) = \mathrm{num}(n + 1).$
> > > >
> > > > 42 $\mathsf{succ} = \mathsf{succ} \curlywedge \mathrm{num}(j) = \mathrm{num}(n)$ [Definition 4.6 and Lemma 2.2, part 4, from the supposition 41].
> > > >
> > > > 43 $j = n$ [by $\curlywedge$ elimination on 42, then $\bigwedge$ elimination, with $n$ for $k,$ from the supposition 32].
> > > >
> > > > 44 $j + 1 = n + 1$ [equality, from 43].
> > >
> > > 45 $\mathrm{num}(j + 1) = \mathrm{num}(n + 1) \Rightarrow j + 1 = n + 1$ [by $\Rightarrow$ introduction, which ends 41].
> >
> > 46 $\bigwedge n\ (\mathrm{num}(j + 1) = \mathrm{num}(n + 1) \Rightarrow j + 1 = n + 1)$ [by $\bigwedge$ introduction, which ends 40].
> >
> > > 47 **Any** number $k.$
> > >
> > > 48 $k = 0 \curlyvee \bigvee n\ k = n + 1$ [Lemma 1.1, part 1, with $k$ for $n$ and $n$ for $k$].
> > >
> > > > 49 **Case** $k = 0.$
> > > >
> > > > 50 $\mathrm{num}(j + 1) = \mathrm{num}(k) \Rightarrow j + 1 = k$ [equality, from 39 and the case 49].
> > >
> > > > 51 **Case** $\bigvee n\ k = n + 1.$
> > > >
> > > > > 52 **Some** $n$ such that $k = n + 1.$
> > > > >
> > > > > 53 $\mathrm{num}(j + 1) = \mathrm{num}(n + 1) \Rightarrow j + 1 = n + 1$ [by $\bigwedge$ elimination, from 46].
> > > > >
> > > > > 54 $\mathrm{num}(j + 1) = \mathrm{num}(k) \Rightarrow j + 1 = k$ [equality, from 53 and the choice in 52].
> > > >
> > > > 55 $\mathrm{num}(j + 1) = \mathrm{num}(k) \Rightarrow j + 1 = k$ [by $\bigvee$ elimination on the case 51, which ends 52. The letter $n$ is not free in this statement].
> > >
> > > 56 $\mathrm{num}(j + 1) = \mathrm{num}(k) \Rightarrow j + 1 = k$ [by $\curlyvee$ elimination on 48, which ends 49 and 51].
> >
> > 57 $Q(j + 1)$ [by $\bigwedge$ introduction, which ends 47].
>
> 58 $Q(j) \Rightarrow Q(j + 1)$ [by $\Rightarrow$ introduction, which ends 32].

59 $\bigwedge j\ (Q(j) \Rightarrow Q(j + 1))$ [by $\bigwedge$ introduction, which ends 31].

60 $\bigwedge j\ Q(j)$ [Induction on numbers (§1.1), from 29 and 59]. ∎

**Calculating values.** Let $b$ and $g$ be what is given for $\mathsf{zero}$ and $\mathsf{succ}.$
$\mathrm{val}(n)$ is an expression in which the recursor is no longer applied to a numeral. It is
defined by recursion on $n$:

$$\mathrm{val}(0) = b \qquad\qquad \mathrm{val}(n + 1) = ((g\ \mathrm{num}(n))\ \mathrm{val}(n))$$

For example, $\mathrm{val}(2)$ is $g\ (\mathsf{succ}\ \mathsf{zero})\ (g\ \mathsf{zero}\ b).$

**Theorem 4.3 (a recursor computes the values of a recursion).** Let $h$ be $\mathsf r_k\ \mathsf N\ V\ b\ g.$ Let
$\mathsf v_n$ be a variable that does not occur in $V,$ and let $D$ be the type
$(\Pi \mathsf v_n : \mathsf N.\ ((V\ \mathsf v_n) \to (V\ (\mathsf{succ}\ \mathsf v_n)))).$ Suppose
that these four judgments are derivable:

1. $\Gamma\ \mathsf{ctx}$
2. $\Gamma \vdash b : (V\ \mathsf{zero})$
3. $\Gamma \vdash g : D$
4. $\Gamma \vdash h : (\Pi \mathsf v_n : \mathsf N.\ (V\ \mathsf v_n))$

Then, for every number $m,$ this judgment is derivable:

$$\Gamma \vdash (h\ \mathrm{num}(m)) \equiv \mathrm{val}(m) : (V\ \mathrm{num}(m))$$

*Approach.* Induction on $m.$ In each step, the rule *Computation of recursors* is used once, and the induction
hypothesis replaces $(h\ \mathrm{num}(m))$ by its value. That each value has the right type is proved at the same
time. The first steps make sure that no variable is changed by a substitution.

*Proof.* $a$ stands for $\mathrm{num}(m).$ $Q(m)$ says that these two judgments are derivable:
$\Gamma \vdash (h\ a) \equiv \mathrm{val}(m) : (V\ a),$ and $\Gamma \vdash \mathrm{val}(m) : (V\ a).$ The arrow in $D$
stands for $(\Pi \mathsf v_l : (V\ \mathsf v_n).\ (V\ (\mathsf{succ}\ \mathsf v_n))),$ where $\mathsf v_l$ is the new
variable for $(V\ (\mathsf{succ}\ \mathsf v_n))$ (§2.5).

1 *Variables.*

2 $\bigwedge x \bigwedge e\ (\mathrm{Free}(x, e) \Rightarrow \mathrm{Occurs}(x, e))$ [induction on expressions, from Definition 2.4 and Lemma 1.13, parts 2 and 3. If $x$ is free in a single symbol, this symbol is $x.$ If $x$ is free in an expression of another form, it is free in a direct part, and all symbols of the direct part occur in the expression].

3 $\bigwedge x\ (\sim\negthinspace \mathrm{Free}(x, \mathsf N) \curlywedge \sim\negthinspace \mathrm{Free}(x, a)),$ for every $m$ [Definition 2.4 for $\mathsf N,$ and, for $a,$ Induction on numbers (§1.1) on $m,$ from Definition 2.4 and Definition 4.6].

4 $\sim\negthinspace \mathrm{Occurs}(\mathsf v_l, V)$ and $\mathsf v_l \ne \mathsf v_n$ [Lemma 2.4, part 2, and Lemma 1.13, parts 2 and 3].

5 The substitution $[a/\mathsf v_n]$ does not change $V,$ $\mathsf N$ and $\mathsf{succ},$ and no substitution for $\mathsf v_l$ changes $(V\ (\mathsf{succ}\ a))$ [Definition 2.6, from 2, 3 and 4, because $\mathsf v_n$ does not occur in $V$].

6 $\Gamma \vdash a : \mathsf N$ is derivable, for every $m$ [Theorem 4.2, part 1, from the first supposition of the theorem].

7 $\Gamma \vdash (h\ a) : (V\ a)$ is derivable, for every $m$ [rule *Elimination*, from the fourth supposition of the theorem, 6 and 5].

8 *Base.*

9 $\Gamma \vdash (h\ \mathsf{zero}) \equiv b : (V\ \mathsf{zero})$ [rule *Computation of recursors*, from 7 for $m = 0$ and Definition 4.6. $\mathrm{result}$ is $b,$ because $w$ is $\varepsilon$ (Definition 4.3)].

10 $Q(0)$ [Definition 4.6 and definition of $\mathrm{val},$ from 9 and the second supposition of the theorem].

11 *Step.*

> 12 **Any** number $m.$
>
> > 13 **Suppose** $Q(m)$ (the induction hypothesis).
> >
> > 14 $\Gamma \vdash (h\ (\mathsf{succ}\ a)) \equiv ((g\ a)\ (h\ a)) : (V\ (\mathsf{succ}\ a))$ [rule *Computation of recursors*, from 7 for $m + 1$ and Definition 4.6. The right side is $\mathrm{result}$ for $w = a :: \varepsilon$ (Definition 4.3). Condition 4 of the rule is fulfilled by 3].
> >
> > 15 $\Gamma \vdash (g\ a) : (\Pi \mathsf v_l : (V\ a).\ (V\ (\mathsf{succ}\ a)))$ [rule *Elimination*, from the third supposition of the theorem and 6. By 3, 4 and 5, this is the type that the substitution $[a/\mathsf v_n]$ gives, and $\mathsf v_l$ is not renamed (Definition 2.6)].
> >
> > 16 $\Gamma \vdash (g\ a) \equiv (g\ a) : (\Pi \mathsf v_l : (V\ a).\ (V\ (\mathsf{succ}\ a)))$ [rule *Reflexivity*, from 15].
> >
> > 17 $\Gamma \vdash ((g\ a)\ (h\ a)) \equiv ((g\ a)\ \mathrm{val}(m)) : (V\ (\mathsf{succ}\ a))$ [rule *Equal applications*, from 16, the supposition 13 and 5].
> >
> > 18 $\Gamma \vdash (h\ (\mathsf{succ}\ a)) \equiv \mathrm{val}(m + 1) : (V\ (\mathsf{succ}\ a))$ [rule *Transitivity* and definition of $\mathrm{val},$ from 14 and 17].
> >
> > 19 $\Gamma \vdash \mathrm{val}(m + 1) : (V\ (\mathsf{succ}\ a))$ [rule *Right side*, from 18].
> >
> > 20 $Q(m + 1)$ [Definition 4.6, from 18 and 19].
>
> 21 $Q(m) \Rightarrow Q(m + 1)$ [by $\Rightarrow$ introduction, which ends 13].

22 $\bigwedge m\ (Q(m) \Rightarrow Q(m + 1))$ [by $\bigwedge$ introduction, which ends 12].

23 $\bigwedge m\ Q(m)$ [Induction on numbers (§1.1), from 10 and 22]. ∎

**Example (doubling $2$).** For the function that doubles a number (§4.1.1), $\mathrm{val}(2)$ is
$g\ (\mathsf{succ}\ \mathsf{zero})\ (g\ \mathsf{zero}\ \mathsf{zero}),$ where $g$ is
$\lambda y : \mathsf N.\ \lambda z : \mathsf N.\ \mathsf{succ}\ (\mathsf{succ}\ z).$ By the rule
*Computation* and the rules for equality (§3.2.4), $g\ \mathsf{zero}\ \mathsf{zero}$ is equal to
$\mathrm{num}(2),$ and $\mathrm{val}(2)$ is equal to $\mathrm{num}(4).$

## 4.6 Families of types

This section has three parts: *Two examples* (§4.6.1), *The definitions and rules for families*
(§4.6.2), and *Equality* (§4.6.3).

A definition can also introduce a type for each element of another type.

### 4.6.1 Two examples

**Lists of a given length.** Let $A$ be a type in $\mathsf U_0.$ For each number, there is the type
of the lists of elements of $A$ that have this length. All of these types are defined together. In
the following expression, $x$ stands for a function that gives the type of the lists for each
length:

$$\mu x : \mathsf N \to \mathsf U_0.\ x\ \mathsf{zero} \mid \Pi y : \mathsf N.\ A \to x\ y \to x\ (\mathsf{succ}\ y) \mid \mathsf{end}$$

The first constructor is the list of length $0.$ The second one takes a number $y,$ an element of
$A$ and a list of length $y,$ and gives a list of length $\mathsf{succ}\ y.$

**Equality.** Let $a$ be an element of $A.$ For each element $b$ of $A,$ there is the type of the
proofs that $a$ is equal to $b$:

$$\mu x : A \to \mathsf U_0.\ x\ a \mid \mathsf{end}$$

The only constructor is a proof that $a$ is equal to $a.$ If $b$ is not equal to $a,$ no constructor
gives an element of the type for $b.$

**Indices.** In $x\ \mathsf{zero}$ and $x\ a,$ the arguments of $x$ are called ***indices***. They
say to which type of the family an element belongs.

### 4.6.2 The definitions and rules for families

From here on, $M$ is $(\mu x : A.\ B),$ where $A$ is $\mathsf U_i,$ or the type of a family of types
in $\mathsf U_i.$ The definitions of §4.2 and §4.3 are changed in few places. If $A$ is
$\mathsf U_i,$ they give the same values as before.

**Definition 4.7 (families).**

1. $\mathrm{Kind}(A, i)$ says that $A$ is the type of a family of types in $\mathsf U_i,$ or $\mathsf U_i$ itself. $\mathrm{Goal}(C, x)$ says that $C$ is $x,$ or $x$ applied to indices in which $x$ is not free. Both are defined by recursion on expressions:

   | Statement | Form of the expression | It stands for |
   |---|---|---|
   | $\mathrm{Kind}(A, i)$ | $A$ is $\mathsf U_j$ | $j = i$ |
   | | $A$ is $(\Pi y : D.\ E)$ | $\mathrm{Kind}(E, i)$ |
   | | $A$ has any other form | $\sharp$ |
   | $\mathrm{Goal}(C, x)$ | $C$ is a variable $y$ | $y = x$ |
   | | $C$ is $(a\ b)$ | $\mathrm{Goal}(a, x) \curlywedge \sim\negthinspace \mathrm{Free}(x, b)$ |
   | | $C$ has any other form | $\sharp$ |

2. In Definition 4.1, the statements $D = x$ and $C = x$ are replaced by $\mathrm{Goal}(D, x)$ and $\mathrm{Goal}(C, x).$
3. In Definitions 4.2 and 4.3, the rows for the form $x$ are replaced by these. They apply if $\mathrm{Goal}(D, x)$ or $\mathrm{Goal}(C, x)$:

   | Function | Value |
   |---|---|
   | $\mathrm{hyp}(D, x, V, e)$ | $(D[V/x]\ e)$ |
   | $\mathrm{case}(C, x, M, V, e)$ | $(C[V/x]\ e)$ |
   | $\mathrm{call}(D, x, h, e)$ | $(D[h/x]\ e)$ |

4. The type of $V,$ and the type of the function that is obtained, are calculated from $A.$ Both functions are defined by recursion on $A.$ At the beginning, $e$ is $M$:

   | Form of $A$ | $\mathrm{motive}(A, e, k)$ | $\mathrm{final}(A, e, V)$ |
   |---|---|---|
   | $\mathsf U_i$ | $(e \to \mathsf U_k)$ | $(\Pi z : e.\ (V\ z)),$ where $z$ is the new variable for $e\ V$ |
   | $(\Pi y : D.\ E)$ | $(\Pi z : D.\ \mathrm{motive}(E', (e\ z), k))$ | $(\Pi z : D.\ \mathrm{final}(E', (e\ z), (V\ z)))$ |

5. The type of the recursor is $\mathrm{rectype}(M, k) = (\Pi z : \mathrm{motive}(A, M, k).\ \mathrm{cases}(B, 0, x, M, z, \mathrm{final}(A, M, z))),$ where $z$ is the new variable for $M.$
6. $\mathrm{goal}(C, w)$ is the type of the value of a constructor for the arguments $w.$ It is defined by recursion on $w$: $\mathrm{goal}(C, \varepsilon)$ is $C,$ and $\mathrm{goal}((\Pi y : D.\ E), a :: w)$ is $\mathrm{goal}(E[a/y], w).$

**The rules for families.** The rules are those of §4.4, with these changes:

- $M$ is $(\mu x : A.\ B),$ and $M'$ is $(\mu x : A'.\ B').$
- *Inductive type* has the premises $\Gamma \vdash A : \mathsf U_l,$ and
  $\Gamma, x : A \vdash \mathrm{con}(B, j) : \mathsf U_i$ for each $j < \mathrm{number}(B),$ where
  $\mathrm{Kind}(A, i)$ and $\mathrm{List}(B, x).$ The conclusion is $\Gamma \vdash M : A.$
- *Constructor* and *Recursor* have the premise $\Gamma \vdash M : A.$
- In *Computation of recursors*, the left side is $(D[h/x]\ \mathrm{app}((\mathsf c_j\ M), w)),$
  where $D$ is $\mathrm{goal}(\mathrm{con}(B, j), w).$ So $h$ is first applied to the indices, and
  then to the element.
- In *Renaming in inductive types*, the right side is $(\mu z : A.\ B\langle z/x \rangle).$
- *Equal inductive types* has the premises $\Gamma \vdash M : A,$ $\Gamma \vdash M' : A',$
  $\Gamma \vdash A \equiv A' : \mathsf U_l,$ and
  $\Gamma, x : A \vdash \mathrm{con}(B, j) \equiv \mathrm{con}(B', j) : \mathsf U_i$ for each
  $j < \mathrm{number}(B),$ where $\mathrm{Kind}(A, i)$ and
  $\mathrm{number}(B) = \mathrm{number}(B').$ The conclusion is $\Gamma \vdash M \equiv M' : A.$
- In *Equal constructors* and *Equal recursors*, the second premise is
  $\Gamma \vdash M \equiv M' : A.$

If $A$ is $\mathsf U_i,$ these are the rules of §4.4: the premise
$\Gamma \vdash \mathsf U_i : \mathsf U_{i + 1}$ follows from $\Gamma\ \mathsf{ctx}$ by the rule
*Universe*. So the number of rules stays 30.

**Definition 4.8 (inductive family).** $M$ is an ***inductive family*** in the context $\Gamma$ if
$M$ is $(\mu x : A.\ B)$ for some $x,$ $A$ and $B,$ $A$ is not a universe symbol, and
$\Gamma \vdash M : A$ is derivable by these rules.

**The rules of** $\mathbf T$ **are complete.** They are the 22 rules of chapter 3 and the eight
rules of this chapter. Whenever a later chapter defines a type, it writes down an expression.

### 4.6.3 Equality

**Definition 4.9 (equality).** Let $A$ be a type in $\mathsf U_0,$ and $a$ an element of $A.$
$\mathrm{Eq}(A, a)$ is the expression $(\mu x : A \to \mathsf U_0.\ x\ a \mid \mathsf{end}),$ where
$x$ is the new variable for $A\ a.$ An element of $\mathrm{Eq}(A, a)\ b$ is called a proof that $a$
is equal to $b.$ The constructor $(\mathsf c_0\ \mathrm{Eq}(A, a)),$ written $\mathrm{refl}(A, a),$
is an element of $\mathrm{Eq}(A, a)\ a.$

This equality is a type, and it can be used in statements of $\mathbf T.$ The symbol $\equiv$ is used
only to write judgments. If $\Gamma \vdash a \equiv b : A$ is derivable, then $\mathrm{refl}(A, a)$
is also an element of $\mathrm{Eq}(A, a)\ b$ [rules *Reflexivity*, *Equal applications* and
*Conversion*].

**The recursor.** The type of $(\mathsf r_k\ \mathrm{Eq}(A, a))$ is, after renaming of the bound
variables:

$$\Pi z : (\Pi y : A.\ \mathrm{Eq}(A, a)\ y \to \mathsf U_k).\ z\ a\ \mathrm{refl}(A, a) \to \Pi y : A.\ \Pi x : \mathrm{Eq}(A, a)\ y.\ z\ y\ x$$

So whatever holds for $a$ holds for every $b$ that is equal to $a.$

**Three functions on proofs of equality.** They are used in §4.7. $y$ and $z$ are the first two
variables that do not occur in the arguments. $B$ is a type in $\mathsf U_0,$ and $f$ a function
from $A$ to $B$:

| Abbreviation | Expression | If | then it is an element of |
|---|---|---|---|
| $\mathrm{sym}(A, a, b, e)$ | $\mathsf r_0\ \mathrm{Eq}(A, a)\ (\lambda y : A.\ \lambda z : \mathrm{Eq}(A, a)\ y.\ \mathrm{Eq}(A, y)\ a)\ \mathrm{refl}(A, a)\ b\ e$ | $e : \mathrm{Eq}(A, a)\ b$ | $\mathrm{Eq}(A, b)\ a$ |
| $\mathrm{trans}(A, a, b, c, d, e)$ | $\mathsf r_0\ \mathrm{Eq}(A, b)\ (\lambda y : A.\ \lambda z : \mathrm{Eq}(A, b)\ y.\ \mathrm{Eq}(A, a)\ y)\ d\ c\ e$ | $d : \mathrm{Eq}(A, a)\ b$ and $e : \mathrm{Eq}(A, b)\ c$ | $\mathrm{Eq}(A, a)\ c$ |
| $\mathrm{cong}(A, B, f, a, b, e)$ | $\mathsf r_0\ \mathrm{Eq}(A, a)\ (\lambda y : A.\ \lambda z : \mathrm{Eq}(A, a)\ y.\ \mathrm{Eq}(B, f\ a)\ (f\ y))\ \mathrm{refl}(B, f\ a)\ b\ e$ | $e : \mathrm{Eq}(A, a)\ b$ | $\mathrm{Eq}(B, f\ a)\ (f\ b)$ |

In each row, the recursor is applied to four things: the statement that is proved for each $y$ that
is equal to the given element; its proof for the given element itself; the other element; and the
proof of equality.

## 4.7 All elements of the type

This section has three parts: *The numbers* (§4.7.1), *The formulas* (§4.7.2), and *Functions
defined by recursion* (§4.7.3).

§4.5 speaks about strings of symbols from the outside. This section proves in $\mathbf T$ that
$\mathsf N$ and $\mathsf{Form}$ are freely generated by their constructors. The proofs hold for all
elements of these types, also for a variable or for a value that has not been calculated.

**How the proofs are written.** A statement is an expression that stands for a type, and its proof
is an expression that stands for an element of this type (§0.1.3). Each table gives both. That the
judgment is derivable is explained below the table by the steps that matter.

### 4.7.1 The numbers

Two functions are defined by recursion. $\mathsf F$ has types as its values, so it uses the recursor
$\mathsf r_1\ \mathsf N$:

| Name | Expression | Type |
|---|---|---|
| $\mathsf F$ | $\mathsf r_1\ \mathsf N\ (\lambda y : \mathsf N.\ \mathsf U_0)\ \mathbf 1\ (\lambda y : \mathsf N.\ \lambda z : \mathsf U_0.\ \emptyset)$ | $\mathsf N \to \mathsf U_0$ |
| $\mathsf{pred}$ | $\mathsf r_0\ \mathsf N\ (\lambda y : \mathsf N.\ \mathsf N)\ \mathsf{zero}\ (\lambda y : \mathsf N.\ \lambda z : \mathsf N.\ y)$ | $\mathsf N \to \mathsf N$ |

By the rules *Computation of recursors* and *Computation*, and the rules for equality (§3.2.4), the
following equations are derivable for every expression $a$ of type $\mathsf N$:

$$\mathsf F\ \mathsf{zero} \equiv \mathbf 1 \qquad \mathsf F\ (\mathsf{succ}\ a) \equiv \emptyset \qquad \mathsf{pred}\ \mathsf{zero} \equiv \mathsf{zero} \qquad \mathsf{pred}\ (\mathsf{succ}\ a) \equiv a$$

**Theorem 4.4 (the numbers are freely generated).** In each row, the expression in the second column
has the type in the third column:

| Statement | Proof | Type |
|---|---|---|
| What holds for $\mathsf{zero},$ and passes from each number to its successor, holds for every number. | $\mathsf r_0\ \mathsf N$ | $\Pi z : \mathsf N \to \mathsf U_0.\ z\ \mathsf{zero} \to (\Pi y : \mathsf N.\ z\ y \to z\ (\mathsf{succ}\ y)) \to \Pi y : \mathsf N.\ z\ y$ |
| $\mathsf{zero}$ is not equal to a successor. | $\lambda x : \mathsf N.\ \lambda e : \mathrm{Eq}(\mathsf N, \mathsf{zero})\ (\mathsf{succ}\ x).\ \mathsf r_0\ \mathrm{Eq}(\mathsf N, \mathsf{zero})\ (\lambda y : \mathsf N.\ \lambda z : \mathrm{Eq}(\mathsf N, \mathsf{zero})\ y.\ \mathsf F\ y)\ \mathsf{star}\ (\mathsf{succ}\ x)\ e$ | $\Pi x : \mathsf N.\ \mathrm{Eq}(\mathsf N, \mathsf{zero})\ (\mathsf{succ}\ x) \to \emptyset$ |
| Numbers with equal successors are equal. | $\lambda x : \mathsf N.\ \lambda y : \mathsf N.\ \lambda e : \mathrm{Eq}(\mathsf N, \mathsf{succ}\ x)\ (\mathsf{succ}\ y).\ \mathrm{cong}(\mathsf N, \mathsf N, \mathsf{pred}, \mathsf{succ}\ x, \mathsf{succ}\ y, e)$ | $\Pi x : \mathsf N.\ \Pi y : \mathsf N.\ \mathrm{Eq}(\mathsf N, \mathsf{succ}\ x)\ (\mathsf{succ}\ y) \to \mathrm{Eq}(\mathsf N, x)\ y$ |

In the following table, $e$ is a variable.

*Approach.* Each expression in the second column is checked against its type: the first one is a recursor, the second
one a recursor of the equalities for a type $\mathsf F$ that is different for $\mathsf{zero}$ and for successors, and
the third one applies $\mathsf{pred}$ to both sides.

*Proof.*

1 *First row.* This is the type that the rule *Recursor* gives [§4.3.1].

2 *Second row.* The recursor of the equalities goes from $\mathsf{zero}$ to $\mathsf{succ}\ x.$

3 $\mathsf{star}$ is an element of $\mathsf F\ \mathsf{zero}$ [rule *Conversion*, because $\mathsf F\ \mathsf{zero} \equiv \mathbf 1$].

4 The recursor gives an element of $\mathsf F\ (\mathsf{succ}\ x)$ [type of the recursor in §4.6.3, from 3].

5 This is an element of $\emptyset$ [rule *Conversion*, because $\mathsf F\ (\mathsf{succ}\ x) \equiv \emptyset$].

6 *Third row.*

7 $\mathrm{cong}$ gives an element of $\mathrm{Eq}(\mathsf N, \mathsf{pred}\ (\mathsf{succ}\ x))\ (\mathsf{pred}\ (\mathsf{succ}\ y))$ [§4.6.3].

8 This is an element of $\mathrm{Eq}(\mathsf N, x)\ y$ [rule *Conversion*, because $\mathsf{pred}\ (\mathsf{succ}\ x) \equiv x$ and $\mathsf{pred}\ (\mathsf{succ}\ y) \equiv y$]. ∎

The three rows say what "freely generated" means (§4.1.2). The first row says that every number is
reached: if $z\ y$ is any property that all numbers reached by the constructors have, then every
number has it. The other two rows say that no number is reached in two ways. In the Description,
the same three facts about its own numbers are *given* [N2, N3 and N4]. In $\mathbf T,$ they follow
from the general rules.

### 4.7.2 The formulas

For $\mathsf{Form},$ the first statement is the type of $\mathsf r_0\ \mathsf{Form}.$ For the
others, four functions are defined by recursion:

| Name | Expression | Type |
|---|---|---|
| $\mathsf G$ | $\mathsf r_1\ \mathsf{Form}\ (\lambda y : \mathsf{Form}.\ \mathsf U_0)\ (\lambda y : \mathsf N.\ \mathbf 1)\ (\lambda x : \mathsf{Form}.\ \lambda x' : \mathsf U_0.\ \lambda y : \mathsf{Form}.\ \lambda y' : \mathsf U_0.\ \emptyset)$ | $\mathsf{Form} \to \mathsf U_0$ |
| $\mathsf{arg}$ | $\mathsf r_0\ \mathsf{Form}\ (\lambda y : \mathsf{Form}.\ \mathsf N)\ (\lambda y : \mathsf N.\ y)\ (\lambda x : \mathsf{Form}.\ \lambda x' : \mathsf N.\ \lambda y : \mathsf{Form}.\ \lambda y' : \mathsf N.\ \mathsf{zero})$ | $\mathsf{Form} \to \mathsf N$ |
| $\mathsf{left}$ | $\mathsf r_0\ \mathsf{Form}\ (\lambda y : \mathsf{Form}.\ \mathsf{Form})\ \mathsf{atom}\ (\lambda x : \mathsf{Form}.\ \lambda x' : \mathsf{Form}.\ \lambda y : \mathsf{Form}.\ \lambda y' : \mathsf{Form}.\ x)$ | $\mathsf{Form} \to \mathsf{Form}$ |
| $\mathsf{right}$ | $\mathsf r_0\ \mathsf{Form}\ (\lambda y : \mathsf{Form}.\ \mathsf{Form})\ \mathsf{atom}\ (\lambda x : \mathsf{Form}.\ \lambda x' : \mathsf{Form}.\ \lambda y : \mathsf{Form}.\ \lambda y' : \mathsf{Form}.\ y)$ | $\mathsf{Form} \to \mathsf{Form}$ |

By the rules for computation, these equations are derivable for all expressions $a$ and $b$ of type
$\mathsf{Form}$ and $c$ of type $\mathsf N$:

| | for $\mathsf{atom}\ c$ | for $\mathsf{imp}\ a\ b$ |
|---|---|---|
| value of $\mathsf G$ | $\mathbf 1$ | $\emptyset$ |
| value of $\mathsf{arg}$ | $c$ | $\mathsf{zero}$ |
| value of $\mathsf{left}$ | $\mathsf{atom}\ c$ | $a$ |
| value of $\mathsf{right}$ | $\mathsf{atom}\ c$ | $b$ |

**Theorem 4.5 (the formulas are freely generated).** In the following table, $x,$ $x',$ $y$ and $y'$ are
variables of the type $\mathsf{Form},$ and $z$ and $z'$ are variables of the type $\mathsf N.$ $e$
is a variable whose type is given in the first column. In each row, the expression in the second
column has the type in the third column:

| Type of $e$ | Proof | Type |
|---|---|---|
| $\mathrm{Eq}(\mathsf{Form}, \mathsf{atom}\ z)\ (\mathsf{imp}\ x\ y)$ | $\mathsf r_0\ \mathrm{Eq}(\mathsf{Form}, \mathsf{atom}\ z)\ (\lambda x' : \mathsf{Form}.\ \lambda z'' : \mathrm{Eq}(\mathsf{Form}, \mathsf{atom}\ z)\ x'.\ \mathsf G\ x')\ \mathsf{star}\ (\mathsf{imp}\ x\ y)\ e$ | $\emptyset$ |
| $\mathrm{Eq}(\mathsf{Form}, \mathsf{atom}\ z)\ (\mathsf{atom}\ z')$ | $\mathrm{cong}(\mathsf{Form}, \mathsf N, \mathsf{arg}, \mathsf{atom}\ z, \mathsf{atom}\ z', e)$ | $\mathrm{Eq}(\mathsf N, z)\ z'$ |
| $\mathrm{Eq}(\mathsf{Form}, \mathsf{imp}\ x\ y)\ (\mathsf{imp}\ x'\ y')$ | $\mathrm{cong}(\mathsf{Form}, \mathsf{Form}, \mathsf{left}, \mathsf{imp}\ x\ y, \mathsf{imp}\ x'\ y', e)$ | $\mathrm{Eq}(\mathsf{Form}, x)\ x'$ |
| $\mathrm{Eq}(\mathsf{Form}, \mathsf{imp}\ x\ y)\ (\mathsf{imp}\ x'\ y')$ | $\mathrm{cong}(\mathsf{Form}, \mathsf{Form}, \mathsf{right}, \mathsf{imp}\ x\ y, \mathsf{imp}\ x'\ y', e)$ | $\mathrm{Eq}(\mathsf{Form}, y)\ y'$ |

*Approach.* The formulas are treated like the numbers in Theorem 4.4.

*Proof.* The first row is proved as the second row of Theorem 4.4, with $\mathsf G$ for $\mathsf F.$
The other rows are proved as its third row, with $\mathsf{arg},$ $\mathsf{left}$ and
$\mathsf{right}$ for $\mathsf{pred}.$ The equations are those in the table above. ∎

### 4.7.3 Functions defined by recursion

The rules say that there is a function $h$ for which the two equations of §4.1.1 hold. They do not
say that there is only one. This can be proved.

**Theorem 4.6 (two functions that fulfill the same recursion equations have equal values).** Let the following variables be declared, where $A$ is a type in
$\mathsf U_0$:

| Variable | Its type | Meaning |
|---|---|---|
| $b$ | $A$ | what is given for $\mathsf{zero}$ |
| $g$ | $\mathsf N \to A \to A$ | what is given for $\mathsf{succ}$ |
| $f$ and $f'$ | $\mathsf N \to A$ | two functions |
| $d$ and $d'$ | $\mathrm{Eq}(A, f\ \mathsf{zero})\ b$ and $\mathrm{Eq}(A, f'\ \mathsf{zero})\ b$ | the first equation, for $f$ and for $f'$ |
| $e$ | $\Pi y : \mathsf N.\ \mathrm{Eq}(A, f\ (\mathsf{succ}\ y))\ (g\ y\ (f\ y))$ | the second equation, for $f$ |
| $e'$ | $\Pi y : \mathsf N.\ \mathrm{Eq}(A, f'\ (\mathsf{succ}\ y))\ (g\ y\ (f'\ y))$ | the second equation, for $f'$ |

Then the type $\Pi y : \mathsf N.\ \mathrm{Eq}(A, f\ y)\ (f'\ y)$ has an element.

*Approach.* We use the recursor of $\mathsf N,$ which is induction on $y$ here. For $\mathsf{zero}$ and for
$\mathsf{succ}\ y,$ both functions have the values that the equations give, and these are equal.

*Proof.* The element is $\mathsf r_0\ \mathsf N\ V\ a_1\ a_5,$ where $V,$ $a_1$ and $a_5$ are the
expressions in the following table. $a_2,$ $a_3$ and $a_4$ are abbreviations for expressions too, and $z$ is
the induction hypothesis:

| Expression | is | Its type |
|---|---|---|
| $V$ | $\lambda y : \mathsf N.\ \mathrm{Eq}(A, f\ y)\ (f'\ y)$ | $\mathsf N \to \mathsf U_0$ |
| $a_1$ | $\mathrm{trans}(A, f\ \mathsf{zero}, b, f'\ \mathsf{zero}, d, \mathrm{sym}(A, f'\ \mathsf{zero}, b, d'))$ | $\mathrm{Eq}(A, f\ \mathsf{zero})\ (f'\ \mathsf{zero})$ |
| $a_2$ | $\mathrm{cong}(A, A, g\ y, f\ y, f'\ y, z)$ | $\mathrm{Eq}(A, g\ y\ (f\ y))\ (g\ y\ (f'\ y))$ |
| $a_3$ | $\mathrm{trans}(A, f\ (\mathsf{succ}\ y), g\ y\ (f\ y), g\ y\ (f'\ y), e\ y, a_2)$ | $\mathrm{Eq}(A, f\ (\mathsf{succ}\ y))\ (g\ y\ (f'\ y))$ |
| $a_4$ | $\mathrm{trans}(A, f\ (\mathsf{succ}\ y), g\ y\ (f'\ y), f'\ (\mathsf{succ}\ y), a_3, \mathrm{sym}(A, f'\ (\mathsf{succ}\ y), g\ y\ (f'\ y), e'\ y))$ | $\mathrm{Eq}(A, f\ (\mathsf{succ}\ y))\ (f'\ (\mathsf{succ}\ y))$ |
| $a_5$ | $\lambda y : \mathsf N.\ \lambda z : \mathrm{Eq}(A, f\ y)\ (f'\ y).\ a_4$ | $\Pi y : \mathsf N.\ \mathrm{Eq}(A, f\ y)\ (f'\ y) \to \mathrm{Eq}(A, f\ (\mathsf{succ}\ y))\ (f'\ (\mathsf{succ}\ y))$ |

In words: for $\mathsf{zero},$ both values are equal to $b.$ For $\mathsf{succ}\ y,$ they are equal
to $g\ y\ (f\ y)$ and $g\ y\ (f'\ y),$ which are equal by the induction hypothesis. ∎

The theorem says that $f$ and $f'$ have equal values. It does not say that $f$ is equal to $f'$ as
an element of $\mathsf N \to A.$

## 4.8 What is proved, and what is not

This section has four parts: *Two forms of one fact* (§4.8.1), *Free generation for all types at
once* (§4.8.2), *Canonicity* (§4.8.3), and *What rests on what* (§4.8.4).

### 4.8.1 Two forms of one fact

That $\mathsf N$ is freely generated has been proved twice, about different things:

| | Built elements (§4.5) | All elements (§4.7) |
|---|---|---|
| What is spoken about | strings of symbols, such as $\mathsf{succ}\ \mathsf{zero}$ | elements of $\mathsf N,$ also a variable of the type $\mathsf N$ |
| Where it is proved | in the Description | in $\mathbf T$ |
| Why everything is reached | because of what "built" means: there is a construction | because of the recursor |
| Why nothing is reached in two ways | because expressions can be read in only one way | because of the recursor, applied to $\mathsf F$ and $\mathsf{pred}$ |

### 4.8.2 Free generation for all types at once

For built elements, the result holds for every type $(\mu x : \mathsf U_i.\ B)$ [Definition 4.5 and
Lemma 4.1]. For all elements, Theorems 4.4 and 4.5 are only about the numbers and the formulas. The
table shows how far the proofs reach for other types:

| Statement | For one given type in $\mathsf U_0$ | For all inductive types at once |
|---|---|---|
| *Induction.* What passes from the arguments to the value of each constructor holds for every element. | proved | proved: for every inductive type, this is the type of the recursor, which the rule *Recursor* gives |
| *Different constructors have different values.* | can be proved as for $\mathsf N$ and $\mathsf{Form}$ | not proved here |
| *Constructors are injective.* | can be proved as for $\mathsf N$ and $\mathsf{Form}$ if the types of the arguments do not depend on each other | not proved here |

**Why the general version is a different kind of theorem.** A judgment of $\mathbf T$ speaks about
the elements of types that are written in it. The general version speaks about all constructor
lists, and these are strings of symbols. So it is a theorem of the Description. For example, the
second statement becomes: for every inductive type $M$ and any two different constructors of $M,$
there is an expression for which it is derivable that it takes each proof that their values are
equal to an element of $\emptyset.$

**What a proof would need.** A proof has two tasks:

1. *To find the expressions.* For each constructor list, functions such as $\mathsf F$ and $\mathsf{pred}$ have to be calculated from the list, as $\mathrm{rectype}$ is calculated in §4.3.
2. *To prove that the judgments about them are derivable.* This has to be done by induction, for constructor lists of any length and constructors with any number of arguments. Such a proof needs lemmas about all derivations, which this book has not proved. An example is that $A$ stands for a type whenever $\Gamma \vdash a : A$ is derivable.

**Arguments whose types depend on each other.** For the third statement, there is a further
difficulty. Take the pairs of §4.2.2, where the type $f\ a$ of the second argument depends on the
first argument $a.$ Suppose that the pair of $a$ and $b$ is equal to the pair of $a'$ and $b'.$ Then
$b$ is an element of $f\ a,$ and $b'$ is an element of $f\ a'.$ These are different expressions, and
in general, they are not equal by computation. So $\mathrm{Eq}(f\ a, b)\ b'$ does not stand for a
type. Before injectivity can be proved for such constructors, one has to say what it means for $b$
and $b'$ to be equal.

**Consequence.** No definition or proof in this chapter uses the general version. If a later chapter
needs the second or third statement for another type, it proves the statement for this type.

### 4.8.3 Canonicity

One would like to know that every element of $\mathsf N$ that is given without variables is a
numeral: if $\vdash a : \mathsf N$ is derivable, then $\vdash a \equiv \mathrm{num}(n) : \mathsf N$
is derivable for some $n.$ This property is called ***canonicity***. It would connect the two
columns of the table in §4.8.1. We do not prove it, and we do not use it. The reason is the same as
for consistency (§0.6). The empty type has no constructors. So for the empty type, the same property
says that there is no expression $a$ for which $\vdash a : \emptyset$ is derivable. This means that
$\mathbf T$ is consistent, and the Description cannot be expected to prove it.

### 4.8.4 What rests on what

The following table shows what each kind of statement about inductive types depends on:

| Statement | What it depends on |
|---|---|
| Whether a string of symbols is an allowed constructor list; what the type of the recursor and the equations are | the calculation with symbols of §4.2 and §4.3 |
| Lemma 4.1, and Theorems 4.2 and 4.3 on numerals | what §1.1 takes as *given* |
| Theorems 4.4 to 4.6 on all elements | the rules of $\mathbf T$: each of them is a derivable judgment |
| Free generation for all types at once, canonicity and consistency | not proved here |

So nothing in the description of $\mathbf T$ rests on more than numbers, symbols and lists. What is
assumed when we work in $\mathbf T$ is that its 30 rules are right.

## 4.9 In Lean 4

This section has three parts: *Types* (§4.9.1), *Functions and proofs* (§4.9.2), and *What is
different in Lean* (§4.9.3).

It shows how the definitions and proofs of §4.1, §4.6.3 and §4.7 are written in Lean. Lean checks
the file `lean/CurryHoward/Ch04.lean`, from which all code in the first two parts is taken. §4.5 is
not in this file, because it is about strings of symbols, and not about elements of types.

### 4.9.1 Types

Lean writes `Type` for $\mathsf U_0,$ and `Type 1` for $\mathsf U_1.$ An inductive type is
introduced by the word `inductive`, with a name for the type and for each constructor:

```lean
inductive N : Type
  | zero : N
  | succ : N → N

inductive Form : Type
  | atom : N → Form
  | imp : Form → Form → Form
```

The names play the part of $x$ in $(\mu x : \mathsf U_0.\ B)$: in the types of the constructors, `N`
and `Form` stand for the new type. Lean checks that the constructor list is allowed, and that the
universes are right.

The equalities are a family. `A` and `a` stand before the colon, because they are the same for the
whole definition. The index stands after it:

```lean
inductive Equal {A : Type} (a : A) : A → Type
  | refl : Equal a a
```

So `Equal a b` is $\mathrm{Eq}(A, a)\ b.$ The braces around `A` say that this argument is not
written, because Lean finds it from the type of `a`. For the same reason, `refl` stands for
$\mathrm{refl}(A, a).$

### 4.9.2 Functions and proofs

**The recursor.** For each inductive type, Lean adds a recursor. For the numbers, it is `N.rec`. The
function $V$ is called the *motive*, and is given by its name. The function that doubles a number
(§4.1.1) is:

```lean
noncomputable def double : N → N :=
  N.rec (motive := fun _ => N) zero (fun _ z => succ (succ z))
```

The word `noncomputable` says that Lean does not translate the definition into a program that can be
run. Lean does this only for definitions that are written in another way. It has nothing to do with
equality by computation: Lean checks the two equations of the function by computation, which is what
`rfl` asks for.

```lean
example : double zero = zero := rfl
example (a : N) : double (succ a) = succ (succ (double a)) := rfl
```

**The three functions on proofs of equality** (§4.6.3):

```lean
noncomputable def sym {A : Type} {a b : A} (e : Equal a b) : Equal b a :=
  Equal.rec (motive := fun y _ => Equal y a) refl e

noncomputable def trans {A : Type} {a b c : A} (d : Equal a b) (e : Equal b c) : Equal a c :=
  Equal.rec (motive := fun y _ => Equal a y) d e

noncomputable def cong {A B : Type} (f : A → B) {a b : A} (e : Equal a b) : Equal (f a) (f b) :=
  Equal.rec (motive := fun y _ => Equal (f a) (f y)) refl e
```

**The numbers** (Theorem 4.4). `Unit` and `Empty` are defined in the file as $\mathbf 1$ and
$\emptyset$ are in §4.2.2:

```lean
noncomputable def F : N → Type :=
  N.rec (motive := fun _ => Type) Unit (fun _ _ => Empty)

noncomputable def pred : N → N :=
  N.rec (motive := fun _ => N) zero (fun y _ => y)

noncomputable def induction (V : N → Type) (b : V zero) (g : (y : N) → V y → V (succ y)) :
    (y : N) → V y :=
  N.rec (motive := V) b g

noncomputable def zero_ne_succ (x : N) (e : Equal zero (succ x)) : Empty :=
  Equal.rec (a := zero) (motive := fun y _ => F y) Unit.star e

noncomputable def succ_injective (x y : N) (e : Equal (succ x) (succ y)) : Equal x y :=
  cong pred e
```

In `zero_ne_succ`, Lean needs to be told that the recursor begins with `zero`. This is the meaning
of `(a := zero)`.

**The formulas** (Theorem 4.5):

```lean
noncomputable def G : Form → Type :=
  Form.rec (motive := fun _ => Type) (fun _ => Unit) (fun _ _ _ _ => Empty)

noncomputable def arg : Form → N :=
  Form.rec (motive := fun _ => N) (fun y => y) (fun _ _ _ _ => zero)

noncomputable def left : Form → Form :=
  Form.rec (motive := fun _ => Form) atom (fun x _ _ _ => x)

noncomputable def right : Form → Form :=
  Form.rec (motive := fun _ => Form) atom (fun _ y _ _ => y)

noncomputable def atom_ne_imp (z : N) (x y : Form) (e : Equal (atom z) (imp x y)) : Empty :=
  Equal.rec (a := atom z) (motive := fun x' _ => G x') Unit.star e

noncomputable def atom_injective (z z' : N) (e : Equal (atom z) (atom z')) : Equal z z' :=
  cong arg e

noncomputable def imp_injective_left (x y x' y' : Form) (e : Equal (imp x y) (imp x' y')) :
    Equal x x' :=
  cong left e

noncomputable def imp_injective_right (x y x' y' : Form) (e : Equal (imp x y) (imp x' y')) :
    Equal y y' :=
  cong right e
```

**Only one function** (Theorem 4.6). The last two arguments of the recursor are $a_1$ and $a_5$:

```lean
noncomputable def only_one {A : Type} (b : A) (g : N → A → A) (f f' : N → A)
    (d : Equal (f zero) b) (d' : Equal (f' zero) b)
    (e : (y : N) → Equal (f (succ y)) (g y (f y)))
    (e' : (y : N) → Equal (f' (succ y)) (g y (f' y))) :
    (y : N) → Equal (f y) (f' y) :=
  N.rec (motive := fun y => Equal (f y) (f' y))
    (trans d (sym d'))
    (fun y z => trans (trans (e y) (cong (g y) z)) (sym (e' y)))
```

### 4.9.3 What is different in Lean

| | In $\mathbf T$ | In Lean |
|---|---|---|
| Order of the arguments in a case | The value for a recursive argument comes directly after this argument, as in $\Pi y : \mathsf{Form}.\ V\ y \to \Pi z : \mathsf{Form}.\ V\ z \to V\ (\mathsf{imp}\ y\ z).$ | The values for all recursive arguments come after all arguments. So `left` is given by `fun x _ _ _ => x`, where the second argument is the second formula. |
| Universe of the values | It is a part of the recursor: $\mathsf r_0\ \mathsf N$ and $\mathsf r_1\ \mathsf N$ are different expressions. | Lean finds it from the motive. `F` and `pred` both use `N.rec`. |
| Types with one constructor, such as $\mathbf 1$ and the pairs | Their elements are equal by computation only if the rules of §4.4 give it. | Any two elements of `Unit` are equal by computation, and each pair is equal by computation to the pair of its parts. |
| Definition of several types at once | not allowed | allowed |

- *The third row* is a place where Lean has more equations than $\mathbf T$ (see the appendix to
  chapter 0). The proofs of this chapter do not use them. The only element of `Unit` that occurs in
  them is `Unit.star`, and pairs do not occur.
- *Equality.* Lean has an equality of its own, written `a = b`. It belongs to the universe `Prop`,
  which $\mathbf T$ does not have. So the file defines `Equal`, and uses the equality of Lean only
  to check equations by computation, in the lines that begin with `example`.
- *What is not allowed* is refused by Lean too. For the constructor list
  $(x \to E) \to x \mid \mathsf{end}$ (§4.2.3), it reports a "non positive occurrence" of the new
  type. For $\Pi y : \mathsf U_0.\ y \to x \mid \mathsf{end}$ in $\mathsf U_0,$ it reports an
  "invalid universe level".
