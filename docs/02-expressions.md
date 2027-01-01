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

The phrases of §1.2.2 are used in the same way. In the block of **Any** expression $a,$ $\mathrm{Expr}(a)$
is in force. The step that ends it stands for $\Rightarrow$ introduction and $\bigwedge$ introduction. And in the block of
**Some** expression $a$ such that $P(a),$ or of **Some** $a$ such that $P(a),$ $\mathrm{Expr}(a)$ is in force too.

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

**Lemma 2.1 (reading stops exactly at the end of an expression).**

1. *A symbol that is no parenthesis is read as one symbol:* $p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p),$ for symbols $p.$
2. *Strings can be read one after the other:* $Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s').$
3. *Parentheses around a string are read together:* $Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner).$
4. *Expressions are read as a whole:* $Q_0(a) \curlywedge Q_1(a),$ for expressions $a.$

*Approach.* The number of open parentheses does not change at $p.$ So the equations for $\mathrm{part}$ and
$\mathrm{rest}$ give the values directly.

*Proof of part 1.* Let $p$ be any symbol. Suppose that $p \ne \ulcorner \curlywedge p \ne \urcorner.$

> 1 **Any** string of symbols $t$ and any number $k.$
>
> 2 $\mathrm{open}(p, 0) = 0 \curlywedge \mathrm{open}(p, k + 1) = k + 1$ [Definition 2.2 and Symbols (§1.1), from the supposition of the proof].
>
> 3 $\mathrm{part}(p\ t, 0) = p \curlywedge \mathrm{rest}(p\ t, 0) = t$ [Definition 2.2 and Lemma 1.4, part 2, from 2].
>
> 4 $k + 1 \ne 0$ [Numbers (§1.1)].
>
> 5 $\mathrm{part}(p\ t, k + 1) = p\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(p\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.4, part 3, from 2 and 4].

6 $Q_0(p)$ and $Q_1(p)$ [by $\bigwedge$ introduction, which ends 1].

7 $Q_0(p) \curlywedge Q_1(p)$ [by $\curlywedge$ introduction, from 6].

8 $p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 $\bigwedge p\ (p \ne \ulcorner \curlywedge p \ne \urcorner \Rightarrow Q_0(p) \curlywedge Q_1(p))$ [by $\bigwedge$ introduction, which ends the scope of $p$]. ∎

*Approach.* The supposition is used for $s,$ followed by $s'\ t,$ and then for $s',$ followed by $t.$

*Proof of part 2.* Let $s$ and $s'$ be any strings of symbols. Suppose that $Q_1(s) \curlywedge Q_1(s').$

> 1 **Any** string of symbols $t$ and any number $k.$
>
> 2 $\mathrm{part}(s\ s'\ t, k + 1) = s\ \mathrm{part}(s'\ t, k + 1) \curlywedge \mathrm{rest}(s\ s'\ t, k + 1) = \mathrm{rest}(s'\ t, k + 1)$ [by $\bigwedge$ elimination, with $s'\ t$ for $t,$ from the supposition of the proof for $s$].
>
> 3 $\mathrm{part}(s'\ t, k + 1) = s'\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(s'\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [the supposition of the proof for $s'$].
>
> 4 $\mathrm{part}((s\ s')\ t, k + 1) = (s\ s')\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}((s\ s')\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [equality, then grouping, from 2 and 3].

5 $Q_1(s\ s')$ [by $\bigwedge$ introduction, which ends 1].

6 $Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s')$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge s \bigwedge s'\ (Q_1(s) \curlywedge Q_1(s') \Rightarrow Q_1(s\ s'))$ [by $\bigwedge$ introduction, which ends the scope of $s$ and $s'$]. ∎

*Approach.* The left parenthesis increases the number of open parentheses by $1,$ $s$ is read by the supposition, and
the right parenthesis decreases the number again. For $Q_0,$ it becomes $0,$ and reading stops there.

*Proof of part 3.* $w$ is the string $\ulcorner\ s\ \urcorner.$ So $w\ t$ is $\ulcorner\ (s\ \urcorner\ t).$ Let $s$
be any string of symbols. Suppose that $Q_1(s).$

1 We show that $Q_0(w).$

> 2 **Any** string of symbols $t.$
>
> 3 $\mathrm{open}(\ulcorner, 0) = 1 \curlywedge 1 \ne 0$ [Definition 2.2, Numbers (§1.1), then $\curlywedge$ introduction].
>
> 4 $\mathrm{part}(w\ t, 0) = \ulcorner\ \mathrm{part}(s\ \urcorner\ t, 1) \curlywedge \mathrm{rest}(w\ t, 0) = \mathrm{rest}(s\ \urcorner\ t, 1)$ [Definition 2.2 and Lemma 1.4, part 3, from 3].
>
> 5 $\mathrm{part}(s\ \urcorner\ t, 1) = s\ \mathrm{part}(\urcorner\ t, 1) \curlywedge \mathrm{rest}(s\ \urcorner\ t, 1) = \mathrm{rest}(\urcorner\ t, 1)$ [by $\bigwedge$ elimination, with $\urcorner\ t$ for $t$ and $0$ for $k,$ from the supposition of the proof].
>
> 6 $\mathrm{open}(\urcorner, 1) = 0$ [Definition 2.2, definition of $\mathrm{pred}$ (§1.1.8.3), then equality].
>
> 7 $\mathrm{part}(\urcorner\ t, 1) = \urcorner \curlywedge \mathrm{rest}(\urcorner\ t, 1) = t$ [Definition 2.2 and Lemma 1.4, part 2, from 6].
>
> 8 $\mathrm{part}(w\ t, 0) = w \curlywedge \mathrm{rest}(w\ t, 0) = t$ [equality, from 4, 5 and 7].

9 $Q_0(w)$ [by $\bigwedge$ introduction, which ends 2].

10 We show that $Q_1(w).$

> 11 **Any** string of symbols $t$ and any number $k.$
>
> 12 $\mathrm{open}(\ulcorner, k + 1) = k + 2 \curlywedge k + 2 \ne 0$ [Definition 2.2, Numbers (§1.1), then $\curlywedge$ introduction].
>
> 13 $\mathrm{part}(w\ t, k + 1) = \ulcorner\ \mathrm{part}(s\ \urcorner\ t, k + 2) \curlywedge \mathrm{rest}(w\ t, k + 1) = \mathrm{rest}(s\ \urcorner\ t, k + 2)$ [Definition 2.2 and Lemma 1.4, part 3, from 12].
>
> 14 $\mathrm{part}(s\ \urcorner\ t, k + 2) = s\ \mathrm{part}(\urcorner\ t, k + 2) \curlywedge \mathrm{rest}(s\ \urcorner\ t, k + 2) = \mathrm{rest}(\urcorner\ t, k + 2)$ [by $\bigwedge$ elimination, with $\urcorner\ t$ for $t$ and $k + 1$ for $k,$ from the supposition of the proof].
>
> 15 $\mathrm{open}(\urcorner, k + 2) = k + 1 \curlywedge k + 1 \ne 0$ [Definition 2.2, definition of $\mathrm{pred}$ (§1.1.8.3), Numbers (§1.1), equality, then $\curlywedge$ introduction].
>
> 16 $\mathrm{part}(\urcorner\ t, k + 2) = \urcorner\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(\urcorner\ t, k + 2) = \mathrm{rest}(t, k + 1)$ [Definition 2.2 and Lemma 1.4, part 3, from 15].
>
> 17 $\mathrm{part}(w\ t, k + 1) = w\ \mathrm{part}(t, k + 1) \curlywedge \mathrm{rest}(w\ t, k + 1) = \mathrm{rest}(t, k + 1)$ [equality, then grouping, from 13, 14 and 16].

18 $Q_1(w)$ [by $\bigwedge$ introduction, which ends 11].

19 $Q_0(w) \curlywedge Q_1(w)$ [by $\curlywedge$ introduction, from 9 and 18].

20 $Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

21 $\bigwedge s\ (Q_1(s) \Rightarrow Q_0(\ulcorner\ s\ \urcorner) \curlywedge Q_1(\ulcorner\ s\ \urcorner))$ [by $\bigwedge$ introduction, which ends the scope of $s$]. ∎

*Approach.* Induction on expressions. A single symbol is read by part 1. Each other form consists of parentheses
around symbols and direct parts, and is read by parts 1 to 3 and the induction hypothesis.

*Proof of part 4.* By induction on expressions, where $P(a)$ is: $Q_0(a) \curlywedge Q_1(a).$

1 *Single symbols.*

> 2 **Any** variable $x$ and any numbers $i$ and $j.$
>
> 3 $x \ne \ulcorner \curlywedge x \ne \urcorner$ [Symbols (§1.1)], so $P(x)$ [part 1, with $x$ for $p$].
>
> 4 $\mathsf U_i \ne \ulcorner \curlywedge \mathsf U_i \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf U_i)$ [part 1, with $\mathsf U_i$ for $p$].
>
> 5 $\mathsf c_j \ne \ulcorner \curlywedge \mathsf c_j \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf c_j)$ [part 1, with $\mathsf c_j$ for $p$].
>
> 6 $\mathsf r_j \ne \ulcorner \curlywedge \mathsf r_j \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf r_j)$ [part 1, with $\mathsf r_j$ for $p$].
>
> 7 $\mathsf{end} \ne \ulcorner \curlywedge \mathsf{end} \ne \urcorner$ [Symbols (§1.1)], so $P(\mathsf{end})$ [part 1, with $\mathsf{end}$ for $p$].

8 $\bigwedge x\ P(x),$ $\bigwedge i\ P(\mathsf U_i),$ $\bigwedge j\ P(\mathsf c_j),$ $\bigwedge j\ P(\mathsf r_j)$ and $P(\mathsf{end})$ [by $\bigwedge$ introduction, which ends 2].

9 *Applications.*

> 10 **Any** expressions $a$ and $b.$
>
> > 11 **Suppose** $P(a) \curlywedge P(b)$ (the induction hypothesis).
> >
> > 12 $Q_1(a\ b)$ [part 2, with $a$ and $b$ for $s$ and $s',$ from the supposition 11].
> >
> > 13 $P((a\ b))$ [part 3, with $a\ b$ for $s,$ from 12].
>
> 14 $P(a) \curlywedge P(b) \Rightarrow P((a\ b))$ [by $\Rightarrow$ introduction, which ends 11].

15 $\bigwedge a \bigwedge b\ (P(a) \curlywedge P(b) \Rightarrow P((a\ b)))$ [by $\bigwedge$ introduction, which ends 10].

16 *Bar forms.*

> 17 **Any** expressions $C$ and $B.$
>
> > 18 **Suppose** $P(C) \curlywedge P(B)$ (the induction hypothesis).
> >
> > 19 ${\mid} \ne \ulcorner \curlywedge {\mid} \ne \urcorner$ [Symbols (§1.1)], so $Q_1({\mid})$ [part 1, with ${\mid}$ for $p$].
> >
> > 20 $Q_1({\mid}\ C\ B)$ [part 2, twice, for the strings ${\mid},$ $C$ and $B$ in this order, from 19 and the supposition 18].
> >
> > 21 $P((C \mid B))$ [part 3, with ${\mid}\ C\ B$ for $s,$ from 20].
>
> 22 $P(C) \curlywedge P(B) \Rightarrow P((C \mid B))$ [by $\Rightarrow$ introduction, which ends 18].

23 $\bigwedge C \bigwedge B\ (P(C) \curlywedge P(B) \Rightarrow P((C \mid B)))$ [by $\bigwedge$ introduction, which ends 17].

24 *Abstractions.*

> 25 **Any** variable $x$ and any expressions $A$ and $b.$
>
> > 26 **Suppose** $P(A) \curlywedge P(b)$ (the induction hypothesis).
> >
> > 27 $\lambda \ne \ulcorner \curlywedge \lambda \ne \urcorner$ [Symbols (§1.1)], so $Q_1(\lambda)$ [part 1, with $\lambda$ for $p$].
> >
> > 28 $x \ne \ulcorner \curlywedge x \ne \urcorner$ [Symbols (§1.1)], so $Q_1(x)$ [part 1, with $x$ for $p$].
> >
> > 29 ${:} \ne \ulcorner \curlywedge {:} \ne \urcorner$ [Symbols (§1.1)], so $Q_1({:})$ [part 1, with ${:}$ for $p$].
> >
> > 30 ${.} \ne \ulcorner \curlywedge {.} \ne \urcorner$ [Symbols (§1.1)], so $Q_1({.})$ [part 1, with ${.}$ for $p$].
> >
> > 31 $Q_1(\lambda x : A.\ b)$ [part 2, five times, for the strings $\lambda,$ $x,$ ${:},$ $A,$ ${.}$ and $b$ in this order, from 27, 28, 29, 30 and the supposition 26].
> >
> > 32 $P((\lambda x : A.\ b))$ [part 3, with $\lambda x : A.\ b$ for $s,$ from 31].
>
> 33 $P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b))$ [by $\Rightarrow$ introduction, which ends 26].

34 $\bigwedge x \bigwedge A \bigwedge b\ (P(A) \curlywedge P(b) \Rightarrow P((\lambda x : A.\ b)))$ [by $\bigwedge$ introduction, which ends 25].

35 *Function types.* The steps are those for abstractions, with $\Pi$ for $\lambda$ and $B$ for $b.$ They end with:

36 $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\Pi x : A.\ B)))$ [the steps 25 to 34, with $\Pi$ for $\lambda$ and $B$ for $b$].

37 *Expressions with* $\mu.$ The steps are those for abstractions, with $\mu$ for $\lambda$ and $B$ for $b.$ They end with:

38 $\bigwedge x \bigwedge A \bigwedge B\ (P(A) \curlywedge P(B) \Rightarrow P((\mu x : A.\ B)))$ [the steps 25 to 34, with $\mu$ for $\lambda$ and $B$ for $b$].

39 $\bigwedge a\ P(a)$ [induction on expressions, from 8, 15, 23, 34, 36 and 38]. ∎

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

**Lemma 2.2 (an expression can be read in only one way).** The letters $t$ and $t'$ stand for strings of symbols.

1. *Where an expression ends is determined:* $a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t'.$
2. *Each form has its property:* $R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end}) \curlywedge R_6((a\ b)) \curlywedge R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B)).$
3. *No string has two of the ten properties:* $\sim\negthinspace (P(u) \curlywedge Q(u)),$ for every string of symbols $u,$ if $P$ and $Q$ are two different ones of the ten properties in the table.
4. *The direct parts of an application are determined:* $(a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b'.$
5. *Those of an abstraction are determined:* $(\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b'.$
6. *Those of a function type are determined:* $(\Pi x : A.\ B) = (\Pi x' : A'.\ B') \Rightarrow x = x' \curlywedge A = A' \curlywedge B = B'.$
7. *Those of a bar form are determined:* $(C \mid B) = (C' \mid B') \Rightarrow C = C' \curlywedge B = B'.$
8. *Those of an expression with* $\mu$ *are determined:* $(\mu x : A.\ B) = (\mu x' : A'.\ B') \Rightarrow x = x' \curlywedge A = A' \curlywedge B = B'.$

So every expression has only one form: the property for its form is true [part 2], and none of the
others is [part 3]. There is also only one choice of the variable $x$ and of the direct parts [parts
4 to 8]. For the forms that are single symbols, that there is only one choice of the variable or
number is given [Symbols (§1.1)].

*Approach.* The functions $\mathrm{part}$ and $\mathrm{rest}$ find $a$ and $t$ again from the string $a\ t.$

*Proof of part 1.* Let $a$ and $a'$ be any expressions, and $t$ and $t'$ any strings of symbols. Suppose that
$a\ t = a'\ t'.$

1 $\mathrm{part}(a\ t, 0) = a \curlywedge \mathrm{rest}(a\ t, 0) = t$ [Lemma 2.1, part 4].

2 $\mathrm{part}(a'\ t', 0) = a' \curlywedge \mathrm{rest}(a'\ t', 0) = t'$ [Lemma 2.1, part 4, with $a'$ and $t'$ for $a$ and $t$].

3 $a = a' \curlywedge t = t'$ [equality, from 1, 2 and the supposition of the proof].

4 $a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 $\bigwedge a \bigwedge a' \bigwedge t \bigwedge t'\ (a\ t = a'\ t' \Rightarrow a = a' \curlywedge t = t')$ [by $\bigwedge$ introduction, which ends the scope of $a,$ $a',$ $t$ and $t'$]. ∎

*Approach.* We first prove that every expression begins with one of the six kinds of symbols in $\mathrm{Begins}.$
Then the first two symbols of each form are looked up in the table for $\mathrm{class}.$

*Proof of part 2.*

1 We show that $\bigwedge a \bigwedge t\ \mathrm{Begins}(\mathrm{first}(a\ t)).$

> 2 **Any** expression $a$ and any string of symbols $t.$
>
> 3 $\bigvee x\ a = x \curlyvee \bigvee i\ a = \mathsf U_i \curlyvee \bigvee j\ a = \mathsf c_j \curlyvee \bigvee j\ a = \mathsf r_j \curlyvee a = \mathsf{end} \curlyvee \bigvee s\ a = \ulcorner\ s$ [Lemma 1.15, part 2, and Definition 2.1].
>
> > 4 **Case** $\bigvee x\ a = x.$
> >
> > > 5 **Some** $x$ such that $a = x.$
> > >
> > > 6 $\mathrm{first}(a\ t) = x$ [Definition 1.15, then equality, from the choice in 5].
> > >
> > > 7 $\mathrm{class}(x) = 9$ [definition of $\mathrm{class}$].
> > >
> > > 8 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality, then $\curlyvee$ introduction, from 6 and 7].
> >
> > 9 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination on the case 4, which ends 5. The letter $x$ is not free in this statement].
>
> > 10 **Case** $\bigvee i\ a = \mathsf U_i.$
> >
> > > 11 **Some** $i$ such that $a = \mathsf U_i.$
> > >
> > > 12 $\mathrm{first}(a\ t) = \mathsf U_i$ [Definition 1.15, then equality, from the choice in 11].
> > >
> > > 13 $\mathrm{class}(\mathsf U_i) = 10$ [definition of $\mathrm{class}$].
> > >
> > > 14 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality, then $\curlyvee$ introduction, from 12 and 13].
> >
> > 15 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination on the case 10, which ends 11. The letter $i$ is not free in this statement].
>
> > 16 **Case** $\bigvee j\ a = \mathsf c_j.$
> >
> > > 17 **Some** $j$ such that $a = \mathsf c_j.$
> > >
> > > 18 $\mathrm{first}(a\ t) = \mathsf c_j$ [Definition 1.15, then equality, from the choice in 17].
> > >
> > > 19 $\mathrm{class}(\mathsf c_j) = 14$ [definition of $\mathrm{class}$].
> > >
> > > 20 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality, then $\curlyvee$ introduction, from 18 and 19].
> >
> > 21 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination on the case 16, which ends 17. The letter $j$ is not free in this statement].
>
> > 22 **Case** $\bigvee j\ a = \mathsf r_j.$
> >
> > > 23 **Some** $j$ such that $a = \mathsf r_j.$
> > >
> > > 24 $\mathrm{first}(a\ t) = \mathsf r_j$ [Definition 1.15, then equality, from the choice in 23].
> > >
> > > 25 $\mathrm{class}(\mathsf r_j) = 15$ [definition of $\mathrm{class}$].
> > >
> > > 26 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality, then $\curlyvee$ introduction, from 24 and 25].
> >
> > 27 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination on the case 22, which ends 23. The letter $j$ is not free in this statement].
>
> > 28 **Case** $a = \mathsf{end}.$
> >
> > 29 $\mathrm{first}(a\ t) = \mathsf{end}$ [Definition 1.15, then equality, from the case 28].
> >
> > 30 $\mathrm{class}(\mathsf{end}) = 13$ [definition of $\mathrm{class}$].
> >
> > 31 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality, then $\curlyvee$ introduction, from 29 and 30].
>
> > 32 **Case** $\bigvee s\ a = \ulcorner\ s.$
> >
> > > 33 **Some** $s$ such that $a = \ulcorner\ s.$
> > >
> > > 34 $\mathrm{first}(a\ t) = \ulcorner$ [Definition 1.15, equality, then grouping, from the choice in 33].
> > >
> > > 35 $\mathrm{class}(\ulcorner) = 2$ [definition of $\mathrm{class}$].
> > >
> > > 36 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [equality, then $\curlyvee$ introduction, from 34 and 35].
> >
> > 37 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigvee$ elimination on the case 32, which ends 33. The letter $s$ is not free in this statement].
>
> 38 $\mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\curlyvee$ elimination on 3, five times, which ends 4, 10, 16, 22, 28 and 32].

39 $\bigwedge a \bigwedge t\ \mathrm{Begins}(\mathrm{first}(a\ t))$ [by $\bigwedge$ introduction, which ends 2].

> 40 **Any** variable $x,$ any numbers $i$ and $j$ and any expressions $a,$ $b,$ $A,$ $B$ and $C.$
>
> 41 $R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end})$ [Definition 1.15 and definition of $\mathrm{class},$ for each of the five symbols, then $\curlywedge$ introduction].
>
> 42 $\mathrm{class}(\mathrm{first}((a\ b))) = 2$ [Definition 1.15 and definition of $\mathrm{class}$].
>
> 43 $\mathrm{tail}((a\ b)) = a\ b\ \urcorner$ [Definition 1.15].
>
> 44 $\mathrm{Begins}(\mathrm{first}(a\ b\ \urcorner))$ [by $\bigwedge$ elimination, from 39, with $b\ \urcorner$ for $t$].
>
> 45 $R_6((a\ b))$ [equality, then $\curlywedge$ introduction, from 42, 43 and 44].
>
> 46 $R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B))$ [Definition 1.15 and definition of $\mathrm{class},$ for the first two symbols of each of the four strings, then $\curlywedge$ introduction].
>
> 47 $R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end}) \curlywedge R_6((a\ b)) \curlywedge R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B))$ [by $\curlywedge$ introduction, from 41, 45 and 46].

48 $\bigwedge x \bigwedge i \bigwedge j \bigwedge a \bigwedge b \bigwedge A \bigwedge B \bigwedge C\ (R_1(x) \curlywedge R_2(\mathsf U_i) \curlywedge R_3(\mathsf c_j) \curlywedge R_4(\mathsf r_j) \curlywedge R_5(\mathsf{end}) \curlywedge R_6((a\ b)) \curlywedge R_7((C \mid B)) \curlywedge R_8((\lambda x : A.\ b)) \curlywedge R_9((\Pi x : A.\ B)) \curlywedge R_{10}((\mu x : A.\ B)))$ [by $\bigwedge$ introduction, which ends 40]. ∎

*Approach.* Two different properties require different numbers for the same symbol. Only the property for applications
allows several numbers for the second symbol, and so it is treated separately.

*Proof of part 3.* First, let neither $P$ nor $Q$ be $R_6,$ or let one of them be one of $R_1$ to $R_5.$ Then the
following table gives a term $X$ and two numbers $m$ and $n,$ where $P(u)$ contains $X = m,$ and $Q(u)$ contains
$X = n.$ In each row, $m$ and $n$ are different:

| $P$ | $Q$ | $X$ | $m$ and $n$ |
|---|---|---|---|
| one of $R_1$ to $R_5$ | another one of $R_1$ to $R_5$ | $\mathrm{class}(\mathrm{first}(u))$ | two different ones of the numbers $9,$ $10,$ $14,$ $15$ and $13$ |
| one of $R_1$ to $R_5$ | one of $R_6$ to $R_{10}$ | $\mathrm{class}(\mathrm{first}(u))$ | one of the numbers $9,$ $10,$ $14,$ $15$ and $13;$ and $2$ |
| one of $R_7$ to $R_{10}$ | another one of $R_7$ to $R_{10}$ | $\mathrm{class}(\mathrm{first}(\mathrm{tail}(u)))$ | two different ones of the numbers $12,$ $0,$ $1$ and $11$ |

If $P$ and $Q$ are exchanged in a row, $m$ and $n$ are exchanged too, and the proof is the same.

Let $u$ be any string of symbols. Suppose that $P(u) \curlywedge Q(u).$

1 $X = m$ and $X = n$ [by $\curlywedge$ elimination, from the supposition of the proof].

2 $m = n \curlywedge m \ne n$ [equality, Numbers (§1.1), Lemma 1.1, part 2, then $\curlywedge$ introduction, from 1].

3 $\sharp$ [by $\Rightarrow$ elimination, from 2].

4 $\sim\negthinspace (P(u) \curlywedge Q(u))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 $\bigwedge u\ \sim\negthinspace (P(u) \curlywedge Q(u))$ [by $\bigwedge$ introduction, which ends the scope of $u$]. ∎

The remaining pairs are $R_6$ with one of $R_7$ to $R_{10}.$ Let $Q$ be one of these four, $m$ its
number $12,$ $0,$ $1$ or $11,$ and $q$ the symbol $\mathrm{first}(\mathrm{tail}(u)).$

*Proof for the remaining pairs.* Let $u$ be any string of symbols. Suppose that $R_6(u) \curlywedge Q(u).$

1 $\mathrm{class}(q) = m$ [by $\curlywedge$ elimination, from the supposition of the proof].

2 $\mathrm{Begins}(q)$ [by $\curlywedge$ elimination, from the supposition of the proof]. This is a disjunction of six statements $\mathrm{class}(q) = n,$ where $n$ is $9,$ $10,$ $14,$ $15,$ $13$ or $2.$

> 3 **Case** $\mathrm{class}(q) = n,$ for one of these six numbers. The steps are the same in all six cases.
>
> 4 $m = n \curlywedge m \ne n$ [equality, Numbers (§1.1), Lemma 1.1, part 2, then $\curlywedge$ introduction, from 1 and the case 3].
>
> 5 $\sharp$ [by $\Rightarrow$ elimination, from 4].

6 $\sharp$ [by $\curlyvee$ elimination on 2, five times, which ends 3 in all six cases].

7 $\sim\negthinspace (R_6(u) \curlywedge Q(u))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

8 $\bigwedge u\ \sim\negthinspace (R_6(u) \curlywedge Q(u))$ [by $\bigwedge$ introduction, which ends the scope of $u$]. ∎

*Approach.* The first symbol is removed from both sides. Then part 1 is used for the first direct part, and again for
the second one.

*Proof of part 4.* Let $a,$ $b,$ $a'$ and $b'$ be any expressions. Suppose that $(a\ b) = (a'\ b').$

1 $a\ b\ \urcorner = a'\ b'\ \urcorner$ [Lemma 1.8, part 3, from left to right, from the supposition of the proof].

2 $a = a' \curlywedge b\ \urcorner = b'\ \urcorner$ [part 1, with $b\ \urcorner$ and $b'\ \urcorner$ for $t$ and $t',$ from 1].

3 $b = b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ and $\urcorner$ for $t$ and $t',$ from 2].

4 $a = a' \curlywedge b = b'$ [by $\curlywedge$ introduction, from 2 and 3].

5 $(a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge a \bigwedge b \bigwedge a' \bigwedge b'\ ((a\ b) = (a'\ b') \Rightarrow a = a' \curlywedge b = b')$ [by $\bigwedge$ introduction, which ends the scope of $a,$ $b,$ $a'$ and $b'$]. ∎

*Approach.* As for part 4. The symbols between the direct parts are removed by Lemma 1.8, part 3.

*Proof of part 5.* Let $x$ and $x'$ be any variables, and $A,$ $b,$ $A'$ and $b'$ any expressions. Suppose that
$(\lambda x : A.\ b) = (\lambda x' : A'.\ b').$

1 $x\ {:}\ A\ {.}\ b\ \urcorner = x'\ {:}\ A'\ {.}\ b'\ \urcorner$ [Lemma 1.8, part 3, from left to right, twice, from the supposition of the proof].

2 $x = x' \curlywedge {:}\ A\ {.}\ b\ \urcorner = {:}\ A'\ {.}\ b'\ \urcorner$ [Lemma 1.8, part 3, from left to right, from 1].

3 $A\ {.}\ b\ \urcorner = A'\ {.}\ b'\ \urcorner$ [Lemma 1.8, part 3, from left to right, from 2].

4 $A = A' \curlywedge {.}\ b\ \urcorner = {.}\ b'\ \urcorner$ [part 1, with $A$ and $A'$ for $a$ and $a',$ from 3].

5 $b\ \urcorner = b'\ \urcorner$ [Lemma 1.8, part 3, from left to right, from 4].

6 $b = b'$ [part 1, with $b$ and $b'$ for $a$ and $a',$ from 5].

7 $x = x' \curlywedge A = A' \curlywedge b = b'$ [by $\curlywedge$ introduction, from 2, 4 and 6].

8 $(\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 $\bigwedge x \bigwedge x' \bigwedge A \bigwedge b \bigwedge A' \bigwedge b'\ ((\lambda x : A.\ b) = (\lambda x' : A'.\ b') \Rightarrow x = x' \curlywedge A = A' \curlywedge b = b')$ [by $\bigwedge$ introduction, which ends the scope of $x,$ $x',$ $A,$ $b,$ $A'$ and $b'$]. ∎

*Approach.* As for part 5.

*Proof of part 6.* The steps are those of the proof of part 5, with $\Pi$ for $\lambda,$ $B$ for
$b,$ and $B'$ for $b'.$ ∎

*Approach.* As for part 4, with two symbols before the first direct part.

*Proof of part 7.* Let $C,$ $B,$ $C'$ and $B'$ be any expressions. Suppose that $(C \mid B) = (C' \mid B').$

1 $C\ B\ \urcorner = C'\ B'\ \urcorner$ [Lemma 1.8, part 3, from left to right, twice, from the supposition of the proof].

2 $C = C' \curlywedge B\ \urcorner = B'\ \urcorner$ [part 1, with $C,$ $C',$ $B\ \urcorner$ and $B'\ \urcorner$ for $a,$ $a',$ $t$ and $t',$ from 1].

3 $B = B'$ [part 1, with $B$ and $B'$ for $a$ and $a',$ and $\urcorner$ for $t$ and $t',$ from 2].

4 $C = C' \curlywedge B = B'$ [by $\curlywedge$ introduction, from 2 and 3].

5 $(C \mid B) = (C' \mid B') \Rightarrow C = C' \curlywedge B = B'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge C \bigwedge B \bigwedge C' \bigwedge B'\ ((C \mid B) = (C' \mid B') \Rightarrow C = C' \curlywedge B = B')$ [by $\bigwedge$ introduction, which ends the scope of $C,$ $B,$ $C'$ and $B'$]. ∎

*Approach.* As for part 5.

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

**Lemma 2.3 (recursion on expressions: one equation for each form defines a function).**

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

*Approach.* We define a function $G$ by recursion on a number $k,$ which limits how often the equations are used. Then we
show that this number does not matter, if it is large enough.

*Proof.* The proof is written for any choice of the ten
equations. For a particular choice, a step about "each $F(Z, L)$" stands for one step for each term of this form in
the ten terms $W,$ and a step about "each of the ten equations" stands for ten steps.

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

1 We show that the terms in the table are correct if $s$ is $X.$

> 2 **Any** variable $x,$ any numbers $i$ and $j$ and any expressions $a,$ $b,$ $A,$ $B$ and $C.$
>
> 3 $\mathrm{first}(x) = x$ [Definition 1.15].
>
> 4 $\mathrm{index}(\mathrm{first}(\mathsf U_i)) = i \curlywedge \mathrm{index}(\mathrm{first}(\mathsf c_j)) = j \curlywedge \mathrm{index}(\mathrm{first}(\mathsf r_j)) = j$ [Definition 1.15 and definition of $\mathrm{index}$].
>
> 5 $\mathrm{tail}((a\ b)) = a\ b\ \urcorner$ [Definition 1.15].
>
> 6 $\mathrm{part}(a\ b\ \urcorner, 0) = a \curlywedge \mathrm{rest}(a\ b\ \urcorner, 0) = b\ \urcorner$ [Lemma 2.1, part 4, with $b\ \urcorner$ for $t$].
>
> 7 $\mathrm{part}(b\ \urcorner, 0) = b$ [Lemma 2.1, part 4, with $b$ for $a$ and $\urcorner$ for $t$].
>
> 8 $\mathrm{tail}((\lambda x : A.\ b)) = \lambda\ x\ {:}\ A\ {.}\ b\ \urcorner$ [Definition 1.15].
>
> 9 $\mathrm{first}(\mathrm{tail}(\lambda\ x\ {:}\ A\ {.}\ b\ \urcorner)) = x$ [Definition 1.15, twice].
>
> 10 $\mathrm{tail}(\mathrm{tail}(\mathrm{tail}(\lambda\ x\ {:}\ A\ {.}\ b\ \urcorner))) = A\ {.}\ b\ \urcorner$ [Definition 1.15, three times].
>
> 11 $\mathrm{part}(A\ {.}\ b\ \urcorner, 0) = A \curlywedge \mathrm{rest}(A\ {.}\ b\ \urcorner, 0) = {.}\ b\ \urcorner$ [Lemma 2.1, part 4, with $A$ for $a$ and ${.}\ b\ \urcorner$ for $t$].
>
> 12 $\mathrm{tail}({.}\ b\ \urcorner) = b\ \urcorner$ [Definition 1.15].
>
> 13 For $(\Pi x : A.\ B)$ and $(\mu x : A.\ B),$ the same equations are true [the steps 8 to 12 and 7, with $\Pi$ or $\mu$ for $\lambda$ and $B$ for $b$].
>
> 14 $\mathrm{tail}(\mathrm{tail}((C \mid B))) = C\ B\ \urcorner$ [Definition 1.15, twice].
>
> 15 For $(C \mid B),$ the last two equations for $(a\ b)$ are true with $C$ for $a$ and $B$ for $b$ [Lemma 2.1, part 4, twice].
>
> 16 For each letter in $X,$ the term in the table is equal to the letter if $s$ is $X$ [equality, from 3 to 15].

17 The same for every $x,$ $i,$ $j,$ $a,$ $b,$ $A,$ $B$ and $C$ [by $\bigwedge$ introduction, which ends 2].

18 For each of the ten equations, $G(k + 1, X, r) = W_k,$ for every $k$ and $r$ and for all letters in $X$ [definition of $G$ and Lemma 1.4, from 17 and Lemma 2.2, parts 2 and 3].

19 We show that $\bigwedge c \bigvee m\ |c| = m + 1,$ where $c$ stands for expressions.

> 20 **Any** expression $c.$
>
> 21 $\bigvee p \bigvee s\ c = p\ s$ [Lemma 1.15, part 2, and Definition 2.1].
>
> > 22 **Some** $p$ and $s$ such that $c = p\ s.$
> >
> > 23 $|p\ s| = |s| + 1$ [Definition 1.14].
> >
> > 24 $\bigvee m\ |c| = m + 1$ [equality, then $\bigvee$ introduction, with $|s|$ for $m,$ from the choice in 22 and 23].
>
> 25 $\bigvee m\ |c| = m + 1$ [by $\bigvee$ elimination on 21, twice, which ends 22. The letters $p$ and $s$ are not free in this statement].

26 $\bigwedge c \bigvee m\ |c| = m + 1$ [by $\bigwedge$ introduction, which ends 20].

27 *Base.*

> 28 **Any** expression $c,$ any numbers $k$ and $l$ and any object $r.$
>
> > 29 **Suppose** $|c| \le 0 \curlywedge |c| \le k \curlywedge |c| \le l.$
> >
> > 30 $\bigvee m\ |c| = m + 1$ [by $\bigwedge$ elimination, from 26].
> >
> > > 31 **Some** $m$ such that $|c| = m + 1.$
> > >
> > > 32 $m + 1 \le 0$ [equality, from the choice in 31 and the supposition 29].
> > >
> > > 33 $m < 0$ [Definition 1.10, from 32].
> > >
> > > 34 $\sim\negthinspace (m < 0)$ [Lemma 1.3, part 7, with $m$ for $k$].
> > >
> > > 35 $\sharp$ [by $\Rightarrow$ elimination, from 34 and 33].
> > >
> > > 36 $G(k, c, r) = G(l, c, r)$ [by $\sharp$ elimination, from 35].
> >
> > 37 $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination on 30, which ends 31. The letter $m$ is not free in this statement].
>
> 38 $|c| \le 0 \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)$ [by $\Rightarrow$ introduction, which ends 29].

39 $Q(0)$ [by $\bigwedge$ introduction, which ends 28].

40 *Step.*

> 41 **Any** number $n.$
>
> > 42 **Suppose** $Q(n)$ (the induction hypothesis).
> >
> > > 43 **Any** expression $c,$ any numbers $k$ and $l$ and any object $r.$
> > >
> > > > 44 **Suppose** $|c| \le n + 1 \curlywedge |c| \le k \curlywedge |c| \le l.$
> > > >
> > > > 45 $\bigvee x\ c = x \curlyvee \bigvee i\ c = \mathsf U_i \curlyvee \bigvee j\ c = \mathsf c_j \curlyvee \bigvee j\ c = \mathsf r_j \curlyvee c = \mathsf{end} \curlyvee \bigvee a \bigvee b\ c = (a\ b) \curlyvee \bigvee C \bigvee B\ c = (C \mid B) \curlyvee \bigvee x \bigvee A \bigvee b\ c = (\lambda x : A.\ b) \curlyvee \bigvee x \bigvee A \bigvee B\ c = (\Pi x : A.\ B) \curlyvee \bigvee x \bigvee A \bigvee B\ c = (\mu x : A.\ B)$ [Lemma 1.15, part 2, and Definition 2.1].
> > > >
> > > > > 46 **Case** $c = X,$ for one of the ten equations, and for some objects for which the letters in $X$ stand. The steps are the same in all ten cases.
> > > > >
> > > > > > 47 **Some** objects for the letters in $X$ such that $c = X.$
> > > > > >
> > > > > > 48 $\bigvee m\ |c| = m + 1$ [by $\bigwedge$ elimination, from 26].
> > > > > >
> > > > > > > 49 **Some** $m$ such that $|c| = m + 1.$
> > > > > > >
> > > > > > > 50 $\bigvee k'\ k = (m + 1) + k'$ [Definition 1.10, then equality, from the choice in 49 and the supposition 44].
> > > > > > >
> > > > > > > > 51 **Some** $k'$ such that $k = (m + 1) + k'.$
> > > > > > > >
> > > > > > > > 52 $\bigvee l'\ l = (m + 1) + l'$ [Definition 1.10, then equality, from the choice in 49 and the supposition 44].
> > > > > > > >
> > > > > > > > > 53 **Some** $l'$ such that $l = (m + 1) + l'.$
> > > > > > > > >
> > > > > > > > > 54 $k = (m + k') + 1 \curlywedge l = (m + l') + 1$ [sums, from the choice in 51 and the choice in 53].
> > > > > > > > >
> > > > > > > > > 55 For each $F(Z, L)$ in $W,$ $\mathrm{Expr}(Z) \curlywedge |Z| < |c|$ [condition 2 of the lemma, then equality, from the choice in 47].
> > > > > > > > >
> > > > > > > > > 56 For each of these $Z,$ $|Z| + 1 \le |c|$ [Definition 1.10, from 55].
> > > > > > > > >
> > > > > > > > > 57 For each of these $Z,$ $|Z| + 1 \le n + 1 \curlywedge |Z| + 1 \le (m + k') + 1 \curlywedge |Z| + 1 \le (m + l') + 1$ [Lemma 1.3, part 2, then equality, from 54, 56 and the supposition 44].
> > > > > > > > >
> > > > > > > > > 58 For each of these $Z,$ $|Z| \le n \curlywedge |Z| \le m + k' \curlywedge |Z| \le m + l'$ [Lemma 1.3, part 3, from left to right, from 57].
> > > > > > > > >
> > > > > > > > > 59 For each of these $Z$ and $L,$ $G(m + k', Z, L) = G(m + l', Z, L)$ [by $\bigwedge$ elimination, with $Z,$ $m + k',$ $m + l'$ and $L$ for $c,$ $k,$ $l$ and $r,$ from the supposition 42, 55 and 58].
> > > > > > > > >
> > > > > > > > > 60 $G((m + k') + 1, c, r) = W_{m + k'} \curlywedge G((m + l') + 1, c, r) = W_{m + l'}$ [equality, from 18 and the choice in 47].
> > > > > > > > >
> > > > > > > > > 61 $W_{m + k'} = W_{m + l'}$ [equality, from 59].
> > > > > > > > >
> > > > > > > > > 62 $G(k, c, r) = G(l, c, r)$ [equality, from 54, 60 and 61].
> > > > > > > >
> > > > > > > > 63 $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination on 52, which ends 53. The letters in $X$ and the letters $m,$ $k'$ and $l'$ are not free in this statement].
> > > > > > >
> > > > > > > 64 $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination on 50, which ends 51. The letters in $X$ and the letters $m,$ $k'$ and $l'$ are not free in this statement].
> > > > > >
> > > > > > 65 $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination on 48, which ends 49. The letters in $X$ and the letters $m,$ $k'$ and $l'$ are not free in this statement].
> > > > >
> > > > > 66 $G(k, c, r) = G(l, c, r)$ [by $\bigvee$ elimination on the case 46, once for each letter in $X,$ which ends 47. The letters in $X$ and the letters $m,$ $k'$ and $l'$ are not free in this statement].
> > > >
> > > > 67 $G(k, c, r) = G(l, c, r)$ [by $\curlyvee$ elimination on 45, nine times, which ends 46 in all ten cases].
> > >
> > > 68 $|c| \le n + 1 \curlywedge |c| \le k \curlywedge |c| \le l \Rightarrow G(k, c, r) = G(l, c, r)$ [by $\Rightarrow$ introduction, which ends 44].
> >
> > 69 $Q(n + 1)$ [by $\bigwedge$ introduction, which ends 43].
>
> 70 $Q(n) \Rightarrow Q(n + 1)$ [by $\Rightarrow$ introduction, which ends 42].

71 $\bigwedge n\ (Q(n) \Rightarrow Q(n + 1))$ [by $\bigwedge$ introduction, which ends 41].

72 $\bigwedge n\ Q(n)$ [Induction on numbers (§1.1), from 39 and 71].

73 We show that each of the ten equations $F(X, r) = W$ is true.

> 74 **Any** objects of their kinds for the letters in $X$ and $r.$
>
> 75 $\bigvee m\ |X| = m + 1$ [by $\bigwedge$ elimination, from 26, with $X$ for $c.$ $X$ is an expression by Lemma 1.15, part 1, and Definition 2.1].
>
> > 76 **Some** $m$ such that $|X| = m + 1.$
> >
> > 77 $F(X, r) = G(m + 1, X, r)$ [definition of $F,$ then equality, from the choice in 76].
> >
> > 78 $F(X, r) = W_m$ [equality, from 18 and 77].
> >
> > 79 For each $F(Z, L)$ in $W,$ $\mathrm{Expr}(Z) \curlywedge |Z| < |X|$ [condition 2 of the lemma].
> >
> > 80 For each of these $Z,$ $|Z| + 1 \le m + 1$ [Definition 1.10, then equality, from the choice in 76 and 79].
> >
> > 81 For each of these $Z,$ $|Z| \le m$ [Lemma 1.3, part 3, from left to right, from 80].
> >
> > 82 For each of these $Z,$ $|Z| \le |Z|$ [Lemma 1.3, part 1, with $|Z|$ for $k$].
> >
> > 83 For each of these $Z$ and $L,$ $G(m, Z, L) = G(|Z|, Z, L)$ [by $\bigwedge$ elimination, from 72, with $|Z|,$ $Z,$ $m,$ $|Z|$ and $L$ for $n,$ $c,$ $k,$ $l$ and $r,$ from 79, 81 and 82].
> >
> > 84 For each of these $Z$ and $L,$ $G(m, Z, L) = F(Z, L)$ [definition of $F,$ then equality, from 83].
> >
> > 85 $F(X, r) = W$ [equality, from 78 and 84].
>
> 86 $F(X, r) = W$ [by $\bigvee$ elimination on 75, which ends 76. The letter $m$ is not free in this statement].

87 $F(X, r) = W,$ for all objects for which the letters in $X$ and $r$ can stand [by $\bigwedge$ introduction, which ends 74]. ∎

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

**Lemma 2.4 (the new variable does not occur in the string).**

1. *Every variable that occurs has a smaller number than the new one:* $\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t).$
2. *The new variable does not occur:* $\sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t),$ where $n$ is $\mathrm{new}(t).$

*Approach.* Induction on $t.$ The variable is the first symbol, or occurs in the rest. In both cases, the larger of
the two numbers in Definition 2.3 is large enough.

*Proof of part 1.* Let $k$ be any number. The proof is by Induction on lists, where $P(t)$ is:
$\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t).$

1 *Base.*

> 2 **Suppose** $\mathrm{Occurs}(\mathsf v_k, \varepsilon).$
>
> 3 $\sim\negthinspace \mathrm{Occurs}(\mathsf v_k, \varepsilon)$ [Lemma 1.13, part 1].
>
> 4 $\sharp$ [by $\Rightarrow$ elimination, from 3 and the supposition 2].
>
> 5 $k + 1 \le \mathrm{new}(\varepsilon)$ [by $\sharp$ elimination, from 4].

6 $P(\varepsilon)$ [by $\Rightarrow$ introduction, which ends 2].

7 *Step.*

> 8 **Any** symbol $p$ and any string of symbols $t.$
>
> > 9 **Suppose** $P(t)$ (the induction hypothesis).
> >
> > > 10 **Suppose** $\mathrm{Occurs}(\mathsf v_k, p\ t).$
> > >
> > > 11 $\mathrm{new}(p\ t) = \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Definition 2.3].
> > >
> > > 12 $p = \mathsf v_k \curlyvee \mathrm{Occurs}(\mathsf v_k, t)$ [Lemma 1.13, part 2, from left to right, from the supposition 10].
> > >
> > > > 13 **Case** $p = \mathsf v_k.$
> > > >
> > > > 14 $\mathrm{next}(p) = k + 1$ [Definition 2.3, then equality, from the case 13].
> > > >
> > > > 15 $\mathrm{next}(p) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.7].
> > > >
> > > > 16 $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 11, 14 and 15].
> > >
> > > > 17 **Case** $\mathrm{Occurs}(\mathsf v_k, t).$
> > > >
> > > > 18 $k + 1 \le \mathrm{new}(t)$ [by $\Rightarrow$ elimination, from the supposition 9 and the case 17].
> > > >
> > > > 19 $\mathrm{new}(t) \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.7].
> > > >
> > > > 20 $k + 1 \le \mathrm{max}(\mathrm{next}(p), \mathrm{new}(t))$ [Lemma 1.3, part 2, from 18 and 19].
> > > >
> > > > 21 $k + 1 \le \mathrm{new}(p\ t)$ [equality, from 11 and 20].
> > >
> > > 22 $k + 1 \le \mathrm{new}(p\ t)$ [by $\curlyvee$ elimination on 12, which ends 13 and 17].
> >
> > 23 $P(p\ t)$ [by $\Rightarrow$ introduction, which ends 10].
>
> 24 $P(t) \Rightarrow P(p\ t)$ [by $\Rightarrow$ introduction, which ends 9].

25 $\bigwedge p \bigwedge t\ (P(t) \Rightarrow P(p\ t))$ [by $\bigwedge$ introduction, which ends 8].

26 $\bigwedge t\ P(t)$ [Induction on lists (§1.1), from 6 and 25].

27 $\bigwedge k \bigwedge t\ (\mathrm{Occurs}(\mathsf v_k, t) \Rightarrow k + 1 \le \mathrm{new}(t))$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Approach.* If the new variable occurred in $t,$ then its number would be smaller than itself by part 1.

*Proof of part 2.* $n$ is $\mathrm{new}(t).$ So $\mathsf v_n$ is the new variable for $t.$ Let $t$ be any string of
symbols. Suppose that $\mathrm{Occurs}(\mathsf v_n, t).$

1 $n + 1 \le n$ [part 1, with $n$ for $k,$ from the supposition of the proof].

2 $n < n$ [Definition 1.10, from 1].

3 $\sim\negthinspace (n < n)$ [Lemma 1.3, part 7, with $n$ for $k$].

4 $\sharp$ [by $\Rightarrow$ elimination, from 3 and 2].

5 $\sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge t\ \sim\negthinspace \mathrm{Occurs}(\mathsf v_n, t)$ [by $\bigwedge$ introduction, which ends the scope of $t$]. ∎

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

**Lemma 2.5 (renaming gives an expression of the same length).**
$\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|,$ for expressions $b.$

*Approach.* Induction on expressions. For each form, Definition 2.5 gives the result of renaming, which has the same
form, and the lengths of the direct parts do not change by the induction hypothesis.

*Proof.* Let $y$ and $z$ be any variables. The proof is by induction on expressions, where $P(b)$ is:
$\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|.$

1 *Variables.*

> 2 **Any** variable $x.$
>
> 3 $x = y \curlyvee x \ne y$ [Lemma 1.4, part 1, and Lemma 1.6, part 5].
>
> > 4 **Case** $x = y.$
> >
> > 5 $x\langle z/y\rangle = z$ [Definition 2.5 and Lemma 1.4, part 2, from the case 4].
> >
> > 6 $\mathrm{Expr}(z)$ [Lemma 1.15, part 1, and Definition 2.1].
> >
> > 7 $|z| = 1 \curlywedge |x| = 1$ [Definition 1.14, twice].
> >
> > 8 $P(x)$ [equality, then $\curlywedge$ introduction, from 5, 6 and 7].
>
> > 9 **Case** $x \ne y.$
> >
> > 10 $x\langle z/y\rangle = x$ [Definition 2.5 and Lemma 1.4, part 3, from the case 9].
> >
> > 11 $\mathrm{Expr}(x)$ [Lemma 1.15, part 1, and Definition 2.1].
> >
> > 12 $P(x)$ [equality, then $\curlywedge$ introduction, from 10 and 11].
>
> 13 $P(x)$ [by $\curlyvee$ elimination on 3, which ends 4 and 9].

14 $\bigwedge x\ P(x)$ [by $\bigwedge$ introduction, which ends 2].

15 *Other single symbols.*

> 16 **Any** number $i$ and any $q$ of the symbols $\mathsf U_i,$ $\mathsf c_i,$ $\mathsf r_i$ and $\mathsf{end}.$
>
> 17 $q\langle z/y\rangle = q$ [Definition 2.5].
>
> 18 $\mathrm{Expr}(q)$ [Lemma 1.15, part 1, and Definition 2.1].
>
> 19 $P(q)$ [equality, then $\curlywedge$ introduction, from 17 and 18].

20 $\bigwedge i\ P(\mathsf U_i),$ $\bigwedge i\ P(\mathsf c_i),$ $\bigwedge i\ P(\mathsf r_i)$ and $P(\mathsf{end})$ [by $\bigwedge$ introduction, which ends 16].

21 *Applications.*

> 22 **Any** expressions $d$ and $e.$
>
> > 23 **Suppose** $P(d) \curlywedge P(e)$ (the induction hypothesis).
> >
> > 24 $(d\ e)\langle z/y\rangle = (d\langle z/y\rangle\ e\langle z/y\rangle)$ [Definition 2.5].
> >
> > 25 $\mathrm{Expr}((d\langle z/y\rangle\ e\langle z/y\rangle))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 23].
> >
> > 26 $|(d\langle z/y\rangle\ e\langle z/y\rangle)| = 1 + |d\langle z/y\rangle | + |e\langle z/y\rangle | + 1 \curlywedge |(d\ e)| = 1 + |d| + |e| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
> >
> > 27 $P((d\ e))$ [equality, then $\curlywedge$ introduction, from 24, 25, 26 and the supposition 23].
>
> 28 $P(d) \curlywedge P(e) \Rightarrow P((d\ e))$ [by $\Rightarrow$ introduction, which ends 23].

29 $\bigwedge d \bigwedge e\ (P(d) \curlywedge P(e) \Rightarrow P((d\ e)))$ [by $\bigwedge$ introduction, which ends 22].

30 *Abstractions.*

> 31 **Any** variable $x$ and any expressions $A$ and $d.$
>
> > 32 **Suppose** $P(A) \curlywedge P(d)$ (the induction hypothesis).
> >
> > 33 $|(\lambda x : A.\ d)| = 4 + |A| + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
> >
> > 34 $x = y \curlyvee x \ne y$ [Lemma 1.4, part 1, and Lemma 1.6, part 5].
> >
> > > 35 **Case** $x = y.$
> > >
> > > 36 $(\lambda x : A.\ d)\langle z/y\rangle = (\lambda x : A\langle z/y\rangle.\ d)$ [Definition 2.5 and Lemma 1.4, part 2, from the case 35].
> > >
> > > 37 $\mathrm{Expr}((\lambda x : A\langle z/y\rangle.\ d))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 32].
> > >
> > > 38 $|(\lambda x : A\langle z/y\rangle.\ d)| = 4 + |A\langle z/y\rangle | + 1 + |d| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
> > >
> > > 39 $P((\lambda x : A.\ d))$ [equality, then $\curlywedge$ introduction, from 33, 36, 37, 38 and the supposition 32].
> >
> > > 40 **Case** $x \ne y.$
> > >
> > > 41 $(\lambda x : A.\ d)\langle z/y\rangle = (\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)$ [Definition 2.5 and Lemma 1.4, part 3, from the case 40].
> > >
> > > 42 $\mathrm{Expr}((\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 32].
> > >
> > > 43 $|(\lambda x : A\langle z/y\rangle.\ d\langle z/y\rangle)| = 4 + |A\langle z/y\rangle | + 1 + |d\langle z/y\rangle | + 1$ [Lemma 1.9, part 3, and Definition 1.14].
> > >
> > > 44 $P((\lambda x : A.\ d))$ [equality, then $\curlywedge$ introduction, from 33, 41, 42, 43 and the supposition 32].
> >
> > 45 $P((\lambda x : A.\ d))$ [by $\curlyvee$ elimination on 34, which ends 35 and 40].
>
> 46 $P(A) \curlywedge P(d) \Rightarrow P((\lambda x : A.\ d))$ [by $\Rightarrow$ introduction, which ends 32].

47 $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\lambda x : A.\ d)))$ [by $\bigwedge$ introduction, which ends 31].

48 *Function types.* The steps are those for abstractions, with $\Pi$ for $\lambda.$ They end with:

49 $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\Pi x : A.\ d)))$ [the steps 31 to 47, with $\Pi$ for $\lambda$].

50 *Expressions with* $\mu.$ The steps are those for abstractions, with $\mu$ for $\lambda.$ They end with:

51 $\bigwedge x \bigwedge A \bigwedge d\ (P(A) \curlywedge P(d) \Rightarrow P((\mu x : A.\ d)))$ [the steps 31 to 47, with $\mu$ for $\lambda$].

52 *Bar forms.*

> 53 **Any** expressions $C$ and $B.$
>
> > 54 **Suppose** $P(C) \curlywedge P(B)$ (the induction hypothesis).
> >
> > 55 $(C \mid B)\langle z/y\rangle = (C\langle z/y\rangle \mid B\langle z/y\rangle)$ [Definition 2.5].
> >
> > 56 $\mathrm{Expr}((C\langle z/y\rangle \mid B\langle z/y\rangle))$ [Lemma 1.15, part 1, and Definition 2.1, from the supposition 54].
> >
> > 57 $|(C\langle z/y\rangle \mid B\langle z/y\rangle)| = 2 + |C\langle z/y\rangle | + |B\langle z/y\rangle | + 1 \curlywedge |(C \mid B)| = 2 + |C| + |B| + 1$ [Lemma 1.9, part 3, and Definition 1.14].
> >
> > 58 $P((C \mid B))$ [equality, then $\curlywedge$ introduction, from 55, 56, 57 and the supposition 54].
>
> 59 $P(C) \curlywedge P(B) \Rightarrow P((C \mid B))$ [by $\Rightarrow$ introduction, which ends 54].

60 $\bigwedge C \bigwedge B\ (P(C) \curlywedge P(B) \Rightarrow P((C \mid B)))$ [by $\bigwedge$ introduction, which ends 53].

61 $\bigwedge b\ P(b)$ [induction on expressions, from 14, 20, 29, 47, 49, 51 and 60].

62 $\bigwedge y \bigwedge z \bigwedge b\ P(b)$ [by $\bigwedge$ introduction, which ends the scope of $y$ and $z$]. ∎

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

**Lemma 2.6 (substitution gives an expression).** $\mathrm{Expr}(a[c/x]),$ for expressions $a$ and $c.$

*Approach.* Induction on a number that limits the length of $a.$ This is needed because in condition 3, substitution
is applied to $b\langle z/y\rangle,$ which is no direct part of $a,$ but is shorter than $a.$ The step considers every
form of $a$ and every condition of Definition 2.6.

*Proof.* $Q(n)$ is $\bigwedge a\ (|a| \le n \Rightarrow \mathrm{Expr}(a[c/x])).$ Let $x$ be any variable and $c$ any
expression. The proof is by Induction on $n$ for the property $Q(n).$

1 *Base.*

> 2 **Any** expression $a.$
>
> > 3 **Suppose** $|a| \le 0.$
> >
> > 4 $\bigvee p \bigvee s\ a = p\ s$ [Lemma 1.15, part 2, and Definition 2.1].
> >
> > > 5 **Some** $p$ and $s$ such that $a = p\ s.$
> > >
> > > 6 $|p\ s| = |s| + 1$ [Definition 1.14].
> > >
> > > 7 $|s| + 1 \le 0$ [equality, from the choice in 5, 6 and the supposition 3].
> > >
> > > 8 $|s| < 0$ [Definition 1.10, from 7].
> > >
> > > 9 $\sim\negthinspace (|s| < 0)$ [Lemma 1.3, part 7, with $|s|$ for $k$].
> > >
> > > 10 $\sharp$ [by $\Rightarrow$ elimination, from 9 and 8].
> > >
> > > 11 $\mathrm{Expr}(a[c/x])$ [by $\sharp$ elimination, from 10].
> >
> > 12 $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination on 4, twice, which ends 5. The letters $p$ and $s$ are not free in this statement].
>
> 13 $|a| \le 0 \Rightarrow \mathrm{Expr}(a[c/x])$ [by $\Rightarrow$ introduction, which ends 3].

14 $Q(0)$ [by $\bigwedge$ introduction, which ends 2].

15 *Step.*

> 16 **Any** number $n.$
>
> > 17 **Suppose** $Q(n)$ (the induction hypothesis).
> >
> > > 18 **Any** expression $a.$
> > >
> > > > 19 **Suppose** $|a| \le n + 1.$
> > > >
> > > > 20 We show that $\bigwedge e\ (|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x])).$
> > > >
> > > > > 21 **Any** expression $e.$
> > > > >
> > > > > > 22 **Suppose** $|e| < |a|.$
> > > > > >
> > > > > > 23 $|e| + 1 \le |a|$ [Definition 1.10, from the supposition 22].
> > > > > >
> > > > > > 24 $|e| + 1 \le n + 1$ [Lemma 1.3, part 2, from 23 and the supposition 19].
> > > > > >
> > > > > > 25 $|e| \le n$ [Lemma 1.3, part 3, from left to right, from 24].
> > > > > >
> > > > > > 26 $\mathrm{Expr}(e[c/x])$ [by $\bigwedge$ elimination, with $e$ for $a,$ from the supposition 17 and 25].
> > > > >
> > > > > 27 $|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x])$ [by $\Rightarrow$ introduction, which ends 22].
> > > >
> > > > 28 $\bigwedge e\ (|e| < |a| \Rightarrow \mathrm{Expr}(e[c/x]))$ [by $\bigwedge$ introduction, which ends 21].
> > > >
> > > > 29 $\mathrm{Free}(x, a) \curlyvee \sim\negthinspace \mathrm{Free}(x, a)$ [Lemma 1.4, part 1, because this is decidable (§2.6)].
> > > >
> > > > > 30 **Case** $\mathrm{Free}(x, a).$
> > > > >
> > > > > 31 $\bigvee y\ a = y \curlyvee \bigvee i\ a = \mathsf U_i \curlyvee \bigvee j\ a = \mathsf c_j \curlyvee \bigvee j\ a = \mathsf r_j \curlyvee a = \mathsf{end} \curlyvee \bigvee d \bigvee e\ a = (d\ e) \curlyvee \bigvee C \bigvee B\ a = (C \mid B) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\lambda y : A.\ b) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\Pi y : A.\ b) \curlyvee \bigvee y \bigvee A \bigvee b\ a = (\mu y : A.\ b)$ [Lemma 1.15, part 2, and Definition 2.1].
> > > > >
> > > > > > 32 **Case** $\bigvee y\ a = y.$
> > > > > >
> > > > > > > 33 **Some** $y$ such that $a = y.$
> > > > > > >
> > > > > > > 34 $y = x$ [Definition 2.4, from the case 30 and the choice in 33].
> > > > > > >
> > > > > > > 35 $a[c/x] = c$ [Definition 2.6, then equality, from 34, the case 30 and the choice in 33].
> > > > > > >
> > > > > > > 36 $\mathrm{Expr}(a[c/x])$ [equality, from 35 and the introduction of the letters].
> > > > > >
> > > > > > 37 $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination on the case 32, which ends 33. The letter $y$ is not free in this statement].
> > > > >
> > > > > > 38 **Case** $\bigvee i\ a = \mathsf U_i.$
> > > > > >
> > > > > > > 39 **Some** $i$ such that $a = \mathsf U_i.$
> > > > > > >
> > > > > > > 40 $\sim\negthinspace \mathrm{Free}(x, a)$ [Definition 2.4, then equality, from the choice in 39].
> > > > > > >
> > > > > > > 41 $\sharp$ [by $\Rightarrow$ elimination, from 40 and the case 30].
> > > > > > >
> > > > > > > 42 $\mathrm{Expr}(a[c/x])$ [by $\sharp$ elimination, from 41].
> > > > > >
> > > > > > 43 $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination on the case 38, which ends 39. The letter $i$ is not free in this statement].
> > > > >
> > > > > > 44 **Case** $\bigvee d \bigvee e\ a = (d\ e).$
> > > > > >
> > > > > > > 45 **Some** $d$ and $e$ such that $a = (d\ e).$
> > > > > > >
> > > > > > > 46 $|d| < |a| \curlywedge |e| < |a|$ [Lemma 1.9, part 3, Definition 1.14 and Definition 1.10, from the choice in 45].
> > > > > > >
> > > > > > > 47 $\mathrm{Expr}(d[c/x]) \curlywedge \mathrm{Expr}(e[c/x])$ [by $\bigwedge$ elimination, from 28, twice, and 46].
> > > > > > >
> > > > > > > 48 $a[c/x] = (d[c/x]\ e[c/x])$ [Definition 2.6, from the case 30 and the choice in 45].
> > > > > > >
> > > > > > > 49 $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1, then equality, from 47 and 48].
> > > > > >
> > > > > > 50 $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination on the case 44, twice, which ends 45. The letters $d$ and $e$ are not free in this statement].
> > > > >
> > > > > > 51 **Case** $\bigvee y \bigvee A \bigvee b\ a = (\lambda y : A.\ b).$
> > > > > >
> > > > > > > 52 **Some** $y,$ $A$ and $b$ such that $a = (\lambda y : A.\ b).$
> > > > > > >
> > > > > > > 53 $|A| < |a| \curlywedge |b| < |a|$ [Lemma 1.9, part 3, Definition 1.14 and Definition 1.10, from the choice in 52].
> > > > > > >
> > > > > > > 54 $\mathrm{Expr}(A[c/x]) \curlywedge \mathrm{Expr}(b[c/x])$ [by $\bigwedge$ elimination, from 28, twice, and 53].
> > > > > > >
> > > > > > > 55 $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b) \curlyvee \sim\negthinspace (y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b))$ [Lemma 1.4, part 1, because this is decidable (Definition 2.6)].
> > > > > > >
> > > > > > > > 56 **Case** $y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b).$
> > > > > > > >
> > > > > > > > 57 $a[c/x] = (\lambda y : A[c/x].\ b)$ [Definition 2.6 and Lemma 1.4, part 2, from the case 30, the choice in 52 and the case 56].
> > > > > > > >
> > > > > > > > 58 $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1, then equality, from 57, 54 and the choice in 52].
> > > > > > >
> > > > > > > > 59 **Case** $\sim\negthinspace (y = x \curlyvee \sim\negthinspace \mathrm{Free}(x, b)).$
> > > > > > > >
> > > > > > > > 60 $\sim\negthinspace \mathrm{Free}(y, c) \curlyvee \sim\sim\negthinspace \mathrm{Free}(y, c)$ [Lemma 1.4, part 1, because this is decidable (Definition 2.6)].
> > > > > > > >
> > > > > > > > > 61 **Case** $\sim\negthinspace \mathrm{Free}(y, c).$
> > > > > > > > >
> > > > > > > > > 62 $a[c/x] = (\lambda y : A[c/x].\ b[c/x])$ [Definition 2.6 and Lemma 1.4, from the case 30, the choice in 52, the case 59 and the case 61].
> > > > > > > > >
> > > > > > > > > 63 $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1, then equality, from 62 and 54].
> > > > > > > >
> > > > > > > > > 64 **Case** $\sim\sim\negthinspace \mathrm{Free}(y, c).$
> > > > > > > > >
> > > > > > > > > 65 $\bigvee z\ z = \mathsf v_{\mathrm{new}(b\ c)}$ [equality, then $\bigvee$ introduction, with $\mathsf v_n$ for $z,$ where $n$ is $\mathrm{new}(b\ c)$].
> > > > > > > > >
> > > > > > > > > > 66 **Some** $z$ such that $z = \mathsf v_{\mathrm{new}(b\ c)}.$
> > > > > > > > > >
> > > > > > > > > > 67 $a[c/x] = (\lambda z : A[c/x].\ b\langle z/y\rangle[c/x])$ [Definition 2.6 and Lemma 1.4, part 3, from the case 30, the choice in 52, the case 59, the case 64 and the choice in 66].
> > > > > > > > > >
> > > > > > > > > > 68 $\mathrm{Expr}(b\langle z/y\rangle) \curlywedge |b\langle z/y\rangle | = |b|$ [Lemma 2.5, from the choice in 52].
> > > > > > > > > >
> > > > > > > > > > 69 $|b\langle z/y\rangle | < |a|$ [equality, from 53 and 68].
> > > > > > > > > >
> > > > > > > > > > 70 $\mathrm{Expr}(b\langle z/y\rangle[c/x])$ [by $\bigwedge$ elimination, from 28, with $b\langle z/y\rangle$ for $e,$ from 68 and 69].
> > > > > > > > > >
> > > > > > > > > > 71 $\mathrm{Expr}(a[c/x])$ [Lemma 1.15, part 1, Definition 2.1, then equality, from 67, 54 and 70].
> > > > > > > > >
> > > > > > > > > 72 $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination on 65, which ends 66. The letter $z$ is not free in this statement].
> > > > > > > >
> > > > > > > > 73 $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 60, which ends 61 and 64].
> > > > > > >
> > > > > > > 74 $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 55, which ends 56 and 59].
> > > > > >
> > > > > > 75 $\mathrm{Expr}(a[c/x])$ [by $\bigvee$ elimination on the case 51, three times, which ends 52. The letters $y,$ $A$ and $b$ are not free in this statement].
> > > > >
> > > > > > 76 **Case** $\bigvee y \bigvee A \bigvee b\ a = (\Pi y : A.\ b).$
> > > > > >
> > > > > > 77 $\mathrm{Expr}(a[c/x])$ [the steps 52 to 75, with $\Pi$ for $\lambda$].
> > > > >
> > > > > > 78 **Case** $\bigvee j\ a = \mathsf c_j.$
> > > > > >
> > > > > > 79 $\mathrm{Expr}(a[c/x])$ [the steps 39 to 43, with $\mathsf c_j$ for $\mathsf U_i$].
> > > > >
> > > > > > 80 **Case** $\bigvee j\ a = \mathsf r_j.$
> > > > > >
> > > > > > 81 $\mathrm{Expr}(a[c/x])$ [the steps 39 to 43, with $\mathsf r_j$ for $\mathsf U_i$].
> > > > >
> > > > > > 82 **Case** $a = \mathsf{end}.$
> > > > > >
> > > > > > 83 $\mathrm{Expr}(a[c/x])$ [the steps 40 to 42, with $\mathsf{end}$ for $\mathsf U_i$].
> > > > >
> > > > > > 84 **Case** $\bigvee C \bigvee B\ a = (C \mid B).$
> > > > > >
> > > > > > 85 $\mathrm{Expr}(a[c/x])$ [the steps 45 to 50, with $C$ and $B$ for $d$ and $e,$ and $(C \mid B)$ for $(d\ e)$].
> > > > >
> > > > > > 86 **Case** $\bigvee y \bigvee A \bigvee b\ a = (\mu y : A.\ b).$
> > > > > >
> > > > > > 87 $\mathrm{Expr}(a[c/x])$ [the steps 52 to 75, with $\mu$ for $\lambda$].
> > > > >
> > > > > 88 $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 31, nine times, which ends 32, 38, 44, 51, 76, 78, 80, 82, 84 and 86].
> > > >
> > > > > 89 **Case** $\sim\negthinspace \mathrm{Free}(x, a).$
> > > > >
> > > > > 90 $a[c/x] = a$ [Definition 2.6, from the case 89].
> > > > >
> > > > > 91 $\mathrm{Expr}(a[c/x])$ [equality, from 90 and 18].
> > > >
> > > > 92 $\mathrm{Expr}(a[c/x])$ [by $\curlyvee$ elimination on 29, which ends 30 and 89].
> > >
> > > 93 $|a| \le n + 1 \Rightarrow \mathrm{Expr}(a[c/x])$ [by $\Rightarrow$ introduction, which ends 19].
> >
> > 94 $Q(n + 1)$ [by $\bigwedge$ introduction, which ends 18].
>
> 95 $Q(n) \Rightarrow Q(n + 1)$ [by $\Rightarrow$ introduction, which ends 17].

96 $\bigwedge n\ (Q(n) \Rightarrow Q(n + 1))$ [by $\bigwedge$ introduction, which ends 16].

97 $\bigwedge n\ Q(n)$ [Induction on numbers (§1.1), from 14 and 96].

> 98 **Any** expression $a.$
>
> 99 $|a| \le |a|$ [Lemma 1.3, part 1, with $|a|$ for $k$].
>
> 100 $\mathrm{Expr}(a[c/x])$ [by $\bigwedge$ elimination, from 97, with $|a|$ for $n,$ and from 98 and 99].

101 $\bigwedge a\ \mathrm{Expr}(a[c/x])$ [by $\bigwedge$ introduction, which ends 98].

102 $\bigwedge x \bigwedge c \bigwedge a\ \mathrm{Expr}(a[c/x])$ [by $\bigwedge$ introduction, which ends the scope of $x$ and $c$]. ∎
