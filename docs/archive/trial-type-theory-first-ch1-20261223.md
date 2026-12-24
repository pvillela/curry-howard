# Chapter 1. Numbers, signs and lists

This chapter says exactly what the description of $\mathbf T$ takes as given (§0.5.3), and proves
from it what the later chapters need. It has five sections:

- *What is taken as given* (§1.1);
- *How proofs are written* (§1.2);
- *Numbers* (§1.3);
- *Lists* (§1.4);
- *Inductive definitions* (§1.5).

## 1.1 What is taken as given

This section has five parts: *Objects* (§1.1.1), *Terms and equations* (§1.1.2), *Function
definitions* (§1.1.3), *Statements* (§1.1.4), and *Logic and induction* (§1.1.5).

What is taken as given has six names: *Numbers*, *Signs* and *Lists* (§1.1.1), *Functions*
(Definition 1.3), and *Logic* and *Induction* (§1.1.5). Chapters 1 to 3 use nothing else, and cite
these names.

### 1.1.1 Objects

An ***object*** is a number, a sign or a list. The ***kinds*** of objects are number, sign and, for
each kind $K,$ list of $K.$ There are no other kinds. For example, list of numbers and list of lists
of signs are kinds. The letter $K$ stands for kinds.

The letters $p,$ $q$ and $r$ stand for objects of any kind. Within one definition, lemma or example,
each letter stands for objects of one kind only. A letter with a prime or an index, such as $k'$ or
$k_1,$ stands for the same things as the letter itself.

**Numbers.** The letters $i,$ $j,$ $k,$ $l,$ $m$ and $n$ stand for numbers. The following is given:

1. 0 is a number. For every number $k,$ $k + 1$ is a number.
2. $k + 1$ is never 0.
3. If $j + 1$ is $k + 1,$ then $j$ is $k.$

We write 1 for $0 + 1,$ 2 for $1 + 1,$ and so on.

**Signs.** $\mathbf T$ is written with signs. Their use is explained in chapter 2. The
following is given:

1. There are nine signs without a number: $\lambda,$ $\Pi,$ the opening and the closing parenthesis, the colon, the dot, $\vdash,$ $\equiv$ and $\mathsf{ctx}.$
2. For every number $k,$ there are the two signs $\mathsf v_k$ and $\mathsf U_k.$
3. There are no other signs.
4. The nine signs are different from each other, and from all $\mathsf v_k$ and $\mathsf U_k.$ No $\mathsf v_j$ is a $\mathsf U_k.$
5. If $\mathsf v_j$ is $\mathsf v_k,$ then $j$ is $k.$ If $\mathsf U_j$ is $\mathsf U_k,$ then $j$ is $k.$

**Lists.** The letters $s,$ $t,$ $u$ and $w$ stand for lists. The following is given for each kind
$K$:

1. There is the ***empty list*** $\varepsilon.$
2. If $p$ is an object of the kind $K,$ and $s$ is a list of such objects, then $p :: s$ is a list of such objects. It is the list $s$ with $p$ added in front.
3. $p :: s$ is never $\varepsilon.$ Every list is $\varepsilon,$ or $p :: s$ for some $p$ and $s.$
4. *Splitting.* If $p :: s$ is $q :: t,$ then $p$ is $q,$ and $s$ is $t.$

**Example.** $\mathsf v_0 :: (\mathsf v_1 :: \varepsilon)$ is a list of signs. It is built from
$\varepsilon$ by adding first $\mathsf v_1$ and then $\mathsf v_0$ in front.

### 1.1.2 Terms and equations

This subsection has three parts: *Function symbols* (§1.1.2.1), *Terms* (§1.1.2.2), and *Equations*
(§1.1.2.3).

What is described here is the notation in which we speak about objects. It does not itself consist
of objects.

#### 1.1.2.1 Function symbols

A ***function symbol*** is a name. For each function symbol, the following is fixed:

1. how many ***arguments*** it has, at least one, and in which order;
2. the kind of each argument;
3. the kind of its ***value***.

The letters $F,$ $G$ and $H$ stand for function symbols. How they are introduced is said in §1.1.3.

#### 1.1.2.2 Terms

**Definition 1.1 (term).** The ***terms*** are given by the table, and there are no others. Each
term has a kind. The letters $X,$ $Y$ and $Z$ stand for terms.

| Term | Its kind | Condition |
|---|---|---|
| a letter for objects, such as $k,$ $p$ or $s$ | the kind of the objects for which it stands | |
| $0$ | number | |
| $X + 1$ | number | $X$ is a term of the kind number |
| one of the nine signs without a number | sign | |
| $\mathsf v_X$ and $\mathsf U_X$ | sign | $X$ is a term of the kind number |
| $\varepsilon$ | list of $K$ | $K$ is any kind |
| $X :: Y$ | list of $K$ | $X$ is a term of the kind $K,$ and $Y$ is a term of the kind list of $K$ |
| $F,$ followed by one term for each argument of $F,$ in parentheses and separated by commas | the kind of the value of $F$ | each of these terms has the kind of the argument for which it stands |

Parentheses are added where they are needed to show how a term is built, as in $(k + 1) + 1.$

**Example.** Let $s$ stand for lists of signs. Then $\mathsf v_{k + 1} :: s$ is a term of the kind
list of signs:

| Step | Term | Kind | Reason |
|---|---|---|---|
| 1 | $k$ | number | it is a letter for numbers |
| 2 | $k + 1$ | number | from 1 |
| 3 | $\mathsf v_{k + 1}$ | sign | from 2 |
| 4 | $s$ | list of signs | it is a letter for lists of signs |
| 5 | $\mathsf v_{k + 1} :: s$ | list of signs | from 3 and 4 |

But $k :: s$ is not a term, because $k$ has the kind number, and not the kind sign.

**Example.** Let $F$ have two arguments, first a number and then a sign, and let its value be a
sign. Then $F(k + 1, \mathsf v_k)$ is a term of the kind sign. $F(\mathsf v_k, k + 1)$ and
$F(k + 1)$ are not terms.

**What a term stands for.** Suppose that an object of the right kind has been chosen for each letter
in a term. Then the term stands for an object of its kind. If it begins with a function symbol $F,$
this object is called the value of $F$ for the arguments for which the terms in the parentheses
stand.

#### 1.1.2.3 Equations

**Definition 1.2 (equation, instance).**

1. An ***equation*** is written $X = Y,$ where $X$ and $Y$ are terms of the same kind. $X$ is its ***left side***, and $Y$ its ***right side***. It says that $X$ and $Y$ stand for the same object.
2. An ***instance*** of an equation is the result of replacing each letter in it by a term of the same kind. If a letter stands at several places, it is replaced by the same term at each of them.

**Example.** $k + 1 = 0$ is an equation. It is not true for any number $k$ [Numbers (§1.1)].
$\mathsf v_k = k$ is not an equation, because its sides have different kinds.

**Example.** Let $F$ have one argument, a number, and let its value be a number. Then
$F(k + 1) = F(k) + 1$ is an equation. If we replace $k$ by $j + 1,$ we get the instance
$F((j + 1) + 1) = F(j + 1) + 1.$

### 1.1.3 Function definitions

This subsection has five parts: *What a function definition is* (§1.1.3.1), *Explicit definition*
(§1.1.3.2), *Definition by cases* (§1.1.3.3), *Definition by recursion* (§1.1.3.4), and *How
function definitions are written* (§1.1.3.5).

#### 1.1.3.1 What a function definition is

Function symbols are introduced one after the other. For each of them, those that have been
introduced before it are called its ***earlier function symbols***.

**Definition 1.3 (function definition, function).** A ***function definition*** introduces one new
function symbol $F,$ with its arguments and the kinds of its arguments and its value. It consists of
one or more equations, called the ***defining equations*** of $F.$ They have one of the three forms
that are described in §1.1.3.2, §1.1.3.3 and §1.1.3.4, and each of them fulfills these conditions:

1. The left side is $F,$ followed by its arguments in parentheses. The letters in it are all different.
2. The right side is a term of the kind of the value of $F.$ Every letter in it is also in the left side.
3. The right side contains only earlier function symbols. Only the form of §1.1.3.4 allows $F$ itself on the right side, under the conditions stated there.

A ***function*** is a function symbol together with its defining equations. We name it by its
symbol, and speak of the function $F.$

**What is given.** Under the name *Functions*, the following is given: the defining equations of
every function definition are true for all objects of the right kinds for which their letters can
stand. So every instance of a defining equation is true.

A function is not an object. In particular, it cannot be an argument of a function, and there are no
lists of functions.

#### 1.1.3.2 Explicit definition

An ***explicit definition*** has one defining equation. On the left side, every argument is a
letter.

**Example.** The value of $\mathrm{pair}$ is the list of its two arguments. They have the same kind
$K,$ and the value has the kind list of $K$:

$$\mathrm{pair}(p, q) = p :: (q :: \varepsilon)$$

For example, $\mathrm{pair}(1, 2) = 1 :: (2 :: \varepsilon)$ is an instance of this equation, with 1
for $p$ and 2 for $q.$

#### 1.1.3.3 Definition by cases

In a ***definition by cases***, one of the arguments is the ***case argument***. There is one
defining equation for each form in the row of its kind:

| Kind of the case argument | Forms of the case argument on the left side |
|---|---|
| number | $0,$ and $k + 1$ |
| sign | each of the nine signs without a number, $\mathsf v_k,$ and $\mathsf U_k$ |
| list of $K$ | $\varepsilon,$ and $p :: s$ |

On the left side, every other argument is a letter.

**Example.** The value of $\mathrm{pred}$ is the number before its argument, and 0 for 0. The
argument and the value are numbers:

$$\mathrm{pred}(0) = 0 \qquad\qquad \mathrm{pred}(k + 1) = k$$

For example, $\mathrm{pred}(2)$ is 1. This is the second equation with 1 for $k,$ because 2 is
$1 + 1.$

**Example.** The value of $\mathrm{index}$ is the number of a sign, and 0 if the sign has no number.
The argument is a sign, and the value is a number. The table gives the eleven defining equations.
The last row stands for nine of them, one for each sign without a number:

| Left side | Right side |
|---|---|
| $\mathrm{index}(\mathsf v_k)$ | $k$ |
| $\mathrm{index}(\mathsf U_k)$ | $k$ |
| $\mathrm{index}(p),$ for each sign $p$ without a number | 0 |

For example, $\mathrm{index}(\mathsf v_3)$ is 3, and $\mathrm{index}(\lambda)$ is 0.

#### 1.1.3.4 Definition by recursion

A definition by ***recursion*** has the same left sides as a definition by cases. The case argument
is called the ***recursion argument***. It is a number or a list. A term that begins with the new
function symbol $F$ is called a ***recursive call***. The right side of the equation for $k + 1$ or
for $p :: s$ can contain recursive calls, under these conditions:

1. In each recursive call, the recursion argument is the letter $k$ in the equation for $k + 1,$ and the letter $s$ in the equation for $p :: s.$
2. The other arguments of a recursive call do not contain $F.$

The right side of the equation for 0 or for $\varepsilon$ contains no recursive calls.

**Example.** The value of $\mathrm{double}$ is twice its argument. The argument and the value are
numbers, and the argument is the recursion argument:

$$\mathrm{double}(0) = 0 \qquad\qquad \mathrm{double}(k + 1) = (\mathrm{double}(k) + 1) + 1$$

The right side of the second equation contains one recursive call, $\mathrm{double}(k).$ Its
argument is the letter $k,$ as condition 1 requires. The table shows how $\mathrm{double}(2)$ is
calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $\mathrm{double}(0) = 0$ | first equation |
| 2 | $\mathrm{double}(1) = (0 + 1) + 1 = 2$ | second equation with 0 for $k,$ and step 1 |
| 3 | $\mathrm{double}(2) = (2 + 1) + 1 = 4$ | second equation with 1 for $k,$ and step 2 |

**Example.** The value of $\mathrm{rev}$ for a list $s$ and $\varepsilon$ is $s$ in reverse order.
Both arguments and the value have the same kind, list of $K.$ The first argument is the recursion
argument:

$$\mathrm{rev}(\varepsilon, t) = t \qquad\qquad \mathrm{rev}(p :: s, t) = \mathrm{rev}(s, p :: t)$$

In the recursive call $\mathrm{rev}(s, p :: t),$ the first argument is the letter $s.$ The second is
the term $p :: t,$ which does not contain $\mathrm{rev}.$ The table shows how a value is calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $\mathrm{rev}(1 :: (2 :: \varepsilon), \varepsilon) = \mathrm{rev}(2 :: \varepsilon, 1 :: \varepsilon)$ | second equation with 1 for $p,$ $2 :: \varepsilon$ for $s,$ and $\varepsilon$ for $t$ |
| 2 | $\mathrm{rev}(2 :: \varepsilon, 1 :: \varepsilon) = \mathrm{rev}(\varepsilon, 2 :: (1 :: \varepsilon))$ | second equation with 2 for $p,$ $\varepsilon$ for $s,$ and $1 :: \varepsilon$ for $t$ |
| 3 | $\mathrm{rev}(\varepsilon, 2 :: (1 :: \varepsilon)) = 2 :: (1 :: \varepsilon)$ | first equation with $2 :: (1 :: \varepsilon)$ for $t$ |

**What is not allowed.** $F(0) = 0$ and $F(k + 1) = F(k + 1) + 1$ are not a function definition,
because the recursion argument in the recursive call is $k + 1,$ and not $k.$ No function fulfills
the second equation: if $n$ were its value for $k + 1,$ then $n$ would be $n + 1.$

#### 1.1.3.5 How function definitions are written

- The kinds of the arguments and of the value are not always stated in words. They can be seen from
  the terms on both sides of the equations.
- If the kinds are not fixed by the equations, there is one definition for each possible kind. For
  example, there is one function $\mathrm{pair}$ for each kind $K.$ We use the same symbol for all
  of them.
- A definition can introduce another way to write a function symbol with its arguments, for example
  with a sign between two arguments.

### 1.1.4 Statements

**Definition 1.4 (statement).** The ***statements*** are given by the table, and there are no
others. The letters $P$ and $Q$ stand for statements.

| Name | Written | Condition |
|---|---|---|
| equation | $X = Y$ | as in Definition 1.2 |
| ***conjunction*** | $P$ and $Q$ | |
| ***disjunction*** | $P$ or $Q$ | |
| ***implication*** | if $P,$ then $Q$ | |
| ***universal statement*** | for every $k,$ $P$ | instead of $k,$ there can be any letter for objects of one kind |
| ***existential statement*** | for some $k,$ $P$ | as for a universal statement |

**Other ways to write statements.** The following are abbreviations for statements:

| Written | Stands for |
|---|---|
| $X$ is $Y$ | $X = Y$ |
| not $P$ (the ***negation*** of $P$) | if $P,$ then $0 = 1$ |
| $P$ implies $Q$ | if $P,$ then $Q$ |
| $P$ if and only if $Q$ | if $P,$ then $Q;$ and if $Q,$ then $P$ |
| there is a $k$ such that $P$ | for some $k,$ $P$ |
| for every $k$ such that $Q,$ $P$ | for every $k,$ if $Q,$ then $P$ |
| for some $k$ such that $Q,$ $P$ | for some $k,$ $Q$ and $P$ |

A definition can introduce a word or a sign as a further abbreviation for a statement.

**Free letters.** Every letter in an equation is ***free in*** this equation. A letter is free in a
conjunction, a disjunction or an implication if it is free in one of the two statements $P$ and $Q$
of which it is built. The free letters of a universal or an existential statement are those of $P,$
except the letter after "for every" or "for some".

**Example.** In the statement: for some $j,$ $k = j + 1,$ the letter $k$ is free, and $j$ is not.
The statement says something about $k,$ but not about $j.$

**Definition 1.5 (property).** A ***property*** of numbers is a statement in which a letter $k$ for
numbers can be free. We write $P(k)$ for it. If $X$ is a term of the kind number, then $P(X)$ is
this statement with $X$ in place of $k.$ If a letter in $X$ also stands after "for every" or "for
some" in $P(k),$ then another letter is first used there in $P(k).$ Properties of other objects, and
of several objects, are written in the same way, such as $P(s)$ and $P(j, k).$

**Example.** If $P(k)$ is the statement $\mathrm{pred}(k + 1) = k,$ then $P(k + 1)$ is the statement
$\mathrm{pred}((k + 1) + 1) = k + 1.$

**Example.** Let $P(k)$ be the statement: for some $j,$ $j = k + 1.$ Then $P(j)$ is the statement:
for some $i,$ $i = j + 1.$ It is not: for some $j,$ $j = j + 1,$ which is false.

**Only one.** That there is only one $k$ with $P(k)$ means: for every $j$ and every $k,$ if $P(j)$
and $P(k),$ then $j$ is $k.$

### 1.1.5 Logic and induction

This subsection has four parts: *Induction* (§1.1.5.1), *The rules of logic* (§1.1.5.2), *Equality*
(§1.1.5.3), and *The law of excluded middle* (§1.1.5.4).

#### 1.1.5.1 Induction

Under the name *Induction*, the following is given for every property $P(k)$ of numbers: if $P(0),$
and if $P(k)$ implies $P(k + 1)$ for every $k,$ then $P(k)$ for every $k.$

#### 1.1.5.2 The rules of logic

Some statements are only supposed to be true. They are called ***suppositions***. The letters $S$
and $S'$ stand for lists of suppositions, which may be empty. $S, P$ is the list $S$ with the
statement $P$ added.

A ***sequent*** is written: $P$ from $S.$ It says that $P$ is true if all statements in $S$ are
true. A ***rule*** says which sequents may be added to a list of sequents.

**Definition 1.6 (proof).** A ***proof*** is a list of sequents. Each of them may be added, by one
of the rules in the table, to the list of those that stand before it. $P$ is ***proved from*** $S$
if there is a proof whose last sequent is: $P$ from $S.$ $P$ is ***proved*** if it is proved from
the empty list.

The letter $R$ also stands for statements. In the rules for "for every" and "for some", $X$ is a
term of the kind of $k,$ and instead of $k,$ there can be any letter for objects. In the last two
rules, $X$ and $Y$ are terms of the same kind.

| Rule | May be added | if the list contains | Condition |
|---|---|---|---|
| Supposition | $P$ from $S$ | | $P$ is in $S$ |
| Weakening | $P$ from $S'$ | $P$ from $S$ | every statement in $S$ is also in $S'$ |
| Given | $P$ from $S$ | | $P$ is given under the name *Numbers*, *Signs*, *Lists*, *Functions* or *Induction* |
| And introduction | ($P$ and $Q$) from $S$ | $P$ from $S,$ and $Q$ from $S$ | |
| And elimination | $P$ from $S;$ also $Q$ from $S$ | ($P$ and $Q$) from $S$ | |
| Or introduction | ($P$ or $Q$) from $S$ | $P$ from $S;$ or else $Q$ from $S$ | |
| Or elimination | $R$ from $S$ | ($P$ or $Q$) from $S,$ and $R$ from $S, P,$ and $R$ from $S, Q$ | |
| If introduction | (if $P,$ then $Q$) from $S$ | $Q$ from $S, P$ | |
| If elimination | $Q$ from $S$ | (if $P,$ then $Q$) from $S,$ and $P$ from $S$ | |
| For every introduction | (for every $k,$ $P(k)$) from $S$ | $P(k)$ from $S$ | $k$ is not free in any statement in $S$ |
| For every elimination | $P(X)$ from $S$ | (for every $k,$ $P(k)$) from $S$ | |
| For some introduction | (for some $k,$ $P(k)$) from $S$ | $P(X)$ from $S$ | |
| For some elimination | $R$ from $S$ | (for some $k,$ $P(k)$) from $S,$ and $R$ from $S, P(k)$ | $k$ is not free in $R,$ and not free in any statement in $S$ |
| Contradiction | $P$ from $S$ | $0 = 1$ from $S$ | |
| Reflexivity | $X = X$ from $S$ | | |
| Substitutivity | $P(Y)$ from $S$ | $X = Y$ from $S,$ and $P(X)$ from $S$ | |

An abbreviation and the statement for which it stands are the same statement. So there are no rules
for "not" and "if and only if".

**Example.** The table shows a proof of the statement: for every $k,$ if $k = 0,$ then $0 = k.$

| Step | Sequent | Rule |
|---|---|---|
| 1 | $k = 0$ from $k = 0$ | Supposition |
| 2 | $k = k$ from $k = 0$ | Reflexivity |
| 3 | $0 = k$ from $k = 0$ | Substitutivity, from 1 and 2, where $P(j)$ is $j = k$ |
| 4 | (if $k = 0,$ then $0 = k$) from the empty list | If introduction, from 3 |
| 5 | (for every $k,$ if $k = 0,$ then $0 = k$) from the empty list | For every introduction, from 4 |

**The conditions on free letters.** The rule For every introduction leads from $P(k)$ to a statement
about every number. This is only right if nothing is supposed about $k.$ Without the condition, the
following sequent could be added after step 1 of the example: (for every $k,$ $k = 0$) from $k = 0.$
So if one number were 0, then all numbers would be 0. In the rule For some elimination, $k$ is some
object with the property $P,$ and nothing else may be supposed about it.

#### 1.1.5.3 Equality

Equations can be reversed and combined. Let $j$ be a letter that does not occur in $X,$ $Y$ or $Z.$

1. *Symmetry.* If $X = Y$ is proved from $S,$ then so is $Y = X.$ Let $P(j)$ be $j = X.$ $P(X)$ is $X = X,$ which is proved from $S$ [Reflexivity]. So $P(Y)$ is proved from $S$ [Substitutivity]. This is $Y = X.$
2. *Transitivity.* If $X = Y$ and $Y = Z$ are proved from $S,$ then so is $X = Z.$ Let $P(j)$ be $X = j.$ $P(Y)$ is $X = Y,$ which is proved from $S$ [supposition]. So $P(Z)$ is proved from $S$ [Substitutivity, with $Y$ for $X$ and $Z$ for $Y$]. This is $X = Z.$

#### 1.1.5.4 The law of excluded middle

The rules are those of ***intuitionistic logic***. They do not contain the ***law of excluded
middle***, which says for every statement $P$ that $P$ or not $P.$ With this law, we would have
***classical logic***. For example, we may not use without a proof that Goldbach's conjecture is
true or not true.

A proof may be based on the alternatives $P$ and not $P$ if it has been proved that $P$ or not $P.$
In this case, $P$ may also be proved by supposing not $P$ and proving $0 = 1$ from it: if $P,$ there
is nothing more to prove, and if not $P,$ then $0 = 1,$ and so $P$ [Contradiction].

**Remark.** What is given in this section, together with the rules, is itself a theory in the sense
of §0.1.1. It is known as *Heyting arithmetic*, in a form with signs and lists. The functions are
known as *primitive recursive functions*, and rules like those in the table as *natural deduction*.
We say this only for readers who know these names. Nothing depends on it.

## 1.2 How proofs are written

This section has six parts: *The layout of a proof* (§1.2.1), *Phrases and rules* (§1.2.2), *Routine
steps* (§1.2.3), *Chains* (§1.2.4), *Example* (§1.2.5), and *Schemas* (§1.2.6).

From here on, proofs are written in English. Each one stands for a proof in the sense of Definition
1.6, which is called the ***formal proof***.

### 1.2.1 The layout of a proof

A proof begins with *Proof.* and ends with ∎. If a lemma has several parts, each part has its own
proof, which begins with a label such as *Proof of part 2.* What stands before the first step only
says what is abbreviated, and which kind of induction is used. The proof itself is a numbered list
of steps.

- Each step states one statement, and gives its justification in brackets. A step that only supposes
  something, opens a case, or begins with "let" has no justification.
- A justification is one of the following:
  - a rule of logic (§1.1.5.2);
  - something that is taken as given, such as [Splitting (§1.1)];
  - a definition or a lemma;
  - the numbers of earlier steps, or a supposition or case that is *in force* (§1.2.2);
  - the name of a *routine step* (§1.2.3).
- A bracket names the one rule of its step. Two things may be added: steps of the kind just named,
  as in [conjunctions and Or introduction], and how often the rule is applied, if it is applied
  several times in a row.
- If a lemma is used with other terms than its letters, the bracket says which terms.
- Steps that are indented below a step belong to it. A case opens such a list. So do the two parts
  of a proof by induction, which are called *Base* and *Step*, and the two directions of an "if and
  only if".

**Letters in lemmas.** A lemma that contains free letters is meant for all objects for which these
letters stand. For example, a lemma with the text "the number before $k + 1$ is $k$" would say: for
every $k,$ $\mathrm{pred}(k + 1)$ is $k.$ So its proof begins with "Let $k$ be any number", and ends
with the rule For every introduction.

### 1.2.2 Phrases and rules

At each point of a proof, certain statements are ***in force***. They are the suppositions that have
been made, and have not been ended yet. A step with the statement $P$ stands for the sequent: $P$
from $S,$ where $S$ is the list of the statements in force. The table shows the phrases that change
this list:

| Phrase | What is in force from here on | The rule that ends it |
|---|---|---|
| Suppose that $P.$ | $P$ | If introduction |
| Case: $P.$ | $P,$ which is one of the two statements joined by "or" | Or elimination |
| $P(k)$ for some $k.$ Take such a $k.$ | $P(k).$ This is called a ***choice*** of $k.$ | For some elimination |
| Let $k$ be any number. | nothing is added | For every introduction, which is announced by these words |

- **If introduction.** The step says which supposition it ends.
- **Or elimination.** Each case ends with the statement that is to be proved. The step that ends the
  cases names the statement with "or", and the last step of each case. If there are three or more
  alternatives, the rule is applied more than once.
- **For some elimination.** The step says which choice it ends. The letter of the choice must not be
  free in the statement that is proved, or in the other statements in force.
- **For every introduction.** The step says where it was announced. The letter must not be free in
  the statements that are still in force.
- "Let $k$ be any number, and suppose that $P(k)$" makes both announcements in one step.
- "We show that $P$" says what the steps below this line prove. The line has no justification
  itself. The last of these steps states what has been proved, and later steps cite this last step.
- "The same for every $k$" repeats the statement of the step before it, with "for every $k$" in
  front. If several letters were announced, the rule is applied once for each of them.
- [the supposition 2.1] and [the case 2.1] cite the statement that was supposed in step 2.1. A
  supposition $P$ and $Q$ may be cited for either part.
- If a supposition is not needed for the proof of $Q,$ the step "if $P,$ then $Q$ [by If
  introduction]" follows directly from $Q.$

**Contradiction.** If $P$ and not $P$ have both been proved, then $0 = 1$ [by If elimination],
because not $P$ stands for: if $P,$ then $0 = 1.$ From $0 = 1,$ every statement can be proved [by
Contradiction]. To prove not $P,$ we suppose $P$ and prove $0 = 1.$

**Induction.** A proof by Induction on $k$ (§1.1.5.1) says which property $P(k)$ is used. The part
*Base* proves $P(0).$ The part *Step* supposes $P(k),$ which is called the ***induction
hypothesis***, and proves $P(k + 1).$ The last step names Induction.

### 1.2.3 Routine steps

Some kinds of steps of the formal proof are so common that they are not written as steps of their
own. They are called ***routine steps***. A bracket that contains one names it. These are the first
five kinds:

- *Suppositions.* A statement in force may be used without naming the rule Supposition. What has
  been proved may still be used when further statements are in force, by Weakening. These two are
  not named.
- *Conjunctions* [conjunctions]. This is And introduction and And elimination. A supposition that
  $P$ and $Q$ also stands for both of its parts. A statement $P$ if and only if $Q$ is proved from
  its two directions in this way.
- *Using a statement of the form "for every" or "if".* This may be something that is given, a
  definition, a lemma, a supposition or an earlier step. The bracket names it. The step stands for
  For every elimination, with the terms that the bracket names, and for If elimination, if there are
  conditions. The bracket names the steps in which the conditions have been proved. The equations of
  a function definition are used in the same way. If a definition introduces an abbreviation, the
  step replaces the abbreviation by the statement for which it stands, or the reverse. If this
  statement begins with "for some", the step also contains For some introduction. The bracket then
  names the term, as in [Definition 1.8, with $i'$ for $i$], or the step from which it can be seen.
- *Equality* [equality]. This is Reflexivity, Symmetry, Transitivity and Substitutivity (§1.1.5.3).
- *Equivalence* [equivalence]. Let it be proved that $P$ if and only if $Q.$ Then $P$ may be
  replaced by $Q$ in a statement that is built from $P$ and other statements with "and", "or", "if"
  and "not". Also, the grouping may be changed if three or more statements are joined by "or". And
  if not $Q$ has been proved, the statement $P$ or $Q$ may be replaced by $P.$ In the formal proof,
  this uses only the rules for "and", "or" and "if", and Contradiction.

Two more kinds are introduced together with the lemmas on which they rest: one after Lemma 1.1, and
one after Lemma 1.9.

### 1.2.4 Chains

Several steps may share one numbered line, as a ***chain***: $P$ [justification], so $Q$
[justification], so $R$ [justification]. Each step of a chain still has its own bracket. A chain is
allowed under these conditions:

- each step, after the first, uses the step just before it;
- apart from that, a step uses only what is given, definitions, lemmas, and the statements in force,
  and never another numbered step;
- no step of the chain begins or ends a supposition, a case or a choice.

### 1.2.5 Example

**Example.** $k$ is 0, or $k$ is not 0.

*Proof.* By Induction on $k,$ where $P(k)$ is: $k$ is 0, or $k$ is not 0.

1. *Base.*
   1. 0 is 0 [equality], so $P(0)$ [by Or introduction].
2. *Step.*
   1. Let $k$ be any number, and suppose that $P(k)$ (the induction hypothesis, which is not needed).
   2. $k + 1$ is not 0 [Numbers (§1.1)], so $P(k + 1)$ [by Or introduction].
   3. If $P(k),$ then $P(k + 1)$ [by If introduction, which ends the supposition 2.1].
   4. For every $k,$ if $P(k),$ then $P(k + 1)$ [by For every introduction, announced in 2.1].
3. $P(k)$ for every $k$ [Induction (§1.1), from 1.1 and 2.4]. ∎

The table shows the formal proof for which steps 2.1 to 2.4 stand. $S$ is the list that contains
only the statement $P(k)$:

| Sequent | Rule | Step |
|---|---|---|
| (for every $k,$ not $k + 1 = 0$) from $S$ | Given, for Numbers | 2.2 |
| (not $k + 1 = 0$) from $S$ | For every elimination | 2.2 |
| $P(k + 1)$ from $S$ | Or introduction | 2.2 |
| (if $P(k),$ then $P(k + 1)$) from the empty list | If introduction | 2.3 |
| (for every $k,$ if $P(k),$ then $P(k + 1)$) from the empty list | For every introduction | 2.4 |

### 1.2.6 Schemas

Some lemmas are about any property $P$ or any function $F.$ A statement cannot begin with "for every
property" or "for every function", because these are not objects. Such a lemma is a ***schema***.
For each particular property or function, there is one lemma. Its proof is the proof of the schema,
with this property or function in place of the letter.

If two proofs or two cases differ only in certain signs and letters, the steps are written for one
of them. For the other, the text says what is to be exchanged.

## 1.3 Numbers

This section has two parts: *Sums and order* (§1.3.1) and *Decidable properties* (§1.3.2).

### 1.3.1 Sums and order

**Definition 1.7 (sum).** The ***sum*** $j + k$ is defined by recursion on $k$:

$$j + 0 = j \qquad\qquad j + (k + 1) = (j + k) + 1$$

**Example.** $2 + 2$ is $2 + (1 + 1),$ which is $(2 + 1) + 1.$ This is $3 + 1,$ which is 4.

The sum of $j$ and 1 is $j + (0 + 1),$ which is $(j + 0) + 1.$ This is the number after $j.$ So
$j + 1$ means the same with this definition as in §1.1.1.

**Lemma 1.1 (sums).**

1. Every number $n$ is 0, or $k + 1$ for some $k.$
2. $0 + k$ is $k.$
3. $(j + 1) + k$ is $(j + k) + 1.$
4. $j + k$ is $k + j.$
5. $(j + k) + l$ is $j + (k + l).$
6. If $j + l$ is $k + l,$ then $j$ is $k.$

*Proof of part 1.* By Induction on $n,$ where $P(n)$ is: $n$ is 0, or $n$ is $k + 1$ for some $k.$

1. *Base.*
   1. 0 is 0 [equality], so $P(0)$ [by Or introduction].
2. *Step.*
   1. Let $n$ be any number, and suppose that $P(n)$ (the induction hypothesis, which is not needed).
   2. $n + 1$ is $n + 1$ [equality], so $n + 1$ is $k + 1$ for some $k$ [by For some introduction, with $n$ for $k$], so $P(n + 1)$ [by Or introduction].
   3. If $P(n),$ then $P(n + 1)$ [by If introduction, which ends the supposition 2.1].
   4. For every $n,$ if $P(n),$ then $P(n + 1)$ [by For every introduction, announced in 2.1].
3. $P(n)$ for every $n$ [Induction (§1.1), from 1.1 and 2.4]. ∎

*Proof of part 2.* By Induction on $k,$ where $P(k)$ is: $0 + k$ is $k.$

1. *Base.*
   1. $0 + 0$ is $0$ [Definition 1.7].
2. *Step.*
   1. Let $k$ be any number, and suppose that $0 + k$ is $k$ (the induction hypothesis).
   2. $0 + (k + 1)$ is $(0 + k) + 1$ [Definition 1.7].
   3. $0 + (k + 1)$ is $k + 1$ [equality, from 2.2 and the supposition 2.1].
   4. If $P(k),$ then $P(k + 1)$ [by If introduction, which ends the supposition 2.1].
   5. For every $k,$ if $P(k),$ then $P(k + 1)$ [by For every introduction, announced in 2.1].
3. $P(k)$ for every $k$ [Induction (§1.1), from 1.1 and 2.5]. ∎

*Proof of part 3.*

1. Let $j$ be any number. We use Induction on $k,$ where $P(k)$ is: $(j + 1) + k$ is $(j + k) + 1.$
2. *Base.*
   1. $(j + 1) + 0$ is $j + 1$ [Definition 1.7].
   2. $j + 0$ is $j$ [Definition 1.7].
   3. $(j + 1) + 0$ is $(j + 0) + 1$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $k$ be any number, and suppose that $(j + 1) + k$ is $(j + k) + 1$ (the induction hypothesis).
   2. $(j + 1) + (k + 1)$ is $((j + 1) + k) + 1$ [Definition 1.7].
   3. $(j + 1) + (k + 1)$ is $((j + k) + 1) + 1$ [equality, from 3.2 and the supposition 3.1].
   4. $j + (k + 1)$ is $(j + k) + 1$ [Definition 1.7].
   5. $(j + 1) + (k + 1)$ is $(j + (k + 1)) + 1$ [equality, from 3.3 and 3.4].
   6. If $P(k),$ then $P(k + 1)$ [by If introduction, which ends the supposition 3.1].
   7. For every $k,$ if $P(k),$ then $P(k + 1)$ [by For every introduction, announced in 3.1].
4. $P(k)$ for every $k$ [Induction (§1.1), from 2.3 and 3.7].
5. $(j + 1) + k$ is $(j + k) + 1,$ for every $j$ and $k$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 4.*

1. Let $j$ be any number. We use Induction on $k,$ where $P(k)$ is: $j + k$ is $k + j.$
2. *Base.*
   1. $j + 0$ is $j$ [Definition 1.7].
   2. $0 + j$ is $j$ [part 2, with $j$ for $k$].
   3. $j + 0$ is $0 + j$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $k$ be any number, and suppose that $j + k$ is $k + j$ (the induction hypothesis).
   2. $j + (k + 1)$ is $(j + k) + 1$ [Definition 1.7].
   3. $(k + 1) + j$ is $(k + j) + 1$ [part 3, with $k$ for $j$ and $j$ for $k$].
   4. $j + (k + 1)$ is $(k + 1) + j$ [equality, from 3.2, 3.3 and the supposition 3.1].
   5. If $P(k),$ then $P(k + 1)$ [by If introduction, which ends the supposition 3.1].
   6. For every $k,$ if $P(k),$ then $P(k + 1)$ [by For every introduction, announced in 3.1].
4. $P(k)$ for every $k$ [Induction (§1.1), from 2.3 and 3.6].
5. $j + k$ is $k + j,$ for every $j$ and $k$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 5.*

1. Let $j$ and $k$ be any numbers. We use Induction on $l,$ where $P(l)$ is: $(j + k) + l$ is $j + (k + l).$
2. *Base.*
   1. $(j + k) + 0$ is $j + k$ [Definition 1.7].
   2. $k + 0$ is $k$ [Definition 1.7].
   3. $(j + k) + 0$ is $j + (k + 0)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $l$ be any number, and suppose that $(j + k) + l$ is $j + (k + l)$ (the induction hypothesis).
   2. $(j + k) + (l + 1)$ is $((j + k) + l) + 1$ [Definition 1.7].
   3. $(j + k) + (l + 1)$ is $(j + (k + l)) + 1$ [equality, from 3.2 and the supposition 3.1].
   4. $j + ((k + l) + 1)$ is $(j + (k + l)) + 1$ [Definition 1.7].
   5. $k + (l + 1)$ is $(k + l) + 1$ [Definition 1.7].
   6. $(j + k) + (l + 1)$ is $j + (k + (l + 1))$ [equality, from 3.3, 3.4 and 3.5].
   7. If $P(l),$ then $P(l + 1)$ [by If introduction, which ends the supposition 3.1].
   8. For every $l,$ if $P(l),$ then $P(l + 1)$ [by For every introduction, announced in 3.1].
4. $P(l)$ for every $l$ [Induction (§1.1), from 2.3 and 3.8].
5. $(j + k) + l$ is $j + (k + l),$ for every $j,$ $k$ and $l$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 6.*

1. Let $j$ and $k$ be any numbers. We use Induction on $l,$ where $P(l)$ is: if $j + l$ is $k + l,$ then $j$ is $k.$
2. *Base.*
   1. Suppose that $j + 0$ is $k + 0.$
   2. $j + 0$ is $j,$ and $k + 0$ is $k$ [Definition 1.7, twice].
   3. $j$ is $k$ [equality, from 2.2 and the supposition 2.1].
   4. $P(0)$ [by If introduction, which ends the supposition 2.1].
3. *Step.*
   1. Let $l$ be any number, and suppose that $P(l)$ (the induction hypothesis).
   2. Suppose that $j + (l + 1)$ is $k + (l + 1).$
   3. $j + (l + 1)$ is $(j + l) + 1,$ and $k + (l + 1)$ is $(k + l) + 1$ [Definition 1.7, twice].
   4. $(j + l) + 1$ is $(k + l) + 1$ [equality, from 3.3 and the supposition 3.2].
   5. $j + l$ is $k + l$ [Numbers (§1.1), from 3.4].
   6. $j$ is $k$ [by If elimination, from the supposition 3.1 and 3.5].
   7. $P(l + 1)$ [by If introduction, which ends the supposition 3.2].
   8. If $P(l),$ then $P(l + 1)$ [by If introduction, which ends the supposition 3.1].
   9. For every $l,$ if $P(l),$ then $P(l + 1)$ [by For every introduction, announced in 3.1].
4. $P(l)$ for every $l$ [Induction (§1.1), from 2.4 and 3.9].
5. If $j + l$ is $k + l,$ then $j$ is $k,$ for every $j,$ $k$ and $l$ [by For every introduction, announced in 1, from 4]. ∎

By parts 4 and 5, the order and the grouping in a sum do not matter. From here on, we write sums
without parentheses. A change of the order or the grouping in a sum, by parts 2 to 5, is a routine
step (§1.2.3). Its name in brackets is [sums].

**Definition 1.8 (order).** $j$ is ***at most*** $k,$ written $j \le k,$ if $k$ is $j + i$ for some
number $i.$ $j$ is ***smaller*** than $k,$ written $j < k,$ if $j + 1 \le k.$

**Lemma 1.2 (order).**

1. $0 \le k,$ and $k \le k,$ and $k \le k + 1,$ and $k < k + 1.$
2. If $j \le k$ and $k \le l,$ then $j \le l.$
3. $j + 1 \le k + 1$ if and only if $j \le k.$
4. $j \le k$ or $k < j.$
5. Not both $j \le k$ and $k < j.$
6. If $j \le k,$ then $j < k,$ or $j$ is $k.$
7. Not $k < 0,$ and not $k < k.$
8. $j < k + 1$ if and only if $j \le k.$

*Proof of part 1.*

1. Let $k$ be any number.
2. $k$ is $0 + k$ [sums], so $0 \le k$ [Definition 1.8, with $k$ for $i$].
3. $k$ is $k + 0$ [Definition 1.7], so $k \le k$ [Definition 1.8, with $0$ for $i$].
4. $k + 1$ is $k + 1$ [equality], so $k \le k + 1$ [Definition 1.8, with $1$ for $i$].
5. $k + 1$ is $(k + 1) + 0$ [Definition 1.7], so $k + 1 \le k + 1$ [Definition 1.8, with $0$ for $i$], so $k < k + 1$ [Definition 1.8].
6. $0 \le k,$ $k \le k,$ $k \le k + 1$ and $k < k + 1$ [conjunctions, from 2, 3, 4 and 5].
7. The same for every $k$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $j,$ $k$ and $l$ be any numbers, and suppose that $j \le k$ and $k \le l.$
2. $k$ is $j + i$ for some $i$ [Definition 1.8, from the supposition 1]. Take such an $i.$
3. $l$ is $k + i'$ for some $i'$ [Definition 1.8, from the supposition 1]. Take such an $i'.$
4. $l$ is $(j + i) + i'$ [equality, from 2 and 3].
5. $l$ is $j + (i + i')$ [sums, from 4].
6. $j \le l$ [Definition 1.8, with $i + i'$ for $i,$ from 5].
7. $j \le l$ [by For some elimination, which ends the choices in 2 and 3, from 6. The letters $i$ and $i'$ are not free in this statement].
8. If $j \le k$ and $k \le l,$ then $j \le l$ [by If introduction, which ends the supposition 1].
9. The same for every $j,$ $k$ and $l$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $j$ and $k$ be any numbers.
2. *From left to right.*
   1. Suppose that $j + 1 \le k + 1.$
   2. $k + 1$ is $(j + 1) + i$ for some $i$ [Definition 1.8, from the supposition 2.1]. Take such an $i.$
   3. $k + 1$ is $(j + i) + 1$ [sums, from 2.2].
   4. $k$ is $j + i$ [Numbers (§1.1), from 2.3].
   5. $j \le k$ [Definition 1.8, from 2.4].
   6. $j \le k$ [by For some elimination, which ends the choice in 2.2, from 2.5. The letter $i$ is not free in this statement].
   7. If $j + 1 \le k + 1,$ then $j \le k$ [by If introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $j \le k.$
   2. $k$ is $j + i$ for some $i$ [Definition 1.8, from the supposition 3.1]. Take such an $i.$
   3. $k + 1$ is $(j + i) + 1$ [equality, from 3.2].
   4. $k + 1$ is $(j + 1) + i$ [sums, from 3.3].
   5. $j + 1 \le k + 1$ [Definition 1.8, from 3.4].
   6. $j + 1 \le k + 1$ [by For some elimination, which ends the choice in 3.2, from 3.5. The letter $i$ is not free in this statement].
   7. If $j \le k,$ then $j + 1 \le k + 1$ [by If introduction, which ends the supposition 3.1].
4. $j + 1 \le k + 1$ if and only if $j \le k$ [conjunctions, from 2.7 and 3.7].
5. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

*Proof of part 4.*

1. Let $k$ be any number. We use Induction on $j,$ where $P(j)$ is: $j \le k$ or $k < j.$
2. *Base.*
   1. $0 \le k$ [part 1], so $P(0)$ [by Or introduction].
3. *Step.*
   1. Let $j$ be any number, and suppose that $P(j)$ (the induction hypothesis).
   2. Case: $j \le k.$
      1. $k$ is $j + i$ for some $i$ [Definition 1.8, from the case 3.2]. Take such an $i.$
      2. $i$ is 0, or $i$ is $i' + 1$ for some $i'$ [Lemma 1.1, part 1, with $i$ for $n$ and $i'$ for $k$].
      3. Case: $i$ is 0.
         1. $k$ is $j + 0$ [equality, from 3.2.1 and the case 3.2.3].
         2. $j + 0$ is $j$ [Definition 1.7].
         3. $j < j + 1$ [part 1, with $j$ for $k$].
         4. $k < j + 1$ [equality, from 3.2.3.1, 3.2.3.2 and 3.2.3.3].
         5. $P(j + 1)$ [by Or introduction, from 3.2.3.4].
      4. Case: $i$ is $i' + 1$ for some $i'.$ Take such an $i'.$
         1. $k$ is $j + (i' + 1)$ [equality, from 3.2.1 and the case 3.2.4].
         2. $k$ is $(j + 1) + i'$ [sums, from 3.2.4.1].
         3. $j + 1 \le k$ [Definition 1.8, with $i'$ for $i,$ from 3.2.4.2].
         4. $P(j + 1)$ [by Or introduction, from 3.2.4.3].
         5. $P(j + 1)$ [by For some elimination, which ends the choice in 3.2.4, from 3.2.4.4. The letter $i'$ is not free in this statement].
      5. $P(j + 1)$ [by Or elimination on 3.2.2. Both cases end with this statement: 3.2.3.5 and 3.2.4.5].
      6. $P(j + 1)$ [by For some elimination, which ends the choice in 3.2.1, from 3.2.5. The letter $i$ is not free in this statement].
   3. Case: $k < j.$
      1. $k + 1 \le j$ [Definition 1.8, from the case 3.3].
      2. $j \le j + 1$ [part 1, with $j$ for $k$].
      3. $k + 1 \le j + 1$ [part 2, with $k + 1,$ $j$ and $j + 1$ for $j,$ $k$ and $l,$ from 3.3.1 and 3.3.2].
      4. $k < j + 1$ [Definition 1.8, from 3.3.3].
      5. $P(j + 1)$ [by Or introduction, from 3.3.4].
   4. $P(j + 1)$ [by Or elimination on the supposition 3.1. Both cases end with this statement: 3.2.6 and 3.3.5].
   5. If $P(j),$ then $P(j + 1)$ [by If introduction, which ends the supposition 3.1].
   6. For every $j,$ if $P(j),$ then $P(j + 1)$ [by For every introduction, announced in 3.1].
4. $P(j)$ for every $j$ [Induction (§1.1), from 2.1 and 3.6].
5. $j \le k$ or $k < j,$ for every $j$ and $k$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 5.*

1. Let $j$ and $k$ be any numbers, and suppose that $j \le k$ and $k < j.$
2. $k$ is $j + i$ for some $i$ [Definition 1.8, from the supposition 1]. Take such an $i.$
3. $k + 1 \le j$ [Definition 1.8, from the supposition 1].
4. $j$ is $(k + 1) + i'$ for some $i'$ [Definition 1.8, from 3]. Take such an $i'.$
5. $k$ is $((k + 1) + i') + i$ [equality, from 2 and 4].
6. $0 + k$ is $((i' + i) + 1) + k$ [sums, from 5].
7. 0 is $(i' + i) + 1$ [Lemma 1.1, part 6, with $0,$ $(i' + i) + 1$ and $k$ for $j,$ $k$ and $l,$ from 6].
8. $(i' + i) + 1$ is not 0 [Numbers (§1.1)].
9. $(i' + i) + 1$ is 0 [equality, from 7].
10. $0 = 1$ [by If elimination, from 8 and 9].
11. $0 = 1$ [by For some elimination, which ends the choices in 2 and 4, from 10. The letters $i$ and $i'$ are not free in this statement].
12. Not both $j \le k$ and $k < j$ [by If introduction, which ends the supposition 1].
13. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

*Proof of part 6.*

1. Let $j$ and $k$ be any numbers, and suppose that $j \le k.$
2. $k$ is $j + i$ for some $i$ [Definition 1.8, from the supposition 1]. Take such an $i.$
3. $i$ is 0, or $i$ is $i' + 1$ for some $i'$ [Lemma 1.1, part 1, with $i$ for $n$ and $i'$ for $k$].
4. Case: $i$ is 0.
   1. $k$ is $j + 0$ [equality, from 2 and the case 4].
   2. $j + 0$ is $j$ [Definition 1.7].
   3. $j$ is $k$ [equality, from 4.1 and 4.2].
   4. $j < k,$ or $j$ is $k$ [by Or introduction, from 4.3].
5. Case: $i$ is $i' + 1$ for some $i'.$ Take such an $i'.$
   1. $k$ is $j + (i' + 1)$ [equality, from 2 and the case 5].
   2. $k$ is $(j + 1) + i'$ [sums, from 5.1].
   3. $j + 1 \le k$ [Definition 1.8, with $i'$ for $i,$ from 5.2].
   4. $j < k$ [Definition 1.8, from 5.3].
   5. $j < k,$ or $j$ is $k$ [by Or introduction, from 5.4].
   6. $j < k,$ or $j$ is $k$ [by For some elimination, which ends the choice in 5, from 5.5. The letter $i'$ is not free in this statement].
6. $j < k,$ or $j$ is $k$ [by Or elimination on 3. Both cases end with this statement: 4.4 and 5.6].
7. $j < k,$ or $j$ is $k$ [by For some elimination, which ends the choice in 2, from 6. The letter $i$ is not free in this statement].
8. If $j \le k,$ then $j < k,$ or $j$ is $k$ [by If introduction, which ends the supposition 1].
9. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

*Proof of part 7.*

1. Let $k$ be any number.
2. $0 \le k$ and $k \le k$ [part 1].
3. We show that not $k < 0.$
   1. Suppose that $k < 0.$
   2. $0 = 1$ [part 5, with $0$ for $j,$ from 2 and the supposition 3.1].
   3. Not $k < 0$ [by If introduction, which ends the supposition 3.1].
4. We show that not $k < k.$
   1. Suppose that $k < k.$
   2. $0 = 1$ [part 5, with $k$ for $j,$ from 2 and the supposition 4.1].
   3. Not $k < k$ [by If introduction, which ends the supposition 4.1].
5. Not $k < 0,$ and not $k < k$ [conjunctions, from 3.3 and 4.3].
6. The same for every $k$ [by For every introduction, announced in 1]. ∎

*Proof of part 8.*

1. Let $j$ and $k$ be any numbers.
2. $j + 1 \le k + 1$ if and only if $j \le k$ [part 3].
3. $j < k + 1$ if and only if $j \le k$ [Definition 1.8, from 2].
4. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

### 1.3.2 Decidable properties

**Definition 1.9 (decidable).** Let $P(r)$ be a property, and let $F$ be a function whose value is a
number.

1. $F$ is a ***test*** for $P(r)$ if this statement has been proved: for every $r,$ either $F(r) = 1$ and $P(r),$ or $F(r) = 0$ and not $P(r).$
2. A property is ***decidable*** if there is a test for it.

The same words are used for properties of several objects, such as $P(j, k).$ The test then has the
same arguments.

**Definition 1.10 (alternative values).** The value of $\mathrm{cond}$ is one of its last two
arguments, which have the same kind. It is defined by cases for its first argument, a number:

$$\mathrm{cond}(0, p, q) = q \qquad\qquad \mathrm{cond}(k + 1, p, q) = p$$

**Example.** $\mathrm{cond}(1, 5, 7)$ is 5, because 1 is $0 + 1.$ $\mathrm{cond}(0, 5, 7)$ is 7.

**Lemma 1.3 (tests).**

*Letters:* $P(r),$ a property; $F,$ a test for it.

*Statement:*

1. $P(r)$ or not $P(r).$
2. If $P(r),$ then $F(r)$ is 1, and $\mathrm{cond}(F(r), p, q)$ is $p.$
3. If not $P(r),$ then $F(r)$ is 0, and $\mathrm{cond}(F(r), p, q)$ is $q.$

*Proof of part 1.*

1. Let $r$ be any object.
2. $F(r) = 1$ and $P(r),$ or $F(r) = 0$ and not $P(r)$ [Definition 1.9].
3. Case: $F(r) = 1$ and $P(r).$
   1. $P(r)$ or not $P(r)$ [by Or introduction, from the case 3].
4. Case: $F(r) = 0$ and not $P(r).$
   1. $P(r)$ or not $P(r)$ [by Or introduction, from the case 4].
5. $P(r)$ or not $P(r)$ [by Or elimination on 2. Both cases end with this statement: 3.1 and 4.1].
6. The same for every $r$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $r,$ $p$ and $q$ be any objects, and suppose that $P(r).$
2. $F(r) = 1$ and $P(r),$ or $F(r) = 0$ and not $P(r)$ [Definition 1.9].
3. Case: $F(r) = 1$ and $P(r).$
   1. $F(r) = 1$ [conjunctions, from the case 3].
4. Case: $F(r) = 0$ and not $P(r).$
   1. $0 = 1$ [by If elimination, from the case 4 and the supposition 1].
   2. $F(r) = 1$ [by Contradiction, from 4.1].
5. $F(r) = 1$ [by Or elimination on 2. Both cases end with this statement: 3.1 and 4.2].
6. $\mathrm{cond}(1, p, q)$ is $p$ [Definition 1.10, with $0$ for $k$].
7. $\mathrm{cond}(F(r), p, q)$ is $p$ [equality, from 5 and 6].
8. $F(r)$ is 1, and $\mathrm{cond}(F(r), p, q)$ is $p$ [conjunctions, from 5 and 7].
9. If $P(r),$ then $F(r)$ is 1, and $\mathrm{cond}(F(r), p, q)$ is $p$ [by If introduction, which ends the supposition 1].
10. The same for every $r,$ $p$ and $q$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $r,$ $p$ and $q$ be any objects, and suppose that not $P(r).$
2. $F(r) = 1$ and $P(r),$ or $F(r) = 0$ and not $P(r)$ [Definition 1.9].
3. Case: $F(r) = 1$ and $P(r).$
   1. $0 = 1$ [by If elimination, from the supposition 1 and the case 3].
   2. $F(r) = 0$ [by Contradiction, from 3.1].
4. Case: $F(r) = 0$ and not $P(r).$
   1. $F(r) = 0$ [conjunctions, from the case 4].
5. $F(r) = 0$ [by Or elimination on 2. Both cases end with this statement: 3.2 and 4.1].
6. $\mathrm{cond}(0, p, q)$ is $q$ [Definition 1.10].
7. $\mathrm{cond}(F(r), p, q)$ is $q$ [equality, from 5 and 6].
8. $F(r)$ is 0, and $\mathrm{cond}(F(r), p, q)$ is $q$ [conjunctions, from 5 and 7].
9. If not $P(r),$ then $F(r)$ is 0, and $\mathrm{cond}(F(r), p, q)$ is $q$ [by If introduction, which ends the supposition 1].
10. The same for every $r,$ $p$ and $q$ [by For every introduction, announced in 1]. ∎

By part 1, a proof may be based on the alternatives $P(r)$ and not $P(r)$ if $P(r)$ is decidable.

**How alternative values are written.** In a function definition, we write the term
$\mathrm{cond}(F(r), X, Y)$ as: $X$ if $P(r),$ and $Y$ otherwise. We do the same with any term in
place of $r.$ By parts 2 and 3, it is $X$ if $P(r),$ and $Y$ if not $P(r).$ A step that uses this
cites the definition of the function, and Lemma 1.3.

**Lemma 1.4 (combined properties).**

*Letters:* $P(r)$ and $Q(r),$ properties; $F$ and $G,$ tests for them.

*Statement:* The functions in the table are tests for the properties in the first column.

| Property | Test |
|---|---|
| 1. not $P(r)$ | $H_1(r) = \mathrm{cond}(F(r), 0, 1)$ |
| 2. $P(r)$ and $Q(r)$ | $H_2(r) = \mathrm{cond}(F(r), G(r), 0)$ |
| 3. $P(r)$ or $Q(r)$ | $H_3(r) = \mathrm{cond}(F(r), 1, G(r))$ |

*Proof of part 1.* $T(r)$ is: $H_1(r) = 1$ and not $P(r),$ or $H_1(r) = 0$ and not not $P(r).$

1. Let $r$ be any object.
2. $P(r)$ or not $P(r)$ [Lemma 1.3, part 1].
3. Case: $P(r).$
   1. $H_1(r)$ is 0 [definition of $H_1$ and Lemma 1.3, part 2, from the case 3].
   2. Suppose that not $P(r).$
   3. $0 = 1$ [by If elimination, from the supposition 3.2 and the case 3].
   4. Not not $P(r)$ [by If introduction, which ends the supposition 3.2].
   5. $T(r)$ [conjunctions and Or introduction, from 3.1 and 3.4].
4. Case: not $P(r).$
   1. $H_1(r)$ is 1 [definition of $H_1$ and Lemma 1.3, part 3, from the case 4].
   2. $T(r)$ [conjunctions and Or introduction, from 4.1 and the case 4].
5. $T(r)$ [by Or elimination on 2. Both cases end with this statement: 3.5 and 4.2].
6. $T(r)$ for every $r$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.* $T(r)$ is: $H_2(r) = 1$ and $P(r)$ and $Q(r),$ or $H_2(r) = 0$ and not both
$P(r)$ and $Q(r).$

1. Let $r$ be any object.
2. $P(r)$ or not $P(r)$ [Lemma 1.3, part 1].
3. Case: $P(r).$
   1. $H_2(r)$ is $G(r)$ [definition of $H_2$ and Lemma 1.3, part 2, from the case 3].
   2. $G(r) = 1$ and $Q(r),$ or $G(r) = 0$ and not $Q(r)$ [Definition 1.9].
   3. Case: $G(r) = 1$ and $Q(r).$
      1. $H_2(r)$ is 1 [equality, from 3.1 and the case 3.3].
      2. $T(r)$ [conjunctions and Or introduction, from 3.3.1, the case 3 and the case 3.3].
   4. Case: $G(r) = 0$ and not $Q(r).$
      1. $H_2(r)$ is 0 [equality, from 3.1 and the case 3.4].
      2. Suppose that $P(r)$ and $Q(r).$
      3. $0 = 1$ [by If elimination, from the case 3.4 and the supposition 3.4.2].
      4. Not both $P(r)$ and $Q(r)$ [by If introduction, which ends the supposition 3.4.2].
      5. $T(r)$ [conjunctions and Or introduction, from 3.4.1 and 3.4.4].
   5. $T(r)$ [by Or elimination on 3.2. Both cases end with this statement: 3.3.2 and 3.4.5].
4. Case: not $P(r).$
   1. $H_2(r)$ is 0 [definition of $H_2$ and Lemma 1.3, part 3, from the case 4].
   2. Suppose that $P(r)$ and $Q(r).$
   3. $0 = 1$ [by If elimination, from the case 4 and the supposition 4.2].
   4. Not both $P(r)$ and $Q(r)$ [by If introduction, which ends the supposition 4.2].
   5. $T(r)$ [conjunctions and Or introduction, from 4.1 and 4.4].
5. $T(r)$ [by Or elimination on 2. Both cases end with this statement: 3.5 and 4.5].
6. $T(r)$ for every $r$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.* $T(r)$ is: $H_3(r) = 1,$ and $P(r)$ or $Q(r);$ or else $H_3(r) = 0,$ and neither
$P(r)$ nor $Q(r).$ Here, "neither $P(r)$ nor $Q(r)$" stands for: not ($P(r)$ or $Q(r)$).

1. Let $r$ be any object.
2. $P(r)$ or not $P(r)$ [Lemma 1.3, part 1].
3. Case: $P(r).$
   1. $H_3(r)$ is 1 [definition of $H_3$ and Lemma 1.3, part 2, from the case 3].
   2. $P(r)$ or $Q(r)$ [by Or introduction, from the case 3].
   3. $T(r)$ [conjunctions and Or introduction, from 3.1 and 3.2].
4. Case: not $P(r).$
   1. $H_3(r)$ is $G(r)$ [definition of $H_3$ and Lemma 1.3, part 3, from the case 4].
   2. $G(r) = 1$ and $Q(r),$ or $G(r) = 0$ and not $Q(r)$ [Definition 1.9].
   3. Case: $G(r) = 1$ and $Q(r).$
      1. $H_3(r)$ is 1 [equality, from 4.1 and the case 4.3].
      2. $P(r)$ or $Q(r)$ [by Or introduction, from the case 4.3].
      3. $T(r)$ [conjunctions and Or introduction, from 4.3.1 and 4.3.2].
   4. Case: $G(r) = 0$ and not $Q(r).$
      1. $H_3(r)$ is 0 [equality, from 4.1 and the case 4.4].
      2. Suppose that $P(r)$ or $Q(r).$
      3. Case: $P(r).$
         1. $0 = 1$ [by If elimination, from the case 4 and the case 4.4.3].
      4. Case: $Q(r).$
         1. $0 = 1$ [by If elimination, from the case 4.4 and the case 4.4.4].
      5. $0 = 1$ [by Or elimination on the supposition 4.4.2. Both cases end with this statement: 4.4.3.1 and 4.4.4.1].
      6. Neither $P(r)$ nor $Q(r)$ [by If introduction, which ends the supposition 4.4.2].
      7. $T(r)$ [conjunctions and Or introduction, from 4.4.1 and 4.4.6].
   5. $T(r)$ [by Or elimination on 4.2. Both cases end with this statement: 4.3.3 and 4.4.7].
5. $T(r)$ [by Or elimination on 2. Both cases end with this statement: 3.3 and 4.5].
6. $T(r)$ for every $r$ [by For every introduction, announced in 1]. ∎

**The functions for comparing numbers.** The value of $\mathrm{le}(j, k)$ is 1 if $j \le k,$ and 0
otherwise. This is proved in Lemma 1.5. The function is defined by recursion on its first argument:

$$\mathrm{le}(0, k) = 1 \qquad\qquad \mathrm{le}(j + 1, k) = \mathrm{cond}(k, \mathrm{le}(j, \mathrm{pred}(k)), 0)$$

The function $\mathrm{lt}$ is given by the explicit definition
$\mathrm{lt}(j, k) = \mathrm{le}(j + 1, k).$

**Example.** $\mathrm{le}(1, 2)$ is $\mathrm{cond}(2, \mathrm{le}(0, \mathrm{pred}(2)), 0).$ This is
$\mathrm{le}(0, 1),$ which is 1.

**The functions for comparing signs.** The function $\mathrm{class}$ is defined by cases. The table
gives its values, and those of $\mathrm{index}$ (§1.1.3.3):

| $p$ | $\lambda$ | $\Pi$ | $($ | $)$ | $:$ | $.$ | $\vdash$ | $\equiv$ | $\mathsf{ctx}$ | $\mathsf v_k$ | $\mathsf U_k$ |
|---|---|---|---|---|---|---|---|---|---|---|---|
| $\mathrm{class}(p)$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| $\mathrm{index}(p)$ | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | $k$ | $k$ |

**Lemma 1.5 (comparing numbers and signs).**

1. $\mathrm{le}$ is a test for $j \le k.$
2. $\mathrm{lt}$ is a test for $j < k.$
3. $j = k$ is decidable, for numbers $j$ and $k.$
4. $p$ is $q$ if and only if $\mathrm{class}(p)$ is $\mathrm{class}(q)$ and $\mathrm{index}(p)$ is $\mathrm{index}(q),$ for signs $p$ and $q.$
5. $p = q$ is decidable, for signs $p$ and $q.$

*Proof of part 1.* $T(j, k)$ is: $\mathrm{le}(j, k) = 1$ and $j \le k,$ or $\mathrm{le}(j, k) = 0$
and not $j \le k.$ By Induction on $j,$ where $P(j)$ is: $T(j, k)$ for every $k.$

1. *Base.*
   1. Let $k$ be any number.
   2. $\mathrm{le}(0, k)$ is 1 [definition of $\mathrm{le}$].
   3. $0 \le k$ [Lemma 1.2, part 1].
   4. $T(0, k)$ [conjunctions and Or introduction, from 1.2 and 1.3].
   5. $P(0)$ [by For every introduction, announced in 1.1].
2. *Step.*
   1. Let $j$ and $k$ be any numbers, and suppose that $P(j)$ (the induction hypothesis).
   2. $k$ is 0, or $k$ is $k' + 1$ for some $k'$ [Lemma 1.1, part 1, with $k$ for $n$ and $k'$ for $k$].
   3. Case: $k$ is 0.
      1. $\mathrm{le}(j + 1, 0)$ is $\mathrm{cond}(0, \mathrm{le}(j, \mathrm{pred}(0)), 0)$ [definition of $\mathrm{le}$].
      2. $\mathrm{le}(j + 1, 0)$ is 0 [Definition 1.10 and equality, from 2.3.1].
      3. Not $j < 0$ [Lemma 1.2, part 7, with $j$ for $k$], so not $j + 1 \le 0$ [Definition 1.8].
      4. $T(j + 1, 0)$ [conjunctions and Or introduction, from 2.3.2 and 2.3.3].
      5. $T(j + 1, k)$ [equality, from 2.3.4 and the case 2.3].
   4. Case: $k$ is $k' + 1$ for some $k'.$ Take such a $k'.$
      1. $\mathrm{le}(j + 1, k' + 1)$ is $\mathrm{cond}(k' + 1, \mathrm{le}(j, \mathrm{pred}(k' + 1)), 0)$ [definition of $\mathrm{le}$].
      2. $\mathrm{le}(j + 1, k' + 1)$ is $\mathrm{le}(j, \mathrm{pred}(k' + 1))$ [Definition 1.10 and equality, from 2.4.1].
      3. $\mathrm{pred}(k' + 1)$ is $k'$ [definition of $\mathrm{pred}$ (§1.1.3.3)].
      4. $\mathrm{le}(j + 1, k' + 1)$ is $\mathrm{le}(j, k')$ [equality, from 2.4.2 and 2.4.3].
      5. $j + 1 \le k' + 1$ if and only if $j \le k'$ [Lemma 1.2, part 3, with $k'$ for $k$].
      6. $T(j, k')$ [the supposition 2.1, with $k'$ for $k$].
      7. $\mathrm{le}(j + 1, k' + 1) = 1$ and $j \le k',$ or $\mathrm{le}(j + 1, k' + 1) = 0$ and not $j \le k'$ [equality, from 2.4.4 and 2.4.6].
      8. $T(j + 1, k' + 1)$ [equivalence, from 2.4.5 and 2.4.7].
      9. $T(j + 1, k)$ [equality, from 2.4.8 and the case 2.4].
      10. $T(j + 1, k)$ [by For some elimination, which ends the choice in 2.4, from 2.4.9. The letter $k'$ is not free in this statement].
   5. $T(j + 1, k)$ [by Or elimination on 2.2. Both cases end with this statement: 2.3.5 and 2.4.10].
   6. $P(j + 1)$ [by For every introduction, for $k,$ from 2.5. The letter $k$ is not free in the supposition 2.1].
   7. If $P(j),$ then $P(j + 1)$ [by If introduction, which ends the supposition 2.1].
   8. For every $j,$ if $P(j),$ then $P(j + 1)$ [by For every introduction, announced in 2.1].
3. $P(j)$ for every $j$ [Induction (§1.1), from 1.5 and 2.8]. ∎

*Proof of part 2.*

1. Let $j$ and $k$ be any numbers.
2. $\mathrm{le}(j + 1, k) = 1$ and $j + 1 \le k,$ or $\mathrm{le}(j + 1, k) = 0$ and not $j + 1 \le k$ [part 1, with $j + 1$ for $j$].
3. $\mathrm{lt}(j, k) = 1$ and $j < k,$ or $\mathrm{lt}(j, k) = 0$ and not $j < k$ [definition of $\mathrm{lt},$ Definition 1.8 and equality, from 2].
4. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.* $H$ is the test for ($j \le k,$ and not $j < k$) that Lemma 1.4, parts 1 and 2,
gives with the tests $\mathrm{le}$ and $\mathrm{lt}.$

1. Let $j$ and $k$ be any numbers.
2. *From left to right.*
   1. Suppose that $j$ is $k.$
   2. $k \le k,$ and not $k < k$ [Lemma 1.2, parts 1 and 7].
   3. $j \le k,$ and not $j < k$ [equality, from 2.2 and the supposition 2.1].
   4. If $j$ is $k,$ then $j \le k,$ and not $j < k$ [by If introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $j \le k,$ and not $j < k.$
   2. $j < k,$ or $j$ is $k$ [Lemma 1.2, part 6, from the supposition 3.1].
   3. $j$ is $k$ [equivalence, from 3.2 and the supposition 3.1].
   4. If $j \le k,$ and not $j < k,$ then $j$ is $k$ [by If introduction, which ends the supposition 3.1].
4. $j \le k$ and not $j < k,$ if and only if $j$ is $k$ [conjunctions, from 2.4 and 3.4].
5. $H(j, k) = 1$ and ($j \le k,$ and not $j < k$), or $H(j, k) = 0$ and not ($j \le k,$ and not $j < k$) [Lemma 1.4, parts 1 and 2, with parts 1 and 2 of this lemma].
6. $H(j, k) = 1$ and $j$ is $k,$ or $H(j, k) = 0$ and $j$ is not $k$ [equivalence, from 4 and 5].
7. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

We call the test $H$ of part 3 $\mathrm{eq}.$

*Proof of part 4.* The function $\mathrm{sgn}$ finds the sign from the two numbers.
$\mathrm{sgn}(n, k)$ is $\lambda$ if $n$ is 0; otherwise $\Pi$ if $n$ is 1; otherwise the opening
parenthesis if $n$ is 2; and so on, in the order of the table above. It is $\mathsf v_k$ if $n$ is
9, and $\mathsf U_k$ otherwise. The conditions are decidable [part 3].

1. We show that for every sign $p,$ $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p.$
   1. Let $p$ be any sign.
   2. $p$ is one of the nine signs without a number, or $p$ is $\mathsf v_k$ for some $k,$ or $p$ is $\mathsf U_k$ for some $k$ [Signs (§1.1)].
   3. Case: $p$ is one of the nine signs without a number.
      1. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p$ [definitions of $\mathrm{class}$ and $\mathrm{sgn},$ and Lemma 1.3. There are nine cases, one for each of these signs. In each of them, $\mathrm{class}(p)$ is the number under $p$ in the table, and $\mathrm{sgn}$ gives the sign above this number].
   4. Case: $p$ is $\mathsf v_k$ for some $k.$ Take such a $k.$
      1. $\mathrm{class}(p)$ is 9, and $\mathrm{index}(p)$ is $k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the case 1.4].
      2. $\mathrm{sgn}(9, k)$ is $\mathsf v_k$ [definition of $\mathrm{sgn},$ and Lemma 1.3].
      3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p$ [equality, from 1.4.1, 1.4.2 and the case 1.4].
      4. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p$ [by For some elimination, which ends the choice in 1.4, from 1.4.3. The letter $k$ is not free in this statement].
   5. Case: $p$ is $\mathsf U_k$ for some $k.$ Take such a $k.$
      1. $\mathrm{class}(p)$ is 10, and $\mathrm{index}(p)$ is $k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the case 1.5].
      2. $\mathrm{sgn}(10, k)$ is $\mathsf U_k$ [definition of $\mathrm{sgn},$ and Lemma 1.3].
      3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p$ [equality, from 1.5.1, 1.5.2 and the case 1.5].
      4. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p$ [by For some elimination, which ends the choice in 1.5, from 1.5.3. The letter $k$ is not free in this statement].
   6. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p$ [by Or elimination on 1.2. All cases end with this statement: 1.3.1, 1.4.4 and 1.5.4].
   7. The same for every sign $p$ [by For every introduction, announced in 1.1].
2. Let $p$ and $q$ be any signs.
3. *From left to right.*
   1. Suppose that $p$ is $q.$
   2. $\mathrm{class}(p)$ is $\mathrm{class}(q),$ and $\mathrm{index}(p)$ is $\mathrm{index}(q)$ [equality, from the supposition 3.1].
   3. If $p$ is $q,$ then $\mathrm{class}(p)$ is $\mathrm{class}(q),$ and $\mathrm{index}(p)$ is $\mathrm{index}(q)$ [by If introduction, which ends the supposition 3.1].
4. *From right to left.*
   1. Suppose that $\mathrm{class}(p)$ is $\mathrm{class}(q),$ and $\mathrm{index}(p)$ is $\mathrm{index}(q).$
   2. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $\mathrm{sgn}(\mathrm{class}(q), \mathrm{index}(q))$ [equality, from the supposition 4.1].
   3. $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p))$ is $p,$ and $\mathrm{sgn}(\mathrm{class}(q), \mathrm{index}(q))$ is $q$ [from 1.7].
   4. $p$ is $q$ [equality, from 4.2 and 4.3].
   5. If $\mathrm{class}(p)$ is $\mathrm{class}(q),$ and $\mathrm{index}(p)$ is $\mathrm{index}(q),$ then $p$ is $q$ [by If introduction, which ends the supposition 4.1].
5. $p$ is $q$ if and only if $\mathrm{class}(p)$ is $\mathrm{class}(q)$ and $\mathrm{index}(p)$ is $\mathrm{index}(q)$ [conjunctions, from 3.3 and 4.5].
6. The same for all signs $p$ and $q$ [by For every introduction, announced in 2]. ∎

*Proof of part 5.* $H$ is the test for ($\mathrm{class}(p)$ is $\mathrm{class}(q)$ and
$\mathrm{index}(p)$ is $\mathrm{index}(q)$) that Lemma 1.4, part 2, gives with the tests
$\mathrm{eq}(\mathrm{class}(p), \mathrm{class}(q))$ and
$\mathrm{eq}(\mathrm{index}(p), \mathrm{index}(q)).$

1. Let $p$ and $q$ be any signs.
2. $H(p, q) = 1$ and ($\mathrm{class}(p)$ is $\mathrm{class}(q)$ and $\mathrm{index}(p)$ is $\mathrm{index}(q)$), or $H(p, q) = 0$ and not ($\mathrm{class}(p)$ is $\mathrm{class}(q)$ and $\mathrm{index}(p)$ is $\mathrm{index}(q)$) [Lemma 1.4, part 2, with part 3 of this lemma].
3. $H(p, q) = 1$ and $p$ is $q,$ or $H(p, q) = 0$ and $p$ is not $q$ [equivalence, from 2 and part 4].
4. The same for all signs $p$ and $q$ [by For every introduction, announced in 1]. ∎

**Definition 1.11 (larger number).** The ***larger*** of two numbers is given by the function
$\mathrm{max}$: $\mathrm{max}(j, k)$ is $k$ if $j \le k,$ and $j$ otherwise.

**Example.** $\mathrm{max}(3, 5)$ is 5, because $3 \le 5.$ $\mathrm{max}(5, 3)$ is 5, because
$5 \le 3$ is false.

**Lemma 1.6 (larger number).** $j \le \mathrm{max}(j, k),$ and $k \le \mathrm{max}(j, k).$

*Proof.*

1. Let $j$ and $k$ be any numbers.
2. $j \le k$ or not $j \le k$ [Lemma 1.3, part 1, and Lemma 1.5, part 1].
3. Case: $j \le k.$
   1. $\mathrm{max}(j, k)$ is $k$ [Definition 1.11 and Lemma 1.3, part 2, from the case 3].
   2. $k \le k$ [Lemma 1.2, part 1].
   3. $j \le \mathrm{max}(j, k),$ and $k \le \mathrm{max}(j, k)$ [equality and conjunctions, from 3.1, 3.2 and the case 3].
4. Case: not $j \le k.$
   1. $\mathrm{max}(j, k)$ is $j$ [Definition 1.11 and Lemma 1.3, part 3, from the case 4].
   2. $j \le k$ or $k < j$ [Lemma 1.2, part 4].
   3. $k < j$ [equivalence, from 4.2 and the case 4].
   4. $k + 1 \le j$ [Definition 1.8, from 4.3].
   5. $k \le k + 1$ [Lemma 1.2, part 1].
   6. $k \le j$ [Lemma 1.2, part 2, with $k,$ $k + 1$ and $j$ for $j,$ $k$ and $l,$ from 4.5 and 4.4].
   7. $j \le j$ [Lemma 1.2, part 1, with $j$ for $k$].
   8. $j \le \mathrm{max}(j, k),$ and $k \le \mathrm{max}(j, k)$ [equality and conjunctions, from 4.1, 4.6 and 4.7].
5. $j \le \mathrm{max}(j, k),$ and $k \le \mathrm{max}(j, k)$ [by Or elimination on 2. Both cases end with this statement: 3.3 and 4.8].
6. The same for every $j$ and $k$ [by For every introduction, announced in 1]. ∎

## 1.4 Lists

This section has three parts: *Length and induction* (§1.4.1), *Concatenation* (§1.4.2), and
*Entries* (§1.4.3).

### 1.4.1 Length and induction

**Definition 1.12 (length).** The ***length*** $|s|$ of a list is a number. It is defined by
recursion on $s$:

$$|\varepsilon| = 0 \qquad\qquad |p :: s| = |s| + 1$$

We say that $s$ is ***shorter*** than $t$ if $|s| < |t|.$

**Example.** $|1 :: (2 :: \varepsilon)|$ is $|2 :: \varepsilon| + 1,$ which is
$(|\varepsilon| + 1) + 1.$ This is 2.

**Lemma 1.7 (length).**

1. If $|s|$ is 0, then $s$ is $\varepsilon.$
2. If $|s|$ is $k + 1,$ then $s$ is $p :: t$ for some $p$ and some $t$ such that $|t|$ is $k.$

*Proof of part 1.*

1. Let $s$ be any list, and suppose that $|s|$ is 0.
2. $s$ is $\varepsilon,$ or $s$ is $p :: t$ for some $p$ and $t$ [Lists (§1.1)].
3. Case: $s$ is $\varepsilon.$
   1. $s$ is $\varepsilon$ [the case 3].
4. Case: $s$ is $p :: t$ for some $p$ and $t.$ Take such $p$ and $t.$
   1. $|p :: t|$ is $|t| + 1$ [Definition 1.12].
   2. $|t| + 1$ is 0 [equality, from 4.1, the case 4 and the supposition 1].
   3. $|t| + 1$ is not 0 [Numbers (§1.1)].
   4. $0 = 1$ [by If elimination, from 4.3 and 4.2].
   5. $s$ is $\varepsilon$ [by Contradiction, from 4.4].
   6. $s$ is $\varepsilon$ [by For some elimination, which ends the choice in 4, from 4.5. The letters $p$ and $t$ are not free in this statement].
5. $s$ is $\varepsilon$ [by Or elimination on 2. Both cases end with this statement: 3.1 and 4.6].
6. If $|s|$ is 0, then $s$ is $\varepsilon$ [by If introduction, which ends the supposition 1].
7. The same for every $s$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.* $Q$ is: $s$ is $p :: t$ for some $p$ and some $t$ such that $|t|$ is $k.$

1. Let $s$ be any list and $k$ any number, and suppose that $|s|$ is $k + 1.$
2. $s$ is $\varepsilon,$ or $s$ is $p :: t$ for some $p$ and $t$ [Lists (§1.1)].
3. Case: $s$ is $\varepsilon.$
   1. $|\varepsilon|$ is 0 [Definition 1.12].
   2. $k + 1$ is 0 [equality, from 3.1, the case 3 and the supposition 1].
   3. $k + 1$ is not 0 [Numbers (§1.1)].
   4. $0 = 1$ [by If elimination, from 3.3 and 3.2].
   5. $Q$ [by Contradiction, from 3.4].
4. Case: $s$ is $p :: t$ for some $p$ and $t.$ Take such $p$ and $t.$
   1. $|p :: t|$ is $|t| + 1$ [Definition 1.12].
   2. $|t| + 1$ is $k + 1$ [equality, from 4.1, the case 4 and the supposition 1].
   3. $|t|$ is $k$ [Numbers (§1.1), from 4.2].
   4. $Q$ [conjunctions and For some introduction, twice, from 4.3 and the case 4].
   5. $Q$ [by For some elimination, which ends the choice in 4, from 4.4. The letters $p$ and $t$ are not free in this statement].
5. $Q$ [by Or elimination on 2. Both cases end with this statement: 3.5 and 4.5].
6. If $|s|$ is $k + 1,$ then $Q$ [by If introduction, which ends the supposition 1].
7. The same for every $s$ and $k$ [by For every introduction, announced in 1]. ∎

**Lemma 1.8 (induction on lists).**

*Letters:* $P(s),$ a property of lists.

*Instance:* let $P(s)$ be: $0 \le |s|.$ If $0 \le |\varepsilon|,$ and if $0 \le |s|$ implies
$0 \le |p :: s|$ for every $p$ and $s,$ then $0 \le |s|$ for every $s.$

*Statement:* If $P(\varepsilon),$ and if $P(s)$ implies $P(p :: s)$ for every $p$ and $s,$ then
$P(s)$ for every $s.$

*Proof.* $Q(k)$ is: $P(s)$ for every $s$ such that $|s|$ is $k.$

1. Suppose that $P(\varepsilon),$ and that $P(s)$ implies $P(p :: s)$ for every $p$ and $s.$ We use Induction on $k$ for the property $Q(k).$
2. *Base.*
   1. Let $s$ be any list, and suppose that $|s|$ is 0.
   2. $s$ is $\varepsilon$ [Lemma 1.7, part 1, from the supposition 2.1].
   3. $P(s)$ [equality, from 2.2 and the supposition 1].
   4. If $|s|$ is 0, then $P(s)$ [by If introduction, which ends the supposition 2.1].
   5. $Q(0)$ [by For every introduction, announced in 2.1].
3. *Step.*
   1. Let $k$ be any number, and suppose that $Q(k)$ (the induction hypothesis).
   2. Let $s$ be any list, and suppose that $|s|$ is $k + 1.$
   3. $s$ is $p :: t$ for some $p$ and some $t$ such that $|t|$ is $k$ [Lemma 1.7, part 2, from the supposition 3.2]. Take such $p$ and $t.$
   4. $P(t)$ [the supposition 3.1, with $t$ for $s,$ from 3.3].
   5. $P(p :: t)$ [the supposition 1, with $t$ for $s,$ from 3.4].
   6. $P(s)$ [equality, from 3.3 and 3.5].
   7. $P(s)$ [by For some elimination, which ends the choice in 3.3, from 3.6. The letters $p$ and $t$ are not free in this statement].
   8. If $|s|$ is $k + 1,$ then $P(s)$ [by If introduction, which ends the supposition 3.2].
   9. $Q(k + 1)$ [by For every introduction, announced in 3.2].
   10. If $Q(k),$ then $Q(k + 1)$ [by If introduction, which ends the supposition 3.1].
   11. For every $k,$ if $Q(k),$ then $Q(k + 1)$ [by For every introduction, announced in 3.1].
4. $Q(k)$ for every $k$ [Induction (§1.1), from 2.5 and 3.11].
5. Let $s$ be any list.
6. $|s|$ is $|s|$ [equality].
7. $P(s)$ [from 4, with $|s|$ for $k,$ and from 6].
8. $P(s)$ for every $s$ [by For every introduction, announced in 5].
9. If the supposition 1 is true, then $P(s)$ for every $s$ [by If introduction, which ends the supposition 1]. ∎

A proof that uses this lemma is called a proof by ***induction on lists***. As in a proof by
Induction, its part *Base* proves $P(\varepsilon),$ and its part *Step* supposes $P(s),$ the
induction hypothesis, and proves $P(p :: s).$

### 1.4.2 Concatenation

**Definition 1.13 (concatenation).** The ***concatenation*** $s\ t$ of two lists is defined by
recursion on $s$:

$$\varepsilon\ t = t \qquad\qquad (p :: s)\ t = p :: (s\ t)$$

**Example.** Let $s$ be $1 :: (2 :: \varepsilon),$ and $t$ be $3 :: \varepsilon.$ Then $s\ t$ is
$1 :: (2 :: (3 :: \varepsilon)).$

**Lemma 1.9 (concatenation).**

1. $s\ \varepsilon$ is $s.$
2. $(s\ t)\ u$ is $s\ (t\ u).$
3. $|s\ t|$ is $|s| + |t|.$
4. If $s\ t$ is $\varepsilon,$ then $s$ is $\varepsilon,$ and $t$ is $\varepsilon.$

*Proof of part 1.* By induction on lists, where $P(s)$ is: $s\ \varepsilon$ is $s.$

1. *Base.*
   1. $\varepsilon\ \varepsilon$ is $\varepsilon$ [Definition 1.13].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $s\ \varepsilon$ is $s$ (the induction hypothesis).
   2. $(p :: s)\ \varepsilon$ is $p :: (s\ \varepsilon)$ [Definition 1.13].
   3. $(p :: s)\ \varepsilon$ is $p :: s$ [equality, from 2.2 and the supposition 2.1].
   4. If $P(s),$ then $P(p :: s)$ [by If introduction, which ends the supposition 2.1].
   5. For every $p$ and $s,$ if $P(s),$ then $P(p :: s)$ [by For every introduction, announced in 2.1].
3. $P(s)$ for every $s$ [Lemma 1.8, from 1.1 and 2.5]. ∎

*Proof of part 2.*

1. Let $t$ and $u$ be any lists. We use induction on lists, where $P(s)$ is: $(s\ t)\ u$ is $s\ (t\ u).$
2. *Base.*
   1. $\varepsilon\ t$ is $t$ [Definition 1.13].
   2. $\varepsilon\ (t\ u)$ is $t\ u$ [Definition 1.13].
   3. $(\varepsilon\ t)\ u$ is $\varepsilon\ (t\ u)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $(s\ t)\ u$ is $s\ (t\ u)$ (the induction hypothesis).
   2. $(p :: s)\ t$ is $p :: (s\ t)$ [Definition 1.13].
   3. $(p :: (s\ t))\ u$ is $p :: ((s\ t)\ u)$ [Definition 1.13].
   4. $((p :: s)\ t)\ u$ is $p :: (s\ (t\ u))$ [equality, from 3.2, 3.3 and the supposition 3.1].
   5. $(p :: s)\ (t\ u)$ is $p :: (s\ (t\ u))$ [Definition 1.13].
   6. $((p :: s)\ t)\ u$ is $(p :: s)\ (t\ u)$ [equality, from 3.4 and 3.5].
   7. If $P(s),$ then $P(p :: s)$ [by If introduction, which ends the supposition 3.1].
   8. For every $p$ and $s,$ if $P(s),$ then $P(p :: s)$ [by For every introduction, announced in 3.1].
4. $P(s)$ for every $s$ [Lemma 1.8, from 2.3 and 3.8].
5. $(s\ t)\ u$ is $s\ (t\ u),$ for every $s,$ $t$ and $u$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 3.*

1. Let $t$ be any list. We use induction on lists, where $P(s)$ is: $|s\ t|$ is $|s| + |t|.$
2. *Base.*
   1. $\varepsilon\ t$ is $t$ [Definition 1.13].
   2. $|\varepsilon|$ is 0 [Definition 1.12].
   3. $0 + |t|$ is $|t|$ [Lemma 1.1, part 2, with $|t|$ for $k$].
   4. $|\varepsilon\ t|$ is $|\varepsilon| + |t|$ [equality, from 2.1, 2.2 and 2.3].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $|s\ t|$ is $|s| + |t|$ (the induction hypothesis).
   2. $(p :: s)\ t$ is $p :: (s\ t)$ [Definition 1.13].
   3. $|p :: (s\ t)|$ is $|s\ t| + 1$ [Definition 1.12].
   4. $|(p :: s)\ t|$ is $(|s| + |t|) + 1$ [equality, from 3.2, 3.3 and the supposition 3.1].
   5. $|(p :: s)\ t|$ is $(|s| + 1) + |t|$ [sums, from 3.4].
   6. $|p :: s|$ is $|s| + 1$ [Definition 1.12].
   7. $|(p :: s)\ t|$ is $|p :: s| + |t|$ [equality, from 3.5 and 3.6].
   8. If $P(s),$ then $P(p :: s)$ [by If introduction, which ends the supposition 3.1].
   9. For every $p$ and $s,$ if $P(s),$ then $P(p :: s)$ [by For every introduction, announced in 3.1].
4. $P(s)$ for every $s$ [Lemma 1.8, from 2.4 and 3.9].
5. $|s\ t|$ is $|s| + |t|,$ for every $s$ and $t$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 4.*

1. Let $s$ and $t$ be any lists, and suppose that $s\ t$ is $\varepsilon.$
2. $s$ is $\varepsilon,$ or $s$ is $p :: s'$ for some $p$ and $s'$ [Lists (§1.1)].
3. Case: $s$ is $\varepsilon.$
   1. $\varepsilon\ t$ is $t$ [Definition 1.13].
   2. $t$ is $\varepsilon$ [equality, from 3.1, the case 3 and the supposition 1].
   3. $s$ is $\varepsilon,$ and $t$ is $\varepsilon$ [conjunctions, from 3.2 and the case 3].
4. Case: $s$ is $p :: s'$ for some $p$ and $s'.$ Take such $p$ and $s'.$
   1. $(p :: s')\ t$ is $p :: (s'\ t)$ [Definition 1.13].
   2. $p :: (s'\ t)$ is $\varepsilon$ [equality, from 4.1, the case 4 and the supposition 1].
   3. $p :: (s'\ t)$ is not $\varepsilon$ [Lists (§1.1)].
   4. $0 = 1$ [by If elimination, from 4.3 and 4.2].
   5. $s$ is $\varepsilon,$ and $t$ is $\varepsilon$ [by Contradiction, from 4.4].
   6. $s$ is $\varepsilon,$ and $t$ is $\varepsilon$ [by For some elimination, which ends the choice in 4, from 4.5. The letters $p$ and $s'$ are not free in this statement].
5. $s$ is $\varepsilon,$ and $t$ is $\varepsilon$ [by Or elimination on 2. Both cases end with this statement: 3.3 and 4.6].
6. If $s\ t$ is $\varepsilon,$ then $s$ is $\varepsilon,$ and $t$ is $\varepsilon$ [by If introduction, which ends the supposition 1].
7. The same for every $s$ and $t$ [by For every introduction, announced in 1]. ∎

**Without parentheses.** From here on, $s\ t\ u$ stands for $s\ (t\ u).$ The same is done with four
or more lists. By part 2, the grouping can be changed. This is the routine step [grouping].

**Objects as lists.** Where a list is expected, $p$ stands for the list $p :: \varepsilon$ from here
on. So $p\ s$ is $p :: s$ [Definition 1.13]. $s\ p$ is the list $s$ with $p$ ***added at the end***.
For example, $1\ 2\ 3$ is $1 :: (2 :: (3 :: \varepsilon)).$

**Definition 1.14 (entry).** $q$ is an ***entry*** of $s,$ or $q$ ***occurs in*** $s,$ if $s$ is
$t\ q\ u$ for some lists $t$ and $u.$

**Example.** 2 is an entry of $1\ 2\ 3,$ because this list is $t\ 2\ u,$ where $t$ is the list $1$
and $u$ is the list $3.$

**Commas.** We can also write commas between the entries of a list, as in $1, 2, 3,$ and between
lists that are concatenated, as in $s, p, t.$ We always do so if the entries are themselves lists.

**Strings of signs.** A list of signs is called a ***string of signs***. It is written without
commas. For example, $\mathsf v_0\ \mathsf v_1$ is a string of signs. But
$\mathsf v_0, \mathsf v_1\ \mathsf v_2$ is a list of strings of signs. Its two entries are the
strings $\mathsf v_0$ and $\mathsf v_1\ \mathsf v_2.$

**Lemma 1.10 (last entry).**

1. If $s$ is not $\varepsilon,$ then $s$ is $t\ p$ for some $t$ and $p.$
2. If $t\ p$ is $t'\ p',$ then $t$ is $t',$ and $p$ is $p'.$

So if $s$ is not $\varepsilon,$ there is only one such $t,$ and only one such $p.$ We call $p$ the
***last entry*** of $s.$

*Proof of part 1.* By induction on lists, where $P(s)$ is: if $s$ is not $\varepsilon,$ then $s$ is
$t\ p$ for some $t$ and $p.$

1. *Base.*
   1. Suppose that $\varepsilon$ is not $\varepsilon.$
   2. $\varepsilon$ is $\varepsilon$ [equality].
   3. $0 = 1$ [by If elimination, from the supposition 1.1 and 1.2].
   4. $\varepsilon$ is $t\ p$ for some $t$ and $p$ [by Contradiction, from 1.3].
   5. $P(\varepsilon)$ [by If introduction, which ends the supposition 1.1].
2. *Step.*
   1. Let $q$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis).
   2. $s$ is $\varepsilon,$ or $s$ is $q'\ u$ for some $q'$ and $u$ [Lists (§1.1)].
   3. Case: $s$ is $\varepsilon.$
      1. $q\ s$ is $q\ \varepsilon$ [equality, from the case 2.3].
      2. $q\ \varepsilon$ is $q,$ and $\varepsilon\ q$ is $q$ [part 1 of Lemma 1.9, and Definition 1.13].
      3. $q\ s$ is $\varepsilon\ q$ [equality, from 2.3.1 and 2.3.2].
      4. $q\ s$ is $t\ p$ for some $t$ and $p$ [by For some introduction, twice, with $\varepsilon$ for $t$ and $q$ for $p,$ from 2.3.3].
      5. $P(q\ s)$ [by If introduction, from 2.3.4].
   4. Case: $s$ is $q'\ u$ for some $q'$ and $u.$ Take such $q'$ and $u.$
      1. $q'\ u$ is not $\varepsilon$ [Lists (§1.1)].
      2. $s$ is not $\varepsilon$ [equality, from 2.4.1 and the case 2.4].
      3. $s$ is $t\ p$ for some $t$ and $p$ [by If elimination, from the supposition 2.1 and 2.4.2]. Take such $t$ and $p.$
      4. $q\ s$ is $(q\ t)\ p$ [equality and grouping, from 2.4.3].
      5. $q\ s$ is $t\ p$ for some $t$ and $p$ [by For some introduction, twice, with $q\ t$ for $t,$ from 2.4.4].
      6. $P(q\ s)$ [by If introduction, from 2.4.5].
      7. $P(q\ s)$ [by For some elimination, which ends the choices in 2.4 and 2.4.3, from 2.4.6. The letters $q',$ $u,$ $t$ and $p$ are not free in this statement].
   5. $P(q\ s)$ [by Or elimination on 2.2. Both cases end with this statement: 2.3.5 and 2.4.7].
   6. If $P(s),$ then $P(q\ s)$ [by If introduction, which ends the supposition 2.1].
   7. For every $q$ and $s,$ if $P(s),$ then $P(q\ s)$ [by For every introduction, announced in 2.1].
3. $P(s)$ for every $s$ [Lemma 1.8, from 1.5 and 2.7]. ∎

*Proof of part 2.* By induction on lists, where $P(t)$ is: for every $t',$ $p$ and $p',$ if $t\ p$
is $t'\ p',$ then $t$ is $t',$ and $p$ is $p'.$

1. *Base.*
   1. Let $t'$ be any list, and $p$ and $p'$ any objects, and suppose that $\varepsilon\ p$ is $t'\ p'.$
   2. $t'$ is $\varepsilon,$ or $t'$ is $q\ u$ for some $q$ and $u$ [Lists (§1.1)].
   3. Case: $t'$ is $\varepsilon.$
      1. $\varepsilon\ p$ is $p :: \varepsilon,$ and $\varepsilon\ p'$ is $p' :: \varepsilon$ [Definition 1.13].
      2. $p :: \varepsilon$ is $p' :: \varepsilon$ [equality, from 1.3.1, the case 1.3 and the supposition 1.1].
      3. $p$ is $p'$ [Splitting (§1.1), from 1.3.2].
      4. $\varepsilon$ is $t',$ and $p$ is $p'$ [equality and conjunctions, from the case 1.3 and 1.3.3].
   4. Case: $t'$ is $q\ u$ for some $q$ and $u.$ Take such $q$ and $u.$
      1. $\varepsilon\ p$ is $p :: \varepsilon,$ and $(q\ u)\ p'$ is $q :: (u\ p')$ [Definition 1.13].
      2. $p :: \varepsilon$ is $q :: (u\ p')$ [equality, from 1.4.1, the case 1.4 and the supposition 1.1].
      3. $u\ p'$ is $\varepsilon$ [Splitting (§1.1) and equality, from 1.4.2].
      4. $p' :: \varepsilon$ is $\varepsilon$ [Lemma 1.9, part 4, with $u$ and $p'$ for $s$ and $t,$ from 1.4.3].
      5. $p' :: \varepsilon$ is not $\varepsilon$ [Lists (§1.1)].
      6. $0 = 1$ [by If elimination, from 1.4.5 and 1.4.4].
      7. $\varepsilon$ is $t',$ and $p$ is $p'$ [by Contradiction, from 1.4.6].
      8. $\varepsilon$ is $t',$ and $p$ is $p'$ [by For some elimination, which ends the choice in 1.4, from 1.4.7. The letters $q$ and $u$ are not free in this statement].
   5. $\varepsilon$ is $t',$ and $p$ is $p'$ [by Or elimination on 1.2. Both cases end with this statement: 1.3.4 and 1.4.8].
   6. If $\varepsilon\ p$ is $t'\ p',$ then $\varepsilon$ is $t',$ and $p$ is $p'$ [by If introduction, which ends the supposition 1.1].
   7. $P(\varepsilon)$ [by For every introduction, announced in 1.1].
2. *Step.*
   1. Let $q$ be any object and $t$ any list, and suppose that $P(t)$ (the induction hypothesis).
   2. Let $t'$ be any list, and $p$ and $p'$ any objects, and suppose that $q\ t\ p$ is $t'\ p'.$
   3. $t'$ is $\varepsilon,$ or $t'$ is $q'\ u$ for some $q'$ and $u$ [Lists (§1.1)].
   4. Case: $t'$ is $\varepsilon.$
      1. $\varepsilon\ p'$ is $p' :: \varepsilon$ [Definition 1.13].
      2. $q :: (t\ p)$ is $p' :: \varepsilon$ [equality, from 2.4.1, the case 2.4 and the supposition 2.2].
      3. $t\ p$ is $\varepsilon$ [Splitting (§1.1), from 2.4.2].
      4. $p :: \varepsilon$ is $\varepsilon$ [Lemma 1.9, part 4, with $t$ and $p$ for $s$ and $t,$ from 2.4.3].
      5. $p :: \varepsilon$ is not $\varepsilon$ [Lists (§1.1)].
      6. $0 = 1$ [by If elimination, from 2.4.5 and 2.4.4].
      7. $q\ t$ is $t',$ and $p$ is $p'$ [by Contradiction, from 2.4.6].
   5. Case: $t'$ is $q'\ u$ for some $q'$ and $u.$ Take such $q'$ and $u.$
      1. $q :: (t\ p)$ is $q' :: (u\ p')$ [equality and grouping, from the case 2.5 and the supposition 2.2].
      2. $q$ is $q',$ and $t\ p$ is $u\ p'$ [Splitting (§1.1), from 2.5.1].
      3. $t$ is $u,$ and $p$ is $p'$ [the supposition 2.1, with $u$ for $t',$ from 2.5.2].
      4. $q\ t$ is $t',$ and $p$ is $p'$ [equality and conjunctions, from 2.5.2, 2.5.3 and the case 2.5].
      5. $q\ t$ is $t',$ and $p$ is $p'$ [by For some elimination, which ends the choice in 2.5, from 2.5.4. The letters $q'$ and $u$ are not free in this statement].
   6. $q\ t$ is $t',$ and $p$ is $p'$ [by Or elimination on 2.3. Both cases end with this statement: 2.4.7 and 2.5.5].
   7. If $q\ t\ p$ is $t'\ p',$ then $q\ t$ is $t',$ and $p$ is $p'$ [by If introduction, which ends the supposition 2.2].
   8. $P(q\ t)$ [by For every introduction, announced in 2.2].
   9. If $P(t),$ then $P(q\ t)$ [by If introduction, which ends the supposition 2.1].
   10. For every $q$ and $t,$ if $P(t),$ then $P(q\ t)$ [by For every introduction, announced in 2.1].
3. $P(t)$ for every $t$ [Lemma 1.8, from 1.7 and 2.10]. ∎

**Lemma 1.11 (induction from the end).**

*Letters:* $P(s),$ a property of lists.

*Instance:* let $P(s)$ be: $0 \le |s|.$ If $0 \le |\varepsilon|,$ and if $0 \le |s|$ implies
$0 \le |s\ p|$ for every $s$ and $p,$ then $0 \le |s|$ for every $s.$

*Statement:* If $P(\varepsilon),$ and if $P(s)$ implies $P(s\ p)$ for every $s$ and $p,$ then $P(s)$
for every $s.$

*Proof.* $Q(k)$ is: $P(s)$ for every $s$ such that $|s|$ is $k.$

1. Suppose that $P(\varepsilon),$ and that $P(s)$ implies $P(s\ p)$ for every $s$ and $p.$ We use Induction on $k$ for the property $Q(k).$
2. *Base.*
   1. Let $s$ be any list, and suppose that $|s|$ is 0.
   2. $s$ is $\varepsilon$ [Lemma 1.7, part 1, from the supposition 2.1].
   3. $P(s)$ [equality, from 2.2 and the supposition 1].
   4. If $|s|$ is 0, then $P(s)$ [by If introduction, which ends the supposition 2.1].
   5. $Q(0)$ [by For every introduction, announced in 2.1].
3. *Step.*
   1. Let $k$ be any number, and suppose that $Q(k)$ (the induction hypothesis).
   2. Let $s$ be any list, and suppose that $|s|$ is $k + 1.$
   3. We show that $s$ is not $\varepsilon.$
      1. Suppose that $s$ is $\varepsilon.$
      2. $|\varepsilon|$ is 0 [Definition 1.12].
      3. $k + 1$ is 0 [equality, from 3.3.2, the supposition 3.3.1 and the supposition 3.2].
      4. $k + 1$ is not 0 [Numbers (§1.1)].
      5. $0 = 1$ [by If elimination, from 3.3.4 and 3.3.3].
      6. $s$ is not $\varepsilon$ [by If introduction, which ends the supposition 3.3.1].
   4. $s$ is $t\ p$ for some $t$ and $p$ [Lemma 1.10, part 1, from 3.3.6]. Take such $t$ and $p.$
   5. $|t\ p|$ is $|t| + |p|$ [Lemma 1.9, part 3, with $t$ and $p$ for $s$ and $t$].
   6. $|p|$ is $0 + 1$ [Definition 1.12, twice, because $p$ is the list $p :: \varepsilon$].
   7. $|t| + 1$ is $k + 1$ [equality, from 3.4, 3.5, 3.6 and the supposition 3.2].
   8. $|t|$ is $k$ [Numbers (§1.1), from 3.7].
   9. $P(t)$ [the supposition 3.1, with $t$ for $s,$ from 3.8].
   10. $P(t\ p)$ [the supposition 1, with $t$ for $s,$ from 3.9].
   11. $P(s)$ [equality, from 3.4 and 3.10].
   12. $P(s)$ [by For some elimination, which ends the choice in 3.4, from 3.11. The letters $t$ and $p$ are not free in this statement].
   13. If $|s|$ is $k + 1,$ then $P(s)$ [by If introduction, which ends the supposition 3.2].
   14. $Q(k + 1)$ [by For every introduction, announced in 3.2].
   15. If $Q(k),$ then $Q(k + 1)$ [by If introduction, which ends the supposition 3.1].
   16. For every $k,$ if $Q(k),$ then $Q(k + 1)$ [by For every introduction, announced in 3.1].
4. $Q(k)$ for every $k$ [Induction (§1.1), from 2.5 and 3.16].
5. Let $s$ be any list.
6. $|s|$ is $|s|$ [equality].
7. $P(s)$ [from 4, with $|s|$ for $k,$ and from 6].
8. $P(s)$ for every $s$ [by For every introduction, announced in 5].
9. If the supposition 1 is true, then $P(s)$ for every $s$ [by If introduction, which ends the supposition 1]. ∎

### 1.4.3 Entries

**Definition 1.15 (first entry and tail).** If $s$ is $p :: t,$ then $\mathrm{first}(s, q)$ is $p,$
and $\mathrm{tail}(s)$ is $t.$ If $s$ is empty, the values are $q$ and $\varepsilon.$ The two
functions are defined by cases:

$$\mathrm{first}(\varepsilon, q) = q \qquad\qquad \mathrm{first}(p :: s, q) = p$$

$$\mathrm{tail}(\varepsilon) = \varepsilon \qquad\qquad \mathrm{tail}(p :: s) = s$$

**Example.** $\mathrm{first}(1\ 2\ 3, 0)$ is 1, and $\mathrm{tail}(1\ 2\ 3)$ is $2\ 3.$

**The functions for comparing lists.** Let $E$ be a test for $p = q,$ for objects $p$ and $q$ of the
kind $K.$ The function $\mathrm{empty}$ is defined by cases, and the function $\mathrm{same}$ by
recursion on its first argument. Their arguments are lists of $K$:

$$\mathrm{empty}(\varepsilon) = 1 \qquad\qquad \mathrm{empty}(p :: s) = 0$$

$$\mathrm{same}(\varepsilon, t) = \mathrm{empty}(t)$$

$$\mathrm{same}(p :: s, t) = \mathrm{cond}(\mathrm{empty}(t), 0, \mathrm{cond}(E(p, \mathrm{first}(t, p)), \mathrm{same}(s, \mathrm{tail}(t)), 0))$$

**Example.** $\mathrm{same}(1\ 2, 1\ 3)$ is $\mathrm{same}(2, 3),$ because the first entries are the
same. This is 0, because 2 is not 3.

**Lemma 1.12 (comparing lists).**

*Letters:* $E,$ a test for $p = q,$ for objects of the kind $K.$

*Statement:* $\mathrm{same}$ is a test for $s = t,$ for lists $s$ and $t$ of $K.$

*Proof.* $T(s, t)$ is: $\mathrm{same}(s, t) = 1$ and $s$ is $t,$ or $\mathrm{same}(s, t) = 0$ and
$s$ is not $t.$ By induction on lists, where $P(s)$ is: $T(s, t)$ for every $t.$

1. *Base.*
   1. Let $t$ be any list.
   2. $t$ is $\varepsilon,$ or $t$ is $q\ t'$ for some $q$ and $t'$ [Lists (§1.1)].
   3. Case: $t$ is $\varepsilon.$
      1. $\mathrm{same}(\varepsilon, \varepsilon)$ is $\mathrm{empty}(\varepsilon),$ and $\mathrm{empty}(\varepsilon)$ is 1 [definitions of $\mathrm{same}$ and $\mathrm{empty}$].
      2. $\mathrm{same}(\varepsilon, t)$ is 1, and $\varepsilon$ is $t$ [equality, from 1.3.1 and the case 1.3].
      3. $T(\varepsilon, t)$ [by Or introduction, from 1.3.2].
   4. Case: $t$ is $q\ t'$ for some $q$ and $t'.$ Take such $q$ and $t'.$
      1. $\mathrm{same}(\varepsilon, q\ t')$ is $\mathrm{empty}(q\ t'),$ and $\mathrm{empty}(q\ t')$ is 0 [definitions of $\mathrm{same}$ and $\mathrm{empty}$].
      2. $q\ t'$ is not $\varepsilon$ [Lists (§1.1)].
      3. $\mathrm{same}(\varepsilon, t)$ is 0, and $\varepsilon$ is not $t$ [equality, from 1.4.1, 1.4.2 and the case 1.4].
      4. $T(\varepsilon, t)$ [by Or introduction, from 1.4.3].
      5. $T(\varepsilon, t)$ [by For some elimination, which ends the choice in 1.4, from 1.4.4. The letters $q$ and $t'$ are not free in this statement].
   5. $T(\varepsilon, t)$ [by Or elimination on 1.2. Both cases end with this statement: 1.3.3 and 1.4.5].
   6. $P(\varepsilon)$ [by For every introduction, announced in 1.1].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis).
   2. Let $t$ be any list.
   3. $t$ is $\varepsilon,$ or $t$ is $q\ t'$ for some $q$ and $t'$ [Lists (§1.1)].
   4. Case: $t$ is $\varepsilon.$
      1. $\mathrm{empty}(\varepsilon)$ is 1 [definition of $\mathrm{empty}$].
      2. $\mathrm{same}(p\ s, \varepsilon)$ is 0 [definition of $\mathrm{same},$ Definition 1.10 and equality, from 2.4.1].
      3. $p\ s$ is not $\varepsilon$ [Lists (§1.1)].
      4. $T(p\ s, \varepsilon)$ [conjunctions and Or introduction, from 2.4.2 and 2.4.3].
      5. $T(p\ s, t)$ [equality, from 2.4.4 and the case 2.4].
   5. Case: $t$ is $q\ t'$ for some $q$ and $t'.$ Take such $q$ and $t'.$
      1. $\mathrm{empty}(q\ t')$ is 0, $\mathrm{first}(q\ t', p)$ is $q,$ and $\mathrm{tail}(q\ t')$ is $t'$ [definition of $\mathrm{empty},$ and Definition 1.15].
      2. $\mathrm{same}(p\ s, q\ t')$ is $\mathrm{cond}(E(p, q), \mathrm{same}(s, t'), 0)$ [definition of $\mathrm{same},$ Definition 1.10 and equality, from 2.5.1].
      3. $E(p, q) = 1$ and $p$ is $q,$ or $E(p, q) = 0$ and $p$ is not $q$ [Definition 1.9].
      4. Case: $E(p, q) = 1$ and $p$ is $q.$
         1. $\mathrm{same}(p\ s, q\ t')$ is $\mathrm{same}(s, t')$ [Definition 1.10 and equality, from 2.5.2 and the case 2.5.4].
         2. $T(s, t')$ [the supposition 2.1, with $t'$ for $t$].
         3. Case: $\mathrm{same}(s, t') = 1$ and $s$ is $t'.$
            1. $\mathrm{same}(p\ s, q\ t')$ is 1, and $p\ s$ is $q\ t'$ [equality, from 2.5.4.1, the case 2.5.4 and the case 2.5.4.3].
            2. $T(p\ s, q\ t')$ [by Or introduction, from 2.5.4.3.1].
         4. Case: $\mathrm{same}(s, t') = 0$ and $s$ is not $t'.$
            1. $\mathrm{same}(p\ s, q\ t')$ is 0 [equality, from 2.5.4.1 and the case 2.5.4.4].
            2. Suppose that $p\ s$ is $q\ t'.$
            3. $s$ is $t'$ [Splitting (§1.1), from the supposition 2.5.4.4.2].
            4. $0 = 1$ [by If elimination, from the case 2.5.4.4 and 2.5.4.4.3].
            5. $p\ s$ is not $q\ t'$ [by If introduction, which ends the supposition 2.5.4.4.2].
            6. $T(p\ s, q\ t')$ [conjunctions and Or introduction, from 2.5.4.4.1 and 2.5.4.4.5].
         5. $T(p\ s, q\ t')$ [by Or elimination on 2.5.4.2. Both cases end with this statement: 2.5.4.3.2 and 2.5.4.4.6].
      5. Case: $E(p, q) = 0$ and $p$ is not $q.$
         1. $\mathrm{same}(p\ s, q\ t')$ is 0 [Definition 1.10 and equality, from 2.5.2 and the case 2.5.5].
         2. Suppose that $p\ s$ is $q\ t'.$
         3. $p$ is $q$ [Splitting (§1.1), from the supposition 2.5.5.2].
         4. $0 = 1$ [by If elimination, from the case 2.5.5 and 2.5.5.3].
         5. $p\ s$ is not $q\ t'$ [by If introduction, which ends the supposition 2.5.5.2].
         6. $T(p\ s, q\ t')$ [conjunctions and Or introduction, from 2.5.5.1 and 2.5.5.5].
      6. $T(p\ s, q\ t')$ [by Or elimination on 2.5.3. Both cases end with this statement: 2.5.4.5 and 2.5.5.6].
      7. $T(p\ s, t)$ [equality, from 2.5.6 and the case 2.5].
      8. $T(p\ s, t)$ [by For some elimination, which ends the choice in 2.5, from 2.5.7. The letters $q$ and $t'$ are not free in this statement].
   6. $T(p\ s, t)$ [by Or elimination on 2.3. Both cases end with this statement: 2.4.5 and 2.5.8].
   7. $P(p\ s)$ [by For every introduction, announced in 2.2].
   8. If $P(s),$ then $P(p\ s)$ [by If introduction, which ends the supposition 2.1].
   9. For every $p$ and $s,$ if $P(s),$ then $P(p\ s)$ [by For every introduction, announced in 2.1].
3. $P(s)$ for every $s$ [Lemma 1.8, from 1.6 and 2.9]. ∎

So it is decidable whether two objects of the same kind are the same. For numbers and signs, this is
Lemma 1.5. From a test for a kind $K,$ Lemma 1.12 gives a test for the kind list of $K.$

**The function for finding entries.** Let $E$ be a test for $p = q,$ for objects $p$ and $q$ of the
kind $K.$ The function $\mathrm{occ}$ is defined by recursion on its second argument. Its first
argument is an object of the kind $K,$ and its second a list of $K$:

$$\mathrm{occ}(q, \varepsilon) = 0 \qquad\qquad \mathrm{occ}(q, p :: s) = \mathrm{cond}(E(p, q), 1, \mathrm{occ}(q, s))$$

**Example.** $\mathrm{occ}(2, 1\ 2)$ is $\mathrm{occ}(2, 2),$ because 1 is not 2. This is 1, because
2 is 2.

**Lemma 1.13 (entries).**

1. $q$ does not occur in $\varepsilon.$
2. $q$ occurs in $p\ s$ if and only if $p$ is $q,$ or $q$ occurs in $s.$
3. $q$ occurs in $s\ t$ if and only if $q$ occurs in $s,$ or $q$ occurs in $t.$
4. $q$ occurs in $s\ p$ if and only if $q$ occurs in $s,$ or $p$ is $q.$
5. If $E$ is a test for $p = q,$ then $\mathrm{occ}$ is a test for the property that $q$ occurs in $s.$

*Proof of part 1.*

1. Let $q$ be any object, and suppose that $q$ occurs in $\varepsilon.$
2. $\varepsilon$ is $t\ q\ u$ for some $t$ and $u$ [Definition 1.14, from the supposition 1]. Take such $t$ and $u.$
3. $q\ u$ is $\varepsilon$ [Lemma 1.9, part 4, with $t$ and $q\ u$ for $s$ and $t,$ from 2].
4. $q\ u$ is not $\varepsilon$ [Lists (§1.1)].
5. $0 = 1$ [by If elimination, from 4 and 3].
6. $0 = 1$ [by For some elimination, which ends the choice in 2, from 5. The letters $t$ and $u$ are not free in this statement].
7. $q$ does not occur in $\varepsilon$ [by If introduction, which ends the supposition 1].
8. The same for every $q$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $p$ and $q$ be any objects, and $s$ any list.
2. *From left to right.*
   1. Suppose that $q$ occurs in $p\ s.$
   2. $p\ s$ is $t\ q\ u$ for some $t$ and $u$ [Definition 1.14, from the supposition 2.1]. Take such $t$ and $u.$
   3. $t$ is $\varepsilon,$ or $t$ is $p'\ t'$ for some $p'$ and $t'$ [Lists (§1.1)].
   4. Case: $t$ is $\varepsilon.$
      1. $\varepsilon\ q\ u$ is $q\ u$ [Definition 1.13].
      2. $p\ s$ is $q\ u$ [equality, from 2.2, 2.4.1 and the case 2.4].
      3. $p$ is $q$ [Splitting (§1.1), from 2.4.2].
      4. $p$ is $q,$ or $q$ occurs in $s$ [by Or introduction, from 2.4.3].
   5. Case: $t$ is $p'\ t'$ for some $p'$ and $t'.$ Take such $p'$ and $t'.$
      1. $p\ s$ is $p'\ t'\ q\ u$ [equality and grouping, from 2.2 and the case 2.5].
      2. $s$ is $t'\ q\ u$ [Splitting (§1.1), from 2.5.1].
      3. $q$ occurs in $s$ [Definition 1.14, with $t'$ for $t,$ from 2.5.2].
      4. $p$ is $q,$ or $q$ occurs in $s$ [by Or introduction, from 2.5.3].
      5. $p$ is $q,$ or $q$ occurs in $s$ [by For some elimination, which ends the choice in 2.5, from 2.5.4. The letters $p'$ and $t'$ are not free in this statement].
   6. $p$ is $q,$ or $q$ occurs in $s$ [by Or elimination on 2.3. Both cases end with this statement: 2.4.4 and 2.5.5].
   7. $p$ is $q,$ or $q$ occurs in $s$ [by For some elimination, which ends the choice in 2.2, from 2.6. The letters $t$ and $u$ are not free in this statement].
   8. If $q$ occurs in $p\ s,$ then $p$ is $q,$ or $q$ occurs in $s$ [by If introduction, which ends the supposition 2.1].
3. *From right to left.*
   1. Suppose that $p$ is $q,$ or $q$ occurs in $s.$
   2. Case: $p$ is $q.$
      1. $\varepsilon\ q\ s$ is $q\ s$ [Definition 1.13].
      2. $p\ s$ is $\varepsilon\ q\ s$ [equality, from 3.2.1 and the case 3.2].
      3. $q$ occurs in $p\ s$ [Definition 1.14, with $\varepsilon$ for $t$ and $s$ for $u,$ from 3.2.2].
   3. Case: $q$ occurs in $s.$
      1. $s$ is $t\ q\ u$ for some $t$ and $u$ [Definition 1.14, from the case 3.3]. Take such $t$ and $u.$
      2. $p\ s$ is $(p\ t)\ q\ u$ [equality and grouping, from 3.3.1].
      3. $q$ occurs in $p\ s$ [Definition 1.14, with $p\ t$ for $t,$ from 3.3.2].
      4. $q$ occurs in $p\ s$ [by For some elimination, which ends the choice in 3.3.1, from 3.3.3. The letters $t$ and $u$ are not free in this statement].
   4. $q$ occurs in $p\ s$ [by Or elimination on the supposition 3.1. Both cases end with this statement: 3.2.3 and 3.3.4].
   5. If $p$ is $q,$ or $q$ occurs in $s,$ then $q$ occurs in $p\ s$ [by If introduction, which ends the supposition 3.1].
4. $q$ occurs in $p\ s$ if and only if $p$ is $q,$ or $q$ occurs in $s$ [conjunctions, from 2.8 and 3.5].
5. The same for every $p,$ $q$ and $s$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $q$ be any object and $t$ any list. We use induction on lists, where $P(s)$ is: $q$ occurs in $s\ t$ if and only if $q$ occurs in $s,$ or $q$ occurs in $t.$
2. *Base.*
   1. $\varepsilon\ t$ is $t$ [Definition 1.13].
   2. $q$ occurs in $\varepsilon\ t$ if and only if $q$ occurs in $t$ [equality, from 2.1].
   3. $q$ does not occur in $\varepsilon$ [part 1].
   4. $P(\varepsilon)$ [equivalence, from 2.2 and 2.3].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $P(s)$ (the induction hypothesis).
   2. $(p\ s)\ t$ is $p\ s\ t$ [grouping].
   3. $q$ occurs in $p\ s\ t$ if and only if $p$ is $q,$ or $q$ occurs in $s\ t$ [part 2, with $s\ t$ for $s$].
   4. $q$ occurs in $(p\ s)\ t$ if and only if $p$ is $q,$ or $q$ occurs in $s,$ or $q$ occurs in $t$ [equality and equivalence, from 3.2, 3.3 and the supposition 3.1].
   5. $q$ occurs in $p\ s$ if and only if $p$ is $q,$ or $q$ occurs in $s$ [part 2].
   6. $P(p\ s)$ [equivalence, from 3.4 and 3.5].
   7. If $P(s),$ then $P(p\ s)$ [by If introduction, which ends the supposition 3.1].
   8. For every $p$ and $s,$ if $P(s),$ then $P(p\ s)$ [by For every introduction, announced in 3.1].
4. $P(s)$ for every $s$ [Lemma 1.8, from 2.4 and 3.8].
5. The same for every $q$ and $t$ [by For every introduction, announced in 1, from 4]. ∎

*Proof of part 4.*

1. Let $p$ and $q$ be any objects, and $s$ any list.
2. $q$ occurs in $s\ p$ if and only if $q$ occurs in $s,$ or $q$ occurs in $p$ [part 3, with $p$ for $t$].
3. $q$ occurs in $p\ \varepsilon$ if and only if $p$ is $q,$ or $q$ occurs in $\varepsilon$ [part 2, with $\varepsilon$ for $s$].
4. $p\ \varepsilon$ is $p$ [Lemma 1.9, part 1, with $p$ for $s$].
5. $q$ does not occur in $\varepsilon$ [part 1].
6. $q$ occurs in $p$ if and only if $p$ is $q$ [equality and equivalence, from 3, 4 and 5].
7. $q$ occurs in $s\ p$ if and only if $q$ occurs in $s,$ or $p$ is $q$ [equivalence, from 2 and 6].
8. The same for every $p,$ $q$ and $s$ [by For every introduction, announced in 1]. ∎

*Proof of part 5.* $T(s)$ is: $\mathrm{occ}(q, s) = 1$ and $q$ occurs in $s,$ or
$\mathrm{occ}(q, s) = 0$ and $q$ does not occur in $s.$

1. Let $q$ be any object. We use induction on lists, for the property $T(s).$
2. *Base.*
   1. $\mathrm{occ}(q, \varepsilon)$ is 0 [definition of $\mathrm{occ}$].
   2. $q$ does not occur in $\varepsilon$ [part 1].
   3. $T(\varepsilon)$ [conjunctions and Or introduction, from 2.1 and 2.2].
3. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $T(s)$ (the induction hypothesis).
   2. $\mathrm{occ}(q, p\ s)$ is $\mathrm{cond}(E(p, q), 1, \mathrm{occ}(q, s))$ [definition of $\mathrm{occ}$].
   3. $E(p, q) = 1$ and $p$ is $q,$ or $E(p, q) = 0$ and $p$ is not $q$ [Definition 1.9].
   4. Case: $E(p, q) = 1$ and $p$ is $q.$
      1. $\mathrm{occ}(q, p\ s)$ is 1 [Definition 1.10 and equality, from 3.2 and the case 3.4].
      2. $p$ is $q,$ or $q$ occurs in $s$ [by Or introduction, from the case 3.4].
      3. $q$ occurs in $p\ s$ [part 2, from 3.4.2].
      4. $T(p\ s)$ [conjunctions and Or introduction, from 3.4.1 and 3.4.3].
   5. Case: $E(p, q) = 0$ and $p$ is not $q.$
      1. $\mathrm{occ}(q, p\ s)$ is $\mathrm{occ}(q, s)$ [Definition 1.10 and equality, from 3.2 and the case 3.5].
      2. $q$ occurs in $p\ s$ if and only if $p$ is $q,$ or $q$ occurs in $s$ [part 2].
      3. $q$ occurs in $p\ s$ if and only if $q$ occurs in $s$ [equivalence, from 3.5.2 and the case 3.5].
      4. $T(p\ s)$ [equality and equivalence, from 3.5.1, 3.5.3 and the supposition 3.1].
   6. $T(p\ s)$ [by Or elimination on 3.3. Both cases end with this statement: 3.4.4 and 3.5.4].
   7. If $T(s),$ then $T(p\ s)$ [by If introduction, which ends the supposition 3.1].
   8. For every $p$ and $s,$ if $T(s),$ then $T(p\ s)$ [by For every introduction, announced in 3.1].
4. $T(s)$ for every $s$ [Lemma 1.8, from 2.3 and 3.8].
5. $T(s)$ for every $q$ and $s$ [by For every introduction, announced in 1, from 4]. ∎

## 1.5 Inductive definitions

Later chapters contain definitions such as this one:

1. 0 is even.
2. If $k$ is even, then $k + 2$ is even.

The two conditions are called the ***clauses*** of the definition. This section says exactly what
such a definition means, and proves what may be concluded from it.

**The idea.** 4 is even, because there is the list $0, 2, 4.$ Clause 1 allows its entry 0. Clause 2
allows 2, because 0 stands before it, and 4, because 2 stands before it. We take this as the meaning
of the definition: a number is even if it is an entry of such a list.

**Definition 1.16 (inductive definition).** An ***inductive definition*** is a property $P(p, s)$ of
objects $p$ and lists $s$ of such objects. For $P(p, s),$ we say that $p$ ***follows from*** $s.$
The property has to fulfill this condition: if $p$ follows from $s,$ and every entry of $s$ is an
entry of $t,$ then $p$ follows from $t.$

**Example.** The clauses for the even numbers give this inductive definition. $p$ follows from $s$
if one of the two cases in the table holds:

| Clause | Case |
|---|---|
| 0 is even | $p$ is 0 |
| if $k$ is even, then $k + 2$ is even | $p$ is $k + 2$ for some entry $k$ of $s$ |

The condition is fulfilled. In the first case, $s$ does not matter. In the second case, $k$ is also
an entry of $t.$

All later definitions by clauses are read in this way: $p$ follows from $s$ if one of the clauses
allows $p,$ and the objects that this clause requires are entries of $s.$ The condition is fulfilled
for the same reason as in the example.

**Definition 1.17 (construction).** Let an inductive definition be given.

1. A ***construction*** is a list $w$ in which each entry follows from the entries before it. That is, if $w$ is $s, p, t$ for some $s,$ $p$ and $t,$ then $p$ follows from $s.$
2. An object is ***defined inductively*** if it is an entry of a construction.

**Example.** For the even numbers, $0, 2, 4$ is a construction. The table shows all ways to write it
as $s, p, t$:

| $s$ | $p$ | $t$ | $p$ follows from $s,$ because |
|---|---|---|---|
| $\varepsilon$ | 0 | $2, 4$ | it is 0 |
| $0$ | 2 | $4$ | it is $0 + 2$ |
| $0, 2$ | 4 | $\varepsilon$ | it is $2 + 2$ |

The list $4, 2, 0$ is not a construction, because 4 does not follow from $\varepsilon.$

**Lemma 1.14 (constructions).** Let an inductive definition be given.

1. If $w, p$ is a construction, then $w$ is a construction, and $p$ follows from $w.$
2. If $w$ is a construction, and $p$ follows from $w,$ then $w, p$ is a construction.
3. If $w$ and $w'$ are constructions, then $w, w'$ is a construction.
4. If every entry of $s$ is defined inductively, then there is a construction $w$ such that every entry of $s$ is an entry of $w.$
5. If $w$ is a construction, and $w$ is $s, p, t,$ then $s$ is a construction.

*Proof of part 1.*

1. Let $w$ be any list and $p$ any object, and suppose that $w, p$ is a construction.
2. $w, p$ is $w, p, \varepsilon$ [Lemma 1.9, part 1, and equality].
3. $p$ follows from $w$ [Definition 1.17, with $w$ for $s$ and $\varepsilon$ for $t,$ from the supposition 1 and 2].
4. We show that $w$ is a construction.
   1. Let $s$ and $t$ be any lists and $q$ any object, and suppose that $w$ is $s, q, t.$
   2. $w, p$ is $s, q, (t, p)$ [equality and grouping, from the supposition 4.1].
   3. $q$ follows from $s$ [Definition 1.17, with $q$ for $p$ and $t, p$ for $t,$ from the supposition 1 and 4.2].
   4. If $w$ is $s, q, t,$ then $q$ follows from $s$ [by If introduction, which ends the supposition 4.1].
   5. The same for every $s,$ $q$ and $t$ [by For every introduction, announced in 4.1].
   6. $w$ is a construction [Definition 1.17, from 4.5].
5. $w$ is a construction, and $p$ follows from $w$ [conjunctions, from 3 and 4.6].
6. If $w, p$ is a construction, then $w$ is a construction, and $p$ follows from $w$ [by If introduction, which ends the supposition 1].
7. The same for every $w$ and $p$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.*

1. Let $w$ be any list and $p$ any object, and suppose that $w$ is a construction, and that $p$ follows from $w.$
2. Let $s$ and $t$ be any lists and $q$ any object, and suppose that $w, p$ is $s, q, t.$
3. $t$ is $\varepsilon,$ or $t$ is $p', u$ for some $p'$ and $u$ [Lists (§1.1)].
4. Case: $t$ is $\varepsilon.$
   1. $w, p$ is $s, q$ [Lemma 1.9, part 1, and equality, from the supposition 2 and the case 4].
   2. $w$ is $s,$ and $p$ is $q$ [Lemma 1.10, part 2, with $w,$ $s$ and $q$ for $t,$ $t'$ and $p',$ from 4.1].
   3. $q$ follows from $s$ [equality, from 4.2 and the supposition 1].
5. Case: $t$ is $p', u$ for some $p'$ and $u.$ Take such $p'$ and $u.$
   1. $p', u$ is not $\varepsilon$ [Lists (§1.1)].
   2. $t$ is not $\varepsilon$ [equality, from 5.1 and the case 5].
   3. $t$ is $t', q'$ for some $t'$ and $q'$ [Lemma 1.10, part 1, with $t$ for $s,$ from 5.2]. Take such $t'$ and $q'.$
   4. $w, p$ is $(s, q, t'), q'$ [equality and grouping, from 5.3 and the supposition 2].
   5. $w$ is $s, q, t'$ [Lemma 1.10, part 2, with $w$ and $s, q, t'$ for $t$ and $t',$ and $q'$ for $p',$ from 5.4].
   6. $q$ follows from $s$ [Definition 1.17, with $q$ for $p$ and $t'$ for $t,$ from 5.5 and the supposition 1].
   7. $q$ follows from $s$ [by For some elimination, which ends the choices in 5 and 5.3, from 5.6. The letters $p',$ $u,$ $t'$ and $q'$ are not free in this statement].
6. $q$ follows from $s$ [by Or elimination on 3. Both cases end with this statement: 4.3 and 5.7].
7. If $w, p$ is $s, q, t,$ then $q$ follows from $s$ [by If introduction, which ends the supposition 2].
8. The same for every $s,$ $q$ and $t$ [by For every introduction, announced in 2].
9. $w, p$ is a construction [Definition 1.17, from 8].
10. If $w$ is a construction, and $p$ follows from $w,$ then $w, p$ is a construction [by If introduction, which ends the supposition 1].
11. The same for every $w$ and $p$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.*

1. Let $w$ be any list, and suppose that $w$ is a construction. We use induction from the end (Lemma 1.11), where $Q(w')$ is: if $w'$ is a construction, then $w, w'$ is a construction.
2. *Base.*
   1. $w, \varepsilon$ is $w$ [Lemma 1.9, part 1].
   2. $w, \varepsilon$ is a construction [equality, from 2.1 and the supposition 1].
   3. $Q(\varepsilon)$ [by If introduction, from 2.2].
3. *Step.*
   1. Let $w'$ be any list and $p$ any object, and suppose that $Q(w')$ (the induction hypothesis).
   2. Suppose that $w', p$ is a construction.
   3. $w'$ is a construction, and $p$ follows from $w'$ [part 1, with $w'$ for $w,$ from the supposition 3.2].
   4. $w, w'$ is a construction [by If elimination, from the supposition 3.1 and 3.3].
   5. We show that every entry of $w'$ is an entry of $w, w'.$
      1. Let $q$ be any object, and suppose that $q$ occurs in $w'.$
      2. $q$ occurs in $w,$ or $q$ occurs in $w'$ [by Or introduction, from the supposition 3.5.1].
      3. $q$ occurs in $w, w'$ [Lemma 1.13, part 3, with $w$ and $w'$ for $s$ and $t,$ from 3.5.2].
      4. If $q$ occurs in $w',$ then $q$ occurs in $w, w'$ [by If introduction, which ends the supposition 3.5.1].
      5. The same for every $q$ [by For every introduction, announced in 3.5.1].
   6. $p$ follows from $w, w'$ [condition in Definition 1.16, with $w'$ for $s$ and $w, w'$ for $t,$ from 3.3 and 3.5.5].
   7. $(w, w'), p$ is a construction [part 2, with $w, w'$ for $w,$ from 3.4 and 3.6].
   8. $w, (w', p)$ is a construction [grouping, from 3.7].
   9. $Q(w', p)$ [by If introduction, which ends the supposition 3.2].
   10. If $Q(w'),$ then $Q(w', p)$ [by If introduction, which ends the supposition 3.1].
   11. For every $w'$ and $p,$ if $Q(w'),$ then $Q(w', p)$ [by For every introduction, announced in 3.1].
4. $Q(w')$ for every $w'$ [Lemma 1.11, from 2.3 and 3.11].
5. If $w$ is a construction, then $Q(w')$ for every $w'$ [by If introduction, which ends the supposition 1].
6. The same for every $w$ [by For every introduction, announced in 1]. ∎

*Proof of part 4.* By induction on lists, where $R(s)$ is: if every entry of $s$ is defined
inductively, then there is a construction $w$ such that every entry of $s$ is an entry of $w.$

1. *Base.*
   1. We show that $\varepsilon$ is a construction.
      1. Let $s$ and $t$ be any lists and $p$ any object, and suppose that $\varepsilon$ is $s, p, t.$
      2. $p$ occurs in $\varepsilon$ [Definition 1.14, with $p$ for $q,$ from the supposition 1.1.1].
      3. $p$ does not occur in $\varepsilon$ [Lemma 1.13, part 1, with $p$ for $q$].
      4. $0 = 1$ [by If elimination, from 1.1.3 and 1.1.2].
      5. $p$ follows from $s$ [by Contradiction, from 1.1.4].
      6. If $\varepsilon$ is $s, p, t,$ then $p$ follows from $s$ [by If introduction, which ends the supposition 1.1.1].
      7. The same for every $s,$ $p$ and $t$ [by For every introduction, announced in 1.1.1].
      8. $\varepsilon$ is a construction [Definition 1.17, from 1.1.7].
   2. We show that every entry of $\varepsilon$ is an entry of $\varepsilon.$
      1. Let $q$ be any object, and suppose that $q$ occurs in $\varepsilon.$
      2. If $q$ occurs in $\varepsilon,$ then $q$ occurs in $\varepsilon$ [by If introduction, which ends the supposition 1.2.1].
      3. The same for every $q$ [by For every introduction, announced in 1.2.1].
   3. There is a construction $w$ such that every entry of $\varepsilon$ is an entry of $w$ [conjunctions and For some introduction, with $\varepsilon$ for $w,$ from 1.1.8 and 1.2.3].
   4. $R(\varepsilon)$ [by If introduction, from 1.3].
2. *Step.*
   1. Let $p$ be any object and $s$ any list, and suppose that $R(s)$ (the induction hypothesis).
   2. Suppose that every entry of $p, s$ is defined inductively.
   3. We show that every entry of $s$ is defined inductively.
      1. Let $q$ be any object, and suppose that $q$ occurs in $s.$
      2. $p$ is $q,$ or $q$ occurs in $s$ [by Or introduction, from the supposition 2.3.1].
      3. $q$ occurs in $p, s$ [Lemma 1.13, part 2, from 2.3.2].
      4. $q$ is defined inductively [the supposition 2.2, from 2.3.3].
      5. If $q$ occurs in $s,$ then $q$ is defined inductively [by If introduction, which ends the supposition 2.3.1].
      6. The same for every $q$ [by For every introduction, announced in 2.3.1].
   4. There is a construction $w$ such that every entry of $s$ is an entry of $w$ [by If elimination, from the supposition 2.1 and 2.3.6]. Take such a $w.$
   5. $p$ is $p$ [equality], so $p$ is $p,$ or $p$ occurs in $s$ [by Or introduction], so $p$ occurs in $p, s$ [Lemma 1.13, part 2, with $p$ for $q$].
   6. $p$ is defined inductively [the supposition 2.2, from 2.5].
   7. There is a construction $w'$ of which $p$ is an entry [Definition 1.17, from 2.6]. Take such a $w'.$
   8. $w, w'$ is a construction [part 3, from 2.4 and 2.7].
   9. We show that every entry of $p, s$ is an entry of $w, w'.$
      1. Let $q$ be any object, and suppose that $q$ occurs in $p, s.$
      2. $p$ is $q,$ or $q$ occurs in $s$ [Lemma 1.13, part 2, from the supposition 2.9.1].
      3. Case: $p$ is $q.$
         1. $q$ occurs in $w'$ [equality, from 2.7 and the case 2.9.3].
         2. $q$ occurs in $w,$ or $q$ occurs in $w'$ [by Or introduction, from 2.9.3.1].
      4. Case: $q$ occurs in $s.$
         1. $q$ occurs in $w$ [from 2.4 and the case 2.9.4].
         2. $q$ occurs in $w,$ or $q$ occurs in $w'$ [by Or introduction, from 2.9.4.1].
      5. $q$ occurs in $w,$ or $q$ occurs in $w'$ [by Or elimination on 2.9.2. Both cases end with this statement: 2.9.3.2 and 2.9.4.2].
      6. $q$ occurs in $w, w'$ [Lemma 1.13, part 3, with $w$ and $w'$ for $s$ and $t,$ from 2.9.5].
      7. If $q$ occurs in $p, s,$ then $q$ occurs in $w, w'$ [by If introduction, which ends the supposition 2.9.1].
      8. The same for every $q$ [by For every introduction, announced in 2.9.1].
   10. There is a construction $w$ such that every entry of $p, s$ is an entry of $w$ [conjunctions and For some introduction, with $w, w'$ for $w,$ from 2.8 and 2.9.8].
   11. There is a construction $w$ such that every entry of $p, s$ is an entry of $w$ [by For some elimination, which ends the choices in 2.4 and 2.7, from 2.10. The letters $w$ and $w'$ are not free in this statement].
   12. $R(p, s)$ [by If introduction, which ends the supposition 2.2].
   13. If $R(s),$ then $R(p, s)$ [by If introduction, which ends the supposition 2.1].
   14. For every $p$ and $s,$ if $R(s),$ then $R(p, s)$ [by For every introduction, announced in 2.1].
3. $R(s)$ for every $s$ [Lemma 1.8, from 1.4 and 2.14]. ∎

*Proof of part 5.*

1. Let $w,$ $s$ and $t$ be any lists and $p$ any object, and suppose that $w$ is a construction, and that $w$ is $s, p, t.$
2. Let $s'$ and $t'$ be any lists and $q$ any object, and suppose that $s$ is $s', q, t'.$
3. $w$ is $s', q, (t', p, t)$ [equality and grouping, from the suppositions 1 and 2].
4. $q$ follows from $s'$ [Definition 1.17, with $s',$ $q$ and $t', p, t$ for $s,$ $p$ and $t,$ from 3 and the supposition 1].
5. If $s$ is $s', q, t',$ then $q$ follows from $s'$ [by If introduction, which ends the supposition 2].
6. The same for every $s',$ $q$ and $t'$ [by For every introduction, announced in 2].
7. $s$ is a construction [Definition 1.17, from 6].
8. If $w$ is a construction, and $w$ is $s, p, t,$ then $s$ is a construction [by If introduction, which ends the supposition 1].
9. The same for every $w,$ $s,$ $p$ and $t$ [by For every introduction, announced in 1]. ∎

**Lemma 1.15 (inductive definitions).** Let an inductive definition be given.

1. *Closure.* If $p$ follows from $s,$ and every entry of $s$ is defined inductively, then $p$ is defined inductively.
2. *Inversion.* If $p$ is defined inductively, then $p$ follows from some list $s$ whose entries are all defined inductively.
3. *Induction.* Let $Q(p)$ be a property. Suppose for every $p$ and every $s$: if $p$ follows from $s,$ and every entry of $s$ is defined inductively and has the property $Q,$ then $Q(p).$ Then every object that is defined inductively has the property $Q.$

**Example.** For the even numbers, the three parts say:

1. 0 is even, and if $k$ is even, then $k + 2$ is even.
2. Every even number is 0, or $k + 2$ for some even number $k.$
3. If $Q(0),$ and if $Q(k)$ implies $Q(k + 2)$ for every even number $k,$ then $Q(k)$ for every even number $k.$

*Proof of part 1.*

1. Let $p$ be any object and $s$ any list, and suppose that $p$ follows from $s,$ and that every entry of $s$ is defined inductively.
2. There is a construction $w$ such that every entry of $s$ is an entry of $w$ [Lemma 1.14, part 4, from the supposition 1]. Take such a $w.$
3. $p$ follows from $w$ [condition in Definition 1.16, with $w$ for $t,$ from 2 and the supposition 1].
4. $w, p$ is a construction [Lemma 1.14, part 2, from 2 and 3].
5. $p$ is $p$ [equality], so $p$ occurs in $w,$ or $p$ is $p$ [by Or introduction], so $p$ occurs in $w, p$ [Lemma 1.13, part 4, with $w$ for $s$ and $p$ for $q$].
6. $p$ is defined inductively [Definition 1.17, with the construction $w, p,$ from 4 and 5].
7. $p$ is defined inductively [by For some elimination, which ends the choice in 2, from 6. The letter $w$ is not free in this statement].
8. If $p$ follows from $s,$ and every entry of $s$ is defined inductively, then $p$ is defined inductively [by If introduction, which ends the supposition 1].
9. The same for every $p$ and $s$ [by For every introduction, announced in 1]. ∎

*Proof of part 2.* $R$ is: there is a list $s$ such that $p$ follows from $s,$ and every entry of
$s$ is defined inductively.

1. Let $p$ be any object, and suppose that $p$ is defined inductively.
2. There is a construction $w$ of which $p$ is an entry [Definition 1.17, from the supposition 1]. Take such a $w.$
3. $w$ is $s, p, t$ for some $s$ and $t$ [Definition 1.14, from 2]. Take such $s$ and $t.$
4. $p$ follows from $s$ [Definition 1.17, from 2 and 3].
5. $s$ is a construction [Lemma 1.14, part 5, from 2 and 3].
6. We show that every entry of $s$ is defined inductively.
   1. Let $q$ be any object, and suppose that $q$ occurs in $s.$
   2. $q$ is defined inductively [Definition 1.17, with the construction $s,$ from 5 and the supposition 6.1].
   3. If $q$ occurs in $s,$ then $q$ is defined inductively [by If introduction, which ends the supposition 6.1].
   4. The same for every $q$ [by For every introduction, announced in 6.1].
7. $R$ [conjunctions and For some introduction, from 4 and 6.4].
8. $R$ [by For some elimination, which ends the choices in 2 and 3, from 7. The letters $w,$ $s$ and $t$ are not free in this statement].
9. If $p$ is defined inductively, then $R$ [by If introduction, which ends the supposition 1].
10. The same for every $p$ [by For every introduction, announced in 1]. ∎

*Proof of part 3.* $R(w)$ is: if $w$ is a construction, then every entry of $w$ has the property
$Q.$

1. Suppose that $Q$ fulfills the condition of part 3. We use induction from the end (Lemma 1.11) for the property $R(w).$
2. *Base.*
   1. Let $q$ be any object, and suppose that $q$ occurs in $\varepsilon.$
   2. $q$ does not occur in $\varepsilon$ [Lemma 1.13, part 1].
   3. $0 = 1$ [by If elimination, from 2.2 and the supposition 2.1].
   4. $Q(q)$ [by Contradiction, from 2.3].
   5. If $q$ occurs in $\varepsilon,$ then $Q(q)$ [by If introduction, which ends the supposition 2.1].
   6. Every entry of $\varepsilon$ has the property $Q$ [by For every introduction, announced in 2.1].
   7. $R(\varepsilon)$ [by If introduction, from 2.6].
3. *Step.*
   1. Let $w$ be any list and $p$ any object, and suppose that $R(w)$ (the induction hypothesis).
   2. Suppose that $w, p$ is a construction.
   3. $w$ is a construction, and $p$ follows from $w$ [Lemma 1.14, part 1, from the supposition 3.2].
   4. Every entry of $w$ has the property $Q$ [by If elimination, from the supposition 3.1 and 3.3].
   5. We show that every entry of $w$ is defined inductively.
      1. Let $q$ be any object, and suppose that $q$ occurs in $w.$
      2. $q$ is defined inductively [Definition 1.17, with the construction $w,$ from 3.3 and the supposition 3.5.1].
      3. If $q$ occurs in $w,$ then $q$ is defined inductively [by If introduction, which ends the supposition 3.5.1].
      4. The same for every $q$ [by For every introduction, announced in 3.5.1].
   6. $Q(p)$ [the supposition 1, with $w$ for $s,$ from 3.3, 3.4 and 3.5.4].
   7. We show that every entry of $w, p$ has the property $Q.$
      1. Let $q$ be any object, and suppose that $q$ occurs in $w, p.$
      2. $q$ occurs in $w,$ or $p$ is $q$ [Lemma 1.13, part 4, with $w$ for $s,$ from the supposition 3.7.1].
      3. Case: $q$ occurs in $w.$
         1. $Q(q)$ [from 3.4 and the case 3.7.3].
      4. Case: $p$ is $q.$
         1. $Q(q)$ [equality, from 3.6 and the case 3.7.4].
      5. $Q(q)$ [by Or elimination on 3.7.2. Both cases end with this statement: 3.7.3.1 and 3.7.4.1].
      6. If $q$ occurs in $w, p,$ then $Q(q)$ [by If introduction, which ends the supposition 3.7.1].
      7. The same for every $q$ [by For every introduction, announced in 3.7.1].
   8. $R(w, p)$ [by If introduction, which ends the supposition 3.2].
   9. If $R(w),$ then $R(w, p)$ [by If introduction, which ends the supposition 3.1].
   10. For every $w$ and $p,$ if $R(w),$ then $R(w, p)$ [by For every introduction, announced in 3.1].
4. $R(w)$ for every $w$ [Lemma 1.11, from 2.7 and 3.10].
5. Let $p$ be any object, and suppose that $p$ is defined inductively.
6. There is a construction $w$ of which $p$ is an entry [Definition 1.17, from the supposition 5]. Take such a $w.$
7. Every entry of $w$ has the property $Q$ [from 4 and 6].
8. $Q(p)$ [from 7 and 6].
9. $Q(p)$ [by For some elimination, which ends the choice in 6, from 8. The letter $w$ is not free in this statement].
10. If $p$ is defined inductively, then $Q(p)$ [by If introduction, which ends the supposition 5].
11. The same for every $p$ [by For every introduction, announced in 5].
12. If $Q$ fulfills the condition of part 3, then every object that is defined inductively has the property $Q$ [by If introduction, which ends the supposition 1]. ∎

