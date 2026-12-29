# Chapter 1. Numbers, signs and lists

This chapter says exactly what the Description takes as given (§0.5.3), and proves
from it what the later chapters need. It has five sections:

- *What is taken as given* (§1.1);
- *How proofs are written* (§1.2);
- *Numbers* (§1.3);
- *Lists* (§1.4);
- *Inductive definitions* (§1.5).

## 1.1 What is taken as given

This section has five parts: *Objects* (§1.1.1), *Terms and equations* (§1.1.2), *Function
definitions* (§1.1.3), *Statements* (§1.1.4), and *Logic and induction* (§1.1.5).

What is taken as given concerns six things: numbers, signs and lists (§1.1.1.3), *functions*
(Definition 1.3), induction (§1.1.5.1), and logic (§1.1.5.2). Chapters 1 to 4 use nothing else.

### 1.1.1 Objects

This subsection has three parts: *Lists, signs and numbers* (§1.1.1.1), *Schematic letters*
(§1.1.1.2), and *What is given about objects* (§1.1.1.3).

#### 1.1.1.1 Lists, signs and numbers

**Lists.** We can form lists of things that we already have, such as signs, numbers or other lists.
The things of which a list consists are called its ***entries***. We can go through a list entry by
entry, from the first one on. By adding an entry in front of a list, we get another list. Two lists
are the same if and only if they have the same entries in the same order. The ***empty list*** has
no entries. Every list is built up from the empty list by adding entries in front. When we write a
list out, we separate its entries by commas. For example, $2, 0, 2$ is a list of numbers with three
entries.

**Signs and strings of signs.** We can recognize written signs, and see whether the same sign is
written in two places. A list of signs is called a ***string of signs***. Strings of signs are
written without commas, unlike other lists. We can also see whether two strings of signs are the
same, by comparing them sign by sign.

**Numbers.** We can count: the numbers $0, 1, 2, \dots$ are given, and each number is followed by
the next. *Sums* (Definition 1.9) and the order of the numbers (Definition 1.10) are not given, but
defined.

**Objects and kinds.** An ***object*** is a number, a sign or a list. The ***kinds*** of objects are
number, sign and, for each kind, the lists of objects of this kind. There are no other kinds. So all
entries of a list are of the same kind. For example, list of numbers and list of lists of signs are
kinds. An object is not the same as the list whose single entry is this object.

These paragraphs say what we have in mind. What is given is stated exactly in §1.1.1.3, and nothing
else about objects is used later.

#### 1.1.1.2 Schematic letters

Schematic letters (§0.4.2) are used to speak about things in general. A letter can stand for any of
the things in its row, and we say that it ranges over them. The table contains the schematic letters
of the whole book. If a row names a section or a definition, the exact meaning of its letters is
explained there. Until then, they are used only in examples and explanations in chapter 0:

| Schematic letters | Range over |
|---|---|
| $i, j, k, l, m, n$ | numbers |
| $p, q, r$ | objects of any kind |
| $s, t, u, w$ | lists |
| $K$ | kinds (§1.1.1.1) |
| $F, G, H$ | *function symbols* (§1.1.2.1), and *functions* (Definition 1.3) |
| $W, X, Y, Z$ | terms (§1.1.2.2) |
| $\Theta$ | *products* (§1.1.2.1) |
| $L$ | *tuples* (Definition 1.1) |
| $P, Q, R$ | *statements* (Definition 1.4), and *properties* (Definition 1.6) |
| $S$ | lists of *suppositions* (§1.1.5.2) |
| $x, y, z$ | variables of $\mathbf T$ (§2.2) |
| $a, b, c, d, e, f, g, h$ and $A, B, C, D, E, M, V$ | expressions (§2.3) |
| $\Gamma, \Delta$ | contexts (§3.1) |
| $J$ | what comes after $\vdash$ in a judgment (§3.2) |

A schematic letter with an index or with primes, such as $k_1,$ $k'$ or $k'',$ ranges over the same
things as the letter itself.

**Narrower use.** In some places, a letter is used only for some of the things in its row:

- In chapters 2 and 3, $s,$ $t$ and $u$ stand for strings of signs, and $p$ and $q$ for signs, if nothing else is said.
- In chapter 4, $s,$ $t,$ $u$ and $w$ stand for lists of expressions.

**Several objects.** Where this is said, $r$ stands for several objects. The exact meaning is
explained in §1.1.4.4.

**One kind at a time.** Within one definition, lemma or example, each of the letters $p,$ $q$ and
$r$ stands for objects of one kind only, and each of the letters $s,$ $t,$ $u$ and $w$ for lists of
one kind only. If $r$ stands for several objects, each of them can have its own kind.

**Same or different.** Different letters may stand for the same thing. For example, $j$ and $k$ may
be the same number. Where two letters must stand for different things, this is said.

**Telling letters, signs and words apart.** The way in which something is printed shows what it is:

- *Schematic letters* are printed in italic, such as $k,$ $s$ and $P,$ or are the Greek letters $\Gamma,$ $\Delta$ and $\Theta.$
- *Signs of* $\mathbf T$ that are made of letters are printed in sans-serif type, such as $\mathsf v_0$ and $\mathsf{ctx}.$ For example, the $\mathsf c$ of $\mathsf c_0$ is part of a sign, while $c$ is a schematic letter. Later, names of particular expressions are printed in this way too (§2.5). The Greek letters $\lambda,$ $\Pi$ and $\mu$ are signs of $\mathbf T.$
- $\mathbf T,$ in bold type, is the name of the theory. The letter $T$ is not used as a schematic letter.
- *Typewriter type* is used only for the notation $\texttt{+1}$ (§1.1.1.3).
- *Words that the Description introduces* are printed in upright type, such as $\mathrm{pred}$ (§1.1.3.3) and $\mathrm{Occurs}$ (Definition 1.17).

#### 1.1.1.3 What is given about objects

**Numbers.** The following is given:

1. $0$ is a number. For every number $k,$ there is the number after $k.$ We write $k\texttt{+1}$ for it.
2. $k\texttt{+1}$ is never $0.$
3. Every number is reached from $0$ by going on to the next number, step by step. There are no other numbers. The exact form of this is called *Induction on numbers* (§1.1.5.1).

Here, $\texttt{+1}$ is a single notation, which is written after a number. It does not say that
something is added. How $\texttt{+1}$ is connected with *sums* (Definition 1.9) is shown after their
definition.

That $j\texttt{+1}$ is $k\texttt{+1}$ only if $j$ is $k,$ does not have to be given (Lemma 1.1).

We write $1$ for $0\texttt{+1},$ $2$ for $1\texttt{+1},$ and so on.

**Signs.** $\mathbf T$ is written with signs. Their use is explained in chapter 2. The
following is given:

1. There are twelve signs without a number: $\lambda,$ $\Pi,$ the opening and the closing parenthesis, the colon, the dot, $\vdash,$ $\equiv,$ $\mathsf{ctx},$ $\mu,$ the bar $\mid,$ and $\mathsf{end}.$
2. For every number $k,$ there are the four signs $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k$ and $\mathsf r_k.$ Each of them, with its number, is a single sign.
3. There are no other signs.
4. The twelve signs are different from each other, and from all $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k$ and $\mathsf r_k.$ Two of these four signs that have different letters are different, whatever their numbers are. For example, no $\mathsf v_j$ is a $\mathsf U_k.$
5. If $\mathsf v_j$ is $\mathsf v_k,$ then $j$ is $k.$ The same holds for $\mathsf U_j$ and $\mathsf U_k,$ for $\mathsf c_j$ and $\mathsf c_k,$ and for $\mathsf r_j$ and $\mathsf r_k.$

The parentheses of $\mathbf T$ look like those of our own notation. Where they could be confused, we
write $\ulcorner$ for the opening parenthesis of $\mathbf T,$ and $\urcorner$ for the closing one.

**Lists.** The following is given for each kind $K$:

1. There is the empty list. We write $\varepsilon$ for it.
2. If $p$ is an object of the kind $K,$ and $s$ is a list of such objects, then $p :: s$ is a list of such objects. It is the list $s$ with the entry $p$ added in front.
3. Every list of such objects is built up from $\varepsilon$ by adding entries in front, one after the other. There are no other lists of such objects. The exact form of this is called *Induction on lists* (§1.1.5.1).

We write $\varepsilon$ for the empty lists of all kinds, and not something different for each kind
$K.$ What stands beside $\varepsilon$ shows which kind is meant. For example, in $2 :: \varepsilon,$
it is the empty list of numbers, and in $\mathsf v_0 :: \varepsilon,$ the empty list of signs. If
nothing shows the kind, then what is said holds for every kind.

That $p :: s$ is never $\varepsilon,$ and that $p :: s$ is $q :: t$ if and only if $p$ is $q$ and
$s$ is $t,$ does not have to be given (Lemma 1.8). These two facts say exactly when two lists are
the same.

**Example.** The list $2, 0, 2$ is $2 :: (0 :: (2 :: \varepsilon)).$ It is built from $\varepsilon$
by adding first $2,$ then $0,$ and then $2$ again in front. In the same way, the string of signs
$\mathsf v_0\ \mathsf v_1$ is $\mathsf v_0 :: (\mathsf v_1 :: \varepsilon).$

**Example.** The list with the single entry $2$ is $2 :: \varepsilon,$ and not $2.$ If we add $4$ in
front of it, we get $4 :: (2 :: \varepsilon),$ which is the list $4, 2.$ There is no list $4 :: 2,$
because an entry can only be added in front of a list, and $2$ is a number.

### 1.1.2 Terms and equations

This subsection has three parts: *Function symbols* (§1.1.2.1), *Terms* (§1.1.2.2), and *Equations*
(§1.1.2.3).

This subsection describes the notation with which we speak about objects. The notation does not
itself consist of objects. A *function symbol* (§1.1.2.1) can have any number of *arguments*
(§1.1.2.2), and each of them can have its own kind. This is described by *products* (§1.1.2.1).

#### 1.1.2.1 Function symbols

**Products.** The ***products*** are formed as follows, and there are no others:

1. Every kind $K$ is a product.
2. If $K$ is a kind, and $\Theta$ is a product, then $K \times \Theta$ is a product.

For example, sign is a product, and so number $\times$ sign is a product. Then number $\times$
number $\times$ sign is a product too. It is formed from the kind number and the product number
$\times$ sign.

**Function symbols.** A ***function symbol*** consists of two things:

1. a word or a mark that we write, such as $\mathrm{pred}$ (§1.1.3.3) or $+$ (Definition 1.9);
2. its ***signature***, which consists of a product, called the ***domain*** of the function symbol, and a kind, called the kind of its ***value***.

Two function symbols are the same if and only if they agree in both. The letters $F,$ $G$ and $H$
stand for function symbols. A function symbol has no meaning by itself. Its definition says what the
terms that are formed with it stand for (§1.1.3).

#### 1.1.2.2 Terms

**Definition 1.1 (term, tuple).** The ***terms*** and the ***tuples*** are given by the two tables
together, and there are no others. Each term has a kind, and each tuple has a product.

| Term | Its kind | Condition |
|---|---|---|
| a letter for objects, such as $k,$ $p$ or $s$ | the kind of the objects for which it stands | |
| $0$ | number | |
| $X\texttt{+1}$ | number | $X$ is a term of the kind number |
| one of the twelve signs without a number | sign | |
| $\mathsf v_X,$ $\mathsf U_X,$ $\mathsf c_X$ and $\mathsf r_X$ | sign | $X$ is a term of the kind number |
| $\varepsilon$ | list of $K$ | $K$ is any kind. What stands beside $\varepsilon$ shows which one is meant (§1.1.1.3) |
| $X :: Y$ | list of $K$ | $X$ is a term of the kind $K,$ and $Y$ is a term of the kind list of $K$ |
| $F(L)$ | the kind of the value of $F$ | $F$ is a function symbol, and $L$ is a tuple whose product is the domain of $F$ |

| Tuple | Its product | Condition |
|---|---|---|
| $X$ | $K$ | $X$ is a term of the kind $K$ |
| $X, L$ | $K \times \Theta$ | $X$ is a term of the kind $K,$ and $L$ is a tuple with the product $\Theta$ |

**Components and arguments.** A tuple is built up like a list, by adding a term in front. But each
of its ***components*** can have its own kind:

- The tuple $X$ has only one component, which is $X.$
- The first component of $X, L$ is $X.$ After it come the components of $L,$ in their order.

The components of $L$ are also called the ***arguments*** in $F(L).$ So there is always at least one
argument.

**Tuples are not objects.** They are written only as parts of terms. For example, $2, 0$ is a list
of numbers, but the $2, 0$ in $F(2, 0)$ is a tuple.

**Parentheses** are added where they are needed to show how a term is built, as in
$2 :: (0 :: \varepsilon).$ The notation $\texttt{+1}$ belongs only to the term directly before it.
So $k\texttt{+1}\texttt{+1}$ is the number after $k\texttt{+1},$ and $F(k)\texttt{+1}$ is the number
after $F(k).$

**Example.** Let $s$ stand for lists of signs. Then $\mathsf v_{k\texttt{+1}} :: s$ is a term of the
kind list of signs:

| Step | Term | Kind | Reason |
|---|---|---|---|
| 1 | $k$ | number | it is a letter for numbers |
| 2 | $k\texttt{+1}$ | number | from 1 |
| 3 | $\mathsf v_{k\texttt{+1}}$ | sign | from 2 |
| 4 | $s$ | list of signs | it is a letter for lists of signs |
| 5 | $\mathsf v_{k\texttt{+1}} :: s$ | list of signs | from 3 and 4 |

But $k :: s$ is not a term, because $k$ has the kind number, and not the kind sign.

**Example.** Let $F$ have the domain number $\times$ sign, and let the kind of its value be sign.
The table shows which of the following are terms:

| Written | Product of the tuple | Is it a term? |
|---|---|---|
| $F(k\texttt{+1}, \mathsf v_k)$ | number $\times$ sign | yes, of the kind sign |
| $F(\mathsf v_k, k\texttt{+1})$ | sign $\times$ number | no |
| $F(k\texttt{+1})$ | number | no |

The first tuple is formed in two steps. $\mathsf v_k$ is a term of the kind sign, and so a tuple
with the product sign. $k\texttt{+1}$ is a term of the kind number. So $k\texttt{+1}, \mathsf v_k$
is a tuple with the product number $\times$ sign.

**What a term stands for.** Suppose that an object of the right kind has been chosen for each letter
in a term. Then the term stands for an object of its kind. If the term is $F(L),$ this object is
called the value of $F$ for the objects for which the components of $L$ stand.

#### 1.1.2.3 Equations

**Definition 1.2 (equation, instance).**

1. An ***equation*** is written $X = Y,$ where $X$ and $Y$ are terms of the same kind. $X$ is its ***left side***, and $Y$ its ***right side***. The equation says that $X$ and $Y$ stand for the same object.
2. An ***instance*** of an equation is the result of replacing each letter in it by a term of the same kind. If a letter stands at several places, it is replaced by the same term at each of them.

**Example.** $k\texttt{+1} = 0$ is an equation. It is not true for any number $k$ [Numbers (§1.1)].
$\mathsf v_k = k$ is not an equation, because its sides have different kinds.

**Example.** Let $F$ have one argument, a number, and let its value be a number. Then
$F(k\texttt{+1}) = F(k)\texttt{+1}$ is an equation. If we replace $k$ by $j\texttt{+1},$ we get the
instance $F(j\texttt{+1}\texttt{+1}) = F(j\texttt{+1})\texttt{+1}.$

### 1.1.3 Function definitions

This subsection has five parts: *What a function definition is* (§1.1.3.1), *Explicit definition*
(§1.1.3.2), *Definition by cases* (§1.1.3.3), *Definition by recursion* (§1.1.3.4), and *How
function definitions are written* (§1.1.3.5).

#### 1.1.3.1 What a function definition is

Function symbols are introduced one after the other. For each function symbol, the function symbols
that have been introduced before it are called its ***earlier function symbols***.

**Definition 1.3 (function definition, function).** A ***function definition*** introduces one new
function symbol $F$ (§1.1.2.1). The definition consists of one or more equations, called the
***defining equations*** of $F.$ The definition has one of the three forms that are described in
§1.1.3.2, §1.1.3.3 and §1.1.3.4, and each defining equation fulfills these conditions:

1. The left side is a term $F(L)$ (Definition 1.1). Which arguments are allowed in it is said for each of the three forms. No letter occurs twice in the left side.
2. The right side is a term of the kind of the value of $F.$ Every letter in the right side is also in the left side.
3. The right side contains only earlier function symbols. Only the form of §1.1.3.4 allows $F$ itself on the right side, under the conditions stated there.

A ***function*** is a function symbol together with its defining equations. We write the function in
the same way as its function symbol, and speak of the function $F.$

**What is given.** The following is given about functions: the defining equations of every function
definition are true for all objects of the right kinds for which their letters can stand. So every
instance of a defining equation is true.

A function is not an object. In particular, it cannot be an argument of a function, and there are no
lists of functions.

#### 1.1.3.2 Explicit definition

An ***explicit definition*** has one defining equation. On the left side, every argument is a
letter.

**Example.** The value of $\mathrm{pair}$ is the list of its two arguments. Both arguments have the
kind $K,$ and the value has the kind list of $K$:

$$\mathrm{pair}(p, q) = p :: (q :: \varepsilon)$$

For example, $\mathrm{pair}(1, 2) = 1 :: (2 :: \varepsilon)$ is an instance of this equation, with
$1$ for $p$ and $2$ for $q.$

#### 1.1.3.3 Definition by cases

In a ***definition by cases***, one of the arguments is the ***case argument***. There is one
defining equation for each form in the row of its kind:

| Kind of the case argument | Forms of the case argument on the left side |
|---|---|
| number | $0,$ and $k\texttt{+1}$ |
| sign | each of the twelve signs without a number, $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k,$ and $\mathsf r_k$ |
| list of $K$ | $\varepsilon,$ and $p :: s$ |

On the left side, every other argument is a letter.

**Example.** The value of $\mathrm{pred}$ is the number before its argument, and $0$ for $0.$ The
argument and the value are numbers:

$$\mathrm{pred}(0) = 0 \qquad\qquad \mathrm{pred}(k\texttt{+1}) = k$$

For example, $\mathrm{pred}(2)$ is $1.$ This is the second equation with $1$ for $k,$ because $2$ is
$1\texttt{+1}.$

**Example.** The value of $\mathrm{index}$ is the number of a sign, and $0$ if the sign has no
number. The argument is a sign, and the value is a number. The table gives the 16 defining
equations. The last row stands for twelve of them, one for each sign without a number:

| Left side | Right side |
|---|---|
| $\mathrm{index}(\mathsf v_k)$ | $k$ |
| $\mathrm{index}(\mathsf U_k)$ | $k$ |
| $\mathrm{index}(\mathsf c_k)$ | $k$ |
| $\mathrm{index}(\mathsf r_k)$ | $k$ |
| $\mathrm{index}(p),$ for each sign $p$ without a number | $0$ |

For example, $\mathrm{index}(\mathsf v_3)$ is $3,$ and $\mathrm{index}(\lambda)$ is $0.$

#### 1.1.3.4 Definition by recursion

A definition by ***recursion*** has the same left sides as a definition by cases. The case argument
is called the ***recursion argument***. It is a number or a list. A term that begins with the new
function symbol $F$ is called a ***recursive call***. The right side of the equation for
$k\texttt{+1}$ or for $p :: s$ can contain recursive calls, under these conditions:

1. In each recursive call, the recursion argument is the letter $k$ in the equation for $k\texttt{+1},$ and the letter $s$ in the equation for $p :: s.$
2. The other arguments of a recursive call do not contain $F.$

The right side of the equation for $0$ or for $\varepsilon$ contains no recursive calls.

**Example.** The value of $\mathrm{double}$ is twice its argument. The argument and the value are
numbers, and the argument is the recursion argument:

$$\mathrm{double}(0) = 0 \qquad\qquad \mathrm{double}(k\texttt{+1}) = \mathrm{double}(k)\texttt{+1}\texttt{+1}$$

The right side of the second equation contains one recursive call, $\mathrm{double}(k).$ Its
argument is the letter $k,$ as condition 1 requires. The table shows how $\mathrm{double}(2)$ is
calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $\mathrm{double}(0) = 0$ | first equation |
| 2 | $\mathrm{double}(1) = 0\texttt{+1}\texttt{+1} = 2$ | second equation with $0$ for $k,$ and step 1 |
| 3 | $\mathrm{double}(2) = 2\texttt{+1}\texttt{+1} = 4$ | second equation with $1$ for $k,$ and step 2 |

**Example.** The value of $\mathrm{rev}$ for a list $s$ and $\varepsilon$ is $s$ in reverse order.
Both arguments and the value have the same kind, list of $K.$ The first argument is the recursion
argument:

$$\mathrm{rev}(\varepsilon, t) = t \qquad\qquad \mathrm{rev}(p :: s, t) = \mathrm{rev}(s, p :: t)$$

In the recursive call $\mathrm{rev}(s, p :: t),$ the first argument is the letter $s.$ The second is
the term $p :: t,$ which does not contain $\mathrm{rev}.$ The table shows how a value is calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $\mathrm{rev}(1 :: (2 :: \varepsilon), \varepsilon) = \mathrm{rev}(2 :: \varepsilon, 1 :: \varepsilon)$ | second equation with $1$ for $p,$ $2 :: \varepsilon$ for $s,$ and $\varepsilon$ for $t$ |
| 2 | $\mathrm{rev}(2 :: \varepsilon, 1 :: \varepsilon) = \mathrm{rev}(\varepsilon, 2 :: (1 :: \varepsilon))$ | second equation with $2$ for $p,$ $\varepsilon$ for $s,$ and $1 :: \varepsilon$ for $t$ |
| 3 | $\mathrm{rev}(\varepsilon, 2 :: (1 :: \varepsilon)) = 2 :: (1 :: \varepsilon)$ | first equation with $2 :: (1 :: \varepsilon)$ for $t$ |

**What is not allowed.** $F(0) = 0$ and $F(k\texttt{+1}) = F(k\texttt{+1})\texttt{+1}$ are not a
function definition, because the recursion argument in the recursive call is $k\texttt{+1},$ and not
$k.$ No function fulfills the second equation: if $n$ were its value for $k\texttt{+1},$ then $n$
would be $n\texttt{+1}.$

#### 1.1.3.5 How function definitions are written

- The signature is not always stated in words. It can be seen from the terms on both sides of the
  equations.
- If the kinds are not fixed by the equations, there is one definition for each possible kind. For
  example, there is one function symbol $\mathrm{pair}$ for each kind $K.$ All of them are written
  with the same word, and the arguments show which one is meant. If nothing shows the kind, then
  what is said holds for every kind, as for $\varepsilon$ (§1.1.1.3).
- A definition can introduce another way to write a function symbol with its arguments, for example
  with a sign between two arguments.

### 1.1.4 Statements

This subsection has five parts: *The forms of statements* (§1.1.4.1), *Omitting parentheses*
(§1.1.4.2), *Free letters and substitution* (§1.1.4.3), *Properties* (§1.1.4.4), and *Schemas*
(§1.1.4.5).

#### 1.1.4.1 The forms of statements

**Definition 1.4 (statement).** The ***statements*** are given by the table, and there are no
others.

| Name | Written | Read | Condition |
|---|---|---|---|
| equation | $X = Y$ | $X$ is $Y$ | as in Definition 1.2 |
| ***conjunction*** | $(P \curlywedge Q)$ | $P$ and $Q$ | |
| ***disjunction*** | $(P \curlyvee Q)$ | $P$ or $Q,$ where both may be true | |
| ***implication*** | $(P \Rightarrow Q)$ | if $P,$ then $Q$ | |
| ***universal statement*** | $\bigwedge k\ P$ | for every $k,$ $P$ | instead of $k,$ there can be any letter for objects of one kind |
| ***existential statement*** | $\bigvee k\ P$ | for some $k,$ $P;$ or: there is a $k$ such that $P$ | as for a universal statement |

**Abbreviations.** The following are abbreviations for statements:

| Written | Stands for | Read |
|---|---|---|
| $\sharp$ | $0 = 1$ | ***absurdity*** |
| $\sim\negthinspace P$ | $(P \Rightarrow \sharp)$ | not $P,$ the ***negation*** of $P$ |
| $X \ne Y$ | $\sim\negthinspace X = Y$ | $X$ is not $Y$ |
| $(P \Leftrightarrow Q)$ | $((P \Rightarrow Q) \curlywedge (Q \Rightarrow P))$ | $P$ if and only if $Q$ |

A definition can introduce a sign or a word as a further abbreviation for a statement. A word that
abbreviates a statement begins with a capital letter, and a word in a function symbol begins with a
small letter.

**What the signs are for.** The signs $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge,$
$\bigvee,$ $\sharp,$ $\sim$ and $\Leftrightarrow$ belong to our notation. They are not signs of
$\mathbf T,$ and statements are not objects. Later chapters study logics whose formulas contain
signs such as $\wedge,$ $\vee,$ $\to,$ $\forall$ and $\exists.$ The signs of these formulas belong
to the logics that are studied. For example, $\curlywedge$ and $\wedge$ are both read as "and", but
$\curlywedge$ joins statements of the Description, and $\wedge$ joins formulas of a logic.

The lemmas, and the steps by which we prove them, are written with the signs $\curlywedge,$
$\curlyvee$ and so on. In explanations, we also use the words in the column *Read*.

#### 1.1.4.2 Omitting parentheses

The parentheses in Definition 1.4 and in the table of abbreviations are omitted in two cases:

- *The statement stands alone.* Then nothing is written beside its outer parentheses, and they are omitted.
- *The order of strength shows where the parentheses belong.* The order goes from the strongest to the weakest:
  1. $=$ and $\ne,$ and signs that a definition introduces, such as $\le$ (Definition 1.10);
  2. $\bigwedge k,$ $\bigvee k$ and $\sim;$
  3. $\curlywedge;$
  4. $\curlyvee;$
  5. $\Rightarrow$ and $\Leftrightarrow.$ If $\Rightarrow$ or $\Leftrightarrow$ joins two statements, and one of the two is itself formed with $\Rightarrow$ or $\Leftrightarrow,$ then the parentheses of this one are written, as in $P \Rightarrow (Q \Rightarrow R).$

To read a statement, we begin with the strongest: first, all equations are formed, then the
statements with $\bigwedge k,$ $\bigvee k$ and $\sim,$ and so on. The table shows examples:

| Written | Stands for | Does not stand for |
|---|---|---|
| $P \curlywedge Q \Rightarrow R$ | $((P \curlywedge Q) \Rightarrow R)$ | $(P \curlywedge (Q \Rightarrow R))$ |
| $\bigvee k\ P \curlywedge Q$ | $(\bigvee k\ P \curlywedge Q),$ where only $P$ belongs to $\bigvee k$ | $\bigvee k\ (P \curlywedge Q)$ |
| $\sim\negthinspace P \curlyvee Q$ | $(\sim\negthinspace P \curlyvee Q),$ where only $P$ belongs to $\sim$ | $\sim\negthinspace (P \curlyvee Q)$ |
| $P \curlywedge Q \curlyvee R$ | $((P \curlywedge Q) \curlyvee R)$ | $(P \curlywedge (Q \curlyvee R))$ |

$P \curlywedge Q \curlywedge R$ stands for $(P \curlywedge Q) \curlywedge R,$ and likewise for
$\curlyvee.$

*Extra parentheses.* Parentheses may also be written around other statements, as in
$\sim\negthinspace (P).$ Extra parentheses only show where the statement begins and ends.

#### 1.1.4.3 Free letters and substitution

**Free letters.** A letter for objects is ***free in*** a statement or ***bound*** in it, according
to the form of the statement:

- Every letter in an equation is free in this equation.
- A letter is free in a conjunction, a disjunction or an implication if it is free in one of the two
  statements of which it is built.
- The free letters of $\bigwedge k\ P$ and of $\bigvee k\ P$ are those of $P,$ except $k.$ We say
  that $\bigwedge$ and $\bigvee$ bind the letter $k$ in $P.$

**Example.** In the statement $\bigvee j\ k = j\texttt{+1},$ the letter $k$ is free, and $j$ is
bound. The statement says something about $k,$ but not about $j.$

**Definition 1.5 (substitution).** Let $k$ be a letter for objects, and let $X$ be a term of the
same kind. $P[X/k]$ is the result of the ***substitution*** of $X$ for $k$ in the statement $P.$ If
$k$ is not free in $P,$ then $P[X/k]$ is $P.$ If $k$ is free in $P,$ the result depends on the form
of $P$:

- *An equation.* $P[X/k]$ is $P$ with $X$ in place of $k,$ wherever $k$ stands.
- *A conjunction, a disjunction or an implication.* The substitution is carried out in both of the
  statements of which $P$ is built.
- $\bigwedge j\ Q.$ The letter $j$ is not $k,$ because $k$ is free in $P.$
  - If $j$ is not a letter in $X,$ then $P[X/k]$ is $\bigwedge j\ Q[X/k].$
  - If $j$ is a letter in $X,$ this letter of $X$ must not become bound. So the bound letter is changed
    first: $P[X/k]$ is $\bigwedge i\ Q[i/j][X/k].$ Here $i$ is the letter $j$ with one or more
    primes added, as few as possible, so that $i$ stands neither in $Q$ nor in $X.$
- $\bigvee j\ Q.$ The same holds with $\bigvee$ for $\bigwedge.$

Here, $[X/k]$ applies only to the statement directly before it. So $\bigwedge j\ Q[X/k]$ is
$\bigwedge j\ (Q[X/k]).$ If several substitutions follow each other, they are carried out from left
to right. If $P$ is written with an abbreviation, the substitution is carried out in the statement
for which it stands.

**Example.** Let $P$ be the statement $\bigvee j\ j = k\texttt{+1}.$ Then $P[j/k]$ is the statement
$\bigvee j'\ j' = j\texttt{+1}.$ It is not $\bigvee j\ j = j\texttt{+1},$ which is false.

#### 1.1.4.4 Properties

**Definition 1.6 (property).** A ***property*** of numbers is a statement in which a letter $k$ for
numbers can be free. We write $P(k)$ for it. If $X$ is a term of the kind number, then $P(X)$ is
$P(k)[X/k].$ Properties of other objects are written in the same way, such as $P(s).$ A property
$P(j, k)$ of two objects is a statement in which $j$ and $k$ can be free. $P(X, Y)$ is the result of
putting $X$ for $j$ and $Y$ for $k$ at the same time. That is, $P(X, Y)$ is
$P(j, k)[i/j][Y/k][X/i],$ where $i$ is a letter of the kind of $j$ that stands in none of
$P(j, k),$ $X$ and $Y.$ The same holds for properties of more than two objects.

**Several objects.** Where this is said, $r$ stands for a tuple whose components are different
letters for objects. Each of these letters can be of its own kind. For example, let $r$ stand for
the tuple $j, p.$ Then:

- $F(r)$ is the term $F(j, p),$ and $F(k, r)$ is the term $F(k, j, p).$
- $P(r)$ is a property $P(j, p)$ of two objects.
- $\bigwedge r\ P(r)$ is $\bigwedge j \bigwedge p\ P(j, p).$

**Example.** If $P(k)$ is the statement $\mathrm{pred}(k\texttt{+1}) = k,$ then $P(k\texttt{+1})$ is
the statement $\mathrm{pred}(k\texttt{+1}\texttt{+1}) = k\texttt{+1}.$

**Example.** If $P(j, k)$ is the statement $j = k\texttt{+1},$ then $P(k, j)$ is the statement
$k = j\texttt{+1}.$ If we first put $k$ for $j,$ and then $j$ for $k,$ we get $j = j\texttt{+1}$
instead.

**Only one.** That there is only one $k$ with $P(k)$ means
$\bigwedge j \bigwedge k\ (P(j) \curlywedge P(k) \Rightarrow j = k).$

#### 1.1.4.5 Schemas

**Definition 1.7 (schema, instance).** A ***schema*** is a text with schematic letters for other
things than objects, for example with letters for statements, properties, terms, function symbols or
kinds. It can have a condition on them. If it is fixed what these letters stand for, and the
condition is fulfilled, we get a particular text. It is called an ***instance of the schema***. To
state a schema is to state all its instances.

**Example.** $P \Rightarrow (Q \Rightarrow P)$ is a schema. If $P$ stands for $k = 0,$ and $Q$ for
$\sharp,$ we get the instance $k = 0 \Rightarrow (\sharp \Rightarrow k = 0).$ The schema
itself is not a statement in the sense of Definition 1.4, because $P$ and $Q$ are not statements,
but letters for statements.

**Letters for objects.** $k\texttt{+1} \ne 0$ is not a schema, but one statement. The letter $k$ is
a term (Definition 1.1), and a part of the statement itself.

### 1.1.5 Logic and induction

This subsection has five parts: *The given statements* (§1.1.5.1), *The rules of logic* (§1.1.5.2),
*Derived rules* (§1.1.5.3), *The law of excluded middle* (§1.1.5.4), and *What is given about
numbers and lists* (§1.1.5.5).

#### 1.1.5.1 The given statements

The table contains what is given in §1.1.1 and §1.1.3, written as statements. That there are no
other numbers and lists is stated by the two rows for Induction. How objects are formed is not
stated in the table, because Definition 1.1 already contains it.

Each statement in the table is given for all objects for which its free letters can stand. So,
written in full, a given statement begins with $\bigwedge$ for each of these letters. For example,
the first given statement is $\bigwedge k\ k\texttt{+1} \ne 0.$

| Cited as | Statement | For |
|---|---|---|
| Numbers | $k\texttt{+1} \ne 0$ | |
| Signs | $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ | signs $p$ |
| Signs | $X \ne Y$ | any two different signs $X$ and $Y$ without a number |
| Signs | $X \ne \mathsf v_k \curlywedge X \ne \mathsf U_k \curlywedge X \ne \mathsf c_k \curlywedge X \ne \mathsf r_k$ | each sign $X$ without a number |
| Signs | $\mathsf v_j \ne \mathsf U_k \curlywedge \mathsf v_j \ne \mathsf c_k \curlywedge \mathsf v_j \ne \mathsf r_k$ | |
| Signs | $\mathsf U_j \ne \mathsf c_k \curlywedge \mathsf U_j \ne \mathsf r_k \curlywedge \mathsf c_j \ne \mathsf r_k$ | |
| Signs | $(\mathsf v_j = \mathsf v_k \Rightarrow j = k) \curlywedge (\mathsf U_j = \mathsf U_k \Rightarrow j = k)$ | |
| Signs | $(\mathsf c_j = \mathsf c_k \Rightarrow j = k) \curlywedge (\mathsf r_j = \mathsf r_k \Rightarrow j = k)$ | |
| the definition of the function | the defining equations | every function definition |
| Induction on numbers | $P(0) \curlywedge \bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1})) \Rightarrow \bigwedge k\ P(k)$ | every property $P(k)$ of numbers |
| Induction on lists | $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s)$ | every kind $K,$ and every property $P(s)$ of lists of $K$ |

Here, $\mathrm{Plain}(p)$ says that $p$ is one of the twelve signs without a number. It stands for:

$$p = \lambda \curlyvee p = \Pi \curlyvee p = \ulcorner \curlyvee p = \urcorner \curlyvee p = {:} \curlyvee p = {.} \curlyvee p = {\vdash} \curlyvee p = {\equiv} \curlyvee p = \mathsf{ctx} \curlyvee p = \mu \curlyvee p = {\mid} \curlyvee p = \mathsf{end}$$

#### 1.1.5.2 The rules of logic

Some statements are only supposed to be true. They are called ***suppositions***. A list $S$ of
suppositions may be empty. $S, P$ is the list $S$ with the statement $P$ added.

A ***sequent*** is written: $P$ from $S.$ It says that $P$ is true if all statements in $S$ are
true. A ***rule*** says which sequents may be added to a list of sequents.

**Definition 1.8 (proof).** A ***proof*** is a list of sequents. Each of them may be added, by one
of the rules in the table, to the list of those that stand before it. $P$ is ***proved from*** $S$
if there is a proof whose last sequent is: $P$ from $S.$ $P$ is ***proved*** if it is proved from
the empty list.

**Names of the rules.** Most rules are about one of the signs $\curlywedge,$ $\curlyvee,$
$\Rightarrow,$ $\bigwedge,$ $\bigvee$ and $\sharp.$ An ***introduction rule*** for a sign leads to a
statement that is formed with this sign, and an ***elimination rule*** uses such a statement. There
is no introduction rule for $\sharp.$

**How to read the table.** Each row is a schema (Definition 1.7). Whatever statements, properties,
terms and lists of suppositions its letters stand for, the sequent in the second column may be added
if the list contains the sequents in the third column, and the condition in the last column is
fulfilled. In the rules for $\bigwedge$ and $\bigvee,$ $X$ is a term of the kind of $k,$ and instead
of $k,$ there can be any letter for objects. In the last two rules, $X$ and $Y$ are terms of the
same kind.

| Rule | May be added | if the list contains | Condition |
|---|---|---|---|
| Supposition | $P$ from $S$ | | $P$ is in $S$ |
| Weakening | $P$ from $S'$ | $P$ from $S$ | every statement in $S$ is also in $S'$ |
| Given | $P$ from $S$ | | $P$ is one of the given statements (§1.1.5.1) |
| $\curlywedge$ introduction | $P \curlywedge Q$ from $S$ | $P$ from $S,$ and $Q$ from $S$ | |
| $\curlywedge$ elimination | $P$ from $S;$ also $Q$ from $S$ | $P \curlywedge Q$ from $S$ | |
| $\curlyvee$ introduction | $P \curlyvee Q$ from $S$ | $P$ from $S;$ or else $Q$ from $S$ | |
| $\curlyvee$ elimination | $R$ from $S$ | $P \curlyvee Q$ from $S,$ and $R$ from $S, P,$ and $R$ from $S, Q$ | |
| $\Rightarrow$ introduction | $P \Rightarrow Q$ from $S$ | $Q$ from $S, P$ | |
| $\Rightarrow$ elimination | $Q$ from $S$ | $P \Rightarrow Q$ from $S,$ and $P$ from $S$ | |
| $\bigwedge$ introduction | $\bigwedge k\ P(k)$ from $S$ | $P(k)$ from $S$ | $k$ is not free in any statement in $S$ |
| $\bigwedge$ elimination | $P(X)$ from $S$ | $\bigwedge k\ P(k)$ from $S$ | |
| $\bigvee$ introduction | $\bigvee k\ P(k)$ from $S$ | $P(X)$ from $S$ | |
| $\bigvee$ elimination | $R$ from $S$ | $\bigvee k\ P(k)$ from $S,$ and $R$ from $S, P(k)$ | $k$ is not free in $R,$ and not free in any statement in $S$ |
| $\sharp$ elimination | $P$ from $S$ | $\sharp$ from $S$ | |
| Reflexivity | $X = X$ from $S$ | | |
| Substitutivity | $P(Y)$ from $S$ | $X = Y$ from $S,$ and $P(X)$ from $S$ | |

An abbreviation and the statement for which it stands are the same statement. So there are no rules
for $\sim$ and $\Leftrightarrow.$

**Example.** The table shows a proof of the statement $\bigwedge k\ (k = 0 \Rightarrow 0 = k).$

| Step | Sequent | Rule |
|---|---|---|
| 1 | $k = 0$ from $k = 0$ | Supposition |
| 2 | $k = k$ from $k = 0$ | Reflexivity |
| 3 | $0 = k$ from $k = 0$ | Substitutivity, from 1 and 2, where $P(j)$ is $j = k$ |
| 4 | $k = 0 \Rightarrow 0 = k$ from the empty list | $\Rightarrow$ introduction, from 3 |
| 5 | $\bigwedge k\ (k = 0 \Rightarrow 0 = k)$ from the empty list | $\bigwedge$ introduction, from 4 |

**Rules that need no earlier sequent.** These are Supposition, Given and Reflexivity. So the first
sequent of every proof is added by one of them.

**Weakening.** What is proved from some suppositions is also proved from more suppositions, and their
order and repetitions do not matter. In particular, what is proved may be used under any
suppositions.

**Checking a proof.** To check whether a sequent may be added by a rule, we only look at how the
statements are written, and not at what they mean. For example, for $\Rightarrow$ elimination, we
check that one earlier sequent has $\Rightarrow$ between two statements, and that the first of them
is the statement of another earlier sequent.

**The conditions on free letters.** The rule $\bigwedge$ introduction leads from $P(k)$ to a
statement about every number. This is only right if nothing is supposed about $k.$ Without the
condition, the following sequent could be added after step 1 of the example: $\bigwedge k\ k = 0$
from $k = 0.$ So if one number were $0,$ then all numbers would be $0.$ In the rule $\bigvee$
elimination, $k$ is some object with the property $P,$ and nothing else may be supposed about it.

#### 1.1.5.3 Derived rules

A ***derived rule*** says that a sequent is proved if certain other sequents are proved. It is shown
by saying which rules of the table lead from the ones to the other. After that, it can be used like
a rule of the table. The first three derived rules say that equations can be reversed and combined.
In them, $j$ is a letter that does not stand in $X,$ $Y$ or $Z.$

1. *Symmetry.* If $X = Y$ is proved from $S,$ then so is $Y = X.$ Let $P(j)$ be $j = X.$ $P(X)$ is $X = X,$ which is proved from $S$ [Reflexivity]. So $P(Y)$ is proved from $S$ [Substitutivity]. This is $Y = X.$
2. *Transitivity.* If $X = Y$ and $Y = Z$ are proved from $S,$ then so is $X = Z.$ Let $P(j)$ be $X = j.$ $P(Y)$ is $X = Y,$ which is proved from $S.$ So $P(Z)$ is proved from $S$ [Substitutivity, with $Y$ for $X$ and $Z$ for $Y$]. This is $X = Z.$
3. *Symmetry for* $\ne.$ If $X \ne Y$ is proved from $S,$ then so is $Y \ne X.$ $Y = X$ is proved from $S, Y = X$ [Supposition], and so is $X = Y$ [Symmetry]. $X \ne Y$ is proved from $S, Y = X$ too [Weakening]. So $\sharp$ is proved from $S, Y = X$ [by $\Rightarrow$ elimination, because $X \ne Y$ stands for $X = Y \Rightarrow \sharp$]. So $Y = X \Rightarrow \sharp$ is proved from $S$ [by $\Rightarrow$ introduction]. This is $Y \ne X.$

The other derived rules are about bound letters. Two statements $P$ and $Q$ ***can be proved from
each other*** if $Q$ is proved from $P,$ and $P$ from $Q.$ In that case, if one of them is proved
from $S,$ then so is the other [by $\Rightarrow$ introduction, Weakening and $\Rightarrow$
elimination].

4. *Renaming.* Let $j$ be a letter of the kind of $k$ that does not stand in $P(k).$ Then $\bigwedge k\ P(k)$ and $\bigwedge j\ P(j)$ can be proved from each other, and so can $\bigvee k\ P(k)$ and $\bigvee j\ P(j).$ The letter $j$ stands in $P(j)$ exactly where $k$ is free in $P(k).$ So $k$ is not free in $P(j),$ and $P(j)[k/j]$ is $P(k).$
   - *From* $\bigwedge k\ P(k).$ $P(j)$ is proved from it [by $\bigwedge$ elimination, with $j$ for $X$]. So $\bigwedge j\ P(j)$ is proved from it [by $\bigwedge$ introduction. The letter $j$ is not free in $\bigwedge k\ P(k)$].
   - *From* $\bigvee k\ P(k).$ $\bigvee j\ P(j)$ is proved from $P(k)$ [by $\bigvee$ introduction, with $k$ for $X,$ because $P(j)[k/j]$ is $P(k)$]. So $\bigvee j\ P(j)$ is proved from $\bigvee k\ P(k)$ [by $\bigvee$ elimination. The letter $k$ is not free in $\bigvee j\ P(j)$].
   - *The two converses* are shown in the same way, with $j$ and $k$ exchanged, because $P(j)[k/j]$ is $P(k),$ and $k$ is not free in $P(j).$
5. *Order.* $\bigwedge j \bigwedge k\ P$ and $\bigwedge k \bigwedge j\ P$ can be proved from each other. $P$ is proved from the first [by $\bigwedge$ elimination, twice, with $j$ for $j$ and $k$ for $k$]. So the second is proved from the first [by $\bigwedge$ introduction, twice. The letters $j$ and $k$ are not free in the first]. The converse is shown in the same way, with $j$ and $k$ exchanged.
6. *Replacing a part.* Let $P$ and $Q$ be statements that can be proved from each other. Then a statement that contains $P$ as a part, and the statement with $Q$ in place of this part, can be proved from each other. It is enough to show this for one of the signs $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee$ at a time. For the first three, the introduction and elimination rules of the sign lead from one statement to the other. For $\bigwedge,$ $P$ is proved from $\bigwedge k\ P$ [by $\bigwedge$ elimination], and so $Q,$ and so $\bigwedge k\ Q$ [by $\bigwedge$ introduction. The letter $k$ is not free in $\bigwedge k\ P$]. For $\bigvee,$ $Q$ is proved from $P,$ and so $\bigvee k\ Q$ [by $\bigvee$ introduction]. So $\bigvee k\ Q$ is proved from $\bigvee k\ P$ [by $\bigvee$ elimination. The letter $k$ is not free in $\bigvee k\ Q$]. The converses are shown in the same way, with $P$ and $Q$ exchanged.

By 4 and 6, a bound letter can be renamed wherever it is bound in a statement.

#### 1.1.5.4 The law of excluded middle

The rules are those of ***intuitionistic logic***. They do not contain the ***law of excluded
middle***, which says $P \curlyvee \sim\negthinspace P$ for every statement $P.$ With this law, we
would have ***classical logic***. For example, we may not use without a proof that Goldbach's
conjecture is true or not true.

A proof may be based on the alternatives $P$ and $\sim\negthinspace P$ if
$P \curlyvee \sim\negthinspace P$ has been proved. In this case, $P$ may also be proved by supposing
$\sim\negthinspace P$ and proving $\sharp$ from it: if $P,$ there is nothing more to prove, and if
$\sim\negthinspace P,$ then $\sharp,$ and so $P$ [by $\sharp$ elimination].

If $P \curlyvee \sim\negthinspace P$ has not been proved, this way of proving $P$ is not available. If
$\sharp$ is proved from $\sim\negthinspace P,$ then $\Rightarrow$ introduction gives
$\sim\sim\negthinspace P,$ and not $P.$ By contrast, to prove $\sim\negthinspace P,$ we may always
suppose $P$ and prove $\sharp,$ since $\sim\negthinspace P$ stands for $P \Rightarrow \sharp.$

**Remark.** What is given in this section, together with the rules, is itself a theory in the sense
of §0.1.1. It is known as *Heyting arithmetic*, in a form with signs and lists. The functions are
known as *primitive recursive functions*, and rules like those in the table as *natural deduction*.
These names are mentioned only for readers who know them. Nothing in this book depends on them.

#### 1.1.5.5 What is given about numbers and lists

The table shows everything that is given about numbers and lists. The two columns have the same
form, except that one row is given only for numbers:

| | Numbers | Lists of $K$ | Where |
|---|---|---|---|
| How they are formed | $0,$ and $k\texttt{+1}$ | $\varepsilon,$ and $p :: s$ | §1.1.1.3 |
| The two forms are different | $k\texttt{+1} \ne 0$ | not given, but proved in Lemma 1.8 | §1.1.5.1 |
| Induction | Induction on numbers | Induction on lists | §1.1.5.1 |
| Recursion | definitions by recursion on a number | definitions by recursion on a list | §1.1.3.4 |

A definition by cases (§1.1.3.3) counts as a definition by recursion without recursive calls.

An explicit definition (§1.1.3.2) is not in the table, because it gives nothing that a definition by
cases does not give. For example, instead of the explicit definition
$F(k) = k\texttt{+1}\texttt{+1},$ we can take this definition by cases:

$$F(0) = 0\texttt{+1}\texttt{+1} \qquad\qquad F(k\texttt{+1}) = k\texttt{+1}\texttt{+1}\texttt{+1}$$

Every number is $0$ or $k\texttt{+1}$ for some $k$ (Lemma 1.1). So $F(k) = k\texttt{+1}\texttt{+1}$
can be proved from these two equations. If the first argument is a list, the same is possible with
Lemma 1.8. If it is a sign, it is possible with the first statement about signs in the table of
§1.1.5.1.

**What is proved from this.** The following facts could be expected among the given statements. They
are not given, because they can be proved:

- Every number is $0$ or $k\texttt{+1}$ for some $k,$ and $j\texttt{+1} = k\texttt{+1}$ only if
  $j = k$ (Lemma 1.1).
- Every list is $\varepsilon$ or $p :: s$ for some $p$ and $s.$ No $p :: s$ is $\varepsilon.$ And $p :: s = q :: t$ if and only if $p = q$ and $s = t$ (Lemma 1.8).

The statement $k\texttt{+1} \ne 0$ could be proved too, with a function that has the value $\lambda$
for $0$ and $\Pi$ for $k\texttt{+1}.$ It is given, so that the facts about numbers do not depend on
signs. The statements about signs could also be reduced to fewer. They are given in full, so that
the table in §1.1.5.1 shows which signs are different.

**What the definitions rely on.** Some proofs of these facts use functions that are defined by cases
or by recursion, such as $\mathrm{pred}.$ These proofs are not circular, since they use only the
defining equations, and the equations are given. But why do we accept that there is a function with
the equation $\mathrm{pred}(k\texttt{+1}) = k$? Because we have in mind that each number is formed
in only one way, so that the equations fix one value for each number. In this sense, the facts are
already behind what is given about functions. The same holds for lists.

## 1.2 How proofs are written

This section has six parts: *The layout of a proof* (§1.2.1), *Phrases and rules* (§1.2.2), *Routine
steps* (§1.2.3), *Chains* (§1.2.4), *Example* (§1.2.5), and *Schemas* (§1.2.6).

From here on, proofs are written in English. Each proof in English stands for a proof in the sense
of Definition 1.8, which is called its ***formal proof***.

### 1.2.1 The layout of a proof

A proof begins with *Proof.* and ends with ∎. If a lemma has several parts, each part has its own
proof, which begins with a label such as *Proof of part 2.* What stands before the first step only
says what is abbreviated, and which kind of induction is used. The proof itself is a numbered list
of steps.

- Each step states one statement, and gives its justification in brackets. A step that only supposes
  something, opens a case, or begins with "let" has no justification.
- A justification is one of the following:
  - a rule of logic (§1.1.5.2);
  - a given statement, such as [Numbers (§1.1)];
  - a definition or a lemma;
  - the numbers of earlier steps, or a supposition or case that is *in force* (§1.2.2);
  - the name of a *routine step* (§1.2.3).
- A bracket names the one rule of its step. Two things may be added: the names of *routine steps* (§1.2.3), as in [conjunctions and $\curlyvee$ introduction], and how often the rule is applied, if it is applied several times in a row.
- If a lemma is used with other terms than its letters, the bracket says which terms. The only exception is Lemma 1.8 (§1.4.1).
- Steps that are indented below a step belong to this step. There are such indented steps below a case, below the two parts of a proof by induction, which are called *Base* and *Step*, below the two directions of a statement with $\Leftrightarrow,$ and below the words "We show that" (§1.2.2).

**Given statements.** They are cited as the first column of the table in §1.1.5.1 says. For example,
[Numbers (§1.1)] means that the step uses the statement in the row Numbers. There are several rows
with the first cell Signs. [Signs (§1.1)] means that the step uses one or more of them. The defining
equations of a function are cited by the definition of the function.

**Letters in lemmas.** A lemma that contains free letters is meant for all objects for which these
letters stand. For example, a lemma with the text $\mathrm{pred}(k\texttt{+1}) = k$ would say
$\bigwedge k\ \mathrm{pred}(k\texttt{+1}) = k.$ So its proof begins with "Let $k$ be any number",
and ends with the rule $\bigwedge$ introduction.

### 1.2.2 Phrases and rules

At each point of a proof, certain statements are ***in force***. They are the suppositions that have
been made, and have not been ended yet. A step with the statement $P$ stands for the sequent: $P$
from $S,$ where $S$ is the list of the statements in force. The table shows the phrases that add a
statement to this list, or announce that a rule will be used:

| Phrase | What is in force from here on | The rule that ends it |
|---|---|---|
| Suppose that $P.$ | $P$ | $\Rightarrow$ introduction |
| Case: $P.$ | $P,$ which is one of the two statements joined by $\curlyvee$ | $\curlyvee$ elimination |
| $\bigvee k\ P(k)$ […]. Take such a $k.$ | $P(k).$ This is called a ***choice*** of $k.$ | $\bigvee$ elimination |
| Let $k$ be any number. | nothing is added | $\bigwedge$ introduction, which is announced by these words |

In the next four items, "the step" is the step that uses the rule.

- **$\Rightarrow$ introduction.** The step says which supposition it ends.
- **$\curlyvee$ elimination.** Each case ends with the statement that is to be proved. The step that
  ends the cases names the statement with $\curlyvee,$ and the last step of each case. If there are
  three or more alternatives, the rule is applied more than once.
- **$\bigvee$ elimination.** The step says which choice it ends. The letter of the choice must not be
  free in the statement that is proved, or in the other statements in force.
- **$\bigwedge$ introduction.** The step says in which earlier step the rule was announced. The letter
  must not be free in the statements that are still in force. If several letters were announced, the
  rule is applied once for each of them.

If $r$ stands for several objects (§1.1.4.4), a step about $r$ stands for one step for each of the
letters. For example, let $r$ stand for $j, p.$ Then "Let $r$ be any object" stands for "Let $j$ be
any number, and $p$ any object". $\bigwedge$ introduction for $r$ stands for $\bigwedge$
introduction for $p,$ and then for $j.$

The following phrases and brackets are also used:

- "Let $k$ be any number, and suppose that $P(k)$" announces $\bigwedge$ introduction and makes a
  supposition in one step.
- After "Take such a $k$", a later step that cites the choice uses the statement $P(k).$
- "Case: $\bigvee k\ P(k).$ Take such a $k$" opens a case and makes a choice.
- "We show that $P$" says what the steps below this line prove. The line has no justification itself.
  The last of these steps states what has been proved, and later steps cite this last step.
- [the supposition 2.1] and [the case 2.1] cite the statement that was supposed in step 2.1. A
  supposition $P \curlywedge Q$ may be cited for either part.
- If a supposition is not needed for the proof of $Q,$ the step $P \Rightarrow Q$ [by $\Rightarrow$
  introduction] follows directly from $Q.$

**Contradiction.** If $P$ and $\sim\negthinspace P$ have both been proved, then $\sharp$ [by
$\Rightarrow$ elimination], because $\sim\negthinspace P$ stands for $P \Rightarrow \sharp.$ From
$\sharp,$ every statement can be proved [by $\sharp$ elimination]. To prove $\sim\negthinspace P,$
we suppose $P$ and prove $\sharp.$

**Induction.** A proof by Induction on $k,$ where $k$ is a letter for numbers, uses Induction on
numbers (§1.1.5.1). It says which property $P(k)$ is used. The part *Base* proves $P(0).$ The part
*Step* supposes $P(k),$ which is called the ***induction hypothesis***, and proves
$P(k\texttt{+1}).$ The last step names Induction on numbers. A proof by Induction on lists says
which property $P(s)$ is used. Its part *Base* proves $P(\varepsilon),$ and its part *Step* supposes
$P(s),$ the induction hypothesis, and proves $P(p :: s).$

### 1.2.3 Routine steps

Some kinds of steps of the formal proof are so common that they are not written as steps of their
own. They are called ***routine steps***. A bracket that contains one names it. These are the first
six kinds:

- *Suppositions.* A statement in force may be used without naming the rule Supposition. What has been
  proved may still be used when further statements are in force, by Weakening. Brackets do not name
  Supposition and Weakening.
- *Conjunctions* [conjunctions]. The name stands for $\curlywedge$ introduction and $\curlywedge$
  elimination. A supposition $P \curlywedge Q$ also stands for both of its parts. The order and the
  grouping of statements joined by $\curlywedge$ may be changed. A statement $P \Leftrightarrow Q$
  is proved from its two directions in this way.
- *Using a statement with* $\bigwedge$ *or* $\Rightarrow.$ The statement may be something that is
  given, a definition, a lemma, a supposition or an earlier step. The bracket names the statement
  that is used. The step stands for $\bigwedge$ elimination, with the terms that the bracket names,
  and for $\Rightarrow$ elimination, if there are conditions. The bracket names the steps in which
  the conditions have been proved. The equations of a function definition are used in the same way.
  If a definition introduces an abbreviation, the step replaces the abbreviation by the statement
  for which it stands, or the reverse. If this statement begins with $\bigvee,$ the step also
  contains $\bigvee$ introduction. The bracket then names the term, as in [Definition 1.10, with $i'$
  for $i$], or the step from which it can be seen.
- *Equality* [equality]. The name stands for Reflexivity, Symmetry, Transitivity, Symmetry for $\ne,$
  and Substitutivity (§1.1.5.2 and §1.1.5.3).
- *Renaming* [renaming]. The name stands for the derived rules 4 to 6 of §1.1.5.3, by which bound
  letters are renamed, and the order of several $\bigwedge$ is changed. It is not written if the
  bracket names a lemma with another letter for one of its bound letters. For example,
  $k = 0 \curlyvee \bigvee k'\ k = k'\texttt{+1}$ [Lemma 1.1, part 1, with $k$ for $n$ and $k'$ for
  $k$] contains a renaming of the bound letter $k$ to $k'.$ The same holds for what is given.
- *Equivalence* [equivalence]. Let $P \Leftrightarrow Q$ be proved. Then $P$ may be replaced by $Q$ in
  a statement that is built from $P$ and other statements with $\curlywedge,$ $\curlyvee,$
  $\Rightarrow$ and $\sim.$ Also, the order and the grouping of statements joined by $\curlyvee$ may
  be changed. And if $\sim\negthinspace Q$ has been proved, the statement $P \curlyvee Q$ may be
  replaced by $P.$ In the formal proof, such a replacement uses only the rules for $\curlywedge,$
  $\curlyvee$ and $\Rightarrow,$ and $\sharp$ elimination.

Two more kinds are introduced together with the lemmas on which they rest: one after Lemma 1.2, and
one after Lemma 1.9.

### 1.2.4 Chains

Several steps may share one numbered line, as a ***chain***: $P$ [justification], so $Q$
[justification], so $R$ [justification]. Each step of a chain still has its own bracket. A chain is
allowed under these conditions:

- each step, after the first, uses the step just before it;
- apart from that, a step uses only what is given, definitions, lemmas, and the statements in force,
  and never another numbered step;
- no step of the chain begins or ends a supposition, a case or a choice.

A chain only saves space. To write its steps out, start a new numbered step at each "so", and cite
the step that it uses by its number. For example, let $P(k)$ be
$k = 0 \curlyvee k \ne 0.$ Then the chain

> $0 = 0$ [equality], so $P(0)$ [by $\curlyvee$ introduction]

stands for these two steps:

> 1. $0 = 0$ [equality].
> 2. $P(0)$ [by $\curlyvee$ introduction, from 1].

### 1.2.5 Example

**Example.** $k = 0 \curlyvee k \ne 0.$

*Proof.* By Induction on $k,$ where $P(k)$ is $k = 0 \curlyvee k \ne 0.$

1. *Base.*
   1. $0 = 0$ [equality], so $P(0)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $k$ be any number, and suppose that $P(k)$ (the induction hypothesis, which is not needed).
   2. $k\texttt{+1} \ne 0$ [Numbers (§1.1)], so $P(k\texttt{+1})$ [by $\curlyvee$ introduction].
   3. $P(k) \Rightarrow P(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   4. $\bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1}))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 1.1 and 2.4]. ∎

The table shows the formal proof for which steps 2.1 to 2.4 stand. $S$ is the list that contains
only the statement $P(k)$:

| Sequent | Rule | Step |
|---|---|---|
| $\bigwedge k\ k\texttt{+1} \ne 0$ from $S$ | Given, for Numbers | 2.2 |
| $k\texttt{+1} \ne 0$ from $S$ | $\bigwedge$ elimination | 2.2 |
| $P(k\texttt{+1})$ from $S$ | $\curlyvee$ introduction | 2.2 |
| $P(k) \Rightarrow P(k\texttt{+1})$ from the empty list | $\Rightarrow$ introduction | 2.3 |
| $\bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1}))$ from the empty list | $\bigwedge$ introduction | 2.4 |

### 1.2.6 Schemas

What is stated as a lemma is often a schema (Definition 1.7). After $\bigwedge,$ there cannot be a
letter for properties, statements, functions or kinds, because these are not objects. So a lemma
about any property $P,$ any function $F$ or any kind $K$ is not a single statement. For each
particular property, function or kind, there is one lemma, which is an instance of the schema.

**Presentation.** A lemma that is a schema is presented in this order:

1. a line *Letters* that says what its letters stand for. They keep to the table of §1.1.1.2;
2. a line *Instance* with one small instance, unless an example before the lemma already shows one;
3. a line *Statement* with the general statement;
4. the proof.

**Lemmas about any kind.** In many lemmas about lists, $p$ and $q$ stand for objects of any kind
$K,$ and $s$ and $t$ for lists of $K.$ Such a lemma is a schema with the letter $K,$ even if $K$ is
not written in it. For example, $p :: s \ne \varepsilon$ is one statement if $p$ stands for numbers,
and another one if $p$ stands for signs. The functions in such a lemma are those for the kind $K$
(§1.1.3.5). If a lemma is a schema only in this way, the lines *Letters*, *Instance* and *Statement*
are omitted.

**The proof of a schema.** The proof is written with the same letters. Whatever they stand for, it
becomes the proof of the instance if the letters are filled in. So a schema is proved once, and not
instance by instance. For each step, we check that it follows by its rule whatever the letters stand
for. This is possible because the rules apply by the form of the statements (§1.1.5.2). For example,
$\Rightarrow$ elimination leads from $P \Rightarrow Q$ and $P$ to $Q,$ whatever statements $P$ and
$Q$ are.

**Two kinds of "if".** They must be kept apart:

- *A condition on the letters* concerns what the letters of the schema stand for. An example is "if
  $F$ does not occur in $Z$". It is not a statement in the sense of Definition 1.4, and it is not
  proved. It is settled before the proof is written out.
- *A case of the proof*, such as "Case: $j \le k$", concerns objects. It is a part of the proof, and
  needs a statement with $\curlyvee$ that has been proved (§1.2.2).

**Steps in words.** The statement of a step can depend on the particular property or function. If no
single statement with signs fits all properties or functions, the statement of the step is described
in words.

**Exchanging letters.** If two proofs or two cases differ only in certain signs and letters, the
steps are written only for the first one. For the second one, the text says which signs and letters
are to be exchanged.

**Example.** Three negations can be reduced to one.

*Letters:* $P,$ a statement.

*Instance:* $\sim\sim\sim\negthinspace k = 0 \Rightarrow \sim\negthinspace k = 0.$

*Statement:* $\sim\sim\sim\negthinspace P \Rightarrow \sim\negthinspace P.$

*Proof.*

1. Suppose that $\sim\sim\sim\negthinspace P.$
2. Suppose that $P.$
3. Suppose that $\sim\negthinspace P.$
4. $\sharp$ [by $\Rightarrow$ elimination, from the suppositions 3 and 2].
5. $\sim\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the supposition 3].
6. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 1 and 5].
7. $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the supposition 2].
8. $\sim\sim\sim\negthinspace P \Rightarrow \sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

## 1.3 Numbers

This section has three parts: *The forms of numbers* (§1.3.1), *Sums and order* (§1.3.2), and
*Decidable properties* (§1.3.3).

### 1.3.1 The forms of numbers

**Lemma 1.1 (the forms of numbers).**

1. $n = 0 \curlyvee \bigvee k\ n = k\texttt{+1}.$
2. $j\texttt{+1} = k\texttt{+1} \Rightarrow j = k.$

*Proof of part 1.* By Induction on $n,$ where $P(n)$ is
$n = 0 \curlyvee \bigvee k\ n = k\texttt{+1}.$

1. *Base.*
   1. $0 = 0$ [equality], so $P(0)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $n$ be any number, and suppose that $P(n)$ (the induction hypothesis, which is not needed).
   2. $n\texttt{+1} = n\texttt{+1}$ [equality], so $\bigvee k\ n\texttt{+1} = k\texttt{+1}$ [by $\bigvee$ introduction, with $n$ for $k$], so $P(n\texttt{+1})$ [by $\curlyvee$ introduction].
   3. $P(n) \Rightarrow P(n\texttt{+1})$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   4. $\bigwedge n\ (P(n) \Rightarrow P(n\texttt{+1}))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge n\ P(n)$ [Induction on numbers (§1.1), from 1.1 and 2.4]. ∎

*Proof of part 2.*

1. Let $j$ and $k$ be any numbers, and suppose that $j\texttt{+1} = k\texttt{+1}.$
2. $\mathrm{pred}(j\texttt{+1}) = \mathrm{pred}(k\texttt{+1})$ [equality, from the supposition 1].
3. $\mathrm{pred}(j\texttt{+1}) = j \curlywedge \mathrm{pred}(k\texttt{+1}) = k$ [definition of $\mathrm{pred}$ (§1.1.3.3), twice].
4. $j = k$ [equality, from 2 and 3].
5. $j\texttt{+1} = k\texttt{+1} \Rightarrow j = k$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge j \bigwedge k\ (j\texttt{+1} = k\texttt{+1} \Rightarrow j = k)$ [by $\bigwedge$ introduction, announced in 1]. ∎

**Different numbers.** It can now be proved that two different ones of the numbers $0,$ $1,$ $2$ and
so on are different. For example, suppose that $3 = 1.$ This is $2\texttt{+1} = 0\texttt{+1}.$ So
$2 = 0$ [part 2]. But $2$ is $1\texttt{+1},$ and $1\texttt{+1} \ne 0$ [Numbers (§1.1)]. So
$3 \ne 1.$ For any other two of these numbers, part 2 is used until one of the two numbers is $0.$

### 1.3.2 Sums and order

**Definition 1.9 (sum).** The ***sum*** $j + k$ is defined by recursion on $k$:

$$j + 0 = j \qquad\qquad j + k\texttt{+1} = (j + k)\texttt{+1}$$

On the left side of the second equation, $\texttt{+1}$ belongs only to $k$ (§1.1.2.2).

**Example.** The table shows how $2 + 2$ is calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $2 + 0 = 2$ | first equation |
| 2 | $2 + 1 = 2\texttt{+1} = 3$ | second equation with $0$ for $k,$ and step 1 |
| 3 | $2 + 2 = 3\texttt{+1} = 4$ | second equation with $1$ for $k,$ and step 2 |

**The sum of a number and $1.$** For every number $j,$ $j + 1 = j\texttt{+1}.$ The reason is that
$1$ stands for $0\texttt{+1}.$ So $j + 1$ is $(j + 0)\texttt{+1}$ [second equation, with $0$ for
$k$], and $j + 0$ is $j$ [first equation].

**How the next number is written.** From here on, we write $k + 1$ for $k\texttt{+1},$ also with any
other term of the kind number in place of $k.$ So $k + 1$ is still the form that is used in
definitions by cases and by recursion (§1.1.3.3), and in Induction on numbers. What was stated with
$\texttt{+1}$ is cited in the new form too. For example, the second equation of Definition 1.9 is
now written $j + (k + 1) = (j + k) + 1.$

**Lemma 1.2 (sums).**

1. $0 + k = k.$
2. $(j + 1) + k = (j + k) + 1.$
3. $j + k = k + j.$
4. $(j + k) + l = j + (k + l).$
5. $j + l = k + l \Rightarrow j = k.$

*Proof of part 1.* By Induction on $k,$ where $P(k)$ is $0 + k = k.$

1. *Base.*
   1. $0 + 0 = 0$ [Definition 1.9].
2. *Step.*
   1. Let $k$ be any number, and suppose that $0 + k = k$ (the induction hypothesis).
   2. $0 + (k + 1) = (0 + k) + 1$ [Definition 1.9].
   3. $0 + (k + 1) = k + 1$ [equality, from 2.2 and the supposition 2.1].
   4. $P(k) \Rightarrow P(k + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   5. $\bigwedge k\ (P(k) \Rightarrow P(k + 1))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 1.1 and 2.5]. ∎

*Proof of part 2.*

1. Let $j$ be any number. We use Induction on $k,$ where $P(k)$ is $(j + 1) + k = (j + k) + 1.$
2. *Base.*
   1. $(j + 1) + 0 = j + 1$ [Definition 1.9].
   2. $j + 0 = j$ [Definition 1.9].
   3. $(j + 1) + 0 = (j + 0) + 1$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $k$ be any number, and suppose that $(j + 1) + k = (j + k) + 1$ (the induction hypothesis).
   2. $(j + 1) + (k + 1) = ((j + 1) + k) + 1$ [Definition 1.9].
   3. $(j + 1) + (k + 1) = ((j + k) + 1) + 1$ [equality, from 3.2 and the supposition 3.1].
   4. $j + (k + 1) = (j + k) + 1$ [Definition 1.9].
   5. $(j + 1) + (k + 1) = (j + (k + 1)) + 1$ [equality, from 3.3 and 3.4].
   6. $P(k) \Rightarrow P(k + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   7. $\bigwedge k\ (P(k) \Rightarrow P(k + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 2.3 and 3.7].
5. $\bigwedge j \bigwedge k\ (j + 1) + k = (j + k) + 1$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 3.*

1. Let $j$ be any number. We use Induction on $k,$ where $P(k)$ is $j + k = k + j.$
2. *Base.*
   1. $j + 0 = j$ [Definition 1.9].
   2. $0 + j = j$ [part 1, with $j$ for $k$].
   3. $j + 0 = 0 + j$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $k$ be any number, and suppose that $j + k = k + j$ (the induction hypothesis).
   2. $j + (k + 1) = (j + k) + 1$ [Definition 1.9].
   3. $(k + 1) + j = (k + j) + 1$ [part 2, with $k$ for $j$ and $j$ for $k$].
   4. $j + (k + 1) = (k + 1) + j$ [equality, from 3.2, 3.3 and the supposition 3.1].
   5. $P(k) \Rightarrow P(k + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   6. $\bigwedge k\ (P(k) \Rightarrow P(k + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 2.3 and 3.6].
5. $\bigwedge j \bigwedge k\ j + k = k + j$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 4.*

1. Let $j$ and $k$ be any numbers. We use Induction on $l,$ where $P(l)$ is $(j + k) + l = j + (k + l).$
2. *Base.*
   1. $(j + k) + 0 = j + k$ [Definition 1.9].
   2. $k + 0 = k$ [Definition 1.9].
   3. $(j + k) + 0 = j + (k + 0)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $l$ be any number, and suppose that $(j + k) + l = j + (k + l)$ (the induction hypothesis).
   2. $(j + k) + (l + 1) = ((j + k) + l) + 1$ [Definition 1.9].
   3. $(j + k) + (l + 1) = (j + (k + l)) + 1$ [equality, from 3.2 and the supposition 3.1].
   4. $j + ((k + l) + 1) = (j + (k + l)) + 1$ [Definition 1.9].
   5. $k + (l + 1) = (k + l) + 1$ [Definition 1.9].
   6. $(j + k) + (l + 1) = j + (k + (l + 1))$ [equality, from 3.3, 3.4 and 3.5].
   7. $P(l) \Rightarrow P(l + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   8. $\bigwedge l\ (P(l) \Rightarrow P(l + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge l\ P(l)$ [Induction on numbers (§1.1), from 2.3 and 3.8].
5. $\bigwedge j \bigwedge k \bigwedge l\ (j + k) + l = j + (k + l)$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 5.*

1. Let $j$ and $k$ be any numbers. We use Induction on $l,$ where $P(l)$ is $j + l = k + l \Rightarrow j = k.$
2. *Base.*
   1. Suppose that $j + 0 = k + 0.$
   2. $j + 0 = j \curlywedge k + 0 = k$ [Definition 1.9, twice].
   3. $j = k$ [equality, from 2.2 and the supposition 2.1].
   4. $P(0)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *Step.*
   1. Let $l$ be any number, and suppose that $P(l)$ (the induction hypothesis).
   2. Suppose that $j + (l + 1) = k + (l + 1).$
   3. $j + (l + 1) = (j + l) + 1 \curlywedge k + (l + 1) = (k + l) + 1$ [Definition 1.9, twice].
   4. $(j + l) + 1 = (k + l) + 1$ [equality, from 3.3 and the supposition 3.2].
   5. $j + l = k + l$ [Lemma 1.1, part 2, with $j + l$ and $k + l$ for $j$ and $k,$ from 3.4].
   6. $j = k$ [by $\Rightarrow$ elimination, from the supposition 3.1 and 3.5].
   7. $P(l + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   8. $P(l) \Rightarrow P(l + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   9. $\bigwedge l\ (P(l) \Rightarrow P(l + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge l\ P(l)$ [Induction on numbers (§1.1), from 2.4 and 3.9].
5. $\bigwedge j \bigwedge k \bigwedge l\ (j + l = k + l \Rightarrow j = k)$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

By parts 3 and 4, the order and the grouping in a sum do not matter. From here on, we write sums
without parentheses. A change of the order or the grouping in a sum, by parts 1 to 4, is a routine
step (§1.2.3). Its name in brackets is [sums]. In such a step, $k + 1$ may also be read as the sum
of $k$ and $1,$ because this is the same number.

**Definition 1.10 (order).** $j$ is ***at most*** $k,$ written $j \le k,$ if
$\bigvee i\ k = j + i.$ $j$ is ***smaller*** than $k,$ written $j < k,$ if $j + 1 \le k.$

**Lemma 1.3 (order).**

1. $0 \le k \curlywedge k \le k \curlywedge k \le k + 1 \curlywedge k < k + 1.$
2. $j \le k \curlywedge k \le l \Rightarrow j \le l.$
3. $j + 1 \le k + 1 \Leftrightarrow j \le k.$
4. $j \le k \curlyvee k < j.$
5. $\sim\negthinspace (j \le k \curlywedge k < j).$
6. $j \le k \Rightarrow j < k \curlyvee j = k.$
7. $\sim\negthinspace (k < 0) \curlywedge \sim\negthinspace (k < k).$
8. $j < k + 1 \Leftrightarrow j \le k.$

*Proof of part 1.*

1. Let $k$ be any number.
2. $k = 0 + k$ [sums], so $0 \le k$ [Definition 1.10, with $k$ for $i$].
3. $k = k + 0$ [Definition 1.9], so $k \le k$ [Definition 1.10, with $0$ for $i$].
4. $k + 1 = k + 1$ [equality], so $k \le k + 1$ [Definition 1.10, with $1$ for $i$].
5. $k + 1 = (k + 1) + 0$ [Definition 1.9], so $k + 1 \le k + 1$ [Definition 1.10, with $0$ for $i$], so $k < k + 1$ [Definition 1.10].
6. $0 \le k \curlywedge k \le k \curlywedge k \le k + 1 \curlywedge k < k + 1$ [conjunctions, from 2, 3, 4 and 5].
7. $\bigwedge k\ (0 \le k \curlywedge k \le k \curlywedge k \le k + 1 \curlywedge k < k + 1)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $j,$ $k$ and $l$ be any numbers, and suppose that $j \le k \curlywedge k \le l.$
2. $\bigvee i\ k = j + i$ [Definition 1.10, from the supposition 1]. Take such an $i.$
3. $\bigvee i'\ l = k + i'$ [Definition 1.10, from the supposition 1]. Take such an $i'.$
4. $l = (j + i) + i'$ [equality, from 2 and 3].
5. $l = j + (i + i')$ [sums, from 4].
6. $j \le l$ [Definition 1.10, with $i + i'$ for $i,$ from 5].
7. $j \le l$ [by $\bigvee$ elimination, which ends the choices in 2 and 3, from 6. The letters $i$ and $i'$ are not free in this statement].
8. $j \le k \curlywedge k \le l \Rightarrow j \le l$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge j \bigwedge k \bigwedge l\ (j \le k \curlywedge k \le l \Rightarrow j \le l)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $j$ and $k$ be any numbers.
2. *From left to right.*
   1. Suppose that $j + 1 \le k + 1.$
   2. $\bigvee i\ k + 1 = (j + 1) + i$ [Definition 1.10, from the supposition 2.1]. Take such an $i.$
   3. $k + 1 = (j + i) + 1$ [sums, from 2.2].
   4. $k = j + i$ [Lemma 1.1, part 2, with $k$ and $j + i$ for $j$ and $k,$ from 2.3].
   5. $j \le k$ [Definition 1.10, from 2.4].
   6. $j \le k$ [by $\bigvee$ elimination, which ends the choice in 2.2, from 2.5. The letter $i$ is not free in this statement].
   7. $j + 1 \le k + 1 \Rightarrow j \le k$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $j \le k.$
   2. $\bigvee i\ k = j + i$ [Definition 1.10, from the supposition 3.1]. Take such an $i.$
   3. $k + 1 = (j + i) + 1$ [equality, from 3.2].
   4. $k + 1 = (j + 1) + i$ [sums, from 3.3].
   5. $j + 1 \le k + 1$ [Definition 1.10, from 3.4].
   6. $j + 1 \le k + 1$ [by $\bigvee$ elimination, which ends the choice in 3.2, from 3.5. The letter $i$ is not free in this statement].
   7. $j \le k \Rightarrow j + 1 \le k + 1$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. $j + 1 \le k + 1 \Leftrightarrow j \le k$ [conjunctions, from 2.7 and 3.7].
5. $\bigwedge j \bigwedge k\ (j + 1 \le k + 1 \Leftrightarrow j \le k)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 4.*

1. Let $k$ be any number. We use Induction on $j,$ where $P(j)$ is $j \le k \curlyvee k < j.$
2. *Base.*
   1. $0 \le k$ [part 1], so $P(0)$ [by $\curlyvee$ introduction].
3. *Step.*
   1. Let $j$ be any number, and suppose that $P(j)$ (the induction hypothesis).
   2. Case: $j \le k.$
      1. $\bigvee i\ k = j + i$ [Definition 1.10, from the case 3.2]. Take such an $i.$
      2. $i = 0 \curlyvee \bigvee i'\ i = i' + 1$ [Lemma 1.1, part 1, with $i$ for $n$ and $i'$ for $k$].
      3. Case: $i = 0.$
         1. $k = j + 0$ [equality, from 3.2.1 and the case 3.2.3].
         2. $j + 0 = j$ [Definition 1.9].
         3. $j < j + 1$ [part 1, with $j$ for $k$].
         4. $k < j + 1$ [equality, from 3.2.3.1, 3.2.3.2 and 3.2.3.3].
         5. $P(j + 1)$ [by $\curlyvee$ introduction, from 3.2.3.4].
      4. Case: $\bigvee i'\ i = i' + 1.$ Take such an $i'.$
         1. $k = j + (i' + 1)$ [equality, from 3.2.1 and the case 3.2.4].
         2. $k = (j + 1) + i'$ [sums, from 3.2.4.1].
         3. $j + 1 \le k$ [Definition 1.10, with $i'$ for $i,$ from 3.2.4.2].
         4. $P(j + 1)$ [by $\curlyvee$ introduction, from 3.2.4.3].
         5. $P(j + 1)$ [by $\bigvee$ elimination, which ends the choice in 3.2.4, from 3.2.4.4. The letter $i'$ is not free in this statement].
      5. $P(j + 1)$ [by $\curlyvee$ elimination on 3.2.2. Both cases end with this statement: 3.2.3.5 and 3.2.4.5].
      6. $P(j + 1)$ [by $\bigvee$ elimination, which ends the choice in 3.2.1, from 3.2.5. The letter $i$ is not free in this statement].
   3. Case: $k < j.$
      1. $k + 1 \le j$ [Definition 1.10, from the case 3.3].
      2. $j \le j + 1$ [part 1, with $j$ for $k$].
      3. $k + 1 \le j + 1$ [part 2, with $k + 1,$ $j$ and $j + 1$ for $j,$ $k$ and $l,$ from 3.3.1 and 3.3.2].
      4. $k < j + 1$ [Definition 1.10, from 3.3.3].
      5. $P(j + 1)$ [by $\curlyvee$ introduction, from 3.3.4].
   4. $P(j + 1)$ [by $\curlyvee$ elimination on the supposition 3.1. Both cases end with this statement: 3.2.6 and 3.3.5].
   5. $P(j) \Rightarrow P(j + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   6. $\bigwedge j\ (P(j) \Rightarrow P(j + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge j\ P(j)$ [Induction on numbers (§1.1), from 2.1 and 3.6].
5. $\bigwedge k \bigwedge j\ (j \le k \curlyvee k < j)$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 5.*

1. Let $j$ and $k$ be any numbers, and suppose that $j \le k \curlywedge k < j.$
2. $\bigvee i\ k = j + i$ [Definition 1.10, from the supposition 1]. Take such an $i.$
3. $k + 1 \le j$ [Definition 1.10, from the supposition 1].
4. $\bigvee i'\ j = (k + 1) + i'$ [Definition 1.10, from 3]. Take such an $i'.$
5. $k = ((k + 1) + i') + i$ [equality, from 2 and 4].
6. $0 + k = ((i' + i) + 1) + k$ [sums, from 5].
7. $0 = (i' + i) + 1$ [Lemma 1.2, part 5, with $0,$ $(i' + i) + 1$ and $k$ for $j,$ $k$ and $l,$ from 6].
8. $(i' + i) + 1 \ne 0$ [Numbers (§1.1)].
9. $(i' + i) + 1 = 0$ [equality, from 7].
10. $\sharp$ [by $\Rightarrow$ elimination, from 8 and 9].
11. $\sharp$ [by $\bigvee$ elimination, which ends the choices in 2 and 4, from 10. The letters $i$ and $i'$ are not free in this statement].
12. $\sim\negthinspace (j \le k \curlywedge k < j)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
13. $\bigwedge j \bigwedge k\ \sim\negthinspace (j \le k \curlywedge k < j)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 6.*

1. Let $j$ and $k$ be any numbers, and suppose that $j \le k.$
2. $\bigvee i\ k = j + i$ [Definition 1.10, from the supposition 1]. Take such an $i.$
3. $i = 0 \curlyvee \bigvee i'\ i = i' + 1$ [Lemma 1.1, part 1, with $i$ for $n$ and $i'$ for $k$].
4. Case: $i = 0.$
   1. $k = j + 0$ [equality, from 2 and the case 4].
   2. $j + 0 = j$ [Definition 1.9].
   3. $j = k$ [equality, from 4.1 and 4.2].
   4. $j < k \curlyvee j = k$ [by $\curlyvee$ introduction, from 4.3].
5. Case: $\bigvee i'\ i = i' + 1.$ Take such an $i'.$
   1. $k = j + (i' + 1)$ [equality, from 2 and the case 5].
   2. $k = (j + 1) + i'$ [sums, from 5.1].
   3. $j + 1 \le k$ [Definition 1.10, with $i'$ for $i,$ from 5.2].
   4. $j < k$ [Definition 1.10, from 5.3].
   5. $j < k \curlyvee j = k$ [by $\curlyvee$ introduction, from 5.4].
   6. $j < k \curlyvee j = k$ [by $\bigvee$ elimination, which ends the choice in 5, from 5.5. The letter $i'$ is not free in this statement].
6. $j < k \curlyvee j = k$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.4 and 5.6].
7. $j < k \curlyvee j = k$ [by $\bigvee$ elimination, which ends the choice in 2, from 6. The letter $i$ is not free in this statement].
8. $j \le k \Rightarrow j < k \curlyvee j = k$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge j \bigwedge k\ (j \le k \Rightarrow j < k \curlyvee j = k)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 7.*

1. Let $k$ be any number.
2. $0 \le k \curlywedge k \le k$ [part 1].
3. We show that $\sim\negthinspace (k < 0).$
   1. Suppose that $k < 0.$
   2. $\sharp$ [part 5, with $0$ for $j,$ from 2 and the supposition 3.1].
   3. $\sim\negthinspace (k < 0)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. We show that $\sim\negthinspace (k < k).$
   1. Suppose that $k < k.$
   2. $\sharp$ [part 5, with $k$ for $j,$ from 2 and the supposition 4.1].
   3. $\sim\negthinspace (k < k)$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
5. $\sim\negthinspace (k < 0) \curlywedge \sim\negthinspace (k < k)$ [conjunctions, from 3.3 and 4.3].
6. $\bigwedge k\ (\sim\negthinspace (k < 0) \curlywedge \sim\negthinspace (k < k))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 8.*

1. Let $j$ and $k$ be any numbers.
2. $j + 1 \le k + 1 \Leftrightarrow j \le k$ [part 3].
3. $j < k + 1 \Leftrightarrow j \le k$ [Definition 1.10, from 2].
4. $\bigwedge j \bigwedge k\ (j < k + 1 \Leftrightarrow j \le k)$ [by $\bigwedge$ introduction, announced in 1]. ∎

### 1.3.3 Decidable properties

**Definition 1.11 (decidable).** Let $P(r)$ be a property, and let $F$ be a function whose value is a
number.

1. $F$ is a ***test*** for $P(r)$ if this statement has been proved: $\bigwedge r\ (F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)).$
2. A property is ***decidable*** if there is a test for it.

In this definition and in Lemmas 1.4 and 1.5, $r$ can stand for several objects (§1.1.4.4). For
example, a test for a property $P(j, k)$ is a function $F$ with two arguments, for which
$\bigwedge j \bigwedge k\ (F(j, k) = 1 \curlywedge P(j, k) \curlyvee F(j, k) = 0 \curlywedge \sim\negthinspace P(j, k))$
has been proved.

**Definition 1.12 (alternative values).** The value of $\mathrm{cond}$ is one of its last two
arguments, which have the same kind. It is defined by cases for its first argument, a number:

$$\mathrm{cond}(0, p, q) = q \qquad\qquad \mathrm{cond}(k + 1, p, q) = p$$

**Example.** $\mathrm{cond}(1, 5, 7)$ is $5,$ because $1$ is $0 + 1.$ $\mathrm{cond}(0, 5, 7)$ is
$7.$

**Lemma 1.4 (tests).**

*Letters:* $P(r),$ a property; $F,$ a test for it.

*Instance:* let $P(k)$ be $k = 0,$ and let $F$ be the function with $F(k) = \mathrm{cond}(k, 0, 1).$
$F$ is a test for $k = 0,$ because $F(0) = 1,$ $F(k + 1) = 0$ and $k + 1 \ne 0.$ So part 1 says that
$k = 0 \curlyvee k \ne 0.$

*Statement:*

1. $P(r) \curlyvee \sim\negthinspace P(r).$
2. $P(r) \Rightarrow F(r) = 1 \curlywedge \mathrm{cond}(F(r), p, q) = p.$
3. $\sim\negthinspace P(r) \Rightarrow F(r) = 0 \curlywedge \mathrm{cond}(F(r), p, q) = q.$

*Proof of part 1.*

1. Let $r$ be any object.
2. $F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)$ [Definition 1.11].
3. Case: $F(r) = 1 \curlywedge P(r).$
   1. $P(r) \curlyvee \sim\negthinspace P(r)$ [by $\curlyvee$ introduction, from the case 3].
4. Case: $F(r) = 0 \curlywedge \sim\negthinspace P(r).$
   1. $P(r) \curlyvee \sim\negthinspace P(r)$ [by $\curlyvee$ introduction, from the case 4].
5. $P(r) \curlyvee \sim\negthinspace P(r)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.1 and 4.1].
6. $\bigwedge r\ (P(r) \curlyvee \sim\negthinspace P(r))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $r,$ $p$ and $q$ be any objects, and suppose that $P(r).$
2. $F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)$ [Definition 1.11].
3. Case: $F(r) = 1 \curlywedge P(r).$
   1. $F(r) = 1$ [conjunctions, from the case 3].
4. Case: $F(r) = 0 \curlywedge \sim\negthinspace P(r).$
   1. $\sharp$ [by $\Rightarrow$ elimination, from the case 4 and the supposition 1].
   2. $F(r) = 1$ [by $\sharp$ elimination, from 4.1].
5. $F(r) = 1$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.1 and 4.2].
6. $\mathrm{cond}(1, p, q) = p$ [Definition 1.12, with $0$ for $k$].
7. $\mathrm{cond}(F(r), p, q) = p$ [equality, from 5 and 6].
8. $F(r) = 1 \curlywedge \mathrm{cond}(F(r), p, q) = p$ [conjunctions, from 5 and 7].
9. $P(r) \Rightarrow F(r) = 1 \curlywedge \mathrm{cond}(F(r), p, q) = p$ [by $\Rightarrow$ introduction, which ends the supposition 1].
10. $\bigwedge r \bigwedge p \bigwedge q\ (P(r) \Rightarrow F(r) = 1 \curlywedge \mathrm{cond}(F(r), p, q) = p)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $r,$ $p$ and $q$ be any objects, and suppose that $\sim\negthinspace P(r).$
2. $F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)$ [Definition 1.11].
3. Case: $F(r) = 1 \curlywedge P(r).$
   1. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 1 and the case 3].
   2. $F(r) = 0$ [by $\sharp$ elimination, from 3.1].
4. Case: $F(r) = 0 \curlywedge \sim\negthinspace P(r).$
   1. $F(r) = 0$ [conjunctions, from the case 4].
5. $F(r) = 0$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.2 and 4.1].
6. $\mathrm{cond}(0, p, q) = q$ [Definition 1.12].
7. $\mathrm{cond}(F(r), p, q) = q$ [equality, from 5 and 6].
8. $F(r) = 0 \curlywedge \mathrm{cond}(F(r), p, q) = q$ [conjunctions, from 5 and 7].
9. $\sim\negthinspace P(r) \Rightarrow F(r) = 0 \curlywedge \mathrm{cond}(F(r), p, q) = q$ [by $\Rightarrow$ introduction, which ends the supposition 1].
10. $\bigwedge r \bigwedge p \bigwedge q\ (\sim\negthinspace P(r) \Rightarrow F(r) = 0 \curlywedge \mathrm{cond}(F(r), p, q) = q)$ [by $\bigwedge$ introduction, announced in 1]. ∎

By part 1, a proof may be based on the alternatives $P(r)$ and $\sim\negthinspace P(r)$ if $P(r)$ is
decidable.

**How alternative values are written.** In a function definition, we write the term
$\mathrm{cond}(F(r), X, Y)$ as: $X$ if $P(r),$ and $Y$ otherwise. We do the same with any tuple in
place of $r.$ By parts 2 and 3, the value of this term is $X$ if $P(r),$ and $Y$ if
$\sim\negthinspace P(r).$ A step that uses part 2 or part 3 in this way cites the definition of the
function, and Lemma 1.4.

**Lemma 1.5 (combined properties).**

*Letters:* $P(r)$ and $Q(r),$ properties; $F$ and $G,$ tests for them.

*Instance:* let $P(k)$ and $F$ be as in the instance of Lemma 1.4. Then part 1 says that the
function $H_1$ with $H_1(k) = \mathrm{cond}(F(k), 0, 1)$ is a test for $k \ne 0.$

*Statement:* The functions in the table are tests for the properties in the first column.

| Property | Test |
|---|---|
| 1. $\sim\negthinspace P(r)$ | $H_1(r) = \mathrm{cond}(F(r), 0, 1)$ |
| 2. $P(r) \curlywedge Q(r)$ | $H_2(r) = \mathrm{cond}(F(r), G(r), 0)$ |
| 3. $P(r) \curlyvee Q(r)$ | $H_3(r) = \mathrm{cond}(F(r), 1, G(r))$ |

*Proof of part 1.* $R(r)$ is
$H_1(r) = 1 \curlywedge \sim\negthinspace P(r) \curlyvee H_1(r) = 0 \curlywedge \sim\negthinspace (\sim\negthinspace P(r)).$

1. Let $r$ be any object.
2. $P(r) \curlyvee \sim\negthinspace P(r)$ [Lemma 1.4, part 1].
3. Case: $P(r).$
   1. $H_1(r) = 0$ [definition of $H_1$ and Lemma 1.4, part 2, from the case 3].
   2. Suppose that $\sim\negthinspace P(r).$
   3. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 3.2 and the case 3].
   4. $\sim\negthinspace (\sim\negthinspace P(r))$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   5. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 3.1 and 3.4].
4. Case: $\sim\negthinspace P(r).$
   1. $H_1(r) = 1$ [definition of $H_1$ and Lemma 1.4, part 3, from the case 4].
   2. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 4.1 and the case 4].
5. $R(r)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.5 and 4.2].
6. $\bigwedge r\ R(r)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.* $R(r)$ is
$H_2(r) = 1 \curlywedge (P(r) \curlywedge Q(r)) \curlyvee H_2(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlywedge Q(r)).$

1. Let $r$ be any object.
2. $P(r) \curlyvee \sim\negthinspace P(r)$ [Lemma 1.4, part 1].
3. Case: $P(r).$
   1. $H_2(r) = G(r)$ [definition of $H_2$ and Lemma 1.4, part 2, from the case 3].
   2. $G(r) = 1 \curlywedge Q(r) \curlyvee G(r) = 0 \curlywedge \sim\negthinspace Q(r)$ [Definition 1.11].
   3. Case: $G(r) = 1 \curlywedge Q(r).$
      1. $H_2(r) = 1$ [equality, from 3.1 and the case 3.3].
      2. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 3.3.1, the case 3 and the case 3.3].
   4. Case: $G(r) = 0 \curlywedge \sim\negthinspace Q(r).$
      1. $H_2(r) = 0$ [equality, from 3.1 and the case 3.4].
      2. Suppose that $P(r) \curlywedge Q(r).$
      3. $\sharp$ [by $\Rightarrow$ elimination, from the case 3.4 and the supposition 3.4.2].
      4. $\sim\negthinspace (P(r) \curlywedge Q(r))$ [by $\Rightarrow$ introduction, which ends the supposition 3.4.2].
      5. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 3.4.1 and 3.4.4].
   5. $R(r)$ [by $\curlyvee$ elimination on 3.2. Both cases end with this statement: 3.3.2 and 3.4.5].
4. Case: $\sim\negthinspace P(r).$
   1. $H_2(r) = 0$ [definition of $H_2$ and Lemma 1.4, part 3, from the case 4].
   2. Suppose that $P(r) \curlywedge Q(r).$
   3. $\sharp$ [by $\Rightarrow$ elimination, from the case 4 and the supposition 4.2].
   4. $\sim\negthinspace (P(r) \curlywedge Q(r))$ [by $\Rightarrow$ introduction, which ends the supposition 4.2].
   5. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 4.1 and 4.4].
5. $R(r)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.5 and 4.5].
6. $\bigwedge r\ R(r)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.* $R(r)$ is
$H_3(r) = 1 \curlywedge (P(r) \curlyvee Q(r)) \curlyvee H_3(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlyvee Q(r)).$

1. Let $r$ be any object.
2. $P(r) \curlyvee \sim\negthinspace P(r)$ [Lemma 1.4, part 1].
3. Case: $P(r).$
   1. $H_3(r) = 1$ [definition of $H_3$ and Lemma 1.4, part 2, from the case 3].
   2. $P(r) \curlyvee Q(r)$ [by $\curlyvee$ introduction, from the case 3].
   3. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 3.1 and 3.2].
4. Case: $\sim\negthinspace P(r).$
   1. $H_3(r) = G(r)$ [definition of $H_3$ and Lemma 1.4, part 3, from the case 4].
   2. $G(r) = 1 \curlywedge Q(r) \curlyvee G(r) = 0 \curlywedge \sim\negthinspace Q(r)$ [Definition 1.11].
   3. Case: $G(r) = 1 \curlywedge Q(r).$
      1. $H_3(r) = 1$ [equality, from 4.1 and the case 4.3].
      2. $P(r) \curlyvee Q(r)$ [by $\curlyvee$ introduction, from the case 4.3].
      3. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 4.3.1 and 4.3.2].
   4. Case: $G(r) = 0 \curlywedge \sim\negthinspace Q(r).$
      1. $H_3(r) = 0$ [equality, from 4.1 and the case 4.4].
      2. Suppose that $P(r) \curlyvee Q(r).$
      3. Case: $P(r).$
         1. $\sharp$ [by $\Rightarrow$ elimination, from the case 4 and the case 4.4.3].
      4. Case: $Q(r).$
         1. $\sharp$ [by $\Rightarrow$ elimination, from the case 4.4 and the case 4.4.4].
      5. $\sharp$ [by $\curlyvee$ elimination on the supposition 4.4.2. Both cases end with this statement: 4.4.3.1 and 4.4.4.1].
      6. $\sim\negthinspace (P(r) \curlyvee Q(r))$ [by $\Rightarrow$ introduction, which ends the supposition 4.4.2].
      7. $R(r)$ [conjunctions and $\curlyvee$ introduction, from 4.4.1 and 4.4.6].
   5. $R(r)$ [by $\curlyvee$ elimination on 4.2. Both cases end with this statement: 4.3.3 and 4.4.7].
5. $R(r)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.3 and 4.5].
6. $\bigwedge r\ R(r)$ [by $\bigwedge$ introduction, announced in 1]. ∎

**The functions for comparing numbers.** The value of $\mathrm{le}(j, k)$ is $1$ if $j \le k,$ and
$0$ otherwise. Lemma 1.6 proves that the function has these values. It is defined by recursion on
its first argument:

$$\mathrm{le}(0, k) = 1 \qquad\qquad \mathrm{le}(j + 1, k) = \mathrm{cond}(k, \mathrm{le}(j, \mathrm{pred}(k)), 0)$$

The function $\mathrm{lt}$ is given by the explicit definition
$\mathrm{lt}(j, k) = \mathrm{le}(j + 1, k).$

**Example.** $\mathrm{le}(1, 2)$ is $\mathrm{cond}(2, \mathrm{le}(0, \mathrm{pred}(2)), 0).$ This is
$\mathrm{le}(0, 1),$ which is $1.$

**The functions for comparing signs.** The function $\mathrm{class}$ is defined by cases. The table
gives its values, and those of $\mathrm{index}$ (§1.1.3.3):

| $p$ | $\lambda$ | $\Pi$ | $\ulcorner$ | $\urcorner$ | $:$ | $.$ | $\vdash$ | $\equiv$ | $\mathsf{ctx}$ | $\mathsf v_k$ | $\mathsf U_k$ | $\mu$ | $\mid$ | $\mathsf{end}$ | $\mathsf c_k$ | $\mathsf r_k$ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| $\mathrm{class}(p)$ | $0$ | $1$ | $2$ | $3$ | $4$ | $5$ | $6$ | $7$ | $8$ | $9$ | $10$ | $11$ | $12$ | $13$ | $14$ | $15$ |
| $\mathrm{index}(p)$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $k$ | $k$ | $0$ | $0$ | $0$ | $k$ | $k$ |

**Lemma 1.6 (comparing numbers and signs).**

1. $\mathrm{le}$ is a test for $j \le k.$
2. $\mathrm{lt}$ is a test for $j < k.$
3. $j = k$ is decidable, for numbers $j$ and $k.$
4. $p = q \Leftrightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q),$ for signs $p$ and $q.$
5. $p = q$ is decidable, for signs $p$ and $q.$

*Proof of part 1.* $R(j, k)$ is
$\mathrm{le}(j, k) = 1 \curlywedge j \le k \curlyvee \mathrm{le}(j, k) = 0 \curlywedge \sim\negthinspace (j \le k).$
By Induction on $j,$ where $P(j)$ is $\bigwedge k\ R(j, k).$

1. *Base.*
   1. Let $k$ be any number.
   2. $\mathrm{le}(0, k) = 1$ [definition of $\mathrm{le}$].
   3. $0 \le k$ [Lemma 1.3, part 1].
   4. $R(0, k)$ [conjunctions and $\curlyvee$ introduction, from 1.2 and 1.3].
   5. $P(0)$ [by $\bigwedge$ introduction, announced in 1.1].
2. *Step.*
   1. Let $j$ and $k$ be any numbers, and suppose that $P(j)$ (the induction hypothesis).
   2. $k = 0 \curlyvee \bigvee k'\ k = k' + 1$ [Lemma 1.1, part 1, with $k$ for $n$ and $k'$ for $k$].
   3. Case: $k = 0.$
      1. $\mathrm{le}(j + 1, 0) = \mathrm{cond}(0, \mathrm{le}(j, \mathrm{pred}(0)), 0)$ [definition of $\mathrm{le}$].
      2. $\mathrm{le}(j + 1, 0) = 0$ [Definition 1.12 and equality, from 2.3.1].
      3. $\sim\negthinspace (j < 0)$ [Lemma 1.3, part 7, with $j$ for $k$], so $\sim\negthinspace (j + 1 \le 0)$ [Definition 1.10].
      4. $R(j + 1, 0)$ [conjunctions and $\curlyvee$ introduction, from 2.3.2 and 2.3.3].
      5. $R(j + 1, k)$ [equality, from 2.3.4 and the case 2.3].
   4. Case: $\bigvee k'\ k = k' + 1.$ Take such a $k'.$
      1. $\mathrm{le}(j + 1, k' + 1) = \mathrm{cond}(k' + 1, \mathrm{le}(j, \mathrm{pred}(k' + 1)), 0)$ [definition of $\mathrm{le}$].
      2. $\mathrm{le}(j + 1, k' + 1) = \mathrm{le}(j, \mathrm{pred}(k' + 1))$ [Definition 1.12 and equality, from 2.4.1].
      3. $\mathrm{pred}(k' + 1) = k'$ [definition of $\mathrm{pred}$ (§1.1.3.3)].
      4. $\mathrm{le}(j + 1, k' + 1) = \mathrm{le}(j, k')$ [equality, from 2.4.2 and 2.4.3].
      5. $j + 1 \le k' + 1 \Leftrightarrow j \le k'$ [Lemma 1.3, part 3, with $k'$ for $k$].
      6. $R(j, k')$ [the supposition 2.1, with $k'$ for $k$].
      7. $\mathrm{le}(j + 1, k' + 1) = 1 \curlywedge j \le k' \curlyvee \mathrm{le}(j + 1, k' + 1) = 0 \curlywedge \sim\negthinspace (j \le k')$ [equality, from 2.4.4 and 2.4.6].
      8. $R(j + 1, k' + 1)$ [equivalence, from 2.4.5 and 2.4.7].
      9. $R(j + 1, k)$ [equality, from 2.4.8 and the case 2.4].
      10. $R(j + 1, k)$ [by $\bigvee$ elimination, which ends the choice in 2.4, from 2.4.9. The letter $k'$ is not free in this statement].
   5. $R(j + 1, k)$ [by $\curlyvee$ elimination on 2.2. Both cases end with this statement: 2.3.5 and 2.4.10].
   6. $P(j + 1)$ [by $\bigwedge$ introduction, for $k,$ from 2.5. The letter $k$ is not free in the supposition 2.1].
   7. $P(j) \Rightarrow P(j + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   8. $\bigwedge j\ (P(j) \Rightarrow P(j + 1))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge j\ P(j)$ [Induction on numbers (§1.1), from 1.5 and 2.8]. ∎

*Proof of part 2.*

1. Let $j$ and $k$ be any numbers.
2. $\mathrm{le}(j + 1, k) = 1 \curlywedge j + 1 \le k \curlyvee \mathrm{le}(j + 1, k) = 0 \curlywedge \sim\negthinspace (j + 1 \le k)$ [part 1, with $j + 1$ for $j$].
3. $\mathrm{lt}(j, k) = 1 \curlywedge j < k \curlyvee \mathrm{lt}(j, k) = 0 \curlywedge \sim\negthinspace (j < k)$ [definition of $\mathrm{lt},$ Definition 1.10 and equality, from 2].
4. $\bigwedge j \bigwedge k\ (\mathrm{lt}(j, k) = 1 \curlywedge j < k \curlyvee \mathrm{lt}(j, k) = 0 \curlywedge \sim\negthinspace (j < k))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.* $H$ is the test for $j \le k \curlywedge \sim\negthinspace (j < k)$ that Lemma
1.5, parts 1 and 2, gives with the tests $\mathrm{le}$ and $\mathrm{lt}.$

1. Let $j$ and $k$ be any numbers.
2. *From left to right.*
   1. Suppose that $j = k.$
   2. $k \le k \curlywedge \sim\negthinspace (k < k)$ [Lemma 1.3, parts 1 and 7].
   3. $j \le k \curlywedge \sim\negthinspace (j < k)$ [equality, from 2.2 and the supposition 2.1].
   4. $j = k \Rightarrow j \le k \curlywedge \sim\negthinspace (j < k)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $j \le k \curlywedge \sim\negthinspace (j < k).$
   2. $j < k \curlyvee j = k$ [Lemma 1.3, part 6, from the supposition 3.1].
   3. $j = k$ [equivalence, from 3.2 and the supposition 3.1].
   4. $j \le k \curlywedge \sim\negthinspace (j < k) \Rightarrow j = k$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. $j \le k \curlywedge \sim\negthinspace (j < k) \Leftrightarrow j = k$ [conjunctions, from 2.4 and 3.4].
5. $H(j, k) = 1 \curlywedge (j \le k \curlywedge \sim\negthinspace (j < k)) \curlyvee H(j, k) = 0 \curlywedge \sim\negthinspace (j \le k \curlywedge \sim\negthinspace (j < k))$ [Lemma 1.5, parts 1 and 2, with parts 1 and 2 of this lemma].
6. $H(j, k) = 1 \curlywedge j = k \curlyvee H(j, k) = 0 \curlywedge j \ne k$ [equivalence, from 4 and 5].
7. $\bigwedge j \bigwedge k\ (H(j, k) = 1 \curlywedge j = k \curlyvee H(j, k) = 0 \curlywedge j \ne k)$ [by $\bigwedge$ introduction, announced in 1]. ∎

We call the test $H$ of part 3 $\mathrm{eq}.$

*Proof of part 4.* The function $\mathrm{sgn}$ finds a sign $p$ from the two numbers
$\mathrm{class}(p)$ and $\mathrm{index}(p).$ $\mathrm{sgn}(n, k)$ is $\lambda$ if $n$ is $0;$
otherwise $\Pi$ if $n$ is $1;$ otherwise $\ulcorner$ if $n$ is $2;$ and so on, in the order of the
table above. For example, the value is $\mathsf v_k$ if $n$ is $9,$ and $\mathsf U_k$ if $n$ is
$10.$ It is $\mathsf r_k$ if $n$ is none of the numbers from $0$ to $14.$ The conditions are
decidable [part 3].

1. We show that $\bigwedge p\ \mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p.$
   1. Let $p$ be any sign.
   2. $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ [Signs (§1.1)].
   3. Case: $\mathrm{Plain}(p).$
      1. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [definitions of $\mathrm{class},$ $\mathrm{index}$ and $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2. There are twelve cases, one for each of these signs. In each of them, $\mathrm{class}(p)$ is the number under $p$ in the table, and $\mathrm{sgn}$ gives the sign above this number].
   4. Case: $\bigvee k\ p = \mathsf v_k.$ Take such a $k.$
      1. $\mathrm{class}(p) = 9 \curlywedge \mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the case 1.4].
      2. $\mathrm{sgn}(9, k) = \mathsf v_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
      3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 1.4.1, 1.4.2 and the case 1.4].
      4. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination, which ends the choice in 1.4, from 1.4.3. The letter $k$ is not free in this statement].
   5. Case: $\bigvee k\ p = \mathsf U_k.$ Take such a $k.$
      1. $\mathrm{class}(p) = 10 \curlywedge \mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the case 1.5].
      2. $\mathrm{sgn}(10, k) = \mathsf U_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
      3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 1.5.1, 1.5.2 and the case 1.5].
      4. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination, which ends the choice in 1.5, from 1.5.3. The letter $k$ is not free in this statement].
   6. Case: $\bigvee k\ p = \mathsf c_k.$ Take such a $k.$
      1. $\mathrm{class}(p) = 14 \curlywedge \mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the case 1.6].
      2. $\mathrm{sgn}(14, k) = \mathsf c_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
      3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 1.6.1, 1.6.2 and the case 1.6].
      4. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination, which ends the choice in 1.6, from 1.6.3. The letter $k$ is not free in this statement].
   7. Case: $\bigvee k\ p = \mathsf r_k.$ Take such a $k.$
      1. $\mathrm{class}(p) = 15 \curlywedge \mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the case 1.7].
      2. $\mathrm{sgn}(15, k) = \mathsf r_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
      3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 1.7.1, 1.7.2 and the case 1.7].
      4. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination, which ends the choice in 1.7, from 1.7.3. The letter $k$ is not free in this statement].
   8. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\curlyvee$ elimination on 1.2. All cases end with this statement: 1.3.1, 1.4.4, 1.5.4, 1.6.4 and 1.7.4].
   9. $\bigwedge p\ \mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigwedge$ introduction, announced in 1.1].
2. Let $p$ and $q$ be any signs.
3. *From left to right.*
   1. Suppose that $p = q.$
   2. $\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ [equality, from the supposition 3.1].
   3. $p = q \Rightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. *From right to left.*
   1. Suppose that $\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q).$
   2. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = \mathrm{sgn}(\mathrm{class}(q), \mathrm{index}(q))$ [equality, from the supposition 4.1].
   3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p \curlywedge \mathrm{sgn}(\mathrm{class}(q), \mathrm{index}(q)) = q$ [from 1.9].
   4. $p = q$ [equality, from 4.2 and 4.3].
   5. $\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q) \Rightarrow p = q$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
5. $p = q \Leftrightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ [conjunctions, from 3.3 and 4.5].
6. $\bigwedge p \bigwedge q\ (p = q \Leftrightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q))$ [by $\bigwedge$ introduction, announced in 2]. ∎

*Proof of part 5.* $H$ is the test for
$\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ that Lemma
1.5, part 2, gives with the tests $\mathrm{eq}(\mathrm{class}(p), \mathrm{class}(q))$ and
$\mathrm{eq}(\mathrm{index}(p), \mathrm{index}(q)).$

1. Let $p$ and $q$ be any signs.
2. $H(p, q) = 1 \curlywedge (\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)) \curlyvee H(p, q) = 0 \curlywedge \sim\negthinspace (\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q))$ [Lemma 1.5, part 2, with part 3 of this lemma].
3. $H(p, q) = 1 \curlywedge p = q \curlyvee H(p, q) = 0 \curlywedge p \ne q$ [equivalence, from 2 and part 4].
4. $\bigwedge p \bigwedge q\ (H(p, q) = 1 \curlywedge p = q \curlyvee H(p, q) = 0 \curlywedge p \ne q)$ [by $\bigwedge$ introduction, announced in 1]. ∎

**Definition 1.13 (larger number).** The ***larger*** of two numbers is given by the function
$\mathrm{max}$: $\mathrm{max}(j, k)$ is $k$ if $j \le k,$ and $j$ otherwise.

**Example.** $\mathrm{max}(3, 5)$ is $5,$ because $3 \le 5.$ $\mathrm{max}(5, 3)$ is $5,$ because
$5 \le 3$ is false.

**Lemma 1.7 (larger number).** $j \le \mathrm{max}(j, k) \curlywedge k \le \mathrm{max}(j, k).$

*Proof.*

1. Let $j$ and $k$ be any numbers.
2. $j \le k \curlyvee \sim\negthinspace (j \le k)$ [Lemma 1.4, part 1, and Lemma 1.6, part 1].
3. Case: $j \le k.$
   1. $\mathrm{max}(j, k) = k$ [Definition 1.13 and Lemma 1.4, part 2, from the case 3].
   2. $k \le k$ [Lemma 1.3, part 1].
   3. $j \le \mathrm{max}(j, k) \curlywedge k \le \mathrm{max}(j, k)$ [equality and conjunctions, from 3.1, 3.2 and the case 3].
4. Case: $\sim\negthinspace (j \le k).$
   1. $\mathrm{max}(j, k) = j$ [Definition 1.13 and Lemma 1.4, part 3, from the case 4].
   2. $j \le k \curlyvee k < j$ [Lemma 1.3, part 4].
   3. $k < j$ [equivalence, from 4.2 and the case 4].
   4. $k + 1 \le j$ [Definition 1.10, from 4.3].
   5. $k \le k + 1$ [Lemma 1.3, part 1].
   6. $k \le j$ [Lemma 1.3, part 2, with $k,$ $k + 1$ and $j$ for $j,$ $k$ and $l,$ from 4.5 and 4.4].
   7. $j \le j$ [Lemma 1.3, part 1, with $j$ for $k$].
   8. $j \le \mathrm{max}(j, k) \curlywedge k \le \mathrm{max}(j, k)$ [equality and conjunctions, from 4.1, 4.6 and 4.7].
5. $j \le \mathrm{max}(j, k) \curlywedge k \le \mathrm{max}(j, k)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.3 and 4.8].
6. $\bigwedge j \bigwedge k\ (j \le \mathrm{max}(j, k) \curlywedge k \le \mathrm{max}(j, k))$ [by $\bigwedge$ introduction, announced in 1]. ∎

## 1.4 Lists

This section has three parts: *The forms of lists* (§1.4.1), *Concatenation* (§1.4.2), and
*Entries* (§1.4.3).

### 1.4.1 The forms of lists

**What is given.** The following is given about lists (§1.1.5.5): they are formed from $\varepsilon$
by adding entries in front, functions can be defined by recursion on a list, and there is Induction
on lists. Everything else about lists is proved from this, and from what is given about numbers.

**Definition 1.14 (length).** The ***length*** $|s|$ of a list is a number. It is defined by
recursion on $s$:

$$|\varepsilon| = 0 \qquad\qquad |p :: s| = |s| + 1$$

We say that $s$ is ***shorter*** than $t$ if $|s| < |t|.$

**Example.** $|1 :: (2 :: \varepsilon)|$ is $|2 :: \varepsilon| + 1,$ which is
$(|\varepsilon| + 1) + 1.$ This is $2.$

**Definition 1.15 (first entry and tail).** If $s$ is $p :: t,$ then $\mathrm{first}(s, q)$ is $p,$
and $\mathrm{tail}(s)$ is $t.$ If $s$ is empty, the values are $q$ and $\varepsilon.$ The two
functions are defined by cases:

$$\mathrm{first}(\varepsilon, q) = q \qquad\qquad \mathrm{first}(p :: s, q) = p$$

$$\mathrm{tail}(\varepsilon) = \varepsilon \qquad\qquad \mathrm{tail}(p :: s) = s$$

**Example.** $\mathrm{first}(1 :: (2 :: \varepsilon), 0)$ is $1,$ and
$\mathrm{tail}(1 :: (2 :: \varepsilon))$ is $2 :: \varepsilon.$

**Lemma 1.8 (the forms of lists).**

1. $s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t.$
2. $p :: s \ne \varepsilon.$
3. $p :: s = q :: t \Leftrightarrow p = q \curlywedge s = t.$

*Proof of part 1.* By Induction on lists, where $P(s)$ is
$s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t.$

1. *Base.*
   1. $\varepsilon = \varepsilon$ [equality], so $P(\varepsilon)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis, which is not needed).
   2. $p :: s = p :: s$ [equality], so $\bigvee p' \bigvee t\ p :: s = p' :: t$ [by $\bigvee$ introduction, twice, with $p$ for $p'$ and $s$ for $t$], so $P(p :: s)$ [by $\curlyvee$ introduction].
   3. $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   4. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 1.1 and 2.4]. ∎

*Proof of part 2.*

1. Let $p$ be any object and $s$ any list, and suppose that $p :: s = \varepsilon.$
2. $|p :: s| = |\varepsilon|$ [equality, from the supposition 1].
3. $|p :: s| = |s| + 1 \curlywedge |\varepsilon| = 0$ [Definition 1.14, twice].
4. $|s| + 1 = 0$ [equality, from 2 and 3].
5. $|s| + 1 \ne 0$ [Numbers (§1.1)].
6. $\sharp$ [by $\Rightarrow$ elimination, from 5 and 4].
7. $p :: s \ne \varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. $\bigwedge p \bigwedge s\ p :: s \ne \varepsilon$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $p$ and $q$ be any objects, and $s$ and $t$ any lists.
2. *From left to right.*
   1. Suppose that $p :: s = q :: t.$
   2. $\mathrm{first}(p :: s, p) = \mathrm{first}(q :: t, p) \curlywedge \mathrm{tail}(p :: s) = \mathrm{tail}(q :: t)$ [equality and conjunctions, from the supposition 2.1].
   3. $\mathrm{first}(p :: s, p) = p \curlywedge \mathrm{first}(q :: t, p) = q$ [Definition 1.15, twice].
   4. $\mathrm{tail}(p :: s) = s \curlywedge \mathrm{tail}(q :: t) = t$ [Definition 1.15, twice].
   5. $p = q \curlywedge s = t$ [equality and conjunctions, from 2.2, 2.3 and 2.4].
   6. $p :: s = q :: t \Rightarrow p = q \curlywedge s = t$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $p = q \curlywedge s = t.$
   2. $p :: s = q :: t$ [equality, from the supposition 3.1].
   3. $p = q \curlywedge s = t \Rightarrow p :: s = q :: t$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. $p :: s = q :: t \Leftrightarrow p = q \curlywedge s = t$ [conjunctions, from 2.6 and 3.3].
5. $\bigwedge p \bigwedge q \bigwedge s \bigwedge t\ (p :: s = q :: t \Leftrightarrow p = q \curlywedge s = t)$ [by $\bigwedge$ introduction, announced in 1]. ∎

This lemma is used very often. The terms for which its letters stand can always be seen from the
step itself, or from the step that the bracket cites. So brackets do not name them.

**When two lists are the same.** Equality is not defined for lists. As for all objects, it is
governed by the rules Reflexivity and Substitutivity (§1.1.5.2). In §1.1.1.1, we said that two lists
are the same if and only if they have the same entries in the same order. Parts 2 and 3 are the
exact form of this:

- A list with a first entry is never the empty list.
- Two lists that have a first entry are the same if and only if their first entries are the same and
  their tails are the same.

**Example.** By part 3, $1 :: (2 :: \varepsilon) = 1 :: (3 :: \varepsilon)$ if and only if $1 = 1$
and $2 :: \varepsilon = 3 :: \varepsilon.$ By part 3 again, the second of these equations holds if
and only if $2 = 3$ and $\varepsilon = \varepsilon.$ But $2 \ne 3$ (§1.3.1). So the two lists are
different.

**Example.** Repetitions matter. By part 3, $1 :: (1 :: \varepsilon) = 1 :: \varepsilon$ if and only
if $1 = 1$ and $1 :: \varepsilon = \varepsilon.$ But $1 :: \varepsilon \ne \varepsilon$ [part 2]. So
the two lists are different.

### 1.4.2 Concatenation

**Definition 1.16 (concatenation).** The ***concatenation*** $s\ t$ of two lists is defined by
recursion on $s$:

$$\varepsilon\ t = t \qquad\qquad (p :: s)\ t = p :: (s\ t)$$

**Example.** Let $s$ be $1 :: (2 :: \varepsilon),$ and $t$ be $3 :: \varepsilon.$ Then $s\ t$ is
$1 :: (2 :: (3 :: \varepsilon)).$

**Lemma 1.9 (concatenation).**

1. $s\ \varepsilon = s.$
2. $(s\ t)\ u = s\ (t\ u).$
3. $|s\ t| = |s| + |t|.$
4. $s\ t = \varepsilon \Rightarrow s = \varepsilon \curlywedge t = \varepsilon.$

*Proof of part 1.* By Induction on lists, where $P(s)$ is $s\ \varepsilon = s.$

1. *Base.*
   1. $\varepsilon\ \varepsilon = \varepsilon$ [Definition 1.16].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $s\ \varepsilon = s$ (the induction hypothesis).
   2. $(p :: s)\ \varepsilon = p :: (s\ \varepsilon)$ [Definition 1.16].
   3. $(p :: s)\ \varepsilon = p :: s$ [equality, from 2.2 and the supposition 2.1].
   4. $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   5. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 1.1 and 2.5]. ∎

*Proof of part 2.*

1. Let $t$ and $u$ be any lists. We use Induction on lists, where $P(s)$ is $(s\ t)\ u = s\ (t\ u).$
2. *Base.*
   1. $\varepsilon\ t = t$ [Definition 1.16].
   2. $\varepsilon\ (t\ u) = t\ u$ [Definition 1.16].
   3. $(\varepsilon\ t)\ u = \varepsilon\ (t\ u)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $(s\ t)\ u = s\ (t\ u)$ (the induction hypothesis).
   2. $(p :: s)\ t = p :: (s\ t)$ [Definition 1.16].
   3. $(p :: (s\ t))\ u = p :: ((s\ t)\ u)$ [Definition 1.16].
   4. $((p :: s)\ t)\ u = p :: (s\ (t\ u))$ [equality, from 3.2, 3.3 and the supposition 3.1].
   5. $(p :: s)\ (t\ u) = p :: (s\ (t\ u))$ [Definition 1.16].
   6. $((p :: s)\ t)\ u = (p :: s)\ (t\ u)$ [equality, from 3.4 and 3.5].
   7. $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   8. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 2.3 and 3.8].
5. $\bigwedge t \bigwedge u \bigwedge s\ (s\ t)\ u = s\ (t\ u)$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 3.*

1. Let $t$ be any list. We use Induction on lists, where $P(s)$ is $|s\ t| = |s| + |t|.$
2. *Base.*
   1. $\varepsilon\ t = t$ [Definition 1.16].
   2. $|\varepsilon| = 0$ [Definition 1.14].
   3. $0 + |t| = |t|$ [Lemma 1.2, part 1, with $|t|$ for $k$].
   4. $|\varepsilon\ t| = |\varepsilon| + |t|$ [equality, from 2.1, 2.2 and 2.3].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $|s\ t| = |s| + |t|$ (the induction hypothesis).
   2. $(p :: s)\ t = p :: (s\ t)$ [Definition 1.16].
   3. $|p :: (s\ t)| = |s\ t| + 1$ [Definition 1.14].
   4. $|(p :: s)\ t| = (|s| + |t|) + 1$ [equality, from 3.2, 3.3 and the supposition 3.1].
   5. $|(p :: s)\ t| = (|s| + 1) + |t|$ [sums, from 3.4].
   6. $|p :: s| = |s| + 1$ [Definition 1.14].
   7. $|(p :: s)\ t| = |p :: s| + |t|$ [equality, from 3.5 and 3.6].
   8. $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   9. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 2.4 and 3.9].
5. $\bigwedge t \bigwedge s\ |s\ t| = |s| + |t|$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 4.*

1. Let $s$ and $t$ be any lists, and suppose that $s\ t = \varepsilon.$
2. $s = \varepsilon \curlyvee \bigvee p \bigvee s'\ s = p :: s'$ [Lemma 1.8, part 1].
3. Case: $s = \varepsilon.$
   1. $\varepsilon\ t = t$ [Definition 1.16].
   2. $t = \varepsilon$ [equality, from 3.1, the case 3 and the supposition 1].
   3. $s = \varepsilon \curlywedge t = \varepsilon$ [conjunctions, from 3.2 and the case 3].
4. Case: $\bigvee p \bigvee s'\ s = p :: s'.$ Take such $p$ and $s'.$
   1. $(p :: s')\ t = p :: (s'\ t)$ [Definition 1.16].
   2. $p :: (s'\ t) = \varepsilon$ [equality, from 4.1, the case 4 and the supposition 1].
   3. $p :: (s'\ t) \ne \varepsilon$ [Lemma 1.8, part 2].
   4. $\sharp$ [by $\Rightarrow$ elimination, from 4.3 and 4.2].
   5. $s = \varepsilon \curlywedge t = \varepsilon$ [by $\sharp$ elimination, from 4.4].
   6. $s = \varepsilon \curlywedge t = \varepsilon$ [by $\bigvee$ elimination, which ends the choice in 4, from 4.5. The letters $p$ and $s'$ are not free in this statement].
5. $s = \varepsilon \curlywedge t = \varepsilon$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.3 and 4.6].
6. $s\ t = \varepsilon \Rightarrow s = \varepsilon \curlywedge t = \varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge s \bigwedge t\ (s\ t = \varepsilon \Rightarrow s = \varepsilon \curlywedge t = \varepsilon)$ [by $\bigwedge$ introduction, announced in 1]. ∎

**Without parentheses.** From here on, $s\ t\ u$ stands for $s\ (t\ u),$ and $s\ t\ u\ w$ for
$s\ (t\ (u\ w)),$ and so on. By part 2, the grouping can be changed. Such a change is a routine step
(§1.2.3). Its name in brackets is [grouping].

**Objects as lists.** Where a list is expected, $p$ stands for the list $p :: \varepsilon$ from here
on. So $p\ s$ is $p :: s$ [Definition 1.16]. $s\ p$ is the list $s$ with $p$ ***added at the end***.
For example, $1\ 2\ 3$ is $1 :: (2 :: (3 :: \varepsilon)).$

**Definition 1.17 (occurring in a list).** $q$ ***occurs in*** $s,$ written
$\mathrm{Occurs}(q, s),$ if $\bigvee t \bigvee u\ s = t\ q\ u.$ This is the exact form of what §1.1.1.1
says in words: $q$ is an entry of $s.$

**Example.** $2$ is an entry of $1\ 2\ 3,$ because this list is $t\ 2\ u,$ where $t$ is the list $1$
and $u$ is the list $3.$

**Commas.** By §1.1.1.1, the list $1\ 2\ 3$ can also be written $1, 2, 3.$ We can also write commas
between lists that are concatenated, as in $s, p, t.$ We always write commas if the entries are
themselves lists.

**Strings of signs.** Strings of signs are written without commas (§1.1.1.1). For example,
$\mathsf v_0\ \mathsf v_1$ is a string of signs. But $\mathsf v_0, \mathsf v_1\ \mathsf v_2$ is a list
of strings of signs. Its two entries are the strings $\mathsf v_0$ and $\mathsf v_1\ \mathsf v_2.$

**Lemma 1.10 (last entry).**

1. $s \ne \varepsilon \Rightarrow \bigvee t \bigvee p\ s = t\ p.$
2. $t\ p = t'\ p' \Rightarrow t = t' \curlywedge p = p'.$

So if $s$ is not $\varepsilon,$ there is only one such $t,$ and only one such $p.$ We call $p$ the
***last entry*** of $s.$

*Proof of part 1.* By Induction on lists, where $P(s)$ is
$s \ne \varepsilon \Rightarrow \bigvee t \bigvee p\ s = t\ p.$

1. *Base.*
   1. Suppose that $\varepsilon \ne \varepsilon.$
   2. $\varepsilon = \varepsilon$ [equality].
   3. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 1.1 and 1.2].
   4. $\bigvee t \bigvee p\ \varepsilon = t\ p$ [by $\sharp$ elimination, from 1.3].
   5. $P(\varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 1.1].
2. *Step.*
   1. Let $q$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis).
   2. $s = \varepsilon \curlyvee \bigvee q' \bigvee u\ s = q'\ u$ [Lemma 1.8, part 1].
   3. Case: $s = \varepsilon.$
      1. $q\ s = q\ \varepsilon$ [equality, from the case 2.3].
      2. $q\ \varepsilon = q \curlywedge \varepsilon\ q = q$ [part 1 of Lemma 1.9, and Definition 1.16].
      3. $q\ s = \varepsilon\ q$ [equality, from 2.3.1 and 2.3.2].
      4. $\bigvee t \bigvee p\ q\ s = t\ p$ [by $\bigvee$ introduction, twice, with $\varepsilon$ for $t$ and $q$ for $p,$ from 2.3.3].
      5. $P(q\ s)$ [by $\Rightarrow$ introduction, from 2.3.4].
   4. Case: $\bigvee q' \bigvee u\ s = q'\ u.$ Take such $q'$ and $u.$
      1. $q'\ u \ne \varepsilon$ [Lemma 1.8, part 2].
      2. $s \ne \varepsilon$ [equality, from 2.4.1 and the case 2.4].
      3. $\bigvee t \bigvee p\ s = t\ p$ [by $\Rightarrow$ elimination, from the supposition 2.1 and 2.4.2]. Take such $t$ and $p.$
      4. $q\ s = (q\ t)\ p$ [equality and grouping, from 2.4.3].
      5. $\bigvee t \bigvee p\ q\ s = t\ p$ [by $\bigvee$ introduction, twice, with $q\ t$ for $t,$ from 2.4.4].
      6. $P(q\ s)$ [by $\Rightarrow$ introduction, from 2.4.5].
      7. $P(q\ s)$ [by $\bigvee$ elimination, which ends the choices in 2.4 and 2.4.3, from 2.4.6. The letters $q',$ $u,$ $t$ and $p$ are not free in this statement].
   5. $P(q\ s)$ [by $\curlyvee$ elimination on 2.2. Both cases end with this statement: 2.3.5 and 2.4.7].
   6. $P(s) \Rightarrow P(q\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   7. $\bigwedge q \bigwedge s\ (P(s) \Rightarrow P(q\ s))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 1.5 and 2.7]. ∎

*Proof of part 2.* By Induction on lists, where $P(t)$ is
$\bigwedge t' \bigwedge p \bigwedge p'\ (t\ p = t'\ p' \Rightarrow t = t' \curlywedge p = p').$

1. *Base.*
   1. Let $t'$ be any list, and $p$ and $p'$ any objects, and suppose that $\varepsilon\ p = t'\ p'.$
   2. $t' = \varepsilon \curlyvee \bigvee q \bigvee u\ t' = q\ u$ [Lemma 1.8, part 1].
   3. Case: $t' = \varepsilon.$
      1. $\varepsilon\ p = p :: \varepsilon \curlywedge \varepsilon\ p' = p' :: \varepsilon$ [Definition 1.16].
      2. $p :: \varepsilon = p' :: \varepsilon$ [equality, from 1.3.1, the case 1.3 and the supposition 1.1].
      3. $p = p'$ [Lemma 1.8, part 3, from 1.3.2].
      4. $\varepsilon = t' \curlywedge p = p'$ [equality and conjunctions, from the case 1.3 and 1.3.3].
   4. Case: $\bigvee q \bigvee u\ t' = q\ u.$ Take such $q$ and $u.$
      1. $\varepsilon\ p = p :: \varepsilon \curlywedge (q\ u)\ p' = q :: (u\ p')$ [Definition 1.16].
      2. $p :: \varepsilon = q :: (u\ p')$ [equality, from 1.4.1, the case 1.4 and the supposition 1.1].
      3. $u\ p' = \varepsilon$ [Lemma 1.8, part 3, and equality, from 1.4.2].
      4. $p' :: \varepsilon = \varepsilon$ [Lemma 1.9, part 4, with $u$ and $p'$ for $s$ and $t,$ from 1.4.3].
      5. $p' :: \varepsilon \ne \varepsilon$ [Lemma 1.8, part 2].
      6. $\sharp$ [by $\Rightarrow$ elimination, from 1.4.5 and 1.4.4].
      7. $\varepsilon = t' \curlywedge p = p'$ [by $\sharp$ elimination, from 1.4.6].
      8. $\varepsilon = t' \curlywedge p = p'$ [by $\bigvee$ elimination, which ends the choice in 1.4, from 1.4.7. The letters $q$ and $u$ are not free in this statement].
   5. $\varepsilon = t' \curlywedge p = p'$ [by $\curlyvee$ elimination on 1.2. Both cases end with this statement: 1.3.4 and 1.4.8].
   6. $\varepsilon\ p = t'\ p' \Rightarrow \varepsilon = t' \curlywedge p = p'$ [by $\Rightarrow$ introduction, which ends the supposition 1.1].
   7. $P(\varepsilon)$ [by $\bigwedge$ introduction, announced in 1.1].
2. *Step.*
   1. Let $q$ be any object and $t$ any list, and suppose that $P(t)$ (the induction hypothesis).
   2. Let $t'$ be any list, and $p$ and $p'$ any objects, and suppose that $(q\ t)\ p = t'\ p'.$
   3. $t' = \varepsilon \curlyvee \bigvee q' \bigvee u\ t' = q'\ u$ [Lemma 1.8, part 1].
   4. Case: $t' = \varepsilon.$
      1. $\varepsilon\ p' = p' :: \varepsilon$ [Definition 1.16].
      2. $q :: (t\ p) = p' :: \varepsilon$ [equality and grouping, from 2.4.1, the case 2.4 and the supposition 2.2].
      3. $t\ p = \varepsilon$ [Lemma 1.8, part 3, from 2.4.2].
      4. $p :: \varepsilon = \varepsilon$ [Lemma 1.9, part 4, with $t$ and $p$ for $s$ and $t,$ from 2.4.3].
      5. $p :: \varepsilon \ne \varepsilon$ [Lemma 1.8, part 2].
      6. $\sharp$ [by $\Rightarrow$ elimination, from 2.4.5 and 2.4.4].
      7. $q\ t = t' \curlywedge p = p'$ [by $\sharp$ elimination, from 2.4.6].
   5. Case: $\bigvee q' \bigvee u\ t' = q'\ u.$ Take such $q'$ and $u.$
      1. $q :: (t\ p) = q' :: (u\ p')$ [equality and grouping, from the case 2.5 and the supposition 2.2].
      2. $q = q' \curlywedge t\ p = u\ p'$ [Lemma 1.8, part 3, from 2.5.1].
      3. $t = u \curlywedge p = p'$ [the supposition 2.1, with $u$ for $t',$ from 2.5.2].
      4. $q\ t = t' \curlywedge p = p'$ [equality and conjunctions, from 2.5.2, 2.5.3 and the case 2.5].
      5. $q\ t = t' \curlywedge p = p'$ [by $\bigvee$ elimination, which ends the choice in 2.5, from 2.5.4. The letters $q'$ and $u$ are not free in this statement].
   6. $q\ t = t' \curlywedge p = p'$ [by $\curlyvee$ elimination on 2.3. Both cases end with this statement: 2.4.7 and 2.5.5].
   7. $(q\ t)\ p = t'\ p' \Rightarrow q\ t = t' \curlywedge p = p'$ [by $\Rightarrow$ introduction, which ends the supposition 2.2].
   8. $P(q\ t)$ [by $\bigwedge$ introduction, announced in 2.2].
   9. $P(t) \Rightarrow P(q\ t)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   10. $\bigwedge q \bigwedge t\ (P(t) \Rightarrow P(q\ t))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge t\ P(t)$ [Induction on lists (§1.1), from 1.7 and 2.10]. ∎

**Lemma 1.11 (induction from the end).**

*Letters:* $P(s),$ a property of lists.

*Instance:* let $P(s)$ be $0 \le |s|.$ Then the statement is:

$$0 \le |\varepsilon| \curlywedge \bigwedge s \bigwedge p\ (0 \le |s| \Rightarrow 0 \le |s\ p|) \Rightarrow \bigwedge s\ 0 \le |s|$$

*Statement:*

$$P(\varepsilon) \curlywedge \bigwedge s \bigwedge p\ (P(s) \Rightarrow P(s\ p)) \Rightarrow \bigwedge s\ P(s)$$

*Proof.* $Q(t)$ is $\bigwedge u\ (P(u) \Rightarrow P(u\ t)).$

1. Suppose that $P(\varepsilon) \curlywedge \bigwedge s \bigwedge p\ (P(s) \Rightarrow P(s\ p)).$ We use Induction on lists for the property $Q(t).$
2. *Base.*
   1. Let $u$ be any list, and suppose that $P(u).$
   2. $u\ \varepsilon = u$ [Lemma 1.9, part 1, with $u$ for $s$].
   3. $P(u\ \varepsilon)$ [equality, from 2.2 and the supposition 2.1].
   4. $P(u) \Rightarrow P(u\ \varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   5. $Q(\varepsilon)$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Step.*
   1. Let $p$ be any object and $t$ any list, and suppose that $Q(t)$ (the induction hypothesis).
   2. Let $u$ be any list, and suppose that $P(u).$
   3. $P(u\ p)$ [the supposition 1, with $u$ for $s,$ from the supposition 3.2].
   4. $P((u\ p)\ t)$ [the supposition 3.1, with $u\ p$ for $u,$ from 3.3].
   5. $P(u\ (p\ t))$ [grouping, from 3.4].
   6. $P(u) \Rightarrow P(u\ (p\ t))$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   7. $Q(p\ t)$ [by $\bigwedge$ introduction, announced in 3.2].
   8. $Q(t) \Rightarrow Q(p\ t)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   9. $\bigwedge p \bigwedge t\ (Q(t) \Rightarrow Q(p\ t))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge t\ Q(t)$ [Induction on lists (§1.1), from 2.5 and 3.9].
5. Let $s$ be any list.
6. $P(\varepsilon\ s)$ [from 4, with $s$ for $t$ and $\varepsilon$ for $u,$ and from the supposition 1].
7. $\varepsilon\ s = s$ [Definition 1.16].
8. $P(s)$ [equality, from 6 and 7].
9. $\bigwedge s\ P(s)$ [by $\bigwedge$ introduction, announced in 5].
10. $P(\varepsilon) \curlywedge \bigwedge s \bigwedge p\ (P(s) \Rightarrow P(s\ p)) \Rightarrow \bigwedge s\ P(s)$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

### 1.4.3 Entries

**The functions for comparing lists.** Let $F$ be a test for $p = q,$ for objects $p$ and $q$ of the
kind $K.$ The function $\mathrm{empty}$ is defined by cases, and the function $\mathrm{same}$ by
recursion on its first argument. Their arguments are lists of $K$:

$$\mathrm{empty}(\varepsilon) = 1 \qquad\qquad \mathrm{empty}(p :: s) = 0$$

$$\mathrm{same}(\varepsilon, t) = \mathrm{empty}(t)$$

$$\mathrm{same}(p :: s, t) = \mathrm{cond}(\mathrm{empty}(t), 0, \mathrm{cond}(F(p, \mathrm{first}(t, p)), \mathrm{same}(s, \mathrm{tail}(t)), 0))$$

**Example.** $\mathrm{same}(1\ 2, 1\ 3)$ is $\mathrm{same}(2, 3),$ because the first entries are the
same. This is $0,$ because $2$ is not $3.$

**Lemma 1.12 (comparing lists).**

*Letters:* $F,$ a test for $p = q,$ for objects of the kind $K.$

*Statement:* $\mathrm{same}$ is a test for $s = t,$ for lists $s$ and $t$ of $K.$

*Proof.* $R(s, t)$ is
$\mathrm{same}(s, t) = 1 \curlywedge s = t \curlyvee \mathrm{same}(s, t) = 0 \curlywedge s \ne t.$
By Induction on lists, where $P(s)$ is $\bigwedge t\ R(s, t).$

1. *Base.*
   1. Let $t$ be any list.
   2. $t = \varepsilon \curlyvee \bigvee q \bigvee t'\ t = q\ t'$ [Lemma 1.8, part 1].
   3. Case: $t = \varepsilon.$
      1. $\mathrm{same}(\varepsilon, \varepsilon) = \mathrm{empty}(\varepsilon) \curlywedge \mathrm{empty}(\varepsilon) = 1$ [definitions of $\mathrm{same}$ and $\mathrm{empty}$].
      2. $\mathrm{same}(\varepsilon, t) = 1 \curlywedge \varepsilon = t$ [equality, from 1.3.1 and the case 1.3].
      3. $R(\varepsilon, t)$ [by $\curlyvee$ introduction, from 1.3.2].
   4. Case: $\bigvee q \bigvee t'\ t = q\ t'.$ Take such $q$ and $t'.$
      1. $\mathrm{same}(\varepsilon, q\ t') = \mathrm{empty}(q\ t') \curlywedge \mathrm{empty}(q\ t') = 0$ [definitions of $\mathrm{same}$ and $\mathrm{empty}$].
      2. $q\ t' \ne \varepsilon$ [Lemma 1.8, part 2].
      3. $\mathrm{same}(\varepsilon, t) = 0 \curlywedge \varepsilon \ne t$ [equality, from 1.4.1, 1.4.2 and the case 1.4].
      4. $R(\varepsilon, t)$ [by $\curlyvee$ introduction, from 1.4.3].
      5. $R(\varepsilon, t)$ [by $\bigvee$ elimination, which ends the choice in 1.4, from 1.4.4. The letters $q$ and $t'$ are not free in this statement].
   5. $R(\varepsilon, t)$ [by $\curlyvee$ elimination on 1.2. Both cases end with this statement: 1.3.3 and 1.4.5].
   6. $P(\varepsilon)$ [by $\bigwedge$ introduction, announced in 1.1].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis).
   2. Let $t$ be any list.
   3. $t = \varepsilon \curlyvee \bigvee q \bigvee t'\ t = q\ t'$ [Lemma 1.8, part 1].
   4. Case: $t = \varepsilon.$
      1. $\mathrm{empty}(\varepsilon) = 1$ [definition of $\mathrm{empty}$].
      2. $\mathrm{same}(p\ s, \varepsilon) = 0$ [definition of $\mathrm{same},$ Definition 1.12 and equality, from 2.4.1].
      3. $p\ s \ne \varepsilon$ [Lemma 1.8, part 2].
      4. $R(p\ s, \varepsilon)$ [conjunctions and $\curlyvee$ introduction, from 2.4.2 and 2.4.3].
      5. $R(p\ s, t)$ [equality, from 2.4.4 and the case 2.4].
   5. Case: $\bigvee q \bigvee t'\ t = q\ t'.$ Take such $q$ and $t'.$
      1. $\mathrm{empty}(q\ t') = 0 \curlywedge \mathrm{first}(q\ t', p) = q \curlywedge \mathrm{tail}(q\ t') = t'$ [definition of $\mathrm{empty},$ and Definition 1.15].
      2. $\mathrm{same}(p\ s, q\ t') = \mathrm{cond}(F(p, q), \mathrm{same}(s, t'), 0)$ [definition of $\mathrm{same},$ Definition 1.12 and equality, from 2.5.1].
      3. $F(p, q) = 1 \curlywedge p = q \curlyvee F(p, q) = 0 \curlywedge p \ne q$ [Definition 1.11].
      4. Case: $F(p, q) = 1 \curlywedge p = q.$
         1. $\mathrm{same}(p\ s, q\ t') = \mathrm{same}(s, t')$ [Definition 1.12 and equality, from 2.5.2 and the case 2.5.4].
         2. $R(s, t')$ [the supposition 2.1, with $t'$ for $t$].
         3. Case: $\mathrm{same}(s, t') = 1 \curlywedge s = t'.$
            1. $\mathrm{same}(p\ s, q\ t') = 1 \curlywedge p\ s = q\ t'$ [equality, from 2.5.4.1, the case 2.5.4 and the case 2.5.4.3].
            2. $R(p\ s, q\ t')$ [by $\curlyvee$ introduction, from 2.5.4.3.1].
         4. Case: $\mathrm{same}(s, t') = 0 \curlywedge s \ne t'.$
            1. $\mathrm{same}(p\ s, q\ t') = 0$ [equality, from 2.5.4.1 and the case 2.5.4.4].
            2. Suppose that $p\ s = q\ t'.$
            3. $s = t'$ [Lemma 1.8, part 3, from the supposition 2.5.4.4.2].
            4. $\sharp$ [by $\Rightarrow$ elimination, from the case 2.5.4.4 and 2.5.4.4.3].
            5. $p\ s \ne q\ t'$ [by $\Rightarrow$ introduction, which ends the supposition 2.5.4.4.2].
            6. $R(p\ s, q\ t')$ [conjunctions and $\curlyvee$ introduction, from 2.5.4.4.1 and 2.5.4.4.5].
         5. $R(p\ s, q\ t')$ [by $\curlyvee$ elimination on 2.5.4.2. Both cases end with this statement: 2.5.4.3.2 and 2.5.4.4.6].
      5. Case: $F(p, q) = 0 \curlywedge p \ne q.$
         1. $\mathrm{same}(p\ s, q\ t') = 0$ [Definition 1.12 and equality, from 2.5.2 and the case 2.5.5].
         2. Suppose that $p\ s = q\ t'.$
         3. $p = q$ [Lemma 1.8, part 3, from the supposition 2.5.5.2].
         4. $\sharp$ [by $\Rightarrow$ elimination, from the case 2.5.5 and 2.5.5.3].
         5. $p\ s \ne q\ t'$ [by $\Rightarrow$ introduction, which ends the supposition 2.5.5.2].
         6. $R(p\ s, q\ t')$ [conjunctions and $\curlyvee$ introduction, from 2.5.5.1 and 2.5.5.5].
      6. $R(p\ s, q\ t')$ [by $\curlyvee$ elimination on 2.5.3. Both cases end with this statement: 2.5.4.5 and 2.5.5.6].
      7. $R(p\ s, t)$ [equality, from 2.5.6 and the case 2.5].
      8. $R(p\ s, t)$ [by $\bigvee$ elimination, which ends the choice in 2.5, from 2.5.7. The letters $q$ and $t'$ are not free in this statement].
   6. $R(p\ s, t)$ [by $\curlyvee$ elimination on 2.3. Both cases end with this statement: 2.4.5 and 2.5.8].
   7. $P(p\ s)$ [by $\bigwedge$ introduction, announced in 2.2].
   8. $P(s) \Rightarrow P(p\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   9. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p\ s))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 1.6 and 2.9]. ∎

So it is decidable whether two objects of the same kind are the same. For numbers and signs, this is
Lemma 1.6. From a test for a kind $K,$ Lemma 1.12 gives a test for the kind list of $K.$

**The function for finding entries.** Let $F$ be a test for $p = q,$ for objects $p$ and $q$ of the
kind $K.$ The function $\mathrm{occ}$ is defined by recursion on its second argument. Its first
argument is an object of the kind $K,$ and its second a list of $K$:

$$\mathrm{occ}(q, \varepsilon) = 0 \qquad\qquad \mathrm{occ}(q, p :: s) = \mathrm{cond}(F(p, q), 1, \mathrm{occ}(q, s))$$

**Example.** $\mathrm{occ}(2, 1\ 2)$ is $\mathrm{occ}(2, 2),$ because $1$ is not $2.$ This is $1,$
because $2$ is $2.$

**Lemma 1.13 (entries).**

*Letters:* $F,$ a test for $p = q,$ for objects of the kind $K.$ It is used only in part 5.

*Statement:*

1. $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon).$
2. $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s).$
3. $\mathrm{Occurs}(q, s\ t) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, t).$
4. $\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee p = q.$
5. $\mathrm{occ}$ is a test for $\mathrm{Occurs}(q, s).$

*Proof of part 1.*

1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, \varepsilon).$
2. $\bigvee t \bigvee u\ \varepsilon = t\ q\ u$ [Definition 1.17, from the supposition 1]. Take such $t$ and $u.$
3. $q\ u = \varepsilon$ [equality and Lemma 1.9, part 4, with $t$ and $q\ u$ for $s$ and $t,$ from 2].
4. $q\ u \ne \varepsilon$ [Lemma 1.8, part 2].
5. $\sharp$ [by $\Rightarrow$ elimination, from 4 and 3].
6. $\sharp$ [by $\bigvee$ elimination, which ends the choice in 2, from 5. The letters $t$ and $u$ are not free in this statement].
7. $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. $\bigwedge q\ \sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $p$ and $q$ be any objects, and $s$ any list.
2. *From left to right.*
   1. Suppose that $\mathrm{Occurs}(q, p\ s).$
   2. $\bigvee t \bigvee u\ p\ s = t\ q\ u$ [Definition 1.17, from the supposition 2.1]. Take such $t$ and $u.$
   3. $t = \varepsilon \curlyvee \bigvee p' \bigvee t'\ t = p'\ t'$ [Lemma 1.8, part 1].
   4. Case: $t = \varepsilon.$
      1. $\varepsilon\ q\ u = q\ u$ [Definition 1.16].
      2. $p\ s = q\ u$ [equality, from 2.2, 2.4.1 and the case 2.4].
      3. $p = q$ [Lemma 1.8, part 3, from 2.4.2].
      4. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ introduction, from 2.4.3].
   5. Case: $\bigvee p' \bigvee t'\ t = p'\ t'.$ Take such $p'$ and $t'.$
      1. $p\ s = p'\ t'\ q\ u$ [equality and grouping, from 2.2 and the case 2.5].
      2. $s = t'\ q\ u$ [Lemma 1.8, part 3, from 2.5.1].
      3. $\mathrm{Occurs}(q, s)$ [Definition 1.17, with $t'$ for $t,$ from 2.5.2].
      4. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ introduction, from 2.5.3].
      5. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\bigvee$ elimination, which ends the choice in 2.5, from 2.5.4. The letters $p'$ and $t'$ are not free in this statement].
   6. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ elimination on 2.3. Both cases end with this statement: 2.4.4 and 2.5.5].
   7. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\bigvee$ elimination, which ends the choice in 2.2, from 2.6. The letters $t$ and $u$ are not free in this statement].
   8. $\mathrm{Occurs}(q, p\ s) \Rightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $p = q \curlyvee \mathrm{Occurs}(q, s).$
   2. Case: $p = q.$
      1. $\varepsilon\ q\ s = q\ s$ [Definition 1.16].
      2. $p\ s = \varepsilon\ q\ s$ [equality, from 3.2.1 and the case 3.2].
      3. $\mathrm{Occurs}(q, p\ s)$ [Definition 1.17, with $\varepsilon$ for $t$ and $s$ for $u,$ from 3.2.2].
   3. Case: $\mathrm{Occurs}(q, s).$
      1. $\bigvee t \bigvee u\ s = t\ q\ u$ [Definition 1.17, from the case 3.3]. Take such $t$ and $u.$
      2. $p\ s = (p\ t)\ q\ u$ [equality and grouping, from 3.3.1].
      3. $\mathrm{Occurs}(q, p\ s)$ [Definition 1.17, with $p\ t$ for $t,$ from 3.3.2].
      4. $\mathrm{Occurs}(q, p\ s)$ [by $\bigvee$ elimination, which ends the choice in 3.3.1, from 3.3.3. The letters $t$ and $u$ are not free in this statement].
   4. $\mathrm{Occurs}(q, p\ s)$ [by $\curlyvee$ elimination on the supposition 3.1. Both cases end with this statement: 3.2.3 and 3.3.4].
   5. $p = q \curlyvee \mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, p\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [conjunctions, from 2.8 and 3.5].
5. $\bigwedge p \bigwedge q \bigwedge s\ (\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $q$ be any object and $t$ any list. We use Induction on lists, where $P(s)$ is $\mathrm{Occurs}(q, s\ t) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, t).$
2. *Base.*
   1. $\varepsilon\ t = t$ [Definition 1.16].
   2. $\mathrm{Occurs}(q, \varepsilon\ t) \Leftrightarrow \mathrm{Occurs}(q, t)$ [equality, from 2.1].
   3. $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [part 1].
   4. $P(\varepsilon)$ [equivalence, from 2.2 and 2.3].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis).
   2. $(p\ s)\ t = p\ s\ t$ [grouping].
   3. $\mathrm{Occurs}(q, p\ s\ t) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s\ t)$ [part 2, with $s\ t$ for $s$].
   4. $\mathrm{Occurs}(q, (p\ s)\ t) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, t)$ [equality and equivalence, from 3.2, 3.3 and the supposition 3.1].
   5. $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [part 2].
   6. $P(p\ s)$ [equivalence, from 3.4 and 3.5].
   7. $P(s) \Rightarrow P(p\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   8. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p\ s))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 2.4 and 3.8].
5. $\bigwedge q \bigwedge t \bigwedge s\ P(s)$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 4.*

1. Let $p$ and $q$ be any objects, and $s$ any list.
2. $\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, p)$ [part 3, with $p$ for $t$].
3. $\mathrm{Occurs}(q, p\ \varepsilon) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, \varepsilon)$ [part 2, with $\varepsilon$ for $s$].
4. $p\ \varepsilon = p$ [Lemma 1.9, part 1, with $p$ for $s$].
5. $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [part 1].
6. $\mathrm{Occurs}(q, p) \Leftrightarrow p = q$ [equality and equivalence, from 3, 4 and 5].
7. $\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee p = q$ [equivalence, from 2 and 6].
8. $\bigwedge p \bigwedge q \bigwedge s\ (\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee p = q)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 5.* $R(s)$ is
$\mathrm{occ}(q, s) = 1 \curlywedge \mathrm{Occurs}(q, s) \curlyvee \mathrm{occ}(q, s) = 0 \curlywedge \sim\negthinspace \mathrm{Occurs}(q, s).$

1. Let $q$ be any object. We use Induction on lists, for the property $R(s).$
2. *Base.*
   1. $\mathrm{occ}(q, \varepsilon) = 0$ [definition of $\mathrm{occ}$].
   2. $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [part 1].
   3. $R(\varepsilon)$ [conjunctions and $\curlyvee$ introduction, from 2.1 and 2.2].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $R(s)$ (the induction hypothesis).
   2. $\mathrm{occ}(q, p\ s) = \mathrm{cond}(F(p, q), 1, \mathrm{occ}(q, s))$ [definition of $\mathrm{occ}$].
   3. $F(p, q) = 1 \curlywedge p = q \curlyvee F(p, q) = 0 \curlywedge p \ne q$ [Definition 1.11].
   4. Case: $F(p, q) = 1 \curlywedge p = q.$
      1. $\mathrm{occ}(q, p\ s) = 1$ [Definition 1.12 and equality, from 3.2 and the case 3.4].
      2. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ introduction, from the case 3.4].
      3. $\mathrm{Occurs}(q, p\ s)$ [part 2, from 3.4.2].
      4. $R(p\ s)$ [conjunctions and $\curlyvee$ introduction, from 3.4.1 and 3.4.3].
   5. Case: $F(p, q) = 0 \curlywedge p \ne q.$
      1. $\mathrm{occ}(q, p\ s) = \mathrm{occ}(q, s)$ [Definition 1.12 and equality, from 3.2 and the case 3.5].
      2. $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [part 2].
      3. $\mathrm{Occurs}(q, p\ s) \Leftrightarrow \mathrm{Occurs}(q, s)$ [equivalence, from 3.5.2 and the case 3.5].
      4. $R(p\ s)$ [equality and equivalence, from 3.5.1, 3.5.3 and the supposition 3.1].
   6. $R(p\ s)$ [by $\curlyvee$ elimination on 3.3. Both cases end with this statement: 3.4.4 and 3.5.4].
   7. $R(s) \Rightarrow R(p\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   8. $\bigwedge p \bigwedge s\ (R(s) \Rightarrow R(p\ s))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge s\ R(s)$ [Induction on lists (§1.1), from 2.3 and 3.8].
5. $\bigwedge q \bigwedge s\ R(s)$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

## 1.5 Inductive definitions

Later chapters contain definitions such as this one:

1. $0$ is even.
2. If $k$ is even, then $k + 2$ is even.

The two conditions are called the ***clauses*** of the definition. This section says exactly what
such a definition means, and proves what may be concluded from it.

**The idea.** $4$ is even, because there is the list $0, 2, 4.$ Clause 1 allows its entry $0.$
Clause 2 allows $2,$ because $0$ stands before it, and $4,$ because $2$ stands before it. We take
the following as the meaning of the definition: a number is even if it is an entry of a list in
which every entry is allowed by a clause, because of entries that stand before it.

**Definition 1.18 (inductive definition).** An ***inductive definition*** is a property $P(p, s)$ of
objects $p$ and lists $s$ of such objects. For $P(p, s),$ we say that $p$ ***follows from*** $s,$
and write $\mathrm{Follows}(p, s).$ The property has to fulfill this condition:

$$\bigwedge p \bigwedge s \bigwedge t\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, t)) \Rightarrow \mathrm{Follows}(p, t))$$

In words: if $p$ follows from $s,$ and every entry of $s$ is an entry of $t,$ then $p$ follows from
$t.$

**Example.** The clauses for the even numbers give this inductive definition. $p$ follows from $s$
if one of the two cases in the table holds:

| Clause | Case |
|---|---|
| $0$ is even | $p = 0$ |
| if $k$ is even, then $k + 2$ is even | $\bigvee k\ (\mathrm{Occurs}(k, s) \curlywedge p = k + 2)$ |

The condition is fulfilled. In the first case, $s$ does not matter. In the second case, $k$ is also
an entry of $t.$

All later definitions by clauses are read in this way: $p$ follows from $s$ if one of the clauses
allows $p,$ and the objects that this clause requires are entries of $s.$ The condition is fulfilled
for the same reason as in the example.

**Any inductive definition.** In the rest of this section, $\mathrm{Follows}(p, s)$ is the property
of any inductive definition. So the lemmas are schemas (§1.2.6). The sentence "Let an inductive
definition be given" stands in place of the lines *Letters* and *Statement*, and the even numbers
are the instance.

**Definition 1.19 (construction).** Let an inductive definition be given.

1. A ***construction*** is a list $w$ in which each entry follows from the entries before it. This is written $\mathrm{Constr}(w),$ and stands for $\bigwedge s \bigwedge p \bigwedge t\ (w = s\ p\ t \Rightarrow \mathrm{Follows}(p, s)).$
2. An object $p$ is ***defined inductively*** if it is an entry of a construction. This is written $\mathrm{Ind}(p),$ and stands for $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w)).$

**Example.** For the even numbers, $0, 2, 4$ is a construction. The table shows all ways to write it
as $s\ p\ t$:

| $s$ | $p$ | $t$ | $p$ follows from $s,$ because |
|---|---|---|---|
| $\varepsilon$ | $0$ | $2, 4$ | it is $0$ |
| $0$ | $2$ | $4$ | it is $0 + 2$ |
| $0, 2$ | $4$ | $\varepsilon$ | it is $2 + 2$ |

The list $4, 2, 0$ is not a construction, because $4$ does not follow from $\varepsilon.$

**Lemma 1.14 (constructions).** Let an inductive definition be given.

1. $\mathrm{Constr}(w\ p) \Rightarrow \mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w).$
2. $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w) \Rightarrow \mathrm{Constr}(w\ p).$
3. $\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w').$
4. $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w))).$
5. $\mathrm{Constr}(w) \curlywedge w = s\ p\ t \Rightarrow \mathrm{Constr}(s).$

*Proof of part 1.*

1. Let $w$ be any list and $p$ any object, and suppose that $\mathrm{Constr}(w\ p).$
2. $w\ p = w\ p\ \varepsilon$ [Lemma 1.9, part 1, and equality].
3. $\mathrm{Follows}(p, w)$ [Definition 1.19, with $w$ for $s$ and $\varepsilon$ for $t,$ from the supposition 1 and 2].
4. We show that $\mathrm{Constr}(w).$
   1. Let $s$ and $t$ be any lists and $q$ any object, and suppose that $w = s\ q\ t.$
   2. $w\ p = s\ q\ (t\ p)$ [equality and grouping, from the supposition 4.1].
   3. $\mathrm{Follows}(q, s)$ [Definition 1.19, with $q$ for $p$ and $t\ p$ for $t,$ from the supposition 1 and 4.2].
   4. $w = s\ q\ t \Rightarrow \mathrm{Follows}(q, s)$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   5. $\bigwedge s \bigwedge q \bigwedge t\ (w = s\ q\ t \Rightarrow \mathrm{Follows}(q, s))$ [by $\bigwedge$ introduction, announced in 4.1].
   6. $\mathrm{Constr}(w)$ [Definition 1.19, from 4.5].
5. $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w)$ [conjunctions, from 3 and 4.6].
6. $\mathrm{Constr}(w\ p) \Rightarrow \mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge w \bigwedge p\ (\mathrm{Constr}(w\ p) \Rightarrow \mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $w$ be any list and $p$ any object, and suppose that $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w).$
2. Let $s$ and $t$ be any lists and $q$ any object, and suppose that $w\ p = s\ q\ t.$
3. $t = \varepsilon \curlyvee \bigvee p' \bigvee u\ t = p'\ u$ [Lemma 1.8, part 1].
4. Case: $t = \varepsilon.$
   1. $w\ p = s\ q$ [Lemma 1.9, part 1, and equality, from the supposition 2 and the case 4].
   2. $w = s \curlywedge p = q$ [Lemma 1.10, part 2, with $w,$ $s$ and $q$ for $t,$ $t'$ and $p',$ from 4.1].
   3. $\mathrm{Follows}(q, s)$ [equality, from 4.2 and the supposition 1].
5. Case: $\bigvee p' \bigvee u\ t = p'\ u.$ Take such $p'$ and $u.$
   1. $p'\ u \ne \varepsilon$ [Lemma 1.8, part 2].
   2. $t \ne \varepsilon$ [equality, from 5.1 and the case 5].
   3. $\bigvee t' \bigvee q'\ t = t'\ q'$ [Lemma 1.10, part 1, with $t$ for $s,$ from 5.2]. Take such $t'$ and $q'.$
   4. $w\ p = (s\ q\ t')\ q'$ [equality and grouping, from 5.3 and the supposition 2].
   5. $w = s\ q\ t'$ [Lemma 1.10, part 2, with $w$ and $s\ q\ t'$ for $t$ and $t',$ and $q'$ for $p',$ from 5.4].
   6. $\mathrm{Follows}(q, s)$ [Definition 1.19, with $q$ for $p$ and $t'$ for $t,$ from 5.5 and the supposition 1].
   7. $\mathrm{Follows}(q, s)$ [by $\bigvee$ elimination, which ends the choices in 5 and 5.3, from 5.6. The letters $p',$ $u,$ $t'$ and $q'$ are not free in this statement].
6. $\mathrm{Follows}(q, s)$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.3 and 5.7].
7. $w\ p = s\ q\ t \Rightarrow \mathrm{Follows}(q, s)$ [by $\Rightarrow$ introduction, which ends the supposition 2].
8. $\bigwedge s \bigwedge q \bigwedge t\ (w\ p = s\ q\ t \Rightarrow \mathrm{Follows}(q, s))$ [by $\bigwedge$ introduction, announced in 2].
9. $\mathrm{Constr}(w\ p)$ [Definition 1.19, from 8].
10. $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w) \Rightarrow \mathrm{Constr}(w\ p)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
11. $\bigwedge w \bigwedge p\ (\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w) \Rightarrow \mathrm{Constr}(w\ p))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $w$ be any list, and suppose that $\mathrm{Constr}(w).$ We use induction from the end (Lemma 1.11), where $Q(w')$ is $\mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w').$
2. *Base.*
   1. $w\ \varepsilon = w$ [Lemma 1.9, part 1].
   2. $\mathrm{Constr}(w\ \varepsilon)$ [equality, from 2.1 and the supposition 1].
   3. $Q(\varepsilon)$ [by $\Rightarrow$ introduction, from 2.2].
3. *Step.*
   1. Let $w'$ be any list and $p$ any object, and suppose that $Q(w')$ (the induction hypothesis).
   2. Suppose that $\mathrm{Constr}(w'\ p).$
   3. $\mathrm{Constr}(w') \curlywedge \mathrm{Follows}(p, w')$ [part 1, with $w'$ for $w,$ from the supposition 3.2].
   4. $\mathrm{Constr}(w\ w')$ [by $\Rightarrow$ elimination, from the supposition 3.1 and 3.3].
   5. We show that $\bigwedge q\ (\mathrm{Occurs}(q, w') \Rightarrow \mathrm{Occurs}(q, w\ w')).$
      1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, w').$
      2. $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ introduction, from the supposition 3.5.1].
      3. $\mathrm{Occurs}(q, w\ w')$ [Lemma 1.13, part 3, with $w$ and $w'$ for $s$ and $t,$ from 3.5.2].
      4. $\mathrm{Occurs}(q, w') \Rightarrow \mathrm{Occurs}(q, w\ w')$ [by $\Rightarrow$ introduction, which ends the supposition 3.5.1].
      5. $\bigwedge q\ (\mathrm{Occurs}(q, w') \Rightarrow \mathrm{Occurs}(q, w\ w'))$ [by $\bigwedge$ introduction, announced in 3.5.1].
   6. $\mathrm{Follows}(p, w\ w')$ [condition in Definition 1.18, with $w'$ for $s$ and $w\ w'$ for $t,$ from 3.3 and 3.5.5].
   7. $\mathrm{Constr}((w\ w')\ p)$ [part 2, with $w\ w'$ for $w,$ from 3.4 and 3.6].
   8. $\mathrm{Constr}(w\ (w'\ p))$ [grouping, from 3.7].
   9. $Q(w'\ p)$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   10. $Q(w') \Rightarrow Q(w'\ p)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   11. $\bigwedge w' \bigwedge p\ (Q(w') \Rightarrow Q(w'\ p))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge w'\ Q(w')$ [Lemma 1.11, from 2.3 and 3.11].
5. $\mathrm{Constr}(w) \Rightarrow \bigwedge w'\ Q(w')$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge w\ (\mathrm{Constr}(w) \Rightarrow \bigwedge w'\ Q(w'))$ [by $\bigwedge$ introduction, announced in 1].
7. Let $w$ and $w'$ be any lists, and suppose that $\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w').$
8. $\mathrm{Constr}(w\ w')$ [from 6 and the supposition 7].
9. $\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w')$ [by $\Rightarrow$ introduction, which ends the supposition 7].
10. $\bigwedge w \bigwedge w'\ (\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w'))$ [by $\bigwedge$ introduction, announced in 7]. ∎

*Proof of part 4.* By Induction on lists, where $R(s)$ is
$\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w))).$

1. *Base.*
   1. We show that $\mathrm{Constr}(\varepsilon).$
      1. Let $s$ and $t$ be any lists and $p$ any object, and suppose that $\varepsilon = s\ p\ t.$
      2. $\mathrm{Occurs}(p, \varepsilon)$ [Definition 1.17, with $p$ for $q,$ from the supposition 1.1.1].
      3. $\sim\negthinspace \mathrm{Occurs}(p, \varepsilon)$ [Lemma 1.13, part 1, with $p$ for $q$].
      4. $\sharp$ [by $\Rightarrow$ elimination, from 1.1.3 and 1.1.2].
      5. $\mathrm{Follows}(p, s)$ [by $\sharp$ elimination, from 1.1.4].
      6. $\varepsilon = s\ p\ t \Rightarrow \mathrm{Follows}(p, s)$ [by $\Rightarrow$ introduction, which ends the supposition 1.1.1].
      7. $\bigwedge s \bigwedge p \bigwedge t\ (\varepsilon = s\ p\ t \Rightarrow \mathrm{Follows}(p, s))$ [by $\bigwedge$ introduction, announced in 1.1.1].
      8. $\mathrm{Constr}(\varepsilon)$ [Definition 1.19, from 1.1.7].
   2. We show that $\bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon)).$
      1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, \varepsilon).$
      2. $\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 1.2.1].
      3. $\bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon))$ [by $\bigwedge$ introduction, announced in 1.2.1].
   3. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, w)))$ [conjunctions and $\bigvee$ introduction, with $\varepsilon$ for $w,$ from 1.1.8 and 1.2.3].
   4. $R(\varepsilon)$ [by $\Rightarrow$ introduction, from 1.3].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $R(s)$ (the induction hypothesis).
   2. Suppose that $\bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Ind}(q)).$
   3. We show that $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)).$
      1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, s).$
      2. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ introduction, from the supposition 2.3.1].
      3. $\mathrm{Occurs}(q, p\ s)$ [Lemma 1.13, part 2, from 2.3.2].
      4. $\mathrm{Ind}(q)$ [the supposition 2.2, from 2.3.3].
      5. $\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)$ [by $\Rightarrow$ introduction, which ends the supposition 2.3.1].
      6. $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))$ [by $\bigwedge$ introduction, announced in 2.3.1].
   4. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\Rightarrow$ elimination, from the supposition 2.1 and 2.3.6]. Take such a $w.$
   5. $p = p$ [equality], so $p = p \curlyvee \mathrm{Occurs}(p, s)$ [by $\curlyvee$ introduction], so $\mathrm{Occurs}(p, p\ s)$ [Lemma 1.13, part 2, with $p$ for $q$].
   6. $\mathrm{Ind}(p)$ [the supposition 2.2, from 2.5].
   7. $\bigvee w'\ (\mathrm{Constr}(w') \curlywedge \mathrm{Occurs}(p, w'))$ [Definition 1.19, from 2.6]. Take such a $w'.$
   8. $\mathrm{Constr}(w\ w')$ [part 3, from 2.4 and 2.7].
   9. We show that $\bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w')).$
      1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, p\ s).$
      2. $p = q \curlyvee \mathrm{Occurs}(q, s)$ [Lemma 1.13, part 2, from the supposition 2.9.1].
      3. Case: $p = q.$
         1. $\mathrm{Occurs}(q, w')$ [equality, from 2.7 and the case 2.9.3].
         2. $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ introduction, from 2.9.3.1].
      4. Case: $\mathrm{Occurs}(q, s).$
         1. $\mathrm{Occurs}(q, w)$ [from 2.4 and the case 2.9.4].
         2. $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ introduction, from 2.9.4.1].
      5. $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ elimination on 2.9.2. Both cases end with this statement: 2.9.3.2 and 2.9.4.2].
      6. $\mathrm{Occurs}(q, w\ w')$ [Lemma 1.13, part 3, with $w$ and $w'$ for $s$ and $t,$ from 2.9.5].
      7. $\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w')$ [by $\Rightarrow$ introduction, which ends the supposition 2.9.1].
      8. $\bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w'))$ [by $\bigwedge$ introduction, announced in 2.9.1].
   10. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w)))$ [conjunctions and $\bigvee$ introduction, with $w\ w'$ for $w,$ from 2.8 and 2.9.8].
   11. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\bigvee$ elimination, which ends the choices in 2.4 and 2.7, from 2.10. The letters $w$ and $w'$ are not free in this statement].
   12. $R(p\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.2].
   13. $R(s) \Rightarrow R(p\ s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   14. $\bigwedge p \bigwedge s\ (R(s) \Rightarrow R(p\ s))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge s\ R(s)$ [Induction on lists (§1.1), from 1.4 and 2.14]. ∎

*Proof of part 5.*

1. Let $w,$ $s$ and $t$ be any lists and $p$ any object, and suppose that $\mathrm{Constr}(w) \curlywedge w = s\ p\ t.$
2. Let $s'$ and $t'$ be any lists and $q$ any object, and suppose that $s = s'\ q\ t'.$
3. $w = s'\ q\ (t'\ p\ t)$ [equality and grouping, from the suppositions 1 and 2].
4. $\mathrm{Follows}(q, s')$ [Definition 1.19, with $s',$ $q$ and $t'\ p\ t$ for $s,$ $p$ and $t,$ from 3 and the supposition 1].
5. $s = s'\ q\ t' \Rightarrow \mathrm{Follows}(q, s')$ [by $\Rightarrow$ introduction, which ends the supposition 2].
6. $\bigwedge s' \bigwedge q \bigwedge t'\ (s = s'\ q\ t' \Rightarrow \mathrm{Follows}(q, s'))$ [by $\bigwedge$ introduction, announced in 2].
7. $\mathrm{Constr}(s)$ [Definition 1.19, from 6].
8. $\mathrm{Constr}(w) \curlywedge w = s\ p\ t \Rightarrow \mathrm{Constr}(s)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge w \bigwedge s \bigwedge p \bigwedge t\ (\mathrm{Constr}(w) \curlywedge w = s\ p\ t \Rightarrow \mathrm{Constr}(s))$ [by $\bigwedge$ introduction, announced in 1]. ∎

**Lemma 1.15 (inductive definitions).** Let an inductive definition be given.

1. *Closure.* $\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \mathrm{Ind}(p).$
2. *Inversion.* $\mathrm{Ind}(p) \Rightarrow \bigvee s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))).$
3. *Induction.* $P \Rightarrow \bigwedge p\ (\mathrm{Ind}(p) \Rightarrow Q(p)),$ where $Q(p)$ is any property, and $P$ is the statement $\bigwedge p \bigwedge s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q)) \Rightarrow Q(p)).$

**Example.** For the even numbers, the three parts say:

1. $0$ is even, and if $k$ is even, then $k + 2$ is even.
2. Every even number is $0,$ or $k + 2$ for some even number $k.$
3. If $Q(0),$ and if $Q(k)$ implies $Q(k + 2)$ for every even number $k,$ then $Q(k)$ for every even number $k.$

*Proof of part 1.*

1. Let $p$ be any object and $s$ any list, and suppose that $\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)).$
2. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w)))$ [Lemma 1.14, part 4, from the supposition 1]. Take such a $w.$
3. $\mathrm{Follows}(p, w)$ [condition in Definition 1.18, with $w$ for $t,$ from 2 and the supposition 1].
4. $\mathrm{Constr}(w\ p)$ [Lemma 1.14, part 2, from 2 and 3].
5. $p = p$ [equality], so $\mathrm{Occurs}(p, w) \curlyvee p = p$ [by $\curlyvee$ introduction], so $\mathrm{Occurs}(p, w\ p)$ [Lemma 1.13, part 4, with $w$ for $s$ and $p$ for $q$].
6. $\mathrm{Ind}(p)$ [Definition 1.19, with the construction $w\ p,$ from 4 and 5].
7. $\mathrm{Ind}(p)$ [by $\bigvee$ elimination, which ends the choice in 2, from 6. The letter $w$ is not free in this statement].
8. $\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \mathrm{Ind}(p)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge p \bigwedge s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \mathrm{Ind}(p))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.* $R$ is
$\bigvee s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))).$

1. Let $p$ be any object, and suppose that $\mathrm{Ind}(p).$
2. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w))$ [Definition 1.19, from the supposition 1]. Take such a $w.$
3. $\bigvee s \bigvee t\ w = s\ p\ t$ [Definition 1.17, from 2]. Take such $s$ and $t.$
4. $\mathrm{Follows}(p, s)$ [Definition 1.19, from 2 and 3].
5. $\mathrm{Constr}(s)$ [Lemma 1.14, part 5, from 2 and 3].
6. We show that $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)).$
   1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, s).$
   2. $\mathrm{Ind}(q)$ [Definition 1.19, with the construction $s,$ from 5 and the supposition 6.1].
   3. $\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)$ [by $\Rightarrow$ introduction, which ends the supposition 6.1].
   4. $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))$ [by $\bigwedge$ introduction, announced in 6.1].
7. $R$ [conjunctions and $\bigvee$ introduction, from 4 and 6.4].
8. $R$ [by $\bigvee$ elimination, which ends the choices in 2 and 3, from 7. The letters $w,$ $s$ and $t$ are not free in this statement].
9. $\mathrm{Ind}(p) \Rightarrow R$ [by $\Rightarrow$ introduction, which ends the supposition 1].
10. $\bigwedge p\ (\mathrm{Ind}(p) \Rightarrow R)$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.* $R(w)$ is
$\mathrm{Constr}(w) \Rightarrow \bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow Q(q)).$

1. Suppose that $P.$ We use induction from the end (Lemma 1.11) for the property $R(w).$
2. *Base.*
   1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, \varepsilon).$
   2. $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [Lemma 1.13, part 1].
   3. $\sharp$ [by $\Rightarrow$ elimination, from 2.2 and the supposition 2.1].
   4. $Q(q)$ [by $\sharp$ elimination, from 2.3].
   5. $\mathrm{Occurs}(q, \varepsilon) \Rightarrow Q(q)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   6. $\bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow Q(q))$ [by $\bigwedge$ introduction, announced in 2.1].
   7. $R(\varepsilon)$ [by $\Rightarrow$ introduction, from 2.6].
3. *Step.*
   1. Let $w$ be any list and $p$ any object, and suppose that $R(w)$ (the induction hypothesis).
   2. Suppose that $\mathrm{Constr}(w\ p).$
   3. $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w)$ [Lemma 1.14, part 1, from the supposition 3.2].
   4. $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow Q(q))$ [by $\Rightarrow$ elimination, from the supposition 3.1 and 3.3].
   5. We show that $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q)).$
      1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, w).$
      2. $\mathrm{Ind}(q)$ [Definition 1.19, with the construction $w,$ from 3.3 and the supposition 3.5.1].
      3. $Q(q)$ [from 3.4 and the supposition 3.5.1].
      4. $\mathrm{Ind}(q) \curlywedge Q(q)$ [conjunctions, from 3.5.2 and 3.5.3].
      5. $\mathrm{Occurs}(q, w) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q)$ [by $\Rightarrow$ introduction, which ends the supposition 3.5.1].
      6. $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q))$ [by $\bigwedge$ introduction, announced in 3.5.1].
   6. $Q(p)$ [the supposition 1, with $w$ for $s,$ from 3.3 and 3.5.6].
   7. We show that $\bigwedge q\ (\mathrm{Occurs}(q, w\ p) \Rightarrow Q(q)).$
      1. Let $q$ be any object, and suppose that $\mathrm{Occurs}(q, w\ p).$
      2. $\mathrm{Occurs}(q, w) \curlyvee p = q$ [Lemma 1.13, part 4, with $w$ for $s,$ from the supposition 3.7.1].
      3. Case: $\mathrm{Occurs}(q, w).$
         1. $Q(q)$ [from 3.4 and the case 3.7.3].
      4. Case: $p = q.$
         1. $Q(q)$ [equality, from 3.6 and the case 3.7.4].
      5. $Q(q)$ [by $\curlyvee$ elimination on 3.7.2. Both cases end with this statement: 3.7.3.1 and 3.7.4.1].
      6. $\mathrm{Occurs}(q, w\ p) \Rightarrow Q(q)$ [by $\Rightarrow$ introduction, which ends the supposition 3.7.1].
      7. $\bigwedge q\ (\mathrm{Occurs}(q, w\ p) \Rightarrow Q(q))$ [by $\bigwedge$ introduction, announced in 3.7.1].
   8. $R(w\ p)$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   9. $R(w) \Rightarrow R(w\ p)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   10. $\bigwedge w \bigwedge p\ (R(w) \Rightarrow R(w\ p))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge w\ R(w)$ [Lemma 1.11, from 2.7 and 3.10].
5. Let $p$ be any object, and suppose that $\mathrm{Ind}(p).$
6. $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w))$ [Definition 1.19, from the supposition 5]. Take such a $w.$
7. $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow Q(q))$ [from 4 and 6].
8. $Q(p)$ [from 7 and 6].
9. $Q(p)$ [by $\bigvee$ elimination, which ends the choice in 6, from 8. The letter $w$ is not free in this statement].
10. $\mathrm{Ind}(p) \Rightarrow Q(p)$ [by $\Rightarrow$ introduction, which ends the supposition 5].
11. $\bigwedge p\ (\mathrm{Ind}(p) \Rightarrow Q(p))$ [by $\bigwedge$ introduction, announced in 5].
12. $P \Rightarrow \bigwedge p\ (\mathrm{Ind}(p) \Rightarrow Q(p))$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

