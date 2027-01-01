# Chapter 2. Expressions

Chapters 2 to 4 describe the theory $\mathbf T.$ Like every theory, it has a formal language and
rules of inference (§0.1.1). So two things have to be described:

- *What can be written.* Whatever $\mathbf T$ speaks about is written as a string of symbols of a
  certain kind, an *expression* (Definition 2.1). This is the subject of chapter 2.
- *What can be concluded.* The rules of $\mathbf T$ say what may be concluded from what. For
  example, one rule says: if we have concluded that $a$ is equal to $b,$ then we may also conclude
  that $b$ is equal to $a.$ The rules of $\mathbf T$ are the subject of chapters 3 and 4. They are
  different from the rules of logic of §1.1.10.4, by which we prove statements about $\mathbf T.$

To state the rules, we need two functions on strings of symbols: *renaming* (Definition 2.5) and
*substitution* (Definition 2.6). So they are defined in this chapter. It has seven sections:

- *What the theory speaks about* (§2.1);
- *The symbols* (§2.2);
- *The forms of expressions* (§2.3);
- *Unique reading* (§2.4), on why a string of symbols can have only one of these forms, and on how to
  define a function by one equation for each form;
- *Abbreviations* (§2.5);
- *Free and bound variables* (§2.6);
- *Substitution* (§2.7).

## 2.1 What the theory speaks about

This section says what $\mathbf T$ is meant to be about. It helps the reader to understand the
definitions and rules that follow. But no definition, rule or proof uses this section.

**Types and elements.** $\mathbf T$ speaks about types and their elements (§0.1.3). Each element is
an element of a type. Two kinds of types are described next. A third kind, *inductive types* (§4.4),
is the subject of chapter 4.

**Universes.** Types are themselves elements of types. A type whose elements are types is called a
***universe***. There is one universe for each natural number: $\mathsf U_0,$ $\mathsf U_1,$
$\mathsf U_2$ and so on. Each of them is an element of the next: $\mathsf U_0$ is an element of
$\mathsf U_1,$ and so on.

**Functions.** $\mathbf T$ also speaks about functions. These are not the functions of §1.1.8, which
belong to the Description. From here on, a *function of the Description* is one in the sense of
§1.1.8. The word *function* alone means a function that $\mathbf T$ speaks about.

Let $A$ and $B$ be types. A function from $A$ to $B$ gives an element of $B$ for each element of
$A.$ As for the functions of the Description, the element of $A$ is called the argument, and what
the function gives for it is called its value for this argument. The functions from $A$ to $B$ are
the elements of a type, called a ***function type***.

**Dependent functions.** The type of the value may be different for different arguments. For
example, there is a function that takes each type $A$ in $\mathsf U_0$ to the function from $A$ to
$A$ whose value is always its argument. Its value for $A$ is a function from $A$ to $A,$ so the type
of the value depends on $A.$ A function for which the type of the value depends on the argument is
called a ***dependent function***. Dependent functions, too, are the elements of function types.

## 2.2 The symbols

The following table shows the symbols that are used in this chapter. Each of them, with its number if it has
one, is a single symbol [S2]. The three other symbols that are listed in S2 (§1.1.1.1), $\vdash,$ $\equiv$ and
$\mathsf{ctx},$ are used only in chapter 3. The comma is not a symbol of $\mathbf T,$ but only a part
of our way of writing lists (§1.4.2).

| Symbols | Name | Used for |
|---|---|---|
| $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ | ***variables*** | They stand for any element of a type. |
| $\mathsf U_0, \mathsf U_1, \mathsf U_2, \dots$ | ***universe symbols*** | They stand for the universes. |
| $\lambda$ | lambda | It is used to write functions. |
| $\Pi$ | pi | It is used to write function types. |
| $\mu,$ $\mid$ and $\mathsf{end}$ | mu, bar and end | They are used from chapter 4 on, to write types such as the type of the numbers. |
| $\mathsf c_0, \mathsf c_1, \mathsf c_2, \dots$ | ***constructor symbols*** | They are used from chapter 4 on, to write elements of these types. |
| $\mathsf r_0, \mathsf r_1, \mathsf r_2, \dots$ | ***recursor symbols*** | They are used from chapter 4 on, to write functions on these types. |
| $\ulcorner$ and $\urcorner,$ the colon, and the dot | ***punctuation*** | They show what belongs together. |

## 2.3 The forms of expressions

**Definition 2.1 (expression).** The ***expressions*** are defined inductively (Definition 1.18). A
string of symbols is an expression if it has one of the ten forms in the following table. Here $x$ is any
variable, $i$ and $j$ are any numbers, and $a,$ $b,$ $A,$ $B$ and $C$ are expressions.

| Form | Name | Stands for |
|---|---|---|
| $x$ | variable | any element of a type |
| $\mathsf U_i$ | universe symbol | the universe with the number $i$ |
| $\mathsf c_j$ | constructor symbol | see §4.1.4 |
| $\mathsf r_j$ | recursor symbol | see §4.1.4 |
| $\mathsf{end}$ | end symbol | see §4.1.4 |
| $(a\ b)$ | ***application*** | the value of the function $a$ for the argument $b$ |
| $(C \mid B)$ | bar form | see §4.1.4 |
| $(\lambda x : A.\ b)$ | ***abstraction*** | the function whose value for each element $x$ of $A$ is $b$ |
| $(\Pi x : A.\ B)$ | function type | the type of the functions whose value for each element $x$ of $A$ is an element of $B$ |
| $(\mu x : A.\ B)$ | $\mu$-***expression*** | see §4.1.4 |

The first five forms are single symbols. The forms that refer to §4.1.4 are not used before chapter 4.
They belong to this definition, so that the lemmas of this chapter are proved for all expressions.

**Parentheses.** The parentheses in the last five forms are symbols of $\mathbf T.$ So $(a\ b)$ is
the string $\ulcorner\ a\ b\ \urcorner$ (§1.1.1). Around other terms, parentheses only show the
grouping, as in $(s\ t)\ u.$

**The bar.** $(C \mid B)$ is the string $\ulcorner\ {\mid}\ C\ B\ \urcorner.$ In this string, the
bar stands in front of $C,$ so that the first two symbols of an expression always show which form it
has (§2.4). We write it between $C$ and $B,$ because this is easier to read.

The expressions $a$ and $b,$ $C$ and $B,$ $A$ and $b,$ and $A$ and $B$ in the last five forms are
called the ***direct parts*** of the whole expression. The spaces are not symbols. They only make
expressions easier to read.

**Schematic letters.** From here on, the letters for variables and for expressions in the table of
§1.1.1.3 are used too. As that section says, $s,$ $t$ and $u$ now stand for strings of symbols, and $p$
and $q$ for symbols. $w$ still stands for lists of any kind.

A small letter and its capital, such as $a$ and $A,$ are two different letters. We use $A,$ $B,$
$C,$ $D$ and $E$ where something is meant to stand for a type, and $f,$ $g$ and $h$ where something
is meant to stand for a function. $M$ and $V$ are used from chapter 4 on. This only helps the
reader. In the definitions and rules, each letter may stand for any expression, so $a$ may also
stand for a type, and $A$ for something that is not a type. Why there are no separate letters for
types is explained at the end of this section.

Different letters may stand for the same thing (§1.1.1.3). In particular, $x$ and $y$ may be the same
variable.

**Statements about expressions.** $\mathrm{Expr}(s)$ says that $s$ is an expression. It is the
statement $\mathrm{Ind}(s)$ of Definition 1.19 for the inductive definition above. In that
definition, $\mathrm{Follows}(u, w)$ is the disjunction of the ten statements in this table, where
$u,$ $s$ and $t$ are any strings of symbols, and $w$ is a list of such strings:

| Form | Statement |
|---|---|
| variable | $\bigvee k\ u = \mathsf v_k$ |
| universe symbol | $\bigvee i\ u = \mathsf U_i$ |
| constructor symbol | $\bigvee j\ u = \mathsf c_j$ |
| recursor symbol | $\bigvee j\ u = \mathsf r_j$ |
| end symbol | $u = \mathsf{end}$ |
| application | $\bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge u = \ulcorner\ s\ t\ \urcorner)$ |
| bar form | $\bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge u = \ulcorner\ {\mid}\ s\ t\ \urcorner)$ |
| abstraction | $\bigvee k \bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge u = \ulcorner\ \lambda\ \mathsf v_k\ {:}\ s\ {.}\ t\ \urcorner)$ |
| function type | $\bigvee k \bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge u = \ulcorner\ \Pi\ \mathsf v_k\ {:}\ s\ {.}\ t\ \urcorner)$ |
| $\mu$-expression | $\bigvee k \bigvee s \bigvee t\ (\mathrm{Occurs}(s, w) \curlywedge \mathrm{Occurs}(t, w) \curlywedge u = \ulcorner\ \mu\ \mathsf v_k\ {:}\ s\ {.}\ t\ \urcorner)$ |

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

1. $\mathsf U_0$ is an expression, because it is a universe symbol.
2. $\mathsf v_0$ is an expression, because it is a variable.
3. So $(\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0)$ has the form $(\lambda x : A.\ b),$ where $x$ is $\mathsf v_0,$ $A$ is the expression of step 1, and $b$ is the expression of step 2.

This expression is an abstraction, and consists of eight symbols. It stands for the function that
gives each type in $\mathsf U_0$ itself as its value.

**Example.** The expression in the last row of this table is built with the five forms that chapter
3 uses. Each row uses only expressions from the rows above it:

| Row | Expression | Form | Direct parts |
|---|---|---|---|
| 1 | $\mathsf U_0$ | $\mathsf U_i,$ where $i$ is $0$ | none |
| 2 | $\mathsf v_0$ | $x$ | none |
| 3 | $\mathsf v_1$ | $x$ | none |
| 4 | $(\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)$ | $(\lambda x : A.\ b),$ where $x$ is $\mathsf v_1$ | rows 1 and 3 |
| 5 | $((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0)$ | $(a\ b)$ | rows 4 and 2 |
| 6 | $(\Pi \mathsf v_0 : \mathsf U_0.\ ((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0))$ | $(\Pi x : A.\ B),$ where $x$ is $\mathsf v_0$ | rows 1 and 5 |

**Example.** The expression in the last row of this table uses the other forms, except the recursor
symbols. What such an expression stands for is explained in §4.1.4:

| Row | Expression | Form | Direct parts |
|---|---|---|---|
| 1 | $\mathsf U_0$ | $\mathsf U_i,$ where $i$ is $0$ | none |
| 2 | $\mathsf v_0$ | $x$ | none |
| 3 | $\mathsf{end}$ | $\mathsf{end}$ | none |
| 4 | $(\mathsf v_0 \mid \mathsf{end})$ | $(C \mid B)$ | rows 2 and 3 |
| 5 | $(\mu \mathsf v_0 : \mathsf U_0.\ (\mathsf v_0 \mid \mathsf{end}))$ | $(\mu x : A.\ B),$ where $x$ is $\mathsf v_0$ | rows 1 and 4 |
| 6 | $\mathsf c_0$ | $\mathsf c_j,$ where $j$ is $0$ | none |
| 7 | $(\mathsf c_0\ (\mu \mathsf v_0 : \mathsf U_0.\ (\mathsf v_0 \mid \mathsf{end})))$ | $(a\ b)$ | rows 6 and 5 |

**Example.** $\mathsf v_0\ \mathsf v_1$ is not an expression. It has two symbols, but the first five
forms are single symbols. And it does not begin with a parenthesis, as the other five forms do.

**Example.** $(\mathsf v_0)$ is not an expression either. It begins with a parenthesis, so only the
last five forms are possible. The second symbol is none of the symbols $\mid,$ $\lambda,$ $\Pi$ and
$\mu,$ so it would have to be an application. But an application has two expressions between its
parentheses, and here there is only one symbol.

**Types are written as expressions.** There is no separate kind of strings of symbols for types. Some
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
$\bigwedge a\ P(a)$ is proved for a property $P$ of strings of symbols if these statements are proved:

1. $\bigwedge x\ P(x) \curlywedge \bigwedge i\ P(\mathsf U_i) \curlywedge \bigwedge j\ (P(\mathsf c_j) \curlywedge P(\mathsf r_j)) \curlywedge P(\mathsf{end})$
2. $\bigwedge a \bigwedge b\ (P(a) \curlywedge P(b) \Rightarrow P((a\ b)))$
3. $\bigwedge C \bigwedge B\ (P(C) \curlywedge P(B) \Rightarrow P((C \mid B)))$
4. $\bigwedge x \bigwedge A \bigwedge b\ (P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b)))$
5. $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\Pi x : A.\ B)))$
6. $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\mu x : A.\ B)))$

A proof of this kind is called a proof by ***induction on expressions***. It has one part for the
single symbols and one for each other form, in place of the parts *Base* and *Step*.

**The idea.** Take the string of symbols of an application $(a\ b).$ To find its direct parts, we have
to find out where $a$ ends and $b$ begins. For $(C \mid B),$ we have the same problem with $C,$ and
for the last three forms with $A.$ To find the end of a direct part, we go through the string of
symbols from its first symbol on, and count how many parentheses are open. The direct part ends as soon
as this number is $0.$ For example, take the string
$\ulcorner\ \mathsf v_0\ \mathsf v_1\ \urcorner\ \mathsf v_2\ \urcorner.$ It begins with the
expression $(\mathsf v_0\ \mathsf v_1)$:

| Sign | $\ulcorner$ | $\mathsf v_0$ | $\mathsf v_1$ | $\urcorner$ |
|---|---|---|---|---|
| Parentheses open after it | $1$ | $1$ | $1$ | $0$ |

The number $0$ is reached after four symbols. These four symbols are the expression
$(\mathsf v_0\ \mathsf v_1).$ The rest of the string is $\mathsf v_2\ \urcorner.$

**Definition 2.2 (part and rest).** Suppose that $k$ parentheses are open before the symbol $p.$ The
number of parentheses that are open after $p$ is the value $\mathrm{open}(p, k).$ The function
$\mathrm{open}$ is defined by cases on $p$:

| $p$ | $\mathrm{open}(p, k)$ |
|---|---|
| $\ulcorner$ | $k + 1$ |
| $\urcorner$ | $\mathrm{pred}(k),$ that is, the number before $k$ (§1.1.8.3) |
| any other symbol | $k$ |

Suppose that $k$ parentheses are open before the string $s.$ The value $\mathrm{part}(s, k)$ is the
beginning of $s$ up to the first symbol after which no parenthesis is open, and $\mathrm{rest}(s, k)$
is what follows in $s.$ If there is no such symbol, the values are $s$ and $\varepsilon.$ The
functions $\mathrm{part}$ and $\mathrm{rest}$ are defined by recursion on their first argument. For
$\varepsilon,$ both values are $\varepsilon.$ For $p\ s,$ let $m$ be $\mathrm{open}(p, k)$:

| Value | if $m$ is $0$ | otherwise |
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

1. $p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p),$ for symbols $p.$
2. $Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s').$
3. $Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner).$
4. $Q_0(a) \curlywedge Q_1(a),$ for expressions $a.$

*Proof of part 1.*

1. Let $p$ be any symbol, and suppose that $p \ne \ulcorner \curlywedge p \ne \urcorner.$
2. Let $t$ be any string of symbols and $k$ any number.
3. $\mathrm{open}(p, 0) = 0 \curlywedge \mathrm{open}(p, k + 1) = k + 1$ [Definition 2.2 and Symbols (§1.1), from the supposition 1].
4. $\mathrm{part}(p\ t, 0) = p \curlywedge \mathrm{rest}(p\ t, 0) = t$ [Definition 2.2 and Lemma 1.4, part 2, from 3].
5. $k + 1 \ne 0$ [Numbers (§1.1)].
6. $\mathrm{part}(p\ t, k + 1) = p\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(p\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.4, part 3, from 3 and 5].
7. $Q_0(p) \curlywedge Q_1(p)$ [by $\bigwedge$ introduction, announced in 2, and conjunctions, from 4 and 6].
8. $p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
9. $\bigwedge p\ (p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $s$ and $s'$ be any strings of symbols, and suppose that $Q_1(s) \curlywedge Q_1(s').$
2. Let $t$ be any string of symbols and $k$ any number.
3. $\mathrm{part}(s\ s'\ t, k + 1) = s\ \mathrm{part}(s'\ t, k + 1) \curlywedge \mathrm{rest}(s\ s'\ t, k + 1) = \mathrm{rest}(s'\ t, k + 1)$ [the supposition 1 for $s,$ with $s'\ t$ for $t$].
4. $\mathrm{part}(s'\ t, k + 1) = s'\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(s'\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [the supposition 1 for $s'$].
5. $\mathrm{part}((s\ s')\ t, k + 1) = (s\ s')\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}((s\ s')\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [equality and grouping, from 3 and 4].
6. $Q_1(s\ s')$ [by $\bigwedge$ introduction, announced in 2, from 5].
7. $Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s')$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. $\bigwedge s \bigwedge s'\ (Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s'))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 3.* $w$ is the string $\ulcorner\ s\ \urcorner.$ So $w\ t$ is
$\ulcorner\ (s\ \urcorner\ t).$

1. Let $s$ be any string of symbols, and suppose that $Q_1(s).$
2. We show that $Q_0(w).$
   1. Let $t$ be any string of symbols.
   2. $\mathrm{open}(\ulcorner, 0) = 1 \curlywedge 1 \ne 0$ [Definition 2.2, Numbers (§1.1) and conjunctions].
   3. $\mathrm{part}(w\ t, 0) = \ulcorner\ \mathrm{part}(s\ \urcorner\ t, 1) \curlywedge \mathrm{rest}(w\ t, 0) = \mathrm{rest}(s\ \urcorner\ t, 1)$ [Definition 2.2 and Lemma 1.4, part 3, from 2.2].
   4. $\mathrm{part}(s\ \urcorner\ t, 1) = s\ \mathrm{part}(\urcorner\ t, 1) \curlywedge \mathrm{rest}(s\ \urcorner\ t, 1) = \mathrm{rest}(\urcorner\ t, 1)$ [the supposition 1, with $\urcorner\ t$ for $t$ and $0$ for $k$].
   5. $\mathrm{open}(\urcorner, 1) = 0$ [Definition 2.2, definition of $\mathrm{pred}$ (§1.1.8.3) and equality].
   6. $\mathrm{part}(\urcorner\ t, 1) = \urcorner \curlywedge \mathrm{rest}(\urcorner\ t, 1) = t$ [Definition 2.2 and Lemma 1.4, part 2, from 2.5].
   7. $\mathrm{part}(w\ t, 0) = w \curlywedge \mathrm{rest}(w\ t, 0) = t$ [equality, from 2.3, 2.4 and 2.6].
   8. $Q_0(w)$ [by $\bigwedge$ introduction, announced in 2.1, from 2.7].
3. We show that $Q_1(w).$
   1. Let $t$ be any string of symbols and $k$ any number.
   2. $\mathrm{open}(\ulcorner, k + 1) = k + 2 \curlywedge k + 2 \ne 0$ [Definition 2.2, Numbers (§1.1) and conjunctions].
   3. $\mathrm{part}(w\ t, k + 1) = \ulcorner\ \mathrm{part}(s\ \urcorner\ t, k + 2) \curlywedge \mathrm{rest}(w\ t, k + 1) = \mathrm{rest}(s\ \urcorner\ t, k + 2)$ [Definition 2.2 and Lemma 1.4, part 3, from 3.2].
   4. $\mathrm{part}(s\ \urcorner\ t, k + 2) = s\ \mathrm{part}(\urcorner\ t, k + 2) \curlywedge \mathrm{rest}(s\ \urcorner\ t, k + 2) = \mathrm{rest}(\urcorner\ t, k + 2)$ [the supposition 1, with $\urcorner\ t$ for $t$ and $k + 1$ for $k$].
   5. $\mathrm{open}(\urcorner, k + 2) = k + 1 \curlywedge k + 1 \ne 0$ [Definition 2.2, definition of $\mathrm{pred}$ (§1.1.8.3), Numbers (§1.1), equality and conjunctions].
   6. $\mathrm{part}(\urcorner\ t, k + 2) = \urcorner\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(\urcorner\ t, k + 2) = \mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.4, part 3, from 3.5].
   7. $\mathrm{part}(w\ t, k + 1) = w\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(w\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [equality and grouping, from 3.3, 3.4 and 3.6].
   8. $Q_1(w)$ [by $\bigwedge$ introduction, announced in 3.1, from 3.7].
4. $Q_0(w) \curlywedge Q_1(w)$ [conjunctions, from 2.8 and 3.8].
5. $Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge s\ (Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 4.* By induction on expressions, where $P(a)$ is $Q_0(a) \curlywedge Q_1(a).$

1. *Single symbols.*
   1. Let $x$ be any variable, and $i$ and $j$ any numbers.
   2. $x \ne \ulcorner \curlywedge x \ne \urcorner$ [Symbols (§1.1)], so $P(x)$ [part 1, with $x$ for $p$].
   3. $\mathsf U_i \ne \ulcorner \curlywedge \mathsf U_i \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf U_i)$ [part 1, with $\mathsf U_i$ for $p$].
   4. $\mathsf c_j \ne \ulcorner \curlywedge \mathsf c_j \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf c_j)$ [part 1, with $\mathsf c_j$ for $p$].
   5. $\mathsf r_j \ne \ulcorner \curlywedge \mathsf r_j \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf r_j)$ [part 1, with $\mathsf r_j$ for $p$].
   6. $\mathsf{end} \ne \ulcorner \curlywedge \mathsf{end} \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf{end})$ [part 1, with $\mathsf{end}$ for $p$].
   7. $\bigwedge x\ P(x) \curlywedge \bigwedge i\ P(\mathsf U_i) \curlywedge \bigwedge j\ (P(\mathsf c_j) \curlywedge P(\mathsf r_j)) \curlywedge P(\mathsf{end})$ [by $\bigwedge$ introduction, announced in 1.1, and conjunctions, from 1.2 to 1.6].
2. *Applications.*
   1. Let $a$ and $b$ be any expressions, and suppose that $P(a) \curlywedge P(b)$ (the induction hypothesis).
   2. $Q_1(a\ b)$ [part 2, with $a$ and $b$ for $s$ and $s',$ from the supposition 2.1].
   3. $P((a\ b))$ [part 3, with $a\ b$ for $s,$ from 2.2].
   4. $P(a) \curlywedge P(b) \Rightarrow P((a\ b))$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   5. $\bigwedge a \bigwedge b\ (P(a) \curlywedge P(b) \Rightarrow P((a\ b)))$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Bar forms.*
   1. Let $C$ and $B$ be any expressions, and suppose that $P(C) \curlywedge P(B)$ (the induction hypothesis).
   2. ${\mid} \ne \ulcorner \curlywedge {\mid} \ne \urcorner$ [Symbols (§1.1)], so $Q_1({\mid})$ [part 1, with ${\mid}$ for $p$].
   3. $Q_1({\mid}\ C\ B)$ [part 2, twice, for the strings ${\mid},$ $C$ and $B$ in this order, from 3.2 and the supposition 3.1].
   4. $P((C \mid B))$ [part 3, with ${\mid}\ C\ B$ for $s,$ from 3.3].
   5. $P(C) \curlywedge P(B) \Rightarrow P((C \mid B))$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   6. $\bigwedge C \bigwedge B\ (P(C) \curlywedge P(B) \Rightarrow P((C \mid B)))$ [by $\bigwedge$ introduction, announced in 3.1].
4. *Abstractions.*
   1. Let $x$ be any variable, and $A$ and $b$ any expressions, and suppose that $P(A) \curlywedge P(b)$ (the induction hypothesis).
   2. $\lambda \ne \ulcorner \curlywedge \lambda \ne \urcorner$ [Symbols (§1.1)], so $Q_1(\lambda)$ [part 1, with $\lambda$ for $p$].
   3. $x \ne \ulcorner \curlywedge x \ne \urcorner$ [Symbols (§1.1)], so $Q_1(x)$ [part 1, with $x$ for $p$].
   4. ${:} \ne \ulcorner \curlywedge {:} \ne \urcorner$ [Symbols (§1.1)], so $Q_1({:})$ [part 1, with ${:}$ for $p$].
   5. ${.} \ne \ulcorner \curlywedge {.} \ne \urcorner$ [Symbols (§1.1)], so $Q_1({.})$ [part 1, with ${.}$ for $p$].
   6. $Q_1(\lambda x : A.\ b)$ [part 2, five times, for the strings $\lambda,$ $x,$ ${:},$ $A,$ ${.}$ and $b$ in this order, from 4.2, 4.3, 4.4, 4.5 and the supposition 4.1].
   7. $P((\lambda x : A.\ b))$ [part 3, with $\lambda x : A.\ b$ for $s,$ from 4.6].
   8. $P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b))$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   9. $\bigwedge x \bigwedge A \bigwedge b\ (P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b)))$ [by $\bigwedge$ introduction, announced in 4.1].
5. *Function types.* The steps are those of 4, with $\Pi$ for $\lambda$ and $B$ for $b.$ They end with:
   1. $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\Pi x : A.\ B)))$ [the steps 4.1 to 4.9, with $\Pi$ for $\lambda$ and $B$ for $b$].
6. *Expressions with* $\mu.$ The steps are those of 4, with $\mu$ for $\lambda$ and $B$ for $b.$ They end with:
   1. $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\mu x : A.\ B)))$ [the steps 4.1 to 4.9, with $\mu$ for $\lambda$ and $B$ for $b$].
7. $\bigwedge a\ P(a)$ [induction on expressions, from 1.7, 2.5, 3.6, 4.9, 5.1 and 6.1]. ∎

**The first two symbols.** For a string of symbols $s,$ we write $\mathrm{first}(s)$ for
$\mathrm{first}(s, \mathsf{ctx}).$ The first two symbols of a string $u$ are $\mathrm{first}(u)$ and
$\mathrm{first}(\mathrm{tail}(u)).$ These two symbols show which form an expression has. The following table
gives a property for each form, by the numbers of the function $\mathrm{class}$ (§1.3.3). In the
property for applications, $\mathrm{Begins}(p)$ is the following statement:

$$\mathrm{class}(p) = 9 \curlyvee \mathrm{class}(p) = 10 \curlyvee \mathrm{class}(p) = 14 \curlyvee \mathrm{class}(p) = 15 \curlyvee \mathrm{class}(p) = 13 \curlyvee \mathrm{class}(p) = 2$$

So $\mathrm{Begins}(p)$ says that $p$ is a variable, a universe symbol, a constructor symbol, a recursor
symbol, $\mathsf{end}$ or $\ulcorner.$ These are the symbols with which an expression can begin.

| Form | Property of $u$ | Its meaning |
|---|---|---|
| $x$ | $R_1(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 9$ |
| $\mathsf U_i$ | $R_2(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 10$ |
| $\mathsf c_j$ | $R_3(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 14$ |
| $\mathsf r_j$ | $R_4(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 15$ |
| $\mathsf{end}$ | $R_5(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 13$ |
| $(a\ b)$ | $R_6(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 2 \curlywedge \mathrm{Begins}(\mathrm{first}(\mathrm{tail}(u)))$ |
| $(C \mid B)$ | $R_7(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 2 \curlywedge \mathrm{class}(\mathrm{first}(\mathrm{tail}(u))) = 12$ |
| $(\lambda x : A.\ b)$ | $R_8(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 2 \curlywedge \mathrm{class}(\mathrm{first}(\mathrm{tail}(u))) = 0$ |
| $(\Pi x : A.\ B)$ | $R_9(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 2 \curlywedge \mathrm{class}(\mathrm{first}(\mathrm{tail}(u))) = 1$ |
| $(\mu x : A.\ B)$ | $R_{10}(u)$ | $\mathrm{class}(\mathrm{first}(u)) = 2 \curlywedge \mathrm{class}(\mathrm{first}(\mathrm{tail}(u))) = 11$ |

**Lemma 2.2 (unique reading).** The letters $t$ and $t'$ stand for strings of symbols.

1. $a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t'.$
2. $R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end}) \curlywedge R_6((a\ b)) \curlywedge R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B)).$
3. $\sim\negthinspace (P(u) \curlywedge Q(u)),$ for every string of symbols $u,$ if $P$ and $Q$ are two different ones of the ten properties in the table.
4. $(a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b'.$
5. $(\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b'.$
6. $(\Pi x : A.\ B) = (\Pi x' : A'.\ B') \Rightarrow x = x' \curlywedge A = A' \curlywedge B = B'.$
7. $(C \mid B) = (C' \mid B') \Rightarrow C = C' \curlywedge B = B'.$
8. $(\mu x : A.\ B) = (\mu x' : A'.\ B') \Rightarrow x = x' \curlywedge A = A' \curlywedge B = B'.$

So every expression has only one form: the property for its form is true [part 2], and none of the
others is [part 3]. There is also only one choice of the variable $x$ and of the direct parts [parts
4 to 8]. For the forms that are single symbols, that there is only one choice of the variable or
number is given [Symbols (§1.1)].

*Proof of part 1.*

1. Let $a$ and $a'$ be any expressions, and $t$ and $t'$ any strings of symbols, and suppose that $a\ t = a'\ t'.$
2. $\mathrm{part}(a\ t, 0) = a \curlywedge \mathrm{rest}(a\ t, 0) = t$ [Lemma 2.1, part 4].
3. $\mathrm{part}(a'\ t', 0) = a' \curlywedge \mathrm{rest}(a'\ t', 0) = t'$ [Lemma 2.1, part 4, with $a'$ and $t'$ for $a$ and $t$].
4. $a = a' \curlywedge t = t'$ [equality, from 2, 3 and the supposition 1].
5. $a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge a \bigwedge a' \bigwedge t \bigwedge t'\ (a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 2.*

1. We show that $\bigwedge a \bigwedge t\ \mathrm{Begins}(\mathrm{first}(a\ t)).$
   1. Let $a$ be any expression and $t$ any string of symbols.
   2. $\bigvee x\ a = x \curlyvee \bigvee i\ a = \mathsf U_i \curlyvee \bigvee j\ a = \mathsf c_j \curlyvee \bigvee j\ a = \mathsf r_j \curlyvee a = \mathsf{end} \curlyvee \bigvee s\ a = \ulcorner\ s$ [Lemma 1.15, part 2, and Definition 2.1].
   3. Case: $\bigvee x\ a = x.$ Take such an $x.$
      1. $\mathrm{first}(a\ t) = x$ [Definition 1.15 and equality, from the case 1.3].
      2. $\mathrm{class}(x) = 9$ [definition of $\mathrm{class}$].
      3. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.3.1 and 1.3.2].
      4. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.3, from 1.3.3. The letter $x$ is not free in this statement].
   4. Case: $\bigvee i\ a = \mathsf U_i.$ Take such an $i.$
      1. $\mathrm{first}(a\ t) = \mathsf U_i$ [Definition 1.15 and equality, from the case 1.4].
      2. $\mathrm{class}(\mathsf U_i) = 10$ [definition of $\mathrm{class}$].
      3. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.4.1 and 1.4.2].
      4. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.4, from 1.4.3. The letter $i$ is not free in this statement].
   5. Case: $\bigvee j\ a = \mathsf c_j.$ Take such a $j.$
      1. $\mathrm{first}(a\ t) = \mathsf c_j$ [Definition 1.15 and equality, from the case 1.5].
      2. $\mathrm{class}(\mathsf c_j) = 14$ [definition of $\mathrm{class}$].
      3. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.5.1 and 1.5.2].
      4. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.5, from 1.5.3. The letter $j$ is not free in this statement].
   6. Case: $\bigvee j\ a = \mathsf r_j.$ Take such a $j.$
      1. $\mathrm{first}(a\ t) = \mathsf r_j$ [Definition 1.15 and equality, from the case 1.6].
      2. $\mathrm{class}(\mathsf r_j) = 15$ [definition of $\mathrm{class}$].
      3. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.6.1 and 1.6.2].
      4. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.6, from 1.6.3. The letter $j$ is not free in this statement].
   7. Case: $a = \mathsf{end}.$
      1. $\mathrm{first}(a\ t) = \mathsf{end}$ [Definition 1.15 and equality, from the case 1.7].
      2. $\mathrm{class}(\mathsf{end}) = 13$ [definition of $\mathrm{class}$].
      3. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.7.1 and 1.7.2].
   8. Case: $\bigvee s\ a = \ulcorner\ s.$ Take such an $s.$
      1. $\mathrm{first}(a\ t) = \ulcorner$ [Definition 1.15, equality and grouping, from the case 1.8].
      2. $\mathrm{class}(\ulcorner) = 2$ [definition of $\mathrm{class}$].
      3. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality and $\curlyvee$ introduction, from 1.8.1 and 1.8.2].
      4. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination, which ends the choice in 1.8, from 1.8.3. The letter $s$ is not free in this statement].
   9. $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\curlyvee$ elimination on 1.2. All cases end with this statement: 1.3.4, 1.4.4, 1.5.4, 1.6.4, 1.7.3 and 1.8.4].
   10. $\bigwedge a \bigwedge t\ \mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigwedge$ introduction, announced in 1.1].
2. Let $x$ be any variable, $i$ and $j$ any numbers, and $a,$ $b,$ $A,$ $B$ and $C$ any expressions.
3. $R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end})$ [Definition 1.15 and definition of $\mathrm{class},$ for each of the five symbols, and conjunctions].
4. $\mathrm{class}(\mathrm{first}((a\ b))) = 2$ [Definition 1.15 and definition of $\mathrm{class}$].
5. $\mathrm{tail}((a\ b)) = a\ b\ \urcorner$ [Definition 1.15].
6. $\mathrm{Begins}(\mathrm{first}(a\ b\ \urcorner))$ [from 1.10, with $b\ \urcorner$ for $t$].
7. $R_6((a\ b))$ [equality and conjunctions, from 4, 5 and 6].
8. $R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B))$ [Definition 1.15 and definition of $\mathrm{class},$ for the first two symbols of each of the four strings, and conjunctions].
9. $R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end}) \curlywedge R_6((a\ b)) \curlywedge R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B))$ [conjunctions, from 3, 7 and 8].
10. $\bigwedge x \bigwedge i \bigwedge j \bigwedge a \bigwedge b \bigwedge A \bigwedge B \bigwedge C\ (R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end}) \curlywedge R_6((a\ b)) \curlywedge R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B)))$ [by $\bigwedge$ introduction, announced in 2]. ∎

*Proof of part 3.* First, let neither $P$ nor $Q$ be $R_6,$ or let one of them be one of $R_1$ to
$R_5.$ Then the following table gives a term $X$ and two numbers $m$ and $n,$ where $P(u)$ contains
$X = m,$ and $Q(u)$ contains $X = n.$ In each row, $m$ and $n$ are different:

| $P$ | $Q$ | $X$ | $m$ and $n$ |
|---|---|---|---|
| one of $R_1$ to $R_5$ | another one of $R_1$ to $R_5$ | $\mathrm{class}(\mathrm{first}(u))$ | two different ones of the numbers $9,$ $10,$ $14,$ $15$ and $13$ |
| one of $R_1$ to $R_5$ | one of $R_6$ to $R_{10}$ | $\mathrm{class}(\mathrm{first}(u))$ | one of the numbers $9,$ $10,$ $14,$ $15$ and $13;$ and $2$ |
| one of $R_7$ to $R_{10}$ | another one of $R_7$ to $R_{10}$ | $\mathrm{class}(\mathrm{first}(\mathrm{tail}(u)))$ | two different ones of the numbers $12,$ $0,$ $1$ and $11$ |

If $P$ and $Q$ are exchanged in a row, $m$ and $n$ are exchanged too, and the proof is the same.

1. Let $u$ be any string of symbols, and suppose that $P(u) \curlywedge Q(u).$
2. $X = m \curlywedge X = n$ [conjunctions, from the supposition 1].
3. $m = n \curlywedge m \ne n$ [equality, Numbers (§1.1), Lemma 1.1, part 2, and conjunctions, from 2].
4. $\sharp$ [by $\Rightarrow$ elimination, from 3].
5. $\sim\negthinspace (P(u) \curlywedge Q(u))$ [by $\Rightarrow$ introduction, which ends the supposition 1].
6. $\bigwedge u\ \sim\negthinspace (P(u) \curlywedge Q(u))$ [by $\bigwedge$ introduction, announced in 1]. ∎

The remaining pairs are $R_6$ with one of $R_7$ to $R_{10}.$ Let $Q$ be one of these four, $m$ its
number $12,$ $0,$ $1$ or $11,$ and $q$ the symbol $\mathrm{first}(\mathrm{tail}(u)).$

*Proof for the remaining pairs.*

1. Let $u$ be any string of symbols, and suppose that $R_6(u) \curlywedge Q(u).$
2. $\mathrm{class}(q) = m$ [conjunctions, from the supposition 1].
3. $\mathrm{Begins}(q)$ [conjunctions, from the supposition 1]. This is a disjunction of six statements $\mathrm{class}(q) = n,$ where $n$ is $9,$ $10,$ $14,$ $15,$ $13$ or $2.$
4. Case: $\mathrm{class}(q) = n,$ for one of these six numbers. The steps are the same in all six cases.
   1. $m = n \curlywedge m \ne n$ [equality, Numbers (§1.1), Lemma 1.1, part 2, and conjunctions, from 2 and the case 4].
   2. $\sharp$ [by $\Rightarrow$ elimination, from 4.1].
5. $\sharp$ [by $\curlyvee$ elimination on 3. All six cases end with this statement: 4.2].
6. $\sim\negthinspace (R_6(u) \curlywedge Q(u))$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge u\ \sim\negthinspace (R_6(u) \curlywedge Q(u))$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 4.*

1. Let $a,$ $b,$ $a'$ and $b'$ be any expressions, and suppose that $(a\ b) = (a'\ b').$
2. $a\ b\ \urcorner = a'\ b'\ \urcorner$ [Lemma 1.8, part 3, from the supposition 1].
3. $a = a' \curlywedge b\ \urcorner = b'\ \urcorner$ [part 1, with $b\ \urcorner$ and $b'\ \urcorner$ for $t$ and $t',$ from 2].
4. $b = b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ and $\urcorner$ for $t$ and $t',$ from 3].
5. $a = a' \curlywedge b = b'$ [conjunctions, from 3 and 4].
6. $(a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge a \bigwedge b \bigwedge a' \bigwedge b'\ ((a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 5.*

1. Let $x$ and $x'$ be any variables, and $A,$ $b,$ $A'$ and $b'$ any expressions, and suppose that $(\lambda x : A.\ b) = (\lambda x' : A'.\ b').$
2. $x\ {:}\ A\ {.}\ b\ \urcorner = x'\ {:}\ A'\ {.}\ b'\ \urcorner$ [Lemma 1.8, part 3, twice, from the supposition 1].
3. $x = x' \curlywedge {:}\ A\ {.}\ b\ \urcorner = {:}\ A'\ {.}\ b'\ \urcorner$ [Lemma 1.8, part 3, from 2].
4. $A\ {.}\ b\ \urcorner = A'\ {.}\ b'\ \urcorner$ [Lemma 1.8, part 3, from 3].
5. $A = A' \curlywedge {.}\ b\ \urcorner = {.}\ b'\ \urcorner$ [part 1, with $A$ and $A'$ for $a$ and $a',$ from 4].
6. $b\ \urcorner = b'\ \urcorner$ [Lemma 1.8, part 3, from 5].
7. $b = b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ from 6].
8. $x = x' \curlywedge A = A' \curlywedge b = b'$ [conjunctions, from 3, 5 and 7].
9. $(\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
10. $\bigwedge x \bigwedge x' \bigwedge A \bigwedge b \bigwedge A' \bigwedge b'\ ((\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 6.* The steps are those of the proof of part 5, with $\Pi$ for $\lambda,$ $B$ for
$b,$ and $B'$ for $b'.$ ∎

*Proof of part 7.*

1. Let $C,$ $B,$ $C'$ and $B'$ be any expressions, and suppose that $(C \mid B) = (C' \mid B').$
2. $C\ B\ \urcorner = C'\ B'\ \urcorner$ [Lemma 1.8, part 3, twice, from the supposition 1].
3. $C = C' \curlywedge B\ \urcorner = B'\ \urcorner$ [part 1, with $C,$ $C',$ $B\ \urcorner$ and $B'\ \urcorner$ for $a,$ $a',$ $t$ and $t',$ from 2].
4. $B = B'$ [part 1, with $B$ and $B'$ for $a$ and $a',$ and $\urcorner$ for $t$ and $t',$ from 3].
5. $C = C' \curlywedge B = B'$ [conjunctions, from 3 and 4].
6. $(C \mid B) = (C' \mid B') \Rightarrow C = C' \curlywedge B = B'$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge C \bigwedge B \bigwedge C' \bigwedge B'\ ((C \mid B) = (C' \mid B') \Rightarrow C = C' \curlywedge B = B')$ [by $\bigwedge$ introduction, announced in 1]. ∎

*Proof of part 8.* The steps are those of the proof of part 5, with $\mu$ for $\lambda,$ $B$ for
$b,$ and $B'$ for $b'.$ ∎

**Functions of expressions.** We often want to define a function by one equation for each form of
expressions. For example, let $\mathrm{lam}(c)$ be the number of abstractions in the expression $c.$
It is natural to define $\mathrm{lam}$ as follows:

| Form of $c$ | $\mathrm{lam}(c)$ |
|---|---|
| a single symbol | $0$ |
| $(a\ b)$ | $\mathrm{lam}(a) + \mathrm{lam}(b)$ |
| $(C \mid B)$ | $\mathrm{lam}(C) + \mathrm{lam}(B)$ |
| $(\lambda x : A.\ b)$ | $\mathrm{lam}(A) + \mathrm{lam}(b) + 1$ |
| $(\Pi x : A.\ B)$ | $\mathrm{lam}(A) + \mathrm{lam}(B)$ |
| $(\mu x : A.\ B)$ | $\mathrm{lam}(A) + \mathrm{lam}(B)$ |

For example, let $c$ be $((\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0).$ The
value for the abstraction is $0 + 0 + 1,$ so the value for $c$ is $1 + 0,$ which is $1.$

But an expression is a list of symbols, and §1.1.8.4 allows recursion only from $p :: s$ to $s,$ and
not to the direct parts. The next lemma shows that a definition by one equation for each form gives
a function nevertheless.

**Lemma 2.3 (recursion on expressions).**

*Letters:* ten equations, one for each form of expressions. Each of them is written $F(X, r) = W.$
$X$ is one of these terms:

$$x \qquad \mathsf U_i \qquad \mathsf c_j \qquad \mathsf r_j \qquad \mathsf{end} \qquad (a\ b) \qquad (C \mid B) \qquad (\lambda x : A.\ b) \qquad (\Pi x : A.\ B) \qquad (\mu x : A.\ B)$$

The letter $r$ stands for the other arguments of $F,$ and can stand for several objects (§1.1.9.8).
There may also be no other arguments. Then $F(X, r)$ is $F(X),$ and $r$ is omitted everywhere. The
ten terms $W$ are of the same kind. Each letter in $W$ is one of the letters of $r,$ or occurs in
the term $X$ of the same equation. The terms $W$ may contain earlier function symbols, and also $F$
itself, in the form $F(Z, L),$ where $L$ is a tuple with the same product as $r.$ If there are no
other arguments, this form is $F(Z),$ and $L$ is omitted everywhere. For each such term $F(Z, L),$
two conditions must be fulfilled:

1. $F$ does not occur in $Z$ and $L.$
2. $\mathrm{Expr}(Z) \curlywedge |Z| < |X|$ has been proved.

*Instance:* let the ten equations be those for $\mathrm{lam}.$ There are no other arguments $r.$ The
equation for applications is $\mathrm{lam}((a\ b)) = \mathrm{lam}(a) + \mathrm{lam}(b).$ In it, $X$
is $(a\ b),$ and $Z$ is $a$ in $\mathrm{lam}(a),$ and $b$ in $\mathrm{lam}(b).$

*Statement:* There is a function $F$ for which each of the ten equations is proved, for all objects
for which its letters can stand.

We say that $F$ is defined by ***recursion on expressions***. The direct parts of an expression are
shorter than the expression [Lemma 1.9, part 3, Definition 1.14 and Definition 1.10]. So $Z$ can be a direct part, as in the definition
of $\mathrm{lam}.$

*Proof.* We define a function $G$ by recursion on a number $k,$ which limits how often the equations
are used. Then we show that this number does not matter, if it is large enough. The proof is written
for any choice of the ten equations. For a particular choice, a step about "each $F(Z, L)$" stands
for one step for each term of this form in the ten terms $W,$ and a step about "each of the ten
equations" stands for ten steps.

*The letters.* Let $s$ be a string of symbols, and let $t$ be $\mathrm{tail}(s)$ and $u$ be
$\mathrm{tail}(\mathrm{tail}(\mathrm{tail}(t))).$ The following table gives a term for each letter in $X.$

| $X$ | Letters |
|---|---|
| $x$ | $x$ is $\mathrm{first}(s)$ |
| $\mathsf U_i$ | $i$ is $\mathrm{index}(\mathrm{first}(s))$ |
| $\mathsf c_j$ or $\mathsf r_j$ | $j$ is $\mathrm{index}(\mathrm{first}(s))$ |
| $\mathsf{end}$ | none |
| $(\lambda x : A.\ b)$ | $x$ is $\mathrm{first}(\mathrm{tail}(t)),$ $A$ is $\mathrm{part}(u, 0),$ and $b$ is $\mathrm{part}(\mathrm{tail}(\mathrm{rest}(u, 0)), 0)$ |
| $(\Pi x : A.\ B)$ or $(\mu x : A.\ B)$ | as for $\lambda,$ with $B$ for $b$ |
| $(a\ b)$ | $a$ is $\mathrm{part}(t, 0),$ and $b$ is $\mathrm{part}(\mathrm{rest}(t, 0), 0)$ |
| $(C \mid B)$ | $C$ is $\mathrm{part}(\mathrm{tail}(t), 0),$ and $B$ is $\mathrm{part}(\mathrm{rest}(\mathrm{tail}(t), 0), 0)$ |

*The function* $G.$ For each of the ten equations, $W_k$ is the term $W$ with $G(k, Z, L)$ in place
of each $F(Z, L).$ The function $G$ is defined by recursion on its first argument:

- $G(0, s, r)$ is $0$ if the values are numbers, $\lambda$ if they are symbols, and $\varepsilon$ if
  they are lists. Which object is taken does not matter.
- $G(k + 1, s, r)$ is defined by cases. The conditions are $R_1(s)$ to $R_{10}(s)$ without $R_6(s),$
  in this order (§2.4), and they are decidable [Lemmas 1.5 and 1.6]. If one of them is true, the
  value is $W_k$ for the equation of this form. Otherwise, it is $W_k$ for the form $(a\ b).$ In
  each case, the terms of the table are put for the letters in $X.$

*The function* $F$ is given by the explicit definition $F(s, r) = G(|s|, s, r).$

$Q(n)$ is
$\bigwedge c \bigwedge k \bigwedge l \bigwedge r\ (|c| \le n \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)),$
where the letter $c$ stands for expressions.

1. We show that the terms in the table are correct if $s$ is $X.$
   1. Let $x$ be any variable, $i$ and $j$ any numbers, and $a,$ $b,$ $A,$ $B$ and $C$ any expressions.
   2. $\mathrm{first}(x) = x$ [Definition 1.15].
   3. $\mathrm{index}(\mathrm{first}(\mathsf U_i)) = i \curlywedge \mathrm{index}(\mathrm{first}(\mathsf c_j)) = j \curlywedge \mathrm{index}(\mathrm{first}(\mathsf r_j)) = j$ [Definition 1.15 and definition of $\mathrm{index}$].
   4. $\mathrm{tail}((a\ b)) = a\ b\ \urcorner$ [Definition 1.15].
   5. $\mathrm{part}(a\ b\ \urcorner, 0) = a \curlywedge \mathrm{rest}(a\ b\ \urcorner, 0) = b\ \urcorner$ [Lemma 2.1, part 4, with $b\ \urcorner$ for $t$].
   6. $\mathrm{part}(b\ \urcorner, 0) = b$ [Lemma 2.1, part 4, with $b$ for $a$ and $\urcorner$ for $t$].
   7. $\mathrm{tail}((\lambda x : A.\ b)) = \lambda\ x\ {:}\ A\ {.}\ b\ \urcorner$ [Definition 1.15].
   8. $\mathrm{first}(\mathrm{tail}(\lambda\ x\ {:}\ A\ {.}\ b\ \urcorner)) = x$ [Definition 1.15, twice].
   9. $\mathrm{tail}(\mathrm{tail}(\mathrm{tail}(\lambda\ x\ {:}\ A\ {.}\ b\ \urcorner))) = A\ {.}\ b\ \urcorner$ [Definition 1.15, three times].
   10. $\mathrm{part}(A\ {.}\ b\ \urcorner, 0) = A \curlywedge \mathrm{rest}(A\ {.}\ b\ \urcorner, 0) = {.}\ b\ \urcorner$ [Lemma 2.1, part 4, with $A$ for $a$ and ${.}\ b\ \urcorner$ for $t$].
   11. $\mathrm{tail}({.}\ b\ \urcorner) = b\ \urcorner$ [Definition 1.15].
   12. For $(\Pi x : A.\ B)$ and $(\mu x : A.\ B),$ the same equations are true [the steps 1.7 to 1.11 and 1.6, with $\Pi$ or $\mu$ for $\lambda$ and $B$ for $b$].
   13. $\mathrm{tail}(\mathrm{tail}((C \mid B))) = C\ B\ \urcorner$ [Definition 1.15, twice].
   14. For $(C \mid B),$ the equations of 1.5 and 1.6 are true with $C$ for $a$ and $B$ for $b$ [Lemma 2.1, part 4, twice].
   15. For each letter in $X,$ the term in the table is equal to the letter if $s$ is $X$ [equality, from 1.2 to 1.14].
   16. The same for every $x,$ $i,$ $j,$ $a,$ $b,$ $A,$ $B$ and $C$ [by $\bigwedge$ introduction, announced in 1.1, from 1.15].
2. For each of the ten equations, $G(k + 1, X, r) = W_k,$ for every $k$ and $r$ and for all letters in $X$ [definition of $G$ and Lemma 1.4, from 1.16 and Lemma 2.2, parts 2 and 3].
3. We show that $\bigwedge c \bigvee m\ |c| = m + 1,$ where $c$ stands for expressions.
   1. Let $c$ be any expression.
   2. $\bigvee p \bigvee s\ c = p\ s$ [Lemma 1.15, part 2, and Definition 2.1]. Take such $p$ and $s.$
   3. $|p\ s| = |s| + 1$ [Definition 1.14].
   4. $\bigvee m\ |c| = m + 1$ [equality and $\bigvee$ introduction, with $|s|$ for $m,$ from 3.2 and 3.3].
   5. $\bigvee m\ |c| = m + 1$ [by $\bigvee$ elimination, which ends the choice in 3.2, from 3.4. The letters $p$ and $s$ are not free in this statement].
   6. $\bigwedge c \bigvee m\ |c| = m + 1$ [by $\bigwedge$ introduction, announced in 3.1].
4. *Base.*
   1. Let $c$ be any expression, $k$ and $l$ any numbers and $r$ any object, and suppose that $|c| \le 0 \curlywedge |c| \le k \curlywedge |c| \le l.$
   2. $\bigvee m\ |c| = m + 1$ [from 3.6]. Take such an $m.$
   3. $m + 1 \le 0$ [equality, from 4.2 and the supposition 4.1].
   4. $m < 0$ [Definition 1.10, from 4.3].
   5. $\sim\negthinspace (m < 0)$ [Lemma 1.3, part 7, with $m$ for $k$].
   6. $\sharp$ [by $\Rightarrow$ elimination, from 4.5 and 4.4].
   7. $G(k, c, r) = G(l, c, r)$ [by $\sharp$ elimination, from 4.6].
   8. $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination, which ends the choice in 4.2, from 4.7. The letter $m$ is not free in this statement].
   9. $|c| \le 0 \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   10. $Q(0)$ [by $\bigwedge$ introduction, announced in 4.1].
5. *Step.*
   1. Let $n$ be any number, and suppose that $Q(n)$ (the induction hypothesis).
   2. Let $c$ be any expression, $k$ and $l$ any numbers and $r$ any object, and suppose that $|c| \le n + 1 \curlywedge |c| \le k \curlywedge |c| \le l.$
   3. $\bigvee x\ c = x \curlyvee \bigvee i\ c = \mathsf U_i \curlyvee \bigvee j\ c = \mathsf c_j \curlyvee \bigvee j\ c = \mathsf r_j \curlyvee c = \mathsf{end} \curlyvee \bigvee a \bigvee b\ c = (a\ b) \curlyvee \bigvee C \bigvee B\ c = (C \mid B) \curlyvee \bigvee x \bigvee A \bigvee b\ c = (\lambda x : A.\ b) \curlyvee \bigvee x \bigvee A \bigvee B\ c = (\Pi x : A.\ B) \curlyvee \bigvee x \bigvee A \bigvee B\ c = (\mu x : A.\ B)$ [Lemma 1.15, part 2, and Definition 2.1].
   4. Case: $c = X,$ for one of the ten equations, and for some objects for which the letters in $X$ stand. The steps are the same in all ten cases. Take such objects.
      1. $\bigvee m\ |c| = m + 1$ [from 3.6]. Take such an $m.$
      2. $\bigvee k'\ k = (m + 1) + k' \curlywedge \bigvee l'\ l = (m + 1) + l'$ [Definition 1.10 and equality, from 5.4.1 and the supposition 5.2]. Take such $k'$ and $l'.$
      3. $k = (m + k') + 1 \curlywedge l = (m + l') + 1$ [sums, from 5.4.2].
      4. For each $F(Z, L)$ in $W,$ $\mathrm{Expr}(Z) \curlywedge |Z| < |c|$ [condition 2 of the lemma and equality, from the case 5.4].
      5. For each of these $Z,$ $|Z| + 1 \le |c|$ [Definition 1.10, from 5.4.4].
      6. For each of these $Z,$ $|Z| + 1 \le n + 1 \curlywedge |Z| + 1 \le (m + k') + 1 \curlywedge |Z| + 1 \le (m + l') + 1$ [Lemma 1.3, part 2, and equality, from 5.4.3, 5.4.5 and the supposition 5.2].
      7. For each of these $Z,$ $|Z| \le n \curlywedge |Z| \le m + k' \curlywedge |Z| \le m + l'$ [Lemma 1.3, part 3, from 5.4.6].
      8. For each of these $Z$ and $L,$ $G(m + k', Z, L) = G(m + l', Z, L)$ [the supposition 5.1, with $Z,$ $m + k',$ $m + l'$ and $L$ for $c,$ $k,$ $l$ and $r,$ from 5.4.4 and 5.4.7].
      9. $G((m + k') + 1, c, r) = W_{m + k'} \curlywedge G((m + l') + 1, c, r) = W_{m + l'}$ [equality, from 2 and the case 5.4].
      10. $W_{m + k'} = W_{m + l'}$ [equality, from 5.4.8].
      11. $G(k, c, r) = G(l, c, r)$ [equality, from 5.4.3, 5.4.9 and 5.4.10].
      12. $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination, which ends the choices in 5.4, 5.4.1 and 5.4.2, from 5.4.11. The letters in $X$ and the letters $m,$ $k'$ and $l'$ are not free in this statement].
   5. $G(k, c, r) = G(l, c, r)$ [by $\curlyvee$ elimination on 5.3. All ten cases end with this statement: 5.4.12].
   6. $|c| \le n + 1 \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)$ [by $\Rightarrow$ introduction, which ends the supposition 5.2].
   7. $Q(n + 1)$ [by $\bigwedge$ introduction, announced in 5.2].
   8. $Q(n) \Rightarrow Q(n + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 5.1].
   9. $\bigwedge n\ (Q(n) \Rightarrow Q(n + 1))$ [by $\bigwedge$ introduction, announced in 5.1].
6. $\bigwedge n\ Q(n)$ [Induction on numbers (§1.1), from 4.10 and 5.9].
7. We show that each of the ten equations $F(X, r) = W$ is true.
   1. Let the letters in $X$ and $r$ stand for any objects of their kinds.
   2. $\bigvee m\ |X| = m + 1$ [from 3.6, with $X$ for $c.$ $X$ is an expression by Lemma 1.15, part 1, and Definition 2.1]. Take such an $m.$
   3. $F(X, r) = G(m + 1, X, r)$ [definition of $F$ and equality, from 7.2].
   4. $F(X, r) = W_m$ [equality, from 2 and 7.3].
   5. For each $F(Z, L)$ in $W,$ $\mathrm{Expr}(Z) \curlywedge |Z| < |X|$ [condition 2 of the lemma].
   6. For each of these $Z,$ $|Z| + 1 \le m + 1$ [Definition 1.10 and equality, from 7.2 and 7.5].
   7. For each of these $Z,$ $|Z| \le m$ [Lemma 1.3, part 3, from 7.6].
   8. For each of these $Z,$ $|Z| \le |Z|$ [Lemma 1.3, part 1, with $|Z|$ for $k$].
   9. For each of these $Z$ and $L,$ $G(m, Z, L) = G(|Z|, Z, L)$ [from 6, with $|Z|,$ $Z,$ $m,$ $|Z|$ and $L$ for $n,$ $c,$ $k,$ $l$ and $r,$ from 7.5, 7.7 and 7.8].
   10. For each of these $Z$ and $L,$ $G(m, Z, L) = F(Z, L)$ [definition of $F$ and equality, from 7.9].
   11. $F(X, r) = W$ [equality, from 7.4 and 7.10].
   12. $F(X, r) = W$ [by $\bigvee$ elimination, which ends the choice in 7.2, from 7.11. The letter $m$ is not free in this statement].
   13. $F(X, r) = W,$ for all objects for which the letters in $X$ and $r$ can stand [by $\bigwedge$ introduction, announced in 7.1]. ∎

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
larger by $1$ than the largest number of a variable in $B,$ and $\mathsf v_0$ if there is no
variable in $B.$

**Definition 2.3 (new variable).** The function $\mathrm{next}$ is defined by cases. Its value for
$\mathsf v_k$ is $k + 1,$ and its value for any other symbol is $0.$ The function $\mathrm{new}$ is
defined by recursion on the string of symbols $t$:

$$\mathrm{new}(\varepsilon) = 0 \qquad\qquad \mathrm{new}(p\ t) = \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$$

The ***new variable*** for $t$ is $\mathsf v_{n},$ where $n$ is $\mathrm{new}(t).$

**Example.** $\mathrm{new}(\mathsf v_0\ \mathsf v_3)$ is $\mathrm{max}(1, \mathrm{max}(4, 0)),$
which is $4.$ So for the string $\mathsf v_0\ \mathsf v_3,$ the new variable is $\mathsf v_4.$ For
$\mathsf U_5,$ it is $\mathsf v_0.$

**Lemma 2.4 (new variable).**

1. $\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t).$
2. $\sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t),$ where $n$ is $\mathrm{new}(t).$

*Proof of part 1.*

1. Let $k$ be any number. We use Induction on lists, where $P(t)$ is $\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t).$
2. *Base.*
   1. Suppose that $\mathrm{Occurs}(\mathsf v_k, \varepsilon).$
   2. $\sim\negthinspace \mathrm{Occurs}(\mathsf v_k, \varepsilon)$ [Lemma 1.13, part 1].
   3. $\sharp$ [by $\Rightarrow$ elimination, from 2.2 and the supposition 2.1].
   4. $k + 1 \le \mathrm{new}(\varepsilon)$ [by $\sharp$ elimination, from 2.3].
   5. $P(\varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
3. *Step.*
   1. Let $p$ be any symbol and $t$ any string of symbols, and suppose that $P(t)$ (the induction hypothesis).
   2. Suppose that $\mathrm{Occurs}(\mathsf v_k, p\ t).$
   3. $\mathrm{new}(p\ t) = \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Definition 2.3].
   4. $p = \mathsf v_k \curlyvee \mathrm{Occurs}(\mathsf v_k, t)$ [Lemma 1.13, part 2, from the supposition 3.2].
   5. Case: $p = \mathsf v_k.$
      1. $\mathrm{next}(p) = k + 1$ [Definition 2.3 and equality, from the case 3.5].
      2. $\mathrm{next}(p) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.7].
      3. $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 3.3, 3.5.1 and 3.5.2].
   6. Case: $\mathrm{Occurs}(\mathsf v_k, t).$
      1. $k + 1 \le \mathrm{new}(t)$ [by $\Rightarrow$ elimination, from the supposition 3.1 and the case 3.6].
      2. $\mathrm{new}(t) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.7].
      3. $k + 1 \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.3, part 2, from 3.6.1 and 3.6.2].
      4. $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 3.3 and 3.6.3].
   7. $k + 1 \le \mathrm{new}(p\ t)$ [by $\curlyvee$ elimination on 3.4. Both cases end with this statement: 3.5.3 and 3.6.4].
   8. $P(p\ t)$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   9. $P(t) \Rightarrow P(p\ t)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   10. $\bigwedge p \bigwedge t\ (P(t) \Rightarrow P(p\ t))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge t\ P(t)$ [Induction on lists (§1.1), from 2.5 and 3.10].
5. $\bigwedge k \bigwedge t\ (\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t))$ [by $\bigwedge$ introduction, announced in 1, from 4]. ∎

*Proof of part 2.* $n$ is $\mathrm{new}(t).$ So $\mathsf v_n$ is the new variable for $t.$

1. Let $t$ be any string of symbols, and suppose that $\mathrm{Occurs}(\mathsf v_n, t).$
2. $n + 1 \le n$ [part 1, with $n$ for $k,$ from the supposition 1].
3. $n < n$ [Definition 1.10, from 2].
4. $\sim\negthinspace (n < n)$ [Lemma 1.3, part 7, with $n$ for $k$].
5. $\sharp$ [by $\Rightarrow$ elimination, from 4 and 3].
6. $\sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge t\ \sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t)$ [by $\bigwedge$ introduction, announced in 1]. ∎

Now $(A \to B)$ stands for $(\Pi x : A.\ B),$ where $x$ is the new variable for $B.$ In $A \to B,$
the parentheses of applications are omitted, and $A \to B \to C$ stands for $(A \to (B \to C)).$

**What comes after a dot.** By the first abbreviation, what comes after a dot reaches as far to the
right as possible: to the end, or to the closing parenthesis whose opening one stands before the
dot.

**Example.** The following table shows how abbreviated expressions are read:

| Written | Stands for | Does not stand for |
|---|---|---|
| $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_1\ \mathsf v_0$ | $(\lambda \mathsf v_0 : \mathsf U_0.\ (\mathsf v_1\ \mathsf v_0))$ | $((\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_1)\ \mathsf v_0)$ |
| $\mathsf v_0\ \mathsf v_1\ \mathsf v_2$ | $((\mathsf v_0\ \mathsf v_1)\ \mathsf v_2)$ | $(\mathsf v_0\ (\mathsf v_1\ \mathsf v_2))$ |
| $\mathsf v_0 \to \mathsf v_0$ | $(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)$ | $(\Pi \mathsf v_0 : \mathsf v_0.\ \mathsf v_0)$ |
| $\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0 \to \mathsf v_0$ | $(\Pi \mathsf v_0 : \mathsf U_0.\ (\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0))$ | $((\Pi \mathsf v_0 : \mathsf U_0.\ \mathsf v_0) \to \mathsf v_0)$ |

**Use of the arrow.** In $A \to B,$ the type of the value does not depend on the argument, because
$x$ is not one of the symbols of $B.$ So $A \to B$ stands for the type of the functions from $A$ to
$B.$

## 2.6 Free and bound variables

**Definition 2.4 (free).** A variable $x$ is ***free in an expression*** $e,$ written
$\mathrm{Free}(x, e),$ if $\mathrm{free}(e, x) = 1.$ The function $\mathrm{free}$ is defined by
recursion on expressions. Its value is $1$ if the statement in the second column is true, and $0$
otherwise:

| $e$ | Statement |
|---|---|
| a variable $y$ | $y = x$ |
| any other single symbol | $\sharp$ |
| $(a\ b)$ | $\mathrm{Free}(x, a) \curlyvee \mathrm{Free}(x, b)$ |
| $(C \mid B)$ | $\mathrm{Free}(x, C) \curlyvee \mathrm{Free}(x, B)$ |
| $(\lambda y : A.\ b)$ | $\mathrm{Free}(x, A) \curlyvee y \ne x \curlywedge \mathrm{Free}(x, b)$ |
| $(\Pi y : A.\ B)$ | $\mathrm{Free}(x, A) \curlyvee y \ne x \curlywedge \mathrm{Free}(x, B)$ |
| $(\mu y : A.\ B)$ | $\mathrm{Free}(x, A) \curlyvee y \ne x \curlywedge \mathrm{Free}(x, B)$ |

This definition is allowed by Lemma 2.3. For example, $\mathrm{Free}(x, a)$ in the third row stands
for $\mathrm{free}(a, x) = 1,$ and $a$ is a direct part of $(a\ b).$ The statements are decidable
[Lemmas 1.5 and 1.6]. So for each row, $\mathrm{Free}(x, e) \Leftrightarrow P$ [Lemma 1.4], where
$P$ is the statement in the second column. $\mathrm{Free}(x, e)$ is also decidable, because it is an
equation between numbers.

In $(\lambda x : A.\ b),$ $(\Pi x : A.\ B)$ and $(\mu x : A.\ B),$ we call $x$ the ***bound***
variable. In the first two forms, the bound variable only shows where the argument is used in $b$ or
$B.$ So $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ and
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
| any other single symbol | the same symbol |
| $(d\ e)$ | $(d\langle z/y \rangle\ e\langle z/y \rangle)$ |
| $(C \mid B)$ | $(C\langle z/y \rangle \mid B\langle z/y \rangle)$ |
| $(\lambda x : A.\ d)$ | $(\lambda x : A\langle z/y \rangle.\ d)$ if $x = y,$ and $(\lambda x : A\langle z/y \rangle.\ d\langle z/y \rangle)$ otherwise |
| $(\Pi x : A.\ d)$ | as for $\lambda,$ with $\Pi$ in place of $\lambda$ |
| $(\mu x : A.\ d)$ | as for $\lambda,$ with $\mu$ in place of $\lambda$ |

This definition is allowed by Lemma 2.3: $x = y$ is decidable [Lemma 1.6, part 5], and
$\langle z/y \rangle$ is applied only to direct parts.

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
   2. $x = y \curlyvee x \ne y$ [Lemma 1.4, part 1, and Lemma 1.6, part 5].
   3. Case: $x = y.$
      1. $x\langle z/y\rangle = z$ [Definition 2.5 and Lemma 1.4, part 2, from the case 2.3].
      2. $\mathrm{Expr}(z)$ [Lemma 1.15, part 1, and Definition 2.1].
      3. $|z| = 1 \curlywedge |x| = 1$ [Definition 1.14, twice].
      4. $P(x)$ [equality and conjunctions, from 2.3.1, 2.3.2 and 2.3.3].
   4. Case: $x \ne y.$
      1. $x\langle z/y\rangle = x$ [Definition 2.5 and Lemma 1.4, part 3, from the case 2.4].
      2. $\mathrm{Expr}(x)$ [Lemma 1.15, part 1, and Definition 2.1].
      3. $P(x)$ [equality and conjunctions, from 2.4.1 and 2.4.2].
   5. $P(x)$ [by $\curlyvee$ elimination on 2.2. Both cases end with this statement: 2.3.4 and 2.4.3].
   6. $\bigwedge x\ P(x)$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Other single symbols.*
   1. Let $i$ be any number, and let $q$ be any of the symbols $\mathsf U_i,$ $\mathsf c_i,$ $\mathsf r_i$ and $\mathsf{end}.$
   2. $q\langle z/y\rangle = q$ [Definition 2.5].
   3. $\mathrm{Expr}(q)$ [Lemma 1.15, part 1, and Definition 2.1].
   4. $P(q)$ [equality and conjunctions, from 3.2 and 3.3].
   5. $\bigwedge i\ (P(\mathsf U_i) \curlywedge P(\mathsf c_i) \curlywedge P(\mathsf r_i)) \curlywedge P(\mathsf{end})$ [by $\bigwedge$ introduction, announced in 3.1, and conjunctions, from 3.4 for each of the four symbols].
4. *Applications.*
   1. Let $d$ and $e$ be any expressions, and suppose that $P(d) \curlywedge P(e)$ (the induction hypothesis).
   2. $(d\ e)\langle z/y\rangle = (d\langle z/y\rangle\ e\langle z/y\rangle)$ [Definition 2.5].
   3. $\mathrm{Expr}((d\langle z/y\rangle\ e\langle z/y\rangle))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 4.1].
   4. $|(d\langle z/y\rangle\ e\langle z/y\rangle)| = 1 + |d\langle z/y\rangle | + |e\langle z/y\rangle | + 1 \curlywedge |(d\ e)| = 1 + |d| + |e| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
   5. $P((d\ e))$ [equality and conjunctions, from 4.2, 4.3, 4.4 and the supposition 4.1].
   6. $P(d) \curlywedge P(e) \Rightarrow P((d\ e))$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   7. $\bigwedge d \bigwedge e\ (P(d) \curlywedge P(e) \Rightarrow P((d\ e)))$ [by $\bigwedge$ introduction, announced in 4.1].
5. *Abstractions.*
   1. Let $x$ be any variable, and $A$ and $d$ any expressions, and suppose that $P(A) \curlywedge P(d)$ (the induction hypothesis).
   2. $|(\lambda x : A.\ d)| = 4 + |A| + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
   3. $x = y \curlyvee x \ne y$ [Lemma 1.4, part 1, and Lemma 1.6, part 5].
   4. Case: $x = y.$
      1. $(\lambda x : A.\ d)\langle z/y\rangle = (\lambda x : A\langle z/y\rangle.\ d)$ [Definition 2.5 and Lemma 1.4, part 2, from the case 5.4].
      2. $\mathrm{Expr}((\lambda x : A\langle z/y\rangle.\ d))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 5.1].
      3. $|(\lambda x : A\langle z/y\rangle.\ d)| = 4 + |A\langle z/y\rangle | + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
      4. $P((\lambda x : A.\ d))$ [equality and conjunctions, from 5.2, 5.4.1, 5.4.2, 5.4.3 and the supposition 5.1].
   5. Case: $x \ne y.$
      1. $(\lambda x : A.\ d)\langle z/y\rangle = (\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)$ [Definition 2.5 and Lemma 1.4, part 3, from the case 5.5].
      2. $\mathrm{Expr}((\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 5.1].
      3. $|(\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)| = 4 + |A\langle z/y\rangle | + 1 + |d\langle z/y\rangle | + 1$ [Lemma 1.9, part 3, and Definition 1.14].
      4. $P((\lambda x : A.\ d))$ [equality and conjunctions, from 5.2, 5.5.1, 5.5.2, 5.5.3 and the supposition 5.1].
   6. $P((\lambda x : A.\ d))$ [by $\curlyvee$ elimination on 5.3. Both cases end with this statement: 5.4.4 and 5.5.4].
   7. $P(A) \curlywedge P(d) \Rightarrow P((\lambda x : A.\ d))$ [by $\Rightarrow$ introduction, which ends the supposition 5.1].
   8. $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\lambda x : A.\ d)))$ [by $\bigwedge$ introduction, announced in 5.1].
6. *Function types.* The steps are those of 5, with $\Pi$ for $\lambda.$ They end with:
   1. $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\Pi x : A.\ d)))$ [the steps 5.1 to 5.8, with $\Pi$ for $\lambda$].
7. *Expressions with* $\mu.$ The steps are those of 5, with $\mu$ for $\lambda.$ They end with:
   1. $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\mu x : A.\ d)))$ [the steps 5.1 to 5.8, with $\mu$ for $\lambda$].
8. *Bar forms.*
   1. Let $C$ and $B$ be any expressions, and suppose that $P(C) \curlywedge P(B)$ (the induction hypothesis).
   2. $(C \mid B)\langle z/y\rangle = (C\langle z/y\rangle \mid B\langle z/y\rangle)$ [Definition 2.5].
   3. $\mathrm{Expr}((C\langle z/y\rangle \mid B\langle z/y\rangle))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 8.1].
   4. $|(C\langle z/y\rangle \mid B\langle z/y\rangle)| = 2 + |C\langle z/y\rangle | + |B\langle z/y\rangle | + 1 \curlywedge |(C \mid B)| = 2 + |C| + |B| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
   5. $P((C \mid B))$ [equality and conjunctions, from 8.2, 8.3, 8.4 and the supposition 8.1].
   6. $P(C) \curlywedge P(B) \Rightarrow P((C \mid B))$ [by $\Rightarrow$ introduction, which ends the supposition 8.1].
   7. $\bigwedge C \bigwedge B\ (P(C) \curlywedge P(B) \Rightarrow P((C \mid B)))$ [by $\bigwedge$ introduction, announced in 8.1].
9. $\bigwedge b\ P(b)$ [induction on expressions, from 2.6, 3.5, 4.7, 5.8, 6.1, 7.1 and 8.7].
10. $\bigwedge y \bigwedge z \bigwedge b\ P(b)$ [by $\bigwedge$ introduction, announced in 1, from 9]. ∎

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

If $x$ is not free in $a,$ then $a[c/x]$ is $a.$ If $x$ is free in $a,$ then $a$ is $x$ or one of
the last five forms of Definition 2.1, and $a[c/x]$ is given by this table:

| $a$ | Condition | $a[c/x]$ |
|---|---|---|
| $x$ | | $c$ |
| $(d\ e)$ | | $(d[c/x]\ e[c/x])$ |
| $(C \mid B)$ | | $(C[c/x] \mid B[c/x])$ |
| $(\lambda y : A.\ b)$ | 1. $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b)$ | $(\lambda y : A[c/x].\ b)$ |
| | 2. otherwise, if $\sim\negthinspace \mathrm{Free}(y, c)$ | $(\lambda y : A[c/x].\ b[c/x])$ |
| | 3. otherwise | $(\lambda z : A[c/x].\ b\langle z/y \rangle[c/x]),$ where $z$ is the new variable for the string $b\ c$ |
| $(\Pi y : A.\ b)$ | as for $\lambda$ | as for $\lambda,$ with $\Pi$ in place of $\lambda$ |
| $(\mu y : A.\ b)$ | as for $\lambda$ | as for $\lambda,$ with $\mu$ in place of $\lambda$ |

Definition 2.6 is allowed by Lemma 2.3:

- The conditions are decidable [Definition 2.4, and Lemmas 1.5 and 1.6].
- $[c/x]$ is applied to direct parts of $a,$ and in condition 3 to $b\langle z/y \rangle.$ The
  direct parts of $a$ are shorter than $a.$ $b\langle z/y \rangle$ is an expression with the same
  length as $b$ [Lemma 2.5], so it is shorter than $a$ too.

In condition 3, $z$ occurs neither in $b$ nor in $c$ [Lemma 2.4, and Lemma 1.13, part 3].

**Example.** The following table shows one substitution for each of the three conditions. The last row is the
example given before the definition. The new variable for the string $\mathsf v_0\ \mathsf v_1$ is
$\mathsf v_2.$

| Condition | Substitution | Result |
|---|---|---|
| 1 | $(\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0)[\mathsf U_0/\mathsf v_0]$ | $\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ |
| 2 | $(\Pi \mathsf v_1 : \mathsf v_0.\ \mathsf v_0)[\mathsf v_2/\mathsf v_0]$ | $\Pi \mathsf v_1 : \mathsf v_2.\ \mathsf v_2$ |
| 3 | $(\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_0)[\mathsf v_1/\mathsf v_0]$ | $\lambda \mathsf v_2 : \mathsf U_0.\ \mathsf v_1$ |

**Lemma 2.6 (substitution).** $\mathrm{Expr}(a[c/x]),$ for expressions $a$ and $c.$

*Proof.* $Q(n)$ is $\bigwedge a\ (|a| \le n \Rightarrow \mathrm{Expr}(a[c/x])).$

1. Let $x$ be any variable and $c$ any expression. We use Induction on $n$ for the property $Q(n).$
2. *Base.*
   1. Let $a$ be any expression, and suppose that $|a| \le 0.$
   2. $\bigvee p \bigvee s\ a = p\ s$ [Lemma 1.15, part 2, and Definition 2.1]. Take such $p$ and $s.$
   3. $|p\ s| = |s| + 1$ [Definition 1.14].
   4. $|s| + 1 \le 0$ [equality, from 2.2, 2.3 and the supposition 2.1].
   5. $|s| < 0$ [Definition 1.10, from 2.4].
   6. $\sim\negthinspace (|s| < 0)$ [Lemma 1.3, part 7, with $|s|$ for $k$].
   7. $\sharp$ [by $\Rightarrow$ elimination, from 2.6 and 2.5].
   8. $\mathrm{Expr}(a[c/x])$ [by $\sharp$ elimination, from 2.7].
   9. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 2.2, from 2.8. The letters $p$ and $s$ are not free in this statement].
   10. $|a| \le 0 \Rightarrow \mathrm{Expr}(a[c/x])$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   11. $Q(0)$ [by $\bigwedge$ introduction, announced in 2.1].
3. *Step.*
   1. Let $n$ be any number, and suppose that $Q(n)$ (the induction hypothesis).
   2. Let $a$ be any expression, and suppose that $|a| \le n + 1.$
   3. We show that $\bigwedge e\ (|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x])).$
      1. Let $e$ be any expression, and suppose that $|e| < |a|.$
      2. $|e| + 1 \le |a|$ [Definition 1.10, from the supposition 3.3.1].
      3. $|e| + 1 \le n + 1$ [Lemma 1.3, part 2, from 3.3.2 and the supposition 3.2].
      4. $|e| \le n$ [Lemma 1.3, part 3, from 3.3.3].
      5. $\mathrm{Expr}(e[c/x])$ [the supposition 3.1, with $e$ for $a,$ from 3.3.4].
      6. $|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x])$ [by $\Rightarrow$ introduction, which ends the supposition 3.3.1].
      7. $\bigwedge e\ (|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x]))$ [by $\bigwedge$ introduction, announced in 3.3.1].
   4. $\mathrm{Free}(x, a) \curlyvee \sim\negthinspace \mathrm{Free}(x, a)$ [Lemma 1.4, part 1, because this is decidable (§2.6)].
   5. Case: $\mathrm{Free}(x, a).$
      1. $\bigvee y\ a = y \curlyvee \bigvee i\ a = \mathsf U_i \curlyvee \bigvee j\ a = \mathsf c_j \curlyvee \bigvee j\ a = \mathsf r_j \curlyvee a = \mathsf{end} \curlyvee \bigvee d \bigvee e\ a = (d\ e) \curlyvee \bigvee C \bigvee B\ a = (C \mid B) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\lambda y : A.\ b) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\Pi y : A.\ b) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\mu y : A.\ b)$ [Lemma 1.15, part 2, and Definition 2.1].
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
      4. Case: $\bigvee d \bigvee e\ a = (d\ e).$ Take such $d$ and $e.$
         1. $|d| < |a| \curlywedge |e| < |a|$ [Lemma 1.9, part 3, Definition 1.14 and Definition 1.10, from the case 3.5.4].
         2. $\mathrm{Expr}(d[c/x]) \curlywedge \mathrm{Expr}(e[c/x])$ [from 3.3.7, twice, and 3.5.4.1].
         3. $a[c/x] = (d[c/x]\ e[c/x])$ [Definition 2.6, from the case 3.5 and the case 3.5.4].
         4. $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1 and equality, from 3.5.4.2 and 3.5.4.3].
         5. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.4, from 3.5.4.4. The letters $d$ and $e$ are not free in this statement].
      5. Case: $\bigvee y \bigvee A \bigvee b\ a = (\lambda y : A.\ b).$ Take such $y,$ $A$ and $b.$
         1. $|A| < |a| \curlywedge |b| < |a|$ [Lemma 1.9, part 3, Definition 1.14 and Definition 1.10, from the case 3.5.5].
         2. $\mathrm{Expr}(A[c/x]) \curlywedge \mathrm{Expr}(b[c/x])$ [from 3.3.7, twice, and 3.5.5.1].
         3. $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b) \curlyvee \sim\negthinspace (y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b))$ [Lemma 1.4, part 1, because this is decidable (Definition 2.6)].
         4. Case: $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b).$
            1. $a[c/x] = (\lambda y : A[c/x].\ b)$ [Definition 2.6 and Lemma 1.4, part 2, from the case 3.5, the case 3.5.5 and the case 3.5.5.4].
            2. $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1 and equality, from 3.5.5.4.1, 3.5.5.2 and the case 3.5.5].
         5. Case: $\sim\negthinspace (y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b)).$
            1. $\sim\negthinspace \mathrm{Free}(y, c) \curlyvee \sim\sim\negthinspace \mathrm{Free}(y, c)$ [Lemma 1.4, part 1, because this is decidable (Definition 2.6)].
            2. Case: $\sim\negthinspace \mathrm{Free}(y, c).$
               1. $a[c/x] = (\lambda y : A[c/x].\ b[c/x])$ [Definition 2.6 and Lemma 1.4, from the case 3.5, the case 3.5.5, the case 3.5.5.5 and the case 3.5.5.5.2].
               2. $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1 and equality, from 3.5.5.5.2.1 and 3.5.5.2].
            3. Case: $\sim\sim\negthinspace \mathrm{Free}(y, c).$
               1. $\bigvee z\ z = \mathsf v_{\mathrm{new}(b\ c)}$ [equality and $\bigvee$ introduction, with $\mathsf v_n$ for $z,$ where $n$ is $\mathrm{new}(b\ c)$]. Take such a $z.$
               2. $a[c/x] = (\lambda z : A[c/x].\ b\langle z/y\rangle[c/x])$ [Definition 2.6 and Lemma 1.4, part 3, from the case 3.5, the case 3.5.5, the case 3.5.5.5, the case 3.5.5.5.3 and 3.5.5.5.3.1].
               3. $\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|$ [Lemma 2.5, from the case 3.5.5].
               4. $|b\langle z/y\rangle | < |a|$ [equality, from 3.5.5.1 and 3.5.5.5.3.3].
               5. $\mathrm{Expr}(b\langle z/y\rangle[c/x])$ [from 3.3.7, with $b\langle z/y\rangle$ for $e,$ from 3.5.5.5.3.3 and 3.5.5.5.3.4].
               6. $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1 and equality, from 3.5.5.5.3.2, 3.5.5.2 and 3.5.5.5.3.5].
               7. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.5.5.3.1, from 3.5.5.5.3.6. The letter $z$ is not free in this statement].
            4. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.5.5.5.1. Both cases end with this statement: 3.5.5.5.2.2 and 3.5.5.5.3.7].
         6. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.5.5.3. Both cases end with this statement: 3.5.5.4.2 and 3.5.5.5.4].
         7. $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination, which ends the choice in 3.5.5, from 3.5.5.6. The letters $y,$ $A$ and $b$ are not free in this statement].
      6. Case: $\bigvee y \bigvee A \bigvee b\ a = (\Pi y : A.\ b).$
         1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.5.1 to 3.5.5.7, with $\Pi$ for $\lambda$].
      7. Case: $\bigvee j\ a = \mathsf c_j.$
         1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.3.1 to 3.5.3.4, with $\mathsf c_j$ for $\mathsf U_i$].
      8. Case: $\bigvee j\ a = \mathsf r_j.$
         1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.3.1 to 3.5.3.4, with $\mathsf r_j$ for $\mathsf U_i$].
      9. Case: $a = \mathsf{end}.$
         1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.3.1 to 3.5.3.3, with $\mathsf{end}$ for $\mathsf U_i$].
      10. Case: $\bigvee C \bigvee B\ a = (C \mid B).$
          1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.4.1 to 3.5.4.5, with $C$ and $B$ for $d$ and $e,$ and $(C \mid B)$ for $(d\ e)$].
      11. Case: $\bigvee y \bigvee A \bigvee b\ a = (\mu y : A.\ b).$
          1. $\mathrm{Expr}(a[c/x])$ [the steps 3.5.5.1 to 3.5.5.7, with $\mu$ for $\lambda$].
      12. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.5.1. All cases end with this statement: 3.5.2.4, 3.5.3.4, 3.5.4.5, 3.5.5.7, 3.5.6.1, 3.5.7.1, 3.5.8.1, 3.5.9.1, 3.5.10.1 and 3.5.11.1].
   6. Case: $\sim\negthinspace \mathrm{Free}(x, a).$
      1. $a[c/x] = a$ [Definition 2.6, from the case 3.6].
      2. $\mathrm{Expr}(a[c/x])$ [equality, from 3.6.1 and 3.2].
   7. $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 3.4. Both cases end with this statement: 3.5.12 and 3.6.2].
   8. $|a| \le n + 1 \Rightarrow \mathrm{Expr}(a[c/x])$ [by $\Rightarrow$ introduction, which ends the supposition 3.2].
   9. $Q(n + 1)$ [by $\bigwedge$ introduction, announced in 3.2].
   10. $Q(n) \Rightarrow Q(n + 1)$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   11. $\bigwedge n\ (Q(n) \Rightarrow Q(n + 1))$ [by $\bigwedge$ introduction, announced in 3.1].
4. $\bigwedge n\ Q(n)$ [Induction on numbers (§1.1), from 2.11 and 3.11].
5. Let $a$ be any expression.
6. $|a| \le |a|$ [Lemma 1.3, part 1, with $|a|$ for $k$].
7. $\mathrm{Expr}(a[c/x])$ [from 4, with $|a|$ for $n,$ and from 5 and 6].
8. $\bigwedge a\ \mathrm{Expr}(a[c/x])$ [by $\bigwedge$ introduction, announced in 5].
9. $\bigwedge x \bigwedge c \bigwedge a\ \mathrm{Expr}(a[c/x])$ [by $\bigwedge$ introduction, announced in 1]. ∎
