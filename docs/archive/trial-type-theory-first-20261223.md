# Trial: a type theory built from signs

Written on 2026-12-23. This is part 1 of the trial that
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md), §9, describes:
chapters 1 to 3 of the proposed book in miniature. It can be compared with §0.1 to §0.3 of the
present chapter 0. It follows [style-rules-type-first.md](style-rules-type-first.md). It has not been
reviewed by an independent reader.

- *Chapter 1* is §0.1 of the present book, with few changes.
- *Chapters 2 and 3* are new.
- *Notes on the trial*, at the end, say what is left out, what was checked and how, and what the
  trial has shown. They do not belong to the proposed book.

# Chapter 1. Signs and lists

This chapter says everything that is taken as given: written signs, lists, *natural numbers* (§1.1),
and instructions that are carried out step by step. All later chapters are built from this. It has
three sections:

- *Lists, signs and numbers* (§1.1);
- *Recursion and induction* (§1.2);
- *The description* (§1.3), on how we speak about strings of signs in general.

## 1.1 Lists, signs and numbers

**Lists.** We can form lists of things that we already have, such as signs, strings of signs or
numbers. We can go through a list entry by entry, from the first one on. By adding an entry at the
end of a list, we get another list. Two lists are the same if they have the same entries in the same
order, with the same repetitions. The ***empty list*** has no entries. When we write a list out, we
separate its entries by commas. Strings of signs are the exception: their signs are written without
commas.

**Signs and strings of signs.** We can recognize written signs, and see whether the same sign is
written in two places. So we can also see whether two strings of signs are the same. The string of
signs that has no signs is called the ***empty string of signs***. The ***concatenation*** of two
strings of signs $s$ and $t$ consists of the signs of $s$ and then those of $t.$ We write $s\ t$ for
it. Three or more strings of signs are concatenated in the same way, one after the other. It does
not matter which two of them are put together first.

**Natural numbers.** We can count: the ***natural numbers*** $0, 1, 2, \dots$ are given, and each
number $k$ is followed by the next, $k + 1.$ We use the order and the sums of the numbers as they
are known from school, and also $k - j$ if $j$ is at most $k.$ We count the entries of a list from
1, so a list has a first entry, a second entry, and so on. The ***length*** of a list is the number
of its entries, where repetitions are counted. The empty list has length 0, and adding an entry to a
list of length $k$ gives a list of length $k + 1.$

**Signs with a number.** A sign can carry a number, as $\mathsf v_0,$ $\mathsf v_1$ and
$\mathsf v_2$ do. Each of them, with its number, is a single sign. There is one for every natural
number, and different numbers give different signs. So however many of them have been used, there is
always another one.

**Single signs.** We do not distinguish a sign from the string of signs that consists of this sign
alone. For other things, we do: a list whose single entry is a string of signs is not the same as
this string of signs.

## 1.2 Recursion and induction

This section has three parts: *The two methods* (§1.2.1), *Using all smaller cases* (§1.2.2), and
*Induction and recursion on the length* (§1.2.3).

### 1.2.1 The two methods

Counting reaches every number step by step, from $k$ to $k + 1.$ Two methods rest on this. Both
begin with a first case, such as 0 or 1, and concern the numbers from there on.

***Recursion*** defines a notation that depends on a number $k.$ The definition says two things:

- what the notation stands for in the first case;
- for every $k$ from the first case on, how we get what it stands for with $k + 1.$ For this, we may
  use $k$ and what the notation stands for with $k.$

So for any given number from the first case on, we find what the notation stands for by carrying out
finitely many steps.

**Example.** For a string of signs $s,$ we define $s^k,$ with 1 as the first case: $s^1$ stands for
$s,$ and $s^{k+1}$ stands for the concatenation of $s^k$ and $s.$ To find what $s^3$ stands for, we
get first $s,$ then $s\ s,$ and then $s\ s\ s.$

***Induction*** proves a statement about every number $k$ from the first case on. We prove two
things:

- the statement for the first case;
- for every $k$ from the first case on, the statement for $k + 1,$ where we may suppose that it is
  true for $k.$ What is supposed is called the ***induction hypothesis***.

So for any given number from the first case on, we get the statement by finitely many steps. For
example, if the first case is 1, we get it for 3 by getting it for 1, then for 2, and then for 3.

### 1.2.2 Using all smaller cases

**In an induction.** To prove a statement for $k + 1,$ we may suppose that it is true for every
number from the first case up to $k,$ and not only for $k.$ This is an induction as in §1.2.1 for
another statement, "it is true for all numbers from the first case up to $k$":

- For the first case, this other statement says the same as the given one.
- If it is true for $k,$ then we may suppose the given statement for every number up to $k,$ and so
  prove it for $k + 1.$ Hence the given statement is true for all numbers up to $k + 1.$

**In a recursion.** We may say how to get what a notation stands for with $k + 1$ from what it
stands for with all the numbers from the first case up to $k,$ and not only from what it stands for
with $k.$ Let the first case be 1. Such a definition is carried out in two steps:

1. By a recursion as in §1.2.1, we define a list $L_k$ for each $k.$ It has $k$ entries:
   - The single entry of $L_1$ is what the definition says for 1.
   - $L_{k+1}$ is $L_k$ with one more entry at the end. We get this entry by doing what the
     definition says for $k + 1.$ Where it uses what the notation stands for with a number $j$ up to
     $k,$ we take the $j$-th entry of $L_k.$
2. What the notation stands for with 1 is the single entry of $L_1,$ and what it stands for with $k + 1$ is the last entry of $L_{k+1}.$

If the first case is another number, the entries are numbered from there.

**Example.** Let $s$ and $t$ be strings of signs. We define a string of signs $s_k$ for each $k$
from 1 on. For 1, it is $s.$ For $k + 1,$ it is $t$ if $k$ is 1, and otherwise the concatenation of
$s_k$ and $s_{k-1}.$ The lists are:

| $k$ | How the last entry of $L_k$ is obtained | Entries of $L_k$ |
|---|---|---|
| 1 | from the definition for 1 | $s$ |
| 2 | from the definition for $k + 1,$ where $k$ is 1 | $s$ and $t$ |
| 3 | from the second and the first entry of $L_2$ | $s,$ $t$ and $t\ s$ |
| 4 | from the third and the second entry of $L_3$ | $s,$ $t,$ $t\ s$ and $t\ s\ t$ |

So $s_4$ is $t\ s\ t.$

### 1.2.3 Induction and recursion on the length

**Induction on the length** proves a statement about every string of signs. To prove it for a string
of signs $s,$ we may suppose it for all strings of signs that are shorter than $s.$ This is again
called the induction hypothesis. For the empty string of signs, it says nothing, because no string
of signs is shorter. This is an induction as in §1.2.2, with first case 0, for the statement "it
is true for all strings of signs of length $k$".

**Recursion on the length** defines a notation that depends on a string of signs $s.$ What it stands
for with $s$ may depend on what it stands for with shorter strings of signs. The definition must say
which ones are used, and there must be only finitely many of them. To find what the notation stands
for with a given $s,$ we use a recursion as in §1.2.2:

1. We make a list of all strings of signs that are needed. It begins with $s.$ We go through the list from the first entry on, and this includes the entries that are added on the way. For each entry, we add at the end the shorter strings of signs that the definition uses for it, unless they are in the list already. This comes to an end: finitely many entries are added for $s,$ finitely many for each of these, and so on. Each time, the added entries are shorter than the one for which they are added. So this can be repeated at most as many times as $s$ has signs.
2. We order the list by length, with the shortest strings of signs first. The order of those that have the same length does not matter. Let $t_1, \dots, t_l$ be the ordered list. Then $t_l$ is $s,$ because all other entries are shorter than $s.$
3. What the notation stands for with $t_k$ depends only on what it stands for with entries that come before $t_k,$ because the strings of signs that are used for $t_k$ are in the list, and shorter than $t_k.$ So a recursion on $k$ gives what the notation stands for with $t_1,$ then with $t_2,$ and so on up to $t_l.$

**Example.** We define the ***reverse*** of a string of signs. The empty string of signs is its own
reverse. If $s$ consists of a string of signs $t$ and one more sign at the end, then the reverse of
$s$ consists of this sign and then the reverse of $t.$ Let $s$ be $\circ\ \square\ \triangle.$ Step
1 gives the list with the entries $\circ\ \square\ \triangle,$ then $\circ\ \square,$ then $\circ,$
and then the empty string of signs. Step 2 puts them into the opposite order, and step 3 gives:

| $k$ | $t_k$ | Reverse of $t_k$ |
|---|---|---|
| 1 | the empty string of signs | the empty string of signs |
| 2 | $\circ$ | $\circ$ |
| 3 | $\circ\ \square$ | $\square\ \circ$ |
| 4 | $\circ\ \square\ \triangle$ | $\triangle\ \square\ \circ$ |

**Properties.** A property of strings of signs can also be defined by recursion on the length. The
definition then says whether $s$ has the property, and may use whether certain shorter strings of
signs have it. Several notations or properties can be defined together by one such recursion. The
definition of each of them for $s$ may then use all of them for shorter strings of signs.

## 1.3 The description

**Schematic letters.** To speak about signs, strings of signs or numbers in general, we use letters,
such as $s$ and $k$ above. They are called ***schematic letters***. They belong to this description,
and not to the strings of signs that it describes. In this chapter, $s$ and $t$ range over strings
of signs, and $j,$ $k$ and $l$ over natural numbers.

**Proofs.** The proofs in chapters 1 to 3 are about strings of signs. They use only what this
chapter takes as given. A proof begins with the label *Proof.* and ends with the sign ∎. It is
written as a list of numbered steps:

- Each step makes a claim, and gives the reason in brackets. The reason is a definition, a lemma,
  the number of an earlier step, or a fact that can be seen from the strings of signs themselves.
- "Suppose" and "Case" say what may be used in the steps that are indented below them.
- Two cases are distinguished only where we can find out which of them holds, for example whether
  two signs are the same. So if a supposition leads to two claims that contradict each other, it is
  false, and what remains is true.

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
- *Unique reading* (§2.4), on why each of them has only one form;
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

**Definition 2.1 (expression).** A string of signs is an ***expression*** if and only if it has one
of the five forms in the table. Here $x$ is any variable, $i$ any number, and $a,$ $b,$ $A$ and $B$
are expressions.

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
2.4). So a notation or a property can be defined by recursion on the length (§1.2.3), with one
clause for each form. The parentheses show where a direct part ends. To prove this, we compare the
numbers of opening and closing parentheses.

**Definition 2.2 (beginning).** A string of signs $r$ is a ***beginning*** of a string of signs $s$
if $s$ is $r\ t$ for some string of signs $t.$

**Example.** The beginnings of $\lambda\ \mathsf v_0\ :$ are the empty string of signs, $\lambda,$
$\lambda\ \mathsf v_0$ and $\lambda\ \mathsf v_0\ :$ itself.

**Lemma 2.1 (beginnings).**

1. If $r$ and $t$ are beginnings of $s,$ and $r$ is not longer than $t,$ then $r$ is a beginning of $t.$
2. If $r$ is a beginning of $t\ u,$ then $r$ is a beginning of $t,$ or $r$ is $t\ r'$ for some beginning $r'$ of $u.$

*Proof.*

1. Part 1. Suppose that $r$ and $t$ are beginnings of $s,$ and that $r$ is not longer than $t.$ Let $k$ be the length of $r.$
   1. $r$ consists of the first $k$ signs of $s$ [because $r$ is a beginning of $s$].
   2. The first $k$ signs of $t$ are the first $k$ signs of $s$ [because $t$ is a beginning of $s$ and has at least $k$ signs].
   3. $r$ is a beginning of $t$ [from 1.1 and 1.2].
2. Part 2. Suppose that $r$ is a beginning of $t\ u.$
   1. $t$ is a beginning of $t\ u$ [Definition 2.2].
   2. Case: $r$ is not longer than $t.$ Then $r$ is a beginning of $t$ [part 1, with $t\ u$ for $s,$ from 2.1].
   3. Case: $r$ is longer than $t.$
      1. $t$ is a beginning of $r$ [part 1, with $r$ and $t$ exchanged and $t\ u$ for $s,$ from 2.1].
      2. $r$ is $t\ r'$ for some $r'$ [Definition 2.2, from 2.3.1]. Take such an $r'.$
      3. $t\ u$ is $t\ r'\ t'$ for some $t'$ [Definition 2.2, from the supposition and 2.3.2]. Take such a $t'.$
      4. $u$ is $r'\ t'$ [we remove the signs of $t$ at the beginning of both sides of 2.3.3].
      5. $r'$ is a beginning of $u$ [Definition 2.2, from 2.3.4]. ∎

**Definition 2.3 (balanced).** A string of signs $t$ is ***balanced*** if it fulfills two
conditions:

- $t$ contains as many opening as closing parentheses;
- no beginning of $t$ contains more closing than opening parentheses.

**Example.** $(\ )\ (\ )$ is balanced. $)\ ($ is not balanced: it fulfills the first condition, but
its beginning $)$ contains more closing than opening parentheses.

**Lemma 2.2 (balanced strings of signs).**

1. A sign that is not a parenthesis is balanced.
2. If $t$ and $u$ are balanced, then $t\ u$ is balanced.
3. If $s$ is balanced, and $r$ is a beginning of $(\ s\ )$ that is neither empty nor $(\ s\ )$ itself, then $r$ contains more opening than closing parentheses.
4. If $s$ is balanced, then $(\ s\ )$ is balanced.

*Proof.*

1. Part 1. Let $t$ be a sign that is not a parenthesis.
   1. The only beginnings of $t$ are the empty string of signs and $t$ itself [because $t$ is a single sign].
   2. Neither of them contains a parenthesis [because $t$ is not one].
   3. $t$ is balanced [Definition 2.3, from 1.1 and 1.2].
2. Part 2. Suppose that $t$ and $u$ are balanced.
   1. $t\ u$ contains as many opening as closing parentheses [both $t$ and $u$ do].
   2. Let $r$ be a beginning of $t\ u.$ We show that $r$ does not contain more closing than opening parentheses. By Lemma 2.1, part 2, there are two cases:
      1. Case: $r$ is a beginning of $t.$ Then the claim is true [because $t$ is balanced].
      2. Case: $r$ is $t\ r',$ and $r'$ is a beginning of $u.$ Then $t$ contains as many opening as closing parentheses [because $t$ is balanced], and $r'$ does not contain more closing than opening ones [because $u$ is balanced]. So the claim is true for $t\ r'.$
   3. $t\ u$ is balanced [Definition 2.3, from 2.1 and 2.2].
3. Part 3. Suppose that $s$ is balanced, and that $r$ is a beginning of $(\ s\ )$ that is neither empty nor $(\ s\ )$ itself.
   1. $r$ is $(\ r'$ for some beginning $r'$ of $s\ )$ [because $r$ is not empty, so its first sign is that of $(\ s\ )$].
   2. $r'$ is a beginning of $s,$ or $r'$ is $s\ s'$ for some beginning $s'$ of $)$ [Lemma 2.1, part 2, with $r',$ $s$ and $)$ for $r,$ $t$ and $u,$ from 3.1].
   3. In the second case of 3.2, $s'$ is empty [otherwise, $s'$ is $),$ and $r$ is $(\ s\ )$ itself]. So $r'$ is $s.$
   4. In both cases of 3.2, $r'$ is a beginning of $s$ [from 3.3].
   5. $r'$ does not contain more closing than opening parentheses [because $s$ is balanced, from 3.4].
   6. $r$ contains more opening than closing parentheses [from 3.1 and 3.5, because $r$ has one more opening parenthesis than $r',$ and as many closing ones].
4. Part 4. Suppose that $s$ is balanced.
   1. $(\ s\ )$ contains as many opening as closing parentheses [because $s$ does, and one of each is added].
   2. Let $r$ be a beginning of $(\ s\ ).$ We show that $r$ does not contain more closing than opening parentheses. There are three cases:
      1. Case: $r$ is empty. Then it contains no parentheses.
      2. Case: $r$ is $(\ s\ )$ itself. Then the claim is true [from 4.1].
      3. Case: $r$ is neither empty nor $(\ s\ )$ itself. Then the claim is true [part 3].
   3. $(\ s\ )$ is balanced [Definition 2.3, from 4.1 and 4.2]. ∎

**Lemma 2.3 (expressions and parentheses).**

1. Every expression is a variable, a universe sign, or $(\ s\ )$ for some balanced $s.$
2. Every expression is balanced.
3. If an expression $a$ is a beginning of an expression $b,$ then $a$ is $b.$

*Proof.*

1. Parts 1 and 2. We prove them together, by induction on the length (§1.2.3). Let $c$ be an expression. The induction hypothesis is that all expressions that are shorter than $c$ are balanced. There is one case for each form in Definition 2.1:
   1. Case: $c$ is a variable or a universe sign. Then part 1 is true for $c,$ and $c$ is balanced [Lemma 2.2, part 1].
   2. Case: $c$ is $(a\ b).$
      1. $a$ and $b$ are balanced [induction hypothesis].
      2. $a\ b$ is balanced [Lemma 2.2, part 2, from 1.2.1]. So part 1 is true for $c,$ with $a\ b$ for $s.$
      3. $c$ is balanced [Lemma 2.2, part 4, from 1.2.2].
   3. Case: $c$ is $(\lambda x : A.\ b).$
      1. $\lambda,$ $x,$ the colon and the dot are balanced [Lemma 2.2, part 1].
      2. $A$ and $b$ are balanced [induction hypothesis].
      3. $\lambda x$ is balanced, so $\lambda x :$ is, so $\lambda x : A$ is, so $\lambda x : A\ .$ is, so $\lambda x : A.\ b$ is [each time by Lemma 2.2, part 2, from 1.3.1 and 1.3.2]. So part 1 is true for $c,$ with $\lambda x : A.\ b$ for $s.$
      4. $c$ is balanced [Lemma 2.2, part 4, from 1.3.3].
   4. Case: $c$ is $(\Pi x : A.\ B).$ The steps are those of case 1.3, with $\Pi$ for $\lambda$ and $B$ for $b.$
2. Part 3. Suppose that $a$ is a beginning of $b,$ but not $b$ itself.
   1. $a$ is not empty [every form in Definition 2.1 has at least one sign].
   2. $b$ has at least two signs [from 2.1, because $b$ has more signs than $a$].
   3. $b$ is $(\ s\ )$ for some balanced $s$ [part 1, from 2.2, because a variable and a universe sign are single signs].
   4. $a$ contains more opening than closing parentheses [Lemma 2.2, part 3, from 2.1, 2.3 and the supposition].
   5. $a$ contains as many opening as closing parentheses [part 2 and Definition 2.3].
   6. Steps 2.4 and 2.5 contradict each other. So if $a$ is a beginning of $b,$ then $a$ is $b.$ ∎

**Lemma 2.4 (unique reading).** Every expression has only one of the five forms in Definition 2.1.
And there is only one choice of the variable $x,$ of the number $i$ and of the direct parts.

*Proof.* Let $c$ be an expression.

1. The first two signs of $c$ show its form:
   1. The first sign of an expression is a variable, a universe sign or an opening parenthesis [Definition 2.1].
   2. If the first sign of $c$ is a variable, then $c$ is a variable. If it is a universe sign, then $c$ is a universe sign [the other three forms begin with a parenthesis].
   3. If the first sign of $c$ is a parenthesis, then $c$ has one of the last three forms. The second sign is $\lambda$ for an abstraction, and $\Pi$ for a function type. For an application, it is neither of them [it is the first sign of an expression, so this follows from 1.1].
2. Case: $c$ is a variable or a universe sign. Then there is only one choice of $x$ or $i$ [because $c$ is a single sign, and different numbers give different signs (§1.1)].
3. Case: $c$ is an application. Suppose that $c$ is $(a\ b)$ and also $(a'\ b').$
   1. $a$ and $a'$ are both beginnings of what follows the first sign of $c$ [Definition 2.2].
   2. $a$ is a beginning of $a',$ or $a'$ is a beginning of $a$ [Lemma 2.1, part 1, from 3.1].
   3. $a$ is $a'$ [Lemma 2.3, part 3, from 3.2].
   4. $b$ is $b'$ [from 3.3: both are what stands between $a$ and the last sign of $c$].
4. Case: $c$ is an abstraction. Suppose that $c$ is $(\lambda x : A.\ b)$ and also $(\lambda x' : A'.\ b').$
   1. $x$ is $x'$ [both are the third sign of $c$].
   2. $A$ and $A'$ are both beginnings of what follows the first four signs of $c$ [Definition 2.2].
   3. $A$ is $A'$ [as in 3.2 and 3.3, from 4.2].
   4. $b$ is $b'$ [from 4.3: both are what stands between the dot after $A$ and the last sign of $c$].
5. Case: $c$ is a function type. The steps are those of case 4, with $\Pi$ for $\lambda,$ $B$ for $b$ and $B'$ for $b'.$ ∎

## 2.5 Abbreviations

To make expressions easier to read, we allow four abbreviations. They belong to the description.
When we speak of an abbreviated expression, we mean the expression that it stands for.

1. *Outer parentheses.* The parentheses around a whole expression are omitted if it stands alone. They are also omitted around a direct part that stands between a colon and a dot, or after a dot.
2. *Several arguments.* $a\ b\ c$ stands for $((a\ b)\ c).$
3. *Arrows.* $(A \to B)$ stands for $(\Pi x : A.\ B),$ where $x$ is the first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that is not one of the signs of $B.$ In $A \to B,$ the parentheses of applications are omitted, and $A \to B \to C$ stands for $(A \to (B \to C)).$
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

A sign can stand at several places in an expression, called its ***occurrences***. Each occurrence
of a variable in an expression is either ***free*** or ***bound***. This is defined by recursion on
the length of the expression:

- In the expression $x,$ the only occurrence of $x$ is free.
- In $(a\ b),$ an occurrence in $a$ or $b$ is free or bound as it is in $a$ or $b$ alone.
- In $(\lambda x : A.\ b)$ and $(\Pi x : A.\ b)$:
  - the occurrence of $x$ directly after $\lambda$ or $\Pi$ is bound;
  - an occurrence in $A$ is free or bound as it is in $A$ alone;
  - every occurrence of $x$ in $b$ is bound. An occurrence of another variable in $b$ is free or
    bound as it is in $b$ alone.

A variable is ***free in*** an expression if it has a free occurrence there.

**What this means.** A free variable stands for an element that is given from elsewhere. A bound
variable only shows where the argument of a function is used. So
$\lambda \mathsf v_0 : \mathsf U_0.\ \mathsf v_0$ and
$\lambda \mathsf v_1 : \mathsf U_0.\ \mathsf v_1$ stand for the same function.

**Example.** In $\lambda \mathsf v_0 : \mathsf v_0.\ \mathsf v_0,$ the variable $\mathsf v_0$ occurs
three times. The first and the last occurrence are bound, and the second is free, because it is in
$A.$

## 2.7 Substitution

**Definition 2.4 (renaming).** Let $z$ be a variable that is not one of the signs of $b.$ Then
$b\langle z/y \rangle$ is $b$ with $z$ in place of every free occurrence of $y.$ This is called
***renaming*** $y$ to $z$ in $b.$

**Lemma 2.5 (renaming).** $b\langle z/y \rangle$ is an expression, and has the same length as $b.$

*Proof.* We use induction on the length of $b.$ The induction hypothesis is that the lemma is true
for all expressions that are shorter than $b$ and do not contain $z.$ The direct parts of $b$ are
such expressions.

1. $b\langle z/y \rangle$ has the same length as $b$ [each sign that is replaced is replaced by one sign].
2. $b\langle z/y \rangle$ is an expression. There is one case for each form in Definition 2.1:
   1. Case: $b$ is a variable. Then $b\langle z/y \rangle$ is $z$ or $b$ [Definition 2.4]. Both are variables.
   2. Case: $b$ is a universe sign. Then $b\langle z/y \rangle$ is $b$ [Definition 2.4].
   3. Case: $b$ is $(d\ f).$ Then $b\langle z/y \rangle$ is $(d\langle z/y \rangle\ f\langle z/y \rangle)$ [§2.6]. This is an application [induction hypothesis for $d$ and $f$].
   4. Case: $b$ is $(\lambda x : A.\ d),$ and $x$ is $y.$ Then $b\langle z/y \rangle$ is $(\lambda x : A\langle z/y \rangle.\ d)$ [every occurrence of $y$ in $d$ is bound (§2.6)]. This is an abstraction [induction hypothesis for $A$].
   5. Case: $b$ is $(\lambda x : A.\ d),$ and $x$ is not $y.$ Then $b\langle z/y \rangle$ is $(\lambda x : A\langle z/y \rangle.\ d\langle z/y \rangle)$ [§2.6]. This is an abstraction [induction hypothesis for $A$ and $d$].
   6. Case: $b$ is a function type. The steps are those of cases 2.4 and 2.5, with $\Pi$ for $\lambda.$ ∎

**Definition 2.5 (substitution).** ***Substitution*** replaces the free occurrences of a variable
$x$ in an expression $a$ by an expression $c.$ The result is written $a[c/x].$ In what follows,
$[c/x]$ applies only to the expression directly before it.

1. If $x$ is not free in $a,$ then $a[c/x]$ is $a.$
2. $x[c/x]$ is $c.$
3. If $x$ is free in $(a\ b),$ then $(a\ b)[c/x]$ is $(a[c/x]\ b[c/x]).$
4. If $x$ is free in $(\lambda y : A.\ b),$ there are three cases:
   - If $y$ is $x,$ or $x$ is not free in $b,$ then only $A$ is changed: the result is
     $(\lambda y : A[c/x].\ b).$
   - Otherwise, if $y$ is not free in $c,$ the result is $(\lambda y : A[c/x].\ b[c/x]).$
   - Otherwise, $y$ is free in $c,$ and this occurrence in $c$ must not become bound. So the bound
     variable is renamed first: the result is $(\lambda z : A[c/x].\ b'[c/x]).$ Here $z$ is the
     first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that is neither a sign of $b$ nor a
     sign of $c,$ and $b'$ is $b\langle z/y \rangle.$
5. For $(\Pi y : A.\ b),$ the same holds with $\Pi$ in place of $\lambda.$

This is a recursion on the length of $a$ (§1.2.3). It uses $A,$ $b$ and $b'.$ $A$ and $b$ are
shorter than $a,$ and $b'$ is an expression of the same length as $b$ (Lemma 2.5). There is always a
variable $z$ as required, because $b$ and $c$ contain only finitely many variables.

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

**Lemma 2.6 (substitution).** $a[c/x]$ is an expression.

*Proof.* We use induction on the length of $a.$ The induction hypothesis is that $d[c/x]$ is an
expression if $d$ is an expression that is shorter than $a.$ There is one case for each clause of
Definition 2.5:

1. Case: $x$ is not free in $a.$ Then $a[c/x]$ is $a$ [Definition 2.5].
2. Case: $a$ is $x.$ Then $a[c/x]$ is $c$ [Definition 2.5].
3. Case: $a$ is an application, and $x$ is free in $a.$ Then $a[c/x]$ is an application [induction hypothesis for its direct parts].
4. Case: $a$ is $(\lambda y : A.\ b),$ and $x$ is free in $a.$ Then $a[c/x]$ is an abstraction [in each of the three cases of this clause, by the induction hypothesis for the expressions to which $[c/x]$ is applied there. One of them can be $b',$ which is an expression and shorter than $a$ by Lemma 2.5].
5. Case: $a$ is a function type, and $x$ is free in $a.$ The step is that of case 4, with $\Pi$ for $\lambda.$ ∎

# Chapter 3. Judgments and derivations

This chapter gives the rules of $\mathbf T.$ What they allow us to conclude is
written as *judgments* (Definition 3.2), for example that a certain expression is an element of a
certain type. It has four sections:

- *Contexts and judgments* (§3.1);
- *Derivations and rules* (§3.2), where a *derivation* is defined (Definition 3.3);
- *Example: the identity function* (§3.3);
- *Checking a derivation* (§3.4).

## 3.1 Contexts and judgments

**Definition 3.1 (context).** A ***declaration*** $x : A$ consists of a variable $x$ and an
expression $A.$ A ***context*** is a list of declarations with different variables. We say that
these variables are ***declared*** in the context.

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

So a judgment consists of a context and up to three expressions. The signs $\mathsf{ctx},$ $\vdash$
and $\equiv$ are used only to write judgments. The comma is used only to separate the declarations
of a context, as in any list (§1.1). None of these four signs occurs in an expression.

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

**Definition 3.3 (derivation).** A ***derivation*** is a list of judgments, in which each judgment
follows by one of the rules below from judgments that come before it. A judgment is ***derivable***
if it is the last one of a derivation.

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
2. We find what each letter of the rule stands for. For this, we compare the premises and the conclusion of the rule with the earlier steps that are named and with the step itself. By Lemma 2.4, there is only one way to split an expression into its direct parts.
3. We carry out the substitutions and renamings that the rule contains. We see whether the results are the same strings of signs as those in the step.
4. We check the other conditions of the rule, for example that a variable is not declared in $\Gamma.$

All of this is done by going through strings of signs and comparing them. It uses the definitions of
chapters 2 and 3, and nothing is taken as given for it except what chapter 1 describes. What the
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

**Remark.** Checking a derivation is not the same as finding one. This chapter does not say how to
find out whether a judgment is derivable.

# Notes on the trial

**What is left out.** The trial has only universes and function types. Data types, equality as a
type and propositions as types would follow in chapters 4 to 6 of the proposed book. Also left out
are statements about all derivations, for example that $A$ stands for a type whenever
$\Gamma \vdash a : A$ is derivable. They would need proofs by induction on derivations.

**What was checked.** These checks were made by a program written for this trial, which is not part
of the repository. It reads the steps and tables from this text.

- All 26 steps of §3.3 follow by the rules that they name, from the steps that they name.
- The tables in §2.5, §2.7 and §3.4 are correct.
- Lemmas 2.1 and 2.2 hold for all strings of up to eight of the signs $\lambda,$ $($ and $).$
- Lemmas 2.3 and 2.4 hold for 11523 small expressions.
- Substitution as in Definition 2.5 lets no free variable become bound. This was tested in 46272
  cases.
- Lean accepts the identity function with the type of step 8, and this type as an element of
  $\mathsf U_1.$ It also accepts the equation of step 26. Lean writes `Type` for $\mathsf U_0$ and
  `Type 1` for $\mathsf U_1.$

Tests on small cases do not replace the proofs.

**What the trial shows.**

- *The base is the same.* Chapter 1 needed only small changes to §0.1 of the present book. Chapters
  2 and 3 use nothing else.
- *The size is moderate.* Chapters 2 and 3 have 636 lines. §0.2 and §0.3, which do the same for
  $\mathbf M,$ have 662. The comparison is rough: §0.2 and §0.3 explain more, and they contain
  derived rules, which are missing here.
- *The rules are heavier.* There are 22 rules, and 10 of them are about equality alone. In
  $\mathbf M,$ there are 17 rules, and two are about equality. But $\mathbf M$ also needs axioms and
  defining stipulations, which this trial does not have.
- *Written derivations are long.* It takes 26 steps to define the identity function and to compute
  one value. After chapter 3, the book would need a shorter way of writing them, or Lean.
- *The hardest place is substitution* (§2.7), because of the renaming. The present chapter 0 has the
  same difficulty with its quantifiers.
