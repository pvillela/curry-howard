# Chapter 1. Numbers, signs and lists

This chapter says exactly what is taken as given, and proves from it what the later chapters need.
It has six sections:

- *What is taken as given* (§1.1);
- *Letters and proofs* (§1.2);
- *Numbers* (§1.3);
- *Lists* (§1.4);
- *Strings of signs* (§1.5);
- *Inductive definitions* (§1.6).

## 1.1 What is taken as given

This section has three parts: *Objects* (§1.1.1), *Operations* (§1.1.2), and *Statements and logic*
(§1.1.3). Together, they contain six numbered items. The proofs in chapters 1 to 3 use nothing else,
and cite these items by their names.

### 1.1.1 Objects

There are the following kinds of objects:

1. *Numbers.* 0 is a number, and for every number $k,$ $k + 1$ is a number. $k + 1$ is never 0. If $k + 1$ is $l + 1,$ then $k$ is $l.$
2. *Signs.* There are finitely many ***plain signs***, such as $\lambda.$ There are also finitely many families of ***numbered signs***, such as $\mathsf v$: for every number $k,$ $\mathsf v_k$ is a sign. Every sign is a plain sign, or belongs to one of these families. Different plain signs are different, a plain sign is not a numbered sign, and signs of different families are different. If $\mathsf v_k$ is $\mathsf v_l,$ then $k$ is $l.$ The signs are listed in §2.2 and §3.1.
3. *Lists.* For every kind of objects, there are lists of objects of this kind. The ***empty list*** $\varepsilon$ is such a list. If $p$ is an object of this kind and $s$ is such a list, then $p :: s$ is such a list. Every list is $\varepsilon,$ or $p :: s$ for some $p$ and $s,$ and never both. *Splitting:* if $p :: s$ is $q :: t,$ then $p$ is $q,$ and $s$ is $t.$

The lists of a certain kind of objects are again a kind of objects. So there are lists of lists.

### 1.1.2 Operations

An ***operation*** $f$ takes finitely many objects $a_1, \dots, a_n$ of given kinds to one object
$f(a_1, \dots, a_n)$ of a given kind. We write $a$ for $a_1, \dots, a_n,$ where $n$ can also be 0.

4. *Operations.* The operations are those that are obtained by finitely many of these steps:
   - *Basic operations.* 0, $k + 1,$ every plain sign, every numbered sign $\mathsf v_k,$ $\varepsilon$ and $p :: s$ are operations. They depend on the letters that occur in them.
   - *Explicit definition.* If $t$ is written with the letters $a$ and with operations that we already have, there is an operation $f$ such that $f(a)$ is $t.$
   - *Cases on signs.* A value $f(p, a)$ can be given separately for each plain sign $p,$ and for each family $\mathsf v$ as $g(k, a)$ if $p$ is $\mathsf v_k.$ The values are given by operations that we already have.
   - *Recursion on numbers.* If $g,$ $h$ and $e_1, \dots, e_m$ are operations that we already have, there is an operation $f$ such that
     - $f(0, a)$ is $g(a);$
     - $f(k + 1, a)$ is $h(k, a, f(k, e_1(k, a)), \dots, f(k, e_m(k, a))).$
   - *Recursion on lists.* If $g,$ $h$ and $e_1, \dots, e_m$ are operations that we already have, there is an operation $f$ such that
     - $f(\varepsilon, a)$ is $g(a);$
     - $f(p :: s, a)$ is $h(p, s, a, f(s, e_1(p, s, a)), \dots, f(s, e_m(p, s, a))).$

In a recursion, each $e_i$ stands for as many operations as there are objects in $a.$ Often, each
$e_i$ just gives $a$ again. If $h$ does not depend on the values of $f,$ then the recursion is only
a definition by cases: 0 or $k + 1,$ and $\varepsilon$ or $p :: s.$

### 1.1.3 Statements and logic

The ***statements*** are built as follows:

- *Equations.* If $t$ and $u$ are written with letters and operations, and stand for objects of the
  same kind, then $t = u$ is a statement. We also say that $t$ is $u.$
- *Connectives.* If $P$ and $Q$ are statements, then so are the conjunction ($P$ and $Q$), the
  disjunction ($P$ or $Q$) and the implication (if $P,$ then $Q$). The negation (not $P$) means: if
  $P,$ then $0 = 1.$ The equivalence ($P$ if and only if $Q$) means that each implies the other.
- *Quantifiers.* If $P$ is a statement, then so are the universal statement (for every $a,$ $P$) and
  the existential statement (for some $a,$ $P$), where $a$ ranges over the objects of one kind.

A ***property*** of objects $a$ is a statement $P(a)$ in which the letters $a$ occur.

5. *Logic.* Statements are proved with ***intuitionistic logic*** with equality. If two objects are the same, one can take the place of the other in every statement.
6. *Induction.* Let $P(k)$ be a property of numbers. If $P(0),$ and if $P(k)$ implies $P(k + 1)$ for every $k,$ then $P(k)$ for every $k.$

**Intuitionistic logic** does not contain the ***law of excluded middle***, which says that $P$ or
not $P$ for every statement $P.$ With this law, we would have ***classical logic***. For example, we
may not use without a proof that Goldbach's conjecture is true or not true. Where a proof is based
on the alternatives $P$ and not $P,$ it must have been proved that $P$ or not $P.$ This is often the
case (§1.3.3).

**Remark.** The theory that is described here is Heyting arithmetic in another form. Signs and lists
can be coded by numbers, and the operations are then the primitive recursive functions. Nothing in
this book depends on this remark, so we do not prove it.

## 1.2 Letters and proofs

**Letters.** In this chapter, $i,$ $j,$ $k,$ $l,$ $m$ and $n$ range over numbers, $p$ and $q$ over
the objects that are the entries of lists, $r,$ $s,$ $t,$ $u$ and $w$ over lists, $a$ and $b$ over
finitely many objects of any kinds, $f,$ $g,$ $h$ and $e$ over operations, and $P$ and $Q$ over
statements and properties. A letter with a prime or an index ranges over the same things as the
letter itself. These letters belong to the description, and not to what it describes.

Lemmas about any property or any operation are ***schemas***: there is one lemma for each property
or operation, and each is proved as shown.

**Proofs.** A proof begins with *Proof.* and ends with ∎. It is a list of numbered steps. Each step
makes a claim, and gives the reason in brackets: a definition, a lemma, the induction hypothesis, an
earlier step, or an item of §1.1, such as [Splitting (§1.1)]. "Suppose" and "Case" say what may be
used in the steps that are indented below them.

## 1.3 Numbers

This section has three parts: *Sums and order* (§1.3.1), *Using all smaller numbers* (§1.3.2), and
*Decidable properties* (§1.3.3).

We write 1 for $0 + 1,$ 2 for $1 + 1,$ and so on.

**Lemma 1.1 (uniqueness of recursion).** Let $f$ and $f'$ be operations that fulfill the same two
equations of a recursion on numbers. Then $f(k, a)$ is $f'(k, a)$ for all $k$ and $a.$

*Proof.* We use Induction (§1.1) on $k,$ for the property that $f(k, a) = f'(k, a)$ for every $a.$

1. $f(0, a)$ and $f'(0, a)$ are both $g(a).$
2. Suppose that the property holds for $k.$ Then $f(k, e_i(k, a))$ is $f'(k, e_i(k, a))$ for each $i$ [induction hypothesis, with $e_i(k, a)$ for $a$]. So $f(k + 1, a)$ is $f'(k + 1, a)$ [both are given by the second equation]. ∎

### 1.3.1 Sums and order

**Definition 1.1 (sum).** The ***sum*** $j + k$ is defined by recursion on $k$:

- $j + 0$ is $j;$
- $j + (k + 1)$ is $(j + k) + 1.$

**Example.** $2 + 2$ is $2 + (1 + 1),$ which is $(2 + 1) + 1.$ This is $3 + 1,$ which is 4.

If $k$ is 1, that is, $0 + 1,$ then $j + k$ is $(j + 0) + 1,$ which is the number after $j.$ So
$j + 1$ means the same with this definition as in §1.1.

**Lemma 1.2 (sums).**

1. Every number is 0, or $k + 1$ for some $k.$
2. $0 + k$ is $k.$
3. $(j + 1) + k$ is $(j + k) + 1.$
4. $j + k$ is $k + j.$
5. $(j + k) + l$ is $j + (k + l).$
6. If $j + l$ is $k + l,$ then $j$ is $k.$

*Proof.* We use Induction (§1.1) for each part. In parts 5 and 6, it is on $l,$ and in the other
parts on $k.$

1. Part 1. It is true for 0, and it is true for $k + 1$ [both by what it says].
2. Part 2.
   1. $0 + 0$ is $0$ [Definition 1.1].
   2. Suppose that $0 + k$ is $k.$ Then $0 + (k + 1)$ is $(0 + k) + 1$ [Definition 1.1], which is $k + 1$ [induction hypothesis].
3. Part 3.
   1. $(j + 1) + 0$ is $j + 1,$ and so is $(j + 0) + 1$ [Definition 1.1].
   2. Suppose that $(j + 1) + k$ is $(j + k) + 1.$ Then $(j + 1) + (k + 1)$ is $((j + 1) + k) + 1$ [Definition 1.1], which is $((j + k) + 1) + 1$ [induction hypothesis], which is $(j + (k + 1)) + 1$ [Definition 1.1].
4. Part 4.
   1. $j + 0$ is $j$ [Definition 1.1], and so is $0 + j$ [part 2].
   2. Suppose that $j + k$ is $k + j.$ Then $j + (k + 1)$ is $(j + k) + 1$ [Definition 1.1], which is $(k + j) + 1$ [induction hypothesis], which is $(k + 1) + j$ [part 3].
5. Part 5.
   1. $(j + k) + 0$ is $j + k,$ and so is $j + (k + 0)$ [Definition 1.1].
   2. Suppose that $(j + k) + l$ is $j + (k + l).$ Then $(j + k) + (l + 1)$ is $((j + k) + l) + 1$ [Definition 1.1], which is $(j + (k + l)) + 1$ [induction hypothesis], which is $j + (k + (l + 1))$ [Definition 1.1, used twice].
6. Part 6.
   1. If $j + 0$ is $k + 0,$ then $j$ is $k$ [Definition 1.1].
   2. Suppose that part 6 is true for $l,$ and that $j + (l + 1)$ is $k + (l + 1).$ Then $(j + l) + 1$ is $(k + l) + 1$ [Definition 1.1]. So $j + l$ is $k + l$ [Numbers (§1.1)]. So $j$ is $k$ [induction hypothesis]. ∎

By parts 4 and 5, the order and the grouping in a sum do not matter. From here on, we write sums
without parentheses, and use parts 2 to 5 without citing them.

**Definition 1.2 (order).** $j$ is ***at most*** $k,$ written $j \le k,$ if $k$ is $j + i$ for some
number $i.$ $j$ is ***smaller*** than $k,$ written $j < k,$ if $j + 1 \le k.$ We also say that $k$
is *at least* $j,$ and that $k$ is *greater* than $j.$

**Lemma 1.3 (order).**

1. $0 \le k,$ and $k \le k,$ and $k < k + 1.$
2. If $j \le k$ and $k \le l,$ then $j \le l.$
3. If $j \le k$ and $i \le l,$ then $j + i \le k + l.$
4. $j \le k$ or $k < j,$ but not both.
5. If $j \le k,$ then $j < k$ or $j$ is $k.$
6. No number is smaller than 0. If $j < k + 1,$ then $j \le k.$

*Proof.*

1. Part 1. $k$ is $0 + k,$ $k$ is $k + 0,$ and $k + 1$ is $(k + 1) + 0.$ So the claims are true [Definition 1.2].
2. Part 2. Suppose that $j \le k$ and $k \le l.$
   1. $k$ is $j + i,$ and $l$ is $k + i',$ for some $i$ and $i'$ [Definition 1.2]. Take such $i$ and $i'.$
   2. $l$ is $j + (i + i')$ [from 2.1]. So $j \le l$ [Definition 1.2].
3. Part 3. Suppose that $j \le k$ and $i \le l.$
   1. $k$ is $j + j',$ and $l$ is $i + i',$ for some $j'$ and $i'$ [Definition 1.2]. Take such $j'$ and $i'.$
   2. $k + l$ is $(j + i) + (j' + i')$ [from 3.1]. So $j + i \le k + l$ [Definition 1.2].
4. Part 4.
   1. $j \le k$ or $k < j.$ We use Induction (§1.1) on $j.$
      1. For 0, $0 \le k$ [part 1].
      2. Suppose that $j \le k$ or $k < j.$ We show that $j + 1 \le k$ or $k < j + 1.$
         1. Case: $k < j.$ Then $k + 1 \le j$ [Definition 1.2] and $j \le j + 1$ [Definition 1.2]. So $k < j + 1$ [part 2 and Definition 1.2].
         2. Case: $j \le k.$ Then $k$ is $j + i$ for some $i$ [Definition 1.2]. Take such an $i.$ It is 0, or $i' + 1$ for some $i'$ [Lemma 1.2, part 1]. If $i$ is 0, then $k$ is $j,$ so $k < j + 1$ [part 1]. If $i$ is $i' + 1,$ then $k$ is $(j + 1) + i',$ so $j + 1 \le k$ [Definition 1.2].
   2. They do not both hold. Suppose that $j \le k$ and $k < j.$
      1. $k$ is $j + i,$ and $j$ is $(k + 1) + i',$ for some $i$ and $i'$ [Definition 1.2]. Take such $i$ and $i'.$
      2. $0 + k$ is $((i + i') + 1) + k$ [from 4.2.1].
      3. $0$ is $(i + i') + 1$ [Lemma 1.2, part 6, from 4.2.2]. This contradicts Numbers (§1.1).
5. Part 5. Suppose that $j \le k.$
   1. $k$ is $j + i$ for some $i$ [Definition 1.2]. Take such an $i.$ It is 0, or $i' + 1$ for some $i'$ [Lemma 1.2, part 1].
   2. Case: $i$ is 0. Then $j$ is $k$ [from 5.1].
   3. Case: $i$ is $i' + 1.$ Then $k$ is $(j + 1) + i'$ [from 5.1]. So $j < k$ [Definition 1.2].
6. Part 6.
   1. $0 \le j$ [part 1]. So $j < 0$ is false [part 4].
   2. Suppose that $j < k + 1.$ Then $k + 1$ is $(j + 1) + i$ for some $i$ [Definition 1.2], which is $(j + i) + 1.$ So $k$ is $j + i$ [Numbers (§1.1)]. So $j \le k$ [Definition 1.2]. ∎

### 1.3.2 Using all smaller numbers

**Lemma 1.4 (induction with all smaller numbers).** Let $P(k)$ be a property of numbers. Suppose
that, for every $k,$ if $P(j)$ for all $j < k,$ then $P(k).$ Then $P(k)$ for every $k.$

*Proof.*

1. For every $k,$ $P(j)$ for all $j < k.$ We use Induction (§1.1) on $k.$
   1. For 0, there is no $j < 0$ [Lemma 1.3, part 6].
   2. Suppose that $P(j)$ for all $j < k.$ Let $j < k + 1.$
      1. $j < k,$ or $j$ is $k$ [Lemma 1.3, parts 5 and 6].
      2. Case: $j < k.$ Then $P(j)$ [induction hypothesis].
      3. Case: $j$ is $k.$ Then $P(j)$ [supposition of the lemma, from the induction hypothesis].
2. $P(k)$ for every $k$ [supposition of the lemma, from 1]. ∎

### 1.3.3 Decidable properties

**Definition 1.3 (decidable).** A property $P(a)$ is ***decidable*** if there is an operation $e,$
called a ***test*** for it, such that for every $a$: $e(a)$ is 1 and $P(a),$ or $e(a)$ is 0 and not
$P(a).$

**Lemma 1.5 (decidable properties).** Let $P(a)$ and $Q(a)$ be decidable.

1. $P(a)$ or not $P(a),$ for every $a.$
2. If $g$ and $h$ are operations, there is an operation $f$ such that $f(a)$ is $g(a)$ if $P(a),$ and $h(a)$ if not $P(a).$
3. The negation of $P(a),$ and the conjunction and disjunction of $P(a)$ and $Q(a),$ are decidable. If $g$ is an operation, then $P(g(b))$ is a decidable property of $b.$
4. $j \le k,$ $j < k$ and $j = k$ are decidable properties of $j$ and $k.$
5. $p = q$ is a decidable property of signs $p$ and $q.$

*Proof.* Let $e$ be a test for $P(a),$ and $e'$ a test for $Q(a).$

1. Part 1. This follows from Definition 1.3.
2. Part 2. By recursion, there is an operation $f'$ such that $f'(0, a)$ is $h(a),$ and $f'(k + 1, a)$ is $g(a).$ Let $f(a)$ be $f'(e(a), a)$ [Operations (§1.1)]. This fulfills the claim [Definition 1.3].
3. Part 3.
   1. By part 2, there are operations whose value at $a$ is as follows. They are tests for the first three properties:
      1. for the negation: 0 if $P(a),$ and 1 if not;
      2. for the conjunction: $e'(a)$ if $P(a),$ and 0 if not;
      3. for the disjunction: 1 if $P(a),$ and $e'(a)$ if not.
   2. $e(g(b))$ is a test for $P(g(b))$ [Definition 1.3].
4. Part 4.
   1. There is an operation $\mathrm{pred}$ such that $\mathrm{pred}(0)$ is 0 and $\mathrm{pred}(k + 1)$ is $k$ [Operations (§1.1)]. There is also an operation $c$ such that $c(0, l)$ is 0 and $c(k + 1, l)$ is $l$ [Operations (§1.1)].
   2. So by recursion on $j,$ there is an operation $f$ such that $f(0, k)$ is 1, $f(j + 1, 0)$ is 0, and $f(j + 1, k + 1)$ is $f(j, k)$ [for the second and third value, take $c(k, f(j, \mathrm{pred}(k)))$ as $f(j + 1, k)$].
   3. $f$ is a test for $j \le k.$ We use Induction (§1.1) on $j,$ for all $k.$
      1. For 0: $f(0, k)$ is 1, and $0 \le k$ [Lemma 1.3, part 1].
      2. Suppose that this is true for $j.$ $k$ is 0, or $k' + 1$ for some $k'$ [Lemma 1.2, part 1].
         1. Case: $k$ is 0. Then $f(j + 1, k)$ is 0, and $j + 1 \le 0$ is false [Definition 1.2 and Lemma 1.3, part 6].
         2. Case: $k$ is $k' + 1.$ Then $f(j + 1, k)$ is $f(j, k').$ And $j + 1 \le k' + 1$ if and only if $j \le k'$ [Lemma 1.3, parts 3 and 6, and Definition 1.2]. So the claim is true [induction hypothesis].
   4. $j < k$ means that $j + 1 \le k$ [Definition 1.2], so it is decidable [part 3].
   5. $j$ is $k$ if and only if $j \le k$ and not $j < k$ [Lemma 1.3, parts 1, 4 and 5]. So this is decidable [part 3].
5. Part 5. We define the test by cases on $p$ and then on $q$ [Operations (§1.1)]. If both are the same plain sign, the value is 1. If both belong to the same family, with the numbers $k$ and $l,$ it is the value of the test for $k = l$ of part 4. Otherwise it is 0. This is a test for $p = q$ [Signs (§1.1)]. ∎

**Lemma 1.6 (first number).** Let $P(k, a)$ be a decidable property. There is an operation $f$ such
that, for all $l$ and $a$: if $P(k, a)$ for some $k \le l,$ then $f(l, a)$ is the ***first number***
with the property. That is, $P(f(l, a), a),$ and not $P(j, a)$ for any $j < f(l, a).$

*Proof.* By recursion and Lemma 1.5, part 2, there is an operation $f$ such that $f(0, a)$ is 0, and
$f(l + 1, a)$ is $f(l, a)$ if $P(f(l, a), a),$ and $l + 1$ otherwise. We leave out $a$ in what
follows.

1. For every $l,$ not $P(j)$ for any $j < f(l),$ and: $P(f(l)),$ or $f(l)$ is $l.$ We use Induction (§1.1) on $l.$
   1. For 0, $f(0)$ is 0, and there is no $j < 0$ [Lemma 1.3, part 6].
   2. Suppose that this is true for $l.$
      1. Case: $P(f(l)).$ Then $f(l + 1)$ is $f(l),$ and the claim is true for $l + 1$ [induction hypothesis].
      2. Case: not $P(f(l)).$ Then $f(l)$ is $l$ [induction hypothesis], and $f(l + 1)$ is $l + 1.$ Let $j < l + 1.$ Then $j < l$ or $j$ is $l$ [Lemma 1.3, parts 5 and 6]. In both cases, not $P(j)$ [induction hypothesis, and because $f(l)$ is $l$].
2. Suppose that $P(k)$ for some $k \le l.$ Then $P(f(l))$:
   1. Suppose that not $P(f(l)).$ Then $f(l)$ is $l$ [from 1].
   2. $k < l$ or $k$ is $l$ [Lemma 1.3, part 5]. In the first case, not $P(k)$ [from 1 and 2.1]. In the second, not $P(k)$ [from 2.1]. This contradicts the choice of $k.$
   3. So $P(f(l))$ [Lemma 1.5, part 1]. ∎

There is only one first number with a property: if $l$ and $l'$ are both first, then neither
$l < l'$ nor $l' < l,$ so $l$ is $l'$ [Lemma 1.3, parts 4 and 5].

## 1.4 Lists

This section has three parts: *Induction and recursion* (§1.4.1), *Concatenation* (§1.4.2), and
*Entries* (§1.4.3).

When we write a list out, we separate its entries by commas. So $1, 2$ is the list
$1 :: (2 :: \varepsilon).$

### 1.4.1 Induction and recursion

**Definition 1.4 (length).** The ***length*** $|s|$ of a list is defined by recursion:
$|\varepsilon|$ is 0, and $|p :: s|$ is $|s| + 1.$ We say that $s$ is ***shorter*** than $t$ if
$|s| < |t|.$

**Lemma 1.7 (induction on lists).** Let $P(s)$ be a property of lists.

1. If $P(\varepsilon),$ and if $P(s)$ implies $P(p :: s)$ for all $p$ and $s,$ then $P(s)$ for every $s.$
2. Suppose that, for every $s,$ if $P(t)$ for all $t$ that are shorter than $s,$ then $P(s).$ Then $P(s)$ for every $s.$

*Proof.*

1. Part 1. We show that $P(s)$ for all $s$ of length $k,$ by Induction (§1.1) on $k.$ Then $P(s)$ for every $s,$ because $s$ has the length $|s|.$
   1. Let $|s|$ be 0. Then $s$ is not $p :: s'$ for any $p$ and $s'$ [Definition 1.4 and Numbers (§1.1)]. So $s$ is $\varepsilon$ [Lists (§1.1)], and $P(s).$
   2. Suppose that this is true for $k.$ Let $|s|$ be $k + 1.$
      1. $s$ is not $\varepsilon$ [Definition 1.4 and Numbers (§1.1)]. So $s$ is $p :: s'$ for some $p$ and $s'$ [Lists (§1.1)]. Take such $p$ and $s'.$
      2. $|s'|$ is $k$ [Definition 1.4 and Numbers (§1.1)]. So $P(s')$ [induction hypothesis], and $P(s)$ [supposition].
2. Part 2. We show that $P(s)$ for all $s$ of length $k,$ by Lemma 1.4. Suppose that this is true for all $j < k,$ and let $|s|$ be $k.$ If $t$ is shorter than $s,$ then $|t| < k,$ so $P(t).$ So $P(s)$ [supposition]. ∎

A proof by part 1 is called ***induction on*** $s,$ and a proof by part 2 ***induction on the
length*** of $s.$ With part 1 in place of Induction, the proof of Lemma 1.1 shows that an operation
defined by recursion on lists is also determined by its equations.

**Lemma 1.8 (recursion on the length).** Let $g,$ $h,$ $g_1, \dots, g_m$ and $e_1, \dots, e_m$ be
operations. There is an operation $f$ such that, for all $s$ and $a$:

- $f(\varepsilon, a)$ is $g(a);$
- if $s$ is not $\varepsilon,$ and $g_i(s, a)$ is shorter than $s$ for each $i,$ then $f(s, a)$ is
  $h(s, a, f(g_1(s, a), e_1(s, a)), \dots, f(g_m(s, a), e_m(s, a))).$

*Proof.*

1. Let $g_i'(s, a)$ be $g_i(s, a)$ if this is shorter than $s,$ and $\varepsilon$ otherwise [Lemma 1.5, parts 2 to 4]. If $s$ is not $\varepsilon,$ then $g_i'(s, a)$ is shorter than $s$ [because $|\varepsilon|$ is 0, and $|s|$ is $k + 1$ for some $k$].
2. By recursion on numbers, there is an operation $f'$ such that
   1. $f'(0, s, a)$ is $g(a);$
   2. $f'(k + 1, s, a)$ is $g(a)$ if $s$ is $\varepsilon,$ and $h(s, a, f'(k, g_1'(s, a), e_1(s, a)), \dots, f'(k, g_m'(s, a), e_m(s, a)))$ otherwise.
3. If $|s| \le k,$ then $f'(k, s, a)$ is $f'(k + 1, s, a)$ for every $a.$ We use Induction (§1.1) on $k,$ for all $s$ and $a.$
   1. Let $|s| \le 0.$ Then $s$ is $\varepsilon,$ and both values are $g(a)$ [from 2].
   2. Suppose that this is true for $k.$ Let $|s| \le k + 1.$
      1. Case: $s$ is $\varepsilon.$ Then both values are $g(a)$ [from 2.2].
      2. Case: $s$ is not $\varepsilon.$ Then $|g_i'(s, a)| < k + 1$ [from 1], so $|g_i'(s, a)| \le k$ [Lemma 1.3, part 6]. So $f'(k, g_i'(s, a), e_i(s, a))$ is $f'(k + 1, g_i'(s, a), e_i(s, a))$ for each $i$ [induction hypothesis]. So both values are the same [from 2.2].
4. If $|s| \le k,$ then $f'(k, s, a)$ is $f'(|s|, s, a)$ [because $k$ is $|s| + j$ for some $j,$ and we use Induction (§1.1) on $j,$ with 3 in each step].
5. Let $f(s, a)$ be $f'(|s|, s, a).$ Then $f(\varepsilon, a)$ is $g(a)$ [from 2.1].
6. Suppose that $s$ is not $\varepsilon,$ and that $g_i(s, a)$ is shorter than $s$ for each $i.$
   1. $|s|$ is $k + 1$ for some $k$ [Definition 1.4]. Take such a $k.$
   2. $g_i'(s, a)$ is $g_i(s, a)$ [from 1], and $|g_i(s, a)| \le k$ [Lemma 1.3, part 6].
   3. $f'(k, g_i(s, a), e_i(s, a))$ is $f(g_i(s, a), e_i(s, a))$ [from 4 and 5].
   4. $f(s, a)$ is as claimed [from 2.2 and 6.3]. ∎

### 1.4.2 Concatenation

**Definition 1.5 (concatenation).** The ***concatenation*** $s\ t$ of two lists is defined by
recursion on $s$: $\varepsilon\ t$ is $t,$ and $(p :: s)\ t$ is $p :: (s\ t).$

**Lemma 1.9 (concatenation).**

1. $s\ \varepsilon$ is $s.$
2. $(s\ t)\ u$ is $s\ (t\ u).$
3. $|s\ t|$ is $|s| + |t|.$
4. If $s\ t$ is $\varepsilon,$ then $s$ and $t$ are $\varepsilon.$
5. If $r$ is not $\varepsilon,$ then $s$ is shorter than $r\ s\ t.$

*Proof.* We prove parts 1 to 3 by induction on $s.$

1. Part 1. $\varepsilon\ \varepsilon$ is $\varepsilon.$ If $s\ \varepsilon$ is $s,$ then $(p :: s)\ \varepsilon$ is $p :: (s\ \varepsilon),$ which is $p :: s$ [Definition 1.5].
2. Part 2.
   1. For $\varepsilon,$ both lists are $t\ u$ [Definition 1.5].
   2. Suppose that $(s\ t)\ u$ is $s\ (t\ u).$ Then $((p :: s)\ t)\ u$ is $p :: ((s\ t)\ u)$ [Definition 1.5], which is $p :: (s\ (t\ u))$ [induction hypothesis], which is $(p :: s)\ (t\ u)$ [Definition 1.5].
3. Part 3.
   1. $|\varepsilon\ t|$ is $|t|,$ which is $0 + |t|$ [Definition 1.5].
   2. Suppose that $|s\ t|$ is $|s| + |t|.$ Then $|(p :: s)\ t|$ is $|s\ t| + 1$ [Definitions 1.4 and 1.5], which is $(|s| + 1) + |t|$ [induction hypothesis]. This is $|p :: s| + |t|$ [Definition 1.4].
4. Part 4. Suppose that $s\ t$ is $\varepsilon.$ If $s$ were $p :: s',$ then $s\ t$ would be $p :: (s'\ t),$ which is not $\varepsilon$ [Lists (§1.1)]. So $s$ is $\varepsilon,$ and $s\ t$ is $t.$
5. Part 5. Suppose that $r$ is not $\varepsilon.$ Then $|r|$ is $i + 1$ for some $i$ [Definition 1.4]. $|r\ s\ t|$ is $|r| + |s| + |t|$ [part 3], which is $(|s| + 1) + (i + |t|).$ So $|s| < |r\ s\ t|$ [Definition 1.2]. ∎

By part 2, we write $s\ t\ u$ without parentheses, and do not cite part 2.

**Single entries.** Where a list is expected, we write $p$ for $p :: \varepsilon.$ Then $p\ s$ is
$p :: s$ [Definition 1.5], and we write $p\ s$ for it from here on. The list $s\ p$ is $s$ with $p$
***added at the end***. Where the entries are themselves lists, we write $p, s$ and $s, p$ instead.

**Lemma 1.10 (last entry).** If $s$ is not $\varepsilon,$ then $s$ is $t\ p$ for exactly one $t$ and
one $p.$ We call $p$ the ***last entry*** of $s.$

*Proof.*

1. There are such $t$ and $p.$ We use induction on $s.$ For $\varepsilon,$ there is nothing to show. Suppose that the claim is true for $s.$
   1. Case: $s$ is $\varepsilon.$ Then $q\ s$ is $\varepsilon\ q.$
   2. Case: $s$ is not $\varepsilon.$ Then $s$ is $t\ p$ for some $t$ and $p$ [induction hypothesis]. So $q\ s$ is $(q\ t)\ p.$
2. If $t\ p$ is $t'\ p',$ then $t$ is $t'$ and $p$ is $p'.$ We use induction on $t,$ for all $t'.$
   1. Suppose that $\varepsilon\ p$ is $t'\ p'.$ If $t'$ were $q\ t_1,$ then $t_1\ p'$ would be $\varepsilon$ [Splitting (§1.1)], against Lemma 1.9, part 4. So $t'$ is $\varepsilon,$ and $p$ is $p'$ [Splitting (§1.1)].
   2. Suppose that the claim is true for $t,$ and that $q\ t\ p$ is $t'\ p'.$
      1. $t'$ is not $\varepsilon$ [otherwise, $t\ p$ would be $\varepsilon$ by Splitting (§1.1), against Lemma 1.9, part 4]. So $t'$ is $q'\ t_1$ for some $q'$ and $t_1.$ Take such $q'$ and $t_1.$
      2. $q$ is $q',$ and $t\ p$ is $t_1\ p'$ [Splitting (§1.1)].
      3. $t$ is $t_1,$ and $p$ is $p'$ [induction hypothesis]. So $q\ t$ is $t'.$ ∎

### 1.4.3 Entries

**Lemma 1.11 (equality is decidable).** For objects $p$ and $q$ of any kind, $p = q$ is
decidable.

*Proof.* For numbers and signs, this is Lemma 1.5, parts 4 and 5. Suppose that it is true for a kind
of objects. We show it for lists of these objects.

1. There are operations $\mathrm{tail}$ and $f$ such that [Operations (§1.1) and Lemma 1.5, part 2]:
   1. $\mathrm{tail}(\varepsilon)$ is $\varepsilon,$ and $\mathrm{tail}(p\ s)$ is $s;$
   2. $f(\varepsilon, t)$ is 1 if $t$ is $\varepsilon,$ and 0 otherwise. $f(p\ s, t)$ is $f(s, \mathrm{tail}(t))$ if $t$ is $q\ t'$ for some $q$ and $t'$ and $p$ is $q,$ and 0 otherwise.
2. $f(s, t)$ is a test for $s = t.$ We use induction on $s,$ for all $t.$
   1. For $\varepsilon,$ this is the first sentence of 1.2.
   2. Suppose that it is true for $s.$
      1. Case: $t$ is $\varepsilon.$ Then $f(p\ s, t)$ is 0, and $p\ s$ is not $t$ [Lists (§1.1)].
      2. Case: $t$ is $q\ t'$ for some $q$ and $t'.$ Then $p\ s$ is $t$ if and only if $p$ is $q$ and $s$ is $t'$ [Splitting (§1.1)]. So the claim is true [induction hypothesis for $t',$ from 1]. ∎

**Definition 1.6 (occurs).** Whether $q$ ***occurs in*** a list is defined by recursion: $q$ does
not occur in $\varepsilon,$ and $q$ occurs in $p\ s$ if and only if $p$ is $q$ or $q$ occurs in $s.$
If $q$ occurs in $s,$ we call $q$ an ***entry*** of $s.$

This is a decidable property. Its test is given by recursion on lists [Lemma 1.5, parts 2 and 3, and
Lemma 1.11].

**Lemma 1.12 (entries).**

1. $q$ occurs in $s\ t$ if and only if $q$ occurs in $s$ or in $t.$
2. $q$ occurs in $s$ if and only if $s$ is $t\ q\ u$ for some $t$ and $u.$

*Proof.*

1. Part 1. We use induction on $s.$ For $\varepsilon,$ this follows from Definitions 1.5 and 1.6. Suppose that it is true for $s.$ Then $q$ occurs in $(p\ s)\ t$ if and only if $p$ is $q,$ or $q$ occurs in $s\ t$ [Definitions 1.5 and 1.6]. This holds if and only if $p$ is $q,$ or $q$ occurs in $s$ or in $t$ [induction hypothesis]. This is the claim for $p\ s$ [Definition 1.6].
2. Part 2.
   1. If $s$ is $t\ q\ u,$ then $q$ occurs in $s$ [part 1 and Definition 1.6].
   2. Conversely, we use induction on $s.$ $q$ does not occur in $\varepsilon.$ Suppose that the claim is true for $s,$ and that $q$ occurs in $p\ s.$
      1. Case: $p$ is $q.$ Then $p\ s$ is $\varepsilon\ q\ s.$
      2. Case: $q$ occurs in $s.$ Then $s$ is $t\ q\ u$ for some $t$ and $u$ [induction hypothesis]. So $p\ s$ is $(p\ t)\ q\ u.$ ∎

## 1.5 Strings of signs

A ***string of signs*** is a list of signs. It is written without commas. For example,
$\mathsf v_0\ \mathsf v_1$ is $\mathsf v_0 :: (\mathsf v_1 :: \varepsilon).$

**Lemma 1.13 (unused variables).** There is an operation $\mathrm{new}$ such that, for every string
of signs $t,$ $\mathrm{new}(t)$ is the first number $k$ such that $\mathsf v_k$ does not occur in
$t.$

*Proof.*

1. By recursion on lists and cases on signs, there is an operation $f$ such that $f(\varepsilon)$ is 0, $f(\mathsf v_j\ t)$ is $f(t) + (j + 1),$ and $f(p\ t)$ is $f(t)$ for all other signs $p$ [Operations (§1.1)].
2. If $f(t) \le l,$ then $\mathsf v_l$ does not occur in $t.$ We use induction on $t.$
   1. Nothing occurs in $\varepsilon$ [Definition 1.6].
   2. Suppose that this is true for $t,$ and that $f(p\ t) \le l.$
      1. $f(t) \le l$ [from 1, by Definition 1.2 and Lemma 1.3, part 2]. So $\mathsf v_l$ does not occur in $t$ [induction hypothesis].
      2. $p$ is not $\mathsf v_l.$ If it were, then $f(t) + (l + 1) \le l$ [from 1], so $l < l$ [Definition 1.2 and Lemma 1.3, part 2]. This is false [Lemma 1.3, parts 1 and 4].
      3. $\mathsf v_l$ does not occur in $p\ t$ [Definition 1.6, from 2.2.1 and 2.2.2].
3. It is decidable whether $\mathsf v_k$ does not occur in $t$ [Lemma 1.5, part 3], and holds for $f(t)$ [from 2, by Lemma 1.3, part 1]. So Lemma 1.6 gives the operation $\mathrm{new},$ with $f(t)$ for $l.$ ∎

## 1.6 Inductive definitions

Expressions, and later derivable judgments, are defined by clauses such as "if $a$ and $b$ are
expressions, then $(a\ b)$ is an expression". This section says what such a definition means.

**Definition 1.7 (inductive definition).** For objects of some kind, let $C(p, u)$ be a property of
objects $p$ and lists $u$ of such objects. We say that $p$ ***follows from*** $u$ if $C(p, u).$
Suppose that this is ***monotone***: if $p$ follows from $u,$ and every entry of $u$ is an entry of
$u',$ then $p$ follows from $u'.$

A ***construction*** is a list $w$ such that, for all $t,$ $p$ and $u,$ if $w$ is $t, p, u,$ then
$p$ follows from $u.$ An object is ***generated*** if it occurs in some construction.

So in a construction, each entry follows from the entries after it. When we write a construction as
a list of numbered steps, step 1 is its last entry. Then each step follows from the steps with
smaller numbers.

A definition by clauses has this form. For the clause about $(a\ b),$ the property $C(p, u)$ says
that $p$ is $(a\ b)$ for some entries $a$ and $b$ of $u.$ If there are several clauses, it is the
disjunction of such properties. A clause may contain other conditions that do not depend on $u.$ So
$C(p, u)$ is monotone.

**Lemma 1.14 (inductive definitions).** Let $C(p, u)$ be monotone.

1. *Closure.* If $p$ follows from $u,$ and every entry of $u$ is generated, then $p$ is generated.
2. *Inversion.* If $p$ is generated, then $p$ follows from some $u$ whose entries are all generated.
3. *Induction.* Let $P(p)$ be a property. Suppose that, if $p$ follows from $u,$ and every entry of $u$ is generated and has the property $P,$ then $P(p).$ Then every generated object has the property $P.$

*Proof.*

1. $p, w$ is a construction if and only if $p$ follows from $w,$ and $w$ is a construction:
   1. Suppose that $p, w$ is a construction. Then $p$ follows from $w$ [because $p, w$ is $\varepsilon, p, w$]. If $w$ is $t, q, u,$ then $p, w$ is $(p, t), q, u,$ so $q$ follows from $u.$ So $w$ is a construction.
   2. Suppose that $p$ follows from $w,$ that $w$ is a construction, and that $p, w$ is $t, q, u.$
      1. Case: $t$ is $\varepsilon.$ Then $q$ is $p,$ and $u$ is $w$ [Splitting (§1.1)]. So $q$ follows from $u.$
      2. Case: $t$ is $p', t'$ for some $p'$ and $t'.$ Then $w$ is $t', q, u$ [Splitting (§1.1)]. So $q$ follows from $u$ [because $w$ is a construction].
2. If $w$ and $w'$ are constructions, then so is $w\ w'.$ We use induction on $w.$ For $\varepsilon,$ $w\ w'$ is $w'.$ Suppose that it is true for $w,$ and that $p, w$ is a construction.
   1. $p$ follows from $w,$ and $w$ is a construction [from 1].
   2. $p$ follows from $w\ w'$ [monotone, by Lemma 1.12, part 1], and $w\ w'$ is a construction [induction hypothesis]. So $p, w\ w'$ is a construction [from 1].
3. If every entry of $u$ is generated, then there is a construction $w$ in which every entry of $u$ occurs. We use induction on $u.$ For $\varepsilon,$ take $\varepsilon.$ Suppose that it is true for $u,$ and that every entry of $q, u$ is generated.
   1. There is a construction $w$ in which every entry of $u$ occurs [induction hypothesis], and a construction $w'$ in which $q$ occurs [Definition 1.7]. Take such $w$ and $w'.$
   2. $w'\ w$ is a construction [from 2], and every entry of $q, u$ occurs in it [Lemma 1.12, part 1].
4. Part 1. Suppose that $p$ follows from $u,$ and that every entry of $u$ is generated. Take $w$ as in 3. Then $p$ follows from $w$ [monotone], so $p, w$ is a construction [from 1]. So $p$ is generated.
5. Part 2. Suppose that $p$ occurs in a construction $w.$
   1. $w$ is $t, p, u$ for some $t$ and $u$ [Lemma 1.12, part 2]. Take such $t$ and $u.$ Then $p$ follows from $u$ [Definition 1.7].
   2. $u$ is a construction: if $u$ is $t', q, u',$ then $w$ is $(t, p, t'), q, u',$ so $q$ follows from $u'$ [because $w$ is a construction]. So every entry of $u$ is generated.
6. Part 3. Under the supposition of part 3, every entry of a construction $w$ has the property $P.$ We use induction on $w.$ $\varepsilon$ has no entries. Suppose that it is true for $w,$ and that $p, w$ is a construction.
   1. $p$ follows from $w,$ and $w$ is a construction [from 1].
   2. Every entry of $w$ is generated [Definition 1.7], and has the property $P$ [induction hypothesis]. So $P(p)$ [supposition of part 3]. ∎
