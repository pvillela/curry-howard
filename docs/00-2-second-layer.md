# Part II. The second layer: sets and functions

## 0.9 What the second layer presupposes

This section has six parts: *Sets, functions and numbers* (§0.9.1), *Conditions* (§0.9.2),
*Principles* (§0.9.3), *Sequences, strings, pairs and classes* (§0.9.4), *Induction and recursion on
numbers* (§0.9.5), and *Sources* (§0.9.6).

The second layer is needed only to say what formulas mean (§0.10), and to reason about this (§0.11).
In this section, some of the letters of §0.2.2 are used for other things. What each letter stands
for is said where it is used.

### 0.9.1 Sets, functions and numbers

The second layer speaks of the following.

- ***Sets*** and their ***elements***. The relation between an element and its set is called
  ***membership***.
  - An element may belong to several sets.
  - A set $S$ is a ***subset*** of a set $A$ if every element of $S$ is an element of $A.$
  - Two sets are the same if they have the same elements.
- Functions, which are now objects, and not only descriptions as in §0.2.1.2.
  - A function $F$ has a set $A$ as its ***domain***, and gives each element $a$ of $A$ exactly one
    value $F(a).$
  - If all its values are elements of a set $B,$ it is a function from $A$ to $B.$
  - Two functions are the same if they have the same domain and the same value for each element of
    it.
  - A function may itself be an element of a set.
- The natural numbers of §0.1, which form a set $\mathbb N.$ It has 0, the function $\mathit{succ}$
  from $\mathbb N$ to $\mathbb N$ that takes each $k$ to $k + 1,$ and the order $\le.$ For all
  numbers $k$ and $l$:
  - $k + 1$ is not 0, and $k + 1$ is $l + 1$ only if $k$ is $l;$
  - $k \le 0$ exactly when $k$ is 0;
  - $k \le l + 1$ exactly when $k \le l$ or $k$ is $l + 1.$
- The set $\lbrace 0, 1 \rbrace,$ which is formed by the numbers 0 and 1.

### 0.9.2 Conditions

The principles of §0.9.3 use ***conditions***. A condition is a string of signs, written in a small
formal language. So the first layer is enough to say what the conditions are. An element or a set is
***given*** if it has been obtained before the condition is used. A given function counts as a given
element. The language has:

- variables of its own, for which we write letters such as $v$ and $w,$ with different letters for
  different variables;
- ***names*** for given elements and given sets;
- terms. A term is a variable or a name of an element.

We write $s, t$ and $u$ for terms, $S$ for a name of a set, and $\varphi$ and $\psi$ for conditions.
The table shows the forms of conditions. As for formulas (§0.2.3.1), this is a recursion on the
length: the conditions $\varphi$ and $\psi$ in the last two rows are shorter than the whole.

| Condition | Says that |
|---|---|
| $s = t$ | $s$ and $t$ are the same |
| $s \in S$ | $s$ is an element of $S$ |
| $s \le t$ | $s$ and $t$ are numbers, and $s \le t$ |
| $t(s) = u$ | $t$ is a function, $s$ is in its domain, and its value for $s$ is $u$ |
| $(\varphi \land \psi), (\varphi \lor \psi), \lnot \varphi, (\varphi \to \psi)$ | *and*, *or*, *not*, *if … then* |
| $\forall v \in S\ \varphi, \exists v \in S\ \varphi$ | *for every*, or *for some*, element $v$ of $S,$ $\varphi$ |

The signs of the last two rows, such as $\land$ and $\forall,$ are not marks. Free and bound
variables are as for the formulas of $\mathbf M$ and its extensions (§0.2.6). A condition whose free
variables are among $v$ and $w$ ***holds for*** elements $a$ and $b$ if it is true when $v$ stands
for $a$ and $w$ for $b.$

A condition quantifies only over the elements of given sets, never over all sets. Reasoning in this
layer is ***classical***: a condition is true or false once its free variables stand for elements.
The meta-level theories are intuitionistic (§0.3). The classical reasoning of this layer is about
these theories, not in them.

### 0.9.3 Principles

This subsection has two parts: *What is given* (§0.9.3.1) and *No set of all sets* (§0.9.3.2).

#### 0.9.3.1 What is given

We take as given:

1. ***Function comprehension***. Let $A$ and $B$ be given sets, and $\varphi$ a condition whose
   free variables are among $v$ and $w.$ If, for each element $a$ of $A,$ exactly one element $b$
   of $B$ is such that $\varphi$ holds for $a$ and $b,$ then there is a function $F$ from $A$ to
   $B$ such that $\varphi$ holds for $a$ and $F(a),$ for each element $a$ of $A.$ This is a schema,
   with one principle for each condition, as SI is (§0.4).
2. ***Recursion on*** $\mathbb N.$ Let $X$ be a set, $E$ an element of $X,$ and $R$ a function from
   $X$ to $X.$ Then there is exactly one function $F$ from $\mathbb N$ to $X$ such that $F(0)$ is
   $E,$ and $F(k + 1)$ is $R(F(k))$ for every $k.$
3. ***Separation***. If $P$ is a function from a set $A$ to $\lbrace 0, 1 \rbrace,$ then there is a
   subset of $A$ whose elements are exactly the elements $a$ of $A$ with $P(a) = 1.$ Together with
   principle 1, this gives, for each condition $\varphi$ with no free variable other than $v,$ the
   subset of $A$ whose elements are those for which $\varphi$ holds. Principle 1, applied to the
   condition $((\varphi \land w = 1) \lor (\lnot \varphi \land w = 0)),$ gives a function $P$ from
   $A$ to $\lbrace 0, 1 \rbrace,$ and separation gives the subset.
4. The symbols form a set, and so do the marks (§0.2.1). There is a function from $\mathbb N$ to the
   set of marks that takes each $k$ to the variable $\mathsf v_k.$ It gives the order of the
   variables, which substitution uses (§0.2.6).
5. For all sets $A$ and $B,$ there is a set $A \cup B$ whose elements are exactly the elements of
   $A$ and the elements of $B.$
6. For all sets $A$ and $B,$ there is a set $B^A$ whose elements are exactly the functions from $A$
   to $B.$ So where we would need a set of all subsets of $A,$ we use $\lbrace 0, 1 \rbrace^A.$ For
   each subset of $A,$ exactly one of the functions in this set has the value 1 for the elements of
   the subset, and 0 for all other elements of $A.$
7. For every set $A,$ there is a set $A^\ast$ whose elements are exactly the functions from
   $\lbrace 1, \dots, k \rbrace$ to $A,$ for all numbers $k.$ Here $\lbrace 1, \dots, k \rbrace$ is
   the subset of $\mathbb N$ whose elements are the numbers $i$ with $1 \le i \le k.$ By principle
   3, the condition $(1 \le v \land v \le k)$ gives it.

#### 0.9.3.2 No set of all sets

Some sets are given, such as $\mathbb N,$ the set of symbols and the set of marks. Every other set
is formed from sets that we already have. In particular, separation only selects elements from a
given set $A,$ and no principle gives a set of all sets.

This avoids ***Russell's paradox***. Suppose that there were a set of all sets, and that we could
select from it the sets that are not elements of themselves. The set of these would be an element of
itself if and only if it is not, which is a contradiction. Here, neither step can be carried out: no
principle gives a set of all sets, and the conditions above cannot say of a variable $v$ that it is
not an element of itself, because in $s \in S,$ $S$ is the name of a given set.

### 0.9.4 Sequences, strings, pairs and classes

**Finite sequences.** A function from $\lbrace 1, \dots, k \rbrace$ to $A$ is a ***finite
sequence*** of length $k$ of elements of $A.$ Its value for $i$ is its $i$-th entry, as for a list.
If $k$ is 0, then $\lbrace 1, \dots, k \rbrace$ is empty. The only function from it to $A$ is called
the ***empty sequence***.

**Strings.** Let $A$ be the set of symbols.

- A string of length $k$ corresponds to the sequence of length $k$ whose $i$-th entry is the $i$-th
  symbol of the string. This sequence is an element of $A^\ast.$
- The concatenation of two strings corresponds to the sequence whose entries are those of the first,
  and then those of the second.
- The same holds for strings of marks, with the set of marks as $A.$

So the two layers speak of the same strings of symbols and of marks, and we identify each of them
with its sequence. In particular, a symbol, as a string, is the sequence of length 1 whose entry is
that symbol (§0.1).

**Ordered pairs.** The ***ordered pair*** $(a, b)$ of elements $a$ and $b$ is the sequence of length
2 with the entries $a$ and $b.$ For sets $A$ and $B,$ the pairs with first entry in $A$ and second
entry in $B$ form a subset $A \times B$ of $(A \cup B)^\ast.$ For a function $F$ from $A \times B,$
we write $F(a, b)$ for $F((a, b)).$

**Classes.** In this layer, a class is a subset of the set of all strings, which is $A^\ast$ for $A$
the set of symbols. For example, the strings of length 1 form a class. The variables of the
meta-level theories range over strings, and never over classes. Classes are what the class marks
denote (§0.2.1).

### 0.9.5 Induction and recursion on numbers

This subsection has two parts: *Induction* (§0.9.5.1) and *Recursion with the number of the step*
(§0.9.5.2).

#### 0.9.5.1 Induction

**Lemma 0.22 (induction on numbers).** If $P$ is a function from $\mathbb N$ to
$\lbrace 0, 1 \rbrace$ with $P(0) = 1,$ and $P(k + 1) = 1$ whenever $P(k) = 1,$ then $P(k) = 1$ for
every $k.$

*Proof.*

- By separation, there is a subset $A$ of $\mathbb N$ whose elements are the numbers $k$ with
  $P(k) = 1.$ It contains 0, and with each $k$ it contains $k + 1.$
- By function comprehension with the condition $\mathit{succ}(v) = w,$ there is a function $R$
  from $A$ to $A$ that takes each $k$ to $k + 1.$
- By recursion on $\mathbb N,$ there is a function $G$ from $\mathbb N$ to $A$ with $G(0) = 0,$ and
  $G(k + 1) = R(G(k))$ for every $k.$ All its values are in $A,$ and so in $\mathbb N.$ So $G$ is
  also a function from $\mathbb N$ to $\mathbb N,$ with $G(k + 1) = G(k) + 1$ for every $k.$
- By function comprehension with the condition $v = w,$ there is a function from $\mathbb N$ to
  $\mathbb N$ that takes each $k$ to itself. It has the value 0 for 0, and the value $k + 1$ for
  $k + 1.$
- By the uniqueness in recursion on $\mathbb N,$ with $\mathbb N$ as $X,$ 0 as $E$ and
  $\mathit{succ}$ as $R,$ these two functions are the same. So each $k$ is $G(k),$ which is an
  element of $A.$ That is, $P(k) = 1.$ ∎

#### 0.9.5.2 Recursion with the number of the step

**Lemma 0.23 (recursion with the number of the step).** Let $X$ be a set, $E$ an element of $X,$ and
$H$ a function from $\mathbb N \times X$ to $X.$ Then there is exactly one function $F$ from
$\mathbb N$ to $X$ such that $F(0)$ is $E,$ and $F(k + 1)$ is $H(k, F(k))$ for every $k.$

*Proof.*

- *Existence.* By function comprehension, there is a function from $\mathbb N \times X$ to
  $\mathbb N \times X$ that takes each pair $(k, Y)$ to $(k + 1, H(k, Y)).$ (The conditions used
  in this proof can be written in the language of conditions, but they are long, so we do not
  write them out.) Recursion on $\mathbb N,$ applied to this function and the pair $(0, E),$ gives
  a function $G$ from $\mathbb N$ to $\mathbb N \times X$ with $G(0) = (0, E),$ and
  $G(k + 1) = (j + 1, H(j, Y))$ whenever $G(k) = (j, Y).$
  - By function comprehension, there is a function from $\mathbb N$ to $\mathbb N$ that takes each
    $k$ to the first entry of $G(k).$ It has the value 0 for 0, and the value $j + 1$ for $k + 1$
    whenever its value for $k$ is $j.$ By the uniqueness in recursion on $\mathbb N,$ as in the
    proof of Lemma 0.22, it takes each $k$ to itself. By function comprehension, there is also a
    function $F$ from $\mathbb N$ to $X$ that takes each $k$ to the second entry of $G(k).$ So
    $G(k) = (k, F(k))$ for every $k.$
  - Then $F(0)$ is $E,$ and $G(k + 1)$ is $(k + 1, H(k, F(k))).$ So $F(k + 1)$ is $H(k, F(k)).$
- *Uniqueness.* If $F'$ also has the two properties, then the function that takes each $k$ to
  $(k, F'(k))$ has the properties of $G.$ By the uniqueness in recursion on $\mathbb N,$ it is $G.$
  So $F'$ is $F.$ ∎

### 0.9.6 Sources

The second layer is a light version of the elementary theory of the category of sets (ETCS) of
Lawvere. Leinster gives a short and readable account of it.

- *What is the same.* As in ETCS, functions are central, subsets correspond to functions into a
  two-element set, and the natural numbers are given by recursion: recursion on $\mathbb N$ is
  Leinster's Axiom 9.
- *Membership.* Unlike ETCS, the second layer takes membership as given, and an element may belong
  to several sets. In ETCS, an element of a set is a function into it from a one-element set, and
  subsets are described by one-to-one functions.
- *Principles.* ETCS takes only particular functions as given, in place of function comprehension.
  §0.A.6 in [Appendix 0.A](00a-two-layers.md) outlines this alternative. ETCS also includes the
  axiom of choice, which we do not need.

The two accounts are:

- F. William Lawvere, "An elementary theory of the category of sets", *Proceedings of the National
  Academy of Sciences of the USA* 52 (1964), 1506–1511. A long version, with commentary by Colin
  McLarty and the author, is in *Reprints in Theory and Applications of Categories* 11 (2005),
  1–35: [free PDF](https://tac.mta.ca/tac/reprints/articles/11/tr11.pdf).
- Tom Leinster, "Rethinking set theory", *American Mathematical Monthly* 121 (2014), 403–415:
  [arXiv:1212.6543](https://arxiv.org/abs/1212.6543), with a [free
  PDF](https://arxiv.org/pdf/1212.6543).

## 0.10 Interpretations

This section has five parts: *Interpretations and assignments* (§0.10.1), *The values of terms*
(§0.10.2), *The truth of formulas* (§0.10.3), *Recursion and induction* (§0.10.4), and *The intended
interpretation* (§0.10.5).

### 0.10.1 Interpretations and assignments

**Definition 0.10 (interpretation, assignment).** An ***interpretation*** says what each mark of the
vocabulary denotes:

- a string for each constant;
- a function on strings for each function mark, with as many arguments as its arity;
- a class for each class mark.

An ***assignment*** $\rho$ gives a string $\rho(x)$ to each variable $x.$ The assignment $\rho[a/x]$
gives $a$ to $x,$ and agrees with $\rho$ on all other variables.

The letter $\rho,$ which ranges over assignments, belongs to this description, and not to the
languages of the meta-level theories (§0.2.2).

### 0.10.2 The values of terms

**Definition 0.11 (value of a term).** Let an interpretation and an assignment $\rho$ be given. The
***value of a term*** $t$ under $\rho$ is a string, written $\mathrm{val}(t, \rho).$ The table
defines it by recursion on the length of $t$:

| Term | Value |
|---|---|
| $x$ | $\rho(x)$ |
| $c$ | what $c$ denotes |
| $f(t_1, \dots, t_k)$ | the function that $f$ denotes, applied to $\mathrm{val}(t_1, \rho), \dots, \mathrm{val}(t_k, \rho)$ |

### 0.10.3 The truth of formulas

**Definition 0.12 (truth of a formula).** Let an interpretation and an assignment $\rho$ be given.
The table defines when a formula is ***true*** under $\rho,$ by recursion on the number of logical
marks in the formula:

| Formula | True under $\rho$ if and only if |
|---|---|
| $s \equiv t$ | $\mathrm{val}(s, \rho)$ and $\mathrm{val}(t, \rho)$ are the same string |
| $P(t)$ | $\mathrm{val}(t, \rho)$ belongs to the class that $P$ denotes |
| $\sharp$ | ($\sharp$ is never true) |
| $\varphi \curlywedge \psi$ | $\varphi$ is true under $\rho,$ and $\psi$ is true under $\rho$ |
| $\varphi \curlyvee \psi$ | $\varphi$ is true under $\rho,$ or $\psi$ is true under $\rho$ |
| $\varphi \Rightarrow \psi$ | if $\varphi$ is true under $\rho,$ then $\psi$ is true under $\rho$ |
| $\bigwedge x\ \varphi$ | for every string $a,$ $\varphi$ is true under $\rho[a/x]$ |
| $\bigvee x\ \varphi$ | for some string $a,$ $\varphi$ is true under $\rho[a/x]$ |

A formula is ***true in an interpretation*** if it is true under every assignment.

**Remark.** Reasoning in the second layer is classical. So every formula
$\varphi \curlyvee \sim\negthinspace\varphi$ is true in every interpretation. This does not make all
these formulas theorems of the meta-level theories. Their rules are intuitionistic (§0.3), and not
every true formula can be proved by them.

**Two kinds of truth.** Truth in an interpretation must not be confused with truth under a truth
assignment (§0.7.5).

- Truth in an interpretation belongs to the description of the metatheory, and concerns the formulas
  of $\mathbf M$ and its extensions, which are strings of marks. For example,
  $\bigwedge x\ \epsilon\ x \equiv x$ is true in every interpretation in which $\epsilon$ and $\ast$
  have the meaning of §0.2.1.2.
- Truth under a truth assignment is defined inside an extension of $\mathbf M,$ and concerns
  object-level formulas, which are strings of symbols. For example, $\mathsf p\ \mathsf 0$ is true
  under $\mathsf S\ \mathsf 0$ (§0.7.5.1).

### 0.10.4 Recursion and induction

**Smaller numbers.** In this section and in §0.11, we use recursion and induction on $\mathbb N$
(§0.9.5). The number $k$ is often the length of a string, the number of logical marks in a formula,
or the number of applications of rules in a proof. As in §0.1.2.2, both methods may use the cases of
all smaller numbers:

- A proof by induction may suppose the statement for all smaller numbers. This is induction for the
  statement "it is true for all numbers up to $k$" (§0.1.2.2).
- A definition by recursion may use the values for all smaller numbers. For example, the value of a
  term is defined from the values of its parts, which are shorter:
  - Let $X$ be the set of the functions that give a string to each pair of a term and an assignment.
  - Let $F(k)$ be the element of $X$ that gives every term of length at most $k$ its value, and
    every longer term the value $\epsilon.$
  - Then $F(k + 1)$ is obtained from $k$ and $F(k),$ so this is recursion with the number of the
    step (Lemma 0.23).

**The sets of terms and formulas.** The set $X$ needs a set of all assignments and a set of all
terms.

- *Assignments.* They are the functions from the set of variables to the set of strings (principle 6
  of §0.9.3.1).
- *Terms.* Their set is the subset of the set of strings of marks that the following condition gives
  (principle 3 of §0.9.3.1): there is a finite sequence of strings of marks whose last entry is the
  given string, and each entry is a variable, a constant, or $f(t_1, \dots, t_k)$ for a function
  mark $f$ of arity $k$ and earlier entries $t_1, \dots, t_k.$ The condition can be written in the
  language of §0.9.2, because the vocabulary of an extension has only finitely many constants and
  function marks.
- *Formulas.* Their set is obtained in the same way, by the forms of §0.2.3.1.

We do not write these conditions out.

**The truth of formulas.** Its definition by recursion is obtained in the same way. Here $k$ is the
number of logical marks, and $F(k)$ is a function to $\lbrace 0, 1 \rbrace.$ It gives 1 to a formula
with at most $k$ logical marks and an assignment under which it is true, and 0 to all other pairs of
a formula and an assignment.

### 0.10.5 The intended interpretation

$\mathbf M$ and each of its extensions have an ***intended interpretation***. It is fixed in three
steps:

- The marks of the basic vocabulary denote what §0.2.1 says.
- Each constant added by a definition denotes a symbol, and different constants denote different
  symbols, as the defining stipulations Constant and Difference require (§0.5.2). Which symbols
  these are is left open. We suppose that they have been chosen.
- The class marks and function marks added by definitions denote the classes and functions for which
  all defining stipulations are true. There is exactly one such class for each of these class marks,
  and exactly one such function for each of these function marks (Theorem 0.26).

**Example.** $\mathsf N$ denotes the class of the strings that consist of $k$ symbols $\mathsf S$
and then the symbol $\mathsf 0,$ for some number $k.$ The function that $+$ denotes takes the
strings that represent $k$ and $l$ (§0.5.2) to the string that represents $k + l.$ If one of its
arguments does not belong to the class, its value is $\epsilon.$

**Theorems are true.** If $T$ is $\mathbf M$ or an extension of $\mathbf M,$ then every theorem of
$T$ is true in the intended interpretation of $T$ (Lemma 0.25).

**Remark.** The interpretation explains why we choose the axioms that we do, but it is not part of
$\mathbf M$ or of its extensions: a proof (§0.3) uses only axioms, defining stipulations and rules.

## 0.11 Soundness, interpretation and consistency

This section has four parts: *Substitution* (§0.11.1), *Soundness* (§0.11.2), *Interpretation*
(§0.11.3), and *Consistency* (§0.11.4).

The theorems of this section are about $\mathbf M$ and its extensions. Their proofs are not proofs
in these theories.

- The proofs use the second layer (§0.9): sets, functions and classical reasoning.
- For strings $a$ and $b,$ we write $a\ b$ for their concatenation, as in §0.1.
- Where a statement speaks of the axioms, the defining stipulations or the theorems, it speaks of
  every instance of their schemas (§0.6.2). The proofs are written with the schematic letters, and
  so they check an arbitrary instance.

### 0.11.1 Substitution

**Lemma 0.24 (substitution).** Let an interpretation be given. Let $\rho$ be an assignment, $t$ a
term, and $\rho'$ the assignment $\rho[a/x],$ where $a$ is $\mathrm{val}(t, \rho).$ Then:

1. $\mathrm{val}(s[t/x], \rho)$ is $\mathrm{val}(s, \rho').$
2. $\varphi[t/x]$ is true under $\rho$ if and only if $\varphi$ is true under $\rho'.$

*Proof.* The value of a term and the truth of a formula depend only on what the assignment gives
to their free variables. This is clear from the tables in §0.10.2 and §0.10.3.

Part 1 is clear from the table for terms. Part 2 is proved by induction on the number of logical
marks in $\varphi,$ by the form of $\varphi$:

- $\varphi$ is $s \equiv t'$ or $P(s).$ This follows from part 1.
- $\varphi$ is $\sharp.$ Then so is $\varphi[t/x],$ and $\sharp$ is never true.
- $\varphi$ is formed by $\curlywedge,$ $\curlyvee$ or $\Rightarrow.$ This follows from the
  induction hypothesis for the parts.
- $x$ is not free in $\varphi.$ Then $\varphi[t/x]$ is $\varphi,$ and $\rho'$ differs from $\rho$
  only for $x.$

There remains the case that $\varphi$ is $\bigwedge y\ \psi$ and $x$ is free in $\varphi.$ Then $y$
is not $x,$ and $x$ is free in $\psi.$ For $\bigvee,$ replace "every" by "some".

- $y$ is not free in $t.$ Then $\bigwedge y\ \psi[t/x]$ is true under $\rho$ if and only if, for
  every string $b,$ $\psi[t/x]$ is true under $\rho[b/y].$ The value of $t$ under $\rho[b/y]$ is
  still $a,$ and $\rho[b/y][a/x]$ is $\rho'[b/y].$ So, by the induction hypothesis, this means that
  $\psi$ is true under $\rho'[b/y]$ for every $b.$
- $y$ is free in $t.$ Then $\varphi[t/x]$ is $\bigwedge z\ \psi[z/y][t/x],$ where $z$ occurs neither
  in $\psi$ nor in $t.$ So $z$ is not $x,$ because $x$ occurs in $\psi.$ The formula $\varphi[t/x]$
  is true under $\rho$ if and only if, for every string $b,$ $\psi[z/y][t/x]$ is true under
  $\rho[b/z].$ The value of $t$ under $\rho[b/z]$ is still $a.$ By the induction hypothesis for
  $\psi[z/y],$ which has as many logical marks as $\psi,$ this means that $\psi[z/y]$ is true under
  $\rho[b/z][a/x].$ The value of $z$ under this assignment is $b.$ By the induction hypothesis for
  $\psi,$ it means that $\psi$ is true under $\rho[b/z][a/x][b/y].$ Since $z$ does not occur in
  $\psi,$ it means that $\psi$ is true under $\rho'[b/y].$ ∎

### 0.11.2 Soundness

***Soundness*** of the rules of logic means that they lead from true formulas only to true formulas.

**Lemma 0.25 (soundness).** Let an interpretation of an extension of $\mathbf M$ be given in which
all axioms and all defining stipulations are true. If $\Gamma \vdash \varphi,$ then $\varphi$ is
true under every assignment under which all formulas of $\Gamma$ are true. In particular, all
theorems are true.

*Proof.* By induction on the number of applications of rules. We check that each rule of §0.3
preserves the property.

- For Assumption and Weakening, this is clear. For Axiom and Stipulation, it is what the lemma
  supposes.
- For Reflexivity and for the rules for $\sharp,$ $\curlywedge,$ $\curlyvee$ and $\Rightarrow,$ it
  follows directly from the table in §0.10.3.

For the others, let $\rho$ be an assignment under which all formulas of $\Gamma$ are true.

- $\bigwedge$ introduction. Let $a$ be any string. Since $x$ is not free in $\Gamma,$ all formulas
  of $\Gamma$ are true under $\rho[a/x].$ So $\varphi$ is true under $\rho[a/x].$
- $\bigwedge$ elimination. $\varphi$ is true under $\rho[a/x]$ for every string $a,$ in particular
  for $\mathrm{val}(t, \rho).$ By Lemma 0.24, $\varphi[t/x]$ is true under $\rho.$
- $\bigvee$ introduction. By Lemma 0.24, $\varphi$ is true under $\rho[a/x],$ where $a$ is
  $\mathrm{val}(t, \rho).$
- $\bigvee$ elimination. There is a string $a$ such that $\varphi$ is true under $\rho[a/x].$ Since
  $x$ is not free in $\Gamma,$ all formulas of $\Gamma, \varphi$ are true under $\rho[a/x].$ So
  $\chi$ is true under $\rho[a/x],$ and, since $x$ is not free in $\chi,$ also under $\rho.$
- Substitutivity. $s$ and $t$ have the same value $a$ under $\rho.$ By Lemma 0.24, both
  $\varphi[s/x]$ and $\varphi[t/x]$ are true under $\rho$ if and only if $\varphi$ is true under
  $\rho[a/x].$ ∎

### 0.11.3 Interpretation

**Theorem 0.26 (interpretation).** Let an extension of $\mathbf M$ be given. Let a symbol be given
for each of its constants other than $\epsilon,$ and let different constants have different
symbols. Then there is exactly one interpretation such that

- $\epsilon,$ $\ast$ and $\mathsf{Sym}$ denote what §0.2.1 says,
- every other constant denotes its symbol, and
- all axioms and all defining stipulations are true.

*Proof.* It remains to show that the axioms and the defining stipulations determine what
$\mathsf{cond},$ the class marks other than $\mathsf{Sym},$ and the other function marks except
$\ast$ denote: for each of them, exactly one class or function makes them true. We write $c$ also
for the symbol that a constant $c$ denotes.

*The fundamental axioms* (S1 to S4 and SI) are true, whatever these marks denote. For S1 to S4,
this is clear from what strings are, and from the fact that any two symbols can be told apart. For
SI, let $\rho$ be an assignment under which the two premises are true. We show, by induction on
the length of $a,$ that $\varphi$ is true under $\rho[a/x]$ for every string $a.$ So
$\bigwedge x\ \varphi$ is true under $\rho.$

- If $a$ is empty, this is the first premise, by Lemma 0.24.
- Otherwise, $a$ is $b\ a',$ where $b$ is a symbol. By the induction hypothesis, $\varphi$ is true
  under $\rho[a'/x].$ Since $z$ is not free in $\varphi,$ it is also true under $\rho[b/z][a'/x].$
  So by the second premise, $\varphi[z\ x/x]$ is true under $\rho[b/z][a'/x].$ The value of
  $z\ x$ under this assignment is $a.$ By Lemma 0.24, $\varphi$ is true under $\rho[b/z][a/x],$ and
  so under $\rho[a/x].$

*The axioms for* $\mathsf{cond}.$ Any two strings are the same or not. So Ca and Cb say exactly
what the value is, for all arguments.

*Definitions.* We go through the definitions in their order. Suppose that it has been shown for all
earlier marks that what they denote exists and is determined.

*An inductive definition.* Constant is true, because every constant other than $\epsilon$
denotes a symbol, and Difference, because different constants have different symbols. Formation
and Exhaustion are true if and only if the classes that $P_1, \dots, P_r$ denote satisfy the
following condition, for each $i$ and each string $a$:

> $a$ belongs to the class of $P_i$ if and only if there are a constructor
> $c : Q_1 \times \dots \times Q_k \to P_i$ and strings $a_1, \dots, a_k,$ such that $a$ is
> $c\ a_1 \cdots a_k,$ and each $a_j$ belongs to the class of $Q_j.$

Formation is the part from right to left, and Exhaustion the part from left to right. Each $a_j$ is
shorter than $a,$ because $c$ is a symbol. So the condition says whether $a$ belongs to the class of
$P_i$ as soon as this is settled for all shorter strings and all of $P_1, \dots, P_r.$ Hence there
are classes that satisfy the condition, by recursion on the length of $a$ (§0.10.4): in this
recursion, $F(k)$ says which strings of length at most $k$ belong to the classes. There is only one
such class for each $P_i,$ by induction on the length of $a.$

These classes consist of the strings that can be built by finitely many applications of Formation:

- Every string that can be built in this way belongs to its class, by the condition from right to
  left, used once for each application.
- Conversely, every $a$ in the class of $P_i$ can be built in this way. We show this by induction on
  the length of $a.$ By the condition, $a$ is $c\ a_1 \cdots a_k.$ Each $a_j$ for which $Q_j$ is one
  of $P_1, \dots, P_r$ is shorter than $a,$ so it can be built. One more application of Formation
  then builds $a.$

*Function definitions.* The class marks in $\delta$ and $\delta_i$ are earlier ones. So for any
given parameters, it is settled whether $\delta$ or $\delta_i$ is true. If it is left out, it counts
as true. For each form, we show that for any given arguments exactly one stipulation applies, and
which value it requires. At the end, we conclude that there is exactly one such function for each
new function mark.

*An explicit definition.* If $\delta$ is true, only Explicit applies, and says that the value of
$f$ is that of $e.$ Otherwise, only Outside applies, and the value is $\epsilon.$

*A recursion on strings.* We show by induction on the length of $a$ that the stipulations
determine the value of $f$ with the last argument $a,$ whatever the other arguments are. These
other arguments are given to $\vec y$ in what follows.

- If $\delta$ is not true, only Outside applies, and the value is $\epsilon.$
- If $\delta$ is true and $a$ is empty, only Empty applies. It says that the value is that of
  $e_0.$
- Otherwise, $\delta$ is true, and $a$ is $b\ a'$ in exactly one way, where $b$ is a symbol. Only
  Symbol applies. It says that the value is that of $e_1$ when $z$ is given $b,$ and $x$ is
  given $a'.$ Every recursive call in $e_1$ has $x$ as its last argument. Since $a'$ is shorter
  than $a,$ the value of the call is known by the induction hypothesis, whatever its other
  arguments are. So the value of $e_1$ is determined, working from the innermost recursive calls
  outwards.

*A structural recursion.* We show the same, by induction on the length of the last argument $a,$ for
all the functions that the new function marks denote together. Either $a$ belongs to the class of
$P_i$ or it does not.

- If $\delta_i$ is not true, then Constructor does not apply. So only Outside applies, and the
  value is $\epsilon.$
- If $a$ does not belong to the class, then Constructor does not apply either, because by
  Formation a string $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j,$ does
  belong to it. So only Outside applies, and the value is $\epsilon.$
- If $\delta_i$ is true and $a$ belongs to the class, then Outside does not apply. By Exhaustion,
  $a$ is $c\ a_1 \cdots a_k,$ where each $a_j$ belongs to the class of $Q_j.$
  - *Constructor applies in exactly one way,* because $c$ and $a_1, \dots, a_k$ are determined by
    $a,$ as Theorems 0.13 and 0.16 say. These are theorems of the extension by the definitions
    before this one. So are the premises $U_Q$ that Theorem 0.16 needs (Corollary 0.15). All axioms
    and defining stipulations of this extension are true. So Lemma 0.25 applies to it, and these
    theorems are true.
  - *The value is determined.* Constructor says that it is that of $e_c$ when $x_1, \dots, x_k$ are
    given $a_1, \dots, a_k.$ Every recursive call in $e_c$ has some $x_j$ as its last argument, and
    $a_j$ is shorter than $a.$ So the value of the call is known by the induction hypothesis, and
    the value of $e_c$ is determined as before.

*Existence and uniqueness of the functions.* The stipulations of a function definition are true if
and only if the value for each choice of arguments is the one that we have just found.

- In an explicit definition, this value is described directly, by $\delta$ and $e.$ So there is
  exactly one function with these values, by function comprehension (§0.9.3.1).
- In the two forms of recursion, the value for a last argument $a$ is described from values for last
  arguments that are shorter than $a.$ So there are functions with these values, by recursion on the
  length of the last argument (§0.10.4). In this recursion, $F(k)$ says which values the functions
  have for last arguments of length at most $k.$ There is only one function for each new function
  mark, by the induction above. ∎

**Remark.** Theorem 0.26 justifies the definitions of §0.5. The defining stipulations of an
extension can all be true together. Once the symbols for the constants are chosen, there is exactly
one class for each new class mark, and exactly one function for each new function mark, for which
they are true.

**Remark.** Which formulas are true does not depend on the choice of the symbols, as long as
different constants have different symbols. Another choice only exchanges some symbols for others in
all strings. This is why §0.10.5 can leave the choice open.

**Remark.** By definition, the variables range over all strings, and over nothing else. The axioms
cannot enforce this. If variables may range over other objects than strings, there are further
interpretations in which all axioms and defining stipulations are true. This is why an
interpretation must be described from the outside, and not only by the axioms.

### 0.11.4 Consistency

A theory is ***consistent*** if $\sharp$ is not one of its theorems.

**Corollary 0.27 (consistency).** $\sharp$ is not a theorem of $\mathbf M,$ nor of any extension of
$\mathbf M.$

*Proof.* Let an extension of $\mathbf M$ be given, possibly $\mathbf M$ itself. Choose a different
symbol for each of its constants other than $\epsilon.$ By Theorem 0.26, the extension has an
interpretation in which all its axioms and defining stipulations are true. By Lemma 0.25, all its
theorems are true in this interpretation. But $\sharp$ is never true. ∎

**Remark.** Corollary 0.27 is a statement about provability. By coding formulas and proofs as
strings (§0.6.2.5), it can also be stated in an extension of $\mathbf M.$ But by Gödel's second
incompleteness theorem, an extension in which $+$ and $\cdot$ are defined (§0.8) cannot prove its
own consistency.
