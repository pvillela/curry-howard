# Trial: a type theory built from signs

Written on 2026-12-23. This is part 1 of the trial that
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md), §9, describes:
chapters 1 to 3 of the proposed book in miniature. Chapter 0 was added on 2026-12-24. It can be
compared with sections 0.1 to 0.3 of the earlier book, which is on the branch `metatheory`. It
follows [style-rules-type-first.md](style-rules-type-first.md). It has not been reviewed by an
independent reader.

- *Chapter 0* is in a file of its own,
  [trial-type-theory-first-ch0-20261224.md](trial-type-theory-first-ch0-20261224.md). It says what a
  theory is, and how the Description, $\mathbf T$ and the systems studied in $\mathbf T$ are related.
- *Chapter 1* is in a file of its own,
  [trial-type-theory-first-ch1-20261223.md](trial-type-theory-first-ch1-20261223.md). It says what
  is taken as given, and proves what the other chapters need about numbers and lists.
- *Chapters 2 and 3* follow here.
- *Notes on the trial*, at the end, say what is left out, what was checked and how, and what the
  trial has shown. They do not belong to the proposed book.

# Chapter 2. Expressions

Chapters 2 and 3 describe the theory $\mathbf T.$ Like every theory, it has a formal language and
rules of inference (§0.1.1). So two things have to be described:

- *What can be written.* Whatever $\mathbf T$ speaks about is written as a string of signs of a
  certain kind, an *expression* (Definition 2.1). This is the subject of chapter 2.
- *What can be concluded.* The rules of $\mathbf T$ say what may be concluded from what. For example,
  one rule says: if we have concluded that $a$ is equal to $b,$ then we may also conclude that $b$
  is equal to $a.$ The rules of $\mathbf T$ are the subject of chapter 3. They are different from
  the rules of logic of §1.1.5.2, by which we prove statements about $\mathbf T.$

To state the rules, we need two functions on strings of signs: *renaming* (Definition 2.5) and
*substitution* (Definition 2.6). So they are defined in this chapter. It has seven sections:

- *What the theory speaks about* (§2.1);
- *The signs* (§2.2);
- *The forms of expressions* (§2.3);
- *Unique reading* (§2.4), on why a string of signs can have only one of these forms, and on how to
  define a function by one equation for each form;
- *Abbreviations* (§2.5);
- *Free and bound variables* (§2.6);
- *Substitution* (§2.7).

## 2.1 What the theory speaks about

This section says what $\mathbf T$ is meant to be about. It helps the reader to understand the
definitions and rules that follow. But no definition, rule or proof uses this section.

**Types and elements.** $\mathbf T$ speaks about types and their elements (§0.1.3). Each element is
an element of a type. In this trial, there are two kinds of types. They are described next.

**Universes.** Types are themselves elements of types. A type whose elements are types is called a
***universe***. There is one universe for each natural number: $\mathsf U_0,$ $\mathsf U_1,$
$\mathsf U_2$ and so on. Each of them is an element of the next: $\mathsf U_0$ is an element of
$\mathsf U_1,$ and so on.

**Functions.** $\mathbf T$ also speaks about functions. These are not the functions of §1.1.3, which
belong to the Description. From here on, a *function of the Description* is one in the sense of
§1.1.3. The word *function* alone means a function that $\mathbf T$ speaks about.

Let $A$ and $B$ be types. A function from $A$ to $B$ gives an element of $B$ for each element of
$A.$ As for the functions of the Description, the element of $A$ is called the argument, and what
the function gives for it is called its value for this argument. The functions from $A$ to $B$ are
the elements of a type, called a ***function type***.

**Dependent functions.** The type of the value may be different for different arguments. For
example, there is a function that takes each type $A$ in $\mathsf U_0$ to the function from $A$ to
$A$ whose value is always its argument. Its value for $A$ is a function from $A$ to $A,$ so the type
of the value depends on $A.$ A function for which the type of the value depends on the argument is
called a ***dependent function***. Dependent functions, too, are the elements of function types.

## 2.2 The signs

The table shows the signs that are used in this chapter. Each of them, with its number if it has
one, is a single sign (§1.1.1). The three other signs of §1.1.1, $\vdash,$ $\equiv$ and
$\mathsf{ctx},$ are used only in chapter 3. The comma is not a sign of $\mathbf T,$ but only a part
of our way of writing lists (§1.4.2).

| Signs | Name | Used for |
|---|---|---|
| $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ | ***variables*** | They stand for any element of a type. |
| $\mathsf U_0, \mathsf U_1, \mathsf U_2, \dots$ | ***universe signs*** | They stand for the universes. |
| $\lambda$ | lambda | It is used to write functions. |
| $\Pi$ | pi | It is used to write function types. |
| $\ulcorner$ and $\urcorner,$ the colon, and the dot | ***punctuation*** | They show what belongs together. |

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

**Parentheses.** The parentheses in the last three forms are signs of $\mathbf T.$ So $(a\ b)$ is
the string $\ulcorner\ a\ b\ \urcorner$ (§1.1.1). Around other terms, parentheses only show the
grouping, as in $(s\ t)\ u.$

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
| $F, G$ | functions of the Description |
| $X, Y, Z$ | terms, in the sense of §1.1.2 |

A small letter and its capital, such as $a$ and $A,$ are two different letters. We use $A,$ $B$ and
$C$ where something is meant to stand for a type. This only helps the reader. In the definitions and
rules, each letter may stand for anything in its row of the table, so $a$ may also stand for a type,
and $A$ for something that is not a type. Why there are no separate letters for types is explained
at the end of this section.

Different letters may stand for the same thing. Where two letters must stand for different things,
the text says so.

**Statements about expressions.** $\mathrm{Expr}(s)$ says that $s$ is an expression. It is the
statement $\mathrm{Ind}(s)$ of Definition 1.17 for the inductive definition above. In that
definition, $\mathrm{Follows}(c, w)$ is the disjunction of the five statements in this table, where
$c,$ $s$ and $t$ are any strings of signs, and $w$ is a list of such strings:

| Form | Statement |
|---|---|
| variable | $\bigvee k\ c = \mathsf v_k$ |
| universe sign | $\bigvee i\ c = \mathsf U_i$ |
| application | $\bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge c = \ulcorner\ s\ t\ \urcorner)$ |
| abstraction | $\bigvee k \bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge c = \ulcorner\ \lambda\ \mathsf v_k\ {:}\ s\ {.}\ t\ \urcorner)$ |
| function type | $\bigvee k \bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge c = \ulcorner\ \Pi\ \mathsf v_k\ {:}\ s\ {.}\ t\ \urcorner)$ |

If $\bigwedge$ or $\bigvee$ stands before a letter for variables or for expressions, the statement
is an abbreviation:

| Written | Stands for |
|---|---|
| $\bigwedge x\ P(x)$ | $\bigwedge k\ P(\mathsf v_k)$ |
| $\bigvee x\ P(x)$ | $\bigvee k\ P(\mathsf v_k)$ |
| $\bigwedge a\ P(a)$ | $\bigwedge s\ (\mathrm{Expr}(s) \Rightarrow P(s))$ |
| $\bigvee a\ P(a)$ | $\bigvee s\ (\mathrm{Expr}(s) \curlywedge P(s))$ |

The phrases of §1.2.2 are used in the same way. "Let $a$ be any expression" announces $a$ and
supposes $\mathrm{Expr}(a).$ The step that ends it stands for $\Rightarrow$ introduction and
$\bigwedge$ introduction. And after "Take such an $a$", $\mathrm{Expr}(a)$ is in force too.

**Example.** $(\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0)$ is an expression:

1. $\mathsf U_0$ is an expression, because it is a universe sign.
2. $\mathsf v_0$ is an expression, because it is a variable.
3. So $(\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0)$ has the form $(\lambda x : A.\ b),$ where $x$ is $\mathsf v_0,$ $A$ is the expression of step 1, and $b$ is the expression of step 2.

This expression is an abstraction, and consists of eight signs. It stands for the function that
gives each type in $\mathsf U_0$ itself as its value.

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
such as the function in the first example. The form of an expression does not always show whether
the expression stands for a type. For example, a variable can stand for a type or for a function.
Whether an expression stands for a type is concluded by the rules of chapter 3.

When we speak of the type $A,$ we mean the type for which the expression $A$ stands. In the same
way, the element $a$ is the element for which the expression $a$ stands.

**Remark.** An expression need not stand for anything. For example, $(\mathsf U_0\ \mathsf U_0)$ is
an expression, but $\mathsf U_0$ is not a function.

## 2.4 Unique reading

This section shows two things. An expression has only one form, and only one choice of direct parts
(Lemma 2.2). And a function can be defined for all expressions by one equation for each form (Lemma
2.3).

**Induction on expressions.** Expressions are defined inductively. So by part 3 of Lemma 1.15,
$\bigwedge a\ P(a)$ is proved for a property $P$ of strings of signs if these statements are proved:

1. $\bigwedge x\ P(x) \curlywedge \bigwedge i\ P(\mathsf U_i)$
2. $\bigwedge a \bigwedge b\ (P(a) \curlywedge P(b) \Rightarrow P((a\ b)))$
3. $\bigwedge x \bigwedge A \bigwedge b\ (P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b)))$
4. $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\Pi x : A.\ B)))$

A proof of this kind is called a proof by ***induction on expressions***. It has one part for each
form, in place of the parts *Base* and *Step*.

**The idea.** Take the string of signs of an application $(a\ b).$ To find its direct parts, we have
to find out where $a$ ends and $b$ begins. For abstractions and function types, we have the same
problem with $A.$ To find the end of a direct part, we go through the string of signs from its first
sign on, and count how many parentheses are open. The direct part ends as soon as this number is 0.
For example, take the string
$\ulcorner\ \mathsf v_0\ \mathsf v_1\ \urcorner\ \mathsf v_2\ \urcorner.$ It begins with the
expression $(\mathsf v_0\ \mathsf v_1)$:

| Sign | $\ulcorner$ | $\mathsf v_0$ | $\mathsf v_1$ | $\urcorner$ |
|---|---|---|---|---|
| Parentheses open after it | 1 | 1 | 1 | 0 |

The number 0 is reached after four signs. These four signs are the expression
$(\mathsf v_0\ \mathsf v_1).$ The rest of the string is $\mathsf v_2\ \urcorner.$

**Definition 2.2 (part and rest).** Suppose that $k$ parentheses are open before the sign $p.$ The
number of parentheses that are open after $p$ is the value $\mathrm{open}(p, k).$ The function
$\mathrm{open}$ is defined by cases on $p$:

| $p$ | $\mathrm{open}(p, k)$ |
|---|---|
| $\ulcorner$ | $k + 1$ |
| $\urcorner$ | $\mathrm{pred}(k),$ that is, the number before $k$ (§1.1.3.3) |
| any other sign | $k$ |

Suppose that $k$ parentheses are open before the string $s.$ The value $\mathrm{part}(s, k)$ is the
beginning of $s$ up to the first sign after which no parenthesis is open, and $\mathrm{rest}(s, k)$
is what follows in $s.$ If there is no such sign, the values are $s$ and $\varepsilon.$ The
functions $\mathrm{part}$ and $\mathrm{rest}$ are defined by recursion on their first argument. For
$\varepsilon,$ both values are $\varepsilon.$ For $p\ s,$ let $m$ be $\mathrm{open}(p, k)$:

| Value | if $m$ is 0 | otherwise |
|---|---|---|
| $\mathrm{part}(p\ s, k)$ | $p$ | $p\ \mathrm{part}(s, m)$ |
| $\mathrm{rest}(p\ s, k)$ | $s$ | $\mathrm{rest}(s, m)$ |

**Example.** Let $s$ be the string in the table above. $\mathrm{part}(s, 0)$ is
$\ulcorner\ \mathsf v_0\ \mathsf v_1\ \urcorner,$ and $\mathrm{rest}(s, 0)$ is
$\mathsf v_2\ \urcorner.$

Two properties of a string $s$ are used below. $Q_0(s)$ says what $\mathrm{part}$ and
$\mathrm{rest}$ give for $s\ t$ if no parenthesis is open before $s.$ $Q_1(s)$ says what they give
if $k + 1$ parentheses are open before $s$:

- $Q_0(s)$ is $\bigwedge t\ (\mathrm{part}(s\ t, 0) = s \curlywedge \mathrm{rest}(s\ t, 0) = t).$
- $Q_1(s)$ is
  $\bigwedge t \bigwedge k\ (\mathrm{part}(s\ t, k + 1) = s\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(s\ t, k + 1) = \mathrm{rest}(t, k + 1)).$

**Lemma 2.1 (reading a direct part).**

1. $p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p),$ for signs $p.$
2. $Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s').$
3. $Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner).$
4. $Q_0(a) \curlywedge Q_1(a),$ for expressions $a.$

*Proof of part 1.*

1. Let $p$ be any sign, and suppose that $p \ne \ulcorner \curlywedge p \ne \urcorner.$
2. Let $t$ be any string of signs and $k$ any number.
3. $\mathrm{open}(p, 0) = 0 \curlywedge \mathrm{open}(p, k + 1) = k + 1$ [Definition 2.2, from the supposition 1].
4. $\mathrm{part}(p\ t, 0) = p \curlywedge \mathrm{rest}(p\ t, 0) = t$ [Definition 2.2 and Lemma 1.3, part 2, from 3].
5. $k + 1 \ne 0$ [Numbers (§1.1)].
6. $\mathrm{part}(p\ t, k + 1) = p\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(p\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.3, part 3, from 3 and 5].
7. $Q_0(p) \curlywedge Q_1(p)$ [by $\bigwedge$ introduction, announced in 2, from 4 and 6].
8. $p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge p\ (p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $s$ and $s'$ be any strings of signs, and suppose that $Q_1(s) \curlywedge Q_1(s').$
2. Let $t$ be any string of signs and $k$ any number.
3. $\mathrm{part}(s\ s'\ t, k + 1) = s\ \mathrm{part}(s'\ t, k + 1) \curlywedge \mathrm{rest}(s\ s'\ t, k + 1) = \mathrm{rest}(s'\ t, k + 1)$ [the supposition 1 for $s,$ with $s'\ t$ for $t$].
4. $\mathrm{part}(s'\ t, k + 1) = s'\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(s'\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [the supposition 1 for $s'$].
5. $\mathrm{part}((s\ s')\ t, k + 1) = (s\ s')\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}((s\ s')\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [equality and grouping, from 3 and 4].
6. $Q_1(s\ s')$ [by $\bigwedge$ introduction, announced in 2, from 5].
7. $Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s')$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. $\bigwedge s \bigwedge s'\ (Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s'))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.* $w$ is the string $\ulcorner\ s\ \urcorner.$ So $w\ t$ is
$\ulcorner\ (s\ \urcorner\ t).$

1. Let $s$ be any string of signs, and suppose that $Q_1(s).$
2. We show that $Q_0(w).$
   1. Let $t$ be any string of signs.
   2. $\mathrm{open}(\ulcorner, 0) = 1$ [Definition 2.2], and $1 \ne 0$ [Numbers (§1.1)].
   3. $\mathrm{part}(w\ t, 0) = \ulcorner\ \mathrm{part}(s\ \urcorner\ t, 1) \curlywedge \mathrm{rest}(w\ t, 0) = \mathrm{rest}(s\ \urcorner\ t, 1)$ [Definition 2.2 and Lemma 1.3, part 3, from 2.2].
   4. $\mathrm{part}(s\ \urcorner\ t, 1) = s\ \mathrm{part}(\urcorner\ t, 1) \curlywedge \mathrm{rest}(s\ \urcorner\ t, 1) = \mathrm{rest}(\urcorner\ t, 1)$ [the supposition 1, with $\urcorner\ t$ for $t$ and $0$ for $k$].
   5. $\mathrm{open}(\urcorner, 1) = \mathrm{pred}(1)$ [Definition 2.2], and $\mathrm{pred}(1) = 0$ [definition of $\mathrm{pred}$ (§1.1.3.3)].
   6. $\mathrm{part}(\urcorner\ t, 1) = \urcorner \curlywedge \mathrm{rest}(\urcorner\ t, 1) = t$ [Definition 2.2 and Lemma 1.3, part 2, from 2.5].
   7. $\mathrm{part}(w\ t, 0) = w \curlywedge \mathrm{rest}(w\ t, 0) = t$ [equality, from 2.3, 2.4 and 2.6].
   8. $Q_0(w)$ [by $\bigwedge$ introduction, announced in 2.1, from 2.7].
3. We show that $Q_1(w).$
   1. Let $t$ be any string of signs and $k$ any number.
   2. $\mathrm{open}(\ulcorner, k + 1) = k + 2$ [Definition 2.2], and $k + 2 \ne 0$ [Numbers (§1.1)].
   3. $\mathrm{part}(w\ t, k + 1) = \ulcorner\ \mathrm{part}(s\ \urcorner\ t, k + 2) \curlywedge \mathrm{rest}(w\ t, k + 1) = \mathrm{rest}(s\ \urcorner\ t, k + 2)$ [Definition 2.2 and Lemma 1.3, part 3, from 3.2].
   4. $\mathrm{part}(s\ \urcorner\ t, k + 2) = s\ \mathrm{part}(\urcorner\ t, k + 2) \curlywedge \mathrm{rest}(s\ \urcorner\ t, k + 2) = \mathrm{rest}(\urcorner\ t, k + 2)$ [the supposition 1, with $\urcorner\ t$ for $t$ and $k + 1$ for $k$].
   5. $\mathrm{open}(\urcorner, k + 2) = \mathrm{pred}(k + 2)$ [Definition 2.2], and $\mathrm{pred}(k + 2) = k + 1$ [definition of $\mathrm{pred}$ (§1.1.3.3)], and $k + 1 \ne 0$ [Numbers (§1.1)].
   6. $\mathrm{part}(\urcorner\ t, k + 2) = \urcorner\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(\urcorner\ t, k + 2) = \mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.3, part 3, from 3.5].
   7. $\mathrm{part}(w\ t, k + 1) = w\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(w\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [equality and grouping, from 3.3, 3.4 and 3.6].
   8. $Q_1(w)$ [by $\bigwedge$ introduction, announced in 3.1, from 3.7].
4. $Q_0(w) \curlywedge Q_1(w)$ [conjunctions, from 2.8 and 3.8].
5. $Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge s\ (Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 4.* By induction on expressions, where $P(a)$ is $Q_0(a) \curlywedge Q_1(a).$

1. *Variables and universe signs.*
   1. Let $x$ be any variable and $i$ any number.
   2. $x \ne \ulcorner \curlywedge x \ne \urcorner$ [Signs (§1.1)], so $P(x)$ [part 1, with $x$ for $p$].
   3. $\mathsf U_i \ne \ulcorner \curlywedge \mathsf U_i \ne \urcorner$ [Signs (§1.1)], so $P(\mathsf U_i)$ [part 1, with $\mathsf U_i$ for $p$].
   4. $\bigwedge x\ P(x) \curlywedge \bigwedge i\ P(\mathsf U_i)$ [by $\bigwedge$ introduction, announced in 1.1, and conjunctions, from 1.2 and 1.3].
2. *Applications.*
   1. Let $a$ and $b$ be any expressions, and suppose that $P(a) \curlywedge P(b)$ (the induction hypothesis).
   2. $Q_1(a\ b)$ [part 2, with $a$ and $b$ for $s$ and $s',$ from the supposition 2.1].
   3. $P((a\ b))$ [part 3, with $a\ b$ for $s,$ from 2.2].
   4. $P(a) \curlywedge P(b) \Rightarrow P((a\ b))$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   5. $\bigwedge a \bigwedge b\ (P(a) \curlywedge P(b) \Rightarrow P((a\ b)))$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Abstractions.*
   1. Let $x$ be any variable, and $A$ and $b$ any expressions, and suppose that $P(A) \curlywedge P(b)$ (the induction hypothesis).
   2. $\lambda \ne \ulcorner \curlywedge \lambda \ne \urcorner$ [Signs (§1.1)], so $Q_1(\lambda)$ [part 1, with $\lambda$ for $p$].
   3. $x \ne \ulcorner \curlywedge x \ne \urcorner$ [Signs (§1.1)], so $Q_1(x)$ [part 1, with $x$ for $p$].
   4. ${:} \ne \ulcorner \curlywedge {:} \ne \urcorner$ [Signs (§1.1)], so $Q_1({:})$ [part 1, with ${:}$ for $p$].
   5. ${.} \ne \ulcorner \curlywedge {.} \ne \urcorner$ [Signs (§1.1)], so $Q_1({.})$ [part 1, with ${.}$ for $p$].
   6. $Q_1(\lambda x : A.\ b)$ [part 2, five times, for the strings $\lambda,$ $x,$ ${:},$ $A,$ ${.}$ and $b$ in this order, from 3.2, 3.3, 3.4, 3.5 and the supposition 3.1].
   7. $P((\lambda x : A.\ b))$ [part 3, with $\lambda x : A.\ b$ for $s,$ from 3.6].
   8. $P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b))$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   9. $\bigwedge x \bigwedge A \bigwedge b\ (P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b)))$ [by $\bigwedge$ introduction, announced in 3.1].
4. *Function types.* The steps are those of 3, with $\Pi$ for $\lambda$ and $B$ for $b.$ They end with:
   1. $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\Pi x : A.\ B)))$ [the steps 3.1 to 3.9, with $\Pi$ for $\lambda$ and $B$ for $b$].
5. $\bigwedge a\ P(a)$ [induction on expressions, from 1.4, 2.5, 3.9 and 4.1]. ∎

**The first two signs.** For a string of signs $s,$ we write $\mathrm{first}(s)$ for
$\mathrm{first}(s, \mathsf{ctx}).$ The first two signs of a string $c$ are $\mathrm{first}(c)$ and
$\mathrm{first}(\mathrm{tail}(c)).$ These two signs show which form an expression has. The table
gives a property for each form, by the numbers of the function $\mathrm{class}$ (§1.3.2). In the
property for applications, $K(p)$ is
$\mathrm{class}(p) = 9 \curlyvee \mathrm{class}(p) = 10 \curlyvee \mathrm{class}(p) = 2.$ So $K(p)$
says that $p$ is a variable, a universe sign or $\ulcorner.$

| Form | Property of $c$ | Its meaning |
|---|---|---|
| $x$ | $D_1(c)$ | $\mathrm{class}(\mathrm{first}(c)) = 9$ |
| $\mathsf U_i$ | $D_2(c)$ | $\mathrm{class}(\mathrm{first}(c)) = 10$ |
| $(a\ b)$ | $D_3(c)$ | $\mathrm{class}(\mathrm{first}(c)) = 2 \curlywedge K(\mathrm{first}(\mathrm{tail}(c)))$ |
| $(\lambda x : A.\ b)$ | $D_4(c)$ | $\mathrm{class}(\mathrm{first}(c)) = 2 \curlywedge \mathrm{class}(\mathrm{first}(\mathrm{tail}(c))) = 0$ |
| $(\Pi x : A.\ B)$ | $D_5(c)$ | $\mathrm{class}(\mathrm{first}(c)) = 2 \curlywedge \mathrm{class}(\mathrm{first}(\mathrm{tail}(c))) = 1$ |

**Lemma 2.2 (unique reading).** The letters $t$ and $t'$ stand for strings of signs.

1. $a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t'.$
2. $D_1(x) \curlywedge D_2(\mathsf U_i) \curlywedge D_3((a\ b)) \curlywedge D_4((\lambda x : A.\ b)) \curlywedge D_5((\Pi x : A.\ B)).$
3. $\sim\negthinspace (D(c) \curlywedge D'(c)),$ for every string of signs $c,$ if $D$ and $D'$ are two different ones of the five properties in the table.
4. $(a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b'.$
5. $(\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b'.$
6. $(\Pi x : A.\ B) = (\Pi x' : A'.\ B') \Rightarrow x = x' \curlywedge A = A' \curlywedge B = B'.$

So every expression has only one form: the property for its form is true [part 2], and none of the
others is [part 3]. There is also only one choice of the variable $x,$ of the number $i$ and of the
direct parts [parts 4 to 6]. For the forms $x$ and $\mathsf U_i,$ that there is only one choice is
given under the name Signs (§1.1).

*Proof of part 1.*

1. Let $a$ and $a'$ be any expressions, and $t$ and $t'$ any strings of signs, and suppose that $a\ t = a'\ t'.$
2. $\mathrm{part}(a\ t, 0) = a \curlywedge \mathrm{rest}(a\ t, 0) = t$ [Lemma 2.1, part 4].
3. $\mathrm{part}(a'\ t', 0) = a' \curlywedge \mathrm{rest}(a'\ t', 0) = t'$ [Lemma 2.1, part 4, with $a'$ and $t'$ for $a$ and $t$].
4. $a = a' \curlywedge t = t'$ [equality, from 2, 3 and the supposition 1].
5. $a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge a \bigwedge a' \bigwedge t \bigwedge t'\ (a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. We show that $\bigwedge a \bigwedge t\ K(\mathrm{first}(a\ t)).$
   1. Let $a$ be any expression and $t$ any string of signs.
   2. $\bigvee x\ a = x \curlyvee \bigvee i\ a = \mathsf U_i \curlyvee \bigvee s\ a = \ulcorner\ s$ [Lemma 1.15, part 2, and Definition 2.1].
   3. Case: $\bigvee x\ a = x.$ Take such an $x.$
      1. $\mathrm{first}(a\ t) = x$ [Definition 1.15 and equality, from the case 1.3].
      2. $\mathrm{class}(x) = 9$ [definition of $\mathrm{class}$].
      3. $K(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.3.1 and 1.3.2].
      4. $K(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.3, from 1.3.3. The letter $x$ is not free in this statement].
   4. Case: $\bigvee i\ a = \mathsf U_i.$ Take such an $i.$
      1. $\mathrm{first}(a\ t) = \mathsf U_i$ [Definition 1.15 and equality, from the case 1.4].
      2. $\mathrm{class}(\mathsf U_i) = 10$ [definition of $\mathrm{class}$].
      3. $K(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.4.1 and 1.4.2].
      4. $K(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.4, from 1.4.3. The letter $i$ is not free in this statement].
   5. Case: $\bigvee s\ a = \ulcorner\ s.$ Take such an $s.$
      1. $\mathrm{first}(a\ t) = \ulcorner$ [Definition 1.15, equality and grouping, from the case 1.5].
      2. $\mathrm{class}(\ulcorner) = 2$ [definition of $\mathrm{class}$].
      3. $K(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.5.1 and 1.5.2].
      4. $K(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.5, from 1.5.3. The letter $s$ is not free in this statement].
   6. $K(\mathrm{first}(a\ t))$ [by $\curlyvee$ elimination on 1.2. All cases end with this statement: 1.3.4, 1.4.4 and 1.5.4].
   7. $\bigwedge a \bigwedge t\ K(\mathrm{first}(a\ t))$ [by $\bigwedge$ introduction, announced in 1.1].
2. Let $x$ be any variable, $i$ any number, and $a,$ $b,$ $A$ and $B$ any expressions.
3. $D_1(x)$ [Definition 1.15 and definition of $\mathrm{class}$].
4. $D_2(\mathsf U_i)$ [Definition 1.15 and definition of $\mathrm{class}$].
5. $\mathrm{class}(\mathrm{first}((a\ b))) = 2$ [Definition 1.15 and definition of $\mathrm{class}$].
6. $\mathrm{tail}((a\ b)) = a\ b\ \urcorner$ [Definition 1.15].
7. $K(\mathrm{first}(a\ b\ \urcorner))$ [from 1.7, with $b\ \urcorner$ for $t$].
8. $D_3((a\ b))$ [equality and conjunctions, from 5, 6 and 7].
9. $D_4((\lambda x : A.\ b))$ [Definition 1.15 and definition of $\mathrm{class},$ twice, and conjunctions].
10. $D_5((\Pi x : A.\ B))$ [Definition 1.15 and definition of $\mathrm{class},$ twice, and conjunctions].
11. $D_1(x) \curlywedge D_2(\mathsf U_i) \curlywedge D_3((a\ b)) \curlywedge D_4((\lambda x : A.\ b)) \curlywedge D_5((\Pi x : A.\ B))$ [conjunctions, from 3, 4, 8, 9 and 10].
12. $\bigwedge x \bigwedge i \bigwedge a \bigwedge b \bigwedge A \bigwedge B\ (D_1(x) \curlywedge D_2(\mathsf U_i) \curlywedge D_3((a\ b)) \curlywedge D_4((\lambda x : A.\ b)) \curlywedge D_5((\Pi x : A.\ B)))$ [by $\bigwedge$ introduction, announced in 2]. ∎

*Proof of part 3.* There are ten pairs of properties. For $D_3$ and $D_4,$ the proof is as follows,
where $q$ is $\mathrm{first}(\mathrm{tail}(c))$:

1. Let $c$ be any string of signs, and suppose that $D_3(c) \curlywedge D_4(c).$
2. $\mathrm{class}(q) = 0$ [conjunctions, from the supposition 1].
3. $\mathrm{class}(q) = 9 \curlyvee \mathrm{class}(q) = 10 \curlyvee \mathrm{class}(q) = 2$ [conjunctions, from the supposition 1].
4. Case: $\mathrm{class}(q) = 9.$
   1. $9 = 0$ [equality, from 2 and the case 4], and $9 \ne 0$ [Numbers (§1.1)].
   2. $\sharp$ [by $\Rightarrow$ elimination, from 4.1].
5. Case: $\mathrm{class}(q) = 10.$
   1. $10 = 0$ [equality, from 2 and the case 5], and $10 \ne 0$ [Numbers (§1.1)].
   2. $\sharp$ [by $\Rightarrow$ elimination, from 5.1].
6. Case: $\mathrm{class}(q) = 2.$
   1. $2 = 0$ [equality, from 2 and the case 6], and $2 \ne 0$ [Numbers (§1.1)].
   2. $\sharp$ [by $\Rightarrow$ elimination, from 6.1].
7. $\sharp$ [by $\curlyvee$ elimination on 3. All cases end with this statement: 4.2, 5.2 and 6.2].
8. $\sim\negthinspace (D_3(c) \curlywedge D_4(c))$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge c\ \sim\negthinspace (D_3(c) \curlywedge D_4(c))$ [by $\bigwedge$ introduction, announced in 1]. ∎

For $D_3$ and $D_5,$ the steps are the same, with $D_5$ for $D_4$ and $1$ for $0.$ For the other
eight pairs, the table gives a term $X$ and two different numbers $m$ and $n$:

| $D$ | $D'$ | $X$ | $m$ | $n$ |
|---|---|---|---|---|
| $D_1$ | $D_2$ | $\mathrm{class}(\mathrm{first}(c))$ | 9 | 10 |
| $D_1$ | $D_3,$ $D_4$ or $D_5$ | $\mathrm{class}(\mathrm{first}(c))$ | 9 | 2 |
| $D_2$ | $D_3,$ $D_4$ or $D_5$ | $\mathrm{class}(\mathrm{first}(c))$ | 10 | 2 |
| $D_4$ | $D_5$ | $\mathrm{class}(\mathrm{first}(\mathrm{tail}(c)))$ | 0 | 1 |

*Proof for these pairs.*

1. Let $c$ be any string of signs, and suppose that $D(c) \curlywedge D'(c).$
2. $X = m \curlywedge X = n$ [conjunctions, from the supposition 1].
3. $m = n$ [equality, from 2], and $m \ne n$ [Numbers (§1.1)].
4. $\sharp$ [by $\Rightarrow$ elimination, from 3].
5. $\sim\negthinspace (D(c) \curlywedge D'(c))$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge c\ \sim\negthinspace (D(c) \curlywedge D'(c))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 4.*

1. Let $a,$ $b,$ $a'$ and $b'$ be any expressions, and suppose that $(a\ b) = (a'\ b').$
2. $a\ b\ \urcorner = a'\ b'\ \urcorner$ [Splitting (§1.1), from the supposition 1].
3. $a = a' \curlywedge b\ \urcorner = b'\ \urcorner$ [part 1, with $b\ \urcorner$ and $b'\ \urcorner$ for $t$ and $t',$ from 2].
4. $b = b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ and $\urcorner$ for $t$ and $t',$ from 3].
5. $a = a' \curlywedge b = b'$ [conjunctions, from 3 and 4].
6. $(a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge a \bigwedge b \bigwedge a' \bigwedge b'\ ((a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 5.*

1. Let $x$ and $x'$ be any variables, and $A,$ $b,$ $A'$ and $b'$ any expressions, and suppose that $(\lambda x : A.\ b) = (\lambda x' : A'.\ b').$
2. $x\ {:}\ A\ {.}\ b\ \urcorner = x'\ {:}\ A'\ {.}\ b'\ \urcorner$ [Splitting (§1.1), twice, from the supposition 1].
3. $x = x' \curlywedge {:}\ A\ {.}\ b\ \urcorner = {:}\ A'\ {.}\ b'\ \urcorner$ [Splitting (§1.1), from 2].
4. $A\ {.}\ b\ \urcorner = A'\ {.}\ b'\ \urcorner$ [Splitting (§1.1), from 3].
5. $A = A' \curlywedge {.}\ b\ \urcorner = {.}\ b'\ \urcorner$ [part 1, with $A$ and $A'$ for $a$ and $a',$ from 4].
6. $b\ \urcorner = b'\ \urcorner$ [Splitting (§1.1), from 5].
7. $b = b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ from 6].
8. $x = x' \curlywedge A = A' \curlywedge b = b'$ [conjunctions, from 3, 5 and 7].
9. $(\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
10. $\bigwedge x \bigwedge x' \bigwedge A \bigwedge b \bigwedge A' \bigwedge b'\ ((\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 6.* The steps are those of the proof of part 5, with $\Pi$ for $\lambda,$ $B$ for
$b,$ and $B'$ for $b'.$ ∎

**Functions of expressions.** We often want to define a function by one equation for each form of
expressions. For example, let $\mathrm{lam}(c)$ be the number of abstractions in the expression $c.$
It is natural to define $\mathrm{lam}$ as follows:

| Form of $c$ | $\mathrm{lam}(c)$ |
|---|---|
| $x$ or $\mathsf U_i$ | 0 |
| $(a\ b)$ | $\mathrm{lam}(a) + \mathrm{lam}(b)$ |
| $(\lambda x : A.\ b)$ | $\mathrm{lam}(A) + \mathrm{lam}(b) + 1$ |
| $(\Pi x : A.\ B)$ | $\mathrm{lam}(A) + \mathrm{lam}(B)$ |

For example, let $c$ be $((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0).$ The
value for the abstraction is $0 + 0 + 1,$ so the value for $c$ is $1 + 0,$ which is 1.

But an expression is a list of signs, and §1.1.3.4 allows recursion only from $p :: s$ to $s,$ and
not to the direct parts. The next lemma shows that a definition by one equation for each form gives
a function nevertheless.

**Lemma 2.3 (recursion on expressions).**

*Letters:* five equations, one for each form of expressions. Each of them is written $F(E, r) = R.$
$E$ is one of these terms:

$$x \qquad \mathsf U_i \qquad (a\ b) \qquad (\lambda x : A.\ b) \qquad (\Pi x : A.\ B)$$

The letter $r$ stands for the other arguments of $F.$ There may be no other arguments, or several.
The five terms $R$ are of the same kind. Each letter in $R$ is $r,$ or occurs in the term $E$ of the
same equation. The terms $R$ may contain earlier function symbols, and also $F$ itself, in the form
$F(Z, Y).$ For each such term $F(Z, Y),$ two conditions must be fulfilled:

1. $F$ does not occur in the terms $Z$ and $Y.$
2. $\mathrm{Expr}(Z) \curlywedge |Z| < |E|$ has been proved.

*Instance:* let the five equations be those for $\mathrm{lam}.$ There are no other arguments $r.$
The third equation is $\mathrm{lam}((a\ b)) = \mathrm{lam}(a) + \mathrm{lam}(b).$ In it, $E$ is
$(a\ b),$ and $Z$ is $a$ in $\mathrm{lam}(a),$ and $b$ in $\mathrm{lam}(b).$

*Statement:* There is a function $F$ for which each of the five equations is proved, for all objects
for which its letters can stand.

We say that $F$ is defined by ***recursion on expressions***. The direct parts of an expression are
shorter than the expression [Lemma 1.9, part 3]. So $Z$ can be a direct part, as in the definition
of $\mathrm{lam}.$

*Proof.* We define a function $G$ by recursion on a number $k,$ which limits how often the equations
are used. Then we show that this number does not matter, if it is large enough. The proof is written
for any choice of the five equations. For a particular choice, a step about "each $F(Z, Y)$" stands
for one step for each term of this form in the five terms $R,$ and a step about "each of the five
equations" stands for five steps.

*The letters.* Let $c$ be a string of signs, and let $t$ be $\mathrm{tail}(c)$ and $u$ be
$\mathrm{tail}(\mathrm{tail}(\mathrm{tail}(t))).$ The table gives a term for each letter in $E.$

| $E$ | Letters |
|---|---|
| $x$ | $x$ is $\mathrm{first}(c)$ |
| $\mathsf U_i$ | $i$ is $\mathrm{index}(\mathrm{first}(c))$ |
| $(\lambda x : A.\ b)$ | $x$ is $\mathrm{first}(\mathrm{tail}(t)),$ $A$ is $\mathrm{part}(u, 0),$ and $b$ is $\mathrm{part}(\mathrm{tail}(\mathrm{rest}(u, 0)), 0)$ |
| $(\Pi x : A.\ B)$ | as for $\lambda,$ with $B$ for $b$ |
| $(a\ b)$ | $a$ is $\mathrm{part}(t, 0),$ and $b$ is $\mathrm{part}(\mathrm{rest}(t, 0), 0)$ |

*The function* $G.$ For each of the five equations, $R_k$ is the term $R$ with $G(k, Z, Y)$ in place
of each $F(Z, Y).$ The function $G$ is defined by recursion on its first argument:

- $G(0, c, r)$ is 0 if the values are numbers, $\lambda$ if they are signs, and $\varepsilon$ if
  they are lists. Which object is taken does not matter.
- $G(k + 1, c, r)$ is defined by cases. The conditions are $D_1(c),$ $D_2(c),$ $D_4(c)$ and $D_5(c)$
  in this order (§2.4), and they are decidable [Lemmas 1.4 and 1.5]. If one of them is true, the
  value is $R_k$ for the equation of this form. Otherwise, it is $R_k$ for the form $(a\ b).$ In
  each case, the terms of the table are put for the letters in $E.$

*The function* $F$ is given by the explicit definition $F(c, r) = G(|c|, c, r).$

$N(n)$ is
$\bigwedge c \bigwedge k \bigwedge l \bigwedge r\ (|c| \le n \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)),$
where the letter $c$ stands for expressions.

1. We show that the terms in the table are correct if $c$ is $E.$
   1. Let $x$ be any variable, $i$ any number, and $a,$ $b,$ $A$ and $B$ any expressions.
   2. $\mathrm{first}(x) = x$ [Definition 1.15].
   3. $\mathrm{index}(\mathrm{first}(\mathsf U_i)) = i$ [Definition 1.15 and definition of $\mathrm{index}$].
   4. $\mathrm{tail}((a\ b)) = a\ b\ \urcorner$ [Definition 1.15].
   5. $\mathrm{part}(a\ b\ \urcorner, 0) = a \curlywedge \mathrm{rest}(a\ b\ \urcorner, 0) = b\ \urcorner$ [Lemma 2.1, part 4, with $b\ \urcorner$ for $t$].
   6. $\mathrm{part}(b\ \urcorner, 0) = b$ [Lemma 2.1, part 4, with $b$ for $a$ and $\urcorner$ for $t$].
   7. $\mathrm{tail}((\lambda x : A.\ b)) = \lambda\ x\ {:}\ A\ {.}\ b\ \urcorner$ [Definition 1.15].
   8. $\mathrm{first}(\mathrm{tail}(\lambda\ x\ {:}\ A\ {.}\ b\ \urcorner)) = x$ [Definition 1.15, twice].
   9. $\mathrm{tail}(\mathrm{tail}(\mathrm{tail}(\lambda\ x\ {:}\ A\ {.}\ b\ \urcorner))) = A\ {.}\ b\ \urcorner$ [Definition 1.15, three times].
   10. $\mathrm{part}(A\ {.}\ b\ \urcorner, 0) = A \curlywedge \mathrm{rest}(A\ {.}\ b\ \urcorner, 0) = {.}\ b\ \urcorner$ [Lemma 2.1, part 4, with $A$ for $a$ and ${.}\ b\ \urcorner$ for $t$].
   11. $\mathrm{tail}({.}\ b\ \urcorner) = b\ \urcorner$ [Definition 1.15].
   12. For $(\Pi x : A.\ B),$ the same equations are true [the steps 1.7 to 1.11 and 1.6, with $\Pi$ for $\lambda$ and $B$ for $b$].
   13. For each letter in $E,$ the term in the table is equal to the letter if $c$ is $E$ [equality, from 1.2 to 1.12].
   14. The same for every $x,$ $i,$ $a,$ $b,$ $A$ and $B$ [by $\bigwedge$ introduction, announced in 1.1, from 1.13].
2. For each of the five equations, $G(k + 1, E, r) = R_k,$ for every $k$ and $r$ and for all letters in $E$ [definition of $G$ and Lemma 1.3, from 1.14 and Lemma 2.2, parts 2 and 3].
3. We show that $\bigwedge c \bigvee m\ |c| = m + 1,$ where $c$ stands for expressions.
   1. Let $c$ be any expression.
   2. $\bigvee p \bigvee s\ c = p\ s$ [Lemma 1.15, part 2, and Definition 2.1]. Take such $p$ and $s.$
   3. $|p\ s| = |s| + 1$ [Definition 1.12].
   4. $\bigvee m\ |c| = m + 1$ [equality and $\bigvee$ introduction, with $|s|$ for $m,$ from 3.2 and 3.3].
   5. $\bigvee m\ |c| = m + 1$ [by $\bigvee$ elimination, which ends the choice in 3.2, from 3.4. The letters $p$ and $s$ are not free in this statement].
   6. $\bigwedge c \bigvee m\ |c| = m + 1$ [by $\bigwedge$ introduction, announced in 3.1].
4. *Base.*
   1. Let $c$ be any expression, $k$ and $l$ any numbers and $r$ any object, and suppose that $|c| \le 0 \curlywedge |c| \le k \curlywedge |c| \le l.$
   2. $\bigvee m\ |c| = m + 1$ [from 3.6]. Take such an $m.$
   3. $m + 1 \le 0$ [equality, from 4.2 and the supposition 4.1].
   4. $m < 0$ [Definition 1.8, from 4.3].
   5. $\sim\negthinspace (m < 0)$ [Lemma 1.2, part 7, with $m$ for $k$].
   6. $\sharp$ [by $\Rightarrow$ elimination, from 4.5 and 4.4].
   7. $G(k, c, r) = G(l, c, r)$ [by $\sharp$ elimination, from 4.6].
   8. $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination, which ends the choice in 4.2, from 4.7. The letter $m$ is not free in this statement].
   9. $|c| \le 0 \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   10. $N(0)$ [by $\bigwedge$ introduction, announced in 4.1].
5. *Step.*
   1. Let $n$ be any number, and suppose that $N(n)$ (the induction hypothesis).
   2. Let $c$ be any expression, $k$ and $l$ any numbers and $r$ any object, and suppose that $|c| \le n + 1 \curlywedge |c| \le k \curlywedge |c| \le l.$
   3. $\bigvee x\ c = x \curlyvee \bigvee i\ c = \mathsf U_i \curlyvee \bigvee a \bigvee b\ c = (a\ b) \curlyvee \bigvee x \bigvee A \bigvee b\ c = (\lambda x : A.\ b) \curlyvee \bigvee x \bigvee A \bigvee B\ c = (\Pi x : A.\ B)$ [Lemma 1.15, part 2, and Definition 2.1].
   4. Case: $c = E,$ for one of the five equations, and for some objects for which the letters in $E$ stand. The steps are the same in all five cases. Take such objects.
      1. $\bigvee m\ |c| = m + 1$ [from 3.6]. Take such an $m.$
      2. $\bigvee j\ k = (m + 1) + j \curlywedge \bigvee j'\ l = (m + 1) + j'$ [Definition 1.8 and equality, from 5.4.1 and the supposition 5.2]. Take such $j$ and $j'.$
      3. $k = (m + j) + 1 \curlywedge l = (m + j') + 1$ [sums, from 5.4.2].
      4. For each $F(Z, Y)$ in $R,$ $\mathrm{Expr}(Z) \curlywedge |Z| < |c|$ [condition 2 of the lemma and equality, from the case 5.4].
      5. For each of these $Z,$ $|Z| + 1 \le |c|$ [Definition 1.8, from 5.4.4].
      6. For each of these $Z,$ $|Z| + 1 \le n + 1 \curlywedge |Z| + 1 \le (m + j) + 1 \curlywedge |Z| + 1 \le (m + j') + 1$ [Lemma 1.2, part 2, and equality, from 5.4.3, 5.4.5 and the supposition 5.2].
      7. For each of these $Z,$ $|Z| \le n \curlywedge |Z| \le m + j \curlywedge |Z| \le m + j'$ [Lemma 1.2, part 3, from 5.4.6].
      8. For each of these $Z$ and $Y,$ $G(m + j, Z, Y) = G(m + j', Z, Y)$ [the supposition 5.1, with $Z,$ $m + j,$ $m + j'$ and $Y$ for $c,$ $k,$ $l$ and $r,$ from 5.4.4 and 5.4.7].
      9. $G((m + j) + 1, c, r) = R_{m + j} \curlywedge G((m + j') + 1, c, r) = R_{m + j'}$ [equality, from 2 and the case 5.4].
      10. $R_{m + j} = R_{m + j'}$ [equality, from 5.4.8].
      11. $G(k, c, r) = G(l, c, r)$ [equality, from 5.4.3, 5.4.9 and 5.4.10].
      12. $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination, which ends the choices in 5.4, 5.4.1 and 5.4.2, from 5.4.11. The letters in $E$ and the letters $m,$ $j$ and $j'$ are not free in this statement].
   5. $G(k, c, r) = G(l, c, r)$ [by $\curlyvee$ elimination on 5.3. All five cases end with this statement: 5.4.12].
   6. $|c| \le n + 1 \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)$ [by $\Rightarrow$ introduction, which ends the supposition 5.2].
   7. $N(n + 1)$ [by $\bigwedge$ introduction, announced in 5.2].
   8. $N(n) \Rightarrow N(n + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 5.1].
   9. $\bigwedge n\ (N(n) \Rightarrow N(n + 1))$ [by $\bigwedge$ introduction, announced in 5.1].
6. $\bigwedge n\ N(n)$ [Induction (§1.1), from 4.10 and 5.9].
7. We show that each of the five equations $F(E, r) = R$ is true.
   1. Let the letters in $E$ and $r$ stand for any objects of their kinds.
   2. $\bigvee m\ |E| = m + 1$ [from 3.6, with $E$ for $c$]. Take such an $m.$
   3. $F(E, r) = G(m + 1, E, r)$ [definition of $F$ and equality, from 7.2].
   4. $F(E, r) = R_m$ [equality, from 2 and 7.3].
   5. For each $F(Z, Y)$ in $R,$ $\mathrm{Expr}(Z) \curlywedge |Z| < |E|$ [condition 2 of the lemma].
   6. For each of these $Z,$ $|Z| + 1 \le m + 1$ [Definition 1.8 and equality, from 7.2 and 7.5].
   7. For each of these $Z,$ $|Z| \le m$ [Lemma 1.2, part 3, from 7.6].
   8. For each of these $Z,$ $|Z| \le |Z|$ [Lemma 1.2, part 1, with $|Z|$ for $k$].
   9. For each of these $Z$ and $Y,$ $G(m, Z, Y) = G(|Z|, Z, Y)$ [from 6, with $|Z|,$ $Z,$ $m,$ $|Z|$ and $Y$ for $n,$ $c,$ $k,$ $l$ and $r,$ from 7.5, 7.7 and 7.8].
   10. For each of these $Z$ and $Y,$ $G(m, Z, Y) = F(Z, Y)$ [definition of $F$ and equality, from 7.9].
   11. $F(E, r) = R$ [equality, from 7.4 and 7.10].
   12. $F(E, r) = R$ [by $\bigvee$ elimination, which ends the choice in 7.2, from 7.11. The letter $m$ is not free in this statement].
   13. $F(E, r) = R,$ for all objects for which the letters in $E$ and $r$ can stand [by $\bigwedge$ introduction, announced in 7.1]. ∎

## 2.5 Abbreviations

To make expressions easier to read, we allow four abbreviations. The abbreviations belong to the
Description, and not to $\mathbf T.$ When we speak of an abbreviated expression, we mean the
expression that it stands for.

**Outer parentheses.** The parentheses around a whole expression are omitted if it stands alone.
They are also omitted around a direct part that stands between a colon and a dot, or after a dot.

**Several arguments.** $a\ b\ c$ stands for $((a\ b)\ c).$

**Names.** We may introduce a name for a particular expression, and write it in place of the
expression.

**Arrows.** If $x$ does not occur in $B,$ we want to write $A \to B$ for $\Pi x : A.\ B,$ without
naming $x.$ So we have to fix which variable $x$ is meant. We take the variable whose number is
larger by 1 than the largest number of a variable in $B,$ and $\mathsf v_0$ if there is no variable
in $B.$

**Definition 2.3 (new variable).** The function $\mathrm{next}$ is defined by cases. Its value for
$\mathsf v_k$ is $k + 1,$ and its value for any other sign is 0. The function $\mathrm{new}$ is
defined by recursion on the string of signs $t$:

$$\mathrm{new}(\varepsilon) = 0 \qquad\qquad \mathrm{new}(p\ t) = \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$$

The ***new variable*** for $t$ is $\mathsf v_{n},$ where $n$ is $\mathrm{new}(t).$

**Example.** $\mathrm{new}(\mathsf v_0\ \mathsf v_3)$ is $\mathrm{max}(1, \mathrm{max}(4, 0)),$
which is 4. So for the string $\mathsf v_0\ \mathsf v_3,$ the new variable is $\mathsf v_4.$ For
$\mathsf U_5,$ it is $\mathsf v_0.$

**Lemma 2.4 (new variable).**

1. $\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t).$
2. $\sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t),$ where $n$ is $\mathrm{new}(t).$

*Proof of part 1.*

1. Let $k$ be any number. We use induction on lists, where $P(t)$ is $\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t).$
2. *Base.*
   1. Suppose that $\mathrm{Occurs}(\mathsf v_k, \varepsilon).$
   2. $\sim\negthinspace \mathrm{Occurs}(\mathsf v_k, \varepsilon)$ [Lemma 1.13, part 1].
   3. $\sharp$ [by $\Rightarrow$ elimination, from 2.2 and the supposition 2.1].
   4. $k + 1 \le \mathrm{new}(\varepsilon)$ [by $\sharp$ elimination, from 2.3].
   5. $P(\varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *Step.*
   1. Let $p$ be any sign and $t$ any string of signs, and suppose that $P(t)$ (the induction hypothesis).
   2. Suppose that $\mathrm{Occurs}(\mathsf v_k, p\ t).$
   3. $\mathrm{new}(p\ t) = \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Definition 2.3].
   4. $p = \mathsf v_k \curlyvee \mathrm{Occurs}(\mathsf v_k, t)$ [Lemma 1.13, part 2, from the supposition 3.2].
   5. Case: $p = \mathsf v_k.$
      1. $\mathrm{next}(p) = k + 1$ [Definition 2.3 and equality, from the case 3.5].
      2. $\mathrm{next}(p) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.6].
      3. $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 3.3, 3.5.1 and 3.5.2].
   6. Case: $\mathrm{Occurs}(\mathsf v_k, t).$
      1. $k + 1 \le \mathrm{new}(t)$ [by $\Rightarrow$ elimination, from the supposition 3.1 and the case 3.6].
      2. $\mathrm{new}(t) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.6].
      3. $k + 1 \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.2, part 2, from 3.6.1 and 3.6.2].
      4. $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 3.3 and 3.6.3].
   7. $k + 1 \le \mathrm{new}(p\ t)$ [by $\curlyvee$ elimination on 3.4. Both cases end with this statement: 3.5.3 and 3.6.4].
   8. $P(p\ t)$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   9. $P(t) \Rightarrow P(p\ t)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   10. $\bigwedge p \bigwedge t\ (P(t) \Rightarrow P(p\ t))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge t\ P(t)$ [Lemma 1.8, from 2.5 and 3.10].
5. $\bigwedge k \bigwedge t\ (\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t))$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 2.* $n$ is $\mathrm{new}(t).$ So $\mathsf v_n$ is the new variable for $t.$

1. Let $t$ be any string of signs, and suppose that $\mathrm{Occurs}(\mathsf v_n, t).$
2. $n + 1 \le n$ [part 1, with $n$ for $k,$ from the supposition 1].
3. $n < n$ [Definition 1.8, from 2].
4. $\sim\negthinspace (n < n)$ [Lemma 1.2, part 7, with $n$ for $k$].
5. $\sharp$ [by $\Rightarrow$ elimination, from 4 and 3].
6. $\sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge t\ \sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t)$ [by $\bigwedge$ introduction, announced in 1]. ∎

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

**Definition 2.4 (free).** A variable $x$ is ***free in an expression*** $e,$ written
$\mathrm{Free}(x, e),$ if $\mathrm{free}(e, x) = 1.$ The function $\mathrm{free}$ is defined by
recursion on expressions. Its value is 1 if the statement in the second column is true, and 0
otherwise:

| $e$ | Statement |
|---|---|
| a variable $y$ | $y = x$ |
| $\mathsf U_i$ | $\sharp$ |
| $(a\ b)$ | $\mathrm{Free}(x, a) \curlyvee \mathrm{Free}(x, b)$ |
| $(\lambda y : A.\ b)$ | $\mathrm{Free}(x, A) \curlyvee y \ne x \curlywedge \mathrm{Free}(x, b)$ |
| $(\Pi y : A.\ B)$ | $\mathrm{Free}(x, A) \curlyvee y \ne x \curlywedge \mathrm{Free}(x, B)$ |

This definition is allowed by Lemma 2.3. For example, $\mathrm{Free}(x, a)$ in the third row stands
for $\mathrm{free}(a, x) = 1,$ and $a$ is a direct part of $(a\ b).$ The statements are decidable
[Lemmas 1.4 and 1.5]. So for each row, $\mathrm{Free}(x, e) \Leftrightarrow P$ [Lemma 1.3], where
$P$ is the statement in the second column. $\mathrm{Free}(x, e)$ is also decidable, because it is an
equation between numbers.

In $(\lambda x : A.\ b)$ and $(\Pi x : A.\ B),$ we call $x$ the ***bound*** variable. The bound
variable only shows where the argument is used in $b$ or $B.$ So
$\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ and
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
| a variable $x$ | $z$ if $x = y,$ and $x$ otherwise |
| $\mathsf U_i$ | $\mathsf U_i$ |
| $(d\ f)$ | $(d\langle z/y \rangle\ f\langle z/y \rangle)$ |
| $(\lambda x : A.\ d)$ | $(\lambda x : A\langle z/y \rangle.\ d)$ if $x = y,$ and $(\lambda x : A\langle z/y \rangle.\ d\langle z/y \rangle)$ otherwise |
| $(\Pi x : A.\ d)$ | as for $\lambda,$ with $\Pi$ in place of $\lambda$ |

We use $b\langle z/y \rangle$ only if $z$ does not occur in $b.$

**Example.** Let $b$ be $\mathsf v_0\ (\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0).$ Then
$b\langle \mathsf v_1/\mathsf v_0 \rangle$ is
$\mathsf v_1\ (\lambda \mathsf v_0 : \mathsf v_1.\ \mathsf v_0).$ The last $\mathsf v_0$ is not
renamed, because it is bound.

**Lemma 2.5 (renaming).**
$\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|,$ for expressions $b.$

*Proof.*

1. Let $y$ and $z$ be any variables. We use induction on expressions, where $P(b)$ is $\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|.$
2. *Variables.*
   1. Let $x$ be any variable.
   2. $x = y \curlyvee x \ne y$ [Lemma 1.3, part 1, and Lemma 1.5, part 5].
   3. Case: $x = y.$
      1. $x\langle z/y\rangle = z$ [Definition 2.5 and Lemma 1.3, part 2, from the case 2.3].
      2. $\mathrm{Expr}(z)$ [Definition 2.1].
      3. $|z| = 1 \curlywedge |x| = 1$ [Definition 1.12, twice].
      4. $P(x)$ [equality and conjunctions, from 2.3.1, 2.3.2 and 2.3.3].
   4. Case: $x \ne y.$
      1. $x\langle z/y\rangle = x$ [Definition 2.5 and Lemma 1.3, part 3, from the case 2.4].
      2. $\mathrm{Expr}(x)$ [Definition 2.1].
      3. $P(x)$ [equality and conjunctions, from 2.4.1 and 2.4.2].
   5. $P(x)$ [by $\curlyvee$ elimination on 2.2. Both cases end with this statement: 2.3.4 and 2.4.3].
   6. $\bigwedge x\ P(x)$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Universe signs.*
   1. Let $i$ be any number.
   2. $\mathsf U_i\langle z/y\rangle = \mathsf U_i$ [Definition 2.5].
   3. $\mathrm{Expr}(\mathsf U_i)$ [Definition 2.1].
   4. $P(\mathsf U_i)$ [equality and conjunctions, from 3.2 and 3.3].
   5. $\bigwedge i\ P(\mathsf U_i)$ [by $\bigwedge$ introduction, announced in 3.1].
4. *Applications.*
   1. Let $d$ and $f$ be any expressions, and suppose that $P(d) \curlywedge P(f)$ (the induction hypothesis).
   2. $(d\ f)\langle z/y\rangle = (d\langle z/y\rangle\ f\langle z/y\rangle)$ [Definition 2.5].
   3. $\mathrm{Expr}((d\langle z/y\rangle\ f\langle z/y\rangle))$ [Definition 2.1, from the supposition 4.1].
   4. $|(d\langle z/y\rangle\ f\langle z/y\rangle)| = 1 + |d\langle z/y\rangle | + |f\langle z/y\rangle | + 1 \curlywedge |(d\ f)| = 1 + |d| + |f| + 1$ [Lemma 1.9, part 3, and Definition 1.12].
   5. $P((d\ f))$ [equality and conjunctions, from 4.2, 4.3, 4.4 and the supposition 4.1].
   6. $P(d) \curlywedge P(f) \Rightarrow P((d\ f))$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   7. $\bigwedge d \bigwedge f\ (P(d) \curlywedge P(f) \Rightarrow P((d\ f)))$ [by $\bigwedge$ introduction, announced in 4.1].
5. *Abstractions.*
   1. Let $x$ be any variable, and $A$ and $d$ any expressions, and suppose that $P(A) \curlywedge P(d)$ (the induction hypothesis).
   2. $|(\lambda x : A.\ d)| = 4 + |A| + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.12].
   3. $x = y \curlyvee x \ne y$ [Lemma 1.3, part 1, and Lemma 1.5, part 5].
   4. Case: $x = y.$
      1. $(\lambda x : A.\ d)\langle z/y\rangle = (\lambda x : A\langle z/y\rangle.\ d)$ [Definition 2.5 and Lemma 1.3, part 2, from the case 5.4].
      2. $\mathrm{Expr}((\lambda x : A\langle z/y\rangle.\ d))$ [Definition 2.1, from the supposition 5.1].
      3. $|(\lambda x : A\langle z/y\rangle.\ d)| = 4 + |A\langle z/y\rangle | + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.12].
      4. $P((\lambda x : A.\ d))$ [equality and conjunctions, from 5.2, 5.4.1, 5.4.2, 5.4.3 and the supposition 5.1].
   5. Case: $x \ne y.$
      1. $(\lambda x : A.\ d)\langle z/y\rangle = (\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)$ [Definition 2.5 and Lemma 1.3, part 3, from the case 5.5].
      2. $\mathrm{Expr}((\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle))$ [Definition 2.1, from the supposition 5.1].
      3. $|(\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)| = 4 + |A\langle z/y\rangle | + 1 + |d\langle z/y\rangle | + 1$ [Lemma 1.9, part 3, and Definition 1.12].
      4. $P((\lambda x : A.\ d))$ [equality and conjunctions, from 5.2, 5.5.1, 5.5.2, 5.5.3 and the supposition 5.1].
   6. $P((\lambda x : A.\ d))$ [by $\curlyvee$ elimination on 5.3. Both cases end with this statement: 5.4.4 and 5.5.4].
   7. $P(A) \curlywedge P(d) \Rightarrow P((\lambda x : A.\ d))$ [by $\Rightarrow$ introduction, which ends the supposition 5.1].
   8. $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\lambda x : A.\ d)))$ [by $\bigwedge$ introduction, announced in 5.1].
6. *Function types.* The steps are those of 5, with $\Pi$ for $\lambda.$ They end with:
   1. $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\Pi x : A.\ d)))$ [the steps 5.1 to 5.8, with $\Pi$ for $\lambda$].
7. $\bigwedge b\ P(b)$ [induction on expressions, from 2.6, 3.5, 4.7, 5.8 and 6.1].
8. $\bigwedge y \bigwedge z \bigwedge b\ P(b)$ [by $\bigwedge$ introduction, announced in 1, from 7]. ∎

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
| $(\lambda y : A.\ b)$ | 1. $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b)$ | $(\lambda y : A[c/x].\ b)$ |
| | 2. otherwise, if $\sim\negthinspace \mathrm{Free}(y, c)$ | $(\lambda y : A[c/x].\ b[c/x])$ |
| | 3. otherwise | $(\lambda z : A[c/x].\ b\langle z/y \rangle[c/x]),$ where $z$ is the new variable for the string $b\ c$ |
| $(\Pi y : A.\ b)$ | as for $\lambda$ | as for $\lambda,$ with $\Pi$ in place of $\lambda$ |

Definition 2.6 is allowed by Lemma 2.3:

- The conditions are decidable [Definition 2.4, and Lemmas 1.4 and 1.5].
- $[c/x]$ is applied to direct parts of $a,$ and in condition 3 to $b\langle z/y \rangle.$ The direct
  parts of $a$ are shorter than $a.$ $b\langle z/y \rangle$ is an expression with the same length as
  $b$ [Lemma 2.5], so it is shorter than $a$ too.

In condition 3, $z$ occurs neither in $b$ nor in $c$ [Lemma 2.4, and Lemma 1.13, part 3].

**Example.** The table shows one substitution for each of the three conditions. The last row is the
example given before the definition. The new variable for the string $\mathsf v_0\ \mathsf v_1$ is
$\mathsf v_2.$

| Condition | Substitution | Result |
|---|---|---|
| 1 | $(\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0)[\mathsf U_0/\mathsf v_0]$ | $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ |
| 2 | $(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)[\mathsf v_2/\mathsf v_0]$ | $\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2$ |
| 3 | $(\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_0)[\mathsf v_1/\mathsf v_0]$ | $\lambda \mathsf v_2 : \mathsf U_0.\ \mathsf v_1$ |

**Lemma 2.6 (substitution).** $\mathrm{Expr}(a[c/x]),$ for expressions $a$ and $c.$

*Proof.* $N(n)$ is $\bigwedge a\ (|a| \le n \Rightarrow \mathrm{Expr}(a[c/x])).$

1. Let $x$ be any variable and $c$ any expression. We use Induction on $n$ for the property $N(n).$
2. *Base.*
   1. Let $a$ be any expression, and suppose that $|a| \le 0.$
   2. $\bigvee p \bigvee s\ a = p\ s$ [Lemma 1.15, part 2, and Definition 2.1]. Take such $p$ and $s.$
   3. $|p\ s| = |s| + 1$ [Definition 1.12].
   4. $|s| + 1 \le 0$ [equality, from 2.2, 2.3 and the supposition 2.1].
   5. $|s| < 0$ [Definition 1.8, from 2.4].
   6. $\sim\negthinspace (|s| < 0)$ [Lemma 1.2, part 7, with $|s|$ for $k$].
   7. $\sharp$ [by $\Rightarrow$ elimination, from 2.6 and 2.5].
   8. $\mathrm{Expr}(a[c/x])$ [by $\sharp$ elimination, from 2.7].
   9. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 2.2, from 2.8. The letters $p$ and $s$ are not free in this statement].
   10. $|a| \le 0 \Rightarrow \mathrm{Expr}(a[c/x])$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   11. $N(0)$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Step.*
   1. Let $n$ be any number, and suppose that $N(n)$ (the induction hypothesis).
   2. Let $a$ be any expression, and suppose that $|a| \le n + 1.$
   3. We show that $\bigwedge e\ (|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x])).$
      1. Let $e$ be any expression, and suppose that $|e| < |a|.$
      2. $|e| + 1 \le |a|$ [Definition 1.8, from the supposition 3.3.1].
      3. $|e| + 1 \le n + 1$ [Lemma 1.2, part 2, from 3.3.2 and the supposition 3.2].
      4. $|e| \le n$ [Lemma 1.2, part 3, from 3.3.3].
      5. $\mathrm{Expr}(e[c/x])$ [the supposition 3.1, with $e$ for $a,$ from 3.3.4].
      6. $|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x])$ [by $\Rightarrow$ introduction, which ends the supposition 3.3.1].
      7. $\bigwedge e\ (|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x]))$ [by $\bigwedge$ introduction, announced in 3.3.1].
   4. $\mathrm{Free}(x, a) \curlyvee \sim\negthinspace \mathrm{Free}(x, a)$ [Lemma 1.3, part 1, because this is decidable (§2.6)].
   5. Case: $\mathrm{Free}(x, a).$
      1. $\bigvee y\ a = y \curlyvee \bigvee i\ a = \mathsf U_i \curlyvee \bigvee d \bigvee f\ a = (d\ f) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\lambda y : A.\ b) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\Pi y : A.\ b)$ [Lemma 1.15, part 2, and Definition 2.1].
      2. Case: $\bigvee y\ a = y.$ Take such a $y.$
         1. $y = x$ [Definition 2.4, from the case 3.5 and the case 3.5.2].
         2. $a[c/x] = c$ [Definition 2.6 and equality, from 3.5.2.1, the case 3.5 and the case 3.5.2].
         3. $\mathrm{Expr}(a[c/x])$ [equality, from 3.5.2.2 and 1].
         4. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.2, from 3.5.2.3. The letter $y$ is not free in this statement].
      3. Case: $\bigvee i\ a = \mathsf U_i.$ Take such an $i.$
         1. $\sim\negthinspace \mathrm{Free}(x, a)$ [Definition 2.4 and equality, from the case 3.5.3].
         2. $\sharp$ [by $\Rightarrow$ elimination, from 3.5.3.1 and the case 3.5].
         3. $\mathrm{Expr}(a[c/x])$ [by $\sharp$ elimination, from 3.5.3.2].
         4. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.3, from 3.5.3.3. The letter $i$ is not free in this statement].
      4. Case: $\bigvee d \bigvee f\ a = (d\ f).$ Take such $d$ and $f.$
         1. $|d| < |a| \curlywedge |f| < |a|$ [Lemma 1.9, part 3, Definition 1.12 and Definition 1.8, from the case 3.5.4].
         2. $\mathrm{Expr}(d[c/x]) \curlywedge \mathrm{Expr}(f[c/x])$ [from 3.3.7, twice, and 3.5.4.1].
         3. $a[c/x] = (d[c/x]\ f[c/x])$ [Definition 2.6, from the case 3.5 and the case 3.5.4].
         4. $\mathrm{Expr}(a[c/x])$ [Definition 2.1 and equality, from 3.5.4.2 and 3.5.4.3].
         5. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.4, from 3.5.4.4. The letters $d$ and $f$ are not free in this statement].
      5. Case: $\bigvee y \bigvee A \bigvee b\ a = (\lambda y : A.\ b).$ Take such $y,$ $A$ and $b.$
         1. $|A| < |a| \curlywedge |b| < |a|$ [Lemma 1.9, part 3, Definition 1.12 and Definition 1.8, from the case 3.5.5].
         2. $\mathrm{Expr}(A[c/x]) \curlywedge \mathrm{Expr}(b[c/x])$ [from 3.3.7, twice, and 3.5.5.1].
         3. $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b) \curlyvee \sim\negthinspace (y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b))$ [Lemma 1.3, part 1, and Lemma 1.4].
         4. Case: $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b).$
            1. $a[c/x] = (\lambda y : A[c/x].\ b)$ [Definition 2.6 and Lemma 1.3, part 2, from the case 3.5, the case 3.5.5 and the case 3.5.5.4].
            2. $\mathrm{Expr}(a[c/x])$ [Definition 2.1 and equality, from 3.5.5.4.1, 3.5.5.2 and the case 3.5.5].
         5. Case: $\sim\negthinspace (y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b)).$
            1. $\sim\negthinspace \mathrm{Free}(y, c) \curlyvee \mathrm{Free}(y, c)$ [Lemma 1.3, part 1, and Lemma 1.4, because this is decidable (§2.6)].
            2. Case: $\sim\negthinspace \mathrm{Free}(y, c).$
               1. $a[c/x] = (\lambda y : A[c/x].\ b[c/x])$ [Definition 2.6 and Lemma 1.3, from the case 3.5, the case 3.5.5, the case 3.5.5.5 and the case 3.5.5.5.2].
               2. $\mathrm{Expr}(a[c/x])$ [Definition 2.1 and equality, from 3.5.5.5.2.1 and 3.5.5.2].
            3. Case: $\mathrm{Free}(y, c).$
               1. $\bigvee z\ z = \mathsf v_{\mathrm{new}(b\ c)}$ [equality and $\bigvee$ introduction, with $\mathsf v_n$ for $z,$ where $n$ is $\mathrm{new}(b\ c)$]. Take such a $z.$
               2. $a[c/x] = (\lambda z : A[c/x].\ b\langle z/y\rangle[c/x])$ [Definition 2.6 and Lemma 1.3, part 3, from the case 3.5, the case 3.5.5, the case 3.5.5.5, the case 3.5.5.5.3 and 3.5.5.5.3.1].
               3. $\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|$ [Lemma 2.5, from the case 3.5.5].
               4. $|b\langle z/y\rangle | < |a|$ [equality, from 3.5.5.1 and 3.5.5.5.3.3].
               5. $\mathrm{Expr}(b\langle z/y\rangle[c/x])$ [from 3.3.7, with $b\langle z/y\rangle$ for $e,$ from 3.5.5.5.3.3 and 3.5.5.5.3.4].
               6. $\mathrm{Expr}(a[c/x])$ [Definition 2.1 and equality, from 3.5.5.5.3.2, 3.5.5.2 and 3.5.5.5.3.5].
               7. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.5.5.3.1, from 3.5.5.5.3.6. The letter $z$ is not free in this statement].
            4. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.5.5.5.1. Both cases end with this statement: 3.5.5.5.2.2 and 3.5.5.5.3.7].
         6. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.5.5.3. Both cases end with this statement: 3.5.5.4.2 and 3.5.5.5.4].
         7. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.5, from 3.5.5.6. The letters $y,$ $A$ and $b$ are not free in this statement].
      6. Case: $\bigvee y \bigvee A \bigvee b\ a = (\Pi y : A.\ b).$
         1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.5.1 to 3.5.5.7, with $\Pi$ for $\lambda$].
      7. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.5.1. All cases end with this statement: 3.5.2.4, 3.5.3.4, 3.5.4.5, 3.5.5.7 and 3.5.6.1].
   6. Case: $\sim\negthinspace \mathrm{Free}(x, a).$
      1. $a[c/x] = a$ [Definition 2.6, from the case 3.6].
      2. $\mathrm{Expr}(a[c/x])$ [equality, from 3.6.1 and 3.2].
   7. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.4. Both cases end with this statement: 3.5.7 and 3.6.2].
   8. $|a| \le n + 1 \Rightarrow \mathrm{Expr}(a[c/x])$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   9. $N(n + 1)$ [by $\bigwedge$ introduction, announced in 3.2].
   10. $N(n) \Rightarrow N(n + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   11. $\bigwedge n\ (N(n) \Rightarrow N(n + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge n\ N(n)$ [Induction (§1.1), from 2.11 and 3.11].
5. Let $a$ be any expression.
6. $|a| \le |a|$ [Lemma 1.2, part 1, with $|a|$ for $k$].
7. $\mathrm{Expr}(a[c/x])$ [from 4, with $|a|$ for $n,$ and from 5 and 6].
8. $\bigwedge a\ \mathrm{Expr}(a[c/x])$ [by $\bigwedge$ introduction, announced in 5].
9. $\bigwedge x \bigwedge c \bigwedge a\ \mathrm{Expr}(a[c/x])$ [by $\bigwedge$ introduction, announced in 1]. ∎

# Chapter 3. Judgments and derivations

This chapter gives the rules of $\mathbf T.$ The statements of $\mathbf T$ are called *judgments*
(Definition 3.2). Many of them say that something is an element of a certain type. The rules say
which statements of $\mathbf T$ may be concluded from which others. This chapter has four sections:

- *Contexts and judgments* (§3.1);
- *Derivations and rules* (§3.2), where a *derivation* is defined (Definition 3.3);
- *Example: the identity function* (§3.3);
- *Checking a derivation* (§3.4).

## 3.1 Contexts and judgments

**Definition 3.1 (context).** A ***declaration*** is a string of signs $x : A,$ where $x$ is a
variable and $A$ an expression. A variable $x$ is ***declared*** in a list of declarations if
$x : A$ is an entry of the list for some $A.$ A ***context*** is a list of declarations in which no
variable is declared twice. That is, if the context is $s, x : A, t,$ then $x$ is declared neither
in $s$ nor in $t.$

The letters $\Gamma$ and $\Delta$ range over contexts. We write $\cdot$ for the empty context, and
$\Gamma, x : A$ for $\Gamma$ with the declaration $x : A$ added at the end. $\Gamma, x : A$ is a
context only if $x$ is not declared in $\Gamma.$

A context says which variables may be used. For each of these variables, the context also names a
type, and the variable stands for any element of this type. The type in a declaration may contain
variables that are declared earlier in the context. For example, in the context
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

Judgments of the last two forms speak about all elements for which the variables declared in
$\Gamma$ can stand. What a judgment says helps the reader to understand the rules, but the rules do
not use it.

In a judgment of the last form, $: A$ belongs to both $a$ and $b.$ The judgment does not say that
$a \equiv b$ is an element of $A.$ There is no expression $a \equiv b$ in $\mathbf T,$ because
$\equiv$ is used only to write judgments.

**Example.** The following is a judgment:

$$\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_1 : \mathsf v_0$$

The judgment says: whatever type $\mathsf v_0$ in $\mathsf U_0$ and whatever element $\mathsf v_1$
of $\mathsf v_0$ are given, $\mathsf v_1$ is an element of $\mathsf v_0.$

**Remark.** Whether something is a judgment depends only on how it is written. What it says need not
be correct. For example, $\vdash \mathsf U_1 : \mathsf U_0$ is a judgment, although $\mathsf U_1$ is
not meant to be an element of $\mathsf U_0.$

## 3.2 Derivations and rules

This section has four parts: *Contexts and variables* (§3.2.1), *Types* (§3.2.2), *Functions*
(§3.2.3), and *Equality* (§3.2.4).

**How to read the rules.** The rules are given in the four tables of §3.2.1 to §3.2.4. Each row is
one rule. The judgments in the second column are called the ***premises*** of the rule, and the
judgment in the last column is called its ***conclusion***. The second column can also contain other
conditions. The rule says, for any choice of what its letters stand for: if the other conditions are
fulfilled, the conclusion follows from the premises. The letter $J$ stands for $a : A$ or
$a \equiv b : A,$ that is, for what comes after $\vdash$ in a judgment. $J[c/x]$ is $J$ with the
substitution $[c/x]$ carried out in each of its expressions.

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
- *Function type.* $k$ is the larger of $i$ and $j$ (Definition 1.11). So a function type belongs to a
  universe that is at least as high as the universes of $A$ and $B.$
- *Conversion.* Different expressions $A$ and $B$ can stand for the same type. The rule says that
  every element of $A$ is then an element of $B.$ An example is given in §3.2.3.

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
$\mathsf v_2 \to \mathsf v_2$ stands for $\Pi \mathsf v_3 : \mathsf v_2.\ \mathsf v_2.$ The types
$\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2$ and $\Pi \mathsf v_3 : \mathsf v_2.\ \mathsf v_2$
differ only in the name of the bound variable. The rule *Renaming in types* is used to conclude that
the two types are equal.

## 3.3 Example: the identity function

This section has three parts: *The function and its type* (§3.3.1), *The universe of the type*
(§3.3.2), and *Computing a value* (§3.3.3).

The function in the last example of §2.1 is called the ***identity function***. We write
$\mathsf{id}$ for the expression

$$\lambda \mathsf v_0 : \mathsf U_0.\ \lambda \mathsf v_1 : \mathsf v_0.\ \mathsf v_1$$

The identity function takes a type $\mathsf v_0$ in $\mathsf U_0$ and an element $\mathsf v_1$ of
this type, and gives $\mathsf v_1.$ The three parts of this section form one derivation. Each step
names its rule and the earlier steps from which it follows.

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

### 3.3.2 The universe of the type

We show that the type of $\mathsf{id}$ is an element of $\mathsf U_1.$

9. $\mathsf v_0 : \mathsf U_0, \mathsf v_1 : \mathsf v_0 \vdash \mathsf v_0 : \mathsf U_0$ [Variable, from 5].
10. $\mathsf v_0 : \mathsf U_0 \vdash (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0) : \mathsf U_0$ [Function type, from 4 and 9].
11. $\vdash (\Pi \mathsf v_0 : \mathsf U_0.\ \Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0) : \mathsf U_1$ [Function type, from 2 and 10].

**Remark.** In step 11, the rule Function type gives $\mathsf U_1,$ and not $\mathsf U_0,$ because
$\mathsf U_0$ is an element of $\mathsf U_1$ (step 2). To apply $\mathsf{id}$ to its own type by the
rule Elimination, we would need this type to be an element of $\mathsf U_0.$

### 3.3.3 Computing a value

We show that $\mathsf{id}\ \mathsf v_2\ \mathsf v_3$ is equal to $\mathsf v_3$ by computation, if
$\mathsf v_3$ is an element of a type $\mathsf v_2$ in $\mathsf U_0.$ In the steps from 14 on,
$\Gamma$ stands for the context $\mathsf v_2 : \mathsf U_0, \mathsf v_3 : \mathsf v_2.$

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

All of this is done by calculating values of functions of the Description and comparing strings of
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

**What chapter 0 relies on.** Chapter 0 says that the rules of $\mathbf T$ do not change any more
after they have been introduced, and that logics are introduced by defining types. Both statements
are right because $\mathbf T$ gets a general form of inductive definitions (decision 5 in §8 of the
proposal). This form is not part of the trial.

**What became of the introduction of the earlier book.** The table shows where its parts are now:

| Earlier book | Here |
|---|---|
| Theories | §0.1. New is the comparison of theories with axioms and theories of types. |
| Object level and metatheory | §0.2 and §0.3. There are now three levels, because $\mathbf T$ is studied, and is also used to study others. |
| Extending a theory | §0.3.3. $\mathbf M$ was extended by definitions with stipulations. In $\mathbf T,$ types and names are defined instead. |
| Marks, symbols and strings | §0.4.1. The expressions of $\mathbf T$ do not speak about strings, so there are no two kinds of strings to keep apart. |
| Object-level systems as strings | §0.3.3. The formulas of a logic are now elements of a type. |
| Outside and inside; schematic letters | §0.3.1 and §0.4.2 |
| Where the Description begins; the first three parts of the appendix | §0.5 |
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
  cites a step that depends on something that is no longer in force.
- A third program read the statements of these proofs. Each of them can be read in only one way by
  the order of strength (§1.1.4.2). For most of the steps that name a rule of logic, the program
  compared the statement with the form that the rule requires. It does not check the steps that use
  equality, definitions or lemmas, or the parts of the proof of Lemma 2.3 that are written in words.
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
  chapter 1 has about 2100 lines, and section 0.1 of the earlier book has 162.
- *The size is larger.* Chapters 2 and 3 have about 1200 lines. Sections 0.2 and 0.3 of the earlier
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
