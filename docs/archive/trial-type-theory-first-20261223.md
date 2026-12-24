# Trial: a type theory built from signs

Written on 2026-12-23. This is part 1 of the trial that
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md), §9, describes:
chapters 1 to 3 of the proposed book in miniature. It can be compared with §0.1 to §0.3 of the
earlier chapter 0, which is on the branch `metatheory`. It follows
[style-rules-type-first.md](style-rules-type-first.md). It has not been reviewed by an independent
reader.

- *Chapter 1* is in a file of its own,
  [trial-type-theory-first-ch1-20261223.md](trial-type-theory-first-ch1-20261223.md). It says what
  is taken as given, and proves what the other chapters need about numbers and lists.
- *Chapters 2 and 3* follow here.
- *Notes on the trial*, at the end, say what is left out, what was checked and how, and what the
  trial has shown. They do not belong to the proposed book.

# Chapter 2. Expressions

Chapters 2 and 3 describe a theory called $\mathbf T.$ It is the only theory that the book builds
directly from signs. Other theories, such as first-order logic and set theory, are defined later
inside $\mathbf T.$ Then $\mathbf T$ speaks about their formulas and proofs, and is used to prove
statements about them.

The description of $\mathbf T$ has two parts:

- *What can be written.* Whatever $\mathbf T$ speaks about is written as a string of signs of a
  certain kind, an *expression* (Definition 2.1). This is the subject of chapter 2.
- *What can be concluded.* $\mathbf T$ has ***rules***. Each rule allows a certain kind of step in a
  proof. For example, one rule says: if we have that $a$ is equal to $b,$ we may conclude that $b$
  is equal to $a.$ The rules are the subject of chapter 3.

To state the rules, we need two operations on what is written: *renaming* (Definition 2.4) and
*substitution* (Definition 2.5). So they are defined in this chapter. It has seven sections:

- *What the theory speaks about* (§2.1);
- *The signs* (§2.2);
- *The forms of expressions* (§2.3);
- *Unique reading* (§2.4), on why each of them has only one form, and on recursion on expressions;
- *Abbreviations* (§2.5);
- *Free and bound variables* (§2.6);
- *Substitution* (§2.7).

## 2.1 What the theory speaks about

This section says what the theory is meant to be about. It helps to understand the definitions and
rules that follow. But neither they nor any proof uses it.

**Types and elements.** $\mathbf T$ speaks about ***types*** and their ***elements***. Each element
is an element of a type. In this trial, there are two kinds of types. They are described next.

**Universes.** Types are themselves elements of types. A type whose elements are types is called a
***universe***. There is one universe for each natural number: $\mathsf U_0,$ $\mathsf U_1,$
$\mathsf U_2$ and so on. Each of them is an element of the next: $\mathsf U_0$ is an element of
$\mathsf U_1,$ and so on.

**Functions.** Let $A$ and $B$ be types. A ***function*** from $A$ to $B$ gives an element of $B$
for each element of $A.$ The element of $A$ is called the ***argument***, and what the function
gives for it is called its ***value*** for this argument. The functions from $A$ to $B$ are the
elements of a type, called a ***function type***.

**Dependent functions.** The type of the value may be different for different arguments. For
example, there is a function that takes each type $A$ in $\mathsf U_0$ to the function from $A$ to
$A$ whose value is always its argument. Its value for $A$ is a function from $A$ to $A,$ so the type
of the value depends on $A.$ The functions whose values have such types are also the elements of a
function type.

## 2.2 The signs

The following signs are used to write *expressions* (Definition 2.1). $\mathbf T$ also uses four
signs that do not occur there: the comma, $\vdash,$ $\equiv$ and $\mathsf{ctx}.$
These four are introduced in §3.1.

| Signs | Name | Used for |
|---|---|---|
| $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ | ***variables*** | They stand for any element of a type. |
| $\mathsf U_0, \mathsf U_1, \mathsf U_2, \dots$ | ***universe signs*** | They stand for the universes. |
| $\lambda$ | lambda | It is used to write functions. |
| $\Pi$ | pi | It is used to write function types. |
| $($ and $),$ the colon, and the dot | ***punctuation*** | They show what belongs together. |

Each variable and each universe sign, with its number, is a single sign (§1.1).

**Schematic letters.** From here on, the letters in the left column of this table range over the
things in the right column. A letter with a prime or an index, such as $b'$ or $A_1,$ ranges over
the same things as the letter itself.

| Letters | Range over |
|---|---|
| $x, y, z$ | variables |
| $a, b, c, d, f, g$ and $A, B, C$ | *expressions* (Definition 2.1) |
| $p, q$ | signs |
| $r, s, t, u$ | strings of signs |
| $i, j, k, l$ | natural numbers |

A small letter and its capital, such as $a$ and $A,$ are two different letters. We use $A,$ $B$ and
$C$ where something is meant to stand for a type. This only helps the reader. In the definitions and
rules, each letter may stand for anything in its row of the table, so $a$ may also stand for a type,
and $A$ for something that is not a type. Why there are no separate letters for types is explained
at the end of §2.3.

Different letters may stand for the same thing. Where they must stand for different things, this is
said.

## 2.3 The forms of expressions

**Definition 2.1 (expression).** The ***expressions*** are defined inductively (Definition 1.7). A
string of signs is an expression if it has one of the five forms in the table. Here $x$ is any
variable, $i$ any number, and $a,$ $b,$ $A$ and $B$ are expressions.

| Form | Name | Stands for |
|---|---|---|
| $x$ | variable | any element of a type |
| $\mathsf U_i$ | universe sign | the universe with the number $i$ |
| $(a\ b)$ | ***application*** | the value of the function $a$ for the argument $b$ |
| $(\lambda x : A.\ b)$ | ***abstraction*** | the function whose value for each element $x$ of $A$ is $b$ |
| $(\Pi x : A.\ B)$ | function type | the type of the functions whose value for each element $x$ of $A$ is an element of $B$ |

The expressions $a$ and $b,$ $A$ and $b,$ and $A$ and $B$ in the last three forms are called the
***direct parts*** of the whole expression. The spaces are not signs. They only make expressions
easier to read.

**Example.** $(\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0)$ is an expression:

1. $\mathsf U_0$ is an expression, because it is a universe sign.
2. $\mathsf v_0$ is an expression, because it is a variable.
3. So $(\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0)$ has the form $(\lambda x : A.\ b),$ where $x$ is $\mathsf v_0,$ $A$ is the expression of step 1, and $b$ is the expression of step 2.

It is an abstraction, and consists of eight signs. It stands for the function that gives each type
in $\mathsf U_0$ itself as its value.

**Example.** The expression in the last row of this table is built with all five forms. Each row
uses only expressions from the rows above it:

| Row | Expression | Form | Direct parts |
|---|---|---|---|
| 1 | $\mathsf U_0$ | $\mathsf U_i,$ where $i$ is 0 | none |
| 2 | $\mathsf v_0$ | $x$ | none |
| 3 | $\mathsf v_1$ | $x$ | none |
| 4 | $(\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)$ | $(\lambda x : A.\ b),$ where $x$ is $\mathsf v_1$ | rows 1 and 3 |
| 5 | $((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0)$ | $(a\ b)$ | rows 4 and 2 |
| 6 | $(\Pi \mathsf v_0 : \mathsf U_0.\ ((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0))$ | $(\Pi x : A.\ B),$ where $x$ is $\mathsf v_0$ | rows 1 and 5 |

**Example.** $\mathsf v_0\ \mathsf v_1$ is not an expression. It has two signs, but a variable and a
universe sign are single signs. And it does not begin with a parenthesis, as the other three forms
do.

**Example.** $(\mathsf v_0)$ is not an expression either. It begins with a parenthesis, so only the
last three forms are possible. The second sign is neither $\lambda$ nor $\Pi,$ so it would have to
be an application. But an application has two expressions between its parentheses, and here there is
only one sign.

**Types are written as expressions.** There is no separate kind of strings of signs for types. Some
expressions stand for types, such as $\mathsf U_0.$ Others stand for elements that are not types,
such as the function in the first example. The form of an expression does not always show which of
the two is the case. For example, a variable can stand for a type or for a function, depending on
what is said about it in a *context* (Definition 3.1). The rules of chapter 3 settle this: $A$
stands for a type if they allow us to conclude that $A$ is an element of a universe.

When we speak of the type $A,$ we mean the type for which the expression $A$ stands. In the same
way, the element $a$ is the element for which the expression $a$ stands.

**Remark.** An expression need not stand for anything. For example, $(\mathsf U_0\ \mathsf U_0)$ is
an expression, but $\mathsf U_0$ is not a function.

## 2.4 Unique reading

This section shows that an expression has only one form, with only one choice of direct parts (Lemma
2.2). It follows that operations on expressions can be defined by one clause for each form (Lemma
2.3). For both, we use two operations that read a direct part from a string of signs. They go
through the string from the front, and count how many parentheses are open.

**Definition 2.2 (part and rest).** For a sign $p$ and a number $k,$ let $\mathrm{open}(p, k)$ be
$k + 1$ if $p$ is $(,$ $\mathrm{pred}(k)$ if $p$ is $),$ and $k$ otherwise. Here $\mathrm{pred}(0)$
is 0, and $\mathrm{pred}(k + 1)$ is $k.$ The operations $\mathrm{part}$ and $\mathrm{rest}$ are
defined by recursion on lists. $\mathrm{part}(\varepsilon, k)$ and $\mathrm{rest}(\varepsilon, k)$
are $\varepsilon.$ For $p\ s,$ let $k'$ be $\mathrm{open}(p, k)$:

| | if $k'$ is 0 | if $k'$ is not 0 |
|---|---|---|
| $\mathrm{part}(p\ s, k)$ | $p$ | $p\ \mathrm{part}(s, k')$ |
| $\mathrm{rest}(p\ s, k)$ | $s$ | $\mathrm{rest}(s, k')$ |

**Example.** Let $s$ be $(\ \mathsf v_0\ \mathsf v_1\ )\ \mathsf v_2\ ).$ Then
$\mathrm{part}(s, 0)$ is $(\ \mathsf v_0\ \mathsf v_1\ ),$ and $\mathrm{rest}(s, 0)$ is
$\mathsf v_2\ ).$ For the first four signs of $s,$ the number $k'$ is 1, 1, 1 and 0.

**Lemma 2.1 (reading a direct part).** Let $a$ be an expression, $t$ a string of signs, and $k$ a
number.

1. $\mathrm{part}(a\ t, 0)$ is $a,$ and $\mathrm{rest}(a\ t, 0)$ is $t.$
2. $\mathrm{part}(a\ t, k + 1)$ is $a\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}(a\ t, k + 1)$ is $\mathrm{rest}(t, k + 1).$

*Proof.*

1. Let $p$ be a sign other than the parentheses. Then the lemma is true with $p$ for $a$ [Definition 2.2, because $\mathrm{open}(p, k)$ is $k$ for every $k$].
2. We prove the lemma by induction on expressions (Lemma 1.14, part 3), for all $t$ and $k.$ There is one case for each form in Definition 2.1:
   1. Case: $a$ is a variable or a universe sign. Then the lemma is true for $a$ [from 1].
   2. Case: $a$ is $(b\ c).$ The induction hypothesis is that the lemma is true for $b$ and $c.$ Let $l$ be any number.
      1. $\mathrm{part}(a\ t, l)$ is $(\ \mathrm{part}(b\ c\ )\ t, l + 1)$ [Definition 2.2].
      2. This is $(\ b\ c\ \mathrm{part}(\ )\ t, l + 1)$ [induction hypothesis, part 2, for $b$ and then for $c$].
      3. $\mathrm{rest}(a\ t, l)$ is $\mathrm{rest}(\ )\ t, l + 1)$ [Definition 2.2, and induction hypothesis, part 2, for $b$ and then for $c$].
      4. $\mathrm{open}$ gives $l$ for the closing parenthesis and $l + 1$ [Definition 2.2].
      5. Case: $l$ is 0. Then $\mathrm{part}(a\ t, 0)$ is $(\ b\ c\ ),$ which is $a,$ and $\mathrm{rest}(a\ t, 0)$ is $t$ [Definition 2.2, from 2.2.2, 2.2.3 and 2.2.4]. This is part 1 for $a.$
      6. Case: $l$ is $k + 1.$ Then $\mathrm{part}(a\ t, k + 1)$ is $(\ b\ c\ )\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}(a\ t, k + 1)$ is $\mathrm{rest}(t, k + 1)$ [Definition 2.2, from 2.2.2, 2.2.3 and 2.2.4]. This is part 2 for $a.$
   3. Case: $a$ is $(\lambda x : A.\ b).$ The steps are those of case 2.2, with $\lambda\ x : A.\ b$ for $b\ c.$ In steps 2.2.2 and 2.2.3, part 2 is used for $\lambda,$ $x,$ the colon, $A,$ the dot and $b,$ one after the other [step 1 for the signs, and the induction hypothesis for $A$ and $b$].
   4. Case: $a$ is $(\Pi x : A.\ B).$ The steps are those of case 2.3, with $\Pi$ for $\lambda$ and $B$ for $b.$ ∎

**Lemma 2.2 (unique reading).**

1. If $a\ t$ is $a'\ t',$ where $a$ and $a'$ are expressions, then $a$ is $a',$ and $t$ is $t'.$
2. Every expression has only one of the five forms in Definition 2.1. And there is only one choice of the variable $x,$ of the number $i$ and of the direct parts.

*Proof.*

1. Part 1. $a$ is $\mathrm{part}(a\ t, 0),$ and $a'$ is $\mathrm{part}(a'\ t', 0)$ [Lemma 2.1, part 1]. Both are the same [supposition]. With $\mathrm{rest}$ for $\mathrm{part},$ this shows that $t$ is $t'.$
2. Part 2. Let $c$ be an expression.
   1. $c$ is a variable, a universe sign, or $(\ t$ for some $t$ [Definition 2.1 and Lemma 1.14, part 2]. Only one of the three is the case, and there is only one choice of $x,$ $i$ or $t$ [Splitting and Signs (§1.1)].
   2. Case: $c$ is $(\ t.$ If $c$ is an abstraction, then $t$ begins with $\lambda.$ If it is a function type, $t$ begins with $\Pi.$ If it is an application, $t$ begins with a variable, a universe sign or an opening parenthesis [from 2.1, for the first direct part]. So $c$ has only one of these forms [Splitting (§1.1)].
   3. Case: $c$ is $(a\ b)$ and also $(a'\ b').$
      1. $a\ b\ )$ is $a'\ b'\ )$ [Splitting (§1.1)].
      2. $a$ is $a',$ and $b\ )$ is $b'\ )$ [part 1].
      3. $b$ is $b'$ [part 1, from 2.3.2].
   4. Case: $c$ is $(\lambda x : A.\ b)$ and also $(\lambda x' : A'.\ b').$
      1. $x$ is $x',$ and $A.\ b\ )$ is $A'.\ b'\ )$ [Splitting (§1.1), used four times].
      2. $A$ is $A',$ and $.\ b\ )$ is $.\ b'\ )$ [part 1].
      3. $b\ )$ is $b'\ )$ [Splitting (§1.1)]. So $b$ is $b'$ [part 1].
   5. Case: $c$ is a function type. The steps are those of case 2.4, with $\Pi$ for $\lambda,$ $B$ for $b$ and $B'$ for $b'.$ ∎

**Lemma 2.3 (recursion on expressions).** An operation $F$ on expressions can be defined by one
clause for each of the five forms. The clause for $c$ gives $F(c, r),$ where $r$ stands for finitely
many other objects. It may use operations of $r$ and of the variable $x,$ the number $i$ and the
direct parts of $c.$ It may also use values $F(d, r'),$ if $d$ and $r'$ are given by such
operations, and $d$ is shorter than $c.$ Then there is an operation $F$ that fulfills the clauses
for every expression $c.$

*Proof.* Let $\mathrm{tail}$ be as in the proof of Lemma 1.11, and let $\mathrm{head}$ be an
operation such that $\mathrm{head}(p\ s)$ is $p.$ On $\varepsilon,$ its value does not matter.

1. The form of $c$ is found by cases on the signs $\mathrm{head}(c)$ and $\mathrm{head}(\mathrm{tail}(c))$ [step 2 of the proof of Lemma 2.2].
2. The following operations give the direct parts of $c$ [Lemma 2.1, part 1]:
   1. Case: $c$ is $(a\ b).$ Let $t$ be $\mathrm{tail}(c),$ which is $a\ b\ ).$ Then $a$ is $\mathrm{part}(t, 0),$ and $b$ is $\mathrm{part}(\mathrm{rest}(t, 0), 0).$
   2. Case: $c$ is $(\lambda x : A.\ b)$ or $(\Pi x : A.\ b).$ With $\mathrm{tail},$ we get $x : A.\ b\ ),$ whose head is $x,$ and then the string $t,$ which is $A.\ b\ ).$ Then $A$ is $\mathrm{part}(t, 0),$ and $b$ is $\mathrm{part}(\mathrm{tail}(\mathrm{rest}(t, 0)), 0).$
3. So by cases on signs, all clauses together have the form of the second equation in Lemma 1.8, with $F$ for $f$ [from 1 and 2]. Where the clause for $c$ uses fewer values of $F$ than another one, we take $\varepsilon$ for the missing $d.$
4. The strings of signs $d$ are all shorter than $c$ [supposition, and $\varepsilon$ is shorter than $c$]. So Lemma 1.8 gives the operation $F.$ ∎

The direct parts of $c$ are shorter than $c$ [Lemma 1.9, part 5]. So a clause may use the values of
$F$ for them. We then say that $F$ is defined by ***recursion on expressions***. A decidable
property is defined in this way by giving its test.

## 2.5 Abbreviations

To make expressions easier to read, we allow four abbreviations. They belong to the description.
When we speak of an abbreviated expression, we mean the expression that it stands for.

1. *Outer parentheses.* The parentheses around a whole expression are omitted if it stands alone. They are also omitted around a direct part that stands between a colon and a dot, or after a dot.
2. *Several arguments.* $a\ b\ c$ stands for $((a\ b)\ c).$
3. *Arrows.* $(A \to B)$ stands for $(\Pi x : A.\ B),$ where $x$ is the first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that does not occur in $B$ (Lemma 1.13). In $A \to B,$ the parentheses of applications are omitted, and $A \to B \to C$ stands for $(A \to (B \to C)).$
4. *Names.* We may introduce a name for a particular expression, such as $\mathsf{id}$ in §3.3.

**What comes after a dot.** By the first abbreviation, what comes after a dot reaches as far to the
right as possible: to the end, or to the closing parenthesis whose opening one stands before the
dot.

| Written | Stands for | Does not stand for |
|---|---|---|
| $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_1\ \mathsf v_0$ | $(\lambda \mathsf v_0 : \mathsf U_0.\ (\mathsf v_1\ \mathsf v_0))$ | $((\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0)$ |
| $\mathsf v_0\ \mathsf v_1\ \mathsf v_2$ | $((\mathsf v_0\ \mathsf v_1)\ \mathsf v_2)$ | $(\mathsf v_0\ (\mathsf v_1\ \mathsf v_2))$ |
| $\mathsf v_0 \to \mathsf v_0$ | $(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)$ | $(\Pi \mathsf v_0 : \mathsf v_0.\ \mathsf v_0)$ |
| $\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0 \to \mathsf v_0$ | $(\Pi \mathsf v_0 : \mathsf U_0.\ (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0))$ | $((\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0) \to \mathsf v_0)$ |

**Use of the arrow.** In $A \to B,$ the type of the value does not depend on the argument, because
$x$ is not one of the signs of $B.$ So $A \to B$ stands for the type of the functions from $A$ to
$B.$

## 2.6 Free and bound variables

**Definition 2.3 (free).** Whether a variable $x$ is ***free in*** an expression is defined by
recursion on expressions:

1. $x$ is free in the variable $y$ if and only if $y$ is $x.$
2. $x$ is not free in $\mathsf U_i.$
3. $x$ is free in $(a\ b)$ if and only if it is free in $a$ or in $b.$
4. $x$ is free in $(\lambda y : A.\ b)$ if and only if it is free in $A,$ or $y$ is not $x$ and $x$ is free in $b.$
5. $x$ is free in $(\Pi y : A.\ B)$ if and only if it is free in $A,$ or $y$ is not $x$ and $x$ is free in $B.$

So it is decidable whether $x$ is free in an expression [Lemma 1.5, part 3].

In $(\lambda x : A.\ b)$ and $(\Pi x : A.\ b),$ we call $x$ the ***bound*** variable. It only shows
where the argument is used in $b.$ So $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ and
$\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1$ stand for the same function.

**Example.** $\mathsf v_0$ is free in $\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0,$ because it
is free in $A,$ which is $\mathsf v_0.$ It is not free in
$\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0.$

## 2.7 Substitution

**Definition 2.4 (renaming).** Let $z$ be a variable that does not occur in $b.$ The result
$b\langle z/y \rangle$ of ***renaming*** $y$ to $z$ in $b$ is defined by recursion on expressions.
Here, $\langle z/y \rangle$ applies only to the expression directly before it.

1. If $b$ is $y,$ then $b\langle z/y \rangle$ is $z.$ If $b$ is another variable or a universe sign, then $b\langle z/y \rangle$ is $b.$
2. $(d\ f)\langle z/y \rangle$ is $(d\langle z/y \rangle\ f\langle z/y \rangle).$
3. $(\lambda x : A.\ d)\langle z/y \rangle$ is $(\lambda x : A\langle z/y \rangle.\ d)$ if $x$ is $y,$ and $(\lambda x : A\langle z/y \rangle.\ d\langle z/y \rangle)$ if $x$ is not $y.$
4. For $(\Pi x : A.\ d),$ clause 3 holds with $\Pi$ in place of $\lambda.$

**Lemma 2.4 (renaming).** $b\langle z/y \rangle$ is an expression, and has the same length as $b.$

*Proof.* We use induction on expressions (Lemma 1.14, part 3). If $z$ does not occur in $b,$ then it
does not occur in the direct parts of $b$ [Lemma 1.12, part 1].

1. Case: $b$ is a variable or a universe sign. Then $b\langle z/y \rangle$ is $z$ or $b$ [Definition 2.4]. Both are expressions of length 1.
2. Case: $b$ is $(d\ f).$
   1. $d\langle z/y \rangle$ and $f\langle z/y \rangle$ are expressions, and have the same lengths as $d$ and $f$ [induction hypothesis].
   2. $b\langle z/y \rangle$ is $(d\langle z/y \rangle\ f\langle z/y \rangle)$ [Definition 2.4]. This is an expression [Definition 2.1, from 2.1].
   3. $b\langle z/y \rangle$ has the same length as $b$ [Lemma 1.9, part 3, from 2.1 and 2.2].
3. Case: $b$ is $(\lambda x : A.\ d).$
   1. $A\langle z/y \rangle$ and $d\langle z/y \rangle$ are expressions, and have the same lengths as $A$ and $d$ [induction hypothesis].
   2. $b\langle z/y \rangle$ is $(\lambda x : A\langle z/y \rangle.\ d)$ or $(\lambda x : A\langle z/y \rangle.\ d\langle z/y \rangle)$ [Definition 2.4]. Both are expressions [Definition 2.1, from 3.1].
   3. $b\langle z/y \rangle$ has the same length as $b$ [Lemma 1.9, part 3, from 3.1 and 3.2].
4. Case: $b$ is a function type. The steps are those of case 3, with $\Pi$ for $\lambda.$ ∎

**Definition 2.5 (substitution).** The result $a[c/x]$ of the ***substitution*** of an expression
$c$ for a variable $x$ in an expression $a$ is defined by the following clauses. Here, $[c/x]$
applies only to the expression directly before it.

1. If $x$ is not free in $a,$ then $a[c/x]$ is $a.$
2. $x[c/x]$ is $c.$
3. If $x$ is free in $(a\ b),$ then $(a\ b)[c/x]$ is $(a[c/x]\ b[c/x]).$
4. If $x$ is free in $(\lambda y : A.\ b),$ there are three cases:
   - If $y$ is $x,$ or $x$ is not free in $b,$ the result is $(\lambda y : A[c/x].\ b).$
   - Otherwise, if $y$ is not free in $c,$ the result is $(\lambda y : A[c/x].\ b[c/x]).$
   - Otherwise, the result is $(\lambda z : A[c/x].\ b'[c/x]).$ Here $z$ is the first of the
     variables $\mathsf v_0, \mathsf v_1, \dots$ that occurs neither in $b$ nor in $c,$ and $b'$ is
     $b\langle z/y \rangle.$
5. For $(\Pi y : A.\ b),$ clause 4 holds with $\Pi$ in place of $\lambda.$

In the third case of clause 4, $y$ is free in $c,$ and would become bound without the renaming.

This is a recursion on expressions [Lemma 2.3]:

- The cases are decidable [Definition 2.3 and Lemma 1.5].
- $z$ is $\mathsf v_k,$ where $k$ is $\mathrm{new}(b\ c)$ [Lemmas 1.13 and 1.12, part 1].
- The clauses use $[c/x]$ for direct parts of the expression, and for $b'.$ It has the same length
  as $b$ [Lemma 2.4], so it is also shorter than the expression.

**Example.** The table shows one substitution for each case that concerns $\lambda$ or $\Pi.$ In the
last row, $\mathsf v_1$ is free in the expression that is put for $\mathsf v_0.$ Without the
renaming, the result would be $\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1,$ in which it is
bound.

| Substitution | Result |
|---|---|
| $(\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0)[\mathsf U_0/\mathsf v_0]$ | $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ |
| $(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)[\mathsf v_2/\mathsf v_0]$ | $\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2$ |
| $(\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_0)[\mathsf v_1/\mathsf v_0]$ | $\lambda \mathsf v_2 : \mathsf U_0.\ \mathsf v_1$ |

**Remark.** Substitution can turn an arrow into a function type that is not an arrow. The second row
shows this: $\mathsf v_0 \to \mathsf v_0$ stands for $\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0.$
But $\mathsf v_2 \to \mathsf v_2$ stands for $\Pi \mathsf v_0 : \mathsf v_2.\ \mathsf v_2,$ and this
is not the result. The two differ only in the name of the bound variable, and the rule Renaming in
types (§3.2.4) connects them.

**Lemma 2.5 (substitution).** $a[c/x]$ is an expression.

*Proof.* We use induction on the length of $a$ (Lemma 1.7, part 2). The induction hypothesis is that
$d[c/x]$ is an expression if $d$ is an expression that is shorter than $a.$ The direct parts of $a$
are such expressions [Lemma 1.9, part 5]. There is one case for each clause of Definition 2.5:

1. Case: $x$ is not free in $a.$ Then $a[c/x]$ is $a$ [Definition 2.5].
2. Case: $a$ is $x.$ Then $a[c/x]$ is $c$ [Definition 2.5].
3. Case: $a$ is an application, and $x$ is free in $a.$ Then $a[c/x]$ is an application [induction hypothesis for its direct parts].
4. Case: $a$ is $(\lambda y : A.\ b),$ and $x$ is free in $a.$
   1. $A[c/x]$ and $b[c/x]$ are expressions [induction hypothesis].
   2. Where the clause uses $b',$ it is an expression, and has the same length as $b$ [Lemma 2.4]. So it is shorter than $a,$ and $b'[c/x]$ is an expression [induction hypothesis].
   3. $a[c/x]$ is $(\lambda y : A[c/x].\ b),$ $(\lambda y : A[c/x].\ b[c/x])$ or $(\lambda z : A[c/x].\ b'[c/x])$ [Definition 2.5]. Each is an expression [Definition 2.1, from 4.1 and 4.2].
5. Case: $a$ is a function type, and $x$ is free in $a.$ The steps are those of case 4, with $\Pi$ for $\lambda.$ ∎

# Chapter 3. Judgments and derivations

This chapter gives the rules of $\mathbf T.$ What they allow us to conclude is
written as *judgments* (Definition 3.2), for example that a certain expression is an element of a
certain type. It has four sections:

- *Contexts and judgments* (§3.1);
- *Derivations and rules* (§3.2), where a *derivation* is defined (Definition 3.3);
- *Example: the identity function* (§3.3);
- *Checking a derivation* (§3.4).

## 3.1 Contexts and judgments

**Definition 3.1 (context).** A ***declaration*** is a string of signs $x : A,$ where $x$ is a
variable and $A$ an expression. A ***context*** is a list of declarations with different variables.
We say that these variables are ***declared*** in the context.

The letters $\Gamma$ and $\Delta$ range over contexts. We write $\cdot$ for the empty context, and
$\Gamma, x : A$ for $\Gamma$ with the declaration $x : A$ added at the end. This is a context only
if $x$ is not declared in $\Gamma.$

A context says which variables may be used, and of which type the element is for which each of them
stands. A type may contain variables that are declared before it. For example, in the context
$\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0,$ the variable $\mathsf v_0$ stands for any
type in $\mathsf U_0,$ and $\mathsf v_1$ for any element of this type.

**Definition 3.2 (judgment).** A ***judgment*** has one of the three forms in the table. If $\Gamma$
is empty, nothing is written before $\vdash.$

| Judgment | Says that |
|---|---|
| $\Gamma\ \mathsf{ctx}$ | every expression after a colon in $\Gamma$ stands for a type |
| $\Gamma \vdash a : A$ | $a$ is an element of the type $A$ |
| $\Gamma \vdash a \equiv b : A$ | $a$ and $b$ are elements of the type $A,$ and are equal |

A judgment is a list of strings of signs: the declarations of $\Gamma,$ and then one more entry.
This last entry is $\mathsf{ctx},$ $\vdash a : A$ or $\vdash a \equiv b : A.$ We do not write a
comma before it. The signs $\mathsf{ctx},$ $\vdash$ and $\equiv$ are used only to write judgments.
The comma is used only to separate the declarations of a context, as in any list (§1.4). None of
these four signs occurs in an expression.

The last two judgments say this for all elements for which the variables declared in $\Gamma$ can
stand. What a judgment says helps to understand the rules, but is not used by them.

**Example.** The following judgment is step 6 in §3.3.1:

$$\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_1 : \mathsf v_0$$

It says: whatever type $\mathsf v_0$ in $\mathsf U_0$ and whatever element $\mathsf v_1$ of it are
given, $\mathsf v_1$ is an element of $\mathsf v_0.$

**Remark.** Whether something is a judgment depends only on how it is written. What it says need not
be correct. For example, $\vdash \mathsf U_1 : \mathsf U_0$ is a judgment, although $\mathsf U_1$ is
not meant to be an element of $\mathsf U_0.$

## 3.2 Derivations and rules

This section has four parts: *Contexts and variables* (§3.2.1), *Types* (§3.2.2), *Functions*
(§3.2.3), and *Equality* (§3.2.4).

**Definition 3.3 (derivation).** The ***derivable*** judgments are defined inductively (Definition
1.7) by the rules below. A construction for this definition is called a ***derivation***. It is
written as a list of numbered steps, and each step follows by a rule from earlier ones.

**How to read the rules.** The rules are given in four tables. Each row is one rule. For any choice
of what its letters stand for, the judgment in the last column follows from the judgments in the
second column, its ***premises***, if the other conditions there are fulfilled. The letter $J$
stands for $a : A$ or $a \equiv b : A,$ that is, for what comes after $\vdash$ in a judgment.
$J[c/x]$ is $J$ with the substitution $[c/x]$ carried out in each of its expressions.

### 3.2.1 Contexts and variables

| Rule | Premises | Conclusion |
|---|---|---|
| Empty context | none | $\cdot\ \mathsf{ctx}$ |
| Declaration | $\Gamma \vdash A : \mathsf U_i,$ and $x$ is not declared in $\Gamma$ | $\Gamma, x : A\ \mathsf{ctx}$ |
| Variable | $\Gamma\ \mathsf{ctx},$ and $x : A$ is in $\Gamma$ | $\Gamma \vdash x : A$ |
| Weakening | $\Gamma \vdash J$ and $\Delta\ \mathsf{ctx},$ and every declaration of $\Gamma$ is in $\Delta$ | $\Delta \vdash J$ |
| Substitution | $\Gamma, x : A \vdash J$ and $\Gamma \vdash c : A$ | $\Gamma \vdash J[c/x]$ |

- *Declaration* extends a context. The expression after the new colon has been shown to be an
  element of a universe, and so to stand for a type.
- *Weakening* says that what has been derived stays correct if more variables are declared.
- *Substitution* says that what has been derived for any element $x$ of $A$ is correct for $c.$

### 3.2.2 Types

| Rule | Premises | Conclusion |
|---|---|---|
| Universe | $\Gamma\ \mathsf{ctx}$ | $\Gamma \vdash \mathsf U_i : \mathsf U_{i+1}$ |
| Function type | $\Gamma \vdash A : \mathsf U_i$ and $\Gamma, x : A \vdash B : \mathsf U_j,$ where $k$ is $j$ if $i$ is smaller than $j,$ and $i$ otherwise | $\Gamma \vdash (\Pi x : A.\ B) : \mathsf U_k$ |
| Conversion | $\Gamma \vdash a : A$ and $\Gamma \vdash A \equiv B : \mathsf U_i$ | $\Gamma \vdash a : B$ |

- *Universe.* Each universe is an element of the next one, and not of itself. If there were also a
  rule for $\mathsf U_0 : \mathsf U_0,$ the type $\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ would
  have an element: a function that gives an element of every type in $\mathsf U_0.$ This is known as
  Girard's paradox. We do not prove it here.
- *Function type.* $k$ is the larger of $i$ and $j.$ So a function type belongs to a universe that
  is at least as high as those of its direct parts.
- *Conversion.* Different expressions can stand for the same type. For example, let
  $A$ be $(\lambda \mathsf v_0 : \mathsf U_1.\ \mathsf v_0)\ \mathsf U_0.$ The rule Computation
  (§3.2.3) gives $\vdash A \equiv \mathsf U_0 : \mathsf U_1.$ So every element of $A$ is an element
  of $\mathsf U_0.$

### 3.2.3 Functions

| Rule | Premises | Conclusion |
|---|---|---|
| Introduction | $\Gamma, x : A \vdash b : B$ | $\Gamma \vdash (\lambda x : A.\ b) : (\Pi x : A.\ B)$ |
| Elimination | $\Gamma \vdash f : (\Pi x : A.\ B)$ and $\Gamma \vdash a : A$ | $\Gamma \vdash (f\ a) : B[a/x]$ |
| Computation | $\Gamma, x : A \vdash b : B$ and $\Gamma \vdash a : A$ | $\Gamma \vdash ((\lambda x : A.\ b)\ a) \equiv b[a/x] : B[a/x]$ |
| Uniqueness | $\Gamma \vdash f : (\Pi x : A.\ B),$ and $x$ is not free in $f$ | $\Gamma \vdash f \equiv (\lambda x : A.\ (f\ x)) : (\Pi x : A.\ B)$ |

- *Introduction.* To define a function on $A,$ we give its value $b$ for any element $x$ of $A.$
- *Elimination.* A function can be applied to any element $a$ of $A.$ The type of the value is $B$
  with $a$ in place of $x.$ This is where the type of a value can depend on the argument.
- *Computation.* The value of the function $\lambda x : A.\ b$ for $a$ is $b$ with $a$ in place of
  $x.$
- *Uniqueness.* A function is determined by its values: $f$ is equal to the function whose value for
  each $x$ is $f\ x.$

### 3.2.4 Equality

| Rule | Premises | Conclusion |
|---|---|---|
| Reflexivity | $\Gamma \vdash a : A$ | $\Gamma \vdash a \equiv a : A$ |
| Symmetry | $\Gamma \vdash a \equiv b : A$ | $\Gamma \vdash b \equiv a : A$ |
| Transitivity | $\Gamma \vdash a \equiv b : A$ and $\Gamma \vdash b \equiv c : A$ | $\Gamma \vdash a \equiv c : A$ |
| Right side | $\Gamma \vdash a \equiv b : A$ | $\Gamma \vdash b : A$ |
| Conversion of equations | $\Gamma \vdash a \equiv b : A$ and $\Gamma \vdash A \equiv B : \mathsf U_i$ | $\Gamma \vdash a \equiv b : B$ |
| Renaming in functions | $\Gamma \vdash (\lambda x : A.\ b) : C,$ and $z$ is not a sign of $b$ | $\Gamma \vdash (\lambda x : A.\ b) \equiv (\lambda z : A.\ b\langle z/x \rangle) : C$ |
| Renaming in types | $\Gamma \vdash (\Pi x : A.\ B) : C,$ and $z$ is not a sign of $B$ | $\Gamma \vdash (\Pi x : A.\ B) \equiv (\Pi z : A.\ B\langle z/x \rangle) : C$ |
| Equal applications | $\Gamma \vdash f \equiv g : (\Pi x : A.\ B)$ and $\Gamma \vdash a \equiv b : A$ | $\Gamma \vdash (f\ a) \equiv (g\ b) : B[a/x]$ |
| Equal functions | $\Gamma \vdash A \equiv A' : \mathsf U_i$ and $\Gamma, x : A \vdash b \equiv b' : B$ | $\Gamma \vdash (\lambda x : A.\ b) \equiv (\lambda x : A'.\ b') : (\Pi x : A.\ B)$ |
| Equal function types | $\Gamma \vdash A \equiv A' : \mathsf U_i$ and $\Gamma, x : A \vdash B \equiv B' : \mathsf U_j,$ with $k$ as in the rule Function type | $\Gamma \vdash (\Pi x : A.\ B) \equiv (\Pi x : A'.\ B') : \mathsf U_k$ |

- *Right side.* The left side of an equation is an element of $A$ too: use Symmetry, and then Right
  side.
- *Renaming in functions* and *Renaming in types* say that the name of a bound variable does not
  matter.
- *The last three rules* allow us to compute in the direct parts of an expression.

## 3.3 Example: the identity function

This section has three parts: *The function and its type* (§3.3.1), *The type is a type* (§3.3.2),
and *Computing a value* (§3.3.3).

The function in the last example of §2.1 is called the ***identity function***. We write
$\mathsf{id}$ for the expression

$$\lambda \mathsf v_0 : \mathsf U_0.\ \lambda \mathsf v_1 : \mathsf v_0.\ \mathsf v_1$$

It takes a type $\mathsf v_0$ in $\mathsf U_0$ and an element $\mathsf v_1$ of this type, and gives
$\mathsf v_1.$ The three parts of this section form one derivation. Each step names its rule and the
earlier steps from which it follows.

### 3.3.1 The function and its type

1. $\cdot\ \mathsf{ctx}$ [Empty context].
2. $\vdash \mathsf U_0 : \mathsf U_1$ [Universe, from 1].
3. $\mathsf v_0 : \mathsf U_0\ \mathsf{ctx}$ [Declaration, from 2].
4. $\mathsf v_0 : \mathsf U_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 3].
5. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0\ \mathsf{ctx}$ [Declaration, from 4].
6. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_1 : \mathsf v_0$ [Variable, from 5].
7. $\mathsf v_0 : \mathsf U_0 \vdash (\lambda \mathsf v_1 : \mathsf v_0.\ \mathsf v_1) : (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)$ [Introduction, from 6].
8. $\vdash \mathsf{id} : (\Pi \mathsf v_0 : \mathsf U_0.\ \Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)$ [Introduction, from 7].

By §2.5, the type in step 8 can also be written
$\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0 \to \mathsf v_0.$

### 3.3.2 The type is a type

We show that the type of $\mathsf{id}$ is an element of $\mathsf U_1.$

9. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 5].
10. $\mathsf v_0 : \mathsf U_0 \vdash (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0) : \mathsf U_0$ [Function type, from 4 and 9].
11. $\vdash (\Pi \mathsf v_0 : \mathsf U_0.\ \Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0) : \mathsf U_1$ [Function type, from 2 and 10].

**Remark.** In step 11, the rule Function type gives $\mathsf U_1,$ and not $\mathsf U_0,$ because
$\mathsf U_0$ is an element of $\mathsf U_1$ (step 2). To apply $\mathsf{id}$ to its own type by the
rule Elimination, we would need this type to be an element of $\mathsf U_0.$

### 3.3.3 Computing a value

We show that $\mathsf{id}\ \mathsf v_2\ \mathsf v_3$ is equal to $\mathsf v_3$ by computation, if
$\mathsf v_3$ is an element of a type $\mathsf v_2$ in $\mathsf U_0.$ The context is
$\mathsf v_2 : \mathsf U_0, \mathsf v_3 : \mathsf v_2.$ In the steps from 14 on, $\Gamma$ stands for
it.

12. $\mathsf v_2 : \mathsf U_0\ \mathsf{ctx}$ [Declaration, from 2].
13. $\mathsf v_2 : \mathsf U_0 \vdash \mathsf v_2 : \mathsf U_0$ [Variable, from 12].
14. $\Gamma\ \mathsf{ctx}$ [Declaration, from 13].
15. $\Gamma \vdash \mathsf v_2 : \mathsf U_0$ [Variable, from 14].
16. $\Gamma \vdash \mathsf v_3 : \mathsf v_2$ [Variable, from 14].
17. $\Gamma \vdash \mathsf U_0 : \mathsf U_1$ [Universe, from 14].
18. $\Gamma, \mathsf v_0 : \mathsf U_0\ \mathsf{ctx}$ [Declaration, from 17].
19. $\Gamma, \mathsf v_0 : \mathsf U_0 \vdash (\lambda \mathsf v_1 : \mathsf v_0.\ \mathsf v_1) : (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)$ [Weakening, from 7 and 18].
20. $\Gamma \vdash \mathsf{id}\ \mathsf v_2 \equiv (\lambda \mathsf v_1 : \mathsf v_2.\ \mathsf v_1) : (\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2)$ [Computation, from 19 and 15].
21. $\Gamma, \mathsf v_1 : \mathsf v_2\ \mathsf{ctx}$ [Declaration, from 15].
22. $\Gamma, \mathsf v_1 : \mathsf v_2 \vdash \mathsf v_1 : \mathsf v_2$ [Variable, from 21].
23. $\Gamma \vdash (\lambda \mathsf v_1 : \mathsf v_2.\ \mathsf v_1)\ \mathsf v_3 \equiv \mathsf v_3 : \mathsf v_2$ [Computation, from 22 and 16].
24. $\Gamma \vdash \mathsf v_3 \equiv \mathsf v_3 : \mathsf v_2$ [Reflexivity, from 16].
25. $\Gamma \vdash \mathsf{id}\ \mathsf v_2\ \mathsf v_3 \equiv (\lambda \mathsf v_1 : \mathsf v_2.\ \mathsf v_1)\ \mathsf v_3 : \mathsf v_2$ [Equal applications, from 20 and 24].
26. $\Gamma \vdash \mathsf{id}\ \mathsf v_2\ \mathsf v_3 \equiv \mathsf v_3 : \mathsf v_2$ [Transitivity, from 25 and 23].

In words: step 20 computes the value of $\mathsf{id}$ for the type $\mathsf v_2,$ which is a
function, and step 23 computes the value of this function for $\mathsf v_3.$

## 3.4 Checking a derivation

To check one step of a derivation, we do the following:

1. We replace all abbreviations by the expressions for which they stand.
2. We find what each letter of the rule stands for. For this, we compare the premises and the conclusion of the rule with the earlier steps that are named and with the step itself. By Lemma 2.2, there is only one way to split an expression into its direct parts. By Lemma 1.10, there is only one way to split a judgment into its context and its last entry, and a context into its last declaration and the rest.
3. We carry out the substitutions and renamings that the rule contains. We see whether the results are the same strings of signs as those in the step (Lemma 1.11).
4. We check the other conditions of the rule, for example that a variable is not declared in $\Gamma.$

All of this is done by going through strings of signs and comparing them. It uses the definitions of
chapters 2 and 3, and nothing is taken as given for it except the six items of §1.1. What the
expressions stand for is never used.

**Example.** The table shows what the letters stand for in two steps of §3.3:

| | Step 8, by Introduction | Step 20, by Computation |
|---|---|---|
| $\Gamma$ | $\cdot$ | $\mathsf v_2 : \mathsf U_0, \mathsf v_3 : \mathsf v_2$ |
| $x$ | $\mathsf v_0$ | $\mathsf v_0$ |
| $A$ | $\mathsf U_0$ | $\mathsf U_0$ |
| $b$ | $\lambda \mathsf v_1 : \mathsf v_0.\ \mathsf v_1$ | $\lambda \mathsf v_1 : \mathsf v_0.\ \mathsf v_1$ |
| $B$ | $\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0$ | $\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0$ |
| $a$ | | $\mathsf v_2$ |
| $b[a/x]$ | | $\lambda \mathsf v_1 : \mathsf v_2.\ \mathsf v_1$ |
| $B[a/x]$ | | $\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2$ |

- *Step 8.* The premise of Introduction, with these letters, is step 7. The conclusion is step 8,
  since $\mathsf{id}$ stands for $\lambda x : A.\ b.$
- *Step 20.* The premises of Computation are steps 19 and 15. In both substitutions, the bound
  variable $\mathsf v_1$ is not free in $\mathsf v_2,$ so nothing is renamed. The conclusion is step
  20.

**Remark.** Checking a derivation is not the same as finding one. This chapter leaves
open whether it is decidable if a given judgment is derivable.

# Notes on the trial

**What is left out.** The trial has only universes and function types. Data types, equality as a
type and propositions as types would follow in chapters 4 to 6 of the proposed book. Also left out
are statements about all derivations, for example that $A$ stands for a type whenever
$\Gamma \vdash a : A$ is derivable. They would need proofs by induction on derivations.

**What was checked.** These checks were made by a program written for this trial, which is not part
of the repository. It reads the steps and tables from this text.

- All 26 steps of §3.3 follow by the rules that they name, from the steps that they name.
- The tables in §2.5, §2.7 and §3.4 are correct.
- Lean accepts proofs of Lemmas 1.2 to 1.4, 1.6 to 1.10, 1.12 and 1.14, of Lemma 2.1, and of part 1
  of Lemma 2.2. There, numbers, signs and lists are defined anew, so that no other facts about them
  are used. Lemma 1.8 was checked for one use of $f$ on the right side. Of Lemma 1.5, only the test
  for $j \le k$ was checked. The other lemmas were not checked in Lean.
- Lemmas 2.1 and 2.2 hold for 11523 small expressions.
- Substitution as in Definition 2.5 lets no free variable become bound. This was tested in 46272
  cases.
- Lean accepts the identity function with the type of step 8, and this type as an element of
  $\mathsf U_1.$ It also accepts the equation of step 26. Lean writes `Type` for $\mathsf U_0$ and
  `Type 1` for $\mathsf U_1.$

Tests on small cases do not replace the proofs.

**What the trial shows.**

- *The base is small and exactly described.* The proofs of chapters 1 to 3 rest on the six items of
  §1.1. In strength, this is Heyting arithmetic. Everything else is proved, so chapter 1 has 472
  lines, and §0.1 has 162.
- *The size is similar.* Chapters 2 and 3 have 605 lines. §0.2 and §0.3, which do the same for
  $\mathbf M,$ have 662. The comparison is rough: §0.2 and §0.3 explain more, and they contain
  derived rules, which are missing here.
- *The rules are heavier.* There are 22 rules, and 10 of them are about equality alone. In
  $\mathbf M,$ there are 17 rules, and two are about equality. But $\mathbf M$ also needs axioms and
  defining stipulations, which this trial does not have.
- *Written derivations are long.* It takes 26 steps to define the identity function and to compute
  one value. After chapter 3, the book would need a shorter way of writing them, or Lean.
- *The hardest place is substitution* (§2.7), because of the renaming. The earlier chapter 0 has the
  same difficulty with its quantifiers.
