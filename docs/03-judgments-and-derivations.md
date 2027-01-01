# Chapter 3. Judgments and derivations

This chapter gives the rules of $\mathbf T$ for universes and functions. Chapter 4 adds the rules
for inductive types (§4.4), and with them, $\mathbf T$ is complete. The statements of $\mathbf T$
are called *judgments* (Definition 3.2). Many of them say that something is an element of a certain
type. The rules say which statements of $\mathbf T$ may be concluded from which others. This chapter
has four sections:

- *Contexts and judgments* (§3.1);
- *Derivations and rules* (§3.2), where a *derivation* is defined (Definition 3.3);
- *Example: the identity function* (§3.3);
- *Checking a derivation* (§3.4).

## 3.1 Contexts and judgments

**Definition 3.1 (context).** A ***declaration*** is a string of symbols $x : A,$ where $x$ is a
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

**Definition 3.2 (judgment).** A ***judgment*** has one of the three forms in the following table. If $\Gamma$
is empty, nothing is written before $\vdash.$

| Judgment | Says that |
|---|---|
| $\Gamma\ \mathsf{ctx}$ | every expression after a colon in $\Gamma$ stands for a type |
| $\Gamma \vdash a : A$ | $a$ is an element of the type $A$ |
| $\Gamma \vdash a \equiv b : A$ | $a$ and $b$ are elements of the type $A,$ and are equal |

A judgment is a list of strings of symbols: the declarations of $\Gamma,$ and then one more entry.
This last entry is $\mathsf{ctx},$ $\vdash a : A$ or $\vdash a \equiv b : A.$ We do not write a
comma before it. The symbols $\mathsf{ctx},$ $\vdash$ and $\equiv$ are used only to write judgments.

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
1.18) by these rules. A judgment follows from a list of judgments if it is the conclusion of a rule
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
- *Function type.* $k$ is the larger of $i$ and $j$ (Definition 1.13). So a function type belongs to
  a universe that is at least as high as the universes of $A$ and $B.$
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
3. We carry out the substitutions and renamings that the rule contains. We see whether the results are the same strings of symbols as those in the step (Lemma 1.12).
4. We check the other conditions of the rule, for example that a variable is not declared in $\Gamma.$

All of this is done by calculating values of functions of the Description and comparing strings of
symbols. What the expressions stand for is never used.

**Example.** The following table shows what the letters stand for in two steps of §3.3:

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
