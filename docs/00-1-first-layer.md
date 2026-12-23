# Part I. The first layer: signs and strings of signs

## 0.1 What the first layer contains

This section has three parts: *Lists, signs and numbers* (§0.1.1), *Recursion and induction*
(§0.1.2), and *The description* (§0.1.3). It says everything that Part I takes as given.

### 0.1.1 Lists, signs and numbers

**Lists.** We can form lists of things that we already have, such as signs, strings of signs or
numbers. We can go through a list entry by entry, from the first one on. By adding an entry at the
end of a list, we get another list. Two lists are the same if they have the same entries in the same
order, with the same repetitions. The ***empty list*** has no entries. When we write a list out, we
separate its entries by commas. Strings of signs are the exception: their signs are written without
commas.

**Signs and strings of signs.** We can recognize written signs, and see whether the same sign is
written in two places. So we can also see whether two strings of signs are the same. The string of
signs that has no signs is called the ***empty string of signs***. The ***concatenation*** of two
strings of signs $a$ and $b$ consists of the signs of $a$ and then those of $b.$ We write $a\ b$ for
it. Three or more strings of signs are concatenated in the same way, one after the other. It does
not matter which two of them are put together first.

**Natural numbers.** We can count: the ***natural numbers*** $0, 1, 2, \dots$ are given, and each
number $k$ is followed by the next, $k + 1.$ We use the order and the sums of the numbers as they
are known from school, and also $k - j$ if $j$ is at most $k.$ We count the entries of a list from
1, so a list has a first entry, a second entry, and so on. The ***length*** of a list is the number
of its entries, where repetitions are counted. The empty list has length 0, and adding an entry to a
list of length $k$ gives a list of length $k + 1.$

**New signs.** However many signs have been used, there is always another one. This is needed
because each definition introduces new marks (§0.5), and some of these marks denote symbols that
have not been used before.

**Single signs.** We do not distinguish a sign from the string of signs that consists of this sign
alone. For other things, we do: a list whose single entry is a string of signs is not the same as
this string of signs.

### 0.1.2 Recursion and induction

This subsection has three parts: *The two methods* (§0.1.2.1), *Using all smaller cases* (§0.1.2.2),
and *Induction and recursion on the length* (§0.1.2.3).

#### 0.1.2.1 The two methods

Counting reaches every number step by step, from $k$ to $k + 1.$ Two methods rest on this. Both
begin with a first case, such as 0 or 1, and concern the numbers from there on.

***Recursion*** defines a notation that depends on a number $k.$ The definition says two things:

- what the notation stands for in the first case;
- for every $k$ from the first case on, how we get what it stands for with $k + 1.$ For this, we may
  use $k$ and what the notation stands for with $k.$

So for any given number from the first case on, we find what the notation stands for by carrying out
finitely many steps.

**Example.** For a string of signs $a,$ we define $a^k,$ with 1 as the first case: $a^1$ stands for
$a,$ and $a^{k+1}$ stands for the concatenation of $a^k$ and $a.$ To find what $a^3$ stands for, we
get first $a,$ then $a\ a,$ and then $a\ a\ a.$

***Induction*** proves a statement about every number $k$ from the first case on. We prove two
things:

- the statement for the first case;
- for every $k$ from the first case on, the statement for $k + 1,$ where we may suppose that it is
  true for $k.$ What is supposed is called the ***induction hypothesis***.

So for any given number from the first case on, we get the statement by finitely many steps. For
example, if the first case is 1, we get it for 3 by getting it for 1, then for 2, and then for 3.

#### 0.1.2.2 Using all smaller cases

**In an induction.** To prove a statement for $k + 1,$ we may suppose that it is true for every
number from the first case up to $k,$ and not only for $k.$ This is an induction as in §0.1.2.1 for
another statement, "it is true for all numbers from the first case up to $k$":

- For the first case, this other statement says the same as the given one.
- If it is true for $k,$ then we may suppose the given statement for every number up to $k,$ and so
  prove it for $k + 1.$ Hence the given statement is true for all numbers up to $k + 1.$

**In a recursion.** We may say how to get what a notation stands for with $k + 1$ from what it
stands for with all the numbers from the first case up to $k,$ and not only from what it stands for
with $k.$ Let the first case be 1. Such a definition is carried out in two steps:

1. By a recursion as in §0.1.2.1, we define a list $L_k$ for each $k.$ It has $k$ entries:
   - The single entry of $L_1$ is what the definition says for 1.
   - $L_{k+1}$ is $L_k$ with one more entry at the end. We get this entry by doing what the
     definition says for $k + 1.$ Where it uses what the notation stands for with a number $j$ up to
     $k,$ we take the $j$-th entry of $L_k.$
2. What the notation stands for with 1 is the single entry of $L_1,$ and what it stands for with $k + 1$ is the last entry of $L_{k+1}.$

If the first case is another number, the entries are numbered from there.

**Example.** Let $a$ and $b$ be strings of signs. We define a string of signs $a_k$ for each $k$
from 1 on. For 1, it is $a.$ For $k + 1,$ it is $b$ if $k$ is 1, and otherwise the concatenation of
$a_k$ and $a_{k-1}.$ The lists are:

| $k$ | How the last entry of $L_k$ is obtained | Entries of $L_k$ |
|---|---|---|
| 1 | from the definition for 1 | $a$ |
| 2 | from the definition for $k + 1,$ where $k$ is 1 | $a$ and $b$ |
| 3 | from the second and the first entry of $L_2$ | $a,$ $b$ and $b\ a$ |
| 4 | from the third and the second entry of $L_3$ | $a,$ $b,$ $b\ a$ and $b\ a\ b$ |

So $a_4$ is $b\ a\ b.$

#### 0.1.2.3 Induction and recursion on the length

**Induction on the length** proves a statement about every string of signs. To prove it for a string
of signs $a,$ we may suppose it for all strings of signs that are shorter than $a.$ This is again
called the induction hypothesis. For the empty string of signs, it says nothing, because no string
of signs is shorter. This is an induction as in §0.1.2.2, with first case 0, for the statement "it
is true for all strings of signs of length $k$".

**Recursion on the length** defines a notation that depends on a string of signs $a.$ What it stands
for with $a$ may depend on what it stands for with shorter strings of signs. The definition must say
which ones are used, and there must be only finitely many of them. To find what the notation stands
for with a given $a,$ we use a recursion as in §0.1.2.2:

1. We make a list of all strings of signs that are needed. It begins with $a.$ We go through the list from the first entry on, and this includes the entries that are added on the way. For each entry, we add at the end the shorter strings of signs that the definition uses for it, unless they are in the list already. This comes to an end: finitely many entries are added for $a,$ finitely many for each of these, and so on. Each time, the added entries are shorter than the one for which they are added. So this can be repeated at most as many times as $a$ has signs.
2. We order the list by length, with the shortest strings of signs first. The order of those that have the same length does not matter. Let $b_1, \dots, b_l$ be the ordered list. Then $b_l$ is $a,$ because all other entries are shorter than $a.$
3. What the notation stands for with $b_k$ depends only on what it stands for with entries that come before $b_k,$ because the strings of signs that are used for $b_k$ are in the list, and shorter than $b_k.$ So a recursion on $k$ gives what the notation stands for with $b_1,$ then with $b_2,$ and so on up to $b_l.$

**Example.** We define the ***reverse*** of a string of signs. The empty string of signs is its own
reverse. If $a$ consists of a string of signs $b$ and one more sign at the end, then the reverse of
$a$ consists of this sign and then the reverse of $b.$ Let $a$ be $\circ\ \square\ \triangle.$ Step
1 gives the list with the entries $\circ\ \square\ \triangle,$ then $\circ\ \square,$ then $\circ,$
and then the empty string of signs. Step 2 puts them into the opposite order, and step 3 gives:

| $k$ | $b_k$ | Reverse of $b_k$ |
|---|---|---|
| 1 | the empty string of signs | the empty string of signs |
| 2 | $\circ$ | $\circ$ |
| 3 | $\circ\ \square$ | $\square\ \circ$ |
| 4 | $\circ\ \square\ \triangle$ | $\triangle\ \square\ \circ$ |

**Properties.** A property of strings of signs, such as that of being a formula, can also be defined
by recursion on the length. The definition then says whether $a$ has the property, and may use
whether certain shorter strings of signs have it. Several notations or properties can be defined
together by one such recursion. The definition of each of them for $a$ may then use all of them for
shorter strings of signs.

### 0.1.3 The description

**Schematic letters.** To speak about signs, strings of signs or numbers in general, we use letters,
such as $a$ and $k$ above. They are called ***schematic letters***. They belong to this description,
and do not occur in the formulas of the meta-level theories. Unless a passage says otherwise, each
letter ranges over the things that the table in §0.2.2 gives for it.

**Outside and inside.** Two kinds of proofs must be kept apart:

- *Inside*: proofs in a meta-level theory. They use only the axioms, the defining stipulations and
  the rules of logic of that theory.
- *Outside*: proofs of this description, about the meta-level theories. For example, we prove that
  every formula can be read in only one way (Lemma 0.1). In Part I, these proofs use only what this
  section takes as given, including recursion and induction. In Part II, they also use the second
  layer.

In Part I, a proof from the outside distinguishes two cases only where we can find out which of them
holds, for example whether two signs are the same. So these proofs do not use the principle that
every statement is true or not true, just as proofs inside do not. Part II uses this principle
(§0.9.2).

## 0.2 Language

This section has six parts: *Marks* (§0.2.1), *Schematic letters* (§0.2.2), *Terms and formulas*
(§0.2.3), *Abbreviations* (§0.2.4), *Notations with dots* (§0.2.5), and *Free variables and
substitution* (§0.2.6).

This section describes the languages of $\mathbf M$ and its extensions, and §0.3 their rules of
logic. Except where one of these theories is named, both sections apply to all of them. This is
possible because an extension (§0.5) can only add marks of three of the kinds described in §0.2.1.1.
The rules by which marks form terms and formulas are the same for all these theories, and so are the
rules of logic.

### 0.2.1 Marks

This subsection has two parts: *The kinds of marks* (§0.2.1.1) and *What the marks mean* (§0.2.1.2).

#### 0.2.1.1 The kinds of marks

There are seven kinds of marks, and each mark is of one kind. §0.2.3 gives the exact rules by which
they form terms and formulas. The table shows the marks of $\mathbf M,$ which are also marks of
every extension:

| Kind | Used to | Marks |
|---|---|---|
| ***Variables*** | stand for an arbitrary string | $\mathsf v_0, \mathsf v_1, \mathsf v_2, \dots$ |
| ***Constants*** | denote one particular string | $\epsilon$ |
| ***Function marks*** | form a term from one or more terms | $\ast, \mathsf{cond}$ |
| ***Class marks*** | form a formula from one term | $\mathsf{Sym}$ |
| ***Equality*** | form a formula from two terms | $\equiv$ |
| ***Logical marks*** | form formulas, as described below | $\sharp, \curlywedge, \curlyvee, \Rightarrow, \bigwedge, \bigvee$ |
| ***Punctuation*** | show how terms and formulas are built | parentheses and the comma |

The constants, function marks and class marks of a theory form its ***vocabulary***. That of
$\mathbf M$ is called the ***basic vocabulary***. The marks that an extension of $\mathbf M$ adds
all belong to its vocabulary.

**Variables.** There is one variable for each natural number $0, 1, 2, \dots$ Each of $\mathsf v_0,$
$\mathsf v_1$ and so on, with its index, is a single mark.

**Logical marks.** The mark $\sharp$ is a formula by itself. The marks $\curlywedge,$ $\curlyvee$
and $\Rightarrow$ form a formula from two formulas. The marks $\bigwedge$ and $\bigvee$ form a
formula from a variable and a formula. They are called ***quantifiers***.

**Arity.** Each function mark has an ***arity***, the number of terms from which it forms a term.
The arity of $\ast$ is 2, and that of $\mathsf{cond}$ is 4.

#### 0.2.1.2 What the marks mean

Each mark of the vocabulary denotes something. What this can be depends on the kind of the mark:

- A constant denotes a string.
- A function mark denotes a ***function*** on strings. A function takes given strings, called its
  ***arguments***, and gives one string, called its ***value*** for these arguments. The number of
  arguments is the arity of the function mark. To give a function is to say which value it has for
  any given arguments. Two functions with the same number of arguments are the same if they have the
  same value whatever the arguments are.
- A class mark denotes a ***class*** of strings. To give a class is to say when a string
  ***belongs*** to it. Two classes are the same if the same strings belong to them.

In Part I, we speak of functions and classes only in this way: to speak of a function is to speak of
its values, and to speak of a class is to speak of the strings that belong to it. Part II treats
functions and classes as objects of their own (§0.9).

The marks of the basic vocabulary denote the following:

| Mark | Denotes |
|---|---|
| $\epsilon$ | the empty string, that is, the empty string of signs |
| $\ast$ | the function whose value for two strings is their concatenation, the first string followed by the second |
| $\mathsf{cond}$ | the function whose value is its third argument if the first two are the same string, and otherwise its fourth |
| $\mathsf{Sym}$ | the class to which a string belongs if it consists of one symbol |

For the marks that a definition adds, the defining stipulations say what they denote. There is one
thing that they leave open: which symbol a new constant denotes (§0.5.1).

**Variables.** A variable does not denote a particular string. It stands for any string.

### 0.2.2 Schematic letters

Schematic letters are used to speak about things in general (§0.1.3). A letter can stand for any of
the things in its row, and we say that it ranges over them:

| Schematic letters | Range over |
|---|---|
| $x, y, z, u, v, w, m, n$ | variables |
| $c, d$ | constants |
| $f, g$ | function marks |
| $P, Q, R$ | class marks |
| $D$ | definitions (§0.5) |
| $s, t, e$ | terms (§0.2.3) |
| $\varphi, \psi, \chi, \theta, \delta$ | formulas (§0.2.3) |
| $\Gamma, \Delta$ | lists of formulas |
| $a, b$ | strings of signs of any kind |
| $h, i, j, k, l, p, q, r$ | natural numbers (§0.1.1) |

A schematic letter with an index or a prime, such as $t_1,$ $\varphi_i$ or $u',$ ranges over the
same things as the letter itself. Note that $m$ and $n$ range over variables, and not over numbers.

**Same or different.** Letters for variables that differ in the letter, the index or the prime stand
for different variables. For example, $x,$ $y,$ $x_1$ and $x_2$ are four variables. If the indices
are themselves letters, as in $x_i$ and $x_j,$ then the variables are different if the numbers $i$
and $j$ are. There are two exceptions:

- A letter may be defined as a particular variable, as in "let $z$ be the first of the variables
  $\mathsf v_0, \mathsf v_1, \dots$ that does not occur in $t$". Whether it differs from another
  variable must then be shown.
- A letter may be used for one of several variables that have been named, or for whatever variable a
  formula contains at a certain place, as in "let $\varphi$ be the formula $\bigwedge y\ \psi,$
  where …". If it matters whether it differs from another variable, this is then said.

Schematic letters that range over other things than variables may stand for the same thing. For
example, $s$ and $t$ may be the same term, and $Q_1$ and $Q_2$ the same class mark. Where two such
letters must stand for different things, this is said.

**Telling letters from marks.** Schematic letters are printed in italic, such as $x,$ $t$ and $P,$
or are Greek letters, such as $\varphi$ and $\Gamma.$ Marks that are made of letters are printed in
sans-serif type, such as $\mathsf{Sym},$ $\mathsf{cond}$ and $\mathsf v_0.$ For example, the
$\mathsf v$ of $\mathsf v_0$ is part of a mark, while $v$ is a schematic letter. The Greek letter
$\epsilon$ is an exception, because it is a mark. The marks that are not made of letters are all in
the table of §0.2.1.1, or are introduced by a definition.

**Notation for lists.** A list is often written with one schematic letter and the indices
$1, \dots, k.$ For example, $t_1, \dots, t_k$ is a list of $k$ terms. If $k$ is 1, its only entry is
$t_1.$ The list may be empty, with 0 for $k,$ only where this is said. Notations for strings of
signs that are formed from such lists are defined in §0.2.5.

### 0.2.3 Terms and formulas

This subsection has four parts: *How they are formed* (§0.2.3.1), *Recognizing them* (§0.2.3.2),
*What formulas say* (§0.2.3.3), and *Schemas* (§0.2.3.4).

#### 0.2.3.1 How they are formed

We define which strings of marks are terms, and then which are formulas. In the definitions, the
sign $::=$ is read "is one of the following", and $\mid$ is read "or". We call each of the
possibilities a form.

A string of marks is a term if and only if it has one of these forms:

$$t ::= x \mid c \mid f(t_1, \dots, t_k) \qquad (f \text{ of arity } k)$$

A string of marks is a formula if and only if it has one of these forms:

$$\varphi ::= s \equiv t \mid P(t) \mid \sharp \mid (\varphi \curlywedge \psi) \mid (\varphi \curlyvee \psi) \mid (\varphi \Rightarrow \psi) \mid \bigwedge x\ \varphi \mid \bigvee x\ \varphi$$

On the right side, each schematic letter stands for anything that it ranges over (§0.2.2), whatever
the letter on the left side stands for. The parentheses and commas are marks. So
$f(t_1, \dots, t_k)$ consists of $f,$ an opening parenthesis, the terms $t_1, \dots, t_k$ with a
comma between each two neighbours, and a closing parenthesis. The spaces are not marks, and only
make the formulas easier to read.

The terms and formulas for which $t_1, \dots, t_k,$ $s,$ $t,$ $\varphi$ and $\psi$ stand on the
right side are called the ***direct parts*** of the term or formula. They are terms and formulas
themselves, so both definitions refer to themselves. They are recursions on the length (§0.1.2.3):
the direct parts are shorter than the whole string of marks. And there are only finitely many ways
in which a given string of marks can be split into the pieces that a form requires, so whether it is
a term or a formula depends only on finitely many shorter strings of marks.

**Example.** $\mathsf v_0$ is a term of the form $x.$ So $\mathsf{Sym}(\mathsf v_0)$ is a formula of
the form $P(t),$ with $\mathsf{Sym}$ for $P$ and $\mathsf v_0$ for $t.$ So
$\bigwedge \mathsf v_0\ \mathsf{Sym}(\mathsf v_0)$ is a formula of the form $\bigwedge x\ \varphi,$
with $\mathsf v_0$ for $x$ and $\mathsf{Sym}(\mathsf v_0)$ for $\varphi.$

#### 0.2.3.2 Recognizing them

There is a faster way to find out whether a given string of marks is a term or a formula than to try
all ways of splitting it. It uses the number of parentheses. A mark can stand at several places in a
string of marks, called its ***occurrences***. The ***depth*** of an occurrence in a string of marks
is the number of opening parentheses before it, minus the number of closing ones before it. We also
call it the depth of the mark at that place.

**Is it a term?** The first mark decides:

- *A variable or a constant.* It is a term if there is no further mark.
- *A function mark* $f$ *of arity* $k.$ The second mark must be an opening parenthesis, and the last
  one a closing parenthesis. We split what stands between them at the commas of depth 1. It is a
  term if this gives $k$ pieces, and each of them is a term. For this, we use the same procedure for
  each piece.
- *Any other mark, or no mark at all.* It is not a term.

**Is it a formula?** Again, the first mark decides:

- *A variable, a constant or a function mark.* The mark $\equiv$ must occur exactly once. It is a
  formula if the pieces before and after $\equiv$ are terms.
- *A class mark.* The second mark must be an opening parenthesis, and the last one a closing
  parenthesis. It is a formula if what stands between them is a term.
- *The mark* $\sharp.$ It is a formula if there is no further mark.
- *An opening parenthesis.* The last mark must be a closing parenthesis, and exactly one of the
  marks $\curlywedge,$ $\curlyvee$ and $\Rightarrow$ must occur at depth 1, and only once. It is a
  formula if the pieces between the first mark and this one, and between this one and the last, are
  formulas.
- *A quantifier.* The second mark must be a variable. It is a formula if the rest is a formula.
- *Any other mark, or no mark at all.* It is not a formula.

The pieces are shorter than the whole, so both procedures come to an end. For example,
$\ast(\mathsf v_0, \mathsf v_1, \mathsf v_2)$ is not a term, because $\ast$ has arity 2, and
splitting gives three pieces.

These procedures try only one way of splitting. The following lemma shows that no other way can
succeed. It is proved from the outside (§0.1.3). A proof begins with a label in italics, such as
*Proof.*, and ends with the sign ∎.

**Lemma 0.1 (unique reading).** Every term has exactly one of the forms of terms in §0.2.3.1, and
every formula exactly one of the forms of formulas, with only one choice of direct parts. No string
of marks is both a term and a formula.

*Proof.*

1. In every term and formula, the number of opening parentheses is that of closing ones, every mark has depth at least 0, and every comma and every $\curlywedge,$ $\curlyvee$ and $\Rightarrow$ has depth at least 1. A term contains no $\equiv.$ We prove this by induction on the length, according to the form:   1. A variable, a constant and $\sharp$ have depth 0 when they stand alone. They contain no parentheses, and none of the other marks named.
   2. In $f(t_1, \dots, t_k)$ and $P(t),$ the first two marks have depth 0. Each part contains as many opening as closing parentheses, by the induction hypothesis. So the commas between the parts have depth 1, and so has the last closing parenthesis, and the whole contains as many opening as closing parentheses. A mark in a part is deeper by 1 than in the part alone, so its depth is at least 1. In $f(t_1, \dots, t_k),$ no part contains $\equiv,$ again by the induction hypothesis.
   3. In $(\varphi \curlywedge \psi),$ $(\varphi \curlyvee \psi)$ and $(\varphi \Rightarrow \psi),$ the first mark has depth 0. The mark between $\varphi$ and $\psi$ and the last closing parenthesis have depth 1, a mark in $\varphi$ or $\psi$ has depth at least 1, and the parentheses are equal in number, for the same reasons.   4. In $s \equiv t,$ $\bigwedge x\ \varphi$ and $\bigvee x\ \varphi,$ a mark in a part has the same depth as in the part alone. For $t,$ this is so because $s$ contains as many opening as closing parentheses. The other marks have depth 0. So the statement follows from the induction hypothesis.
2. The form is determined. Each mark is of one kind.
   1. The first mark of a term shows its form.
   2. A formula that begins with a variable, a constant or a function mark has the form $s \equiv t.$ It contains $\equiv,$ and so is not a term, by step 1.
   3. A formula that begins with any other mark is not a term either, because no term begins with such a mark. The first mark shows its form, except for the three forms that begin with a parenthesis. These are told apart in step 3.2.
3. The direct parts are determined.
   1. In $f(t_1, \dots, t_k),$ a comma in a part has depth at least 2, by step 1. So the commas between the parts are exactly those at depth 1.
   2. In the three forms with two formulas, the mark between $\varphi$ and $\psi$ is, for the same reason, the only $\curlywedge,$ $\curlyvee$ or $\Rightarrow$ at depth 1. So it also shows which of the three forms it is.
   3. In $s \equiv t,$ the mark $\equiv$ occurs only once, since terms contain no $\equiv.$   4. In $P(t),$ the part $t$ is what stands between the second mark and the last. In $\bigwedge x\ \varphi$ and $\bigvee x\ \varphi,$ the variable $x$ is the second mark, and $\varphi$ is the rest. ∎

**Use.** A notation or a property that depends on a term or formula can be defined by recursion on
the length, with one clause for each form. By the lemma, exactly one clause applies, with only one
choice of direct parts. So the definition is never ambiguous.

#### 0.2.3.3 What formulas say

Terms and formulas are read as follows. A term $x$ is read as the string for which $x$ stands, and a
term $c$ as the string that $c$ denotes. A term $f(t_1, \dots, t_k)$ denotes the value of the
function that $f$ denotes, for the strings that $t_1, \dots, t_k$ denote. So a term with variables
denotes a particular string only once it is said which strings its variables stand for. Likewise, a
formula with variables may be true for some strings, and not for others.

The mark $\sharp$ stands for ***absurdity***, by which we mean a statement of which nothing else is
said than that it is never true. The other formulas are read as follows:

| Formula | Read as |
|---|---|
| $s \equiv t$ | $s$ and $t$ denote the same string |
| $P(t)$ | the string that $t$ denotes belongs to the class that $P$ denotes |
| $\sharp$ | *absurdity* |
| $(\varphi \curlywedge \psi)$ | $\varphi$ *and* $\psi$ |
| $(\varphi \curlyvee \psi)$ | $\varphi$ *or* $\psi,$ where both may be true |
| $(\varphi \Rightarrow \psi)$ | *if* $\varphi,$ *then* $\psi$ |
| $\bigwedge x\ \varphi$ | *for every* string $x,$ $\varphi$ |
| $\bigvee x\ \varphi$ | *there is* a string $x$ *such that* $\varphi$ |

For example, $\mathsf{Sym}(t)$ says that $t$ denotes a symbol. These readings help to understand
formulas, but a proof in a meta-level theory never uses them (§0.1.3). Part II makes them precise.

**Terms and what they denote.** A term is a string of marks, and what it denotes is a string of
symbols. When we read a formula in words, we leave out the word "denotes". For example, we say that
$t$ is a symbol if we mean that $t$ denotes a symbol, and we speak of the string $t$ if we mean the
string that $t$ denotes.

**Names.** A formula $s \equiv t$ is called an ***equation***. The formula
$(\varphi \curlywedge \psi)$ is called the ***conjunction*** of $\varphi$ and $\psi.$ In
$(\varphi \Rightarrow \psi),$ $\varphi$ is the ***premise***, and $\psi$ the ***conclusion***. If
the premise is written as a conjunction $\varphi_1 \curlywedge \dots \curlywedge \varphi_k$
(§0.2.5), then $\varphi_1, \dots, \varphi_k$ are also called premises.

**Similar signs.** In later chapters, the formulas of object-level systems contain signs such as
$\wedge,$ $\vee,$ $\to,$ $\forall$ and $\exists.$ These are symbols, and must not be confused with
the marks $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee,$ which have similar
readings.

#### 0.2.3.4 Schemas

**Definition 0.1 (schema, instance).** A ***schema*** is an expression with schematic letters. It
can have a condition on them, for example that two of them stand for different things. For each
choice of what the letters stand for that fulfils the condition, the expression becomes a formula,
or a statement about formulas. This is called an ***instance*** of the schema. To state a schema is
to state all its instances.

**Example.** $\varphi \Rightarrow (\psi \Rightarrow \varphi)$ is a schema. If we choose
$\mathsf{Sym}(\mathsf v_0)$ for $\varphi$ and $\sharp$ for $\psi,$ we get the instance
$\mathsf{Sym}(\mathsf v_0) \Rightarrow (\sharp \Rightarrow \mathsf{Sym}(\mathsf v_0)).$ The schema
itself is not a formula of $\mathbf M$ or of one of its extensions, because $\varphi$ and $\psi$ are
not marks.

**Letters for variables.** An expression whose only letters range over variables, such as
$x \equiv x,$ can be meant in two ways:

- In the tables of axioms (§0.4) and of stipulations (§0.5), it is a schema, with one instance for
  each choice of different variables.
- In a theorem, it is a single formula. The letters stand for fixed variables, as §0.6.2.1 says.

### 0.2.4 Abbreviations

This subsection has two parts: *The abbreviations* (§0.2.4.1) and *Omitting parentheses* (§0.2.4.2).

#### 0.2.4.1 The abbreviations

| Abbreviation | Stands for |
|---|---|
| $(s\ t)$ | $\ast(s, t)$ |
| $\sim\negthinspace\varphi$ | $(\varphi \Rightarrow \sharp)$ |
| $s \not\equiv t$ | $(s \equiv t \Rightarrow \sharp)$ |
| $(\varphi \Leftrightarrow \psi)$ | $((\varphi \Rightarrow \psi) \curlywedge (\psi \Rightarrow \varphi))$ |
| $\bigwedge x : P\ \ \varphi$ | $\bigwedge x\ (P(x) \Rightarrow \varphi)$ |
| $\bigvee x : P\ \ \varphi$ | $\bigvee x\ (P(x) \curlywedge \varphi)$ |

The abbreviations belong to the description. When we speak of an abbreviated term or formula, we
mean the string of marks that it stands for. The last two abbreviations are read "for every $x$ in
$P$" and "there is an $x$ in $P$ such that".

**Two terms side by side.** In §0.1.1, $a\ b$ stands for the concatenation of two strings of signs
$a$ and $b.$ For terms $s$ and $t,$ we use the notation differently: $(s\ t)$ stands for the term
$\ast(s, t),$ and not for the string of marks that consists of the marks of $s$ and then those of
$t.$ The term $\ast(s, t)$ denotes the concatenation of the strings that $s$ and $t$ denote.

The formula $\sim\negthinspace\varphi$ is called the ***negation*** of $\varphi.$ So
$s \not\equiv t$ is the negation of $s \equiv t.$

#### 0.2.4.2 Omitting parentheses

Only the parentheses in $(s\ t),$ $(\varphi \curlywedge \psi),$ $(\varphi \curlyvee \psi),$
$(\varphi \Rightarrow \psi)$ and $(\varphi \Leftrightarrow \psi)$ may be omitted. Those of
$f(t_1, \dots, t_k)$ and $P(t)$ are always written.

**Nothing is written beside them.** The parentheses are omitted if the term or formula stands alone,
or is one of the terms in $f(t_1, \dots, t_k)$ or $P(t).$ For example, $\mathsf{Sym}(s\ t)$ stands
for $\mathsf{Sym}((s\ t)).$

**The order of strength shows where they belong.** The parentheses are also omitted if the following
order shows where they belong. It goes from the strongest to the weakest:

1. $s\ t;$
2. $\equiv$ and $\not\equiv;$
3. $\bigwedge x,$ $\bigvee x,$ $\bigwedge x : P,$ $\bigvee x : P$ and $\sim;$
4. $\curlywedge;$
5. $\curlyvee;$
6. $\Rightarrow$ and $\Leftrightarrow.$ If one of these joins a formula that is itself formed with one of these, the parentheses of that formula are written.

To read a formula, one starts with the strongest: first, all terms $s\ t$ are formed, then the
equations, and so on. For example, in $\bigwedge x\ x \equiv y\ z,$ the term $y\ z$ is formed first,
then the equation $x \equiv y\ z,$ and then the whole formula. In
$\bigwedge x\ \varphi \curlywedge \psi,$ the formula $\bigwedge x\ \varphi$ is formed first, and
then its conjunction with $\psi.$ The table shows more examples:

| Written | Stands for | Does not stand for |
|---|---|---|
| $\varphi \curlywedge \psi \Rightarrow \chi$ | $((\varphi \curlywedge \psi) \Rightarrow \chi)$ | $(\varphi \curlywedge (\psi \Rightarrow \chi))$ |
| $\bigwedge x\ \varphi \curlywedge \psi$ | $(\bigwedge x\ \varphi \curlywedge \psi)$ | $\bigwedge x\ (\varphi \curlywedge \psi)$ |
| $\sim\negthinspace\varphi \curlyvee \psi$ | $(\sim\negthinspace\varphi \curlyvee \psi)$ | $\sim\negthinspace(\varphi \curlyvee \psi)$ |

$\varphi \curlywedge \psi \curlywedge \chi$ stands for
$(\varphi \curlywedge \psi) \curlywedge \chi,$ and likewise for $\curlyvee.$ In the same way,
$t_1\ t_2\ t_3$ stands for $(t_1\ t_2)\ t_3.$

**Extra parentheses.** Parentheses may also be written around an equation, or around a formula that
begins with a quantifier or $\sim,$ as in $\sim\negthinspace(s \equiv t).$ They only show where this
formula begins and ends, and do not belong to it, because no form of §0.2.3.1 has parentheses there.

### 0.2.5 Notations with dots

A ***notation with dots*** depends on a list, such as $x_1, \dots, x_k$ or
$\varphi_1, \dots, \varphi_k,$ and on its length $k.$ It is defined by recursion on $k$ (§0.1.2.1).
In the first two rows, the notation stands for a string of signs that is written in front of a
formula. The last column does not use the abbreviations of §0.2.4:

| Notation | First case | From $k$ to $k + 1$ | For $k = 3$ |
|---|---|---|---|
| $\bigwedge x_1 \cdots \bigwedge x_k$ | $k = 0$: nothing | $\bigwedge x_{k+1}$ is written after $\bigwedge x_1 \cdots \bigwedge x_k$ | $\bigwedge x_1 \bigwedge x_2 \bigwedge x_3$ |
| $\bigvee x_1 \cdots \bigvee x_k$ | $k = 0$: nothing | $\bigvee x_{k+1}$ is written after $\bigvee x_1 \cdots \bigvee x_k$ | $\bigvee x_1 \bigvee x_2 \bigvee x_3$ |
| $x_1 \cdots x_k$ | $k = 1$: $x_1$ | $(x_1 \cdots x_k)\ x_{k+1}$ | $\ast(\ast(x_1, x_2), x_3)$ |
| $\varphi_1 \curlywedge \dots \curlywedge \varphi_k$ | $k = 1$: $\varphi_1$ | $(\varphi_1 \curlywedge \dots \curlywedge \varphi_k) \curlywedge \varphi_{k+1}$ | $((\varphi_1 \curlywedge \varphi_2) \curlywedge \varphi_3)$ |
| $\varphi_1 \curlyvee \dots \curlyvee \varphi_k$ | $k = 1$: $\varphi_1$ | $(\varphi_1 \curlyvee \dots \curlyvee \varphi_k) \curlyvee \varphi_{k+1}$ | $((\varphi_1 \curlyvee \varphi_2) \curlyvee \varphi_3)$ |

The third row is used for any list of terms, such as $t_1 \cdots t_k.$

**What the dots stand for.** Such a notation belongs to the description. Once $k$ is chosen, it
stands for an expression without dots. For example, if $k$ is 2, then $x_1 \cdots x_k$ stands for
$x_1\ x_2.$ Once it is also chosen which variables $x_1$ and $x_2$ stand for, it stands for a string
of marks. So a formula of a meta-level theory never contains dots, or a letter such as $k.$

**Other lists.** The notations are used for every list of variables, terms or formulas. The entries
are then numbered from 1, in the order in which they are written, and the notation stands for what
the table gives for this numbering. This is used for:

- *Lists that begin at another number.* The entries of $x_j, \dots, x_k$ are numbered from 1 to
  $k - j + 1.$ For example, if $j$ is 2 and $k$ is 4, then $x_j \cdots x_k$ stands for
  $(x_2\ x_3)\ x_4.$
- *Lists written in several pieces.* The entries of $c, x_1, \dots, x_k$ are numbered from 1 to
  $k + 1.$ So $c\ x_1 \cdots x_k$ stands for $c$ if $k$ is 0, and for $(c\ x_1)\ x_2$ if $k$ is 2.
  Likewise, $\varphi_1 \curlywedge \dots \curlywedge \varphi_k \curlywedge \psi$ stands for $\psi$
  if $k$ is 0, and for $(\varphi_1 \curlywedge \varphi_2) \curlywedge \psi$ if $k$ is 2.
- *Lists of which only some entries are used,* for example the formulas $Q_j(x_j)$ for those $j$ for
  which $Q_j$ is a class mark of a certain kind.

**The empty list.** The last three rows of the table say nothing for the empty list. There is one
convention for it: $\varphi_1 \curlywedge \dots \curlywedge \varphi_k \Rightarrow \psi$ stands for
$\psi$ if $k$ is 0.

### 0.2.6 Free variables and substitution

This subsection has three parts: *Free and bound variables* (§0.2.6.1), *Substitution* (§0.2.6.2),
and *Substituting variables* (§0.2.6.3).

#### 0.2.6.1 Free and bound variables

An occurrence of a variable in a formula is either ***free*** or ***bound*** in this formula. This
is defined by recursion on the length of the formula (§0.1.2.3):

- In $s \equiv t$ and $P(t),$ every occurrence of a variable is free.
- In $(\varphi \curlywedge \psi),$ $(\varphi \curlyvee \psi)$ and $(\varphi \Rightarrow \psi),$ an
  occurrence in $\varphi$ or $\psi$ is free or bound as it is in $\varphi$ or $\psi$ alone.
- In $\bigwedge x\ \varphi$ and $\bigvee x\ \varphi,$ every occurrence of $x$ is bound. We say that
  the quantifier ***binds*** $x.$ An occurrence of another variable in $\varphi$ is free or bound as
  it is in $\varphi$ alone.

**Example.** In $\mathsf{Sym}(x) \curlywedge \bigwedge x\ \mathsf{Sym}(x),$ the first occurrence of
$x$ is free, and the other two are bound. In $\mathsf{Sym}(x)$ alone, $x$ is free.

**Variables of a formula.** A variable is ***free in*** a formula if it has a free occurrence there.
It is free in $\Gamma$ if it is free in some formula of $\Gamma.$ Every variable in a term is free
in that term.

#### 0.2.6.2 Substitution

**Definition 0.2 (substitution).** ***Substitution*** replaces the free occurrences of a variable
$x$ by a term $t.$ The result is written with $[t/x]$ after the term or formula. In what follows,
$[t/x]$ applies only to the term or formula directly before it, so $\bigwedge y\ \psi[t/x]$ is
$\bigwedge y\ (\psi[t/x]).$ If several substitutions follow each other, they are carried out from
left to right: $\varphi[z/x][x/z]$ is $(\varphi[z/x])[x/z].$

- For a term $s,$ $s[t/x]$ is $s$ with $t$ in place of every occurrence of $x.$
- For a formula $\varphi$ in which $x$ is not free, $\varphi[t/x]$ is $\varphi.$
- For a formula $\varphi$ in which $x$ is free, $\varphi[t/x]$ is defined by the form of $\varphi$:
  - If $\varphi$ has one of the forms without a quantifier, the substitution is carried out in each
    of its direct parts.
  - If $\varphi$ is $\bigwedge y\ \psi,$ then $y$ is not $x,$ because $x$ is free in $\varphi.$
    - If $y$ is not free in $t,$ then $\varphi[t/x]$ is $\bigwedge y\ \psi[t/x].$
    - If $y$ is free in $t,$ this variable of $t$ must not become bound by the quantifier. So the
      bound variable is changed first: $\varphi[t/x]$ is $\bigwedge z\ \psi'[t/x].$ Here $z$ is the
      first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that occurs neither in $\psi$ nor in
      $t,$ and $\psi'$ is $\psi$ with $z$ in place of every free occurrence of $y.$
  - The same holds for $\bigvee.$

This is a recursion on the length of $\varphi$ (§0.1.2.3): each case uses the substitution only for
formulas shorter than $\varphi.$ In particular, $\psi'$ is a formula that is as long as $\psi,$
because one variable replaces another. There is always a variable $z$ as required, because $\psi$
and $t$ contain only finitely many variables. It is neither $x$ nor $y$: the variable $x$ is free in
$\varphi,$ and so occurs in $\psi,$ and $y$ occurs in $t.$

The notation $[t/x]$ belongs to this description, and not to the languages of the meta-level
theories.

#### 0.2.6.3 Substituting variables

The following lemma is used whenever a proof changes a bound variable, for example in the proof of
Lemma 0.6. It is proved from the outside.

**Lemma 0.2 (substituting variables).** Let $\varphi$ be a formula, and $x$ a variable.

1. $\varphi[x/x]$ is $\varphi.$
2. If $z$ is a variable that does not occur in $\varphi,$ then $\varphi[z/x][x/z]$ is $\varphi.$
3. If $z$ is a variable that does not occur in $\varphi,$ and $t$ is a term that contains no variable other than $x,$ then $\varphi[t/x][z/x]$ is $\varphi[t[z/x]/x].$

*Proof.* The same three statements hold for a term $s$ in place of $\varphi,$ because substitution
in a term only replaces occurrences:

- Replacing $x$ by $x$ changes nothing.
- If $z$ does not occur in $s,$ then after replacing $x$ by $z,$ the occurrences of $z$ are exactly
  those that were occurrences of $x.$ So replacing $z$ by $x$ gives $s$ back.
- After replacing $x$ by $t,$ the only occurrences of $x$ are those in the new terms $t.$ So
  replacing $x$ by $z$ then gives $s$ with $t[z/x]$ in place of every occurrence of $x.$

For formulas, we use induction on the length of $\varphi$ (§0.1.2.3).

1. If $x$ is not free in $\varphi,$ then $\varphi[x/x]$ is $\varphi$ by definition. Otherwise, by
   the form of $\varphi$:
   1. $\varphi$ has a form without a quantifier. The substitution is carried
   out in each direct part, and each of them stays the same, for terms as just shown, and for
   formulas by the induction hypothesis.
   2. $\varphi$ is $\bigwedge y\ \psi.$ Since $x$ is free in $\varphi,$ $y$ is not $x,$ and so $y$
      is not free in the term $x.$ So $\varphi[x/x]$ is $\bigwedge y\ \psi[x/x],$ which is
      $\varphi$ by the induction hypothesis. The same holds for $\bigvee.$
2. If $x$ is not free in $\varphi,$ then $\varphi[z/x]$ is $\varphi.$ Since $z$ does not occur in
   $\varphi,$ it is not free in it either, and so $\varphi[x/z]$ is $\varphi.$ Otherwise, by the
   form of $\varphi$:
   1. $\varphi$ has a form without a quantifier. Then $\varphi[z/x]$ has the same
   form. The two substitutions are carried out in each direct part, and give this part back, for
   terms as just shown, and for formulas by the induction hypothesis.
   2. $\varphi$ is $\bigwedge y\ \psi.$ Then $y$ is not $x,$ as in part 1, and $y$ is not $z,$ since
      $z$ does not occur in $\varphi.$ So $y$ is free neither in $z$ nor in $x,$ and the clause of
      substitution that uses a new variable never applies. Hence $\varphi[z/x][x/z]$ is
      $\bigwedge y\ \psi[z/x][x/z],$ which is $\varphi$ by the induction hypothesis. The same holds
      for $\bigvee.$
3. If $x$ is not free in $\varphi,$ then both sides are $\varphi.$ Otherwise, by the form of $\varphi$:   1. $\varphi$ has a form without a quantifier. Then $\varphi[t/x]$ has the same form. The substitutions are carried out in each direct part, and the statement holds for these parts, for terms as just shown, and for formulas by the induction hypothesis.
   2. $\varphi$ is $\bigwedge y\ \psi.$ Then $y$ is neither $x$ nor $z,$ as in part 2. So $y$ is free in none of $t,$ $z$ and $t[z/x],$ and the clause of substitution that uses a new variable never applies. Hence the two sides are $\bigwedge y\ \psi[t/x][z/x]$ and $\bigwedge y\ \psi[t[z/x]/x],$ which are the same by the induction hypothesis. The same holds for $\bigvee.$ ∎

## 0.3 Logic

This section has three parts: *The rules* (§0.3.1), *Derived rules for equality* (§0.3.2), and
*Three kinds of proof* (§0.3.3).

### 0.3.1 The rules

This subsection has two parts: *The table of rules* (§0.3.1.1) and *Comments on the rules*
(§0.3.1.2).

#### 0.3.1.1 The table of rules

**Definition 0.3 (proof, provable).** Let a theory be given: $\mathbf M$ or one of its extensions.

- An ***entry*** is written $\Gamma \vdash \varphi,$ with a list $\Gamma$ of formulas of the theory,
  called ***assumptions***, and a formula $\varphi$ of the theory. The list $\Gamma$ may be empty.
  The entry is then written $\vdash \varphi.$ We write $\Gamma, \varphi$ for the list $\Gamma$ with
  $\varphi$ added at the end.
- A proof in this theory is a list of entries, in which each entry follows by one of the rules of
  the table below from entries that come before it.
- The formula $\varphi$ is ***provable*** from $\Gamma$ if there is a proof whose last entry is
  $\Gamma \vdash \varphi.$ We then say that $\Gamma \vdash \varphi$ holds.
- A theorem of the theory is a formula $\varphi$ for which $\vdash \varphi$ holds.

**Names of the rules.** Most rules are about one logical mark. An ***introduction*** rule for a mark
leads to a formula that is formed with this mark, and an ***elimination*** rule uses such a formula.
There is no introduction rule for $\sharp.$

**How to read the table.** Each row is a schema. For any choice of formulas, terms, variables and
lists for its letters, the entry in the last column follows from the entries in the second column,
if the other conditions in the second column are fulfilled. Where the row says "or", one of the two
entries is enough. In an entry, $\vdash$ is weaker than all signs of §0.2.4.2.


| Rule | Premises | Conclusion |
|---|---|---|
| Assumption | $\varphi$ is in $\Gamma$ | $\Gamma \vdash \varphi$ |
| Weakening | $\Gamma \vdash \varphi,$ and every formula of $\Gamma$ is in $\Delta$ | $\Delta \vdash \varphi$ |
| Axiom | $\varphi$ is an axiom (§0.4) | $\Gamma \vdash \varphi$ |
| Stipulation | $\varphi$ is a defining stipulation (§0.5) | $\Gamma \vdash \varphi$ |
| $\sharp$ elimination | $\Gamma \vdash \sharp$ | $\Gamma \vdash \varphi$ |
| $\curlywedge$ introduction | $\Gamma \vdash \varphi$ and $\Gamma \vdash \psi$ | $\Gamma \vdash \varphi \curlywedge \psi$ |
| $\curlywedge$ elimination | $\Gamma \vdash \varphi \curlywedge \psi$ | $\Gamma \vdash \varphi;$ also $\Gamma \vdash \psi$ |
| $\curlyvee$ introduction | $\Gamma \vdash \varphi,$ or $\Gamma \vdash \psi$ | $\Gamma \vdash \varphi \curlyvee \psi$ |
| $\curlyvee$ elimination | $\Gamma \vdash \varphi \curlyvee \psi$ and $\Gamma, \varphi \vdash \chi$ and $\Gamma, \psi \vdash \chi$ | $\Gamma \vdash \chi$ |
| $\Rightarrow$ introduction | $\Gamma, \varphi \vdash \psi$ | $\Gamma \vdash \varphi \Rightarrow \psi$ |
| $\Rightarrow$ elimination | $\Gamma \vdash \varphi \Rightarrow \psi$ and $\Gamma \vdash \varphi$ | $\Gamma \vdash \psi$ |
| $\bigwedge$ introduction | $\Gamma \vdash \varphi,$ with $x$ not free in $\Gamma$ | $\Gamma \vdash \bigwedge x\ \varphi$ |
| $\bigwedge$ elimination | $\Gamma \vdash \bigwedge x\ \varphi$ | $\Gamma \vdash \varphi[t/x]$ |
| $\bigvee$ introduction | $\Gamma \vdash \varphi[t/x]$ | $\Gamma \vdash \bigvee x\ \varphi$ |
| $\bigvee$ elimination | $\Gamma \vdash \bigvee x\ \varphi$ and $\Gamma, \varphi \vdash \chi,$ with $x$ not free in $\Gamma, \chi$ | $\Gamma \vdash \chi$ |
| Reflexivity | none | $\Gamma \vdash t \equiv t$ |
| Substitutivity | $\Gamma \vdash s \equiv t$ and $\Gamma \vdash \varphi[s/x]$ | $\Gamma \vdash \varphi[t/x]$ |

**Example.** The following list of three entries is a proof. The brackets are not part of it, but
say by which rule, and from which entries, each entry follows:

1. $\mathsf{Sym}(\mathsf v_0), \sharp \vdash \mathsf{Sym}(\mathsf v_0)$ [Assumption].
2. $\mathsf{Sym}(\mathsf v_0) \vdash \sharp \Rightarrow \mathsf{Sym}(\mathsf v_0)$ [by $\Rightarrow$ introduction, from 1].
3. $\vdash \mathsf{Sym}(\mathsf v_0) \Rightarrow (\sharp \Rightarrow \mathsf{Sym}(\mathsf v_0))$ [by $\Rightarrow$ introduction, from 2].

So the formula in the last entry is a theorem of $\mathbf M$ and of all its extensions.



#### 0.3.1.2 Comments on the rules

**Rules that need no earlier entry.** These are Assumption, Axiom, Stipulation and Reflexivity. So
the first entry of every proof follows by one of them.

**Weakening.** What is provable from some assumptions is also provable from more assumptions, and
their order and repetitions do not matter. In particular, a theorem may be used under any
assumptions.

**The conditions on free variables.** $\bigwedge$ introduction leads from $\varphi$ to "for every
string $x,$ $\varphi$". This is only right if nothing has been assumed about $x,$ so $x$ must not be
free in $\Gamma.$ Without this condition, $x \equiv \epsilon \vdash x \equiv \epsilon$ would give
$x \equiv \epsilon \vdash \bigwedge x\ x \equiv \epsilon$: if one string is empty, then every string
is. In $\bigvee$ elimination, we use that there is some string for which $\varphi$ is true, and call
it $x.$ Nothing else may be assumed about it, and $\chi$ must not speak of it. So $x$ must not be
free in $\Gamma$ or $\chi.$

**The rules are intuitionistic.** The formula $\varphi \curlyvee \sim\negthinspace\varphi$ says that
$\varphi$ is true or not true. No rule of the table gives it for every $\varphi.$ Where a proof
needs it for a certain $\varphi,$ it must be proved for this $\varphi,$ as in Theorem 0.10.

**Checking a proof.** To check whether an entry follows by a rule, we only look at how the formulas
are written, and not at what they mean. For example, for $\Rightarrow$ elimination, we check that
one earlier entry has $\Rightarrow$ between two formulas, and that the first of them is the formula
of another earlier entry. If the rule, the earlier entries and the choice of the letters are given
with each entry, then the first layer is enough to check a proof.

**What differs between the theories.** The rules are the same for $\mathbf M$ and all its
extensions. But an extension has more formulas, more axioms (§0.4.3), and the defining stipulations
of its definitions. The theory $\mathbf M,$ with which every extension begins, has no defining
stipulations.

**Name.** A system of rules like these, with introduction and elimination rules, is called
***natural deduction***.

### 0.3.2 Derived rules for equality

This subsection proves that equations can be reversed and combined. A ***derived rule*** is a
statement of the form "if certain entries hold, then this entry holds" that has been proved. It can
be used in a proof like a rule of the table: each use stands for the entries that its proof gives.

**How schemas are presented.** The following lemma is a schema whose letters range over lists of
formulas and terms. For such a schema, a line *Letters* lists the letters and what they range over,
and a line *Instance* shows one instance. The general statement follows, after the word *Statement*.

**How the proofs are written.** In the proofs of Lemmas 0.3 and 0.4, each numbered step with
$\vdash$ states an entry that holds. The brackets after it name the rule, and the earlier steps, or
the entries supposed in the lemma, that it uses.

**Lemma 0.3 (symmetry and transitivity).**

*Letters:* $\Gamma,$ a list of formulas; $s,$ $t$ and $e,$ terms.

*Instance:* let $s$ be $\mathsf v_0,$ $t$ be $\mathsf v_1$ and $e$ be $\mathsf v_2.$ For $\Gamma,$
we take the formulas that the part of the lemma supposes to be provable. They are provable from
$\Gamma$ by Assumption. So the three parts say that the following holds:

1. $\mathsf v_0 \equiv \mathsf v_1 \vdash \mathsf v_1 \equiv \mathsf v_0.$
2. $\mathsf v_2 \equiv \mathsf v_0, \mathsf v_0 \equiv \mathsf v_1 \vdash \mathsf v_2 \equiv \mathsf v_1.$
3. $\mathsf v_0 \not\equiv \mathsf v_1 \vdash \mathsf v_1 \not\equiv \mathsf v_0.$

*Statement:* in $\mathbf M$ and in each of its extensions:

1. If $\Gamma \vdash s \equiv t,$ then $\Gamma \vdash t \equiv s.$
2. If $\Gamma \vdash e \equiv s$ and $\Gamma \vdash s \equiv t,$ then $\Gamma \vdash e \equiv t.$
3. If $\Gamma \vdash s \not\equiv t,$ then $\Gamma \vdash t \not\equiv s.$

*Proof.*

1. Let $x$ be the first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that does not occur in $s,$ and let $\varphi$ be $x \equiv s.$ Then $\varphi[s/x]$ is $s \equiv s,$ and $\varphi[t/x]$ is $t \equiv s.$
   1. $\Gamma \vdash s \equiv s$ [Reflexivity].
   2. $\Gamma \vdash t \equiv s$ [Substitutivity, from $\Gamma \vdash s \equiv t$ and 1.1].
2. Let $x$ be the first of the variables $\mathsf v_0, \mathsf v_1, \dots$ that does not occur in $e,$ and let $\varphi$ be $e \equiv x.$ Then $\varphi[s/x]$ is $e \equiv s,$ and $\varphi[t/x]$ is $e \equiv t.$
   1. $\Gamma \vdash e \equiv t$ [Substitutivity, from $\Gamma \vdash s \equiv t$ and
      $\Gamma \vdash e \equiv s$].
3. By §0.2.4, $s \not\equiv t$ is $s \equiv t \Rightarrow \sharp,$ and $t \not\equiv s$ is
   $t \equiv s \Rightarrow \sharp.$
   1. $\Gamma, t \equiv s \vdash t \equiv s$ [Assumption].
   2. $\Gamma, t \equiv s \vdash s \equiv t$ [part 1, for the list $\Gamma, t \equiv s$ and the equation $t \equiv s,$ from 3.1].
   3. $\Gamma, t \equiv s \vdash s \not\equiv t$ [Weakening, from $\Gamma \vdash s \not\equiv t$].
   4. $\Gamma, t \equiv s \vdash \sharp$ [by $\Rightarrow$ elimination, from 3.3 and 3.2].
   5. $\Gamma \vdash t \not\equiv s$ [by $\Rightarrow$ introduction, from 3.4]. ∎

The three parts of the lemma are derived rules. Part 1 is called ***Symmetry***, part 2
***Transitivity***, and part 3 ***Symmetry for*** $\not\equiv.$

### 0.3.3 Three kinds of proof

The word "proof" can refer to three things, which must be kept apart:

- **Proofs in an object-level system.** They are called ***derivations***. They are strings, and so
  they are among the things that the meta-level theories speak about.
- **Proofs inside.** These are the proofs in $\mathbf M$ or in one of its extensions, as Definition
  0.3 says. From §0.6 on, we do not write out their entries, but an English text that stands for
  them (§0.6.1). For a schema, the text stands for one such proof for each instance. The results of
  later chapters have proofs of this kind, and so have those in §0.7, except Corollary 0.15 and
  Lemma 0.19.
- **Proofs outside.** These are proofs about the meta-level theories (§0.1.3). Lemmas 0.1 to 0.6,
  Corollary 0.15, Lemma 0.19, Theorem 0.21 and all results in Part II are proved in this way.
  - Some of them say that certain formulas are provable, for example Lemma 0.4. The proof from the
    outside then shows how a proof inside can be written for each instance.
  - Others say something else about the theories, for example that $\sharp$ is not a theorem of any
    of them (Corollary 0.27).

The words "theorem", "lemma" and "corollary" are used for results of both kinds.

## 0.4 The axioms

This section has three parts: *Closures* (§0.4.1), *The fundamental axioms* (§0.4.2), and *The
axioms for cond* (§0.4.3).

The axioms are given as schemas, in two tables. The first table contains facts about strings, and
the second says what $\mathsf{cond}$ means. The end of the section says exactly which formulas are
axioms of $\mathbf M$ and of each of its extensions.

### 0.4.1 Closures

This subsection has two parts: *The closure of a formula* (§0.4.1.1) and *The order of the
quantifiers* (§0.4.1.2).

#### 0.4.1.1 The closure of a formula

The ***closure*** of a formula $\varphi$ is $\bigwedge x_1 \cdots \bigwedge x_k\ \varphi,$ where
$x_1, \dots, x_k$ are the variables that are free in $\varphi,$ in the order
$\mathsf v_0, \mathsf v_1, \dots$ If no variable is free in $\varphi,$ the closure is $\varphi$
itself. For example, if $\mathsf v_3$ and $\mathsf v_1$ are the variables that are free in
$\varphi,$ the closure is $\bigwedge \mathsf v_1 \bigwedge \mathsf v_3\ \varphi.$ It says that
$\varphi$ is true for all strings.

Axioms, defining stipulations and theorems are written without these quantifiers. What is meant is
always the closure.

#### 0.4.1.2 The order of the quantifiers

Two formulas $\varphi$ and $\psi$ ***can be proved from each other*** if $\varphi \vdash \psi$ and
$\psi \vdash \varphi.$

Some proofs end with the quantifiers of the closure in another order (§0.6.1.3). The following lemma
shows that this makes no difference.

**Lemma 0.4 (order of quantifiers).**

*Letters:* $\varphi,$ a formula; $x$ and $y,$ variables.

*Instance:* let $\varphi$ be
$\mathsf{Sym}(\mathsf v_0) \Rightarrow \mathsf v_0\ \mathsf v_1 \not\equiv \epsilon,$ $x$ be
$\mathsf v_0,$ and $y$ be $\mathsf v_1.$ The following two formulas can be proved from each other:

- $\bigwedge \mathsf v_0 \bigwedge \mathsf v_1\ (\mathsf{Sym}(\mathsf v_0) \Rightarrow \mathsf v_0\ \mathsf v_1 \not\equiv \epsilon)$
- $\bigwedge \mathsf v_1 \bigwedge \mathsf v_0\ (\mathsf{Sym}(\mathsf v_0) \Rightarrow \mathsf v_0\ \mathsf v_1 \not\equiv \epsilon)$

*Statement:* in $\mathbf M$ and in each of its extensions,
$\bigwedge x \bigwedge y\ \varphi$ and $\bigwedge y \bigwedge x\ \varphi$ can be proved from each
other.

*Proof.* Let $\Gamma$ be the list whose only formula is $\bigwedge x \bigwedge y\ \varphi.$ We prove
$\Gamma \vdash \bigwedge y \bigwedge x\ \varphi.$ The converse is the same, with $x$ and $y$
exchanged. Lemma 0.2, part 1, says that substituting a variable for itself changes nothing.

1. $\Gamma \vdash \bigwedge x \bigwedge y\ \varphi$ [Assumption].
2. $\Gamma \vdash \bigwedge y\ \varphi$ [by $\bigwedge$ elimination, with $x$ for $x,$ and Lemma 0.2, from 1].
3. $\Gamma \vdash \varphi$ [by $\bigwedge$ elimination, with $y$ for $y,$ and Lemma 0.2, from 2].
4. $\Gamma \vdash \bigwedge x\ \varphi$ [by $\bigwedge$ introduction, from 3. The variable $x$ is
   not free in $\Gamma$].
5. $\Gamma \vdash \bigwedge y \bigwedge x\ \varphi$ [by $\bigwedge$ introduction, from 4. The variable $y$ is not free in $\Gamma$]. ∎

**More than two quantifiers.** The same proof works for
$\bigwedge x_1 \cdots \bigwedge x_k\ \varphi$ and any other order of these quantifiers. $\bigwedge$
elimination is used $k$ times, and gives $\varphi.$ Then $\bigwedge$ introduction is used $k$ times,
in the order that is needed. None of the variables $x_1, \dots, x_k$ is free in the assumption.

### 0.4.2 The fundamental axioms

The ***fundamental axioms*** are those that the following table gives. They state facts about
strings, from which other facts about strings are proved (§0.7.1). Each row is an ***axiom
schema***: the closure of each of its instances (Definition 0.1) is an axiom.

| Label | Axiom schema |
|---|---|
| S1a | $(x\ y)\ z \equiv x\ (y\ z)$ |
| S1b | $\epsilon\ x \equiv x$ |
| S2 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v$ |
| S3 | $\mathsf{Sym}(x) \Rightarrow x\ u \not\equiv \epsilon$ |
| S4 | $\mathsf{Sym}(x) \curlywedge \mathsf{Sym}(y) \Rightarrow x \equiv y \curlyvee x \not\equiv y$ |
| SI (***string induction***) | $\varphi[\epsilon/x] \curlywedge \bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]) \Rightarrow \bigwedge x\ \varphi,$ where $z$ is not free in $\varphi$ |

S1a and S1b together are called S1.

**True for a term.** A formula $\varphi$ in which $x$ is free can be read as a statement about the
string $x.$ We then say that $\varphi$ is ***true for*** $t$ if we mean the formula $\varphi[t/x],$
and that $\varphi$ is true for every string if we mean $\bigwedge x\ \varphi.$ This is only a way of
reading these formulas. Which variable is meant is said where $\varphi$ is introduced, or can be
seen from the substitutions. In SI, it is $x.$

**The axioms in words.**

- S1a: if three strings are concatenated, it does not matter which two of them are put together
  first.
- S1b: the empty string in front of a string changes nothing.
- S2: if two strings that begin with a symbol are the same, then they begin with the same symbol,
  and what follows it is the same too.
- S3: a string that begins with a symbol is not empty.
- S4: two symbols are the same or not. This is an axiom because the rules of logic do not give
  $\varphi \curlyvee \sim\negthinspace\varphi$ for every $\varphi$ (§0.3.1.2).
- SI: suppose that $\varphi$ is true for the empty string, and that for every symbol $z$ and every
  string $x,$ if $\varphi$ is true for $x,$ then it is true for $z\ x.$ Then $\varphi$ is true for
  every string.

**Why** $z$ **must not be free in** $\varphi.$ If $z$ were free in $\varphi,$ the quantifier
$\bigwedge z$ in the second premise would bind it there, but it would remain free in the first
premise and in the conclusion. The premises and the conclusion would then speak of different things.
Without the condition, the schema would indeed have false instances. For example, let $\varphi$ be
$x \equiv \epsilon \curlyvee \bigvee u\ (x \equiv z\ u),$ which says that $x$ is empty or begins
with $z$:

- The first premise says that $\epsilon$ is empty or begins with $z,$ which is true.
- The second premise says in particular that for every symbol $z$ and every string $x,$ the string
  $z\ x$ is empty or begins with $z,$ which is true.
- The conclusion says that every string is empty or begins with $z.$ In the closure, this is said
  for every string $z.$ It is false: if $z$ consists of one symbol, then a string that consists of
  another symbol does not begin with $z.$

**Induction outside and inside.** Induction on the length (§0.1.2.3) proves statements about strings
of signs from the outside. SI has the same purpose inside: with it, a proof in a meta-level theory
shows that a formula is true for every string.

### 0.4.3 The axioms for cond

The axioms for $\mathsf{cond}$ say what this mark means. It is used where a value depends on whether
two strings are the same, for example in §0.7.5.3.

| Label | Axiom schema |
|---|---|
| Ca | $x \equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv u$ |
| Cb | $x \not\equiv y \Rightarrow \mathsf{cond}(x, y, u, v) \equiv v$ |

**All axioms.** The axioms of $\mathbf M$ and of each of its extensions are the closures of all
instances of the schemas in the two tables, and nothing else. In an extension, the letters can also
stand for terms and formulas with the marks that its definitions add. In particular, SI has
instances for all formulas $\varphi$ with these marks. So an extension has more axioms than
$\mathbf M.$

## 0.5 Definitions and extensions

This section has three parts: *Definitions and extensions in general* (§0.5.1), *Inductive
definitions* (§0.5.2), and *Function definitions* (§0.5.3).

The theory $\mathbf M$ is extended by definitions, which introduce further marks. There are two
kinds of definitions:

| Definition | New marks | What the stipulations say |
|---|---|---|
| *Inductive definition* (Definition 0.5) | class marks and constants | which strings belong to the new classes, and that the new constants denote symbols that no other constant denotes |
| *Function definition* (§0.5.3) | function marks | which values the new functions have |

### 0.5.1 Definitions and extensions in general

**What a definition is.** A definition introduces new marks, and gives the stipulations that say
what these marks mean. Only definitions as described in §0.5.2 and §0.5.3 are allowed. These
subsections say what must be given for a definition, and which stipulations it then has.

**The tables of stipulations.** The stipulations are set out in tables, in the same way as the
axioms (§0.4): each row contains one or more schemas, and the closure of each instance is a
stipulation. A row has a label, by which proofs refer to it. There are two kinds of tables:

- The tables of a particular definition, such as that in §0.5.2.3, contain only letters for
  variables.
- The general tables in §0.5.2 and §0.5.3 also contain letters for marks, terms and formulas, such
  as $c$ and $e.$ For a particular definition, these letters stand for the marks, terms and formulas
  that are given for it.

**Definition 0.4 (extension).** An extension of $\mathbf M$ is $\mathbf M$ together with a finite
list of definitions $D_1, \dots, D_k.$ We write $\mathbf M(D_1, \dots, D_k)$ for it. This is defined
by recursion on $k$ (§0.1.2.1):

- If $k$ is 0, the extension is $\mathbf M$ itself. So what is said of every extension is also said
  of $\mathbf M.$
- $\mathbf M(D_1, \dots, D_{k+1})$ is $\mathbf M(D_1, \dots, D_k)$ with the new marks and the
  stipulations of $D_{k+1},$ and with the further axioms that the new marks give (§0.4.3). The marks
  of $\mathbf M(D_1, \dots, D_k)$ are called the ***earlier marks*** for $D_{k+1}.$ The new marks
  must be different from the earlier marks, and from each other. The stipulations contain no other
  marks than these two kinds.

The definitions of an extension have an order, because a definition can only use marks that have
been introduced before it.

**Using the results of earlier chapters.** Every theorem of $\mathbf M(D_1, \dots, D_k)$ is also a
theorem of $\mathbf M(D_1, \dots, D_k, D_{k+1})$ (Lemma 0.19). So if the list of definitions of a
later chapter begins with the whole list of an earlier one, all theorems of the earlier chapter can
be used.

**Axioms and stipulations.** In proofs, axioms and defining stipulations are used in the same way.
But they serve different purposes:

- The fundamental axioms state facts about strings. They are true because of what strings are.
- The defining stipulations say what the new marks mean. They are true because the new marks are
  given a meaning for which they are true. The axioms Ca and Cb do the same for $\mathsf{cond},$ but
  are counted as axioms, because $\mathsf{cond}$ is a mark of $\mathbf M$ and of every extension.

**There is exactly one such meaning.** Not every formula can be made true by giving a meaning to
marks. For example, no meaning of a class mark $P$ makes
$P(\epsilon) \curlywedge \sim\negthinspace P(\epsilon)$ true. Definitions as described in §0.5.2 and
§0.5.3 do not have this problem. Let the following be given:

- The marks $\epsilon,$ $\ast,$ $\mathsf{cond}$ and $\mathsf{Sym}$ denote what §0.2.1.2 says.
- Each new constant of the extension denotes a symbol, and different new constants denote different
  symbols.

Then there is exactly one way to choose a class for each new class mark, and a function for each new
function mark, for which all stipulations of the extension are true. This is shown in Part II, which
also says exactly what it is for a formula to be true (Theorem 0.26).

**Object-level systems.** Later chapters introduce each object-level system by definitions, for
example of its formulas and its derivations.

- If the system has axioms of its own, these are strings, and part of what is defined. They are
  neither axioms nor defining stipulations of the extension.
- The extension has no axioms about the system. Its new axioms are only the instances of the axiom
  schemas for terms and formulas with the new marks. They are true whatever these marks denote
  (§0.11.3).

### 0.5.2 Inductive definitions

This subsection has four parts: *Constructors and signatures* (§0.5.2.1), *The defining
stipulations* (§0.5.2.2), *The natural numbers* (§0.5.2.3), and *Example: formulas of a small logic*
(§0.5.2.4).

An *inductive definition* (Definition 0.5) introduces new class marks, and says which strings belong
to the classes that they denote. It gives ways of forming a string of a class from shorter strings:
a symbol is written first, and then the shorter strings. A string belongs to the class exactly if it
can be formed in one of these ways.

#### 0.5.2.1 Constructors and signatures

**Definition 0.5 (inductive definition, constructor, signature).** An ***inductive definition***
introduces:

- new class marks $P_1, \dots, P_r;$
- new constants $c_1, \dots, c_q,$ called its ***constructors***;
- for each constructor $c,$ a ***signature*** $c : Q_1 \times \dots \times Q_k \to P$:
  - $Q_1 \times \dots \times Q_k$ is the list $Q_1, \dots, Q_k$ with $\times$ in place of the
    commas. Each $Q_j$ is one of $P_1, \dots, P_r$ or an earlier class mark, such as $\mathsf{Sym}.$
    - $P$ is one of $P_1, \dots, P_r.$ We say that $c$ is a constructor *for* $P.$
  - The signature says: if $Q_1(x_1), \dots, Q_k(x_k),$ then $P(c\ x_1 \cdots x_k).$ So $c$ forms a
    string of the class of $P$ from strings $x_1, \dots, x_k,$ where each $x_j$ belongs to the class
    of $Q_j.$
  - If $k$ is 0, the signature is written $c : P,$ and says $P(c).$

Here, the class of $P$ is short for the class that $P$ denotes. For each of $P_1, \dots, P_r,$ there
must be at least one constructor (§0.5.2.2 says why).

A signature is not a formula, but belongs to this description, and so do the signs $:,$ $\times$ and
$\to$ in it. Later chapters also use a sign $\to$ as a symbol, in object-level formulas. It is
always clear from the place which of the two is meant.

**Example.** The definition of the natural numbers (§0.5.2.3) has one class mark, $\mathsf N,$ and
two constructors, with the signatures $\mathsf 0 : \mathsf N$ and
$\mathsf S : \mathsf N \to \mathsf N.$ The first says that $\mathsf 0$ belongs to the class of
$\mathsf N.$ The second says that $\mathsf S\ x_1$ belongs to it if $x_1$ does.

#### 0.5.2.2 The defining stipulations

For each constructor $c : Q_1 \times \dots \times Q_k \to P,$ let $\alpha_c$ be the formula

$$\bigvee x_1 \cdots \bigvee x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge y \equiv c\ x_1 \cdots x_k)$$

It says that $y$ is formed by $c$ from strings of the classes that the signature names. The variable
$y$ is free in $\alpha_c.$ If $k$ is 0, $\alpha_c$ is $y \equiv c,$ by §0.2.5. An inductive
definition has the following defining stipulations:

| Label | One for each | Stipulation | Meaning |
|---|---|---|---|
| Constant | constructor $c$ | $\mathsf{Sym}(c)$ | $c$ denotes a symbol. |
| Difference | constructor $c,$ and constant $d$ other than $\epsilon$ that is an earlier one or comes before $c$ in the list $c_1, \dots, c_q$ | $d \not\equiv c$ | $c$ denotes another symbol than $d.$ |
| Formation | constructor $c : Q_1 \times \dots \times Q_k \to P$ | $Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow P(c\ x_1 \cdots x_k)$ | What $c$ forms as its signature says belongs to the class of $P.$ |
| Exhaustion | class mark $P$ among $P_1, \dots, P_r,$ where $d_1, \dots, d_l$ are the constructors for $P,$ in the order of the list $c_1, \dots, c_q$ | $P(y) \Rightarrow \alpha_{d_1} \curlyvee \dots \curlyvee \alpha_{d_l}$ | Every string of the class of $P$ is formed by one of the constructors for $P.$ |

For a constructor $c : P,$ Formation is $P(c),$ because the list of premises is empty (§0.2.5).

**Example.** For the signatures $\mathsf 0 : \mathsf N$ and $\mathsf S : \mathsf N \to \mathsf N$ of
§0.5.2.1, $\alpha_{\mathsf 0}$ is $y \equiv \mathsf 0,$ and $\alpha_{\mathsf S}$ is
$\bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf S\ x_1).$ So Exhaustion for $\mathsf N$
is
$\mathsf N(y) \Rightarrow y \equiv \mathsf 0 \curlyvee \bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf S\ x_1).$

**Why there must be a constructor for each class mark.** Without one, the list
$\alpha_{d_1}, \dots, \alpha_{d_l}$ in Exhaustion would be empty, and §0.2.5 does not say what
$\curlyvee$ stands for then.

**Why the classes are determined.** By Formation and Exhaustion, a string $y$ belongs to the class
of $P_i$ if and only if there are a constructor $c : Q_1 \times \dots \times Q_k \to P_i$ and
strings $x_1, \dots, x_k$ such that:

- $y$ is $c\ x_1 \cdots x_k;$
- each $x_j$ belongs to the class of $Q_j.$

By Constant, $c$ denotes a symbol. So each $x_j$ is shorter than $y,$ and this is a definition of
the properties of belonging to the classes of $P_1, \dots, P_r,$ all together, by recursion on the
length (§0.1.2.3). For example, if $c : P \to P$ is the only constructor for $P,$ the class of $P$
is empty: a shortest string in it would be $c\ x_1$ for a shorter string $x_1$ in it.

#### 0.5.2.3 The natural numbers

The first definition with which we extend $\mathbf M$ is an inductive definition, called
$D_{\mathsf N}.$ It has the class mark $\mathsf N$ and the constructors $\mathsf 0 : \mathsf N$ and
$\mathsf S : \mathsf N \to \mathsf N.$

**Two kinds of natural numbers.** The strings in the class of $\mathsf N$ are also called natural
numbers. They must not be confused with the natural numbers of §0.1.1, with which we count when we
describe the meta-level theories from the outside. Statements of theorems, and formulas read in
words, are about strings, and so mean the strings of the class of $\mathsf N.$ Lengths, indices and
numbers of steps are natural numbers of §0.1.1.

**Stipulations of** $D_{\mathsf N}$ (natural numbers), added to $\mathbf M$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constant | $\mathsf{Sym}(\mathsf 0),$ $\mathsf{Sym}(\mathsf S)$ | $\mathsf 0$ and $\mathsf S$ denote symbols. |
| Difference | $\mathsf 0 \not\equiv \mathsf S$ | These symbols are different. |
| Formation for $\mathsf 0$ | $\mathsf N(\mathsf 0)$ | $\mathsf 0$ is a natural number. |
| Formation for $\mathsf S$ | $\mathsf N(x_1) \Rightarrow \mathsf N(\mathsf S\ x_1)$ | If $x_1$ is a natural number, then so is $\mathsf S\ x_1.$ |
| Exhaustion | $\mathsf N(y) \Rightarrow y \equiv \mathsf 0 \curlyvee \bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf S\ x_1)$ | Every natural number is $\mathsf 0,$ or $\mathsf S\ x_1$ for a natural number $x_1.$ |

Here $\mathsf S\ x_1$ is the concatenation of $\mathsf S$ and $x_1$ (§0.2.4), that is, the string
$x_1$ with the symbol $\mathsf S$ in front. By Formation, $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and
$\mathsf S\ (\mathsf S\ \mathsf 0)$ are natural numbers.

**Leaving out parentheses.** By §0.2.4, $\mathsf S\ \mathsf S\ \mathsf 0$ stands for
$(\mathsf S\ \mathsf S)\ \mathsf 0.$ This is another term than $\mathsf S\ (\mathsf S\ \mathsf 0),$
but it denotes the same string:
$\mathsf S\ \mathsf S\ \mathsf 0 \equiv \mathsf S\ (\mathsf S\ \mathsf 0)$ is an instance of S1a. In
the same way, all terms that differ only in the grouping of a concatenation denote the same string
(Lemma 0.5). So we usually write the term without parentheses.

**Which string represents which number.** The strings $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and
$\mathsf S\ \mathsf S\ \mathsf 0$ ***represent*** the numbers 0, 1 and 2 of §0.1.1. In general, the
string that represents the number $k$ consists of $k$ symbols $\mathsf S$ and then the symbol
$\mathsf 0.$ With one more $\mathsf S$ in front, we get the string that represents $k + 1.$

**Only these strings.** The class of $\mathsf N$ consists of the strings that represent numbers, and
of no others:

- *Each of them belongs to the class.* We show this by induction on $k$ (§0.1.2.1). The string
  $\mathsf 0,$ which represents 0, belongs to the class by Formation for $\mathsf 0.$ If the string
  that represents $k$ belongs to it, then so does the one that represents $k + 1,$ by Formation for
  $\mathsf S.$
- *No other string belongs to the class.* We show by induction on the length (§0.1.2.3) that every
  string of the class represents a number. By Exhaustion, such a string is $\mathsf 0,$ which
  represents 0, or $\mathsf S\ x_1$ for a string $x_1$ of the class. Then $x_1$ is shorter, and so
  represents a number $k$ by the induction hypothesis. Hence $\mathsf S\ x_1$ represents $k + 1.$

**Induction on natural numbers.** To prove inside that a formula $\varphi$ is true for every natural number $n,$
it is enough to prove that it is true for $\mathsf 0,$ and that if it is true for a natural number
$n,$ then it is true for $\mathsf S\ n.$ This is not a stipulation, but is proved from string
induction (Theorem 0.17, part 1).

#### 0.5.2.4 Example: formulas of a small logic

The formulas of a small object-level logic are to be built in two ways:

- An ***atomic formula*** is built from a natural number. It stands for a statement that this logic
  does not analyze further. The number tells the atomic formulas apart.
- An ***implication*** is built from two formulas of this logic. It is read "*if* the first, *then*
  the second".

These object-level formulas are strings, unlike the formulas of $\mathbf M$ and its extensions.

The definition $D_{\mathsf{Form}}$ has the class mark $\mathsf{Form}$ and one constructor for each
way (Definition 0.5):

- $\mathsf p : \mathsf N \to \mathsf{Form}$ builds the atomic formula $\mathsf p\ x_1$ from a
  natural number $x_1;$
- $\mathsf{imp} : \mathsf{Form} \times \mathsf{Form} \to \mathsf{Form}$ builds the implication
  $\mathsf{imp}\ x_1\ x_2$ from object-level formulas $x_1$ and $x_2.$

The constant $\mathsf p$ (sans-serif) must not be confused with the schematic letter $p$ (italic),
which ranges over numbers (§0.2.2).

The definition $D_{\mathsf{Form}}$ gives the extension
$\mathbf M(D_{\mathsf N}, D_{\mathsf{Form}}).$ There is no extension
$\mathbf M(D_{\mathsf{Form}}),$ because $D_{\mathsf{Form}}$ uses the class mark $\mathsf N,$ which
is not a mark of $\mathbf M.$ A definition of $\mathsf{Form}$ that is added to $\mathbf M$ directly
would have to introduce $\mathsf N$ as well.

**Stipulations of** $D_{\mathsf{Form}}$ (formulas of a small logic), added to
$\mathbf M(D_{\mathsf N})$:

| Label | Stipulation | Meaning |
|---|---|---|
| Constant | $\mathsf{Sym}(\mathsf p),$ $\mathsf{Sym}(\mathsf{imp})$ | $\mathsf p$ and $\mathsf{imp}$ denote symbols. |
| Difference | $\mathsf 0 \not\equiv \mathsf p,$ $\mathsf S \not\equiv \mathsf p,$ $\mathsf 0 \not\equiv \mathsf{imp},$ $\mathsf S \not\equiv \mathsf{imp},$ $\mathsf p \not\equiv \mathsf{imp}$ | These symbols are different from each other and from the earlier ones. |
| Formation for $\mathsf p$ | $\mathsf N(x_1) \Rightarrow \mathsf{Form}(\mathsf p\ x_1)$ | If $x_1$ is a natural number, then $\mathsf p\ x_1$ is an object-level formula. |
| Formation for $\mathsf{imp}$ | $\mathsf{Form}(x_1) \curlywedge \mathsf{Form}(x_2) \Rightarrow \mathsf{Form}(\mathsf{imp}\ x_1\ x_2)$ | If $x_1$ and $x_2$ are object-level formulas, then so is $\mathsf{imp}\ x_1\ x_2.$ |
| Exhaustion | $\mathsf{Form}(y) \Rightarrow \bigvee x_1\ (\mathsf N(x_1) \curlywedge y \equiv \mathsf p\ x_1) \curlyvee \bigvee x_1 \bigvee x_2\ (\mathsf{Form}(x_1) \curlywedge \mathsf{Form}(x_2) \curlywedge y \equiv \mathsf{imp}\ x_1\ x_2)$ | Every object-level formula is built as one of the two Formation stipulations says. |

The earlier constants other than $\epsilon$ are $\mathsf 0$ and $\mathsf S,$ from $D_{\mathsf N}.$
So Difference also makes $\mathsf p$ and $\mathsf{imp}$ differ from them. Exhaustion is
$\mathsf{Form}(y) \Rightarrow \alpha_{\mathsf p} \curlyvee \alpha_{\mathsf{imp}}$ (§0.5.2.2).

### 0.5.3 Function definitions

This subsection has nine parts: *The recursion argument, parameters and their classes* (§0.5.3.1),
*Form (a): explicit definition* (§0.5.3.2), *Form (b): recursion on strings* (§0.5.3.3), *Form (c):
structural recursion* (§0.5.3.4), *Addition* (§0.5.3.5), *Length* (§0.5.3.6), *The arithmetical
extension* (§0.5.3.7), *Functions meant for certain classes* (§0.5.3.8), and *Theorems about
functions meant for certain classes* (§0.5.3.9).

A ***function definition*** introduces function marks, and says which values the functions have that
these marks denote. There are three forms: (a) *explicit definition* (§0.5.3.2), (b) *recursion on
strings* (§0.5.3.3), and (c) *structural recursion* (§0.5.3.4). Forms (b) and (c) are the
counterpart, inside the meta-level theories, of the recursion with which we define notations from
the outside (§0.1.2).

#### 0.5.3.1 The recursion argument, parameters and their classes

- Two of the three forms give the value by going through the way in which one of the arguments is
  built. This argument is called the ***recursion argument***. It is always the last one.
- The other arguments of a new function mark are variables $y_1, \dots, y_h,$ called
  ***parameters***. We write $\vec y$ for $y_1, \dots, y_h.$
- A parameter $y$ may be given an earlier class mark $R.$ This is written $y : R,$ and says that the
  function is meant only for arguments in the class of $R.$ A parameter without a class mark may be
  any string. Like $:$ in signatures, $y : R$ belongs to the description.
- $\delta$ is the conjunction of the formulas $R(y),$ one for each parameter $y : R,$ in the order
  of the parameters. It says that all parameters are in their classes. If no parameter has a class
  mark, $\delta$ is left out of the stipulations.
- In each form, the value is $\epsilon$ if $\delta$ is not true.

#### 0.5.3.2 Form (a): explicit definition

An ***explicit definition*** has one new function mark $f,$ of arity $h \ge 1.$ $f(\vec y)$ stands
for $f(y_1, \dots, y_h).$ The term $e$ gives the value of $f(\vec y).$ Its constants and function
marks are earlier ones, and its variables are among $\vec y.$

| Label | Stipulation |
|---|---|
| Explicit | $\delta \Rightarrow f(\vec y) \equiv e$ |
| Outside | $\sim\negthinspace\delta \Rightarrow f(\vec y) \equiv \epsilon$ |

If no parameter has a class mark, Outside is left out, and Explicit covers all arguments.

#### 0.5.3.3 Form (b): recursion on strings

A definition by ***recursion on strings*** has one new function mark $f,$ of arity $h + 1.$ The
recursion argument is $x.$ The notation $f(\vec y, x)$ stands for $f(y_1, \dots, y_h, x),$ and for
$f(x)$ if $h$ is 0.

The terms $e_0$ and $e_1$ give the values of $f(\vec y, \epsilon)$ and $f(\vec y, z\ x).$ They must
satisfy these conditions:

- The variables of $e_0$ are among $\vec y,$ and those of $e_1$ among $\vec y, z, x.$
- The constants and function marks of $e_0$ are earlier ones, and those of $e_1$ are earlier ones
  or $f.$
- The recursion argument of each occurrence of $f$ in $e_1$ is the variable $x$ itself.

A term that begins with $f$ is called a ***recursive call***. For example, if $h$ is 1, then $e_1$
may contain $f(f(y_1, x), x),$ but not $f(y_1, f(y_1, x)).$ The condition on recursive calls makes
sure that the value for $z\ x$ depends only on values for the shorter string $x.$

| Label | Stipulation |
|---|---|
| Empty | $\delta \Rightarrow f(\vec y, \epsilon) \equiv e_0$ |
| Symbol | $\delta \curlywedge \mathsf{Sym}(z) \Rightarrow f(\vec y, z\ x) \equiv e_1$ |
| Outside | $\sim\negthinspace\delta \Rightarrow f(\vec y, x) \equiv \epsilon$ |

If no parameter has a class mark, Outside is left out. Empty and Symbol then cover all arguments,
since every string is $\epsilon$ or begins with a symbol (Theorem 0.8).

#### 0.5.3.4 Form (c): structural recursion

A definition by ***structural recursion*** is made for the class marks $P_1, \dots, P_r$ of one
earlier inductive definition. It has a new function mark $f_i$ for some of the class marks $P_i,$ at
least one, and different function marks for different class marks. Each $f_i$ has its own parameters
$\vec y,$ a list of $h_i$ variables, and its own $\delta_i,$ formed from them as in §0.5.3.1. The
arity of $f_i$ is $h_i + 1.$ The recursion argument is $x,$ and $f_i$ is meant for recursion
arguments in the class that $P_i$ denotes. The notation $f_i(\vec y, x)$ stands for
$f_i(y_1, \dots, y_{h_i}, x),$ and for $f_i(x)$ if $h_i$ is 0.

For each constructor $c : Q_1 \times \dots \times Q_k \to P_i,$ the term $e_c$ gives the value of
$f_i(\vec y, c\ x_1 \cdots x_k).$ It must satisfy these conditions:

- Its variables are among $\vec y, x_1, \dots, x_k,$ where $\vec y$ are the parameters of $f_i.$
- Its constants and function marks are earlier ones or new function marks $f_l.$
- The recursion argument of each occurrence of a new function mark $f_l$ is the variable $x_j$
  itself, for some $j$ such that $Q_j$ is $P_l.$

As in form (b), a term that begins with a new function mark is called a recursive call.

| Label | One for each | Stipulation |
|---|---|---|
| Constructor | new function mark $f_i$ and constructor $c : Q_1 \times \dots \times Q_k \to P_i$ | $\delta_i \curlywedge Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \Rightarrow f_i(\vec y, c\ x_1 \cdots x_k) \equiv e_c$ |
| Outside | new function mark $f_i$ | $\sim\negthinspace(\delta_i \curlywedge P_i(x)) \Rightarrow f_i(\vec y, x) \equiv \epsilon$ |

If $k$ is 0, the Constructor stipulation is $\delta_i \Rightarrow f_i(\vec y, c) \equiv e_c.$ If no
parameter of $f_i$ has a class mark, $\delta_i$ is left out. Outside remains, with the condition
$\sim\negthinspace P_i(x).$

#### 0.5.3.5 Addition

- *Purpose.* For natural numbers $m$ and $n,$ the value is their sum. The function mark $+$ has
  arity 2.
- *Notation.* $(s + t)$ stands for $+(s, t).$ Parentheses are omitted as in §0.2.4, where $+$ stands
  between concatenation and $\equiv.$ So $s\ t + e$ is $((s\ t) + e),$ and not $(s\ (t + e)).$ As
  for concatenation, $t_1 + t_2 + t_3$ stands for $(t_1 + t_2) + t_3.$
- *Idea.* Follow the way in which $n$ is built as a natural number:
  - if $n$ is $\mathsf 0,$ the value is $m;$
  - if $n$ is $\mathsf S\ n'$ for a natural number $n',$ the value is $m + n'$ with $\mathsf S$ in
    front.

  The variables range over all strings, so the definition must also say what the value is if one of
  the arguments is not a natural number. It is then $\epsilon.$
- *Form.* Structural recursion (form (c)) for $\mathsf N,$ with the parameter $m : \mathsf N$ and
  the recursion argument $n.$
- *Stipulations.*

  **Stipulations of** $D_+$ (addition), added to $\mathbf M(D_{\mathsf N})$:

  | Label | Stipulation | Meaning |
  |---|---|---|
  | Constructor for $\mathsf 0$ | $\mathsf N(m) \Rightarrow m + \mathsf 0 \equiv m$ | If $m$ is a natural number, the value for $m$ and $\mathsf 0$ is $m.$ |
  | Constructor for $\mathsf S$ | $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow m + \mathsf S\ n \equiv \mathsf S\ (m + n)$ | If $m$ and $n$ are natural numbers, the value for $m$ and $\mathsf S\ n$ is the value for $m$ and $n,$ with $\mathsf S$ in front. |
  | Outside | $\sim\negthinspace(\mathsf N(m) \curlywedge \mathsf N(n)) \Rightarrow m + n \equiv \epsilon$ | If $m$ and $n$ are not both natural numbers, the value is $\epsilon.$ |

- *Example.* $\mathsf S\ \mathsf 0 + \mathsf S\ \mathsf 0,$ where $\mathsf 0$ and
  $\mathsf S\ \mathsf 0$ are natural numbers by Formation. A row that begins with $\equiv$ gives a
  term that is equal to the one in the row above it, by the stipulation named and Substitutivity:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf S\ \mathsf 0 + \mathsf S\ \mathsf 0$ | |
  | $\equiv \mathsf S\ (\mathsf S\ \mathsf 0 + \mathsf 0)$ | Constructor for $\mathsf S,$ with $\mathsf S\ \mathsf 0$ for $m$ and $\mathsf 0$ for $n$ |
  | $\equiv \mathsf S\ \mathsf S\ \mathsf 0$ | Constructor for $\mathsf 0,$ with $\mathsf S\ \mathsf 0$ for $m;$ then S1a, since this gives $\mathsf S\ (\mathsf S\ \mathsf 0)$ |

The result is the extension $\mathbf M(D_{\mathsf N}, D_+).$ Addition uses the marks for the natural
numbers, so its definition comes later in the list than $D_{\mathsf N}.$

#### 0.5.3.6 Length

- *Purpose.* $\mathsf{len}(x)$ is the string that represents the length of $x$ (§0.5.2.3). The
  function mark $\mathsf{len}$ has arity 1.
- *Idea.* Follow the way in which any string is built:
  - if it is empty, the value is $\mathsf 0;$
  - if it is a string $x$ with a symbol $z$ in front, the value is that for $x,$ with $\mathsf S$ in
    front.
- *Form.* Recursion on strings (form (b)), with no parameters.
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{len}}$ (length), added to $\mathbf M(D_{\mathsf N}, D_+)$:

  | Label | Stipulation | Meaning |
  |---|---|---|
  | Empty | $\mathsf{len}(\epsilon) \equiv \mathsf 0$ | The empty string has length $\mathsf 0.$ |
  | Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ | A symbol in front of $x$ increases the length by one. |

- *Example.* The string $\mathsf S\ \mathsf 0$ consists of two symbols, by Constant:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf{len}(\mathsf S\ \mathsf 0)$ | |
  | $\equiv \mathsf S\ \mathsf{len}(\mathsf 0)$ | Symbol, with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |
  | $\equiv \mathsf S\ \mathsf S\ \mathsf{len}(\epsilon)$ | Symbol, with $\mathsf 0$ for $z$ and $\epsilon$ for $x,$ since $\mathsf 0 \equiv \mathsf 0\ \epsilon$ (Theorem 0.7); then S1a, since this gives $\mathsf S\ (\mathsf S\ \mathsf{len}(\epsilon))$ |
  | $\equiv \mathsf S\ \mathsf S\ \mathsf 0$ | Empty |

The stipulations leave only one possible meaning for $+$ and for $\mathsf{len}$ (Theorem 0.26). The
value of $\mathsf{len}(x)$ is the string that represents the length of $x.$

#### 0.5.3.7 The arithmetical extension

**Definition 0.6 (arithmetical extension).** The extension
$\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}})$ is called the ***arithmetical extension***.

All extensions that are used in later chapters begin with these three definitions.

#### 0.5.3.8 Functions meant for certain classes

Many functions are meant only for strings of certain classes, as addition is for natural numbers.
But the variables range over all strings. So the defining stipulations also say what the value is if
an argument is outside its class. It is then $\epsilon.$

**The value** $\epsilon$ **is passed on.** No class of an inductive definition contains $\epsilon,$
and neither does the class of symbols: $\sim\negthinspace P(\epsilon)$ is a theorem for each of
these class marks $P$ (Lemma 0.11).

**What follows for functions.** If $\epsilon$ is in turn the argument of a function that is meant
only for such a class, the value is $\epsilon$ again. For example,
$(\mathsf 0 + \epsilon) + \mathsf S\ \mathsf 0 \equiv \epsilon$: by Outside,
$\mathsf 0 + \epsilon \equiv \epsilon,$ and then $\epsilon + \mathsf S\ \mathsf 0 \equiv \epsilon.$

**The string** $\mathsf S$ **is not a natural number.** By Exhaustion, it would be $\mathsf 0,$
which Difference excludes, or $\mathsf S\ x_1$ for a natural number $x_1.$ Since
$\mathsf S \equiv \mathsf S\ \epsilon$ (Theorem 0.7), S2 would then give $x_1 \equiv \epsilon,$ but
$\epsilon$ is not a natural number (Lemma 0.11).

**The value** $\epsilon$ **does not show whether a string belongs to a class.**

- A value other than $\epsilon$ need not belong to the class that one expects. One could expect that
  $\mathsf S\ t$ is a natural number whenever it is not $\epsilon.$ But $\ast$ is meant for all
  strings, and does not pass $\epsilon$ on. So $\mathsf S\ \epsilon,$ short for
  $\ast(\mathsf S, \epsilon),$ is $\mathsf S.$ This is not $\epsilon,$ and it is not a natural
  number, as just shown. The mark $\mathsf{cond}$ does not pass $\epsilon$ on either.
- The value $\epsilon$ can occur for arguments inside the class. Nothing prevents a function from
  having the value $\epsilon$ for some of them.
- So to say that a string is in a class, or outside it, we write $P(t)$ or $\sim\negthinspace P(t),$
  and never $f(t) \not\equiv \epsilon$ or $f(t) \equiv \epsilon.$

#### 0.5.3.9 Theorems about functions meant for certain classes

A theorem about such a function states the classes of its variables, unless it is true for all
strings. For example:

$$\bigwedge n : \mathsf N\ \ \mathsf 0 + n \equiv n$$

This is not true for all strings: $\mathsf S$ is not a natural number (§0.5.3.8), so
$\mathsf 0 + \mathsf S \equiv \epsilon$ by Outside, and $\epsilon$ is not $\mathsf S.$

**Laws for all strings.** Some laws, however, hold for all strings, because $\epsilon$ is passed on.
For example, $(x + m) + n \equiv x + (m + n)$ is true for all strings. If $x,$ $m$ or $n$ is not a
natural number, both sides are $\epsilon.$ If all three are, the formula is proved by induction on
$n$ (Theorem 0.17, parts 1 and 4). So a proof for all strings has to distinguish whether each of
them is a natural number. This is allowed (§0.6.1.8), because
$\mathsf N(x) \curlyvee \sim\negthinspace\mathsf N(x)$ is a theorem (Lemma 0.18).

**The class of the values.** The defining stipulations of a function definition do not say to which
class the values of the function belong. Where we need this, we prove it as a theorem. For example,
the sum of two natural numbers is a natural number (Theorem 0.17, part 4):

$$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ \mathsf N(m + n)$$

## 0.6 Proofs in English

This section has two parts: *Statements and proofs* (§0.6.1) and *Schemas and their proofs*
(§0.6.2).

From here on, and in all later chapters, theorems about strings and their proofs are written in
English mixed with formulas. This is only a more readable way to write formulas and proofs of an
extension of $\mathbf M.$

### 0.6.1 Statements and proofs

This subsection has nine parts: *Statements* (§0.6.1.1), *English phrases and rules* (§0.6.1.2),
*The layout of a proof* (§0.6.1.3), *Chains* (§0.6.1.4), *Regrouping and renaming* (§0.6.1.5),
*Routine steps* (§0.6.1.6), *Example: no natural number is empty* (§0.6.1.7), *What needs a
justification* (§0.6.1.8), and *Example: three negations* (§0.6.1.9).

#### 0.6.1.1 Statements

Every statement about strings stands for a formula, according to the table in §0.2.3. In addition,
"*not*" stands for $\sim,$ and "*if and only if*" for $\Leftrightarrow.$ That $x$ is a symbol means
$\mathsf{Sym}(x),$ and that $x$ is a natural number means $\mathsf N(x).$ That $\varphi$ is true for
$t$ means $\varphi[t/x],$ if $\varphi$ is a statement about $x$ (§0.4.2).

#### 0.6.1.2 English phrases and rules

The steps of a proof stand for applications of the rules of §0.3, as the table shows. In a proof by
string induction, the assumption that $\varphi$ is true for $x$ is the induction hypothesis, as in
§0.1.2.

| In English | Rule |
|---|---|
| Suppose $\varphi.$ Then $\psi.$ | $\Rightarrow$ introduction |
| Let $x$ be any string. Then $\varphi.$ | $\bigwedge$ introduction |
| There is an $x$ such that $\varphi.$ Take such an $x.$ | $\bigvee$ elimination |
| Either $\varphi$ or $\psi.$ In the first case, $\chi.$ In the second case, $\chi.$ So $\chi.$ | $\curlyvee$ elimination |
| This is absurd. So this case does not occur. | $\sharp$ elimination |
| By string induction on $x$ | SI, with the statement to be proved as $\varphi$ |

**Variables and assumptions in a proof.** A variable such as $x$ does not stand for a particular
string in a proof. It is a variable that is free in some of the formulas of the proof. At each
point, some assumptions are ***in force***. A step that states a formula $\varphi$ at that point
says that $\Gamma \vdash \varphi$ holds, where $\Gamma$ is the list of these assumptions.

- "Suppose $\varphi$" adds the formula $\varphi$ to the assumptions, as a ***supposition***. The
  supposition ends when $\Rightarrow$ introduction is used.
- "Case $\varphi$" adds the formula $\varphi,$ which is one of the two formulas joined by
  $\curlyvee.$ The assumption ends when $\curlyvee$ elimination closes the cases.
- "There is an $x$ such that $\varphi.$ Take such an $x$" adds the formula $\varphi$ to the
  assumptions. The assumption ends when $\bigvee$ elimination is used. The rule requires that $x$
  not be free in the other assumptions in force, so we take a variable for which this is so.
- A case can itself say that there is an $x$ such that $\varphi.$ If we then take such an $x,$ both
  formulas are added, and "the case" refers to either of them.
- "Let $x$ be any string" adds no assumption. It announces that the proof will end with
  $\bigwedge$ introduction for $x.$ That rule requires that $x$ not be free in the assumptions in
  force when it is used (§0.3.1).
- "A symbol $x$" means a variable $x$ for which $\mathsf{Sym}(x)$ is in force.

#### 0.6.1.3 The layout of a proof

A proof begins with an italic label, such as *Proof.*, and ends with ∎. In between is a numbered
list of steps.

- Each step states one formula, in English or in symbols, and gives its justification in brackets. A
  step that only supposes something, opens a case, or begins with "let" has no justification.
- A justification is one of these:
  - a rule of §0.3, or a derived rule (§0.3.2);
  - the label of an axiom or stipulation;
  - a theorem or lemma, or an example that has been proved;
  - the numbers of earlier steps, or an assumption in force, such as "the case".
- Each bracket names the rule of one step. One step may apply the same rule several times in a row.
  The bracket then says how often, as in [by $\bigwedge$ introduction, twice].
- A justification that would begin with a formula begins with "by", as in [by $\Rightarrow$
  introduction].
- An axiom or stipulation used with particular terms says which, as in [S3, with $\mathsf S$ for $x$
  and $y$ for $u$].
- A case opens an indented sub-list, numbered 3.1, 3.2, and so on. So do the parts of a proof by
  induction.
- A supposition, "let $x$ be any string" or "take such a $y$" at the beginning of a proof or of a
  sub-list stays on the level of the steps that follow it. Several of them may stand there, one
  after another. One that comes later opens an indented sub-list of its own.
- The step that ends a case, or one of these, names the rule that the table of §0.6.1.2 gives for
  it.
- A theorem that is stated with free variables is the closure of the formula shown (§0.4). So its
  proof ends with the closure. This is the result of $\bigwedge$ introduction for these variables,
  or of SI, whose conclusion begins with $\bigwedge x.$ The quantifiers may stand in another order
  than in the closure, because the two formulas can be proved from each other (Lemma 0.4).
- Each case of a $\curlyvee$ elimination ends with the formula to be proved. The step that closes
  the cases cites $\curlyvee$ elimination, the formula with $\curlyvee$ on which it is used, and the
  last step of each case.
- Where an $x$ has been taken, the last step of the sub-list states the formula proved there again,
  and cites $\bigvee$ elimination. It says that $x$ is not free in this formula, as the rule
  requires.
- A proof by induction has a part *Base* and a part *Step*, and ends with the step that applies the
  induction axiom or theorem.

#### 0.6.1.4 Chains

Several steps may share one numbered line, as a ***chain***: $\varphi$ [rule], so $\psi$ [rule], so
$\chi$ [rule]. Each step of a chain still has its own bracket. A chain is allowed under these
conditions:

- each step, after the first, uses the step just before it;
- apart from that, a step uses only axioms and stipulations, the assumptions in force, and results
  that have been proved, never another numbered step;
- no step of the chain begins or ends a supposition or a case.

A chain is only a shorter way of writing steps. To write it out, start a new numbered step at each
"so", and cite the step it uses by its number. For example, suppose that $\mathsf 0 \equiv \epsilon$
is in force, as supposition 3.1 of a proof. Then the chain

> $\mathsf{Sym}(\mathsf 0)$ [Constant], so $\mathsf{Sym}(\epsilon)$ [Substitutivity, with the supposition 3.1], so $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$],

stands for these three steps:

> 1. $\mathsf{Sym}(\mathsf 0)$ [Constant].
> 2. $\mathsf{Sym}(\epsilon)$ [Substitutivity, from step 1 and the supposition 3.1].
> 3. $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u,$ from step 2].

#### 0.6.1.5 Regrouping and renaming

Two lemmas are used so often that the steps that they justify have names. To change the grouping of
a concatenation is called ***regrouping***, and rests on S1a and Lemma 0.5, which may be used
several times. To change the variable of the quantifier with which a formula begins is called
***renaming***, and rests on Lemma 0.6.

**Lemma 0.5 (regrouping).**

*Letters:* $k \ge 2,$ a number; $x_1, \dots, x_k,$ variables.

*Instance for* $k = 3$: $x_1\ x_2\ x_3 \equiv x_1\ (x_2\ x_3).$ The left side is $(x_1\ x_2)\ x_3$
(§0.2.4), so this is S1a with other variables.

*Statement:* for every number $k \ge 2,$ the formula

$$x_1 \cdots x_k \equiv x_1\ (x_2 \cdots x_k)$$

is a theorem of $\mathbf M$ and of each of its extensions. The same holds with other letters, and
for lists that begin at another position. By $\bigwedge$ elimination, it also holds with terms in
place of the variables, as in $c\ x_1\ x_2 \equiv c\ (x_1\ x_2)$ for a constant $c.$

*Proof.* By induction on $k$ (§0.1). This proof is from the outside: for each $k,$ it gives a
proof in $\mathbf M$ and in each of its extensions.

1. *Base:* $k$ is 2.
   1. $x_1\ x_2 \equiv x_1\ x_2$ [Reflexivity]. This is the formula for $k = 2.$
2. *Step.*
   1. The induction hypothesis is that the formula can be proved for $k.$ By §0.2.5, its left side for $k + 1$ is $(x_1 \cdots x_k)\ x_{k+1},$ and its right side is $x_1\ ((x_2 \cdots x_k)\ x_{k+1}).$
   2. $(x_1 \cdots x_k)\ x_{k+1} \equiv (x_1 \cdots x_k)\ x_{k+1}$ [Reflexivity], so $(x_1 \cdots x_k)\ x_{k+1} \equiv (x_1\ (x_2 \cdots x_k))\ x_{k+1}$ [Substitutivity, with the induction hypothesis].
   3. $(x_1\ (x_2 \cdots x_k))\ x_{k+1} \equiv x_1\ ((x_2 \cdots x_k)\ x_{k+1})$ [S1a, with $x_1,$ $x_2 \cdots x_k$ and $x_{k+1}$ for $x,$ $y$ and $z$].
   4. $(x_1 \cdots x_k)\ x_{k+1} \equiv x_1\ ((x_2 \cdots x_k)\ x_{k+1})$ [Transitivity, from 2.2 and 2.3]. This is the formula for $k + 1.$
3. The formula can be proved for every $k \ge 2$ [by induction on $k,$ from 1.1 and 2.4].
4. Its closure [by $\bigwedge$ introduction, once for each variable. No assumption is left]. ∎

**Lemma 0.6 (renaming bound variables).**

*Letters:* $\varphi,$ a formula; $x,$ a variable; $z,$ a variable that does not occur in $\varphi.$

*Instance:* let $\varphi$ be $\mathsf{Sym}(\mathsf v_0),$ $x$ be $\mathsf v_0,$ and $z$ be
$\mathsf v_1.$ Then $\bigwedge \mathsf v_0\ \mathsf{Sym}(\mathsf v_0)$ and
$\bigwedge \mathsf v_1\ \mathsf{Sym}(\mathsf v_1)$ can be proved from each other, and so can
$\bigvee \mathsf v_0\ \mathsf{Sym}(\mathsf v_0)$ and
$\bigvee \mathsf v_1\ \mathsf{Sym}(\mathsf v_1).$

*Statement:* let $z$ be a variable that does not occur in $\varphi.$ Then, in $\mathbf M$ and in
each of its extensions, $\bigwedge x\ \varphi$ and $\bigwedge z\ \varphi[z/x]$ can be proved from
each other, and so can $\bigvee x\ \varphi$ and $\bigvee z\ \varphi[z/x].$

*Proof.* For each direction, we suppose the first formula and prove the second. The supposition is
not ended, because the lemma says what can be proved from it. We use Lemma 0.2, part 2:
$\varphi[z/x][x/z]$ is $\varphi.$ We also use that $x$ is not free in $\varphi[z/x],$ since every
free $x$ of $\varphi$ has been replaced by $z.$

1. From $\bigwedge x\ \varphi$ to $\bigwedge z\ \varphi[z/x].$
   1. Suppose $\bigwedge x\ \varphi.$
   2. $\varphi[z/x]$ [by $\bigwedge$ elimination, with $z$ for $x,$ from the supposition 1.1], so $\bigwedge z\ \varphi[z/x]$ [by $\bigwedge$ introduction. The variable $z$ is not free in the supposition 1.1, since it does not occur in $\varphi$].
2. From $\bigwedge z\ \varphi[z/x]$ to $\bigwedge x\ \varphi.$
   1. Suppose $\bigwedge z\ \varphi[z/x].$
   2. $\varphi[z/x][x/z],$ which is $\varphi$ [by $\bigwedge$ elimination, with $x$ for $z,$ and Lemma 0.2, from the supposition 2.1], so $\bigwedge x\ \varphi$ [by $\bigwedge$ introduction. The variable $x$ is not free in the supposition 2.1].
3. From $\bigvee x\ \varphi$ to $\bigvee z\ \varphi[z/x].$
   1. Suppose $\bigvee x\ \varphi.$ There is an $x$ such that $\varphi.$ Take such an $x.$
   2. $\bigvee z\ \varphi[z/x]$ [by $\bigvee$ introduction, with $x$ for $z,$ from $\varphi$ in 3.1, since $\varphi[z/x][x/z]$ is $\varphi$].
   3. $\bigvee z\ \varphi[z/x]$ [by $\bigvee$ elimination, from 3.2. The variable $x$ is free neither in this formula nor in the supposition 3.1].
4. From $\bigvee z\ \varphi[z/x]$ to $\bigvee x\ \varphi.$
   1. Suppose $\bigvee z\ \varphi[z/x].$ There is a $z$ such that $\varphi[z/x].$ Take such a $z.$
   2. $\bigvee x\ \varphi$ [by $\bigvee$ introduction, with $z$ for $x,$ from $\varphi[z/x]$ in 4.1].
   3. $\bigvee x\ \varphi$ [by $\bigvee$ elimination, from 4.2. The variable $z$ is free neither in this formula nor in the supposition 4.1]. ∎

**Remark.** So if $\bigwedge x\ \varphi$ has been proved or is in force at some point of a proof,
the proof may go on with $\bigwedge z\ \varphi[z/x]$ instead, for any $z$ that does not occur in
$\varphi.$ The same holds for $\bigvee x\ \varphi$ and $\bigvee z\ \varphi[z/x].$

#### 0.6.1.6 Routine steps

Some kinds of steps are so common that proofs in English usually do not show them. They are called
***routine steps***. The proof in the sense of §0.3 for which an English proof stands is called the
***formal proof***. Routine steps are still steps of the formal proof, and the reader can supply
them. A routine step may be merged into another step. The bracket then names it as well, so it names
more than one rule. There are six kinds:

- *Assumptions.* A formula that is in force may be used without naming the rule Assumption. What has
  been proved may still be used when further assumptions are in force, by Weakening.

- *Conjunctions* [conjunctions]. A step or an assumption written as $\varphi$ and $\psi$ stands for
  $\varphi \curlywedge \psi,$ and also for each of $\varphi$ and $\psi.$ Passing between them, by
  $\curlywedge$ introduction and elimination, is usually not written as a step. Where it is, the
  bracket says [conjunctions], or names the rule. So the parts of a conjunction that is in force are
  themselves in force.
- *Using an axiom, a stipulation or a theorem.* The bracket names it, and the terms put for its
  variables. The step then stands for several steps of the formal proof. For example,
  $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$] stands for:
  - the closure of S3 (§0.4), by the rule Axiom. For a stipulation, the rule is Stipulation. For a
    theorem, it is the last step of its proof;
  - $\mathsf{Sym}(\epsilon) \Rightarrow \epsilon\ \epsilon \not\equiv \epsilon,$ by $\bigwedge$
    elimination, once for each variable. Where a term contains one of the variables that are still
    bound, substitution gives the quantifier another variable (§0.2.6.2), so the term is not changed
    by the next step;
  - $\epsilon\ \epsilon \not\equiv \epsilon,$ by $\Rightarrow$ elimination. The premise,
    $\mathsf{Sym}(\epsilon),$ must be in force or proved before. The bracket cites it, but a premise
    $\mathsf{Sym}(t)$ that is in force need not be cited. If the formula has no premises, this step
    is left out.
- *Regrouping* [regrouping], by Lemma 0.5.
- *Equality* [equality]: Reflexivity, the three parts of Lemma 0.3, and Substitutivity, which allows
  us to exchange equal terms in a formula, at places where no quantifier of the formula binds a
  variable of these terms. We write $t_1 \equiv t_2 \equiv t_3$ for
  $t_1 \equiv t_2 \curlywedge t_2 \equiv t_3.$
- *Renaming* [renaming], by Lemma 0.6.

#### 0.6.1.7 Example: no natural number is empty

**Example.** No natural number is the empty string:
$\bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon).$

*Proof.*

1. Let $x$ be any string, and suppose $\mathsf N(x).$ We show $x \not\equiv \epsilon.$
2. $x \equiv \mathsf 0,$ or there is an $x_1$ with $\mathsf N(x_1)$ and $x \equiv \mathsf S\ x_1$
   [Exhaustion of $D_{\mathsf N},$ with $x$ for $y,$ from the supposition 1].
3. Case $x \equiv \mathsf 0.$ We first show $\mathsf 0 \not\equiv \epsilon.$
   1. Suppose $\mathsf 0 \equiv \epsilon.$
   2. $\mathsf{Sym}(\mathsf 0)$ [Constant], so $\mathsf{Sym}(\epsilon)$ [Substitutivity, with the supposition 3.1], so $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$].
   3. $\epsilon\ \epsilon \equiv \epsilon$ [S1b, with $\epsilon$ for $x$].
   4. $\sharp$ [by $\Rightarrow$ elimination, from 3.2 and 3.3].
   5. $\mathsf 0 \not\equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
   6. $x \not\equiv \epsilon$ [equality, from the case and 3.5].
4. Case: there is an $x_1$ with $\mathsf N(x_1)$ and $x \equiv \mathsf S\ x_1.$ Take such an $x_1.$
   1. $\mathsf{Sym}(\mathsf S)$ [Constant], so $\mathsf S\ x_1 \not\equiv \epsilon$ [S3, with $\mathsf S$ for $x$ and $x_1$ for $u$], so $x \not\equiv \epsilon$ [equality, with the case].
   2. $x \not\equiv \epsilon$ [by $\bigvee$ elimination, from 4.1. The variable $x_1$ is not free in this formula].
5. $x \not\equiv \epsilon$ [by $\curlyvee$ elimination on 2. Both cases end with this formula: 3.6 and 4.2].
6. $\mathsf N(x) \Rightarrow x \not\equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. $\bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon)$ [by $\bigwedge$ introduction, announced in step 1. No assumption is left, so $x$ is not free in any]. ∎

**Remark.** Step 3.4 uses the meaning of $\not\equiv$: by §0.2.4,
$\epsilon\ \epsilon \not\equiv \epsilon$ is $\epsilon\ \epsilon \equiv \epsilon \Rightarrow \sharp.$
Steps 3.2 and 4.1 are chains (§0.6.1.4), and [equality] is a routine step (§0.6.1.6).

#### 0.6.1.8 What needs a justification

The logic is intuitionistic. So two familiar ways of arguing are not available in general:

- *Distinguishing the cases* $\varphi$ *and* $\sim\negthinspace\varphi.$ This is $\curlyvee$
  elimination, which needs $\varphi \curlyvee \sim\negthinspace\varphi$ as a premise. So this
  formula has to be proved first. If it can be proved, $\varphi$ is called ***decidable***. For
  $s \equiv t,$ this is Theorem 0.10.
- *Proving* $\varphi$ *by contradiction.* If absurdity follows from $\sim\negthinspace\varphi,$ then
  $\Rightarrow$ introduction gives $\sim\sim\negthinspace\varphi,$ and not $\varphi.$ To conclude
  $\varphi,$ we also need $\sim\sim\negthinspace\varphi \Rightarrow \varphi.$ This follows if
  $\varphi \curlyvee \sim\negthinspace\varphi$ has been proved: in the first case, $\varphi$ is
  true, and the second case contradicts $\sim\sim\negthinspace\varphi.$ For some formulas,
  $\sim\sim\negthinspace\varphi \Rightarrow \varphi$ can be proved in another way. This is so if
  $\varphi$ is itself a negation, as §0.6.1.9 shows.

By contrast, to prove $\sim\negthinspace\varphi,$ we may always suppose $\varphi$ and prove
absurdity, since this is what $\sim\negthinspace\varphi$ means (§0.2.4).

#### 0.6.1.9 Example: three negations

**Example.** Three negations can be reduced to one.

*Letters:* $\psi,$ a formula.

*Instance:*
$\sim\sim\sim\negthinspace\mathsf{Sym}(\mathsf v_0) \Rightarrow \sim\negthinspace\mathsf{Sym}(\mathsf v_0).$

*Statement:* in $\mathbf M$ and in each of its extensions, for every formula $\psi,$
$\sim\sim\sim\negthinspace\psi \Rightarrow \sim\negthinspace\psi$ is provable.

*Proof.*

1. Suppose $\sim\sim\sim\negthinspace\psi,$ and suppose $\psi.$
2. Suppose $\sim\negthinspace\psi.$
3. $\sharp$ [by $\Rightarrow$ elimination, from the suppositions 2 and $\psi$].
4. $\sim\sim\negthinspace\psi$ [by $\Rightarrow$ introduction, which ends the supposition 2].
5. $\sharp$ [by $\Rightarrow$ elimination, from the supposition $\sim\sim\sim\negthinspace\psi$ and 4].
6. $\sim\negthinspace\psi$ [by $\Rightarrow$ introduction, which ends the supposition $\psi$].
7. $\sim\sim\sim\negthinspace\psi \Rightarrow \sim\negthinspace\psi$ [by $\Rightarrow$ introduction, which ends the supposition $\sim\sim\sim\negthinspace\psi$]. ∎

### 0.6.2 Schemas and their proofs

This subsection has five parts: *Which theorems are schemas* (§0.6.2.1), *Schema proofs* (§0.6.2.2),
*Example: strings with the same symbols* (§0.6.2.3), *Filling in and checking a schema proof*
(§0.6.2.4), and *Why a genuine schema is not a single theorem* (§0.6.2.5).

What is stated as a theorem is often a schema (Definition 0.1). Each of its instances is then a
theorem.

#### 0.6.2.1 Which theorems are schemas

The axioms (§0.4), and the defining stipulations that contain schematic letters (§0.5), are given by
schemas. A stipulation without such letters, such as $\mathsf N(\mathsf 0),$ is a single formula.
For theorems that are written with schematic letters, there are two cases:

- *Letters for variables only.* In a theorem whose only letters range over variables, the letters
  stand for fixed variables: the first letter for $\mathsf v_0,$ the second for $\mathsf v_1,$ and
  so on. So it is a single theorem, and not a schema.
  - An example is the theorem of §0.6.1.7: it is
    $\bigwedge \mathsf v_0\ (\mathsf N(\mathsf v_0) \Rightarrow \mathsf v_0 \not\equiv \epsilon).$
  - With other variables, it follows by $\bigwedge$ elimination, with the new variables for the old
    ones, and then $\bigwedge$ introduction. For example, $\bigwedge$ elimination with $\mathsf v_1$
    for $\mathsf v_0$ gives $\mathsf N(\mathsf v_1) \Rightarrow \mathsf v_1 \not\equiv \epsilon,$
    and $\bigwedge$ introduction gives
    $\bigwedge \mathsf v_1\ (\mathsf N(\mathsf v_1) \Rightarrow \mathsf v_1 \not\equiv \epsilon).$
- *Other letters.* Some theorems also contain letters that range over other things, such as
  formulas, constants or numbers. What these letters stand for can change the number and the kind of
  the steps of a proof. Such a theorem is a schema. We also call it a ***genuine schema***, to
  distinguish it from the first case.

#### 0.6.2.2 Schema proofs

**Definition 0.7 (schema proof).** Let a schema be given whose instances are formulas of an
extension of $\mathbf M,$ possibly $\mathbf M$ itself. A ***schema proof*** of it is a text written
with the same schematic letters such that, for every instance, filling in the letters gives a proof
of that instance in the extension, written in English (§0.6.1). For a schema that says what can be
proved from an assumption, such as Lemma 0.6, it gives a proof from this assumption. Because it
contains letters, a schema proof is not itself a proof in the extension.

A proof that uses a schema uses the theorem for the choice at hand, just as a proof by string
induction uses one axiom of SI.

**Presentation.** Each genuine schema is presented in this order:

1. a line *Letters* that lists its letters and what they range over;
2. one small instance, written in full;
3. the general statement;
4. the proof of the instance, if the choice of the letters changes the steps of the proof, as in
   §0.6.2.3. Otherwise, the proof of the instance is the general proof with the letters filled in,
   and is not written out;
5. the general proof.

#### 0.6.2.3 Example: strings with the same symbols

*Letters:* $k \ge 1,$ a number; $x_1, \dots, x_k, y_1, \dots, y_k,$ variables.

*Instance for* $k = 3$:

$$\mathsf{Sym}(x_1) \curlywedge \mathsf{Sym}(x_2) \curlywedge \mathsf{Sym}(x_3) \curlywedge \mathsf{Sym}(y_1) \curlywedge \mathsf{Sym}(y_2) \curlywedge \mathsf{Sym}(y_3) \curlywedge x_1\ x_2\ x_3 \equiv y_1\ y_2\ y_3 \Rightarrow x_1 \equiv y_1 \curlywedge x_2 \equiv y_2 \curlywedge x_3 \equiv y_3$$

*Statement:*

$$\mathsf{Sym}(x_1) \curlywedge \dots \curlywedge \mathsf{Sym}(x_k) \curlywedge \mathsf{Sym}(y_1) \curlywedge \dots \curlywedge \mathsf{Sym}(y_k) \curlywedge x_1 \cdots x_k \equiv y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

In words: if two strings of $k$ symbols each are the same, then they have the same symbols in the
same places. The idea of the proof is to remove the first symbol from both sides, again and again.
The premises $\mathsf{Sym}(x_k)$ and $\mathsf{Sym}(y_k)$ are not needed, but make the statement
easier to read.

*Proof for* $k = 3.$

1. Suppose $\mathsf{Sym}(x_1),$ $\mathsf{Sym}(x_2),$ $\mathsf{Sym}(x_3),$ $\mathsf{Sym}(y_1),$
   $\mathsf{Sym}(y_2),$ $\mathsf{Sym}(y_3)$ and $x_1\ x_2\ x_3 \equiv y_1\ y_2\ y_3.$
2. $x_1\ (x_2\ x_3) \equiv y_1\ (y_2\ y_3)$ [regrouping, on both sides of the supposed equation].
3. $x_1 \equiv y_1$ and $x_2\ x_3 \equiv y_2\ y_3$ [S2, with $x_1,$ $y_1,$ $x_2\ x_3$ and $y_2\ y_3$ for $x,$ $y,$ $u$ and $v,$ from 2].
4. $x_2 \equiv y_2$ and $x_3 \equiv y_3$ [S2, with $x_2,$ $y_2,$ $x_3$ and $y_3$ for $x,$ $y,$ $u$ and $v,$ from 3].
5. $x_1 \equiv y_1 \curlywedge x_2 \equiv y_2 \curlywedge x_3 \equiv y_3$ [conjunctions, from 3 and 4].
6. The formula shown above for $k = 3$ [by $\Rightarrow$ introduction, which ends the supposition 1].
7. Its closure, which is the instance [by $\bigwedge$ introduction, once for each variable. No assumption is left]. ∎

**Remark.** S2 applies in step 3 because of regrouping: $x_1\ x_2\ x_3$ is $(x_1\ x_2)\ x_3$
(§0.2.5), and S2 needs a concatenation whose left part is a symbol. It applies in step 4 directly,
since $x_2\ x_3$ already has the symbol $x_2$ as its left part.

*Schema proof* (any $k \ge 1$).

1. Suppose $\mathsf{Sym}(x_1), \dots, \mathsf{Sym}(x_k),$
   $\mathsf{Sym}(y_1), \dots, \mathsf{Sym}(y_k)$ and $x_1 \cdots x_k \equiv y_1 \cdots y_k.$ For
   each $j$ from 1 to $k,$ equation $j$ is $x_j \cdots x_k \equiv y_j \cdots y_k.$ Equation 1 is
   supposed. Equation $k$ is $x_k \equiv y_k.$
2. *Step* $j,$ a template, for each $j$ from 1 to $k - 1.$ We show, from equation $j,$ that $x_j \equiv y_j,$ and equation $j + 1$:
   1. $x_j\ (x_{j+1} \cdots x_k) \equiv y_j\ (y_{j+1} \cdots y_k)$ [regrouping, on both sides of
      equation $j$].
   2. $x_j \equiv y_j$ and $x_{j+1} \cdots x_k \equiv y_{j+1} \cdots y_k$ [S2, with $x_j,$ $y_j,$
      $x_{j+1} \cdots x_k$ and $y_{j+1} \cdots y_k$ for $x,$ $y,$ $u$ and $v,$ from 2.1]. The second
      equation is equation $j + 1.$
3. *Conclusion.*
   1. $x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$ [conjunctions, from step $j$ for
      $j = 1, \dots, k - 1,$ and equation $k.$ If $k$ is 1, there are no such steps, and equation 1
      is $x_1 \equiv y_1$].
   2. The formula shown above as the statement [by $\Rightarrow$ introduction, which ends the
      supposition 1].
   3. The closure of this formula [by $\bigwedge$ introduction, once for each variable. No
      assumption is left]. ∎

*How to read it.* For a particular $k,$ the proof consists of step 1, then step $j$ written out
$k - 1$ times, with $j$ replaced by $1, 2, \dots, k - 1,$ and then the conclusion. For $k = 3$:

| Step of the schema proof | Step of the proof for $k = 3$ |
|---|---|
| Step 1 | step 1 |
| Step $j$ for $j = 1,$ part 1 | step 2: $x_1\ (x_2\ x_3) \equiv y_1\ (y_2\ y_3)$ |
| Step $j$ for $j = 1,$ part 2 | step 3: $x_1 \equiv y_1$ and $x_2\ x_3 \equiv y_2\ y_3$ |
| Step $j$ for $j = 2,$ part 1 | nothing to regroup: $x_2\ x_3$ already has the symbol $x_2$ as its left part |
| Step $j$ for $j = 2,$ part 2 | step 4: $x_2 \equiv y_2$ and $x_3 \equiv y_3$ |
| Conclusion, parts 1, 2 and 3 | steps 5, 6 and 7 |

#### 0.6.2.4 Filling in and checking a schema proof

**What the steps become.** Filling in the letters turns each step of a schema proof into definite
steps:

| In the schema proof | In the proof, once the letters are filled in |
|---|---|
| a notation with dots (§0.2.5) | the string of marks that its recursive definition produces for the chosen numbers |
| a description, such as "for each constructor" | one part for each thing described |
| "there is a constructor $c$ such that" | one case for each constructor ($\curlyvee$ elimination) |
| "for each $j$ from 1 to $k - 1$" | $k - 1$ steps, one after the other. Each may use the one before it |
| a condition on the letters, such as "if $k$ is 1", or "if $d$ is not $c$" for constructors $d$ and $c$ | only the part of the schema proof for the case that applies |

**Two kinds of "if".**

- *A condition on the letters*, such as "if $k$ is 1" or "if $d$ is not $c$". It concerns what the
  letters stand for: a number, or two constants as marks. It is not a formula, and it is not proved.
  It is settled before the proof is written out: once $k$ is chosen, $k$ is 1 or it is not, and only
  the part of the schema proof for that case is kept.
- *A case distinction in the proof*, such as "if $x \equiv y$". It concerns strings, which the
  variables stand for. It is a step of the proof ($\curlyvee$ elimination), and needs
  $x \equiv y \curlyvee x \not\equiv y$ as a premise (§0.6.1.8).

**Checking a schema proof.** A schema proof is checked once, and not instance by instance, because
there are infinitely many instances.

- For each step, we check that it follows a rule of §0.3, whatever the letters stand for. This is
  possible because a rule applies by the shape of its formulas (§0.3.1), and a step written with
  letters shows that shape. For example, $\Rightarrow$ elimination leads from
  $\varphi \Rightarrow \psi$ and $\varphi$ to $\psi,$ whatever formulas $\varphi$ and $\psi$ are.
- Where the check depends on a fact about all choices of a letter, the fact is proved by induction
  outside the theory: on the number $k,$ as for regrouping (Lemma 0.5), or on the length of a
  formula, as for substitution (Lemma 0.2).

#### 0.6.2.5 Why a genuine schema is not a single theorem

That filling in the letters always gives a proof is a statement about formulas and proofs of the
extension in which the theorem is proved. It belongs to the description ("Outside and inside" in
§0.1). There are two reasons why the extension has no theorem that says it, such as one that begins
with "*for every* $k$":

- The variables of the extension range over strings of symbols. Its formulas are strings of marks,
  and its proofs are lists formed from them.
- The letter $k$ in the example is not a variable of the extension. A different $k$ gives a
  different formula, with a different number of variables, and not a different value of a variable.

There is an indirect way. One can represent each formula and each proof of an extension by a string
of symbols, and then state facts about the strings that represent them. This is called ***coding***.
The proofs of this chapter do not use it. It is mentioned in the last remark of §0.11, and in the
appendix (§0.A.4).

## 0.7 Consequences

This section has five parts: *Strings* (§0.7.1), *Inductive definitions* (§0.7.2), *Natural numbers*
(§0.7.3), *Further definitions* (§0.7.4), and *Example: truth of object-level formulas* (§0.7.5).

The theorems of §0.7.1 are theorems of $\mathbf M.$ Those of §0.7.2 are schemas that apply to any
given extension of $\mathbf M,$ and are theorems of that extension. Those of §0.7.3 are theorems of
the arithmetical extension. A ***further extension*** of an extension has the same definitions, and
then others. By Lemma 0.19 (§0.7.4), used once for each of these, all these theorems are also
theorems of every further extension. Schemas for formulas, such as Theorem 0.12, are there also
proved for formulas with the new marks, because their proofs are the same in every extension. §0.7.5
gives an example of what an extension can define and prove: the truth of object-level formulas.

### 0.7.1 Strings

This subsection has four parts: *The empty string on the right* (§0.7.1.1), *The first symbol*
(§0.7.1.2), *Comparing strings that begin with a symbol* (§0.7.1.3), and *Deciding equality*
(§0.7.1.4).

#### 0.7.1.1 The empty string on the right

**Theorem 0.7 (empty string on the right).** $x\ \epsilon \equiv x.$

*Proof.* By string induction on $x,$ with $\varphi$ the formula $x\ \epsilon \equiv x.$

1. *Base.*
   1. $\epsilon\ \epsilon \equiv \epsilon$ [S1b, with $\epsilon$ for $x$].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $x\ \epsilon \equiv x$ (the induction hypothesis).
   2. $(z\ x)\ \epsilon \equiv z\ (x\ \epsilon)$ [S1a, with $z,$ $x$ and $\epsilon$ for $x,$ $y$ and $z$], so $(z\ x)\ \epsilon \equiv z\ x$ [equality, with the induction hypothesis].
   3. $\mathsf{Sym}(z) \curlywedge x\ \epsilon \equiv x \Rightarrow (z\ x)\ \epsilon \equiv z\ x$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   4. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge x\ \epsilon \equiv x \Rightarrow (z\ x)\ \epsilon \equiv z\ x)$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ (x\ \epsilon \equiv x)$ [by $\Rightarrow$ elimination, with SI, from 1.1 and 2.4]. ∎

#### 0.7.1.2 The first symbol

**Theorem 0.8 (first symbol).** Every string is empty or begins with a symbol:

$$x \equiv \epsilon \curlyvee \bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge x \equiv u\ v)$$

*Proof.* By string induction on $x,$ with $\varphi$ this formula.

1. *Base.*
   1. $\epsilon \equiv \epsilon$ [Reflexivity], so $\varphi[\epsilon/x]$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $\varphi$ (the induction hypothesis, which is not needed).
   2. $z\ x \equiv z\ x$ [Reflexivity], so $\bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge z\ x \equiv u\ v)$ [conjunctions, with $\mathsf{Sym}(z),$ and by $\bigvee$ introduction, twice, with $z$ for $u$ and $x$ for $v$], so $\varphi[z\ x/x]$ [by $\curlyvee$ introduction].
   3. $\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   4. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x])$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ \varphi$ [by $\Rightarrow$ elimination, with SI, from 1.1 and 2.4]. ∎

#### 0.7.1.3 Comparing strings that begin with a symbol

**Lemma 0.9 (comparing strings that begin with a symbol).** To compare $z\ x$ and $u\ v$ for symbols
$z$ and $u,$ it is enough to be able to compare $x$ and $v$:

$$\mathsf{Sym}(z) \curlywedge \mathsf{Sym}(u) \curlywedge (x \equiv v \curlyvee x \not\equiv v) \Rightarrow z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$$

*Proof.*

1. Let $z, u, x$ and $v$ be any strings, and suppose $\mathsf{Sym}(z),$ $\mathsf{Sym}(u)$ and $x \equiv v \curlyvee x \not\equiv v.$
2. $z \equiv u \curlyvee z \not\equiv u$ [S4, with $z$ for $x$ and $u$ for $y$]. We prove $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ in each case.
3. Case $z \equiv u.$ By the supposition 1, there are two cases again.
   1. Case $x \equiv v.$
      1. $z\ x \equiv u\ v$ [equality, with the cases $z \equiv u$ and $x \equiv v$], so $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ introduction].
   2. Case $x \not\equiv v.$
      1. Suppose $z\ x \equiv u\ v.$
      2. $z \equiv u$ and $x \equiv v$ [S2, with $z,$ $u,$ $x$ and $v$ for $x,$ $y,$ $u$ and $v,$ from the supposition 3.2.1], so $\sharp$ [by $\Rightarrow$ elimination, with the case $x \not\equiv v$].
      3. $z\ x \not\equiv u\ v$ [by $\Rightarrow$ introduction, which ends the supposition 3.2.1].
      4. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ introduction, from 3.2.3].
   3. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ elimination on the supposition 1. Both cases end with this formula: 3.1.1 and 3.2.4].
4. Case $z \not\equiv u.$
   1. Suppose $z\ x \equiv u\ v.$
   2. $z \equiv u$ and $x \equiv v$ [S2, with $z,$ $u,$ $x$ and $v$ for $x,$ $y,$ $u$ and $v,$ from the supposition 4.1], so $\sharp$ [by $\Rightarrow$ elimination, with the case $z \not\equiv u$].
   3. $z\ x \not\equiv u\ v$ [by $\Rightarrow$ introduction, which ends the supposition 4.1].
   4. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ introduction, from 4.3].
5. $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\curlyvee$ elimination on 2. Both cases end with this formula: 3.3 and 4.4].
6. $\mathsf{Sym}(z) \curlywedge \mathsf{Sym}(u) \curlywedge (x \equiv v \curlyvee x \not\equiv v) \Rightarrow z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [by $\Rightarrow$ introduction, which ends the suppositions 1].
7. The closure of this formula, which is the lemma [by $\bigwedge$ introduction, four times, announced in step 1. No assumption is left]. ∎

#### 0.7.1.4 Deciding equality

**Theorem 0.10 (equality is decidable).** Any two strings are the same or not:

$$x \equiv y \curlyvee x \not\equiv y$$

*Proof.* By string induction on $x,$ with $\varphi$ the formula
$\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y).$

1. *Base.* We show $\bigwedge y\ (\epsilon \equiv y \curlyvee \epsilon \not\equiv y)$:
   1. Let $y$ be any string.
   2. $y \equiv \epsilon \curlyvee \bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge y \equiv u\ v)$ [Theorem 0.8, with $y$ for $x$]. We prove $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ in each case.
   3. Case $y \equiv \epsilon.$
      1. $\epsilon \equiv y$ [Symmetry, from the case], so $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\curlyvee$ introduction].
   4. Case: there are $u$ and $v$ with $\mathsf{Sym}(u)$ and $y \equiv u\ v.$ Take such $u$ and $v.$
      1. $u\ v \not\equiv \epsilon$ [S3, with $u$ for $x$ and $v$ for $u$], so $\epsilon \not\equiv y$ [equality, with the case], so $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\curlyvee$ introduction].
      2. $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\bigvee$ elimination, twice, from 1.4.1. Neither $u$ nor $v$ is free in this formula].
   5. $\epsilon \equiv y \curlyvee \epsilon \not\equiv y$ [by $\curlyvee$ elimination on 1.2. Both cases end with this formula: 1.3.1 and 1.4.2].
   6. $\bigwedge y\ (\epsilon \equiv y \curlyvee \epsilon \not\equiv y)$ [by $\bigwedge$ introduction, announced in 1.1].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $\bigwedge y\ (x \equiv y \curlyvee x \not\equiv y)$ (the induction hypothesis).
   2. Let $y$ be any string.
   3. $y \equiv \epsilon \curlyvee \bigvee u \bigvee v\ (\mathsf{Sym}(u) \curlywedge y \equiv u\ v)$ [Theorem 0.8, with $y$ for $x$]. We prove $z\ x \equiv y \curlyvee z\ x \not\equiv y$ in each case.
   4. Case $y \equiv \epsilon.$
      1. $z\ x \not\equiv \epsilon$ [S3, with $z$ for $x$ and $x$ for $u$], so $z\ x \not\equiv y$ [equality, with the case], so $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [by $\curlyvee$ introduction].
   5. Case: there are $u$ and $v$ with $\mathsf{Sym}(u)$ and $y \equiv u\ v.$ Take such $u$ and $v.$
      1. $x \equiv v \curlyvee x \not\equiv v$ [by $\bigwedge$ elimination on the induction hypothesis, with $v$ for $y$], so $z\ x \equiv u\ v \curlyvee z\ x \not\equiv u\ v$ [Lemma 0.9], so $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [equality, with the case].
      2. $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [by $\bigvee$ elimination, twice, from 2.5.1. Neither $u$ nor $v$ is free in this formula].
   6. $z\ x \equiv y \curlyvee z\ x \not\equiv y$ [by $\curlyvee$ elimination on 2.3. Both cases end with this formula: 2.4.1 and 2.5.2].
   7. $\bigwedge y\ (z\ x \equiv y \curlyvee z\ x \not\equiv y),$ which is $\varphi[z\ x/x]$ [by $\bigwedge$ introduction, announced in 2.2].
   8. $\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   9. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x])$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ \varphi,$ which is $\bigwedge x \bigwedge y\ (x \equiv y \curlyvee x \not\equiv y)$ [by $\Rightarrow$ elimination, with SI, from 1.6 and 2.9]. ∎

### 0.7.2 Inductive definitions

This subsection has five parts: *The empty string* (§0.7.2.1), *Structural induction* (§0.7.2.2),
*Different constants* (§0.7.2.3), *Unique splitting* (§0.7.2.4), and *Injectivity* (§0.7.2.5).

#### 0.7.2.1 The empty string

**Lemma 0.11 (the empty string).**

*Letters:* $P,$ a class mark of an extension of $\mathbf M.$

*Instance:* let $P$ be $\mathsf N.$ Then $\sim\negthinspace\mathsf N(\epsilon)$ is a theorem of
$\mathbf M(D_{\mathsf N}).$

*Statement:* $\sim\negthinspace P(\epsilon)$ is a theorem of the extension.

*Proof for* $\mathsf N.$

1. Suppose $\mathsf N(\epsilon).$
2. $\epsilon \not\equiv \epsilon$ [the example of §0.6.1.7, with $\epsilon$ for $x,$ from the supposition 1].
3. $\epsilon \equiv \epsilon$ [Reflexivity].
4. $\sharp$ [by $\Rightarrow$ elimination, from 2 and 3].
5. $\sim\negthinspace\mathsf N(\epsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

*Proof for* $\mathsf{Sym}.$

1. Suppose $\mathsf{Sym}(\epsilon).$
2. $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u,$ from the supposition 1].
3. $\epsilon\ \epsilon \equiv \epsilon$ [S1b, with $\epsilon$ for $x$].
4. $\sharp$ [by $\Rightarrow$ elimination, from 2 and 3].
5. $\sim\negthinspace\mathsf{Sym}(\epsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

*Schema proof* (any class mark $P$ of an inductive definition, with the constructors
$d_1, \dots, d_l$).

1. Suppose $P(\epsilon).$
2. $\alpha_{d_1}[\epsilon/y] \curlyvee \dots \curlyvee \alpha_{d_l}[\epsilon/y],$ with the formulas $\alpha_c$ of §0.5.2.2 [Exhaustion, with $\epsilon$ for $y,$ from the supposition 1]. We prove $\sharp$ in each case.
3. *Case* $j,$ a template, for each $j$ from 1 to $l.$ Let $c : Q_1 \times \dots \times Q_k \to P$ be the signature of $d_j.$ We show $\sharp$ from $\epsilon \equiv c\ x_1 \cdots x_k.$ Let $s$ be the term $x_1 \cdots x_k,$ and $\epsilon$ if $k$ is 0.
   1. There are $x_1, \dots, x_k$ with $Q_1(x_1), \dots, Q_k(x_k)$ and $\epsilon \equiv c\ x_1 \cdots x_k.$ Take such $x_1, \dots, x_k.$ If $k$ is 0, the case is $\epsilon \equiv c,$ and nothing is taken.
   2. $c\ x_1 \cdots x_k \equiv c\ s$ [regrouping, or, if nothing is taken, Theorem 0.7, with $c$ for $x$].
   3. $c\ s \equiv \epsilon$ [equality, from the case and 3.2].
   4. $c\ s \not\equiv \epsilon$ [S3, with $c$ for $x$ and $s$ for $u,$ using Constant].
   5. $\sharp$ [by $\Rightarrow$ elimination, from 3.4 and 3.3].
   6. $\sharp$ [by $\bigvee$ elimination, $k$ times, from 3.5. No variable is free in $\sharp$]. If $k$ is 0, this step is left out.
4. $\sharp$ [by $\curlyvee$ elimination on 2, $l - 1$ times. Every case ends with this formula].
5. $\sim\negthinspace P(\epsilon)$ [by $\Rightarrow$ introduction, which ends the supposition 1]. ∎

*How to read it.* For a particular $P,$ step 3 is written out once for each constructor. For
$\mathsf N$:

| Step of the schema proof | For $\mathsf N$ |
|---|---|
| Case $j$ for $j = 1$ | $c$ is $\mathsf 0,$ $k$ is 0, and the case is $\epsilon \equiv \mathsf 0$ |
| Case $j$ for $j = 2$ | $c$ is $\mathsf S,$ $k$ is 1, and the case is that $\epsilon \equiv \mathsf S\ x_1$ for some $x_1$ with $\mathsf N(x_1)$ |

The proof for $\mathsf N$ above is shorter, because it uses the example of §0.6.1.7, whose steps 3
and 4 treat the same two cases.

#### 0.7.2.2 Structural induction

**Theorem 0.12 (structural induction).** Let an extension of $\mathbf M$ be given, and let
$P_1, \dots, P_r$ be the class marks of one of its inductive definitions. Let formulas
$\varphi_i$ of this extension, statements about the variable $x,$ be given for some of the class
marks $P_i,$ at least one, such that $x_1, x_2, \dots$ do not occur in them. For each constructor
$c : Q_1 \times \dots \times Q_k \to P_i$ of a class mark $P_i$ for which $\varphi_i$ is given,
let $\chi_c$ be the formula

$$\bigwedge x_1 \cdots \bigwedge x_k\ (Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge \psi_1 \curlywedge \dots \curlywedge \psi_k \Rightarrow \varphi_i[c\ x_1 \cdots x_k/x])$$

Here $\psi_j$ is $\varphi_l[x_j/x]$ if $Q_j$ is a class mark $P_l$ for which $\varphi_l$ is given,
and $\psi_j$ is left out otherwise. If $k$ is 0, $\chi_c$ is $\varphi_i[c/x].$ Let
$d_1, \dots, d_p$ be the constructors of all class marks for which a formula is given. Then, for
each $i$ for which $\varphi_i$ is given:

$$\chi_{d_1} \curlywedge \dots \curlywedge \chi_{d_p} \Rightarrow \bigwedge x : P_i\ \ \varphi_i$$

**Remark.** The premises are $\chi_c$ for the constructors of all class marks for which a formula is
given, not only for those of $P_i.$ The reason is that a constructor $c$ of $P_i$ may have an
argument $x_j$ whose class mark $Q_j$ is another such class mark $P_l.$ Its induction hypothesis
$\psi_j$ is then $\varphi_l[x_j/x],$ and this is justified only by the premises for the constructors
of $P_l.$

In words: suppose that, for each constructor $c : Q_1 \times \dots \times Q_k \to P_i$ of a class
mark with a formula, and all $x_1, \dots, x_k$ with $Q_1(x_1), \dots, Q_k(x_k),$ the following
holds: if $\varphi_l$ is true for $x_j$ whenever $Q_j$ is a class mark $P_l$ with a formula, then
$\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Then, for each $i$ for which $\varphi_i$ is given,
$\varphi_i$ is true for every $x$ with $P_i(x).$ The formulas $\psi_j$ are the induction
hypotheses.

**Example.** Take $D_{\mathsf{Form}}$ (§0.5.2.4) and one formula $\varphi$ for $\mathsf{Form}.$
There are two premises: $\varphi$ is true for $\mathsf p\ x_1$ for every natural number $x_1,$ and
if $x_1$ and $x_2$ are object-level formulas for which $\varphi$ is true, then $\varphi$ is true for
$\mathsf{imp}\ x_1\ x_2.$ If both are true, then $\varphi$ is true for every object-level formula.

*Proof.* Suppose $\chi_{d_1}, \dots, \chi_{d_p}.$ For each $i$ for which $\varphi_i$ is given,
let $\theta_i$ be the formula

$$\bigwedge x'' \bigwedge u \bigwedge v\ (w \equiv u\ x''\ v \curlywedge P_i(x'') \Rightarrow \varphi_i[x''/x])$$

Here $u, v, w, x'',$ and also $y, z$ and $u'$ below, are the first seven variables of the list
$\mathsf v_0, \mathsf v_1, \dots$ that are not $x$ and do not occur in the formulas $\varphi_i$ and
$\chi_c.$ The formula $\theta_i$ says that $\varphi_i$ is true for every part $x''$ of $w$ with
$P_i(x'').$

*Plan.* We prove the conjunction of the formulas $\theta_i$ by string induction on $w.$ The theorem
follows from it. For let $x$ be a string with $P_i(x).$ In $\theta_i,$ take $x$ for $w$ and for
$x'',$ and $\epsilon$ for $u$ and $v.$ By S1b and Theorem 0.7, $x \equiv \epsilon\ x\ \epsilon.$ So
$\varphi_i[x''/x][x/x'']$ is true, and this is $\varphi_i,$ since $x''$ does not occur in
$\varphi_i.$

*Preparation.* Both parts of the induction on $w,$ for $\epsilon$ and for $z\ w,$ use the following.
Suppose $P_i(x'').$ By Exhaustion, there are a constructor $c : Q_1 \times \dots \times Q_k \to P_i$
and $x_1, \dots, x_k$ such that $x'' \equiv c\ x_1 \cdots x_k$ and $Q_1(x_1), \dots, Q_k(x_k).$ By
the Constant stipulation, $c$ is a symbol. So $x'' \equiv c\ s,$ where $s$ is the term
$x_1 \cdots x_k,$ by regrouping (Lemma 0.5). If $k$ is 0, $s$ is $\epsilon,$ and
$c \equiv c\ \epsilon$ by Theorem 0.7.

*For* $\epsilon.$ Suppose $\epsilon \equiv u\ x''\ v$ and $P_i(x'').$ By Theorem 0.8,
$u \equiv \epsilon,$ or $u \equiv y\ u'$ where $y$ is a symbol. Then, by S1b and regrouping,
$u\ x''\ v \equiv c\ (s\ v),$ or $u\ x''\ v \equiv y\ (u'\ x''\ v).$ By S3, neither is $\epsilon.$
This contradicts $\epsilon \equiv u\ x''\ v.$ So $\varphi_i$ is true for $x''$ by $\sharp$
elimination, and $\theta_i$ is true for $\epsilon.$

*For* $z\ w,$ where $z$ is a symbol. Suppose $z\ w \equiv u\ x''\ v$ and $P_i(x'').$ By Theorem
0.8, there are two cases.

- $u \equiv y\ u',$ where $y$ is a symbol. By regrouping and S2, $w \equiv u'\ x''\ v.$ By the
  induction hypothesis $\theta_i,$ $\varphi_i$ is true for $x''.$
- $u \equiv \epsilon.$ Then $z\ w \equiv c\ x_1 \cdots x_k\ v,$ and by regrouping and S2,
  $w \equiv x_1 \cdots x_k\ v.$ Hence each $x_j$ is a part of $w.$ If $Q_j$ is a class mark $P_l$
  for which $\varphi_l$ is given, then $\varphi_l$ is true for $x_j$ by the induction hypothesis
  $\theta_l,$ and this is $\psi_j.$ So all the formulas to the left of $\Rightarrow$ in $\chi_c$
  are true, and $\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Since $x'' \equiv c\ x_1 \cdots x_k,$
  $\varphi_i$ is true for $x''.$

In both cases, that $\varphi_i$ is true for $x''$ follows from $z\ w \equiv u\ x''\ v$ and
$P_i(x'').$ So $\theta_i$ is true for $z\ w.$ ∎

A proof that uses this theorem is a proof ***by structural induction*** on $x.$

#### 0.7.2.3 Different constants

**Theorem 0.13 (distinctness).** Let $c$ and $d$ be different constants of an extension of
$\mathbf M,$ other than $\epsilon.$ Then, for all numbers $k$ and $l,$ which may be 0:

$$c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l$$

*Proof.* The only constant in the basic vocabulary is $\epsilon,$ and function definitions add no
constants. So $c$ and $d$ are constructors of inductive definitions. By the Constant
stipulations of these definitions, $c$ and $d$ are symbols. One of $c$ and $d$ is added after the
other: by a later definition, or by the same definition but later in its list of constructors. The
Difference stipulations for that constant give $c \not\equiv d$ or $d \not\equiv c.$ In both cases,
$c \not\equiv d,$ by Lemma 0.3, part 3.

Suppose $c\ x_1 \cdots x_k \equiv d\ y_1 \cdots y_l.$ Let $s$ be the term $x_1 \cdots x_k,$ and
$\epsilon$ if $k$ is 0, and likewise $t$ for $y_1 \cdots y_l.$ Then $c\ s \equiv d\ t,$ by
regrouping (Lemma 0.5), and by Theorem 0.7 where $k$ or $l$ is 0. By S2, $c \equiv d.$ This
contradicts $c \not\equiv d.$ So $c\ x_1 \cdots x_k \not\equiv d\ y_1 \cdots y_l.$ ∎

#### 0.7.2.4 Unique splitting

**Definition 0.8 (unique splitting).** For a class mark $Q$ of an extension of $\mathbf M,$ let
$U_Q$ be the formula

$$\bigwedge x \bigwedge y \bigwedge u \bigwedge v\ (Q(x) \curlywedge Q(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v)$$

It says that a string can begin with a string of the class of $Q$ in at most one way. This property
of the class is called ***unique splitting***.

**Remark.** The property is not clear by itself, because a concatenation does not show where one
part ends and the next begins. For example, $\mathsf S\ \mathsf S\ \mathsf 0$ is the concatenation
of $\mathsf S$ and $\mathsf S\ \mathsf 0,$ and also that of $\mathsf S\ \mathsf S$ and $\mathsf 0.$
So for arbitrary strings, $x_1\ x_2 \equiv y_1\ y_2$ does not give $x_1 \equiv y_1.$

**Remark.** We need the property for the arguments of constructors. From
$c\ x_1\ x_2 \equiv c\ y_1\ y_2,$ S2 gives only $x_1\ x_2 \equiv y_1\ y_2.$ If $Q(x_1),$ $Q(y_1)$
and $U_Q$ are true, then $x_1 \equiv y_1$ and $x_2 \equiv y_2$ follow.

**Theorem 0.14 (unique splitting).** Let an extension of $\mathbf M$ be given. Let $D$ be one of its
inductive definitions, with class marks $P_1, \dots, P_r,$ and let $R_1, \dots, R_p$ be the class
marks of earlier definitions that occur in the signatures of the constructors of $D.$ Then, for each
$i$:

$$U_{R_1} \curlywedge \dots \curlywedge U_{R_p} \Rightarrow U_{P_i}$$

If $p$ is 0, this is $U_{P_i}.$

*Proof.* Suppose $U_{R_1}, \dots, U_{R_p}.$ For each $i,$ let $\varphi_i$ be the formula

$$\bigwedge y \bigwedge u \bigwedge v\ (P_i(y) \curlywedge x\ u \equiv y\ v \Rightarrow x \equiv y \curlywedge u \equiv v)$$

By Theorem 0.12, with a formula for every class mark of $D,$ it suffices to prove $\chi_c$ for each
constructor $c$ of $D.$ Then $\bigwedge x : P_i\ \ \varphi_i$ is true for each $i,$ and this gives
$U_{P_i}.$

So let $c : Q_1 \times \dots \times Q_k \to P_i$ be a constructor of $D.$ Suppose
$Q_1(x_1), \dots, Q_k(x_k)$ and the induction hypotheses. For each $j$ such that $Q_j$ is a class
mark $P_l$ of $D,$ the induction hypothesis is that $\varphi_l$ is true for $x_j$:

$$\bigwedge y \bigwedge u \bigwedge v\ (P_l(y) \curlywedge x_j\ u \equiv y\ v \Rightarrow x_j \equiv y \curlywedge u \equiv v)$$

We show that $\varphi_i$ is true for $c\ x_1 \cdots x_k.$ Let $y, u$ and $v$ be strings with
$P_i(y)$ and $c\ x_1 \cdots x_k\ u \equiv y\ v.$ By the Exhaustion stipulation of $D$ and renaming,
$y \equiv d\ y_1 \cdots y_h$ for a constructor $d$ of $P_i,$ where each $y_j$ belongs to the class
that the signature of $d$ requires. If $d$ is not $c,$ distinctness gives
$c\ x_1 \cdots x_k\ u \not\equiv d\ y_1 \cdots y_h\ v.$ This contradicts
$c\ x_1 \cdots x_k\ u \equiv y\ v,$ so this case does not occur. So $d$ is $c,$ $h$ is $k,$ and
$Q_1(y_1), \dots, Q_k(y_k).$ By the Constant stipulation of $D,$ $c$ is a symbol, and by regrouping
and S2,

$$x_1 \cdots x_k\ u \equiv y_1 \cdots y_k\ v$$

If $k$ is 0, this is $u \equiv v.$ Otherwise, for $j = 1, \dots, k$ in turn, we show
$x_j \equiv y_j$ and $x_{j+1} \cdots x_k\ u \equiv y_{j+1} \cdots y_k\ v,$ which for $j = k$ is
$u \equiv v.$ Suppose $x_j \cdots x_k\ u \equiv y_j \cdots y_k\ v.$ For $j = 1,$ this is the
equation above, and for each later $j,$ the previous step gave it. By regrouping, its left side is
$x_j\ (x_{j+1} \cdots x_k\ u),$ and its right side $y_j\ (y_{j+1} \cdots y_k\ v).$ We have
$Q_j(x_j)$ and $Q_j(y_j).$

- If $Q_j$ is a class mark $P_l$ of $D,$ we use the induction hypothesis for $x_j,$ with $y_j$ for
  $y,$ $x_{j+1} \cdots x_k\ u$ for $u,$ and $y_{j+1} \cdots y_k\ v$ for $v.$
- Otherwise, $Q_j$ is $\mathsf{Sym}$ or one of $R_1, \dots, R_p.$ We use S2 or $U_{Q_j},$
  respectively, with the same strings.

In both cases, $x_j \equiv y_j$ and $x_{j+1} \cdots x_k\ u \equiv y_{j+1} \cdots y_k\ v.$

So $x_j \equiv y_j$ for every $j,$ and $u \equiv v.$ Then
$c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \equiv y.$ ∎

**Example.** S2 is $U_{\mathsf{Sym}},$ up to the order of the quantifiers (Lemma 0.4). The
signatures of $D_{\mathsf N}$ contain only $\mathsf N,$ so Theorem 0.14 gives $U_{\mathsf N}.$ For
$D_{\mathsf{Form}},$ it gives $U_{\mathsf N} \Rightarrow U_{\mathsf{Form}},$ and so
$U_{\mathsf{Form}}.$

**Corollary 0.15 (all classes split uniquely).** Let $Q$ be a class mark of an extension of
$\mathbf M.$ Then $U_Q$ is a theorem of this extension.

*Proof.* This proof is from the outside.

1. If $Q$ is $\mathsf{Sym},$ then $U_Q$ is S2, up to the order of the quantifiers (Lemma 0.4).
2. Otherwise, $Q$ is a new class mark of one of the inductive definitions $D$ of the extension. We use induction on the position of $D$ in the list of definitions, and suppose the statement for the class marks of all earlier definitions, if there are any (the induction hypothesis).
   1. The premises $U_{R_1}, \dots, U_{R_p}$ of Theorem 0.14 for $D$ are theorems, by the induction hypothesis.
   2. So $U_Q$ is a theorem, by Theorem 0.14 and $\Rightarrow$ elimination. ∎

#### 0.7.2.5 Injectivity

**Theorem 0.16 (injectivity).** Let $c : Q_1 \times \dots \times Q_k \to P,$ with $k \ge 1,$ be a
constructor of an inductive definition in an extension of $\mathbf M.$ Then, with $U_Q$ as in
Definition 0.8:

$$U_{Q_1} \curlywedge \dots \curlywedge U_{Q_k} \curlywedge Q_1(x_1) \curlywedge \dots \curlywedge Q_k(x_k) \curlywedge Q_1(y_1) \curlywedge \dots \curlywedge Q_k(y_k) \curlywedge c\ x_1 \cdots x_k \equiv c\ y_1 \cdots y_k \Rightarrow x_1 \equiv y_1 \curlywedge \dots \curlywedge x_k \equiv y_k$$

*Proof.* By the Constant stipulation of the definition, regrouping and S2,
$x_1 \cdots x_k \equiv y_1 \cdots y_k.$ By Theorem 0.7, we may add $\epsilon$ at the end of both
sides. Then $U_{Q_1}, \dots, U_{Q_k}$ in turn, with a regrouping before each, give $x_j \equiv y_j$
for every $j.$ ∎

**Remark.** The premises $U_{Q_1}, \dots, U_{Q_k}$ are always theorems, by Corollary 0.15.

### 0.7.3 Natural numbers

This subsection has two parts: *Basic facts* (§0.7.3.1) and *Deciding whether a string is a natural
number* (§0.7.3.2).

#### 0.7.3.1 Basic facts

**Theorem 0.17 (natural numbers).**

1. (***Number induction***) For every formula $\varphi$:

   $$\varphi[\mathsf 0/n] \curlywedge \bigwedge n : \mathsf N\ \ (\varphi \Rightarrow \varphi[\mathsf S\ n/n]) \Rightarrow \bigwedge n : \mathsf N\ \ \varphi$$

   Here $\varphi$ is used as a statement about $n,$ and is any formula of the extension at hand: the
   arithmetical extension or any further extension. For a formula with marks of a further
   extension, this does not follow from Lemma 0.19. It follows because the proof below, from
   Theorem 0.12, works in every extension.

2. $\mathsf S\ n \not\equiv \mathsf 0$
3. $\mathsf S\ m \equiv \mathsf S\ n \Rightarrow m \equiv n$
4. $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow \mathsf N(m + n)$
5. $\mathsf N(\mathsf{len}(x))$

*Proof.*

1. This is structural induction for $\mathsf N,$ with $n$ for $x.$ The constructors are
   $\mathsf 0 : \mathsf N$ and $\mathsf S : \mathsf N \to \mathsf N.$ For $x_1,$ we take the first
   of the variables $\mathsf v_0, \mathsf v_1, \dots$ that is not $n$ and does not occur in
   $\varphi.$ The premise $\chi_{\mathsf 0}$ is $\varphi[\mathsf 0/n].$ The premise
   $\chi_{\mathsf S}$ is
   $\bigwedge x_1\ (\mathsf N(x_1) \curlywedge \varphi[x_1/n] \Rightarrow \varphi[\mathsf S\ x_1/n]),$
   and follows from the second premise of the statement, with $x_1$ for $n.$ Here
   $\varphi[\mathsf S\ n/n][x_1/n]$ is $\varphi[\mathsf S\ x_1/n]$ by Lemma 0.2, part 3.
2. By distinctness.
3. By the Constant stipulation and S2.
4. Suppose $\mathsf N(m).$ By number induction on $n.$ For $\mathsf 0,$
   $m + \mathsf 0 \equiv m,$ which is a natural number. Suppose $\mathsf N(n)$ and
   $\mathsf N(m + n).$ Then $m + \mathsf S\ n \equiv \mathsf S\ (m + n),$ which is a natural
   number by Formation.
5. By string induction on $x.$ For $\epsilon,$ the length is $\mathsf 0.$ If $z$ is a symbol
   and $\mathsf N(\mathsf{len}(x)),$ then
   $\mathsf{len}(z\ x) \equiv \mathsf S\ \mathsf{len}(x)$ is a natural number by Formation. ∎

#### 0.7.3.2 Deciding whether a string is a natural number

**Lemma 0.18 (being a natural number is decidable).**

1. $\mathsf N(\mathsf 0\ x) \Rightarrow x \equiv \epsilon$
2. $\mathsf{Sym}(z) \curlywedge z \not\equiv \mathsf 0 \curlywedge \mathsf N(z\ x) \Rightarrow z \equiv \mathsf S \curlywedge \mathsf N(x)$
3. $\mathsf N(x) \curlyvee \sim\negthinspace\mathsf N(x)$

**Remark.** Parts 1 and 2 say what the rest of a natural number is, once its first symbol is known.
Part 3 uses them in a string induction.

*Proof of parts 1 and 2.*

1. Part 1.
   1. Let $x$ be any string, and suppose $\mathsf N(\mathsf 0\ x).$
   2. $\mathsf 0\ x \equiv \mathsf 0,$ or there is an $x_1$ with $\mathsf N(x_1)$ and $\mathsf 0\ x \equiv \mathsf S\ x_1$ [Exhaustion of $D_{\mathsf N},$ with $\mathsf 0\ x$ for $y,$ from the supposition 1.1].
   3. Case $\mathsf 0\ x \equiv \mathsf 0.$
      1. $\mathsf 0\ \epsilon \equiv \mathsf 0$ [Theorem 0.7, with $\mathsf 0$ for $x$], so $\mathsf 0\ x \equiv \mathsf 0\ \epsilon$ [equality, with the case], so $x \equiv \epsilon$ [S2, with $\mathsf 0,$ $\mathsf 0,$ $x$ and $\epsilon$ for $x,$ $y,$ $u$ and $v,$ using Constant].
   4. Case: there is an $x_1$ with $\mathsf N(x_1)$ and $\mathsf 0\ x \equiv \mathsf S\ x_1.$ Take such an $x_1.$
      1. $\mathsf 0 \equiv \mathsf S$ [S2, with $\mathsf 0,$ $\mathsf S,$ $x$ and $x_1$ for $x,$ $y,$ $u$ and $v,$ using the case and Constant], so $\sharp$ [by $\Rightarrow$ elimination, with Difference], so $x \equiv \epsilon$ [by $\sharp$ elimination].
      2. $x \equiv \epsilon$ [by $\bigvee$ elimination, from 1.4.1. The variable $x_1$ is not free in this formula].
   5. $x \equiv \epsilon$ [by $\curlyvee$ elimination on 1.2. Both cases end with this formula: 1.3.1 and 1.4.2].
   6. $\mathsf N(\mathsf 0\ x) \Rightarrow x \equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition 1.1].
   7. The closure of this formula [by $\bigwedge$ introduction, announced in 1.1. No assumption is left].
2. Part 2.
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z),$ $z \not\equiv \mathsf 0$ and $\mathsf N(z\ x).$
   2. $z\ x \equiv \mathsf 0,$ or there is an $x_1$ with $\mathsf N(x_1)$ and $z\ x \equiv \mathsf S\ x_1$ [Exhaustion of $D_{\mathsf N},$ with $z\ x$ for $y,$ from the supposition $\mathsf N(z\ x)$ of 2.1].
   3. Case $z\ x \equiv \mathsf 0.$
      1. $\mathsf 0\ \epsilon \equiv \mathsf 0$ [Theorem 0.7, with $\mathsf 0$ for $x$], so $z\ x \equiv \mathsf 0\ \epsilon$ [equality, with the case], so $z \equiv \mathsf 0$ [S2, with $z,$ $\mathsf 0,$ $x$ and $\epsilon$ for $x,$ $y,$ $u$ and $v,$ using Constant], so $\sharp$ [by $\Rightarrow$ elimination, with the supposition $z \not\equiv \mathsf 0$], so $z \equiv \mathsf S \curlywedge \mathsf N(x)$ [by $\sharp$ elimination].
   4. Case: there is an $x_1$ with $\mathsf N(x_1)$ and $z\ x \equiv \mathsf S\ x_1.$ Take such an $x_1.$
      1. $z \equiv \mathsf S$ and $x \equiv x_1$ [S2, with $z,$ $\mathsf S,$ $x$ and $x_1$ for $x,$ $y,$ $u$ and $v,$ using the case and Constant], so $z \equiv \mathsf S \curlywedge \mathsf N(x)$ [equality and conjunctions, with $\mathsf N(x_1)$ from the case].
      2. $z \equiv \mathsf S \curlywedge \mathsf N(x)$ [by $\bigvee$ elimination, from 2.4.1. The variable $x_1$ is not free in this formula].
   5. $z \equiv \mathsf S \curlywedge \mathsf N(x)$ [by $\curlyvee$ elimination on 2.2. Both cases end with this formula: 2.3.1 and 2.4.2].
   6. The formula of part 2 [by $\Rightarrow$ introduction, which ends the suppositions 2.1].
   7. The closure of this formula [by $\bigwedge$ introduction, twice, announced in 2.1. No assumption is left]. ∎

*Proof of part 3.* By string induction on $x,$ with $\varphi$ the formula
$\mathsf N(x) \curlyvee \sim\negthinspace\mathsf N(x).$ Let $\theta$ be $\varphi[z\ x/x],$ that is,
$\mathsf N(z\ x) \curlyvee \sim\negthinspace\mathsf N(z\ x).$

1. *Base.* We show $\varphi[\epsilon/x]$:
   1. $\sim\negthinspace\mathsf N(\epsilon)$ [Lemma 0.11, for $\mathsf N$], so $\mathsf N(\epsilon) \curlyvee \sim\negthinspace\mathsf N(\epsilon)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $z$ and $x$ be any strings, and suppose $\mathsf{Sym}(z)$ and $\varphi$ (the induction hypothesis).
   2. $z \equiv \mathsf 0 \curlyvee z \not\equiv \mathsf 0$ [Theorem 0.10, with $z$ for $x$ and $\mathsf 0$ for $y$]. We prove $\theta$ in each case.
   3. Case $z \equiv \mathsf 0.$
      1. $x \equiv \epsilon \curlyvee x \not\equiv \epsilon$ [Theorem 0.10, with $\epsilon$ for $y$].
      2. Case $x \equiv \epsilon.$
         1. $\mathsf N(\mathsf 0)$ [Formation for $\mathsf 0$], so $\mathsf N(\mathsf 0\ \epsilon)$ [equality, with Theorem 0.7, with $\mathsf 0$ for $x$], so $\mathsf N(z\ x)$ [equality, with the cases $z \equiv \mathsf 0$ and $x \equiv \epsilon$], so $\theta$ [by $\curlyvee$ introduction].
      3. Case $x \not\equiv \epsilon.$
         1. Suppose $\mathsf N(z\ x).$
         2. $\mathsf N(\mathsf 0\ x)$ [equality, with the supposition 2.3.3.1 and the case $z \equiv \mathsf 0$], so $x \equiv \epsilon$ [part 1], so $\sharp$ [by $\Rightarrow$ elimination, with the case $x \not\equiv \epsilon$].
         3. $\sim\negthinspace\mathsf N(z\ x)$ [by $\Rightarrow$ introduction, which ends the supposition 2.3.3.1].
         4. $\theta$ [by $\curlyvee$ introduction, from 2.3.3.3].
      4. $\theta$ [by $\curlyvee$ elimination on 2.3.1. Both cases end with this formula: 2.3.2.1 and 2.3.3.4].
   4. Case $z \not\equiv \mathsf 0.$
      1. $z \equiv \mathsf S \curlyvee z \not\equiv \mathsf S$ [Theorem 0.10, with $z$ for $x$ and $\mathsf S$ for $y$].
      2. Case $z \equiv \mathsf S.$ By the induction hypothesis, there are two cases again.
         1. Case $\mathsf N(x).$
            1. $\mathsf N(\mathsf S\ x)$ [Formation for $\mathsf S,$ with $x$ for $x_1,$ from the case $\mathsf N(x)$], so $\mathsf N(z\ x)$ [equality, with the case $z \equiv \mathsf S$], so $\theta$ [by $\curlyvee$ introduction].
         2. Case $\sim\negthinspace\mathsf N(x).$
            1. Suppose $\mathsf N(z\ x).$
            2. $\mathsf N(x)$ [part 2, from the case $z \not\equiv \mathsf 0$ and the supposition 2.4.2.2.1], so $\sharp$ [by $\Rightarrow$ elimination, with the case $\sim\negthinspace\mathsf N(x)$].
            3. $\sim\negthinspace\mathsf N(z\ x)$ [by $\Rightarrow$ introduction, which ends the supposition 2.4.2.2.1].
            4. $\theta$ [by $\curlyvee$ introduction, from 2.4.2.2.3].
         3. $\theta$ [by $\curlyvee$ elimination on the induction hypothesis. Both cases end with this formula: 2.4.2.1.1 and 2.4.2.2.4].
      3. Case $z \not\equiv \mathsf S.$
         1. Suppose $\mathsf N(z\ x).$
         2. $z \equiv \mathsf S$ [part 2, from the case $z \not\equiv \mathsf 0$ and the supposition 2.4.3.1], so $\sharp$ [by $\Rightarrow$ elimination, with the case $z \not\equiv \mathsf S$].
         3. $\sim\negthinspace\mathsf N(z\ x)$ [by $\Rightarrow$ introduction, which ends the supposition 2.4.3.1].
         4. $\theta$ [by $\curlyvee$ introduction, from 2.4.3.3].
      4. $\theta$ [by $\curlyvee$ elimination on 2.4.1. Both cases end with this formula: 2.4.2.3 and 2.4.3.4].
   5. $\theta$ [by $\curlyvee$ elimination on 2.2. Both cases end with this formula: 2.3.4 and 2.4.4].
   6. $\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x]$ [by $\Rightarrow$ introduction, which ends the supposition 2.1].
   7. $\bigwedge z \bigwedge x\ (\mathsf{Sym}(z) \curlywedge \varphi \Rightarrow \varphi[z\ x/x])$ [by $\bigwedge$ introduction, twice, announced in 2.1].
3. $\bigwedge x\ \varphi$ [by $\Rightarrow$ elimination, with SI, from 1.1 and 2.7]. ∎

### 0.7.4 Further definitions

**Lemma 0.19 (further definitions).** Every theorem of $\mathbf M(D_1, \dots, D_k)$ is a theorem of
$\mathbf M(D_1, \dots, D_k, D_{k+1}).$

*Proof.* Every formula of the first theory is a formula of the second. So every axiom of the first,
including each instance of SI, is an axiom of the second. Every defining stipulation of the first is
one of the second, and the rules are the same. So every proof in the first theory is a proof in the
second. ∎

### 0.7.5 Example: truth of object-level formulas

This subsection has five parts: *Truth values and truth assignments* (§0.7.5.1), *Helpers: first
symbol and rest* (§0.7.5.2), *Lookup* (§0.7.5.3), *The truth value* (§0.7.5.4), and *Implication*
(§0.7.5.5).

For the meta-level theories, the object-level formulas of §0.5.2.4, which make up the class that
$\mathsf{Form}$ denotes, are only strings. This subsection shows how an extension can say when such
a string counts as true, and proves that $\mathsf{imp}$ then behaves as "*if* …, *then* …".

**The extension used.** We start from the arithmetical extension, and add $D_{\mathsf{Form}}$ to it.
In §0.5.2.4, $D_{\mathsf{Form}}$ was added to $\mathbf M(D_{\mathsf N}).$ Its stipulations are the
same here. Of the stipulations of a definition, only Difference depends on the extension to which
the definition is added, because it compares the new constants with all earlier ones. But $D_+$ and
$D_{\mathsf{len}}$ add no constants.

#### 0.7.5.1 Truth values and truth assignments

As ***truth values***, we use two symbols that we already have: $\mathsf S$ for true, and
$\mathsf 0$ for false.

**Definition 0.9 (truth assignment).** A ***truth assignment*** is a string $v$ whose symbols are
truth values. Its symbols are numbered from the front, starting with 0. The symbol at position $k$
is the truth value of the atomic formula $\mathsf p\ n,$ where $n$ represents $k$ (§0.5.2.3). If $v$
has no symbol at position $k,$ then $\mathsf p\ n$ is false.

**Example.** Let $v$ be $\mathsf S\ \mathsf 0.$ Then:

- $\mathsf p\ \mathsf 0$ is true: position 0 holds $\mathsf S;$
- $\mathsf p\ \mathsf S\ \mathsf 0$ is false: position 1 holds $\mathsf 0;$
- $\mathsf p\ \mathsf S\ \mathsf S\ \mathsf 0$ is false: there is no position 2.

Here $\mathsf p\ \mathsf S\ \mathsf 0$ is $\mathsf p\ n$ with $\mathsf S\ \mathsf 0$ for $n,$
because $\mathsf p\ \mathsf S\ \mathsf 0 \equiv \mathsf p\ (\mathsf S\ \mathsf 0)$ by regrouping
(§0.6.1.6). The same holds for $\mathsf p\ \mathsf S\ \mathsf S\ \mathsf 0.$

#### 0.7.5.2 Helpers: first symbol and rest

- *Purpose.* $\mathsf{hd}(x)$ is the first symbol of $x,$ and $\mathsf{tl}(x)$ is the rest of $x.$
  Both function marks have arity 1.
- *Idea.* Every string is empty or begins with a symbol (Theorem 0.8):
  - the empty string has no first symbol. We let $\mathsf{hd}(\epsilon)$ be $\mathsf 0,$ so that
    positions past the end of a truth assignment count as false, and $\mathsf{tl}(\epsilon)$ be
    $\epsilon;$
  - the first symbol of $z\ x,$ for a symbol $z,$ is $z,$ and the rest is $x.$
- *Form.* Recursion on strings (form (b)), with no parameters. Neither definition has a recursive
  call.
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{hd}}$ (first symbol), added to
  $\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_{\mathsf{Form}})$:

  | Label | Stipulation |
  |---|---|
  | Empty | $\mathsf{hd}(\epsilon) \equiv \mathsf 0$ |
  | Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{hd}(z\ x) \equiv z$ |

  **Stipulations of** $D_{\mathsf{tl}}$ (rest), added after $D_{\mathsf{hd}}$:

  | Label | Stipulation |
  |---|---|
  | Empty | $\mathsf{tl}(\epsilon) \equiv \epsilon$ |
  | Symbol | $\mathsf{Sym}(z) \Rightarrow \mathsf{tl}(z\ x) \equiv x$ |

- *Example.* The first symbol and the rest of $\mathsf S\ \mathsf 0$:

  | Term | Value | Stipulation used |
  |---|---|---|
  | $\mathsf{hd}(\mathsf S\ \mathsf 0)$ | $\mathsf S$ | Symbol of $D_{\mathsf{hd}},$ with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |
  | $\mathsf{tl}(\mathsf S\ \mathsf 0)$ | $\mathsf 0$ | Symbol of $D_{\mathsf{tl}},$ with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |

#### 0.7.5.3 Lookup

- *Purpose.* $\mathsf{at}(v, n)$ is the truth value that the truth assignment $v$ gives to the
  atomic formula $\mathsf p\ n.$ The function mark $\mathsf{at}$ has arity 2. The values for strings
  $v$ that are not truth assignments are not used.
- *Idea.* Step along $v$ while counting $n$ down:
  - if $n$ is $\mathsf 0,$ the value is the first symbol of $v,$ that is, $\mathsf{hd}(v);$
  - if $n$ is $\mathsf S\ m$ for a natural number $m,$ drop the first symbol of $v,$ and look up $m$
    in the rest: the value is $\mathsf{at}(\mathsf{tl}(v), m);$
  - if $n$ is not a natural number, the value is $\epsilon.$

  So if $n$ represents $k,$ the value is the symbol of $v$ at position $k,$ and $\mathsf 0$ if there
  is none, by induction on $k$ (§0.1.2.1). This is what Definition 0.9 says.
- *Form.* Structural recursion (form (c)) for $\mathsf N,$ with the parameter $v$ and the recursion
  argument $n.$ The condition on recursive calls holds: the only one,
  $\mathsf{at}(\mathsf{tl}(v), m),$ has the variable $m$ itself as its recursion argument, and the
  signature $\mathsf S : \mathsf N \to \mathsf N$ gives $m$ the class mark $\mathsf N.$
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{at}}$ (lookup), added after $D_{\mathsf{tl}}$:

  | Label | Stipulation |
  |---|---|
  | Constructor for $\mathsf 0$ | $\mathsf{at}(v, \mathsf 0) \equiv \mathsf{hd}(v)$ |
  | Constructor for $\mathsf S$ | $\mathsf N(m) \Rightarrow \mathsf{at}(v, \mathsf S\ m) \equiv \mathsf{at}(\mathsf{tl}(v), m)$ |
  | Outside | $\sim\negthinspace\mathsf N(n) \Rightarrow \mathsf{at}(v, n) \equiv \epsilon$ |

- *Example.* The value of $\mathsf p\ \mathsf S\ \mathsf 0$ under $\mathsf S\ \mathsf 0,$ where
  $\mathsf 0$ is a natural number by Formation:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf{at}(\mathsf S\ \mathsf 0, \mathsf S\ \mathsf 0)$ | |
  | $\equiv \mathsf{at}(\mathsf{tl}(\mathsf S\ \mathsf 0), \mathsf 0)$ | Constructor for $\mathsf S,$ with $\mathsf 0$ for $m$ |
  | $\equiv \mathsf{at}(\mathsf 0, \mathsf 0)$ | Symbol of $D_{\mathsf{tl}},$ with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |
  | $\equiv \mathsf{hd}(\mathsf 0)$ | Constructor for $\mathsf 0$ |
  | $\equiv \mathsf 0$ | Symbol of $D_{\mathsf{hd}},$ with $\mathsf 0$ for $z$ and $\epsilon$ for $x,$ since $\mathsf 0 \equiv \mathsf 0\ \epsilon$ (Theorem 0.7) |

  So $\mathsf p\ \mathsf S\ \mathsf 0$ is false under $\mathsf S\ \mathsf 0,$ as in the example of
  §0.7.5.1.

#### 0.7.5.4 The truth value

- *Purpose.* $\mathsf{tr}(v, x)$ is the truth value of the object-level formula $x$ under the truth
  assignment $v.$ The function mark $\mathsf{tr}$ has arity 2.
- *Idea.* Follow the way in which $x$ is built as an object-level formula:
  - an atomic formula $\mathsf p\ n$ has the truth value that $v$ gives to it, $\mathsf{at}(v, n);$
  - an implication $\mathsf{imp}\ x\ y$ has the truth value of $y$ if $x$ is true, and is true
    otherwise;
  - if $x$ is not an object-level formula, the value is $\epsilon.$
- *Form.* Structural recursion (form (c)) for $\mathsf{Form},$ with the parameter $v$ and the
  recursion argument $x.$ The second case uses $\mathsf{cond}$: its value is its third argument if
  the first two are the same, and its fourth otherwise (§0.4.3).
- *Stipulations.*

  **Stipulations of** $D_{\mathsf{tr}}$ (truth value), added after $D_{\mathsf{at}}$:

  | Label | Stipulation |
  |---|---|
  | Constructor for $\mathsf p$ | $\mathsf N(n) \Rightarrow \mathsf{tr}(v, \mathsf p\ n) \equiv \mathsf{at}(v, n)$ |
  | Constructor for $\mathsf{imp}$ | $\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow \mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf{cond}(\mathsf{tr}(v, x), \mathsf S, \mathsf{tr}(v, y), \mathsf S)$ |
  | Outside | $\sim\negthinspace\mathsf{Form}(x) \Rightarrow \mathsf{tr}(v, x) \equiv \epsilon$ |

- *Example.* Let $v$ be $\mathsf S\ \mathsf 0,$ as in §0.7.5.1. We compute the truth value of the
  implication $\mathsf{imp}\ (\mathsf p\ \mathsf 0)\ (\mathsf p\ \mathsf S\ \mathsf 0).$ Its parts
  are object-level formulas by Formation, with a regrouping for the second one.

  | Term | Stipulation used |
  |---|---|
  | $\mathsf{tr}(v, \mathsf{imp}\ (\mathsf p\ \mathsf 0)\ (\mathsf p\ \mathsf S\ \mathsf 0))$ | |
  | $\equiv \mathsf{cond}(\mathsf{tr}(v, \mathsf p\ \mathsf 0), \mathsf S, \mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0), \mathsf S)$ | Constructor for $\mathsf{imp},$ with $\mathsf p\ \mathsf 0$ for $x$ and $\mathsf p\ \mathsf S\ \mathsf 0$ for $y$ |
  | $\equiv \mathsf{cond}(\mathsf{at}(v, \mathsf 0), \mathsf S, \mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0), \mathsf S)$ | Constructor for $\mathsf p,$ with $\mathsf 0$ for $n$ |
  | $\equiv \mathsf{cond}(\mathsf{hd}(v), \mathsf S, \mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0), \mathsf S)$ | Constructor for $\mathsf 0$ of $D_{\mathsf{at}}$ |
  | $\equiv \mathsf{cond}(\mathsf S, \mathsf S, \mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0), \mathsf S)$ | Symbol of $D_{\mathsf{hd}},$ with $\mathsf S$ for $z$ and $\mathsf 0$ for $x$ |
  | $\equiv \mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0)$ | Ca, with $\mathsf S$ for $x,$ $y$ and $v,$ and $\mathsf{tr}(v, \mathsf p\ \mathsf S\ \mathsf 0)$ for $u$ |
  | $\equiv \mathsf{at}(v, \mathsf S\ \mathsf 0)$ | regrouping; then Constructor for $\mathsf p,$ with $\mathsf S\ \mathsf 0$ for $n$ |
  | $\equiv \mathsf 0$ | the example of §0.7.5.3 |

  So the implication is false: its premise $\mathsf p\ \mathsf 0$ is true, and its conclusion
  $\mathsf p\ \mathsf S\ \mathsf 0$ is false. In the same way,
  $\mathsf{imp}\ (\mathsf p\ \mathsf S\ \mathsf 0)\ (\mathsf p\ \mathsf 0)$ has the truth value
  $\mathsf{cond}(\mathsf 0, \mathsf S, \mathsf S, \mathsf S).$ This is $\mathsf S$ by Cb, since
  $\mathsf 0 \not\equiv \mathsf S$ by Difference of $D_{\mathsf N}.$ So this implication is true.

All these definitions together give the extension
$\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_{\mathsf{Form}}, D_{\mathsf{hd}}, D_{\mathsf{tl}}, D_{\mathsf{at}}, D_{\mathsf{tr}}).$

#### 0.7.5.5 Implication

The stipulations say what the new marks mean. They say nothing about the meaning of an object-level
formula $x$ itself, which remains a string. But with the new marks, the extension has the formula
$\mathsf{tr}(v, x) \equiv \mathsf S,$ which says that $x$ is true under $v.$ In this sense, the
definitions give a meaning to object-level formulas: they say under which truth assignments each of
them is true. The following theorem shows that $\mathsf{imp}$ then means "*if* …, *then* …".

**Theorem 0.20 (implication).** In the extension above:

$$\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow (\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf S \Leftrightarrow (\mathsf{tr}(v, x) \equiv \mathsf S \Rightarrow \mathsf{tr}(v, y) \equiv \mathsf S))$$

*Proof.* Let $\chi$ be $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf S,$ and $\theta$ be
$\mathsf{tr}(v, x) \equiv \mathsf S \Rightarrow \mathsf{tr}(v, y) \equiv \mathsf S.$ By §0.2.4,
$\chi \Leftrightarrow \theta$ is
$(\chi \Rightarrow \theta) \curlywedge (\theta \Rightarrow \chi).$ Let $t$ be the term
$\mathsf{cond}(\mathsf{tr}(v, x), \mathsf S, \mathsf{tr}(v, y), \mathsf S).$

1. Suppose $\mathsf{Form}(x)$ and $\mathsf{Form}(y).$
2. $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv t$ [Constructor for $\mathsf{imp}$ of $D_{\mathsf{tr}},$ with the supposition 1].
3. $\mathsf{tr}(v, x) \equiv \mathsf S \curlyvee \mathsf{tr}(v, x) \not\equiv \mathsf S$ [Theorem 0.10, with $\mathsf{tr}(v, x)$ for $x$ and $\mathsf S$ for $y$]. We prove $\chi \Leftrightarrow \theta$ in each case.
4. Case $\mathsf{tr}(v, x) \equiv \mathsf S.$
   1. $t \equiv \mathsf{tr}(v, y)$ [Ca, with $\mathsf{tr}(v, x),$ $\mathsf S,$ $\mathsf{tr}(v, y)$ and $\mathsf S$ for $x,$ $y,$ $u$ and $v,$ using the case].
   2. $\mathsf{tr}(v, \mathsf{imp}\ x\ y) \equiv \mathsf{tr}(v, y)$ [Transitivity, from 2 and 4.1].
   3. Suppose $\chi.$
      1. Suppose $\mathsf{tr}(v, x) \equiv \mathsf S.$
      2. $\mathsf{tr}(v, y) \equiv \mathsf S$ [equality, from 4.2 and the supposition 4.3].
      3. $\theta$ [by $\Rightarrow$ introduction, which ends the supposition 4.3.1].
   4. $\chi \Rightarrow \theta$ [by $\Rightarrow$ introduction, which ends the supposition 4.3].
   5. Suppose $\theta.$
      1. $\mathsf{tr}(v, y) \equiv \mathsf S$ [by $\Rightarrow$ elimination, from the supposition 4.5 and the case].
      2. $\chi$ [equality, from 4.2 and 4.5.1].
   6. $\theta \Rightarrow \chi$ [by $\Rightarrow$ introduction, which ends the supposition 4.5].
   7. $\chi \Leftrightarrow \theta$ [by $\curlywedge$ introduction, from 4.4 and 4.6].
5. Case $\mathsf{tr}(v, x) \not\equiv \mathsf S.$
   1. $t \equiv \mathsf S$ [Cb, with the same terms as in 4.1, using the case].
   2. $\chi$ [Transitivity, from 2 and 5.1].
   3. Suppose $\mathsf{tr}(v, x) \equiv \mathsf S.$
      1. $\sharp$ [by $\Rightarrow$ elimination, from the case and the supposition 5.3].
      2. $\mathsf{tr}(v, y) \equiv \mathsf S$ [by $\sharp$ elimination, from 5.3.1].
   4. $\theta$ [by $\Rightarrow$ introduction, which ends the supposition 5.3].
   5. Suppose $\chi.$
      1. $\theta$ [5.4].
   6. $\chi \Rightarrow \theta$ [by $\Rightarrow$ introduction, which ends the supposition 5.5].
   7. Suppose $\theta.$
      1. $\chi$ [5.2].
   8. $\theta \Rightarrow \chi$ [by $\Rightarrow$ introduction, which ends the supposition 5.7].
   9. $\chi \Leftrightarrow \theta$ [by $\curlywedge$ introduction, from 5.6 and 5.8].
6. $\chi \Leftrightarrow \theta$ [by $\curlyvee$ elimination on 3. Both cases end with this formula: 4.7 and 5.9].
7. $\mathsf{Form}(x) \curlywedge \mathsf{Form}(y) \Rightarrow (\chi \Leftrightarrow \theta)$ [by $\Rightarrow$ introduction, which ends the supposition 1].
8. The closure of this formula, which is the theorem [by $\bigwedge$ introduction, once for each of $v,$ $x$ and $y.$ No assumption is left, so they are not free in any]. ∎

**Remark.** In case 5, steps 5.5 and 5.7 suppose a formula and then repeat a formula that is already
true. This is how $\Rightarrow$ introduction gives $\varphi \Rightarrow \psi$ when $\psi$ is true
anyway.

## 0.8 What can be proved about natural numbers

This section has five parts: *Heyting arithmetic* (§0.8.1), *Multiplication in an extension*
(§0.8.2), *The translation* (§0.8.3), *Why the translations of theorems can be proved* (§0.8.4), and
*The converse* (§0.8.5).

How much can the meta-level theories prove about natural numbers? We compare them with *Heyting
arithmetic* (§0.8.1), the usual first-order intuitionistic theory of the natural numbers. We show
that an extension of $\mathbf M$ proves every theorem of that theory that has no free variables,
once the theorem is written in the language of the extension (§0.8.3). We expect that the meta-level
theories prove nothing more about numbers.

### 0.8.1 Heyting arithmetic

***Heyting arithmetic*** is a first-order intuitionistic theory of the natural numbers of §0.1.1.
Its variables range over these numbers only. It is neither a meta-level theory nor an object-level
system of this text: we only compare the meta-level theories with it. We write it with marks that we
already have, and with a function mark $\cdot$ of arity 2 for multiplication. So its terms and
formulas are also terms and formulas of the extension of §0.8.2. As in §0.2.3.1, they are defined by
recursion on the length:

- Its terms are the variables, $\mathsf 0,$ and $\mathsf S\ t,$ $(s + t)$ and $(s \cdot t)$ for such
  terms $s$ and $t.$ As before, $\mathsf S\ t$ stands for $\ast(\mathsf S, t).$ In Heyting
  arithmetic, it is the ***successor*** of $t,$ the number that follows it. The mark $\cdot$ is
  stronger than $+$ and weaker than concatenation, so $m \cdot \mathsf S\ n$ is
  $m \cdot (\mathsf S\ n).$
- Its formulas are formed from equations $s \equiv t$ between such terms, with the logical marks.
- Its rules of logic are those of §0.3, without Stipulation.
- Its axioms are the closures (§0.4.1.1) of the instances of the following schemas:

| Axiom | In words |
|---|---|
| $\mathsf S\ n \not\equiv \mathsf 0$ | 0 is not a successor. |
| $\mathsf S\ m \equiv \mathsf S\ n \Rightarrow m \equiv n$ | Numbers with the same successor are the same. |
| $m + \mathsf 0 \equiv m$ and $m + \mathsf S\ n \equiv \mathsf S\ (m + n)$ | How to compute sums |
| $m \cdot \mathsf 0 \equiv \mathsf 0$ and $m \cdot \mathsf S\ n \equiv (m \cdot n) + m$ | How to compute products |
| $\varphi[\mathsf 0/n] \curlywedge \bigwedge n\ (\varphi \Rightarrow \varphi[\mathsf S\ n/n]) \Rightarrow \bigwedge n\ \varphi$ | Induction, for each formula $\varphi$ of Heyting arithmetic |

### 0.8.2 Multiplication in an extension

The arithmetical extension has no mark for multiplication. We extend it by a definition of one,
which has the same form as that of $+$ (§0.5.3.5).

- *Purpose.* For natural numbers $m$ and $n,$ the value is their product. The function mark $\cdot$
  has arity 2.
- *Notation.* $(s \cdot t)$ stands for $\cdot(s, t).$ Parentheses are omitted as in §0.8.1.
- *Idea.* Follow the way in which $n$ is built as a natural number:
  - if $n$ is $\mathsf 0,$ the value is $\mathsf 0;$
  - if $n$ is $\mathsf S\ n'$ for a natural number $n',$ the value is $(m \cdot n') + m;$
  - if $m$ or $n$ is not a natural number, the value is $\epsilon.$
- *Form.* Structural recursion (form (c)) for $\mathsf N,$ with the parameter $m : \mathsf N$ and
  the recursion argument $n.$
- *Stipulations.*

  **Stipulations of** $D_\cdot$ (multiplication), added to the arithmetical extension:

  | Label | Stipulation |
  |---|---|
  | Constructor for $\mathsf 0$ | $\mathsf N(m) \Rightarrow m \cdot \mathsf 0 \equiv \mathsf 0$ |
  | Constructor for $\mathsf S$ | $\mathsf N(m) \curlywedge \mathsf N(n) \Rightarrow m \cdot \mathsf S\ n \equiv (m \cdot n) + m$ |
  | Outside | $\sim\negthinspace(\mathsf N(m) \curlywedge \mathsf N(n)) \Rightarrow m \cdot n \equiv \epsilon$ |

- *Example.* One times one is one, where $\mathsf 0$ and $\mathsf S\ \mathsf 0$ are natural numbers
  by Formation:

  | Term | Stipulation used |
  |---|---|
  | $\mathsf S\ \mathsf 0 \cdot \mathsf S\ \mathsf 0$ | |
  | $\equiv (\mathsf S\ \mathsf 0 \cdot \mathsf 0) + \mathsf S\ \mathsf 0$ | Constructor for $\mathsf S,$ with $\mathsf S\ \mathsf 0$ for $m$ and $\mathsf 0$ for $n$ |
  | $\equiv \mathsf 0 + \mathsf S\ \mathsf 0$ | Constructor for $\mathsf 0,$ with $\mathsf S\ \mathsf 0$ for $m$ |
  | $\equiv \mathsf S\ (\mathsf 0 + \mathsf 0)$ | Constructor for $\mathsf S$ of $D_+,$ with $\mathsf 0$ for $m$ and for $n$ |
  | $\equiv \mathsf S\ \mathsf 0$ | Constructor for $\mathsf 0$ of $D_+,$ with $\mathsf 0$ for $m$ |

The result is called the ***extension with multiplication***.

### 0.8.3 The translation

The variables of the extension range over all strings, and not only over numbers. The
***translation*** of a formula of Heyting arithmetic is obtained by replacing each $\bigwedge n$ by
$\bigwedge n : \mathsf N,$ and each $\bigvee n$ by $\bigvee n : \mathsf N.$ Everything else stays as
it is.

**Example.** The translation of $\bigwedge m \bigwedge n\ \ m + n \equiv n + m$ is:

$$\bigwedge m : \mathsf N\ \bigwedge n : \mathsf N\ \ m + n \equiv n + m$$

### 0.8.4 Why the translations of theorems can be proved

**Theorem 0.21 (Heyting arithmetic).** If a formula without free variables is a theorem of Heyting
arithmetic, then its translation is a theorem of the extension with multiplication.

**Remark.** The formula must not have free variables, because the translation does not restrict
these to numbers. For example, the formula $n + \mathsf 0 \equiv n,$ in which $n$ is free, is
provable in Heyting arithmetic. In the extension, it is not: with $\mathsf S$ for $n,$ it would give
$\mathsf S + \mathsf 0 \equiv \mathsf S.$ But $\mathsf S + \mathsf 0 \equiv \epsilon$ by Outside,
since $\mathsf S$ is not a natural number (§0.5.3.8), and $\mathsf S \not\equiv \epsilon.$ So
$\sharp$ would be a theorem, contrary to Corollary 0.27.

*Proof.* This proof is from the outside. Suppose that $\Gamma \vdash \varphi$ holds in
Heyting arithmetic. Let $\psi$ be the translation of $\varphi,$ and let $\Delta$ be the list of the
translations of the formulas of $\Gamma,$ followed by $\mathsf N(x)$ for each variable $x$ that is
free in $\Gamma$ or in $\varphi.$ We show that $\Delta \vdash \psi$ holds in the extension. For a
formula $\varphi$ without free variables, and with no assumptions, this is the theorem.

1. Every term $t$ of Heyting arithmetic is a natural number if its variables are: $\mathsf N(t)$ is provable from the formulas $\mathsf N(x)$ for the variables $x$ of $t.$ We show this by induction on the length of $t.$ For a variable, it is Assumption. For $\mathsf 0$ and $\mathsf S\ t,$ it is Formation for $\mathsf N.$ For sums, it is part 4 of Theorem 0.17. For products, it is proved like part 4, by number induction on $n$: $m \cdot \mathsf 0$ is $\mathsf 0,$ and $m \cdot \mathsf S\ n$ is the sum of the natural numbers $m \cdot n$ and $m.$
2. Translation and substitution can be exchanged: the translation of $\varphi[t/x]$ is $\psi[t/x].$ We show this by induction on the length of $\varphi.$ The translation only adds formulas $\mathsf N(y)$ after quantifiers for $y.$ Substitution changes such a $y$ to a new variable $z$ only if $y$ is free in $t.$ Since $z$ must not occur in $t,$ it differs from $y$ anyway, and the added $\mathsf N(y)$ does not change which variable $z$ is chosen.
3. We now show that $\Delta \vdash \psi$ holds, by induction on the number of entries in a proof of $\Gamma \vdash \varphi.$ By the induction hypothesis, the corresponding statement holds for the premises of the last rule. By Weakening, we may add the assumptions $\mathsf N(x)$ for all variables $x$ that are free in the premises or in the conclusion.
   1. *Axiom.* After $\bigwedge$ and $\Rightarrow$ introduction, it remains to prove the translation of the formula shown in the table, from $\mathsf N(x)$ for its free variables $x.$ The first two axioms are parts 2 and 3 of Theorem 0.17. Those for sums and products are the Constructor stipulations of $+$ and $\cdot.$ The translation of induction for $\varphi$ is part 1 of Theorem 0.17 for the translation of $\varphi.$
   2. $\bigwedge$ *introduction and* $\bigvee$ *elimination.* $\bigwedge n : \mathsf N\ \ \varphi$ stands for $\bigwedge n\ (\mathsf N(n) \Rightarrow \varphi),$ and $\bigvee n : \mathsf N\ \ \varphi$ for $\bigvee n\ (\mathsf N(n) \curlywedge \varphi)$ (§0.2.4). So both rules allow us to use the assumption $\mathsf N(n)$ that has been added for $n.$
   3. $\bigwedge$ *elimination and* $\bigvee$ *introduction.* These rules put a term $t$ for $n.$ For the same reason, they now also need $\mathsf N(t),$ which holds by step 1. They also need step 2.
   4. *The other rules.* The same rule applies to the translations. Substitutivity also needs step 2.
4. This leaves an assumption $\mathsf N(x)$ too many for each variable $x$ that is free in a premise, but neither in $\Gamma$ nor in $\varphi.$ We remove it: $\Rightarrow$ introduction and $\bigwedge$ introduction give $\bigwedge x\ (\mathsf N(x) \Rightarrow \psi),$ and $\bigwedge$ elimination, with $\mathsf 0$ for $x,$ gives $\mathsf N(\mathsf 0) \Rightarrow \psi.$ Since $\mathsf N(\mathsf 0)$ is a stipulation, $\Rightarrow$ elimination gives $\psi.$ ∎

### 0.8.5 The converse

We expect that the meta-level theories prove nothing more about numbers: if the translation of a
formula without free variables is a theorem of an extension in which $\cdot$ is defined in this way,
then the formula is a theorem of Heyting arithmetic. To show this, one would represent each string
by a number, and replace statements about strings by statements about the numbers that represent
them. This is not done here.
