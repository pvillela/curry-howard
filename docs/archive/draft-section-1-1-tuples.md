# Draft: section 1.1, founded on signs, numbers and tuples

This is a draft for chapter 1, which has not been changed. It contains:

- *Section 1.1*, written anew. §1.1.1.1 states what is given. Everything after it says on which of the givens it rests.
- *Section 1.3*, a new section directly after *How proofs are written* (§1.2). It proves induction and recursion on lists once more, as formal proofs of the Description. The present sections 1.3 to 1.5 become 1.4 to 1.6. Its lemmas have the provisional numbers 1.A to 1.D.
- *What else would change* in chapters 0 to 4.

## 1.1 What is taken as given

This section has five parts: *The primitive concepts* (§1.1.1), *Terms and equations* (§1.1.2),
*Function definitions* (§1.1.3), *Statements* (§1.1.4), and *Logic and induction* (§1.1.5).

### 1.1.1 The primitive concepts

This subsection has three parts: *What is given* (§1.1.1.1), *Schematic letters* (§1.1.1.2), and *Kinds,
objects and lists* (§1.1.1.3).

#### 1.1.1.1 What is given

There are three primitive concepts: ***numbers***, ***signs*** and ***tuples***. The tables state what is
given about them. The rules of logic (§1.1.5.2) are given too. Everything else in chapters 1 to 4 is defined
or proved from this.

In the tables, $j$ and $k$ stand for numbers, $L$ and $M$ for tuples, and $X$ and $Y$ for anything that is a
number, a sign or a tuple. "Is" and "is the same as" mean the same. If $X$ is $Y,$ then whatever holds for
$X$ also holds for $Y.$

**Numbers**

| | | Given |
|---|---|---|
| N1 | *Formation* | $0$ is a number. For every number $k,$ $k\texttt{+1}$ is a number. It is the number after $k.$ |
| N2 | *Difference* | $k\texttt{+1}$ is never $0.$ |
| N3 | *Induction* | Suppose that something holds for $0,$ and that for every $k,$ if it holds for $k,$ then it holds for $k\texttt{+1}.$ Then it holds for every number. |
| N4 | *Recursion* | Something is defined for every number by saying what it is for $0,$ and what it is for $k\texttt{+1}.$ For the latter, we may use $k$ and what it is for $k.$ |

$\texttt{+1}$ is a single notation, which is written after a number. How it is connected with *sums*
(Definition 1.9) is shown after their definition. We write $1$ for $0\texttt{+1},$ $2$ for
$1\texttt{+1},$ and so on.

**Signs**

| | | Given |
|---|---|---|
| S1 | *Marks and symbols* | Every sign is either a ***mark*** or a ***symbol***, and not both. No sign is a number. |
| S2 | *Symbols* | There are twelve symbols without a number: $\lambda,$ $\Pi,$ the opening and the closing parenthesis, the colon, the dot, $\vdash,$ $\equiv,$ $\mathsf{ctx},$ $\mu,$ the bar $\mid,$ and $\mathsf{end}.$ For every number $k,$ there are the four symbols $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k$ and $\mathsf r_k.$ There are no other symbols. |
| S3 | *Difference of symbols* | The twelve symbols are different from each other, and from all symbols with a number. Two symbols with a number are the same only if they have the same letter and the same number. |
| S4 | *Letters* | Among the marks are the letters $i,$ $j,$ $k,$ $l,$ $m,$ $n,$ $p,$ $q,$ $r,$ $s,$ $t,$ $u$ and $w,$ and each of them with any number of primes, such as $k'$ and $k''.$ Two of these marks are the same only if they have the same letter and the same number of primes. |

Symbols are the signs with which $\mathbf T$ is written. The Description speaks about them. Marks are the
signs with which the Description itself is written, such as $=$ and $\curlywedge.$ A word such as
$\mathrm{pred}$ is a single mark. Definitions can introduce new marks. Later chapters study logics, which have
their own symbols. Until then, *symbol* means a symbol of $\mathbf T.$

The parentheses of $\mathbf T$ look like those of our own notation. Where they could be confused, we write
$\ulcorner$ for the opening parenthesis of $\mathbf T,$ and $\urcorner$ for the closing one.

**Tuples**

| | | Given |
|---|---|---|
| T1 | *Formation* | $\varepsilon$ is a tuple. It is called the ***empty tuple***. For every $X$ and every tuple $L,$ $X :: L$ is a tuple. |
| T2 | *Difference* | No tuple is a number or a sign. |
| T3 | *Induction* | Suppose that something holds for $\varepsilon,$ and that both of the following are true. For any $X$ that is not a tuple and any tuple $L,$ if it holds for $L,$ then it holds for $X :: L.$ For any tuple $X$ and any tuple $L,$ if it holds for both $X$ and $L,$ then it holds for $X :: L.$ Then it holds for every tuple. |
| T4 | *Recursion* | Something is defined for every tuple by saying what it is for $\varepsilon,$ and what it is for $X :: L.$ For the latter, we may use $X,$ $L$ and what it is for $L.$ If $X$ is a tuple, we may also use what it is for $X.$ |

In $X :: L,$ $X$ is called the ***first component***, and $L$ the ***rest***. The ***components*** of a tuple are
defined by recursion [T4]: $\varepsilon$ has none, and the components of $X :: L$ are $X$ and the components of
$L.$

*How tuples are written.* $X :: \varepsilon$ is written $(X).$ If $L$ is not empty, then $X :: L$ is written like
$L,$ with $X$ and a comma put in directly after the first parenthesis. So $(X, Y)$ is
$X :: (Y :: \varepsilon).$ A tuple of the form $(X, Y)$ is called a ***pair***, and one of the form
$(X, Y, Z)$ a ***triple***.

**Consequences.** The following facts are proved from the givens, and are cited by their labels:

| | Fact | Proof |
|---|---|---|
| C1 | If $j\texttt{+1}$ is $k\texttt{+1},$ then $j$ is $k.$ | By N4, define $D(0)$ as $0,$ and $D(k\texttt{+1})$ as $k.$ If $j\texttt{+1}$ is $k\texttt{+1},$ then $D(j\texttt{+1})$ is $D(k\texttt{+1}).$ So $j$ is $k.$ |
| C2 | $X :: L$ is never $\varepsilon.$ | By T4, define $D(\varepsilon)$ as $0,$ and $D(X :: L)$ as $1.$ If $X :: L$ were $\varepsilon,$ then $1$ would be $0,$ against N2. |
| C3 | $X :: L$ is $Y :: M$ if and only if $X$ is $Y$ and $L$ is $M.$ | By T4, define $D(\varepsilon)$ as $0,$ and $D(X :: L)$ as $X.$ If $X :: L$ is $Y :: M,$ then $D(X :: L)$ is $D(Y :: M).$ So $X$ is $Y.$ In the same way, with $D(X :: L)$ as $L,$ it follows that $L$ is $M.$ The converse is clear. |
| C4 | *Induction on components.* Suppose that something holds for a tuple whenever it holds for all its components that are tuples. Then it holds for every tuple. | Let $H(L)$ say that it holds for all components of $L$ that are tuples. We show $H(L)$ for every $L$ by T3. $H(\varepsilon)$ holds, because $\varepsilon$ has no components. If $X$ is not a tuple, then $H(X :: L)$ says the same as $H(L).$ If $X$ is a tuple, and $H(X)$ and $H(L)$ hold, then it holds for $X$ by the supposition, and so $H(X :: L).$ Since $H(L)$ holds for every $L,$ it holds for every $L$ by the supposition. |
| C5 | *Recursion on components.* Something is defined for every tuple by saying what it is for a tuple $L,$ where we may use $L$ and what it is for the components of $L$ that are tuples. | By T4, define $D(L)$ as the tuple that contains, for each component of $L$ in their order, what is to be defined for it, and $0$ if it is not a tuple. $D(\varepsilon)$ is $\varepsilon.$ $D(X :: L)$ is $0 :: D(L)$ if $X$ is not a tuple. If $X$ is a tuple, then what is to be defined for $X$ is obtained from $X$ and $D(X),$ and is put in front of $D(L).$ |

C2 and C3 say exactly when two tuples are the same: they must have the same components in the same order.

**Example.** $((0, \lambda), 0)$ and $(0, \lambda, 0)$ are different. If they were the same, their first
components would be the same [C3]. But $(0, \lambda)$ is a tuple, and $0$ is a number [T2]. Likewise, $(0)$ is
not $0.$

#### 1.1.1.2 Schematic letters

Schematic letters (§0.4.2) are used to speak about things in general. A letter can stand for any of
the things in its row, and we say that it ranges over them. The table contains the schematic letters
of the whole book. If a row names a section or a definition, the exact meaning of its letters is
explained there. Until then, they are used only in examples and explanations in chapter 0:

| Schematic letters | Range over |
|---|---|
| $i, j, k, l, m, n$ | numbers |
| $p, q, r$ | *objects* (§1.1.1.3) |
| $s, t, u, w$ | *lists* (§1.1.1.3) |
| $K$ | *kinds* (§1.1.1.3) |
| $F, G, H$ | *function symbols* (§1.1.2.1), and *functions* (Definition 1.3) |
| $W, X, Y, Z$ | terms (§1.1.2.2) |
| $\Theta$ | *domains* (§1.1.2.1) |
| $L$ | tuples of terms (Definition 1.1) |
| $\varphi$ | marks |
| $P, Q, R$ | *statements* (Definition 1.4), and *properties* (Definition 1.6) |
| $S$ | lists of *suppositions* (§1.1.5.2) |
| $x, y, z$ | variables of $\mathbf T$ (§2.2) |
| $a, b, c, d, e, f, g, h$ and $A, B, C, D, E, M, V$ | expressions (§2.3) |
| $\Gamma, \Delta$ | contexts (§3.1) |
| $J$ | what comes after $\vdash$ in a judgment (§3.2) |

A schematic letter with an index or with primes, such as $k_1,$ $k'$ or $k'',$ ranges over the same
things as the letter itself.

**Other uses.** In some places, a letter is used only for some of the things in its row, or for other
things:

- In §1.1.1, $X,$ $Y$ and $Z$ stand for any numbers, signs and tuples, and $L$ and $M$ for any tuples.
- In chapters 2 and 3, $s,$ $t$ and $u$ stand for strings of symbols, and $p$ and $q$ for symbols, if nothing else is said.
- In chapter 4, $s,$ $t,$ $u$ and $w$ stand for lists of expressions.
- In §1.3, $u$ and $w$ stand for tuples of objects.

**Several objects.** Where this is said, $r$ stands for several objects. The exact meaning is
explained in §1.1.4.4.

**One kind at a time.** Within one definition, lemma or example, each of the letters $p,$ $q$ and
$r$ stands for objects of one *kind* (§1.1.1.3) only, and each of the letters $s,$ $t,$ $u$ and $w$
for lists of one kind only.

**Same or different.** Different letters may stand for the same thing. For example, $j$ and $k$ may
be the same number. Where two letters must stand for different things, this is said.

**Telling letters, symbols and words apart.** The way in which something is printed shows what it is:

- *Schematic letters* are printed in italic, such as $k,$ $s$ and $P,$ or are the Greek letters $\Gamma,$ $\Delta,$ $\Theta$ and $\varphi.$
- *Symbols* that are made of letters are printed in sans-serif type, such as $\mathsf v_0$ and $\mathsf{ctx}.$ For example, the $\mathsf c$ of $\mathsf c_0$ is part of a symbol, while $c$ is a schematic letter. Later, names of particular expressions are printed in this way too (§2.5). The Greek letters $\lambda,$ $\Pi$ and $\mu$ are symbols of $\mathbf T.$
- $\mathbf T,$ in bold type, is the name of the theory. The letter $T$ is not used as a schematic letter.
- *Typewriter type* is used only for the notation $\texttt{+1}$ (§1.1.1.3).
- *Words that the Description introduces* are printed in upright type, such as $\mathrm{pred}$ (§1.1.3.3) and $\mathrm{Occurs}$ (Definition 1.17).

#### 1.1.1.3 Kinds, objects and lists

**Kinds.** The ***kinds*** are formed as follows, and there are no others:

1. The marks *number* and *symbol* are kinds.
2. If $K$ is a kind, then the pair $(\text{list}, K)$ is a kind. Its first component is the mark *list*. It is read "list of $K$".

**Of the kind** $K.$ What it means that something is ***of the kind*** $K$ is defined by recursion [C5]:

| Kind | Of this kind are |
|---|---|
| number | the numbers |
| symbol | the symbols |
| list of $K$ | $\varepsilon,$ and every $X :: L$ where $X$ is of the kind $K,$ and $L$ is of the kind list of $K$ |

An ***object*** is anything that is of some kind. So numbers, symbols, and certain tuples are objects.
Marks are not.

**Lists.** A ***list*** is an object of the kind list of $K,$ for some kind $K.$ Its components are also called its
***entries***. They are all of the kind $K.$ As a list, $\varepsilon$ is also called the ***empty list***. A list of
symbols is called a ***string of symbols***.

If it is clear that a list is meant, we also write it without the parentheses, as in $2, 0, 2.$ Strings of
symbols are written without commas, as in $\mathsf v_0\ \mathsf v_1.$

**Example.** $2, 0, 2$ is $2 :: (0 :: (2 :: \varepsilon)).$ It is a list of numbers. $4 :: 2$ is neither a list
nor another tuple, because $2$ is not a tuple [T2]. If we put $4$ in front of the list with the single entry
$2,$ we get $4 :: (2 :: \varepsilon),$ which is $4, 2.$

**Facts about lists.** Here, $p$ stands for objects of the kind $K,$ and $s$ for lists of $K$:

| Fact | Proof |
|---|---|
| *Forms of lists.* Every list of $K$ is $\varepsilon,$ or it is $p :: s$ for some $p$ and $s.$ | This is the definition. |
| *Induction on lists.* Suppose that something holds for $\varepsilon,$ and that for every $p$ and $s,$ if it holds for $s,$ then it holds for $p :: s.$ Then it holds for every list of $K.$ | By T3, for the property of $L$: if $L$ is a list of $K,$ then it holds for $L.$ For $\varepsilon,$ it is supposed. If $X :: L$ is a list of $K,$ then $X$ is of the kind $K,$ and $L$ is a list of $K$ [C2, C3]. So it holds for $L,$ and hence for $X :: L.$ |
| *Recursion on lists.* Something is defined for every list of $K$ by saying what it is for $\varepsilon,$ and what it is for $p :: s.$ For the latter, we may use $p,$ $s$ and what it is for $s.$ | By T4. For $\varepsilon,$ and for $X :: L$ if this is a list of $K,$ we take what is said. For any other $X :: L,$ we take $0.$ |

**One object can be of several kinds.** For example, $\varepsilon$ is a list of numbers and also a list of
symbols. This causes no confusion, because each of the *terms* (Definition 1.1) with which we speak about
objects has exactly one kind.

**Lists that are not objects.** We also speak of a list of *statements* (Definition 1.4), for example. This is a
tuple all of whose components are such statements. It contains marks, and so it is not an object.

### 1.1.2 Terms and equations

This subsection has three parts: *Letters and function symbols* (§1.1.2.1), *Terms* (§1.1.2.2), and
*Equations* (§1.1.2.3). The language in which we speak about objects consists of marks and of tuples. So what
is given about tuples also applies to it.

#### 1.1.2.1 Letters and function symbols

**Letters for objects.** A ***letter for objects*** is a pair $(\varphi, K)$ of a letter $\varphi$ [S4] and a kind
$K.$ It stands for objects of the kind $K.$ For example, $(k, \text{number})$ stands for numbers. Since a letter
can have any number of primes, there is always one that has not been used yet.

**Function symbols.** A ***function symbol*** is a triple $(\varphi, \Theta, K)$ of a mark $\varphi,$ a tuple
$\Theta$ whose components are kinds, and a kind $K$:

- $\varphi$ is called its ***function mark***.
- $\Theta$ is called its ***domain***. It can be $\varepsilon.$
- $K$ is called its ***codomain***.

The domain and the codomain together are called its ***signature***. In spite of the usual name, a function
symbol is not a symbol in the sense of S1, but a tuple.

**The given function symbols** are those in the table, for every kind $K.$ All others are introduced by a
*function definition* (Definition 1.3):

| Function mark | Domain | Codomain | Stands for |
|---|---|---|---|
| $0$ | $\varepsilon$ | number | the number $0$ |
| $\texttt{+1}$ | $(\text{number})$ | number | the next number |
| one mark for each of the twelve symbols without a number | $\varepsilon$ | symbol | this symbol |
| $\mathsf v,$ $\mathsf U,$ $\mathsf c,$ $\mathsf r$ | $(\text{number})$ | symbol | the symbol with this letter and number |
| $\varepsilon$ | $\varepsilon$ | list of $K$ | the empty list |
| $::$ | $(K, \text{list of } K)$ | list of $K$ | the list with this first entry and rest |

The marks in the table look like what they stand for. A term contains the mark, and stands for the object.

#### 1.1.2.2 Terms

**Definition 1.1 (term).** The ***terms*** are the following tuples, and no others. Each has a kind:

| Term | Its kind | Condition |
|---|---|---|
| a letter for objects $(\varphi, K)$ | $K$ | |
| $F :: L$ | the codomain of $F$ | $F$ is a given or already introduced function symbol, and $L$ *fits* its domain, as defined below |

A tuple $L$ ***fits*** a domain $\Theta$ in these two cases only:

1. $L$ and $\Theta$ are both $\varepsilon.$
2. $L$ is $X :: L',$ $\Theta$ is $K :: \Theta',$ $X$ is a term of the kind $K,$ and $L'$ fits $\Theta'.$

Whether a tuple is a term depends only on itself and on which of its components are terms. So this is a
definition by recursion on components [C5].

The components of $L$ are called the ***arguments*** of $F$ in the term $F :: L.$ There is one for each component of
the domain, and it has exactly the kind that the domain requires.

**Fact (terms can be read in only one way).** Each term has only one of the two forms, with only one choice of
$\varphi$ and $K,$ or of $F$ and $L.$ So each term has exactly one kind.

*Proof.* The first component of a letter for objects is a mark. The first component of $F :: L$ is a function
symbol, which is a tuple, and so not a mark [T2]. So no term has both forms. In each form, the first component
and the rest are determined [C3]. ∎

**How terms are written:**

| Term | Written |
|---|---|
| $(\varphi, K)$ | $\varphi.$ The text says which kind is meant. |
| $F :: L$ | the function mark of $F,$ directly followed by $L,$ as in $F(X)$ and $F(X, Y).$ If $L$ is $\varepsilon,$ only the function mark is written. |
| $\texttt{+1}(X)$ | $X\texttt{+1}$ |
| $\mathsf v(X)$ | $\mathsf v_X,$ and likewise for $\mathsf U,$ $\mathsf c$ and $\mathsf r$ |
| $::(X, Y)$ | $X :: Y$ |

The kinds are seen from the arguments. For $\varepsilon,$ they are seen from what stands beside it: in
$2 :: \varepsilon,$ it is the empty list of numbers. If nothing shows the kind, then what is said holds for every
kind $K.$

*Parentheses* are added where they are needed to show how a term is built, as in
$2 :: (0 :: \varepsilon).$ The notation $\texttt{+1}$ belongs only to the term directly before it.
So $k\texttt{+1}\texttt{+1}$ is the number after $k\texttt{+1},$ and $F(k)\texttt{+1}$ is the number
after $F(k).$

**Example.** Let $\mathrm{pred}$ be the function symbol $(\mathrm{pred}, (\text{number}), \text{number}).$ Then
$\mathrm{pred}(k)$ is the term $\mathrm{pred} :: (k),$ where $k$ is the letter $(k, \text{number}).$

**Example.** Let $s$ stand for lists of symbols. Then $\mathsf v_{k\texttt{+1}} :: s$ is a term of the
kind list of symbols:

| Step | Term | Kind | Reason |
|---|---|---|---|
| 1 | $k$ | number | it is a letter for numbers |
| 2 | $k\texttt{+1}$ | number | from 1 |
| 3 | $\mathsf v_{k\texttt{+1}}$ | symbol | from 2 |
| 4 | $s$ | list of symbols | it is a letter for lists of symbols |
| 5 | $\mathsf v_{k\texttt{+1}} :: s$ | list of symbols | from 3 and 4 |

But $k :: s$ is not a term, because $k$ has the kind number, and not the kind symbol.

**Example.** Let $F$ have the domain $(\text{number}, \text{symbol}).$

| Written | Is it a term? | Reason |
|---|---|---|
| $F(k\texttt{+1}, \mathsf v_k)$ | yes | $k\texttt{+1}$ has the kind number, and $\mathsf v_k$ the kind symbol |
| $F(\mathsf v_k, k\texttt{+1})$ | no | the first argument must have the kind number |
| $F(k\texttt{+1})$ | no | the rest of the arguments is empty, but the rest of the domain is not |

**What a term stands for.** Suppose that an object of the right kind has been chosen for each letter in a term.
Then the term stands for an object of its kind. This is defined by recursion on components [C5]. A letter stands
for the chosen object. If the arguments in $F :: L$ stand for certain objects, then the term stands for the
***value*** of $F$ for them. For the given function symbols, the value is what the table in §1.1.2.1 says. For the
others, it is fixed by their definition (§1.1.3).

**Replacing a letter.** Let $k$ be a letter for objects, and $X$ a term of the same kind. The result $Y[X/k]$ of
replacing $k$ by $X$ in a term $Y$ is defined by recursion on components [C5]:

- If $Y$ is $k,$ then $Y[X/k]$ is $X.$ If $Y$ is another letter, then $Y[X/k]$ is $Y.$
- If $Y$ is $F :: L,$ then $Y[X/k]$ is $F :: L',$ where $L'$ has $Z[X/k]$ in place of each component $Z$ of $L.$

**Fact.** $Y[X/k]$ is a term of the same kind as $Y.$

*Proof.* By induction on components [C4]. For a letter, this is clear, because $X$ has the kind of $k.$ For
$F :: L,$ each component of $L'$ is a term of the same kind as the component of $L$ whose place it takes. So $L'$
fits the domain of $F$ too, and the kind of both terms is the codomain of $F.$ ∎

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

1. The left side is a term $F :: L$ (Definition 1.1), and $L$ is not $\varepsilon.$ Which arguments are allowed in it is said for each of the three forms. No letter occurs twice in the left side.
2. The right side is a term whose kind is the codomain of $F.$ Every letter in the right side is also in the left side.
3. The right side contains only earlier function symbols. Only the form of §1.1.3.4 allows $F$ itself on the right side, under the conditions stated there.

A ***function*** is a function symbol together with its defining equations. We write the function in
the same way as its function symbol, and speak of the function $F.$

**The defining equations are true.** That is, every instance of a defining equation is true. The reason is that
the defining equations fix one value of $F$ for all objects of the right kinds:

| Form | Why there is exactly one value |
|---|---|
| explicit definition | There is one equation, and its right side contains only earlier function symbols. |
| by cases or recursion on a number | N4. What is defined for $k$ is the value of $F$ for $k$ and any other arguments. |
| by cases on a symbol | Every symbol has one of the forms in S2, and only one [S3]. |
| by cases or recursion on a list | Recursion on lists (§1.1.1.3), as for numbers. |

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
| symbol | each of the twelve symbols without a number, $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k,$ and $\mathsf r_k$ |
| list of $K$ | $\varepsilon,$ and $p :: s$ |

On the left side, every other argument is a letter.

**Example.** The value of $\mathrm{pred}$ is the number before its argument, and $0$ for $0.$ The
argument and the value are numbers:

$$\mathrm{pred}(0) = 0 \qquad\qquad \mathrm{pred}(k\texttt{+1}) = k$$

For example, $\mathrm{pred}(2)$ is $1.$ This is the second equation with $1$ for $k,$ because $2$ is
$1\texttt{+1}.$

**Example.** The value of $\mathrm{index}$ is the number of a symbol, and $0$ if the symbol has no
number. The argument is a symbol, and the value is a number. The table gives the 16 defining
equations. The last row stands for twelve of them, one for each symbol without a number:

| Left side | Right side |
|---|---|
| $\mathrm{index}(\mathsf v_k)$ | $k$ |
| $\mathrm{index}(\mathsf U_k)$ | $k$ |
| $\mathrm{index}(\mathsf c_k)$ | $k$ |
| $\mathrm{index}(\mathsf r_k)$ | $k$ |
| $\mathrm{index}(p),$ for each symbol $p$ without a number | $0$ |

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

- The signature is not always stated. It can be seen from the terms on both sides of the equations.
- If the kinds are not fixed by the equations, there is one definition for each possible kind. For
  example, there is one function symbol $\mathrm{pair}$ for each kind $K,$ namely
  $(\mathrm{pair}, (K, K), \text{list of } K).$ All of them have the same mark, and the arguments show
  which one is meant. If nothing shows the kind, then what is said holds for every kind, as
  for $\varepsilon$ (§1.1.2.2).
- A definition can introduce another way to write a function symbol with its arguments, for example
  with a mark between two arguments.

### 1.1.4 Statements

This subsection has five parts: *The forms of statements* (§1.1.4.1), *Omitting parentheses*
(§1.1.4.2), *Free letters and substitution* (§1.1.4.3), *Properties* (§1.1.4.4), and *Schemas*
(§1.1.4.5).

#### 1.1.4.1 The forms of statements

**Definition 1.4 (statement).** The ***statements*** are the following tuples, and no others. $X$ and $Y$ are
terms, and $P$ and $Q$ are statements:

| Name | Tuple | Written | Read | Condition |
|---|---|---|---|---|
| equation | $(=, X, Y)$ | $X = Y$ | $X$ is $Y$ | as in Definition 1.2 |
| ***conjunction*** | $(\curlywedge, P, Q)$ | $(P \curlywedge Q)$ | $P$ and $Q$ | |
| ***disjunction*** | $(\curlyvee, P, Q)$ | $(P \curlyvee Q)$ | $P$ or $Q,$ where both may be true | |
| ***implication*** | $(\Rightarrow, P, Q)$ | $(P \Rightarrow Q)$ | if $P,$ then $Q$ | |
| ***universal statement*** | $(\bigwedge, k, P)$ | $\bigwedge k\ P$ | for every $k,$ $P$ | instead of $k,$ there can be any letter for objects |
| ***existential statement*** | $(\bigvee, k, P)$ | $\bigvee k\ P$ | for some $k,$ $P;$ or: there is a $k$ such that $P$ | as for a universal statement |

This is a definition by recursion on components [C5].

**Fact (statements can be read in only one way).** Each statement has only one of the six forms, with only one
choice of its parts.

*Proof.* The first component is a different mark in each form. The other components are determined too [C3]. ∎

**Abbreviations.** The following are abbreviations for statements:

| Written | Stands for | Read |
|---|---|---|
| $\sharp$ | $0 = 1$ | ***absurdity*** |
| $\sim\negthinspace P$ | $(P \Rightarrow \sharp)$ | not $P,$ the ***negation*** of $P$ |
| $X \ne Y$ | $\sim\negthinspace X = Y$ | $X$ is not $Y$ |
| $(P \Leftrightarrow Q)$ | $((P \Rightarrow Q) \curlywedge (Q \Rightarrow P))$ | $P$ if and only if $Q$ |

A definition can introduce a mark as a further abbreviation for a statement. A word that
abbreviates a statement begins with a capital letter, and a word in a function symbol begins with a
small letter.

**Marks that look like symbols.** $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge,$ $\bigvee,$
$\sharp,$ $\sim$ and $\Leftrightarrow$ are marks, and statements are not objects. Later chapters study
logics whose formulas contain symbols such as $\wedge,$ $\vee,$ $\to,$ $\forall$ and $\exists.$ These belong
to the logics that are studied. For example, $\curlywedge$ and $\wedge$ are both read as "and", but
$\curlywedge$ joins statements of the Description, and $\wedge$ joins formulas of a logic.

The lemmas, and the steps by which we prove them, are written with the marks $\curlywedge,$
$\curlyvee$ and so on. In explanations, we also use the words in the column *Read*.

#### 1.1.4.2 Omitting parentheses

The parentheses in Definition 1.4 and in the table of abbreviations are omitted in two cases:

- *The statement stands alone.* Then nothing is written beside its outer parentheses, and they are omitted.
- *The order of strength shows where the parentheses belong.* The order goes from the strongest to the weakest:
  1. $=$ and $\ne,$ and marks that a definition introduces, such as $\le$ (Definition 1.10);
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

**Free letters.** That a letter for objects is ***free in*** a statement or ***bound*** in it is defined by
recursion on components [C5]:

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

- *An equation* $Y = Z.$ $P[X/k]$ is $Y[X/k] = Z[X/k]$ (§1.1.2.2).
- *A conjunction, a disjunction or an implication.* The substitution is carried out in both of the
  statements of which $P$ is built.
- $\bigwedge j\ Q.$ The letter $j$ is not $k,$ because $k$ is free in $P.$
  - If $j$ is not a letter in $X,$ then $P[X/k]$ is $\bigwedge j\ Q[X/k].$
  - If $j$ is a letter in $X,$ this letter of $X$ must not become bound. So the bound letter is changed
    first: $P[X/k]$ is $\bigwedge i\ Q[i/j][X/k].$ Here $i$ is the letter $j$ with one or more
    primes added, as few as possible, so that $i$ stands neither in $Q$ nor in $X.$
- $\bigvee j\ Q.$ The same holds with $\bigvee$ for $\bigwedge.$

This is a recursion on components [C5]. In the last two items, $[X/k]$ is applied to $Q[i/j],$ and not to the
component $Q$ itself. But $i$ does not stand in $Q.$ So $Q[i/j]$ is $Q$ with other letters, and is built in the same
way. For each statement $Q,$ the recursion therefore defines the result at once for all statements that differ
from $Q$ only in their letters.

**Fact.** $P[X/k]$ is a statement. *Proof.* By induction on components [C4], in the same way: for an equation, both
sides are terms of the same kinds as before (§1.1.2.2), and in the other forms, the parts are statements. ∎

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

**Several objects.** Where this is said, $r$ stands for a tuple whose components are different letters for
objects. Then:

- $F(k, r)$ is the term $F :: (k :: r).$
- $\bigwedge r\ P$ is defined by recursion [T4]: it is $P$ if $r$ is $\varepsilon,$ and $\bigwedge j \bigwedge r'\ P$ if $r$ is $j :: r'.$ The same holds for $\bigvee.$

For example, if $r$ is $(j, p),$ then $F(k, r)$ is $F(k, j, p),$ and $\bigwedge r\ P(r)$ is
$\bigwedge j \bigwedge p\ P(j, p).$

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
*Derived rules* (§1.1.5.3), *The law of excluded middle* (§1.1.5.4), and *Could less be given?*
(§1.1.5.5).

#### 1.1.5.1 The given statements

The table contains the statements from which proofs begin. They express the givens of §1.1.1.1, and what
follows from them for functions and lists, as statements in the sense of Definition 1.4. The last column says
on what each of them rests.

Each statement is meant for all objects for which its free letters can stand. So, written in full, it begins
with $\bigwedge$ for each of these letters. For example, the first one is $\bigwedge k\ k\texttt{+1} \ne 0.$

| Cited as | Statement | For | Rests on |
|---|---|---|---|
| Numbers | $k\texttt{+1} \ne 0$ | | N2 |
| Symbols | $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ | symbols $p$ | S2 |
| Symbols | $X \ne Y$ | any two different symbols $X$ and $Y$ without a number | S3 |
| Symbols | $X \ne \mathsf v_k \curlywedge X \ne \mathsf U_k \curlywedge X \ne \mathsf c_k \curlywedge X \ne \mathsf r_k$ | each symbol $X$ without a number | S3 |
| Symbols | $\mathsf v_j \ne \mathsf U_k \curlywedge \mathsf v_j \ne \mathsf c_k \curlywedge \mathsf v_j \ne \mathsf r_k$ | | S3 |
| Symbols | $\mathsf U_j \ne \mathsf c_k \curlywedge \mathsf U_j \ne \mathsf r_k \curlywedge \mathsf c_j \ne \mathsf r_k$ | | S3 |
| Symbols | $(\mathsf v_j = \mathsf v_k \Rightarrow j = k) \curlywedge (\mathsf U_j = \mathsf U_k \Rightarrow j = k)$ | | S3 |
| Symbols | $(\mathsf c_j = \mathsf c_k \Rightarrow j = k) \curlywedge (\mathsf r_j = \mathsf r_k \Rightarrow j = k)$ | | S3 |
| the definition of the function | the defining equations | every function definition | §1.1.3.1 |
| Induction on numbers | $P(0) \curlywedge \bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1})) \Rightarrow \bigwedge k\ P(k)$ | every property $P(k)$ of numbers | N3 |
| Induction on lists | $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s)$ | every kind $K,$ and every property $P(s)$ of lists of $K$ | Induction on lists (§1.1.1.3) |

Formation (N1, T1) is not in the table, because it is contained in the definition of terms. C1, and C2 and C3
for lists, are not in the table either, because they can be proved from it (Lemmas 1.1 and 1.8).

Here, $\mathrm{Plain}(p)$ says that $p$ is one of the twelve symbols without a number. It stands for:

$$p = \lambda \curlyvee p = \Pi \curlyvee p = \ulcorner \curlyvee p = \urcorner \curlyvee p = {:} \curlyvee p = {.} \curlyvee p = {\vdash} \curlyvee p = {\equiv} \curlyvee p = \mathsf{ctx} \curlyvee p = \mu \curlyvee p = {\mid} \curlyvee p = \mathsf{end}$$

#### 1.1.5.2 The rules of logic

Some statements are only supposed to be true. They are called ***suppositions***. A list $S$ of
suppositions may be empty. $S, P$ is the list $S$ with the statement $P$ added.

A ***sequent*** is a pair of a statement $P$ and a list $S$ of suppositions. It is written: $P$ from $S.$ It says that $P$ is true if all statements in $S$ are
true. A ***rule*** says which sequents may be added to a list of sequents.

**Definition 1.8 (proof).** A ***proof*** is a list of sequents. Each of them may be added, by one
of the rules in the table, to the list of those that stand before it. $P$ is ***proved from*** $S$
if there is a proof whose last sequent is: $P$ from $S.$ $P$ is ***proved*** if it is proved from
the empty list.

**Names of the rules.** Most rules are about one of the marks $\curlywedge,$ $\curlyvee,$
$\Rightarrow,$ $\bigwedge,$ $\bigvee$ and $\sharp.$ An ***introduction rule*** for a mark leads to a
statement that is formed with this mark, and an ***elimination rule*** uses such a statement. There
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
6. *Replacing a part.* Let $P$ and $Q$ be statements that can be proved from each other. Then a statement that contains $P$ as a part, and the statement with $Q$ in place of this part, can be proved from each other. It is enough to show this for one of the marks $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee$ at a time. For the first three, the introduction and elimination rules of the mark lead from one statement to the other. For $\bigwedge,$ $P$ is proved from $\bigwedge k\ P$ [by $\bigwedge$ elimination], and so $Q,$ and so $\bigwedge k\ Q$ [by $\bigwedge$ introduction. The letter $k$ is not free in $\bigwedge k\ P$]. For $\bigvee,$ $Q$ is proved from $P,$ and so $\bigvee k\ Q$ [by $\bigvee$ introduction]. So $\bigvee k\ Q$ is proved from $\bigvee k\ P$ [by $\bigvee$ elimination. The letter $k$ is not free in $\bigvee k\ Q$]. The converses are shown in the same way, with $P$ and $Q$ exchanged.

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
of §0.1.1. It is known as *Heyting arithmetic*, in a form with symbols and lists. The functions are
known as *primitive recursive functions*, and rules like those in the table as *natural deduction*.
These names are mentioned only for readers who know them. Nothing in this book depends on them.

#### 1.1.5.5 Could less be given?

- *Explicit definitions* (§1.1.3.2) give nothing that definitions by cases do not give. For example, instead of $F(k) = k\texttt{+1}\texttt{+1},$ we can take the equations $F(0) = 0\texttt{+1}\texttt{+1}$ and $F(k\texttt{+1}) = k\texttt{+1}\texttt{+1}\texttt{+1}.$ Since every number is $0$ or $k\texttt{+1}$ for some $k$ (Lemma 1.1), the explicit equation can be proved from them. For lists, the same is possible with Lemma 1.8, and for symbols with the first statement about them in the table of §1.1.5.1.
- *N2* could be proved from S3, with a function that has the value $\lambda$ for $0$ and $\Pi$ for $k\texttt{+1}.$ It is given, so that the facts about numbers do not depend on symbols.
- *S3* could be reduced to fewer statements. It is given in full, so that it shows which symbols are different.
- *C1, C2 and C3* are proved from recursion. We accept recursion because we have in mind that each number and each tuple is formed in only one way. So these facts are already behind N4 and T4. But the proofs are not circular, because they use only what N4 and T4 say.

## 1.3 Induction and recursion on lists

This section has five parts: *The extended language* (§1.3.1), *The forms of tuples* (§1.3.2), *Induction
on lists* (§1.3.3), *From objects back to a kind* (§1.3.4), and *Recursion on lists* (§1.3.5).

In §1.1.1.3, induction and recursion on lists were proved in words, from what is given about tuples. This section
proves them once more, by formal proofs in the sense of Definition 1.8. Such proofs contain statements about every
tuple. The kinds of §1.1.1.3 are not enough for this, so the language is extended, but only for this section.
Nothing after this section depends on it.

### 1.3.1 The extended language

**Two more kinds.** In this section, the marks *tuple* and *object* are kinds too. Of the kind
object are the numbers, the symbols, and everything of the kind tuple. Of the kind tuple are the tuples whose
components are all of the kind object. This is a definition by recursion on components [C5].

$K$ still stands only for the kinds of §1.1.1.3. In particular, there is no kind "list of objects",
because such a list is the same as a tuple of objects.

**More function symbols.** The following ones are given in addition to those of §1.1.2.1:

| Mark | Domain | Codomain | Stands for |
|---|---|---|---|
| $\varepsilon$ | $\varepsilon$ | tuple | the empty tuple |
| $::$ | $(\text{object}, \text{tuple})$ | tuple | the tuple with this first component and rest |
| $\mathrm{obj}$ | $(\text{number}),$ $(\text{symbol})$ or $(\text{tuple})$ | object | the same number, symbol or tuple |
| $\mathrm{tup}$ | $(\text{list of } K)$ | tuple | the same list |

**The definitions of §1.1 stay the same.** Terms, equations, function definitions, statements and proofs
are defined as before. The only difference is that the kinds tuple and object, and the function symbols of
the table, can now occur in them. As before, each term has exactly one kind, and each argument has exactly
the kind that the domain requires.

**What** $\mathrm{obj}$ **and** $\mathrm{tup}$ **are for.** They do not change the thing about which we
speak, but only the kind of the term: "obj" is short for "as an object", and "tup" for "as a tuple". For
example, $2$ has the kind number. So it does not fit the domain $(\text{object}, \text{tuple}),$ but
$\mathrm{obj}(2)$ can be the first argument there. The table shows three terms that all stand for the tuple
whose only component is $2$:

| Term | Its kind | Why |
|---|---|---|
| $2 :: \varepsilon$ | list of numbers | $2$ has the kind number, so only the function symbol $::$ for lists of numbers fits |
| $\mathrm{obj}(2) :: \varepsilon$ | tuple | $\mathrm{obj}(2)$ has the kind object, so only the function symbol $::$ for tuples fits |
| $\mathrm{tup}(2 :: \varepsilon)$ | tuple | this is the codomain of $\mathrm{tup}$ |

**The notation** $\hat X.$ If $X$ is a term of a kind $K,$ then $\hat X$ is this term as an object. It
stands for $\mathrm{obj}(X)$ if $K$ is number or symbol, and for $\mathrm{obj}(\mathrm{tup}(X))$ if $K$ is a
list of some kind.

**More function definitions.** The case argument can also be an object or a tuple, and the recursion
argument can be a tuple:

| Kind of the case argument | Forms of the case argument on the left side |
|---|---|
| object | $\mathrm{obj}(k),$ $\mathrm{obj}(q)$ and $\mathrm{obj}(u),$ where $q$ is a letter for symbols |
| tuple | $\varepsilon,$ and $p :: u,$ where $p$ is of the kind object |

In a recursion on a tuple, the recursion argument of each recursive call in the equation for $p :: u$ is
the letter $u.$ The other conditions are those of §1.1.3.4. The defining equations are true, by T2
and T4.

**More given statements.** They express what is given about tuples (§1.1.1.1), and the forms of lists (§1.1.1.3):

| Cited as | Statement | For | Rests on |
|---|---|---|---|
| Induction on tuples | $P(\varepsilon) \curlywedge \bigwedge p \bigwedge u\ (P(u) \Rightarrow P(p :: u)) \Rightarrow \bigwedge u\ P(u)$ | every property $P(u)$ of tuples; $p$ is of the kind object | T3 |
| Forms of lists | $s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t$ | every $K,$ $p$ of the kind $K,$ and lists $s$ and $t$ of $K$ | Forms of lists (§1.1.1.3) |
| Lists as tuples | $\mathrm{tup}(\varepsilon) = \varepsilon \curlywedge \mathrm{tup}(p :: s) = \hat p :: \mathrm{tup}(s)$ | every $K,$ $p$ of the kind $K,$ and lists $s$ of $K$ | $\mathrm{tup}$ and $\mathrm{obj}$ change nothing |

*Induction on tuples* is weaker than T3: it supposes nothing about $p,$ even if $p$ is a tuple. This is enough here.

**What is not used here.** The proofs of this section do not use Induction on lists before it is proved in
Lemma 1.B, and no definition by cases or by recursion on a list before Lemma 1.D. So they are not
circular.

### 1.3.2 The forms of tuples

**Three functions.** They are defined by cases on a tuple. $p$ and $q$ are of the kind object:

$$\mathrm{filled}(\varepsilon) = 0 \qquad\qquad \mathrm{filled}(p :: u) = 1$$

$$\mathrm{first}(\varepsilon, q) = q \qquad\qquad \mathrm{first}(p :: u, q) = p$$

$$\mathrm{tail}(\varepsilon) = \varepsilon \qquad\qquad \mathrm{tail}(p :: u) = u$$

The functions $\mathrm{first}$ and $\mathrm{tail}$ for lists (Definition 1.15) have the same marks, but other
signatures. So they are other functions.

**Lemma 1.A (the forms of tuples).** For $p$ and $q$ of the kind object:

1. $p :: u \ne \varepsilon.$
2. $p :: u = q :: w \Leftrightarrow p = q \curlywedge u = w.$

*Proof of part 1.*

1. Let $p$ be any object and $u$ any tuple, and suppose that $p :: u = \varepsilon.$
2. $\mathrm{filled}(p :: u) = \mathrm{filled}(\varepsilon)$ [equality, from the supposition 1].
3. $\mathrm{filled}(p :: u) = 1 \curlywedge \mathrm{filled}(\varepsilon) = 0$ [definition of $\mathrm{filled},$ twice].
4. $1 = 0$ [equality, from 2 and 3].
5. $1 \ne 0$ [Numbers (§1.1)].
6. $\sharp$ [by $\Rightarrow$ elimination, from 5 and 4].
7. $p :: u \ne \varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. $\bigwedge p \bigwedge u\ p :: u \ne \varepsilon$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $p$ and $q$ be any objects, and $u$ and $w$ any tuples.
2. *From left to right.*
   1. Suppose that $p :: u = q :: w.$
   2. $\mathrm{first}(p :: u, p) = \mathrm{first}(q :: w, p) \curlywedge \mathrm{tail}(p :: u) = \mathrm{tail}(q :: w)$ [equality and conjunctions, from the supposition 2.1].
   3. $\mathrm{first}(p :: u, p) = p \curlywedge \mathrm{first}(q :: w, p) = q$ [definition of $\mathrm{first},$ twice].
   4. $\mathrm{tail}(p :: u) = u \curlywedge \mathrm{tail}(q :: w) = w$ [definition of $\mathrm{tail},$ twice].
   5. $p = q \curlywedge u = w$ [equality and conjunctions, from 2.2, 2.3 and 2.4].
   6. $p :: u = q :: w \Rightarrow p = q \curlywedge u = w$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $p = q \curlywedge u = w.$
   2. $p :: u = q :: w$ [equality, from the supposition 3.1].
   3. $p = q \curlywedge u = w \Rightarrow p :: u = q :: w$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
4. $p :: u = q :: w \Leftrightarrow p = q \curlywedge u = w$ [conjunctions, from 2.6 and 3.3].
5. $\bigwedge p \bigwedge q \bigwedge u \bigwedge w\ (p :: u = q :: w \Leftrightarrow p = q \curlywedge u = w)$ [by $\bigwedge$ introduction, announced in 1]. ∎

### 1.3.3 Induction on lists

**Lemma 1.B (Induction on lists).**

*Letters:* $K,$ a kind of §1.1.1.3; $P(s),$ a property of lists of $K.$

*Instance:* In the proof of Lemma 1.C, $P(s)$ is $\mathrm{back}(\mathrm{tup}(s)) = s.$

*Statement:* $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s),$ where $p$ is of the kind $K.$

*Idea.* A list is also a tuple. So we go through all tuples $u,$ and prove $P(s)$ for the lists $s$ that
are $u.$

*Proof.* By Induction on tuples, where $Q(u)$ is
$\bigwedge s\ (\mathrm{tup}(s) = u \Rightarrow P(s)).$ The letters $u,$ $t$ and $q$ are chosen so that
they are not free in $P(s).$

1. Suppose that $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)).$
2. *Base.*
   1. Let $s$ be any list of $K,$ and suppose that $\mathrm{tup}(s) = \varepsilon.$
   2. $s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t$ [Forms of lists (§1.3.1)].
   3. Case: $s = \varepsilon.$
      1. $P(\varepsilon)$ [conjunctions, from the supposition 1].
      2. $P(s)$ [equality, from 2.3.1 and the case 2.3].
   4. Case: $\bigvee p \bigvee t\ s = p :: t.$ Take such $p$ and $t.$
      1. $\mathrm{tup}(p :: t) = \hat p :: \mathrm{tup}(t)$ [Lists as tuples (§1.3.1)].
      2. $\hat p :: \mathrm{tup}(t) = \varepsilon$ [equality, from 2.4.1, the choice in 2.4 and the supposition 2.1].
      3. $\hat p :: \mathrm{tup}(t) \ne \varepsilon$ [Lemma 1.A, part 1].
      4. $\sharp$ [by $\Rightarrow$ elimination, from 2.4.3 and 2.4.2].
      5. $P(s)$ [by $\sharp$ elimination, from 2.4.4].
      6. $P(s)$ [by $\bigvee$ elimination, twice, which ends the choice in 2.4, from 2.4.5. The letters $p$ and $t$ are not free in this statement].
   5. $P(s)$ [by $\curlyvee$ elimination on 2.2. Both cases end with this statement: 2.3.2 and 2.4.6].
   6. $\mathrm{tup}(s) = \varepsilon \Rightarrow P(s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   7. $Q(\varepsilon)$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Step.*
   1. Let $q$ be any object and $u$ any tuple, and suppose that $Q(u)$ (the induction hypothesis).
   2. Let $s$ be any list of $K,$ and suppose that $\mathrm{tup}(s) = q :: u.$
   3. $s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t$ [Forms of lists (§1.3.1)].
   4. Case: $s = \varepsilon.$
      1. $\mathrm{tup}(\varepsilon) = \varepsilon$ [Lists as tuples (§1.3.1)].
      2. $q :: u = \varepsilon$ [equality, from 3.4.1, the case 3.4 and the supposition 3.2].
      3. $q :: u \ne \varepsilon$ [Lemma 1.A, part 1].
      4. $\sharp$ [by $\Rightarrow$ elimination, from 3.4.3 and 3.4.2].
      5. $P(s)$ [by $\sharp$ elimination, from 3.4.4].
   5. Case: $\bigvee p \bigvee t\ s = p :: t.$ Take such $p$ and $t.$
      1. $\mathrm{tup}(p :: t) = \hat p :: \mathrm{tup}(t)$ [Lists as tuples (§1.3.1)].
      2. $\hat p :: \mathrm{tup}(t) = q :: u$ [equality, from 3.5.1, the choice in 3.5 and the supposition 3.2].
      3. $\mathrm{tup}(t) = u$ [Lemma 1.A, part 2, and conjunctions, from 3.5.2].
      4. $\mathrm{tup}(t) = u \Rightarrow P(t)$ [by $\bigwedge$ elimination, from the supposition 3.1, with $t$ for $s$].
      5. $P(t)$ [by $\Rightarrow$ elimination, from 3.5.4 and 3.5.3].
      6. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [conjunctions, from the supposition 1].
      7. $P(t) \Rightarrow P(p :: t)$ [by $\bigwedge$ elimination, twice, from 3.5.6, with $p$ for $p$ and $t$ for $s$].
      8. $P(p :: t)$ [by $\Rightarrow$ elimination, from 3.5.7 and 3.5.5].
      9. $P(s)$ [equality, from 3.5.8 and the choice in 3.5].
      10. $P(s)$ [by $\bigvee$ elimination, twice, which ends the choice in 3.5, from 3.5.9. The letters $p$ and $t$ are not free in this statement].
   6. $P(s)$ [by $\curlyvee$ elimination on 3.3. Both cases end with this statement: 3.4.5 and 3.5.10].
   7. $\mathrm{tup}(s) = q :: u \Rightarrow P(s)$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   8. $Q(q :: u)$ [by $\bigwedge$ introduction, announced in 3.2].
   9. $Q(u) \Rightarrow Q(q :: u)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   10. $\bigwedge q \bigwedge u\ (Q(u) \Rightarrow Q(q :: u))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge u\ Q(u)$ [Induction on tuples (§1.3.1), from 2.7 and 3.10].
5. Let $s$ be any list of $K.$
6. $\mathrm{tup}(s) = \mathrm{tup}(s) \Rightarrow P(s)$ [by $\bigwedge$ elimination, twice, from 4, with $\mathrm{tup}(s)$ for $u$].
7. $\mathrm{tup}(s) = \mathrm{tup}(s)$ [equality].
8. $P(s)$ [by $\Rightarrow$ elimination, from 6 and 7].
9. $\bigwedge s\ P(s)$ [by $\bigwedge$ introduction, announced in 5].
10. $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s)$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

### 1.3.4 From objects back to a kind

**Definition (back).** For each $K,$ there is a function $\mathrm{back}$ from objects to
$K.$ It gives $p$ back from $\hat p,$ and has a fixed value for all objects that do not come from $K.$
For each $K,$ there is also a function $\mathrm{back}$ from tuples to lists of $K.$ They are defined in
the order in which the kinds are formed. Here, $p$ is of the kind object, and $q$ is a symbol:

| Function | Defining equations |
|---|---|
| from objects to number, by cases | $\mathrm{back}(\mathrm{obj}(k)) = k,$ $\mathrm{back}(\mathrm{obj}(q)) = 0,$ $\mathrm{back}(\mathrm{obj}(u)) = 0$ |
| from objects to symbol, by cases | $\mathrm{back}(\mathrm{obj}(k)) = \lambda,$ $\mathrm{back}(\mathrm{obj}(q)) = q,$ $\mathrm{back}(\mathrm{obj}(u)) = \lambda$ |
| from tuples to list of $K,$ by recursion | $\mathrm{back}(\varepsilon) = \varepsilon,$ $\mathrm{back}(p :: u) = \mathrm{back}(p) :: \mathrm{back}(u)$ |
| from objects to list of $K,$ by cases | $\mathrm{back}(\mathrm{obj}(k)) = \varepsilon,$ $\mathrm{back}(\mathrm{obj}(q)) = \varepsilon,$ $\mathrm{back}(\mathrm{obj}(u)) = \mathrm{back}(u)$ |

In the third row, $\mathrm{back}(p)$ is the function from objects to $K.$ It is an earlier function,
because $K$ is formed before list of $K.$ In the last row, $\mathrm{back}(u)$ is the function of the
third row.

**Lemma 1.C (back).** For each $K,$ each $p$ of the kind $K,$ and each list $s$ of $K$:

1. $\mathrm{back}(\hat p) = p.$
2. $\mathrm{back}(\mathrm{tup}(s)) = s.$

*Proof.* We go through the kinds of §1.1.1.3 in the order in which they are formed. For each $K,$ part 1 is
proved first, and part 2 from it.

*Part 1 for number and symbol.* $\hat p$ is $\mathrm{obj}(p).$ So $\mathrm{back}(\hat p) = p$ is one of the
defining equations.

*Part 1 for a list of* $K,$ if both parts are proved for $K.$ $\hat p$ is
$\mathrm{obj}(\mathrm{tup}(p)).$ So $\mathrm{back}(\hat p)$ is $\mathrm{back}(\mathrm{tup}(p))$
[definition of $\mathrm{back},$ last row], and this is $p$ [part 2 for $K,$ with $p$ for $s$].

*Part 2 for* $K,$ if part 1 is proved for $K.$ By Induction on lists, where $P(s)$ is
$\mathrm{back}(\mathrm{tup}(s)) = s.$

1. *Base.*
   1. $\mathrm{tup}(\varepsilon) = \varepsilon$ [Lists as tuples (§1.3.1)].
   2. $\mathrm{back}(\varepsilon) = \varepsilon$ [definition of $\mathrm{back}$].
   3. $\mathrm{back}(\mathrm{tup}(\varepsilon)) = \varepsilon$ [equality, from 1.1 and 1.2].
2. *Step.*
   1. Let $p$ be any object of the kind $K$ and $s$ any list of $K,$ and suppose that $\mathrm{back}(\mathrm{tup}(s)) = s$ (the induction hypothesis).
   2. $\mathrm{tup}(p :: s) = \hat p :: \mathrm{tup}(s)$ [Lists as tuples (§1.3.1)].
   3. $\mathrm{back}(\hat p :: \mathrm{tup}(s)) = \mathrm{back}(\hat p) :: \mathrm{back}(\mathrm{tup}(s))$ [definition of $\mathrm{back}$].
   4. $\mathrm{back}(\hat p) = p$ [part 1 for $K$].
   5. $\mathrm{back}(\mathrm{tup}(p :: s)) = p :: s$ [equality, from 2.2, 2.3, 2.4 and the supposition 2.1].
   6. $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   7. $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, announced in 2.1].
3. $\bigwedge s\ P(s)$ [Lemma 1.B, from 1.3 and 2.7]. ∎

### 1.3.5 Recursion on lists

**Lemma 1.D (recursion on lists).** Let $F(\varepsilon, r) = X$ and $F(p :: s, r) = Y$ be two equations
that fulfill the conditions for a definition by recursion on the list $s$ (§1.1.3.4). Here, $r$ stands
for the other arguments, and can stand for several objects or for none. Then a function $F$ can be
defined, without recursion on lists, for which both equations are proved.

*Remark.* The recursion argument is written first here. If it stands at another place, the proof is the
same. A definition by cases on a list is the special case in which $Y$ contains no recursive call.

*Idea.* We define a function $G$ by recursion on tuples that does for $\mathrm{tup}(s)$ what $F$ is to do
for $s.$ In the equation for $F(p :: s, r),$ $p$ is of the kind $K,$ and $s$ is a list of $K.$ In a
recursion on tuples, we have instead a $q$ of the kind object and a tuple $u.$ So we use
$\mathrm{back}(q)$ and $\mathrm{back}(u)$ in place of $p$ and $s.$

*Definition of* $G$ *and* $F.$ Let $q$ be a letter for objects of the kind object, and $u$ a letter for
tuples, which are not in $X,$ $Y$ and $r.$ Let $Y'$ be $Y$ with these changes:

- Each recursive call $F(s, L)$ becomes $G(u, L').$ Here, $L'$ is $L$ with the next two changes.
- Everywhere else, $\mathrm{back}(q)$ stands in place of $p,$
- and $\mathrm{back}(u)$ in place of $s.$

$G$ is defined by recursion on a tuple, and then $F$ by an explicit definition:

$$G(\varepsilon, r) = X \qquad\qquad G(q :: u, r) = Y'$$

$$F(s, r) = G(\mathrm{tup}(s), r)$$

The conditions of §1.1.3.4 are fulfilled for $G.$ $\mathrm{back}(q)$ has the kind $K,$ and
$\mathrm{back}(u)$ the kind list of $K,$ so $Y'$ is a term of the same kind as $Y.$ In each recursive call
of $G,$ the recursion argument is the letter $u.$ The other arguments do not contain $G,$ because those
in $Y$ do not contain $F.$

*Comparing* $Y'$ *with* $Y.$ Let $Y''$ be $Y'[\hat p/q][\mathrm{tup}(s)/u].$ Then $Y''$ is equal to
$Y.$ The reason is that they differ only in three things:

- $Y''$ has $\mathrm{back}(\hat p)$ where $Y$ has $p.$ These are equal [Lemma 1.C, part 1].
- $Y''$ has $\mathrm{back}(\mathrm{tup}(s))$ where $Y$ has $s,$ outside the recursion arguments. These are equal [Lemma 1.C, part 2].
- $Y''$ has $G(\mathrm{tup}(s), L'')$ where $Y$ has $F(s, L).$ Here, the components of $L''$ and $L$ differ only in the first two things, and so are equal. And $G(\mathrm{tup}(s), L)$ is equal to $F(s, L)$ [definition of $F$].

*Proof of the first equation.*

1. $F(\varepsilon, r) = G(\mathrm{tup}(\varepsilon), r)$ [definition of $F$].
2. $\mathrm{tup}(\varepsilon) = \varepsilon$ [Lists as tuples (§1.3.1)].
3. $G(\varepsilon, r) = X$ [definition of $G$].
4. $F(\varepsilon, r) = X$ [equality, from 1, 2 and 3]. ∎

*Proof of the second equation.*

1. $F(p :: s, r) = G(\mathrm{tup}(p :: s), r)$ [definition of $F$].
2. $\mathrm{tup}(p :: s) = \hat p :: \mathrm{tup}(s)$ [Lists as tuples (§1.3.1)].
3. $G(\hat p :: \mathrm{tup}(s), r) = Y''$ [definition of $G$].
4. $Y'' = Y$ [equality, as shown above].
5. $F(p :: s, r) = Y$ [equality, from 1, 2, 3 and 4]. ∎

**Example.** The *length* of a list (Definition 1.14) has the equations $|\varepsilon| = 0$ and
$|p :: s| = |s|\texttt{+1}.$ Here, $G(\varepsilon) = 0$ and $G(q :: u) = G(u)\texttt{+1},$ and $|s|$ is
$G(\mathrm{tup}(s)).$ So
$|2 :: \varepsilon| = G(\mathrm{obj}(2) :: \varepsilon) = G(\varepsilon)\texttt{+1} = 0\texttt{+1} = 1.$

**The end of the extension.** Induction on lists and recursion on lists are now proved in the form in which
§1.1 states them. From here on, the language is again that of §1.1: the kinds are number, symbol and list of
$K.$ The kinds tuple and object, and the functions $\mathrm{obj},$ $\mathrm{tup},$ $\mathrm{back}$ and
$\mathrm{filled},$ are not used in any other section.

## What else would change

- **Chapter 0.** §0.2 introduces marks and symbols. §0.5.2 speaks of forming and comparing tuples instead of lists. §0.5.3 says that signs, numbers and tuples are given, and that the language of the Description is described with their help. In the table of §0.4.3, the rows *function* and *induction* are adapted.
- **Chapter 1.** [Signs (§1.1)] becomes [Symbols (§1.1)]. In §1.2, the notation is called marks. The present sections 1.3 to 1.5 become 1.4 to 1.6. In the section on lists, *What is given* points to §1.1.1.3.
- **Chapters 2 to 4.** *Sign* becomes *symbol* where a sign of $\mathbf T$ is meant. In Lemma 2.3, $L$ is a tuple of terms that fits the rest of the domain. The numbers of cited sections and lemmas change.
- **Style rules and notes.** The words *sign*, *mark* and *symbol*, and the reasons for this foundation, are added.
