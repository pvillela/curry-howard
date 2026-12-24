# Trial: a type theory built from signs

Written on 2026-12-23. This is part 1 of the trial that
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md), §9, describes:
chapters 1 to 3 of the proposed book in miniature. Chapter 0 was added on 2026-12-24. It can be
compared with sections 0.1 to 0.3 of the earlier book, which is on the branch `metatheory`. It
follows [style-rules-type-first.md](style-rules-type-first.md). It has not been reviewed by an
independent reader.

- *Chapter 0* is in a file of its own,
  [trial-type-theory-first-ch0-20261224.md](trial-type-theory-first-ch0-20261224.md). It says what a
  theory is, and how $\mathbf T,$ its description and the systems studied in it are related.
- *Chapter 1* is in a file of its own,
  [trial-type-theory-first-ch1-20261223.md](trial-type-theory-first-ch1-20261223.md). It says what
  is taken as given, and proves what the other chapters need about numbers and lists.
- *Chapters 2 and 3* follow here.
- *Notes on the trial*, at the end, say what is left out, what was checked and how, and what the
  trial has shown. They do not belong to the proposed book.

# Chapter 2. Expressions

Chapters 2 and 3 describe the theory $\mathbf T.$ Like every theory, it has a formal language and
rules of inference (§0.1.1). The description has two parts:

- *What can be written.* Whatever $\mathbf T$ speaks about is written as a string of signs of a
  certain kind, an *expression* (Definition 2.1). This is the subject of chapter 2.
- *What can be concluded.* The rules of $\mathbf T$ say what may be concluded from what. For
  example, one rule says: if we have that $a$ is equal to $b,$ we may conclude that $b$ is equal to
  $a.$ They are not the rules of logic of §1.1.5.2, by which we prove statements about $\mathbf T.$
  The rules are the subject of chapter 3.

To state the rules, we need two functions on strings of signs: *renaming* (Definition 2.5) and
*substitution* (Definition 2.6). So they are defined in this chapter. It has seven sections:

- *What the theory speaks about* (§2.1);
- *The signs* (§2.2);
- *The forms of expressions* (§2.3);
- *Unique reading* (§2.4), on why each of them has only one form, and on how to define functions for
  all of them;
- *Abbreviations* (§2.5);
- *Free and bound variables* (§2.6);
- *Substitution* (§2.7).

## 2.1 What the theory speaks about

This section says what the theory is meant to be about. It helps to understand the definitions and
rules that follow. But neither they nor any proof uses it.

**Types and elements.** $\mathbf T$ speaks about types and their elements (§0.1.3). Each element is
an element of a type. In this trial, there are two kinds of types. They are described next.

**Universes.** Types are themselves elements of types. A type whose elements are types is called a
***universe***. There is one universe for each natural number: $\mathsf U_0,$ $\mathsf U_1,$
$\mathsf U_2$ and so on. Each of them is an element of the next: $\mathsf U_0$ is an element of
$\mathsf U_1,$ and so on.

**Functions.** $\mathbf T$ also speaks about functions. These are not the functions of §1.1.3, which
belong to the description of $\mathbf T.$ From here on, a *function of the description* is one in
the sense of §1.1.3. The word *function* alone means a function that $\mathbf T$ speaks about.

Let $A$ and $B$ be types. A function from $A$ to $B$ gives an element of $B$ for each element of
$A.$ As for the functions of the description, the element of $A$ is called the argument, and what
the function gives for it is called its value for this argument. The functions from $A$ to $B$ are
the elements of a type, called a ***function type***.

**Dependent functions.** The type of the value may be different for different arguments. For
example, there is a function that takes each type $A$ in $\mathsf U_0$ to the function from $A$ to
$A$ whose value is always its argument. Its value for $A$ is a function from $A$ to $A,$ so the type
of the value depends on $A.$ The functions whose values have such types are also the elements of a
function type.

## 2.2 The signs

The table shows the signs that are used in this chapter. Each of them, with its number if it has
one, is a single sign (§1.1.1). The three other signs of §1.1.1, $\vdash,$ $\equiv$ and
$\mathsf{ctx},$ are used only in chapter 3. The comma is not a sign of $\mathbf T.$ It only belongs
to our way of writing lists (§1.4.2).

| Signs | Name | Used for |
|---|---|---|
| $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ | ***variables*** | They stand for any element of a type. |
| $\mathsf U_0, \mathsf U_1, \mathsf U_2, \dots$ | ***universe signs*** | They stand for the universes. |
| $\lambda$ | lambda | It is used to write functions. |
| $\Pi$ | pi | It is used to write function types. |
| $($ and $),$ the colon, and the dot | ***punctuation*** | They show what belongs together. |

## 2.3 The forms of expressions

**Definition 2.1 (expression).** The ***expressions*** are defined inductively (Definition 1.16). A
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

**Schematic letters.** From here on, the letters in the left column of this table are schematic
letters (§0.4.2). They range over the things in the right column. A letter with a prime or an index,
such as $b'$ or $A_1,$ ranges over the same things as the letter itself.

| Letters | Range over |
|---|---|
| $x, y, z$ | variables |
| $a, b, c, d, f, g$ and $A, B, C$ | expressions |
| $p, q$ | signs |
| $s, t, u$ | strings of signs |
| $i, j, k, l, m, n$ | numbers |
| $r$ | objects of any kind |
| $F, G$ | functions of the description |
| $X, Y, Z$ | terms, in the sense of §1.1.2 |

A small letter and its capital, such as $a$ and $A,$ are two different letters. We use $A,$ $B$ and
$C$ where something is meant to stand for a type. This only helps the reader. In the definitions and
rules, each letter may stand for anything in its row of the table, so $a$ may also stand for a type,
and $A$ for something that is not a type. Why there are no separate letters for types is explained
at the end of this section.

Different letters may stand for the same thing. Where they must stand for different things, this is
said.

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
the two is the case. For example, a variable can stand for a type or for a function. So the forms of
expressions do not settle whether $A$ stands for a type. The rules of chapter 3 do.

When we speak of the type $A,$ we mean the type for which the expression $A$ stands. In the same
way, the element $a$ is the element for which the expression $a$ stands.

**Remark.** An expression need not stand for anything. For example, $(\mathsf U_0\ \mathsf U_0)$ is
an expression, but $\mathsf U_0$ is not a function.

## 2.4 Unique reading

This section shows two things. An expression has only one form, and only one choice of direct parts
(Lemma 2.2). And a function can be defined for all expressions by one equation for each form (Lemma
2.3).

**Induction on expressions.** Expressions are defined inductively. So by part 3 of Lemma 1.15, a
property $P$ of strings of signs is true for every expression if the following is proved:

1. $P(x)$ for every variable $x,$ and $P(\mathsf U_i)$ for every number $i.$
2. If $a$ and $b$ are expressions with $P(a)$ and $P(b),$ then $P((a\ b)).$
3. If $A$ and $b$ are expressions with $P(A)$ and $P(b),$ then $P((\lambda x : A.\ b))$ for every variable $x.$
4. If $A$ and $B$ are expressions with $P(A)$ and $P(B),$ then $P((\Pi x : A.\ B))$ for every variable $x.$

A proof of this kind is called a proof by ***induction on expressions***. It has one part for each
form, in place of the parts *Base* and *Step*.

**The idea.** To find the end of a direct part, we go through the string of signs from its first
sign on, and count how many parentheses are open. The direct part ends as soon as this number is 0.
For example, take the string $(\ \mathsf v_0\ \mathsf v_1\ )\ \mathsf v_2\ ).$ It begins with the
expression $(\mathsf v_0\ \mathsf v_1)$:

| Sign | $($ | $\mathsf v_0$ | $\mathsf v_1$ | $)$ |
|---|---|---|---|---|
| Parentheses open after it | 1 | 1 | 1 | 0 |

The number 0 is reached after four signs. These are the expression $(\mathsf v_0\ \mathsf v_1).$ The
rest of the string is $\mathsf v_2\ ).$

**Definition 2.2 (part and rest).** Suppose that $k$ parentheses are open before the sign $p.$ The
number that is open after it is given by the function $\mathrm{open},$ which is defined by cases on
$p$:

| $p$ | $\mathrm{open}(p, k)$ |
|---|---|
| the opening parenthesis | $k + 1$ |
| the closing parenthesis | $\mathrm{pred}(k),$ that is, the number before $k$ (§1.1.3.3) |
| any other sign | $k$ |

The functions $\mathrm{part}$ and $\mathrm{rest}$ are defined by recursion on their first argument.
For $\varepsilon,$ both values are $\varepsilon.$ For $p\ s,$ let $m$ be $\mathrm{open}(p, k)$:

| Value | if $m$ is 0 | otherwise |
|---|---|---|
| $\mathrm{part}(p\ s, k)$ | $p$ | $p\ \mathrm{part}(s, m)$ |
| $\mathrm{rest}(p\ s, k)$ | $s$ | $\mathrm{rest}(s, m)$ |

**Example.** Let $s$ be the string in the table above. $\mathrm{part}(s, 0)$ is
$(\ \mathsf v_0\ \mathsf v_1\ ),$ and $\mathrm{rest}(s, 0)$ is $\mathsf v_2\ ).$

Two properties of a string $s$ are used below. They say what happens when we read $s\ t$ with no
parenthesis open, and with $k + 1$ parentheses open:

- $Q_0(s)$ is: for every $t,$ $\mathrm{part}(s\ t, 0)$ is $s,$ and $\mathrm{rest}(s\ t, 0)$ is $t.$
- $Q_1(s)$ is: for every $t$ and $k,$ $\mathrm{part}(s\ t, k + 1)$ is $s\ \mathrm{part}(t, k + 1),$
  and $\mathrm{rest}(s\ t, k + 1)$ is $\mathrm{rest}(t, k + 1).$

**Lemma 2.1 (reading a direct part).**

1. If a sign $p$ is not a parenthesis, then $Q_0(p)$ and $Q_1(p).$
2. If $Q_1(s)$ and $Q_1(s'),$ then $Q_1(s\ s').$
3. If $Q_1(s),$ then $Q_0((\ s\ ))$ and $Q_1((\ s\ )).$
4. If $a$ is an expression, then $Q_0(a)$ and $Q_1(a).$

*Proof of part 1.*

1. Let $p$ be any sign, and suppose that $p$ is not a parenthesis.
2. Let $t$ be any string of signs and $k$ any number.
3. $\mathrm{open}(p, 0)$ is 0, and $\mathrm{open}(p, k + 1)$ is $k + 1$ [Definition 2.2, from the supposition 1].
4. $\mathrm{part}(p\ t, 0)$ is $p,$ and $\mathrm{rest}(p\ t, 0)$ is $t$ [Definition 2.2 and Lemma 1.3, part 2, from 3].
5. $k + 1$ is not 0 [Numbers (§1.1)].
6. $\mathrm{part}(p\ t, k + 1)$ is $p\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}(p\ t, k + 1)$ is $\mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.3, part 3, from 3 and 5].
7. $Q_0(p)$ and $Q_1(p)$ [by For every introduction, announced in 2, from 4 and 6].
8. If $p$ is not a parenthesis, then $Q_0(p)$ and $Q_1(p)$ [by If introduction, which ends the supposition 1].
9. The same for every sign $p$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $s$ and $s'$ be any strings of signs, and suppose that $Q_1(s)$ and $Q_1(s').$
2. Let $t$ be any string of signs and $k$ any number.
3. $\mathrm{part}(s\ s'\ t, k + 1)$ is $s\ \mathrm{part}(s'\ t, k + 1),$ and $\mathrm{rest}(s\ s'\ t, k + 1)$ is $\mathrm{rest}(s'\ t, k + 1)$ [the supposition 1 for $s,$ with $s'\ t$ for $t$].
4. $\mathrm{part}(s'\ t, k + 1)$ is $s'\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}(s'\ t, k + 1)$ is $\mathrm{rest}(t, k + 1)$ [the supposition 1 for $s'$].
5. $\mathrm{part}((s\ s')\ t, k + 1)$ is $(s\ s')\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}((s\ s')\ t, k + 1)$ is $\mathrm{rest}(t, k + 1)$ [equality and grouping, from 3 and 4].
6. $Q_1(s\ s')$ [by For every introduction, announced in 2, from 5].
7. If $Q_1(s)$ and $Q_1(s'),$ then $Q_1(s\ s')$ [by If introduction, which ends the supposition 1].
8. The same for every $s$ and $s'$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.* $w$ is the string $(\ s\ ).$ So $w\ t$ is the opening parenthesis followed by
$s\ )\ t.$

1. Let $s$ be any string of signs, and suppose that $Q_1(s).$
2. We show that $Q_0(w).$
   1. Let $t$ be any string of signs.
   2. The value of $\mathrm{open}$ for the opening parenthesis and 0 is 1 [Definition 2.2], and 1 is not 0 [Numbers (§1.1)].
   3. $\mathrm{part}(w\ t, 0)$ is $(\ \mathrm{part}(s\ )\ t, 1),$ and $\mathrm{rest}(w\ t, 0)$ is $\mathrm{rest}(s\ )\ t, 1)$ [Definition 2.2 and Lemma 1.3, part 3, from 2.2].
   4. $\mathrm{part}(s\ )\ t, 1)$ is $s\ \mathrm{part}()\ t, 1),$ and $\mathrm{rest}(s\ )\ t, 1)$ is $\mathrm{rest}()\ t, 1)$ [the supposition 1, with $)\ t$ for $t$ and $0$ for $k$].
   5. The value of $\mathrm{open}$ for the closing parenthesis and 1 is $\mathrm{pred}(1)$ [Definition 2.2], and $\mathrm{pred}(1)$ is 0 [definition of $\mathrm{pred}$ (§1.1.3.3)].
   6. $\mathrm{part}()\ t, 1)$ is $),$ and $\mathrm{rest}()\ t, 1)$ is $t$ [Definition 2.2 and Lemma 1.3, part 2, from 2.5].
   7. $\mathrm{part}(w\ t, 0)$ is $w,$ and $\mathrm{rest}(w\ t, 0)$ is $t$ [equality, from 2.3, 2.4 and 2.6].
   8. $Q_0(w)$ [by For every introduction, announced in 2.1, from 2.7].
3. We show that $Q_1(w).$
   1. Let $t$ be any string of signs and $k$ any number.
   2. The value of $\mathrm{open}$ for the opening parenthesis and $k + 1$ is $k + 2$ [Definition 2.2], and $k + 2$ is not 0 [Numbers (§1.1)].
   3. $\mathrm{part}(w\ t, k + 1)$ is $(\ \mathrm{part}(s\ )\ t, k + 2),$ and $\mathrm{rest}(w\ t, k + 1)$ is $\mathrm{rest}(s\ )\ t, k + 2)$ [Definition 2.2 and Lemma 1.3, part 3, from 3.2].
   4. $\mathrm{part}(s\ )\ t, k + 2)$ is $s\ \mathrm{part}()\ t, k + 2),$ and $\mathrm{rest}(s\ )\ t, k + 2)$ is $\mathrm{rest}()\ t, k + 2)$ [the supposition 1, with $)\ t$ for $t$ and $k + 1$ for $k$].
   5. The value of $\mathrm{open}$ for the closing parenthesis and $k + 2$ is $\mathrm{pred}(k + 2)$ [Definition 2.2], and $\mathrm{pred}(k + 2)$ is $k + 1$ [definition of $\mathrm{pred}$ (§1.1.3.3)], and $k + 1$ is not 0 [Numbers (§1.1)].
   6. $\mathrm{part}()\ t, k + 2)$ is $)\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}()\ t, k + 2)$ is $\mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.3, part 3, from 3.5].
   7. $\mathrm{part}(w\ t, k + 1)$ is $w\ \mathrm{part}(t, k + 1),$ and $\mathrm{rest}(w\ t, k + 1)$ is $\mathrm{rest}(t, k + 1)$ [equality and grouping, from 3.3, 3.4 and 3.6].
   8. $Q_1(w)$ [by For every introduction, announced in 3.1, from 3.7].
4. $Q_0(w)$ and $Q_1(w)$ [conjunctions, from 2.8 and 3.8].
5. If $Q_1(s),$ then $Q_0((\ s\ ))$ and $Q_1((\ s\ ))$ [by If introduction, which ends the supposition 1].
6. The same for every $s$ [by For every introduction, announced in 1]. ∎

*Proof of part 4.* By induction on expressions, where $P(a)$ is: $Q_0(a)$ and $Q_1(a).$

1. *Variables and universe signs.*
   1. Let $p$ be any variable or universe sign.
   2. $p$ is not a parenthesis [Signs (§1.1)], so $P(p)$ [part 1].
   3. The same for every variable and universe sign $p$ [by For every introduction, announced in 1.1].
2. *Applications.*
   1. Let $a$ and $b$ be any expressions, and suppose that $P(a)$ and $P(b)$ (the induction hypothesis).
   2. $Q_1(a\ b)$ [part 2, with $a$ and $b$ for $s$ and $s',$ from the supposition 2.1].
   3. $P((a\ b))$ [part 3, with $a\ b$ for $s,$ from 2.2].
   4. If $P(a)$ and $P(b),$ then $P((a\ b))$ [by If introduction, which ends the supposition 2.1].
   5. The same for all expressions $a$ and $b$ [by For every introduction, announced in 2.1].
3. *Abstractions.*
   1. Let $x$ be any variable, and $A$ and $b$ any expressions, and suppose that $P(A)$ and $P(b)$ (the induction hypothesis).
   2. $\lambda,$ $x,$ the colon and the dot are not parentheses [Signs (§1.1)].
   3. $Q_1(\lambda),$ $Q_1(x),$ $Q_1(:)$ and $Q_1(.)$ [part 1, four times, from 3.2].
   4. $Q_1(\lambda x : A.\ b)$ [part 2, five times, for the strings $\lambda,$ $x,$ $:,$ $A,$ $.$ and $b$ in this order, from 3.3 and the supposition 3.1].
   5. $P((\lambda x : A.\ b))$ [part 3, with $\lambda x : A.\ b$ for $s,$ from 3.4].
   6. If $P(A)$ and $P(b),$ then $P((\lambda x : A.\ b))$ [by If introduction, which ends the supposition 3.1].
   7. The same for every $x$ and all expressions $A$ and $b$ [by For every introduction, announced in 3.1].
4. *Function types.* The steps are those of 3, with $\Pi$ for $\lambda$ and $B$ for $b.$ They end with:
   1. If $P(A)$ and $P(B),$ then $P((\Pi x : A.\ B)),$ for every $x$ and all expressions $A$ and $B$ [the steps 3.1 to 3.7, with $\Pi$ for $\lambda$ and $B$ for $b$].
5. $P(a)$ for every expression $a$ [induction on expressions, from 1.3, 2.5, 3.7 and 4.1]. ∎

**The first two signs.** For a string of signs $s,$ we write $\mathrm{first}(s)$ for
$\mathrm{first}(s, \mathsf{ctx}).$ The first two signs of an expression $c$ are $\mathrm{first}(c)$
and $\mathrm{first}(\mathrm{tail}(c)).$ The table shows what they are for each form. The number in
parentheses is the value of $\mathrm{class}$ for the sign (§1.3.2):

| Form of $c$ | $\mathrm{first}(c)$ | $\mathrm{first}(\mathrm{tail}(c))$ |
|---|---|---|
| $x$ | a variable (9) | |
| $\mathsf U_i$ | a universe sign (10) | |
| $(a\ b)$ | the opening parenthesis (2) | a variable (9), a universe sign (10) or the opening parenthesis (2) |
| $(\lambda x : A.\ b)$ | the opening parenthesis (2) | $\lambda$ (0) |
| $(\Pi x : A.\ B)$ | the opening parenthesis (2) | $\Pi$ (1) |

**Lemma 2.2 (unique reading).** Let $a,$ $a',$ $b,$ $b',$ $A,$ $A',$ $B$ and $B'$ be expressions.

1. If $a\ t$ is $a'\ t',$ then $a$ is $a',$ and $t$ is $t'.$
2. The entries of the table are correct. No expression has two of the five forms.
3. If $(a\ b)$ is $(a'\ b'),$ then $a$ is $a',$ and $b$ is $b'.$
4. If $(\lambda x : A.\ b)$ is $(\lambda x' : A'.\ b'),$ then $x$ is $x',$ $A$ is $A',$ and $b$ is $b'.$
5. If $(\Pi x : A.\ B)$ is $(\Pi x' : A'.\ B'),$ then $x$ is $x',$ $A$ is $A',$ and $B$ is $B'.$

So for every expression, there is only one form, and only one choice of the variable $x,$ of the
number $i$ and of the direct parts. For $x$ and $\mathsf U_i,$ this is given under the name Signs
(§1.1).

*Proof of part 1.*

1. Let $a$ and $a'$ be any expressions, and $t$ and $t'$ any strings of signs, and suppose that $a\ t$ is $a'\ t'.$
2. $\mathrm{part}(a\ t, 0)$ is $a,$ and $\mathrm{rest}(a\ t, 0)$ is $t$ [Lemma 2.1, part 4].
3. $\mathrm{part}(a'\ t', 0)$ is $a',$ and $\mathrm{rest}(a'\ t', 0)$ is $t'$ [Lemma 2.1, part 4, with $a'$ and $t'$ for $a$ and $t$].
4. $a$ is $a',$ and $t$ is $t'$ [equality, from 2, 3 and the supposition 1].
5. If $a\ t$ is $a'\ t',$ then $a$ is $a',$ and $t$ is $t'$ [by If introduction, which ends the supposition 1].
6. The same for all expressions $a$ and $a',$ and for every $t$ and $t'$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.*

1. We show that for every expression $a$ and every $t,$ $\mathrm{first}(a\ t)$ is a variable, a universe sign or the opening parenthesis.
   1. Let $a$ be any expression and $t$ any string of signs.
   2. $a$ is a variable, or a universe sign, or the opening parenthesis followed by some string $s$ [Lemma 1.15, part 2, and Definition 2.1].
   3. Case: $a$ is a variable.
      1. $\mathrm{first}(a\ t)$ is a variable [Definition 1.15, from the case 1.3], so $\mathrm{first}(a\ t)$ is a variable, a universe sign or the opening parenthesis [by Or introduction].
   4. Case: $a$ is a universe sign.
      1. $\mathrm{first}(a\ t)$ is a universe sign [Definition 1.15, from the case 1.4], so $\mathrm{first}(a\ t)$ is a variable, a universe sign or the opening parenthesis [by Or introduction].
   5. Case: $a$ is the opening parenthesis followed by some string $s.$ Take such an $s.$
      1. $\mathrm{first}(a\ t)$ is the opening parenthesis [Definition 1.15 and grouping, from the case 1.5], so $\mathrm{first}(a\ t)$ is a variable, a universe sign or the opening parenthesis [by Or introduction].
      2. $\mathrm{first}(a\ t)$ is a variable, a universe sign or the opening parenthesis [by For some elimination, which ends the choice in 1.5, from 1.5.1. The letter $s$ is not free in this statement].
   6. $\mathrm{first}(a\ t)$ is a variable, a universe sign or the opening parenthesis [by Or elimination on 1.2. All cases end with this statement: 1.3.1, 1.4.1 and 1.5.2].
   7. The same for every expression $a$ and every $t$ [by For every introduction, announced in 1.1].
2. The entries of the table are correct [Definition 1.15, for each form. For $(a\ b),$ the entry in the last column is 1, with the closing parenthesis after $b$ for $t$].
3. We show that no expression has two of the five forms.
   1. Let $c$ be any expression, and suppose that $c$ has two different forms.
   2. $\mathrm{class}(\mathrm{first}(c))$ and $\mathrm{class}(\mathrm{first}(\mathrm{tail}(c)))$ are numbers from the row of the first form, and also from the row of the second [from 2 and the supposition 3.1].
   3. In any two different rows, the numbers for $\mathrm{first}(c)$ are different, or the numbers in the last column are different [Numbers (§1.1), because $0,$ $1,$ $2,$ $9$ and $10$ are five different numbers. There are ten pairs of rows. The last column is needed only for the three pairs from the last three rows].
   4. $0 = 1$ [by If elimination, from 3.2 and 3.3].
   5. $c$ does not have two different forms [by If introduction, which ends the supposition 3.1].
   6. The same for every expression $c$ [by For every introduction, announced in 3.1].
4. The entries of the table are correct, and no expression has two of the five forms [conjunctions, from 2 and 3.6]. ∎

*Proof of part 3.*

1. Let $a,$ $b,$ $a'$ and $b'$ be any expressions, and suppose that $(a\ b)$ is $(a'\ b').$
2. $a\ b\ )$ is $a'\ b'\ )$ [Splitting (§1.1), from the supposition 1].
3. $a$ is $a',$ and $b\ )$ is $b'\ )$ [part 1, with $b\ )$ and $b'\ )$ for $t$ and $t',$ from 2].
4. $b$ is $b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ and the closing parenthesis for $t$ and $t',$ from 3].
5. $a$ is $a',$ and $b$ is $b'$ [conjunctions, from 3 and 4].
6. If $(a\ b)$ is $(a'\ b'),$ then $a$ is $a',$ and $b$ is $b'$ [by If introduction, which ends the supposition 1].
7. The same for all expressions $a,$ $b,$ $a'$ and $b'$ [by For every introduction, announced in 1]. ∎

*Proof of part 4.*

1. Let $x$ and $x'$ be any variables, and $A,$ $b,$ $A'$ and $b'$ any expressions, and suppose that $(\lambda x : A.\ b)$ is $(\lambda x' : A'.\ b').$
2. $x : A.\ b\ )$ is $x' : A'.\ b'\ )$ [Splitting (§1.1), twice, from the supposition 1].
3. $x$ is $x',$ and $: A.\ b\ )$ is $: A'.\ b'\ )$ [Splitting (§1.1), from 2].
4. $A.\ b\ )$ is $A'.\ b'\ )$ [Splitting (§1.1), from 3].
5. $A$ is $A',$ and $.\ b\ )$ is $.\ b'\ )$ [part 1, with $A$ and $A'$ for $a$ and $a',$ from 4].
6. $b\ )$ is $b'\ )$ [Splitting (§1.1), from 5].
7. $b$ is $b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ from 6].
8. $x$ is $x',$ $A$ is $A',$ and $b$ is $b'$ [conjunctions, from 3, 5 and 7].
9. If $(\lambda x : A.\ b)$ is $(\lambda x' : A'.\ b'),$ then $x$ is $x',$ $A$ is $A',$ and $b$ is $b'$ [by If introduction, which ends the supposition 1].
10. The same for all variables $x$ and $x',$ and for all expressions $A,$ $b,$ $A'$ and $b'$ [by For every introduction, announced in 1]. ∎

*Proof of part 5.* The steps are those of the proof of part 4, with $\Pi$ for $\lambda,$ $B$ for
$b,$ and $B'$ for $b'.$ ∎

**Functions of expressions.** We often want to define a function by one equation for each form of
expressions. For example, let $\mathrm{lam}(c)$ be the number of abstractions in the expression $c.$
It is natural to define it as follows:

| Form of $c$ | $\mathrm{lam}(c)$ |
|---|---|
| $x$ or $\mathsf U_i$ | 0 |
| $(a\ b)$ | $\mathrm{lam}(a) + \mathrm{lam}(b)$ |
| $(\lambda x : A.\ b)$ | $\mathrm{lam}(A) + \mathrm{lam}(b) + 1$ |
| $(\Pi x : A.\ B)$ | $\mathrm{lam}(A) + \mathrm{lam}(B)$ |

For example, let $c$ be $((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0).$ The
value for the abstraction is $0 + 0 + 1,$ so the value for $c$ is $1 + 0,$ which is 1.

But an expression is a list of signs, and §1.1.3.4 allows recursion only from $p :: s$ to $s,$ and
not to the direct parts. The next lemma shows that such a definition gives a function nevertheless.

**Lemma 2.3 (recursion on expressions).** Suppose that there is one equation for each form of
expressions, with the left sides

$$F(x, r), \qquad F(\mathsf U_i, r), \qquad F((a\ b), r), \qquad F((\lambda x : A.\ b), r), \qquad F((\Pi x : A.\ B), r).$$

The letter $r$ stands for the other arguments of $F.$ There may be none, or several. The right sides
are terms of the same kind, and each contains no other letters than its left side. They may contain
earlier function symbols, and also $F$ itself, in the form $F(Z, Y),$ if:

1. $F$ does not occur in the terms $Z$ and $Y;$
2. $Z$ always stands for an expression that is shorter than the first argument of $F$ on the left side.

Then there is a function $F$ that fulfills the five equations for all expressions.

We say that $F$ is defined by ***recursion on expressions***. The direct parts of an expression are
shorter than the expression [Lemma 1.9, part 3]. So $Z$ can be a direct part, as in the definition
of $\mathrm{lam}.$

*Proof.* We define a function $G$ by recursion on a number $k,$ which limits how often the equations
are used. Then we show that this number does not matter, if it is large enough. For a particular
choice of the five equations, a step about "each $F(Z, Y)$" stands for one step for each term of
this form in them.

*The letters.* Let $c$ be a string of signs, and let $t$ be $\mathrm{tail}(c)$ and $u$ be
$\mathrm{tail}(\mathrm{tail}(\mathrm{tail}(t))).$ The table gives a term for each letter of each
form, and a condition. The conditions are decidable [Lemmas 1.4 and 1.5].

| Form of $c$ | Condition | Letters |
|---|---|---|
| $x$ | $\mathrm{class}(\mathrm{first}(c))$ is 9 | $x$ is $\mathrm{first}(c)$ |
| $\mathsf U_i$ | $\mathrm{class}(\mathrm{first}(c))$ is 10 | $i$ is $\mathrm{index}(\mathrm{first}(c))$ |
| $(\lambda x : A.\ b)$ | $\mathrm{class}(\mathrm{first}(c))$ is 2, and $\mathrm{class}(\mathrm{first}(t))$ is 0 | $x$ is $\mathrm{first}(\mathrm{tail}(t)),$ $A$ is $\mathrm{part}(u, 0),$ and $b$ is $\mathrm{part}(\mathrm{tail}(\mathrm{rest}(u, 0)), 0)$ |
| $(\Pi x : A.\ B)$ | $\mathrm{class}(\mathrm{first}(c))$ is 2, and $\mathrm{class}(\mathrm{first}(t))$ is 1 | as for $\lambda,$ with $B$ for $b$ |
| $(a\ b)$ | none of the other conditions is true | $a$ is $\mathrm{part}(t, 0),$ and $b$ is $\mathrm{part}(\mathrm{rest}(t, 0), 0)$ |

*The function* $G.$ It is defined by recursion on its first argument:

- $G(0, c, r)$ is 0 if the values are numbers, $\lambda$ if they are signs, and $\varepsilon$ if
  they are lists. Which object is taken does not matter.
- $G(k + 1, c, r)$ is the right side of the equation for the form whose condition is true, with the
  terms of the table for the letters, and with $G(k, Z, Y)$ in place of each $F(Z, Y).$

*The function* $F$ is given by the explicit definition $F(c, r) = G(|c|, c, r).$

$N(n)$ is: for every expression $c,$ and for every $k,$ $l$ and $r,$ if $|c| \le n,$ $|c| \le k$ and
$|c| \le l,$ then $G(k, c, r)$ is $G(l, c, r).$

1. We show that for every expression $c,$ the condition of its form is true, and those of the other forms are false.
   1. Let $c$ be any expression.
   2. $\mathrm{first}(c)$ and $\mathrm{first}(t)$ are as in the table before Lemma 2.2, in the row for the form of $c$ [Lemma 2.2, part 2].
   3. The condition of the form of $c$ is true, and those of the other forms are false [definition of $\mathrm{class},$ from 1.2].
   4. The same for every expression $c$ [by For every introduction, announced in 1.1].
2. We show that for every expression $c,$ the terms in the table are the variable, the number and the direct parts of $c.$
   1. Let $c$ be any expression.
   2. $c$ is $x$ for some variable $x;$ or $c$ is $\mathsf U_i$ for some $i;$ or $c$ is $(a\ b)$ for some expressions $a$ and $b;$ or $c$ is $(\lambda x : A.\ b)$ for some $x$ and some expressions $A$ and $b;$ or $c$ is $(\Pi x : A.\ b)$ for some $x$ and some expressions $A$ and $b$ [Lemma 1.15, part 2, and Definition 2.1].
   3. Case: $c$ is $x$ for some variable $x.$ Take such an $x.$
      1. $\mathrm{first}(c)$ is $x$ [Definition 1.15, from the case 2.3].
      2. The terms are correct for $c$ [from 2.3.1].
      3. The terms are correct for $c$ [by For some elimination, which ends the choice in 2.3, from 2.3.2. The letter $x$ is not free in this statement].
   4. Case: $c$ is $\mathsf U_i$ for some $i.$ Take such an $i.$
      1. $\mathrm{first}(c)$ is $\mathsf U_i$ [Definition 1.15, from the case 2.4].
      2. $\mathrm{index}(\mathrm{first}(c))$ is $i$ [definition of $\mathrm{index}$ and equality, from 2.4.1].
      3. The terms are correct for $c$ [from 2.4.2].
      4. The terms are correct for $c$ [by For some elimination, which ends the choice in 2.4, from 2.4.3. The letter $i$ is not free in this statement].
   5. Case: $c$ is $(a\ b)$ for some expressions $a$ and $b.$ Take such $a$ and $b.$
      1. $t$ is $a\ b\ )$ [Definition 1.15, from the case 2.5].
      2. $\mathrm{part}(t, 0)$ is $a,$ and $\mathrm{rest}(t, 0)$ is $b\ )$ [Lemma 2.1, part 4, from 2.5.1].
      3. $\mathrm{part}(\mathrm{rest}(t, 0), 0)$ is $b$ [Lemma 2.1, part 4, from 2.5.2].
      4. The terms are correct for $c$ [from 2.5.2 and 2.5.3].
      5. The terms are correct for $c$ [by For some elimination, which ends the choice in 2.5, from 2.5.4. The letters $a$ and $b$ are not free in this statement].
   6. Case: $c$ is $(\lambda x : A.\ b)$ for some $x$ and some expressions $A$ and $b.$ Take such $x,$ $A$ and $b.$
      1. $\mathrm{first}(\mathrm{tail}(t))$ is $x,$ and $u$ is $A.\ b\ )$ [Definition 1.15, from the case 2.6].
      2. $\mathrm{part}(u, 0)$ is $A,$ and $\mathrm{rest}(u, 0)$ is $.\ b\ )$ [Lemma 2.1, part 4, from 2.6.1].
      3. $\mathrm{tail}(\mathrm{rest}(u, 0))$ is $b\ )$ [Definition 1.15, from 2.6.2].
      4. $\mathrm{part}(\mathrm{tail}(\mathrm{rest}(u, 0)), 0)$ is $b$ [Lemma 2.1, part 4, from 2.6.3].
      5. The terms are correct for $c$ [from 2.6.1, 2.6.2 and 2.6.4].
      6. The terms are correct for $c$ [by For some elimination, which ends the choice in 2.6, from 2.6.5. The letters $x,$ $A$ and $b$ are not free in this statement].
   7. Case: $c$ is $(\Pi x : A.\ b)$ for some $x$ and some expressions $A$ and $b.$
      1. The terms are correct for $c$ [the steps 2.6.1 to 2.6.6, with $\Pi$ for $\lambda$].
   8. The terms are correct for $c$ [by Or elimination on 2.2. All cases end with this statement: 2.3.3, 2.4.4, 2.5.5, 2.6.6 and 2.7.1].
   9. The same for every expression $c$ [by For every introduction, announced in 2.1].
3. For every expression $c,$ and for every $k$ and $r,$ $G(k + 1, c, r)$ is the right side of the equation for the form of $c,$ with $G(k, Z, Y)$ in place of each $F(Z, Y)$ [definition of $G,$ and Lemma 1.3, from 1.4 and 2.9].
4. We show that for every expression $c,$ there is an $m$ such that $|c|$ is $m + 1.$
   1. Let $c$ be any expression.
   2. $c$ is $p\ s$ for some sign $p$ and some string $s$ [Lemma 1.15, part 2, and Definition 2.1]. Take such $p$ and $s.$
   3. $|p\ s|$ is $|s| + 1$ [Definition 1.12].
   4. There is an $m$ such that $|c|$ is $m + 1$ [equality and For some introduction, with $|s|$ for $m,$ from 4.2 and 4.3].
   5. There is an $m$ such that $|c|$ is $m + 1$ [by For some elimination, which ends the choice in 4.2, from 4.4. The letters $p$ and $s$ are not free in this statement].
   6. The same for every expression $c$ [by For every introduction, announced in 4.1].
5. *Base.*
   1. Let $c$ be any expression, $k$ and $l$ any numbers and $r$ any object, and suppose that $|c| \le 0,$ $|c| \le k$ and $|c| \le l.$
   2. $|c|$ is $m + 1$ for some $m$ [from 4.6]. Take such an $m.$
   3. $m + 1 \le 0$ [equality, from 5.2 and the supposition 5.1].
   4. $m < 0$ [Definition 1.8, from 5.3].
   5. Not $m < 0$ [Lemma 1.2, part 7, with $m$ for $k$].
   6. $0 = 1$ [by If elimination, from 5.5 and 5.4].
   7. $G(k, c, r)$ is $G(l, c, r)$ [by Contradiction, from 5.6].
   8. $G(k, c, r)$ is $G(l, c, r)$ [by For some elimination, which ends the choice in 5.2, from 5.7. The letter $m$ is not free in this statement].
   9. If $|c| \le 0,$ $|c| \le k$ and $|c| \le l,$ then $G(k, c, r)$ is $G(l, c, r)$ [by If introduction, which ends the supposition 5.1].
   10. $N(0)$ [by For every introduction, announced in 5.1].
6. *Step.*
   1. Let $n$ be any number, and suppose that $N(n)$ (the induction hypothesis).
   2. Let $c$ be any expression, $k$ and $l$ any numbers and $r$ any object, and suppose that $|c| \le n + 1,$ $|c| \le k$ and $|c| \le l.$
   3. $|c|$ is $m + 1$ for some $m$ [from 4.6]. Take such an $m.$
   4. $k$ is $(m + 1) + i$ for some $i,$ and $l$ is $(m + 1) + i'$ for some $i'$ [Definition 1.8 and equality, from 6.3 and the supposition 6.2]. Take such $i$ and $i'.$
   5. $k$ is $(m + i) + 1,$ and $l$ is $(m + i') + 1$ [sums, from 6.4].
   6. For each $F(Z, Y)$ in the equation for the form of $c,$ $Z$ is an expression, and $|Z| < |c|$ [condition 2 of the lemma].
   7. For each of these $Z,$ $|Z| + 1 \le |c|$ [Definition 1.8, from 6.6].
   8. For each of these $Z,$ $|Z| + 1 \le n + 1,$ $|Z| + 1 \le (m + i) + 1$ and $|Z| + 1 \le (m + i') + 1$ [Lemma 1.2, part 2, and equality, from 6.5, 6.7 and the supposition 6.2].
   9. For each of these $Z,$ $|Z| \le n,$ $|Z| \le m + i$ and $|Z| \le m + i'$ [Lemma 1.2, part 3, from 6.8].
   10. For each of these $Z$ and $Y,$ $G(m + i, Z, Y)$ is $G(m + i', Z, Y)$ [the supposition 6.1, with $Z,$ $m + i,$ $m + i'$ and $Y$ for $c,$ $k,$ $l$ and $r,$ from 6.6 and 6.9].
   11. $G((m + i) + 1, c, r)$ is the right side of the equation, with $G(m + i, Z, Y)$ in place of each $F(Z, Y)$ [from 3].
   12. $G((m + i') + 1, c, r)$ is the right side of the equation, with $G(m + i', Z, Y)$ in place of each $F(Z, Y)$ [from 3].
   13. $G(k, c, r)$ is $G(l, c, r)$ [equality, from 6.5, 6.10, 6.11 and 6.12].
   14. $G(k, c, r)$ is $G(l, c, r)$ [by For some elimination, which ends the choices in 6.3 and 6.4, from 6.13. The letters $m,$ $i$ and $i'$ are not free in this statement].
   15. If $|c| \le n + 1,$ $|c| \le k$ and $|c| \le l,$ then $G(k, c, r)$ is $G(l, c, r)$ [by If introduction, which ends the supposition 6.2].
   16. $N(n + 1)$ [by For every introduction, announced in 6.2].
   17. If $N(n),$ then $N(n + 1)$ [by If introduction, which ends the supposition 6.1].
   18. For every $n,$ if $N(n),$ then $N(n + 1)$ [by For every introduction, announced in 6.1].
7. $N(n)$ for every $n$ [Induction (§1.1), from 5.10 and 6.18].
8. We show that $F$ fulfills the five equations for all expressions.
   1. Let $c$ be any expression and $r$ any object.
   2. $|c|$ is $m + 1$ for some $m$ [from 4.6]. Take such an $m.$
   3. $F(c, r)$ is $G(m + 1, c, r)$ [definition of $F$ and equality, from 8.2].
   4. $F(c, r)$ is the right side of the equation for the form of $c,$ with $G(m, Z, Y)$ in place of each $F(Z, Y)$ [equality, from 3 and 8.3].
   5. For each $F(Z, Y)$ in this equation, $Z$ is an expression, and $|Z| < |c|$ [condition 2 of the lemma].
   6. For each of these $Z,$ $|Z| + 1 \le m + 1$ [Definition 1.8 and equality, from 8.2 and 8.5].
   7. For each of these $Z,$ $|Z| \le m$ [Lemma 1.2, part 3, from 8.6].
   8. For each of these $Z,$ $|Z| \le |Z|$ [Lemma 1.2, part 1, with $|Z|$ for $k$].
   9. For each of these $Z$ and $Y,$ $G(m, Z, Y)$ is $G(|Z|, Z, Y)$ [from 7, with $|Z|,$ $Z,$ $m,$ $|Z|$ and $Y$ for $n,$ $c,$ $k,$ $l$ and $r,$ from 8.5, 8.7 and 8.8].
   10. For each of these $Z$ and $Y,$ $G(m, Z, Y)$ is $F(Z, Y)$ [definition of $F$ and equality, from 8.9].
   11. $F(c, r)$ is the right side of the equation for the form of $c$ [equality, from 8.4 and 8.10].
   12. $F(c, r)$ is the right side of the equation for the form of $c$ [by For some elimination, which ends the choice in 8.2, from 8.11. The letter $m$ is not free in this statement].
   13. The same for every expression $c$ and every $r$ [by For every introduction, announced in 8.1]. ∎

## 2.5 Abbreviations

To make expressions easier to read, we allow four abbreviations. They belong to the description.
When we speak of an abbreviated expression, we mean the expression that it stands for.

**Outer parentheses.** The parentheses around a whole expression are omitted if it stands alone.
They are also omitted around a direct part that stands between a colon and a dot, or after a dot.

**Several arguments.** $a\ b\ c$ stands for $((a\ b)\ c).$

**Names.** We may introduce a name for a particular expression, and write it in place of the
expression.

**Arrows.** If $x$ does not occur in $B,$ we want to write $A \to B$ for $\Pi x : A.\ B,$ without
naming $x.$ But then it has to be clear which variable is meant. We take the variable whose number
is larger by 1 than the largest number of a variable in $B,$ and $\mathsf v_0$ if there is no
variable in $B.$

**Definition 2.3 (new variable).** The function $\mathrm{next}$ is defined by cases. Its value for
$\mathsf v_k$ is $k + 1,$ and its value for any other sign is 0. The function $\mathrm{new}$ is
defined by recursion on the string of signs $t$:

$$\mathrm{new}(\varepsilon) = 0 \qquad\qquad \mathrm{new}(p\ t) = \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$$

The ***new variable*** for $t$ is $\mathsf v_{n},$ where $n$ is $\mathrm{new}(t).$

**Example.** $\mathrm{new}(\mathsf v_0\ \mathsf v_3)$ is $\mathrm{max}(1, \mathrm{max}(4, 0)),$
which is 4. So for the string $\mathsf v_0\ \mathsf v_3,$ the new variable is $\mathsf v_4.$ For
$\mathsf U_5,$ it is $\mathsf v_0.$

**Lemma 2.4 (new variable).**

1. If $\mathsf v_k$ occurs in $t,$ then $k + 1 \le \mathrm{new}(t).$
2. The new variable for $t$ does not occur in $t.$

*Proof of part 1.*

1. Let $k$ be any number. We use induction on lists, where $P(t)$ is: if $\mathsf v_k$ occurs in $t,$ then $k + 1 \le \mathrm{new}(t).$
2. *Base.*
   1. Suppose that $\mathsf v_k$ occurs in $\varepsilon.$
   2. $\mathsf v_k$ does not occur in $\varepsilon$ [Lemma 1.13, part 1].
   3. $0 = 1$ [by If elimination, from 2.2 and the supposition 2.1].
   4. $k + 1 \le \mathrm{new}(\varepsilon)$ [by Contradiction, from 2.3].
   5. $P(\varepsilon)$ [by If introduction, which ends the supposition 2.1].
3. *Step.*
   1. Let $p$ be any sign and $t$ any string of signs, and suppose that $P(t)$ (the induction hypothesis).
   2. Suppose that $\mathsf v_k$ occurs in $p\ t.$
   3. $\mathrm{new}(p\ t)$ is $\mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Definition 2.3].
   4. $p$ is $\mathsf v_k,$ or $\mathsf v_k$ occurs in $t$ [Lemma 1.13, part 2, from the supposition 3.2].
   5. Case: $p$ is $\mathsf v_k.$
      1. $\mathrm{next}(p)$ is $k + 1$ [Definition 2.3 and equality, from the case 3.5].
      2. $\mathrm{next}(p) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.6].
      3. $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 3.3, 3.5.1 and 3.5.2].
   6. Case: $\mathsf v_k$ occurs in $t.$
      1. $k + 1 \le \mathrm{new}(t)$ [by If elimination, from the supposition 3.1 and the case 3.6].
      2. $\mathrm{new}(t) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.6].
      3. $k + 1 \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.2, part 2, from 3.6.1 and 3.6.2].
      4. $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 3.3 and 3.6.3].
   7. $k + 1 \le \mathrm{new}(p\ t)$ [by Or elimination on 3.4. Both cases end with this statement: 3.5.3 and 3.6.4].
   8. $P(p\ t)$ [by If introduction, which ends the supposition 3.2].
   9. If $P(t),$ then $P(p\ t)$ [by If introduction, which ends the supposition 3.1].
   10. For every $p$ and $t,$ if $P(t),$ then $P(p\ t)$ [by For every introduction, announced in 3.1].
4. $P(t)$ for every $t$ [Lemma 1.8, from 2.5 and 3.10].
5. If $\mathsf v_k$ occurs in $t,$ then $k + 1 \le \mathrm{new}(t),$ for every $k$ and $t$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 2.* $n$ is $\mathrm{new}(t).$ So $\mathsf v_n$ is the new variable for $t.$

1. Let $t$ be any string of signs, and suppose that $\mathsf v_n$ occurs in $t.$
2. $n + 1 \le n$ [part 1, with $n$ for $k,$ from the supposition 1].
3. $n < n$ [Definition 1.8, from 2].
4. Not $n < n$ [Lemma 1.2, part 7, with $n$ for $k$].
5. $0 = 1$ [by If elimination, from 4 and 3].
6. $\mathsf v_n$ does not occur in $t$ [by If introduction, which ends the supposition 1].
7. The same for every $t$ [by For every introduction, announced in 1]. ∎

Now $(A \to B)$ stands for $(\Pi x : A.\ B),$ where $x$ is the new variable for $B.$ In $A \to B,$
the parentheses of applications are omitted, and $A \to B \to C$ stands for $(A \to (B \to C)).$

**What comes after a dot.** By the first abbreviation, what comes after a dot reaches as far to the
right as possible: to the end, or to the closing parenthesis whose opening one stands before the
dot.

**Example.** The table shows how abbreviated expressions are read:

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

**Definition 2.4 (free).** Whether a variable $x$ is ***free in an expression*** is defined by
recursion on expressions:

| Expression | $x$ is free in it if and only if |
|---|---|
| a variable $y$ | $y$ is $x$ |
| $\mathsf U_i$ | never |
| $(a\ b)$ | $x$ is free in $a$ or in $b$ |
| $(\lambda y : A.\ b)$ | $x$ is free in $A,$ or $y$ is not $x$ and $x$ is free in $b$ |
| $(\Pi y : A.\ B)$ | $x$ is free in $A,$ or $y$ is not $x$ and $x$ is free in $B$ |

By Lemma 2.3, this defines a function of the description. Its value is 1 if the condition in the
second column is fulfilled, and 0 otherwise. For example, the value for $(a\ b)$ is 1 if $x$ is free
in $a,$ and otherwise the value for $b.$ So it is decidable whether $x$ is free in an expression.

In $(\lambda x : A.\ b)$ and $(\Pi x : A.\ B),$ we call $x$ the ***bound*** variable. It only shows
where the argument is used in $b$ or $B.$ So $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ and
$\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1$ stand for the same function.

**Example.** $\mathsf v_0$ is free in $\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0,$ because it
is free in $A,$ which is $\mathsf v_0.$ It is not free in
$\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0.$

## 2.7 Substitution

**Definition 2.5 (renaming).** The result $b\langle z/y \rangle$ of ***renaming*** the variable $y$
to $z$ in the expression $b$ is defined by recursion on expressions. Here, $\langle z/y \rangle$
applies only to the expression directly before it.

| $b$ | $b\langle z/y \rangle$ |
|---|---|
| a variable $x$ | $z$ if $x$ is $y,$ and $x$ otherwise |
| $\mathsf U_i$ | $\mathsf U_i$ |
| $(d\ f)$ | $(d\langle z/y \rangle\ f\langle z/y \rangle)$ |
| $(\lambda x : A.\ d)$ | $(\lambda x : A\langle z/y \rangle.\ d)$ if $x$ is $y,$ and $(\lambda x : A\langle z/y \rangle.\ d\langle z/y \rangle)$ otherwise |
| $(\Pi x : A.\ d)$ | as for $\lambda,$ with $\Pi$ in place of $\lambda$ |

We use $b\langle z/y \rangle$ only if $z$ does not occur in $b.$

**Example.** Let $b$ be $\mathsf v_0\ (\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0).$ Then
$b\langle \mathsf v_1/\mathsf v_0 \rangle$ is
$\mathsf v_1\ (\lambda \mathsf v_0 : \mathsf v_1.\ \mathsf v_0).$ The last $\mathsf v_0$ is not
renamed, because it is bound.

**Lemma 2.5 (renaming).** If $b$ is an expression, then $b\langle z/y\rangle$ is an expression, and
$|b\langle z/y\rangle |$ is $|b|.$

*Proof.*

1. Let $y$ and $z$ be any variables. We use induction on expressions, where $P(b)$ is: $b\langle z/y\rangle$ is an expression, and $|b\langle z/y\rangle |$ is $|b|.$
2. *Variables.*
   1. Let $x$ be any variable.
   2. $x$ is $y,$ or $x$ is not $y$ [Lemma 1.3, part 1, and Lemma 1.5, part 5].
   3. Case: $x$ is $y.$
      1. $x\langle z/y\rangle$ is $z$ [Definition 2.5 and Lemma 1.3, part 2, from the case 2.3].
      2. $z$ is an expression [Definition 2.1].
      3. $|z|$ is 1, and $|x|$ is 1 [Definition 1.12, twice].
      4. $P(x)$ [equality and conjunctions, from 2.3.1, 2.3.2 and 2.3.3].
   4. Case: $x$ is not $y.$
      1. $x\langle z/y\rangle$ is $x$ [Definition 2.5 and Lemma 1.3, part 3, from the case 2.4].
      2. $x$ is an expression [Definition 2.1].
      3. $P(x)$ [equality and conjunctions, from 2.4.1 and 2.4.2].
   5. $P(x)$ [by Or elimination on 2.2. Both cases end with this statement: 2.3.4 and 2.4.3].
   6. The same for every variable $x$ [by For every introduction, announced in 2.1].
3. *Universe signs.*
   1. Let $i$ be any number.
   2. $\mathsf U_i\langle z/y\rangle$ is $\mathsf U_i$ [Definition 2.5].
   3. $\mathsf U_i$ is an expression [Definition 2.1].
   4. $P(\mathsf U_i)$ [equality and conjunctions, from 3.2 and 3.3].
   5. The same for every $i$ [by For every introduction, announced in 3.1].
4. *Applications.*
   1. Let $d$ and $f$ be any expressions, and suppose that $P(d)$ and $P(f)$ (the induction hypothesis).
   2. $(d\ f)\langle z/y\rangle$ is $(d\langle z/y\rangle\ f\langle z/y\rangle)$ [Definition 2.5].
   3. $(d\langle z/y\rangle\ f\langle z/y\rangle)$ is an expression [Definition 2.1, from the supposition 4.1].
   4. $|(d\langle z/y\rangle\ f\langle z/y\rangle)|$ is $1 + |d\langle z/y\rangle | + |f\langle z/y\rangle | + 1,$ and $|(d\ f)|$ is $1 + |d| + |f| + 1$ [Lemma 1.9, part 3, and Definition 1.12].
   5. $P((d\ f))$ [equality and conjunctions, from 4.2, 4.3, 4.4 and the supposition 4.1].
   6. If $P(d)$ and $P(f),$ then $P((d\ f))$ [by If introduction, which ends the supposition 4.1].
   7. The same for all expressions $d$ and $f$ [by For every introduction, announced in 4.1].
5. *Abstractions.*
   1. Let $x$ be any variable, and $A$ and $d$ any expressions, and suppose that $P(A)$ and $P(d)$ (the induction hypothesis).
   2. $|(\lambda x : A.\ d)|$ is $4 + |A| + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.12].
   3. $x$ is $y,$ or $x$ is not $y$ [Lemma 1.3, part 1, and Lemma 1.5, part 5].
   4. Case: $x$ is $y.$
      1. $(\lambda x : A.\ d)\langle z/y\rangle$ is $(\lambda x : A\langle z/y\rangle.\ d)$ [Definition 2.5 and Lemma 1.3, part 2, from the case 5.4].
      2. $(\lambda x : A\langle z/y\rangle.\ d)$ is an expression [Definition 2.1, from the supposition 5.1].
      3. $|(\lambda x : A\langle z/y\rangle.\ d)|$ is $4 + |A\langle z/y\rangle | + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.12].
      4. $P((\lambda x : A.\ d))$ [equality and conjunctions, from 5.2, 5.4.1, 5.4.2, 5.4.3 and the supposition 5.1].
   5. Case: $x$ is not $y.$
      1. $(\lambda x : A.\ d)\langle z/y\rangle$ is $(\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)$ [Definition 2.5 and Lemma 1.3, part 3, from the case 5.5].
      2. $(\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)$ is an expression [Definition 2.1, from the supposition 5.1].
      3. $|(\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)|$ is $4 + |A\langle z/y\rangle | + 1 + |d\langle z/y\rangle | + 1$ [Lemma 1.9, part 3, and Definition 1.12].
      4. $P((\lambda x : A.\ d))$ [equality and conjunctions, from 5.2, 5.5.1, 5.5.2, 5.5.3 and the supposition 5.1].
   6. $P((\lambda x : A.\ d))$ [by Or elimination on 5.3. Both cases end with this statement: 5.4.4 and 5.5.4].
   7. If $P(A)$ and $P(d),$ then $P((\lambda x : A.\ d))$ [by If introduction, which ends the supposition 5.1].
   8. The same for every $x$ and all expressions $A$ and $d$ [by For every introduction, announced in 5.1].
6. *Function types.* The steps are those of 5, with $\Pi$ for $\lambda.$ They end with:
   1. If $P(A)$ and $P(d),$ then $P((\Pi x : A.\ d)),$ for every $x$ and all expressions $A$ and $d$ [the steps 5.1 to 5.8, with $\Pi$ for $\lambda$].
7. $P(b)$ for every expression $b$ [induction on expressions, from 2.6, 3.5, 4.7, 5.8 and 6.1].
8. The same for all variables $y$ and $z$ [by For every introduction, announced in 1, from 7]. ∎

**The problem that substitution has to solve.** To substitute $c$ for $x$ in $a$ means to put $c$ in
place of $x$ wherever $x$ is free in $a.$ But if we do only this, a variable that is free in $c$ can
become bound. For example, $\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_0$ stands for a function
whose value is always $\mathsf v_0.$ If we put $\mathsf v_1$ in place of $\mathsf v_0,$ we expect a
function whose value is always $\mathsf v_1.$ But we would get
$\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1,$ whose value is its argument. So the bound
variable has to be renamed first.

**Definition 2.6 (substitution).** The result $a[c/x]$ of the ***substitution*** of an expression
$c$ for a variable $x$ in an expression $a$ is defined by recursion on expressions. Here, $[c/x]$
applies only to the expression directly before it.

If $x$ is not free in $a,$ then $a[c/x]$ is $a.$ If $x$ is free in $a,$ then $a$ is not a universe
sign, and $a[c/x]$ is given by this table:

| $a$ | Condition | $a[c/x]$ |
|---|---|---|
| $x$ | | $c$ |
| $(d\ f)$ | | $(d[c/x]\ f[c/x])$ |
| $(\lambda y : A.\ b)$ | 1. $y$ is $x,$ or $x$ is not free in $b$ | $(\lambda y : A[c/x].\ b)$ |
| | 2. otherwise, if $y$ is not free in $c$ | $(\lambda y : A[c/x].\ b[c/x])$ |
| | 3. otherwise | $(\lambda z : A[c/x].\ b\langle z/y \rangle[c/x]),$ where $z$ is the new variable for the string $b\ c$ |
| $(\Pi y : A.\ b)$ | as for $\lambda$ | as for $\lambda,$ with $\Pi$ in place of $\lambda$ |

This is allowed by Lemma 2.3:

- The conditions are decidable [Definition 2.4, and Lemmas 1.4 and 1.5].
- $[c/x]$ is applied to direct parts of $a,$ and in condition 3 to $b\langle z/y \rangle.$ This is
  an expression with the same length as $b$ [Lemma 2.5]. So it is shorter than $a.$

In condition 3, $z$ occurs neither in $b$ nor in $c$ [Lemma 2.4, and Lemma 1.13, part 3].

**Example.** The table shows one substitution for each of the three conditions. The last row is the
example given before the definition. The new variable for the string $\mathsf v_0\ \mathsf v_1$ is
$\mathsf v_2.$

| Condition | Substitution | Result |
|---|---|---|
| 1 | $(\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0)[\mathsf U_0/\mathsf v_0]$ | $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ |
| 2 | $(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)[\mathsf v_2/\mathsf v_0]$ | $\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2$ |
| 3 | $(\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_0)[\mathsf v_1/\mathsf v_0]$ | $\lambda \mathsf v_2 : \mathsf U_0.\ \mathsf v_1$ |

**Lemma 2.6 (substitution).** If $a$ and $c$ are expressions, then $a[c/x]$ is an expression.

*Proof.* $N(n)$ is: for every expression $a,$ if $|a| \le n,$ then $a[c/x]$ is an expression.

1. Let $x$ be any variable and $c$ any list, and suppose that $c$ is an expression. We use Induction on $n$ for the property $N(n).$
2. *Base.*
   1. Let $a$ be any list, and suppose that $a$ is an expression, and that $|a| \le 0.$
   2. $a$ is $p\ s$ for some sign $p$ and some string $s$ [Lemma 1.15, part 2, and Definition 2.1]. Take such $p$ and $s.$
   3. $|p\ s|$ is $|s| + 1$ [Definition 1.12].
   4. $|s| + 1 \le 0$ [equality, from 2.2, 2.3 and the supposition 2.1].
   5. $|s| < 0$ [Definition 1.8, from 2.4].
   6. Not $|s| < 0$ [Lemma 1.2, part 7, with $|s|$ for $k$].
   7. $0 = 1$ [by If elimination, from 2.6 and 2.5].
   8. $a[c/x]$ is an expression [by Contradiction, from 2.7].
   9. $a[c/x]$ is an expression [by For some elimination, which ends the choice in 2.2, from 2.8. The letters $p$ and $s$ are not free in this statement].
   10. If $a$ is an expression and $|a| \le 0,$ then $a[c/x]$ is an expression [by If introduction, which ends the supposition 2.1].
   11. $N(0)$ [by For every introduction, announced in 2.1].
3. *Step.*
   1. Let $n$ be any number, and suppose that $N(n)$ (the induction hypothesis).
   2. Let $a$ be any list, and suppose that $a$ is an expression, and that $|a| \le n + 1.$
   3. We show that for every expression $e,$ if $|e| < |a|,$ then $e[c/x]$ is an expression.
      1. Let $e$ be any expression, and suppose that $|e| < |a|.$
      2. $|e| + 1 \le |a|$ [Definition 1.8, from the supposition 3.3.1].
      3. $|e| + 1 \le n + 1$ [Lemma 1.2, part 2, from 3.3.2 and the supposition 3.2].
      4. $|e| \le n$ [Lemma 1.2, part 3, from 3.3.3].
      5. $e[c/x]$ is an expression [the supposition 3.1, with $e$ for $a,$ from 3.3.4].
      6. If $|e| < |a|,$ then $e[c/x]$ is an expression [by If introduction, which ends the supposition 3.3.1].
      7. The same for every expression $e$ [by For every introduction, announced in 3.3.1].
   4. $x$ is free in $a,$ or $x$ is not free in $a$ [Lemma 1.3, part 1, because this is decidable (§2.6)].
   5. Case: $x$ is free in $a.$
      1. $a$ is $y$ for some variable $y;$ or $a$ is $\mathsf U_i$ for some $i;$ or $a$ is $(d\ f)$ for some expressions $d$ and $f;$ or $a$ is $(\lambda y : A.\ b)$ for some $y$ and some expressions $A$ and $b;$ or $a$ is $(\Pi y : A.\ b)$ for some $y$ and some expressions $A$ and $b$ [Lemma 1.15, part 2, and Definition 2.1].
      2. Case: $a$ is $y$ for some variable $y.$ Take such a $y.$
         1. $y$ is $x$ [Definition 2.4, from the case 3.5 and the case 3.5.2].
         2. $a[c/x]$ is $c$ [Definition 2.6 and equality, from 3.5.2.1, the case 3.5 and the case 3.5.2].
         3. $a[c/x]$ is an expression [equality, from 3.5.2.2 and the supposition 1].
         4. $a[c/x]$ is an expression [by For some elimination, which ends the choice in 3.5.2, from 3.5.2.3. The letter $y$ is not free in this statement].
      3. Case: $a$ is $\mathsf U_i$ for some $i.$ Take such an $i.$
         1. $x$ is not free in $a$ [Definition 2.4 and equality, from the case 3.5.3].
         2. $0 = 1$ [by If elimination, from 3.5.3.1 and the case 3.5].
         3. $a[c/x]$ is an expression [by Contradiction, from 3.5.3.2].
         4. $a[c/x]$ is an expression [by For some elimination, which ends the choice in 3.5.3, from 3.5.3.3. The letter $i$ is not free in this statement].
      4. Case: $a$ is $(d\ f)$ for some expressions $d$ and $f.$ Take such $d$ and $f.$
         1. $|d| < |a|$ and $|f| < |a|$ [Lemma 1.9, part 3, Definition 1.12 and Definition 1.8, from the case 3.5.4].
         2. $d[c/x]$ and $f[c/x]$ are expressions [from 3.3.7, twice, and 3.5.4.1].
         3. $a[c/x]$ is $(d[c/x]\ f[c/x])$ [Definition 2.6, from the case 3.5 and the case 3.5.4].
         4. $a[c/x]$ is an expression [Definition 2.1 and equality, from 3.5.4.2 and 3.5.4.3].
         5. $a[c/x]$ is an expression [by For some elimination, which ends the choice in 3.5.4, from 3.5.4.4. The letters $d$ and $f$ are not free in this statement].
      5. Case: $a$ is $(\lambda y : A.\ b)$ for some $y$ and some expressions $A$ and $b.$ Take such $y,$ $A$ and $b.$
         1. $|A| < |a|$ and $|b| < |a|$ [Lemma 1.9, part 3, Definition 1.12 and Definition 1.8, from the case 3.5.5].
         2. $A[c/x]$ and $b[c/x]$ are expressions [from 3.3.7, twice, and 3.5.5.1].
         3. The condition 1 in Definition 2.6 is true, or it is not true [Lemma 1.3, part 1, and Lemma 1.4].
         4. Case: the condition 1 is true.
            1. $a[c/x]$ is $(\lambda y : A[c/x].\ b)$ [Definition 2.6 and Lemma 1.3, part 2, from the case 3.5, the case 3.5.5 and the case 3.5.5.4].
            2. $a[c/x]$ is an expression [Definition 2.1 and equality, from 3.5.5.4.1, 3.5.5.2 and the case 3.5.5].
         5. Case: the condition 1 is not true.
            1. $y$ is not free in $c,$ or $y$ is free in $c$ [Lemma 1.3, part 1, and Lemma 1.4, because this is decidable (§2.6)].
            2. Case: $y$ is not free in $c.$
               1. $a[c/x]$ is $(\lambda y : A[c/x].\ b[c/x])$ [Definition 2.6 and Lemma 1.3, from the case 3.5, the case 3.5.5, the case 3.5.5.5 and the case 3.5.5.5.2].
               2. $a[c/x]$ is an expression [Definition 2.1 and equality, from 3.5.5.5.2.1 and 3.5.5.2].
            3. Case: $y$ is free in $c.$
               1. There is a variable $z$ that is the new variable for the string $b\ c$ [equality and For some introduction, with $\mathsf v_n$ for $z,$ where $n$ is $\mathrm{new}(b\ c)$]. Take such a $z.$
               2. $a[c/x]$ is $(\lambda z : A[c/x].\ b\langle z/y\rangle[c/x])$ [Definition 2.6 and Lemma 1.3, part 3, from the case 3.5, the case 3.5.5, the case 3.5.5.5, the case 3.5.5.5.3 and 3.5.5.5.3.1].
               3. $b\langle z/y\rangle$ is an expression, and $|b\langle z/y\rangle |$ is $|b|$ [Lemma 2.5, from the case 3.5.5].
               4. $|b\langle z/y\rangle | < |a|$ [equality, from 3.5.5.1 and 3.5.5.5.3.3].
               5. $b\langle z/y\rangle[c/x]$ is an expression [from 3.3.7, with $b\langle z/y\rangle$ for $e,$ from 3.5.5.5.3.3 and 3.5.5.5.3.4].
               6. $a[c/x]$ is an expression [Definition 2.1 and equality, from 3.5.5.5.3.2, 3.5.5.2 and 3.5.5.5.3.5].
               7. $a[c/x]$ is an expression [by For some elimination, which ends the choice in 3.5.5.5.3.1, from 3.5.5.5.3.6. The letter $z$ is not free in this statement].
            4. $a[c/x]$ is an expression [by Or elimination on 3.5.5.5.1. Both cases end with this statement: 3.5.5.5.2.2 and 3.5.5.5.3.7].
         6. $a[c/x]$ is an expression [by Or elimination on 3.5.5.3. Both cases end with this statement: 3.5.5.4.2 and 3.5.5.5.4].
         7. $a[c/x]$ is an expression [by For some elimination, which ends the choice in 3.5.5, from 3.5.5.6. The letters $y,$ $A$ and $b$ are not free in this statement].
      6. Case: $a$ is $(\Pi y : A.\ b)$ for some $y$ and some expressions $A$ and $b.$
         1. $a[c/x]$ is an expression [the steps 3.5.5.1 to 3.5.5.7, with $\Pi$ for $\lambda$].
      7. $a[c/x]$ is an expression [by Or elimination on 3.5.1. All cases end with this statement: 3.5.2.4, 3.5.3.4, 3.5.4.5, 3.5.5.7 and 3.5.6.1].
   6. Case: $x$ is not free in $a.$
      1. $a[c/x]$ is $a$ [Definition 2.6, from the case 3.6].
      2. $a[c/x]$ is an expression [equality, from 3.6.1 and the supposition 3.2].
   7. $a[c/x]$ is an expression [by Or elimination on 3.4. Both cases end with this statement: 3.5.7 and 3.6.2].
   8. If $a$ is an expression and $|a| \le n + 1,$ then $a[c/x]$ is an expression [by If introduction, which ends the supposition 3.2].
   9. $N(n + 1)$ [by For every introduction, announced in 3.2].
   10. If $N(n),$ then $N(n + 1)$ [by If introduction, which ends the supposition 3.1].
   11. For every $n,$ if $N(n),$ then $N(n + 1)$ [by For every introduction, announced in 3.1].
4. $N(n)$ for every $n$ [Induction (§1.1), from 2.11 and 3.11].
5. Let $a$ be any expression.
6. $|a| \le |a|$ [Lemma 1.2, part 1, with $|a|$ for $k$].
7. $a[c/x]$ is an expression [from 4, with $|a|$ for $n,$ and from 5 and 6].
8. The same for every expression $a$ [by For every introduction, announced in 5].
9. If $c$ is an expression, then $a[c/x]$ is an expression, for every expression $a$ [by If introduction, which ends the supposition 1].
10. The same for every $x$ and $c$ [by For every introduction, announced in 1]. ∎

# Chapter 3. Judgments and derivations

This chapter gives the rules of $\mathbf T.$ What they allow us to conclude is written as
*judgments* (Definition 3.2), for example that a certain expression is an element of a certain type.
It has four sections:

- *Contexts and judgments* (§3.1);
- *Derivations and rules* (§3.2), where a *derivation* is defined (Definition 3.3);
- *Example: the identity function* (§3.3);
- *Checking a derivation* (§3.4).

## 3.1 Contexts and judgments

**Definition 3.1 (context).** A ***declaration*** is a string of signs $x : A,$ where $x$ is a
variable and $A$ an expression. A variable $x$ is ***declared*** in a list of declarations if
$x : A$ is an entry of the list for some $A.$ A ***context*** is a list of declarations in which no
variable is declared twice. That is, if it is $s, x : A, t,$ then $x$ is declared neither in $s$ nor
in $t.$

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

The last two judgments say this for all elements for which the variables declared in $\Gamma$ can
stand. What a judgment says helps to understand the rules, but is not used by them.

**Example.** The following is a judgment:

$$\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_1 : \mathsf v_0$$

It says: whatever type $\mathsf v_0$ in $\mathsf U_0$ and whatever element $\mathsf v_1$ of it are
given, $\mathsf v_1$ is an element of $\mathsf v_0.$

**Remark.** Whether something is a judgment depends only on how it is written. What it says need not
be correct. For example, $\vdash \mathsf U_1 : \mathsf U_0$ is a judgment, although $\mathsf U_1$ is
not meant to be an element of $\mathsf U_0.$

## 3.2 Derivations and rules

This section has four parts: *Contexts and variables* (§3.2.1), *Types* (§3.2.2), *Functions*
(§3.2.3), and *Equality* (§3.2.4).

**How to read the rules.** The rules are given in the four tables of §3.2.1 to §3.2.4. Each row is
one rule. For any choice of what its letters stand for, the judgment in the last column, the
***conclusion***, follows from the judgments in the second column, the ***premises***, if the other
conditions there are fulfilled. The letter $J$ stands for $a : A$ or $a \equiv b : A,$ that is, for
what comes after $\vdash$ in a judgment. $J[c/x]$ is $J$ with the substitution $[c/x]$ carried out
in each of its expressions.

**Definition 3.3 (derivation).** The ***derivable*** judgments are defined inductively (Definition
1.16) by these rules. A judgment follows from a list of judgments if it is the conclusion of a rule
whose premises are entries of the list, and whose other conditions are fulfilled. A ***derivation***
is a construction for this definition: a list of judgments in which each one follows from those
before it. It is written as a list of numbered steps.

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
| Function type | $\Gamma \vdash A : \mathsf U_i$ and $\Gamma, x : A \vdash B : \mathsf U_j,$ where $k$ is $\mathrm{max}(i, j)$ | $\Gamma \vdash (\Pi x : A.\ B) : \mathsf U_k$ |
| Conversion | $\Gamma \vdash a : A$ and $\Gamma \vdash A \equiv B : \mathsf U_i$ | $\Gamma \vdash a : B$ |

- *Universe.* Each universe is an element of the next one, and not of itself. If there were also a
  rule for $\mathsf U_0 : \mathsf U_0,$ the type $\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ would
  have an element: a function that gives an element of every type in $\mathsf U_0.$ This is known as
  Girard's paradox. We do not prove it here.
- *Function type.* $k$ is the larger of $i$ and $j$ (Definition 1.11). So a function type belongs to
  a universe that is at least as high as those of its direct parts.
- *Conversion.* Different expressions can stand for the same type. The rule says that they have the
  same elements. An example is given in §3.2.3.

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
  $x.$ For example, let $A$ be $(\lambda \mathsf v_0 : \mathsf U_1.\ \mathsf v_0)\ \mathsf U_0.$ The
  rule gives $\vdash A \equiv \mathsf U_0 : \mathsf U_1.$ By the rule *Conversion*, every element of
  $A$ is then an element of $\mathsf U_0.$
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
| Renaming in functions | $\Gamma \vdash (\lambda x : A.\ b) : C,$ and $z$ does not occur in $b$ | $\Gamma \vdash (\lambda x : A.\ b) \equiv (\lambda z : A.\ b\langle z/x \rangle) : C$ |
| Renaming in types | $\Gamma \vdash (\Pi x : A.\ B) : C,$ and $z$ does not occur in $B$ | $\Gamma \vdash (\Pi x : A.\ B) \equiv (\Pi z : A.\ B\langle z/x \rangle) : C$ |
| Equal applications | $\Gamma \vdash f \equiv g : (\Pi x : A.\ B)$ and $\Gamma \vdash a \equiv b : A$ | $\Gamma \vdash (f\ a) \equiv (g\ b) : B[a/x]$ |
| Equal functions | $\Gamma \vdash A \equiv A' : \mathsf U_i$ and $\Gamma, x : A \vdash b \equiv b' : B$ | $\Gamma \vdash (\lambda x : A.\ b) \equiv (\lambda x : A'.\ b') : (\Pi x : A.\ B)$ |
| Equal function types | $\Gamma \vdash A \equiv A' : \mathsf U_i$ and $\Gamma, x : A \vdash B \equiv B' : \mathsf U_j,$ with $k$ as in the rule Function type | $\Gamma \vdash (\Pi x : A.\ B) \equiv (\Pi x : A'.\ B') : \mathsf U_k$ |

- *Right side.* The left side of an equation is an element of $A$ too: use Symmetry, and then Right
  side.
- *Renaming in functions* and *Renaming in types* say that the name of a bound variable does not
  matter.
- *The last three rules* allow us to compute in the direct parts of an expression.

**Remark.** Substitution can turn an arrow into a function type that is not an arrow. For example,
$\mathsf v_0 \to \mathsf v_0$ stands for $\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0.$ The
substitution $[\mathsf v_2/\mathsf v_0]$ gives $\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2.$ But
$\mathsf v_2 \to \mathsf v_2$ stands for $\Pi \mathsf v_3 : \mathsf v_2.\ \mathsf v_2.$ The two
differ only in the name of the bound variable. The rule *Renaming in types* connects them.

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
3. We carry out the substitutions and renamings that the rule contains. We see whether the results are the same strings of signs as those in the step (Lemma 1.12).
4. We check the other conditions of the rule, for example that a variable is not declared in $\Gamma.$

All of this is done by calculating values of functions of the description and comparing strings of
signs. What the expressions stand for is never used.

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

**What chapter 0 relies on.** It says that the rules of $\mathbf T$ do not change any more after
they have been introduced, and that logics are introduced by defining types. This is right because
$\mathbf T$ gets a general form of inductive definitions (decision 5 in §8 of the proposal). This
form is not part of the trial.

**What became of the introduction of the earlier book.** The table shows where its parts are now:

| Earlier book | Here |
|---|---|
| Theories | §0.1. New is the comparison of theories with axioms and theories of types. |
| Object level and metatheory | §0.2 and §0.3. There are now three levels, because $\mathbf T$ is studied, and is also used to study others. |
| Extending a theory | §0.3.3. $\mathbf M$ was extended by definitions with stipulations. In $\mathbf T,$ types and names are defined instead. |
| Marks, symbols and strings | §0.4.1. The expressions of $\mathbf T$ do not speak about strings, so there are no two kinds of strings to keep apart. |
| Object-level systems as strings | §0.3.3. The formulas of a logic are now elements of a type. |
| Outside and inside; schematic letters | §0.3.1 and §0.4.2 |
| Where the description begins; the first three parts of the appendix | §0.5 |
| The second layer: sets, interpretations, soundness and consistency | Left out. §0.6 says what is therefore not proved. |

**What was checked.** These checks were made by a program written for this trial, which is not part
of the repository. It reads the steps and tables from this text.

- All 26 steps of §3.3 follow by the rules that they name, from the steps that they name.
- The tables in §2.5, §2.7 and §3.4 are correct.
- Lean accepts proofs of all lemmas of chapters 1 and 2. There, numbers, signs and lists are defined
  anew, so that no other facts about them are used. For Lemma 2.3, only the case in which $F$ occurs
  once on the right side was checked. For Lemmas 2.5 and 2.6, the equations of Definitions 2.4 to
  2.6 are taken as given.
- Another program checked the form of all proofs in chapters 1 and 2. Every step has a
  justification. Every supposition, case, choice and announcement is ended by its rule. And no step
  cites a step that depends on something that is no longer in force. The program does not check that
  a step really follows by the rule that it names.
- The functions of chapter 1 were calculated for small arguments. Lemmas 2.1 and 2.4, and the table
  in the proof of Lemma 2.3, were tested for about 11500 small expressions.
- Substitution as in Definition 2.6 lets no free variable become bound. This was tested in 46272
  cases.
- Lean accepts the identity function with the type of step 8, and this type as an element of
  $\mathsf U_1.$ It also accepts the equation of step 26. Lean writes `Type` for $\mathsf U_0$ and
  `Type 1` for $\mathsf U_1.$

Tests on small cases do not replace the proofs.

**What the trial shows.**

- *The base is small and exactly described.* The proofs of chapters 1 to 3 rest on what §1.1 takes
  as given, under six names. In strength, this is Heyting arithmetic. Everything else is proved, so
  chapter 1 has about 2000 lines, and section 0.1 of the earlier book has 162.
- *The size is larger.* Chapters 2 and 3 have about 1100 lines. Sections 0.2 and 0.3 of the earlier
  book, which do the same for $\mathbf M,$ have 662. The comparison is rough: they explain more, and
  they contain derived rules, which are missing here. On the other hand, their proofs about formulas
  are given in words, and the proofs here name each rule.
- *The rules are heavier.* There are 22 rules, and 10 of them are about equality alone. In
  $\mathbf M,$ there are 17 rules, and two are about equality. But $\mathbf M$ also needs axioms and
  defining stipulations, which this trial does not have.
- *Written derivations are long.* It takes 26 steps to define the identity function and to compute
  one value. After chapter 3, the book would need a shorter way of writing them, or Lean.
- *The hardest place is substitution* (§2.7), because of the renaming. The earlier chapter 0 has the
  same difficulty with its quantifiers.
