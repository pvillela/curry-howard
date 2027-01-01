# Proposal: recursion proved from more elementary givens

**Incorporated on 2027-01-01.** The author accepted this proposal. §1.1.4 and §1.1.5 of the book now contain it, with new
labels and section numbers. This file is kept as a record, and is no longer changed.

Written on 2026-12-31, as a proposal for section 1.1. The draft
[draft-section-1-1-tuples.md](draft-section-1-1-tuples.md) has not been changed for it. The labels N1 to N3, T1 to T3,
G1, and C1 to C32, and the numbers of sections, are those of this draft. New *givens* have the labels N4, N5, and T4 to
T6. New facts have the labels R1 to R17.

The words in parentheses after a label are its *headline*: they say briefly what is claimed. Before each proof, a paragraph
with the label *Approach* says how the proof works. Neither of them is a part of the statement or of the proof. So they are
not cited, and no step relies on them.

**In short.** In the draft, recursion is *given* [N3, T3], and the elementary facts about numbers and tuples are proved
from it [C2, C3, C6, C7]. Here it is the other way round: the elementary facts are *given*, and recursion is proved [R7,
R15]. This also needs a *given* on components [T6], and the notion of a *mapping* (§1.2).

This document has five parts: *What is given* (§1), *Recursion on numbers* (§2), *Recursion on tuples* (§3), *Several
recursive calls* (§4), and *What would change in the draft* (§5).

## 1. What is given

### 1.1 The new givens

N3 and T3 are replaced by the following *givens*. G1, N1, N2, S1 to S3, T1 and T2 stay as they are.

- **Numbers**
  - **N4** ($k\texttt{+1}$ **is never** $0$). $k\texttt{+1} \mathrel{\sim\doteq} 0.$
  - **N5** ($k\texttt{+1}$ **determines** $k$). $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k.$
- **Tuples**
  - **T4** ($X :: L$ **is never empty**). $X :: L \mathrel{\sim\doteq} \varepsilon.$
  - **T5 (a tuple determines its first component and its rest).** $X :: L \doteq Y :: M \Rightarrow X \doteq Y \curlywedge L \doteq M.$
  - **T6 (components: the first one, and those of the rest).** We write $Y \in L$ for: $Y$ is a ***component*** of $L.$
    1. $\sim\negthinspace (Y \in \varepsilon).$
    2. $Y \in X :: L \Leftrightarrow Y \doteq X \curlyvee Y \in L.$

In the order of strength (§1.1.1.2), $\in$ stands beside $\doteq.$

N4 is C2, N5 is C3, T4 is C6, and T5 is C7, part 1, from left to right. T6 is what §1.1.3.5 now defines by recursion.

**Which facts of the draft can be used.** The proofs of C1, C4, C5 and C8 do not use N3 or T3. The proof of C7, part 3,
uses only part 1. Of part 1, one direction is T5, and the other is *equality*. The proof of C9 uses only C1 to C8. So all
these facts can be cited here.

**Why T6 cannot be left out.** The other *givens* speak only of what is written with $0,$ $\texttt{+1},$ $\varepsilon$ and $::.$ For
languages of this kind, there is a procedure that finds out for each statement whether it is true. This goes back to
Mal'cev; see [Coming to Terms with Quantified Reasoning](https://arxiv.org/abs/1611.02908). With recursion, sums and
products can be defined. So if recursion could be obtained from these *givens* alone, every statement of arithmetic could
be written in this language, and the procedure would find out whether it is true. But there is no such procedure for
arithmetic (Church, 1936). This also follows from Gödel's first incompleteness theorem. So recursion cannot be obtained
without T6 or something similar.

### 1.2 Functional statements and mappings

**Functional statements.** A statement $P(X, V)$ about $X$ and $V$ is called ***functional*** if for every $X,$ there is
exactly one $V$ with $P(X, V)$:

$$\bigwedge X\ \bigvee V\ (P(X, V) \curlywedge \bigwedge V'\ (P(X, V') \Rightarrow V' \doteq V)).$$

We say that $P$ assigns this $V$ to $X.$ With $k$ in place of $X,$ only numbers are meant, and with $L,$ only tuples. So
$P(k, V)$ is *functional* if for every number $k,$ there is exactly one $V$ with $P(k, V).$ The same holds for the letter in
place of $V.$ If a statement speaks about more things, the last one takes the place of $V.$ So
$P(X, Y, V)$ is *functional* if for all $X$ and $Y,$ there is exactly one $V$ with $P(X, Y, V).$

**Example.** Let $P(k, j)$ be: $(k \doteq 0 \curlywedge j \doteq 0) \curlyvee k \doteq j\texttt{+1}.$ This statement is *functional*: it assigns $0$ to $0,$ and to every
other number the number before it. The statement $k \doteq j\texttt{+1}$ alone is not *functional*, because it assigns nothing to $0.$

**Mappings.** If it has been proved that $P(X, V)$ is *functional*, then we may write $D(X)$ for the $V$ that is assigned to
$X.$ $D$ is called the ***mapping*** of $P,$ and $D(X)$ its ***value*** for $X.$ This means that the following two statements may be
used. Both are cited as *definition of* $D$:

1. $P(X, D(X)).$
2. $P(X, V) \Rightarrow V \doteq D(X).$

If $D$ is the mapping of the statement $P$ in the example, then $D(0) \doteq 0,$ and $D(3) \doteq 2.$ The mapping of a statement
$P(X, Y, V)$ has two ***arguments***, and its values are written $D(X, Y).$ The same holds for more arguments.

**Mappings that are defined by an expression.** If we say that $D(X)$ is $(X, X),$ for example, then $D$ is the mapping of the
statement $V \doteq (X, X).$ Every statement of this form is *functional* [equality].

**What a mapping is not.** A mapping is not a number, a sign or a tuple. So $D$ alone does not stand for anything, and only
$D(X)$ does. There are no statements that say something about every mapping or about some mapping, because in $\bigwedge X$ and
$\bigvee X,$ the letter $X$ ranges only over numbers, signs and tuples. If a fact begins with "Let $D$ be a mapping", this means:
let $P$ be any *functional* statement, and $D$ its mapping. The fact is meant for each such $P$ separately.

**$P$ and $D$ are schematic letters.** $P$ stands for any statement about $X$ and $V,$ and $D$ for any mapping. So what is said above
about mappings is a *schema* (§1.1.7.9): it holds for each *functional* statement $P.$ If a mapping is used in more than one
place, it gets a mark of its own, such as $\mathrm{lookup}$ (§1.1.3.6).

We do not call $D$ a *function*, because this word is needed for the functions of our formal language (Definition 1.3).
They are introduced by function symbols, which are tuples.

**What this has to do with recursion.** N3 and T3 now introduce mappings without a *functional* statement. Here, every mapping
is the mapping of a *functional* statement. For recursion, R6 and R14 prove that there is such a statement.

**R1** (**a statement about** $D(X)$ **can be written without** $D$). Let $P$ be *functional*, let $D$ be its mapping, and let $Q(V)$ be any
statement about $V.$ Then:

$Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V)).$

So $D$ can be removed from a statement, one place after the other, and nothing new is *given* with mappings. The direction
from right to left is true only because there is *only one* $V$ with $P(X, V).$

*Approach.* Each direction uses one of the two statements that define $D.$ From left to right, $D(X)$ itself is a $V$ as
required. From right to left, the $V$ with $P(X, V)$ is $D(X),$ because there is only one.

*Proof.* Let $X$ be anything.

1 *From left to right.*

> 2 **Suppose** $Q(D(X)).$
>
> 3 $P(X, D(X))$ [definition of $D$].
>
> 4 $P(X, D(X)) \curlywedge Q(D(X))$ [by $\curlywedge$ introduction, from 3 and the supposition 2].
>
> 5 $\bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\bigvee$ introduction, with $D(X)$ for $V,$ from above and the introduction of $X$].

6 $Q(D(X)) \Rightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\Rightarrow$ introduction, which ends 2].

7 *From right to left.*

> 8 **Suppose** $\bigvee V\ (P(X, V) \curlywedge Q(V)).$
>
> > 9 **Some** $V$ such that $P(X, V) \curlywedge Q(V).$
> >
> > 10 $P(X, V) \Rightarrow V \doteq D(X)$ [definition of $D$].
> >
> > 11 $V \doteq D(X)$ [by $\curlywedge$ elimination on the choice in 9, then $\Rightarrow$ elimination, from 10].
> >
> > 12 $Q(D(X))$ [by $\curlywedge$ elimination on the choice in 9, then equality, from 11].
>
> 13 $Q(D(X))$ [by $\bigvee$ elimination on the supposition 8, which ends 9. The letter $V$ is not free in this statement].

14 $\bigvee V\ (P(X, V) \curlywedge Q(V)) \Rightarrow Q(D(X))$ [by $\Rightarrow$ introduction, which ends 8].

15 $Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\curlywedge$ introduction, from 6 and 14].

16 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

---

**R2 (a definition by cases gives exactly one value).** Suppose that $Q \curlyvee \sim\negthinspace Q.$ Then there is exactly one $V$ for which
$(Q \curlywedge V \doteq X) \curlyvee (\sim\negthinspace Q \curlywedge V \doteq Y).$

If $Q \curlyvee \sim\negthinspace Q$ for all things of which $Q$ speaks, then this statement about $V$ is *functional*. So a mapping may be
defined by cases, with the value $X$ if $Q,$ and the value $Y$ otherwise, whenever it can be determined whether $Q.$

*Approach.* In each of the two cases, the value is known: it is $X$ if $Q,$ and $Y$ if $\sim\negthinspace Q.$ There is no other
value, because the case excludes the other alternative.

*Proof.* Let $X$ and $Y$ be anything. Let $P(V)$ be: $(Q \curlywedge V \doteq X) \curlyvee (\sim\negthinspace Q \curlywedge V \doteq Y).$ Suppose
that $Q \curlyvee \sim\negthinspace Q.$

> 1 **Case** $Q.$
>
> 2 $X \doteq X$ [equality], so $Q \curlywedge X \doteq X$ [by $\curlywedge$ introduction, with the case 1], so $P(X)$ [by $\curlyvee$ introduction].
>
> > 3 **Any** $V'.$
> >
> > > 4 **Suppose** $P(V').$
> > >
> > > > 5 **Case** $Q \curlywedge V' \doteq X.$
> > > >
> > > > 6 $V' \doteq X$ [by $\curlywedge$ elimination, from the case 5].
> > >
> > > > 7 **Case** $\sim\negthinspace Q \curlywedge V' \doteq Y.$
> > > >
> > > > 8 $\sharp$ [by $\curlywedge$ elimination on the case 7, then $\Rightarrow$ elimination, from the case 1].
> > > >
> > > > 9 $V' \doteq X$ [by $\sharp$ elimination, from above].
> > >
> > > 10 $V' \doteq X$ [by $\curlyvee$ elimination on the supposition 4, which ends 5 and 7].
> >
> > 11 $P(V') \Rightarrow V' \doteq X$ [by $\Rightarrow$ introduction, which ends 4].
>
> 12 $\bigwedge V'\ (P(V') \Rightarrow V' \doteq X)$ [by $\bigwedge$ introduction, which ends 3].
>
> 13 $P(X) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq X)$ [by $\curlywedge$ introduction, from 2 and 12].
>
> 14 $\bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $X$ for $V,$ from above and the introduction of $X$].

> 15 **Case** $\sim\negthinspace Q.$
>
> 16 $Y \doteq Y$ [equality], so $\sim\negthinspace Q \curlywedge Y \doteq Y$ [by $\curlywedge$ introduction, with the case 15], so $P(Y)$ [by $\curlyvee$ introduction].
>
> > 17 **Any** $V'.$
> >
> > > 18 **Suppose** $P(V').$
> > >
> > > > 19 **Case** $Q \curlywedge V' \doteq X.$
> > > >
> > > > 20 $\sharp$ [by $\curlywedge$ elimination on the case 19, then $\Rightarrow$ elimination, from the case 15].
> > > >
> > > > 21 $V' \doteq Y$ [by $\sharp$ elimination, from above].
> > >
> > > > 22 **Case** $\sim\negthinspace Q \curlywedge V' \doteq Y.$
> > > >
> > > > 23 $V' \doteq Y$ [by $\curlywedge$ elimination, from the case 22].
> > >
> > > 24 $V' \doteq Y$ [by $\curlyvee$ elimination on the supposition 18, which ends 19 and 22].
> >
> > 25 $P(V') \Rightarrow V' \doteq Y$ [by $\Rightarrow$ introduction, which ends 18].
>
> 26 $\bigwedge V'\ (P(V') \Rightarrow V' \doteq Y)$ [by $\bigwedge$ introduction, which ends 17].
>
> 27 $P(Y) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq Y)$ [by $\curlywedge$ introduction, from 16 and 26].
>
> 28 $\bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $Y$ for $V,$ from above and the introduction of $Y$].

29 $\bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\curlyvee$ elimination on the supposition of the proof, which ends 1 and 15].

30 $Q \curlyvee \sim\negthinspace Q \Rightarrow \bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

31 $\bigwedge X\ \bigwedge Y\ (Q \curlyvee \sim\negthinspace Q \Rightarrow \bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V)))$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $Y$]. ∎

### 1.3 Letters

The following table contains the schematic letters of this document. They can also have subscripts and primes:

| Schematic letters | Range over |
|---|---|
| $j, k$ | numbers |
| $L, M, N, \rho, \sigma, \tau$ | tuples |
| $U, V, W, X, Y, Z$ | numbers, signs and tuples |
| $P, H$ | statements about one or more numbers, signs and tuples |
| $A, B, C, D, E, G, J, R$ and $b, c, d$ | mappings |

$Q$ stands for statements in §1 to §3, and for a mapping in §4. $M_\tau$ (§4.3) is a mapping, although $M$ stands for
tuples.

As in §1.1.1.4, universal quantifiers at the very left of a *given* or a fact are omitted. $P \curlywedge Q \curlywedge R$
stands for $(P \curlywedge Q) \curlywedge R$ if $P,$ $Q$ and $R$ are statements, and likewise for $\curlyvee.$

## 2. Recursion on numbers

### 2.1 What is to be defined

We want to define a mapping $D$ with two arguments, a number $k$ and any $Y,$ by recursion on $k.$ $Y$ is called the second
argument.

**Notation for the whole of §2.** $A_0,$ $b$ and $B$ stand for mappings that have already been defined. They stay the same in
the whole of §2, and the notations of §2.2 depend on them. Only in the example below and at the end of §2.5, particular
mappings are chosen for them. Their values are used as follows:

- $A_0(Y)$ is the intended value of $D(0, Y).$
- $b(k, Y)$ is the second argument of the value that is used for $D(k\texttt{+1}, Y).$ So this value is $D(k, b(k, Y)).$
- $B(k, Y, V)$ is the intended value of $D(k\texttt{+1}, Y)$ if $V \doteq D(k, b(k, Y)).$

As mappings, they have a value for every number $k$ and all $Y$ and $V,$ also where this value is not needed for $D.$

So $D$ shall fulfill the following equations:

1. $D(0, Y) \doteq A_0(Y).$
2. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$

These equations are not a definition of $D,$ because $D$ stands on both sides. The idea is to write the calculation of a
value down in a tuple.

**Example.** Let $A_0(Y)$ be $0,$ and let $b(k, Y)$ be $Y.$ Let $B(k, Y, V)$ be $V\texttt{+1}\texttt{+1}$ if $V$ is a number,
and $0$ otherwise. The second case is needed only because $V\texttt{+1}$ has no meaning if $V$ is not a number. It does not
occur in the calculation of $D,$ because all values of $D$ are numbers. So $D(k\texttt{+1}, Y)$ is $D(k, Y),$ increased by 2.
The calculation of $D(2, 0)$ is the following tuple of triples:

$$((2, 0, 4),\ (1, 0, 2),\ (0, 0, 0))$$

A triple $(k, Y, V)$ says that $V \doteq D(k, Y).$ For each triple in the tuple, the triple that is
needed for it is in the tuple too: for $(2, 0, 4),$ this is $(1, 0, 2),$ and for $(1, 0, 2),$ it is $(0, 0, 0).$
$(0, 0, 0)$ needs none. Such a tuple is called a *record*.

### 2.2 Definitions

The mark $\mathrm N$ in the following notations stands for *numbers*. In §3, there are similar notations for tuples, with
$\mathrm T.$

**The mappings are fixed.** The following notations depend on the mappings $A_0,$ $b$ and $B$ of §2.1, although these are not
written in them. With other mappings, other tuples are records. R3 to R6 hold for any mappings $A_0,$ $b$ and $B,$ but within
each fact and its proof, these are always the same three mappings.

**Steps.** $\mathrm{Step_N}(\tau; W, Y, V)$ says that $V$ is obtained as the equations require, if the value that they use is taken from
a triple in $\tau.$ It has one part for each of the two forms of a number, $0$ and $k\texttt{+1}$:

- $\mathrm{Step^1_N}(\tau; W, Y, V)$ stands for: $W \doteq 0 \curlywedge V \doteq A_0(Y).$
- $\mathrm{Step^2_N}(\tau; W, Y, V)$ stands for: $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \tau \curlywedge V \doteq B(k, Y, V_1)).$
- $\mathrm{Step_N}(\tau; W, Y, V)$ stands for: $\mathrm{Step^1_N}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_N}(\tau; W, Y, V).$

Here, $W$ can be anything, because a triple in $\tau$ can begin with anything. But if $W$ is not a number, then
$\mathrm{Step_N}(\tau; W, Y, V)$ is not true, because $0$ and $k\texttt{+1}$ are numbers [N1].

**Records.** A tuple $\tau$ is called a ***record for numbers*** if
$\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step_N}(\tau; W, Y, V)).$ $\mathrm{Rec_N}(\tau)$ stands for this statement.
A record can have components that are not triples. Nothing is said about them, and they do no harm.

**Values.** $\mathrm{Val_N}(W, Y, V)$ says that some record for the fixed $A_0,$ $b$ and $B$ contains the triple $(W, Y, V).$ It stands for:
$\bigvee\tau\ (\mathrm{Rec_N}(\tau) \curlywedge (W, Y, V) \in \tau).$

**How** $D$ **is obtained from this.** For every triple in a record, the value is obtained as the equations of §2.1 require,
from $A_0$ or from another triple in the record. So $\mathrm{Val_N}(k, Y, V)$ says that the calculation for $k$ and $Y,$ with the fixed
$A_0,$ $b$ and $B,$ can lead to $V.$ This statement does not contain $D.$ So it can be used to define $D$: we want $D$ to be the mapping of
$\mathrm{Val_N}$ (§1.2), which assigns to $k$ and $Y$ the $V$ with $\mathrm{Val_N}(k, Y, V).$ Two things have to be proved for this:

1. For the fixed $A_0,$ $b$ and $B,$ $\mathrm{Val_N}(k, Y, V)$ is *functional*: for every number $k$ and every $Y,$ there is exactly one $V$ with $\mathrm{Val_N}(k, Y, V).$ This is proved in §2.4. It is needed because only a *functional* statement has a mapping.
2. The mapping of $\mathrm{Val_N}$ fulfills the equations of §2.1, which contain the same $A_0,$ $b$ and $B.$ This is proved in §2.5.

In the first point, it matters that $A_0,$ $b$ and $B$ are fixed. Otherwise, there would be more than one $V$: for any $V,$ there is
a mapping $A_0$ with $A_0(Y) \doteq V,$ and with this $A_0,$ we have $\mathrm{Val_N}(0, Y, V),$ for $\tau \doteq ((0, Y, V)).$

### 2.3 Facts about records

R3 says that a step remains possible if the tuple gets more components. R4 says how records are obtained, and that $\mathrm{Val_N}$ can
be described by steps.

**R3 (for numbers, a step remains possible in a larger tuple).**
$\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau) \Rightarrow (\mathrm{Step_N}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_N}(\tau; W, Y, V)).$

*Approach.* A step uses at most one triple of $\sigma,$ and this triple is also in $\tau.$ So the same step is possible in $\tau.$

*Proof.* Let $W,$ $Y$ and $V$ be anything, and $\sigma$ and $\tau$ any tuples. Suppose that
$\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau).$ Suppose that $\mathrm{Step_N}(\sigma; W, Y, V).$

1 $\mathrm{Step^1_N}(\sigma; W, Y, V) \curlyvee \mathrm{Step^2_N}(\sigma; W, Y, V)$ [definition of $\mathrm{Step_N},$ from the second supposition of the proof].

> 2 **Case** $\mathrm{Step^1_N}(\sigma; W, Y, V).$
>
> 3 $W \doteq 0 \curlywedge V \doteq A_0(Y)$ [definition of $\mathrm{Step^1_N},$ from the case 2].
>
> 4 $\mathrm{Step^1_N}(\tau; W, Y, V)$ [definition of $\mathrm{Step^1_N},$ from above].
>
> 5 $\mathrm{Step^1_N}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_N}(\tau; W, Y, V)$ [by $\curlyvee$ introduction, from above].

> 6 **Case** $\mathrm{Step^2_N}(\sigma; W, Y, V).$
>
> 7 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step^2_N},$ from the case 6].
>
> > 8 **Some** $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1).$
> >
> > 9 $(k, b(k, Y), V_1) \in \sigma \Rightarrow (k, b(k, Y), V_1) \in \tau$ [by $\bigwedge$ elimination, with $(k, b(k, Y), V_1)$ for $U,$ from the first supposition of the proof].
> >
> > 10 $(k, b(k, Y), V_1) \in \tau$ [by $\curlywedge$ elimination on the choice in 8, then $\Rightarrow$ elimination, from 9].
> >
> > 11 $W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \tau \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 8, then $\curlywedge$ introduction, twice, from 10].
> >
> > 12 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \tau \curlywedge V \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, twice, from above].
> >
> > 13 $\mathrm{Step^2_N}(\tau; W, Y, V)$ [definition of $\mathrm{Step^2_N},$ from above].
> >
> > 14 $\mathrm{Step^1_N}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_N}(\tau; W, Y, V)$ [by $\curlyvee$ introduction, from above].
>
> 15 $\mathrm{Step^1_N}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_N}(\tau; W, Y, V)$ [by $\bigvee$ elimination on 7, twice, which ends 8. The letters $k$ and $V_1$ are not free in this statement].

16 $\mathrm{Step^1_N}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_N}(\tau; W, Y, V)$ [by $\curlyvee$ elimination on 1, which ends 2 and 6].

17 $\mathrm{Step_N}(\tau; W, Y, V)$ [definition of $\mathrm{Step_N},$ from above].

18 $\mathrm{Step_N}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_N}(\tau; W, Y, V)$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

19 $\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau) \Rightarrow (\mathrm{Step_N}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_N}(\tau; W, Y, V))$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

20 This holds for all $W,$ $Y$ and $V,$ and all tuples $\sigma$ and $\tau$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y,$ $V,$ $\sigma$ and $\tau$]. ∎

---

**R4 (how records for numbers are obtained).**

1. *The empty tuple is a record:* $\mathrm{Rec_N}(\varepsilon).$
2. *A record can be extended by a possible step:* $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec_N}((W, Y, V) :: \sigma).$
3. *A value is what a step from a record gives:* $\mathrm{Val_N}(W, Y, V) \Leftrightarrow \bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V)).$

*Approach.* The definition of a record speaks only about components, and $\varepsilon$ has none.

*Proof of part 1.*

> 1 **Any** $W,$ $Y$ and $V.$
>
> > 2 **Suppose** $(W, Y, V) \in \varepsilon.$
> >
> > 3 $\sim\negthinspace ((W, Y, V) \in \varepsilon)$ [T6, part 1].
> >
> > 4 $\sharp$ [by $\Rightarrow$ elimination, from 3 and the supposition 2].
> >
> > 5 $\mathrm{Step_N}(\varepsilon; W, Y, V)$ [by $\sharp$ elimination, from above].
>
> 6 $(W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step_N}(\varepsilon; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 2].

7 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step_N}(\varepsilon; W, Y, V))$ [by $\bigwedge$ introduction, which ends 1].

8 $\mathrm{Rec_N}(\varepsilon)$ [definition of $\mathrm{Rec_N},$ from above]. ∎

*Approach.* A triple in the longer tuple is either the new one, whose step is supposed, or one from $\sigma,$ whose step is
possible because $\sigma$ is a record. R3 carries both steps over to the longer tuple.

*Proof of part 2.* Let $W,$ $Y$ and $V$ be anything, and $\sigma$ any tuple. Let $\tau$ be $(W, Y, V) :: \sigma.$
Suppose that $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V).$

1 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \sigma \Rightarrow \mathrm{Step_N}(\sigma; W', Y', V'))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec_N}$].

> 2 **Any** $U.$
>
> > 3 **Suppose** $U \in \sigma.$
> >
> > 4 $U \doteq (W, Y, V) \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from above].
> >
> > 5 $U \in \tau$ [T6, part 2, from right to left, from above].
>
> 6 $U \in \sigma \Rightarrow U \in \tau$ [by $\Rightarrow$ introduction, which ends 3].

7 $\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau)$ [by $\bigwedge$ introduction, which ends 2].

> 8 **Any** $W',$ $Y'$ and $V'.$
>
> > 9 **Suppose** $(W', Y', V') \in \tau.$
> >
> > 10 $(W', Y', V') \doteq (W, Y, V) \curlyvee (W', Y', V') \in \sigma$ [T6, part 2, from left to right, from above].
> >
> > > 11 **Case** $(W', Y', V') \doteq (W, Y, V).$
> > >
> > > 12 $W' \doteq W \curlywedge Y' \doteq Y \curlywedge V' \doteq V$ [C7, part 3, from the case 11].
> > >
> > > 13 $\mathrm{Step_N}(\sigma; W', Y', V')$ [by $\curlywedge$ elimination on the supposition of the proof and on 12, then equality].
> >
> > > 14 **Case** $(W', Y', V') \in \sigma.$
> > >
> > > 15 $(W', Y', V') \in \sigma \Rightarrow \mathrm{Step_N}(\sigma; W', Y', V')$ [by $\bigwedge$ elimination, from 1].
> > >
> > > 16 $\mathrm{Step_N}(\sigma; W', Y', V')$ [by $\Rightarrow$ elimination, from 15 and the case 14].
> >
> > 17 $\mathrm{Step_N}(\sigma; W', Y', V')$ [by $\curlyvee$ elimination on 10, which ends 11 and 14].
> >
> > 18 $\mathrm{Step_N}(\sigma; W', Y', V') \Rightarrow \mathrm{Step_N}(\tau; W', Y', V')$ [R3, from 7].
> >
> > 19 $\mathrm{Step_N}(\tau; W', Y', V')$ [by $\Rightarrow$ elimination, from 18 and 17].
>
> 20 $(W', Y', V') \in \tau \Rightarrow \mathrm{Step_N}(\tau; W', Y', V')$ [by $\Rightarrow$ introduction, which ends 9].

21 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \tau \Rightarrow \mathrm{Step_N}(\tau; W', Y', V'))$ [by $\bigwedge$ introduction, which ends 8].

22 $\mathrm{Rec_N}(\tau)$ [definition of $\mathrm{Rec_N},$ from above].

23 $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec_N}((W, Y, V) :: \sigma)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

24 This holds for all $W,$ $Y$ and $V,$ and every tuple $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y,$ $V$ and $\sigma$]. ∎

*Approach.* From left to right, a triple in a record has a possible step, by the definition of a record. From right to left,
the triple is put in front of the record, and the result is a record by part 2.

*Proof of part 3.* Let $W,$ $Y$ and $V$ be anything.

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_N}(W, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge (W, Y, V) \in \sigma)$ [definition of $\mathrm{Val_N},$ from above].
>
> > 4 **Some** $\sigma$ such that $\mathrm{Rec_N}(\sigma) \curlywedge (W, Y, V) \in \sigma.$
> >
> > 5 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \sigma \Rightarrow \mathrm{Step_N}(\sigma; W', Y', V'))$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Rec_N}$].
> >
> > 6 $(W, Y, V) \in \sigma \Rightarrow \mathrm{Step_N}(\sigma; W, Y, V)$ [by $\bigwedge$ elimination, with $W$ for $W',$ $Y$ for $Y'$ and $V$ for $V',$ from above].
> >
> > 7 $\mathrm{Step_N}(\sigma; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then $\Rightarrow$ elimination, from 6].
> >
> > 8 $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then $\curlywedge$ introduction, from 7].
> >
> > 9 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, from above].
>
> 10 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3, which ends 4. The letter $\sigma$ is not free in this statement].

11 $\mathrm{Val_N}(W, Y, V) \Rightarrow \bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V))$ [by $\Rightarrow$ introduction, which ends 2].

12 *From right to left.*

> 13 **Suppose** $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V)).$
>
> > 14 **Some** $\sigma$ such that $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V).$
> >
> > 15 $\mathrm{Rec_N}((W, Y, V) :: \sigma)$ [R4, part 2, from the choice in 14].
> >
> > 16 $(W, Y, V) \doteq (W, Y, V)$ [equality].
> >
> > 17 $(W, Y, V) \doteq (W, Y, V) \curlyvee (W, Y, V) \in \sigma$ [by $\curlyvee$ introduction, from above].
> >
> > 18 $(W, Y, V) \in (W, Y, V) :: \sigma$ [T6, part 2, from right to left, from above].
> >
> > 19 $\mathrm{Rec_N}((W, Y, V) :: \sigma) \curlywedge (W, Y, V) \in (W, Y, V) :: \sigma$ [by $\curlywedge$ introduction, from 15 and 18].
> >
> > 20 $\bigvee\tau\ (\mathrm{Rec_N}(\tau) \curlywedge (W, Y, V) \in \tau)$ [by $\bigvee$ introduction, with $(W, Y, V) :: \sigma$ for $\tau,$ from above and the introduction of $W,$ $Y$ and $V$].
> >
> > 21 $\mathrm{Val_N}(W, Y, V)$ [definition of $\mathrm{Val_N},$ from above].
>
> 22 $\mathrm{Val_N}(W, Y, V)$ [by $\bigvee$ elimination on the supposition 13, which ends 14. The letter $\sigma$ is not free in this statement].

23 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V)) \Rightarrow \mathrm{Val_N}(W, Y, V)$ [by $\Rightarrow$ introduction, which ends 13].

24 $\mathrm{Val_N}(W, Y, V) \Leftrightarrow \bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V))$ [by $\curlywedge$ introduction, from 11 and 23].

25 This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y$ and $V$]. ∎

### 2.4 Exactly one value

R5 says that $\mathrm{Val_N}$ fulfills the equations of §2.1, written as statements about $V.$ R6 says that with the fixed $A_0,$ $b$ and $B,$
for every number $k$ and every $Y,$ there is exactly one $V$ with $\mathrm{Val_N}(k, Y, V).$ So $\mathrm{Val_N}$ is *functional*, as needed for the
definition of $D.$

**R5** ($\mathrm{Val_N}$ **fulfills the equations of recursion**).

1. $\mathrm{Val_N}(0, Y, V) \Leftrightarrow V \doteq A_0(Y).$
2. $\mathrm{Val_N}(k\texttt{+1}, Y, V) \Leftrightarrow \bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$

*Approach.* By R4, part 3, a value is what a step from a record gives. For $0,$ only the first form of a step is possible (N4),
and it gives $A_0(Y).$ It needs no triple, so the record $\varepsilon$ is enough for the other direction.

*Proof of part 1.* Let $Y$ and $V$ be anything.

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_N}(0, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; 0, Y, V))$ [R4, part 3, from left to right, from above].
>
> > 4 **Some** $\sigma$ such that $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; 0, Y, V).$
> >
> > 5 $\mathrm{Step^1_N}(\sigma; 0, Y, V) \curlyvee \mathrm{Step^2_N}(\sigma; 0, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Step_N}$].
> >
> > > 6 **Case** $\mathrm{Step^1_N}(\sigma; 0, Y, V).$
> > >
> > > 7 $0 \doteq 0 \curlywedge V \doteq A_0(Y)$ [definition of $\mathrm{Step^1_N},$ from the case 6].
> > >
> > > 8 $V \doteq A_0(Y)$ [by $\curlywedge$ elimination, from above].
> >
> > > 9 **Case** $\mathrm{Step^2_N}(\sigma; 0, Y, V).$
> > >
> > > 10 $\bigvee k\ \bigvee V_1\ (0 \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step^2_N},$ from the case 9].
> > >
> > > > 11 **Some** $k$ and $V_1$ such that $0 \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1).$
> > > >
> > > > 12 $k\texttt{+1} \mathrel{\sim\doteq} 0$ [N4].
> > > >
> > > > 13 $0 \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 1, from above].
> > > >
> > > > 14 $\sharp$ [by $\curlywedge$ elimination on the choice in 11, then $\Rightarrow$ elimination, from 13].
> > > >
> > > > 15 $V \doteq A_0(Y)$ [by $\sharp$ elimination, from above].
> > >
> > > 16 $V \doteq A_0(Y)$ [by $\bigvee$ elimination on 10, twice, which ends 11. The letters $k$ and $V_1$ are not free in this statement].
> >
> > 17 $V \doteq A_0(Y)$ [by $\curlyvee$ elimination on 5, which ends 6 and 9].
>
> 18 $V \doteq A_0(Y)$ [by $\bigvee$ elimination on 3, which ends 4. The letter $\sigma$ is not free in this statement].

19 $\mathrm{Val_N}(0, Y, V) \Rightarrow V \doteq A_0(Y)$ [by $\Rightarrow$ introduction, which ends 2].

20 *From right to left.*

> 21 **Suppose** $V \doteq A_0(Y).$
>
> 22 $0 \doteq 0$ [equality].
>
> 23 $0 \doteq 0 \curlywedge V \doteq A_0(Y)$ [by $\curlywedge$ introduction, from 22 and the supposition 21].
>
> 24 $\mathrm{Step^1_N}(\varepsilon; 0, Y, V)$ [definition of $\mathrm{Step^1_N},$ from above].
>
> 25 $\mathrm{Step^1_N}(\varepsilon; 0, Y, V) \curlyvee \mathrm{Step^2_N}(\varepsilon; 0, Y, V)$ [by $\curlyvee$ introduction, from above].
>
> 26 $\mathrm{Step_N}(\varepsilon; 0, Y, V)$ [definition of $\mathrm{Step_N},$ from above].
>
> 27 $\mathrm{Rec_N}(\varepsilon)$ [R4, part 1].
>
> 28 $\mathrm{Rec_N}(\varepsilon) \curlywedge \mathrm{Step_N}(\varepsilon; 0, Y, V)$ [by $\curlywedge$ introduction, from 27 and 26].
>
> 29 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; 0, Y, V))$ [by $\bigvee$ introduction, with $\varepsilon$ for $\sigma,$ from above].
>
> 30 $\mathrm{Val_N}(0, Y, V)$ [R4, part 3, from right to left, from above].

31 $V \doteq A_0(Y) \Rightarrow \mathrm{Val_N}(0, Y, V)$ [by $\Rightarrow$ introduction, which ends 21].

32 $\mathrm{Val_N}(0, Y, V) \Leftrightarrow V \doteq A_0(Y)$ [by $\curlywedge$ introduction, from 19 and 31].

33 This holds for all $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $V$]. ∎

*Approach.* By R4, part 3, a value is what a step from a record gives. For $k\texttt{+1},$ only the second form of a step is
possible (N4), and the number before $k\texttt{+1}$ is $k$ (N5). So the step uses a triple for $k$ and $b(k, Y)$ in the record,
and such a triple contains a value. For the other direction, the same record is used.

*Proof of part 2.* Let $k$ be any number, and let $Y$ and $V$ be anything. Let $Q(V)$ be the right side:
$\bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_N}(k\texttt{+1}, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V))$ [R4, part 3, from left to right, from above].
>
> > 4 **Some** $\sigma$ such that $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V).$
> >
> > 5 $\mathrm{Step^1_N}(\sigma; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step^2_N}(\sigma; k\texttt{+1}, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Step_N}$].
> >
> > > 6 **Case** $\mathrm{Step^1_N}(\sigma; k\texttt{+1}, Y, V).$
> > >
> > > 7 $k\texttt{+1} \doteq 0 \curlywedge V \doteq A_0(Y)$ [definition of $\mathrm{Step^1_N},$ from the case 6].
> > >
> > > 8 $k\texttt{+1} \mathrel{\sim\doteq} 0$ [N4].
> > >
> > > 9 $\sharp$ [by $\curlywedge$ elimination on 7, then $\Rightarrow$ elimination, from 8].
> > >
> > > 10 $Q(V)$ [by $\sharp$ elimination, from above].
> >
> > > 11 **Case** $\mathrm{Step^2_N}(\sigma; k\texttt{+1}, Y, V).$
> > >
> > > 12 $\bigvee j\ \bigvee V_1\ (k\texttt{+1} \doteq j\texttt{+1} \curlywedge (j, b(j, Y), V_1) \in \sigma \curlywedge V \doteq B(j, Y, V_1))$ [definition of $\mathrm{Step^2_N},$ from the case 11].
> > >
> > > > 13 **Some** $j$ and $V_1$ such that $k\texttt{+1} \doteq j\texttt{+1} \curlywedge (j, b(j, Y), V_1) \in \sigma \curlywedge V \doteq B(j, Y, V_1).$
> > > >
> > > > 14 $k \doteq j$ [by $\curlywedge$ elimination on the choice in 13, then N5].
> > > >
> > > > 15 $(k, b(k, Y), V_1) \in \sigma$ [by $\curlywedge$ elimination on the choice in 13, then equality, from 14].
> > > >
> > > > 16 $\mathrm{Rec_N}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma$ [by $\curlywedge$ elimination on the choice in 4, then $\curlywedge$ introduction, from 15].
> > > >
> > > > 17 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma)$ [by $\bigvee$ introduction, from above].
> > > >
> > > > 18 $\mathrm{Val_N}(k, b(k, Y), V_1)$ [definition of $\mathrm{Val_N},$ from above].
> > > >
> > > > 19 $V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 13, then equality, from 14].
> > > >
> > > > 20 $\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ introduction, from 18 and 19].
> > > >
> > > > 21 $Q(V)$ [by $\bigvee$ introduction, from above].
> > >
> > > 22 $Q(V)$ [by $\bigvee$ elimination on 12, twice, which ends 13. The letters $j$ and $V_1$ are not free in this statement].
> >
> > 23 $Q(V)$ [by $\curlyvee$ elimination on 5, which ends 6 and 11].
>
> 24 $Q(V)$ [by $\bigvee$ elimination on 3, which ends 4. The letter $\sigma$ is not free in this statement].

25 $\mathrm{Val_N}(k\texttt{+1}, Y, V) \Rightarrow Q(V)$ [by $\Rightarrow$ introduction, which ends 2].

26 *From right to left.*

> 27 **Suppose** $Q(V),$ that is, $\bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
>
> > 28 **Some** $V_1$ such that $\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
> >
> > 29 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma)$ [by $\curlywedge$ elimination on the choice in 28, then definition of $\mathrm{Val_N}$].
> >
> > > 30 **Some** $\sigma$ such that $\mathrm{Rec_N}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma.$
> > >
> > > 31 $k\texttt{+1} \doteq k\texttt{+1}$ [equality].
> > >
> > > 32 $k\texttt{+1} \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 28 and on the choice in 30, then $\curlywedge$ introduction, twice, from 31].
> > >
> > > 33 $\bigvee j\ \bigvee V_1\ (k\texttt{+1} \doteq j\texttt{+1} \curlywedge (j, b(j, Y), V_1) \in \sigma \curlywedge V \doteq B(j, Y, V_1))$ [by $\bigvee$ introduction, twice, with $k$ for $j,$ from above and the introduction of $k$].
> > >
> > > 34 $\mathrm{Step^2_N}(\sigma; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step^2_N},$ from above].
> > >
> > > 35 $\mathrm{Step^1_N}(\sigma; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step^2_N}(\sigma; k\texttt{+1}, Y, V)$ [by $\curlyvee$ introduction, from above].
> > >
> > > 36 $\mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step_N},$ from above].
> > >
> > > 37 $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V)$ [by $\curlywedge$ elimination on the choice in 30, then $\curlywedge$ introduction, from 36].
> > >
> > > 38 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V))$ [by $\bigvee$ introduction, from above].
> > >
> > > 39 $\mathrm{Val_N}(k\texttt{+1}, Y, V)$ [R4, part 3, from right to left, from above].
> >
> > 40 $\mathrm{Val_N}(k\texttt{+1}, Y, V)$ [by $\bigvee$ elimination on 29, which ends 30. The letter $\sigma$ is not free in this statement].
>
> 41 $\mathrm{Val_N}(k\texttt{+1}, Y, V)$ [by $\bigvee$ elimination on the supposition 27, which ends 28. The letter $V_1$ is not free in this statement].

42 $Q(V) \Rightarrow \mathrm{Val_N}(k\texttt{+1}, Y, V)$ [by $\Rightarrow$ introduction, which ends 27].

43 $\mathrm{Val_N}(k\texttt{+1}, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 25 and 42].

44 This holds for every number $k,$ and for all $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $k,$ $Y$ and $V$]. ∎

---

**R6** (**for all** $k$ **and** $Y,$ **there is exactly one value**). $\bigvee V\ (\mathrm{Val_N}(k, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k, Y, V') \Rightarrow V' \doteq V)).$

*Approach.* Induction on $k,$ for all $Y$ at once. By the induction hypothesis, there is exactly one value for $k$ and
$b(k, Y).$ R5, part 2, makes a value for $k\texttt{+1}$ and $Y$ from it, and shows that there is no other.

*Proof.* By N2, where $H(k)$ is: $\bigwedge Y\ \bigvee V\ (\mathrm{Val_N}(k, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k, Y, V') \Rightarrow V' \doteq V)).$

1 *Base.*

> 2 **Any** $Y.$
>
> 3 $\mathrm{Val_N}(0, Y, A_0(Y)) \Leftrightarrow A_0(Y) \doteq A_0(Y)$ [R5, part 1, with $A_0(Y)$ for $V$].
>
> 4 $A_0(Y) \doteq A_0(Y)$ [equality].
>
> 5 $\mathrm{Val_N}(0, Y, A_0(Y))$ [by $\curlywedge$ elimination on 3, then $\Rightarrow$ elimination, from 4].
>
> > 6 **Any** $V'.$
> >
> > 7 $\mathrm{Val_N}(0, Y, V') \Leftrightarrow V' \doteq A_0(Y)$ [R5, part 1, with $V'$ for $V$].
> >
> > 8 $\mathrm{Val_N}(0, Y, V') \Rightarrow V' \doteq A_0(Y)$ [by $\curlywedge$ elimination, from above].
>
> 9 $\bigwedge V'\ (\mathrm{Val_N}(0, Y, V') \Rightarrow V' \doteq A_0(Y))$ [by $\bigwedge$ introduction, which ends 6].
>
> 10 $\mathrm{Val_N}(0, Y, A_0(Y)) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(0, Y, V') \Rightarrow V' \doteq A_0(Y))$ [by $\curlywedge$ introduction, from 5 and 9].
>
> 11 $\bigvee V\ (\mathrm{Val_N}(0, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(0, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $A_0(Y)$ for $V,$ from above].

12 $H(0)$ [by $\bigwedge$ introduction, which ends 2].

13 *Step.*

> 14 **Any** number $k.$
>
> > 15 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > > 16 **Any** $Y.$
> > >
> > > 17 $\bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k, b(k, Y), V') \Rightarrow V' \doteq V_1))$ [by $\bigwedge$ elimination, with $b(k, Y)$ for $Y,$ from the supposition 15].
> > >
> > > > 18 **Some** $V_1$ such that $\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k, b(k, Y), V') \Rightarrow V' \doteq V_1).$
> > > >
> > > > 19 *The value.*
> > > >
> > > > 20 $B(k, Y, V_1) \doteq B(k, Y, V_1)$ [equality].
> > > >
> > > > 21 $\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge B(k, Y, V_1) \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 18, then $\curlywedge$ introduction, from 20].
> > > >
> > > > 22 $\bigvee V_2\ (\mathrm{Val_N}(k, b(k, Y), V_2) \curlywedge B(k, Y, V_1) \doteq B(k, Y, V_2))$ [by $\bigvee$ introduction, with $V_1$ for $V_2,$ from above].
> > > >
> > > > 23 $\mathrm{Val_N}(k\texttt{+1}, Y, B(k, Y, V_1))$ [R5, part 2, from right to left, from above].
> > > >
> > > > 24 *No other value.*
> > > >
> > > > > 25 **Any** $V'.$
> > > > >
> > > > > > 26 **Suppose** $\mathrm{Val_N}(k\texttt{+1}, Y, V').$
> > > > > >
> > > > > > 27 $\bigvee V_2\ (\mathrm{Val_N}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2))$ [R5, part 2, from left to right, from above].
> > > > > >
> > > > > > > 28 **Some** $V_2$ such that $\mathrm{Val_N}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2).$
> > > > > > >
> > > > > > > 29 $\mathrm{Val_N}(k, b(k, Y), V_2) \Rightarrow V_2 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 18, then $\bigwedge$ elimination, with $V_2$ for $V'$].
> > > > > > >
> > > > > > > 30 $V_2 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 28, then $\Rightarrow$ elimination, from 29].
> > > > > > >
> > > > > > > 31 $V' \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 28, then equality, from 30].
> > > > > >
> > > > > > 32 $V' \doteq B(k, Y, V_1)$ [by $\bigvee$ elimination on 27, which ends 28. The letter $V_2$ is not free in this statement].
> > > > >
> > > > > 33 $\mathrm{Val_N}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1)$ [by $\Rightarrow$ introduction, which ends 26].
> > > >
> > > > 34 $\bigwedge V'\ (\mathrm{Val_N}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1))$ [by $\bigwedge$ introduction, which ends 25].
> > > >
> > > > 35 $\mathrm{Val_N}(k\texttt{+1}, Y, B(k, Y, V_1)) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1))$ [by $\curlywedge$ introduction, from 23 and 34].
> > > >
> > > > 36 $\bigvee V\ (\mathrm{Val_N}(k\texttt{+1}, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $B(k, Y, V_1)$ for $V,$ from above].
> > >
> > > 37 $\bigvee V\ (\mathrm{Val_N}(k\texttt{+1}, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 17, which ends 18. The letter $V_1$ is not free in this statement].
> >
> > 38 $H(k\texttt{+1})$ [by $\bigwedge$ introduction, which ends 16].
>
> 39 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 15].

40 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 14].

41 $\bigwedge k\ H(k)$ [N2, from 12 and 40]. ∎

### 2.5 The result

**R7 (recursion on numbers: there is a mapping that fulfills the equations).** Let $A_0,$ $B$ and $b$ be mappings, with the values $A_0(Y),$ $B(k, Y, V)$ and $b(k, Y).$ Then
$D(k, Y)$ can be defined for every number $k$ and every $Y$ so that:

1. $D(0, Y) \doteq A_0(Y).$
2. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$

By R6, $\mathrm{Val_N}(k, Y, V)$ is *functional*. $D$ is the mapping of $\mathrm{Val_N}.$ So the following two statements are cited as
*definition of* $D$: $\mathrm{Val_N}(k, Y, D(k, Y)),$ and $\mathrm{Val_N}(k, Y, V) \Rightarrow V \doteq D(k, Y).$

*Approach.* $D(0, Y)$ is a value for $0$ and $Y,$ and R5, part 1, says which one.

*Proof of part 1.* Let $Y$ be anything.

1 $\mathrm{Val_N}(0, Y, D(0, Y))$ [definition of $D$].

2 $D(0, Y) \doteq A_0(Y)$ [R5, part 1, from left to right, from above].

3 $\bigwedge Y\ D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, which ends the scope of $Y$]. ∎

*Approach.* By R5, part 2, the right side is a value for $k\texttt{+1}$ and $Y.$ By the definition of $D,$ it is $D(k\texttt{+1}, Y).$

*Proof of part 2.* Let $k$ be any number and $Y$ anything. Let $Z$ be $B(k, Y, D(k, b(k, Y))).$

1 $\mathrm{Val_N}(k, b(k, Y), D(k, b(k, Y)))$ [definition of $D$].

2 $Z \doteq B(k, Y, D(k, b(k, Y)))$ [definition of $Z$].

3 $\mathrm{Val_N}(k, b(k, Y), D(k, b(k, Y))) \curlywedge Z \doteq B(k, Y, D(k, b(k, Y)))$ [by $\curlywedge$ introduction, from 1 and 2].

4 $\bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge Z \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, with $D(k, b(k, Y))$ for $V_1,$ from above and the introduction of $k$ and $Y$].

5 $\mathrm{Val_N}(k\texttt{+1}, Y, Z)$ [R5, part 2, from right to left, from above].

6 $\mathrm{Val_N}(k\texttt{+1}, Y, Z) \Rightarrow Z \doteq D(k\texttt{+1}, Y)$ [definition of $D$].

7 $Z \doteq D(k\texttt{+1}, Y)$ [by $\Rightarrow$ elimination, from 6 and 5].

8 $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [equality, from 7 and 2].

9 $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [by $\bigwedge$ introduction, which ends the scope of $k$ and $Y$]. ∎

---

R7 gives N3, for the case that $D(k\texttt{+1}, Y)$ uses *one* value $D(k, Z).$ The case of several values follows in §4.

**Without a second argument.** Let $E$ be a mapping. We want to define $G(k)$ for every number $k$ so that
$G(0) \doteq X$ and $G(k\texttt{+1}) \doteq E(k, G(k)).$ Let $A_0(Y)$ be $X,$ let $B(k, Y, V)$ be $E(k, V),$ and let $b(k, Y)$ be $0.$
Let $D$ be the mapping that R7 gives for them, and let $G(k)$ be $D(k, 0).$ Then:

- $G(0)$ is $D(0, 0),$ and $D(0, 0) \doteq X$ [R7, part 1].
- $G(k\texttt{+1})$ is $D(k\texttt{+1}, 0),$ and $D(k\texttt{+1}, 0) \doteq E(k, D(k, 0))$ [R7, part 2]. The right side is $E(k, G(k)).$

## 3. Recursion on tuples

### 3.1 What is to be defined

We now want to define a mapping $D$ with two arguments $W$ and $Y,$ by recursion on $W.$ For $X :: L,$ it may use one value for
$X$ and one for $L.$ $X$ can be any number, sign or tuple. So $D(W, Y)$ is defined for everything, and not only for tuples
$W.$ There are two cases: $W$ is $X :: L,$ or it is *simple*.

**Simple things.** $W$ is called ***simple*** if $W\text{ is a number} \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon.$
$\mathrm{Simple}(W)$ stands for this statement.

**Notation for the whole of §3.** $A,$ $c,$ $d$ and $C$ stand for mappings that have already been defined. They stay the same
in the whole of §3, and the notations of §3.3 depend on them. Only in the example below and at the end of §3.6, particular
mappings are chosen for them. Their values are used as follows:

- $A(W, Y)$ is the intended value of $D(W, Y)$ for a *simple* $W.$
- $c(X, L, Y)$ and $d(X, L, Y)$ are the second arguments of the two values that are used for $D(X :: L, Y).$ So these values are $D(X, c(X, L, Y))$ and $D(L, d(X, L, Y)).$
- $C(X, L, Y, V_1, V_2)$ is the intended value of $D(X :: L, Y)$ if $V_1 \doteq D(X, c(X, L, Y))$ and $V_2 \doteq D(L, d(X, L, Y)).$

So $D$ shall fulfill the following equations. In the first one, $W$ is *simple*:

1. $D(W, Y) \doteq A(W, Y).$
2. $D(X :: L, Y) \doteq C(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))).$

**Example.** Let $A(W, Y)$ be $W,$ let $C(X, L, Y, V_1, V_2)$ be the pair $(V_1, V_2),$ and let $c(X, L, Y)$ and $d(X, L, Y)$ be
$Y.$ Then $D(X :: L, Y)$ is the pair $(D(X, Y), D(L, Y)),$ so every $X :: L$ in $W$ is replaced by a pair. The calculation of
$D((0, \lambda), 0)$ is the following tuple of triples:

$$(((0, \lambda), 0, (0, (\lambda, \varepsilon))),\ (0, 0, 0),\ ((\lambda), 0, (\lambda, \varepsilon)),\ (\lambda, 0, \lambda),\ (\varepsilon, 0, \varepsilon))$$

Here, a triple can need *two* others. $(0, \lambda)$ is $0 :: (\lambda),$ so the first triple needs the second and the third
one. $(\lambda)$ is $\lambda :: \varepsilon,$ so the third one needs the fourth and the fifth one. The other three triples
need none.

The proof has the same form as for numbers. What is new is that two records have to be put together for $X :: L,$ one with a
triple for $X,$ and one with a triple for $L$ (R10).

### 3.2 Simple things

R8 is induction for all numbers, signs and tuples together. R9 says that the two cases exclude each other.

**R8 (induction on numbers, signs and tuples together).**
$\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge X\ H(X).$

*Approach.* First, $H(L)$ is proved for every tuple $L$ by T2. Its conditions follow from the supposition, because $\varepsilon$ and
everything that is not a tuple are *simple*. Then everything is a number, a sign or a tuple (G1), and numbers and signs
are *simple*.

*Proof.* Suppose that
$\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)).$

1 *Tuples.*

2 $\varepsilon \doteq \varepsilon$ [equality], so $\varepsilon\text{ is a number} \curlyvee \varepsilon\text{ is a sign} \curlyvee \varepsilon \doteq \varepsilon$ [by $\curlyvee$ introduction], so $\mathrm{Simple}(\varepsilon)$ [definition of $\mathrm{Simple}$].

3 $\mathrm{Simple}(\varepsilon) \Rightarrow H(\varepsilon)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $\varepsilon$ for $W$].

4 $H(\varepsilon)$ [by $\Rightarrow$ elimination, from 3 and 2].

> 5 **Any** $X$ and any tuple $L.$
>
> > 6 **Suppose** $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L).$
> >
> > 7 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X\text{ is a tuple}$ [G1].
> >
> > > 8 **Case** $X$ is a number.
> > >
> > > 9 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ introduction, twice, from the case 8].
> >
> > > 10 **Case** $X$ is a sign.
> > >
> > > 11 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ introduction, twice, from the case 10].
> >
> > > 12 **Case** $X$ is a tuple.
> > >
> > > 13 $\sharp$ [by $\curlywedge$ elimination on the supposition 6, then $\Rightarrow$ elimination, from the case 12].
> > >
> > > 14 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\sharp$ elimination, from above].
> >
> > 15 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ elimination on 7, twice, which ends 8, 10 and 12].
> >
> > 16 $\mathrm{Simple}(X)$ [definition of $\mathrm{Simple},$ from above].
> >
> > 17 $\mathrm{Simple}(X) \Rightarrow H(X)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $X$ for $W$].
> >
> > 18 $H(X)$ [by $\Rightarrow$ elimination, from 17 and 16].
> >
> > 19 $H(X) \curlywedge H(L)$ [by $\curlywedge$ elimination on the supposition 6, then $\curlywedge$ introduction, from above].
> >
> > 20 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination].
> >
> > 21 $H(X :: L)$ [by $\Rightarrow$ elimination, from 20 and 19].
>
> 22 $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].

23 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 5].

> 24 **Any** tuples $M$ and $L.$
>
> 25 $H(M) \curlywedge H(L) \Rightarrow H(M :: L)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $M$ for $X$].

26 $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [by $\bigwedge$ introduction, which ends 24].

27 $\bigwedge L\ H(L)$ [T2, from 4, 23 and 26].

28 *Everything.*

> 29 **Any** $X.$
>
> 30 $\mathrm{Simple}(X) \Rightarrow H(X)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $X$ for $W$].
>
> 31 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X\text{ is a tuple}$ [G1].
>
> > 32 **Case** $X$ is a number.
> >
> > 33 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ introduction, twice, from the case 32], so $\mathrm{Simple}(X)$ [definition of $\mathrm{Simple}$].
> >
> > 34 $H(X)$ [by $\Rightarrow$ elimination, from 30 and 33].
>
> > 35 **Case** $X$ is a sign.
> >
> > 36 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ introduction, twice, from the case 35], so $\mathrm{Simple}(X)$ [definition of $\mathrm{Simple}$].
> >
> > 37 $H(X)$ [by $\Rightarrow$ elimination, from 30 and 36].
>
> > 38 **Case** $X$ is a tuple.
> >
> > 39 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 27 and the case 38].
>
> 40 $H(X)$ [by $\curlyvee$ elimination on 31, twice, which ends 32, 35 and 38].

41 $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, which ends 29].

42 If the supposition of the proof is true, then 41 is true [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**R9** (**nothing simple has the form** $X :: L$). $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L.$

*Approach.* A *simple* $W$ is a number, a sign or $\varepsilon.$ The tuple $X :: L$ is not a number and not a sign (G1), and it is not
$\varepsilon$ (T4).

*Proof.* Let $W$ and $X$ be anything and $L$ any tuple. Suppose that $\mathrm{Simple}(W).$

1 $X :: L$ is a tuple [T1].

2 $W\text{ is a number} \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon$ [definition of $\mathrm{Simple},$ from the supposition of the proof].

> 3 **Case** $W$ is a number.
>
> 4 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a number})$ [G1].
>
> 5 $\sim\negthinspace (X :: L\text{ is a number})$ [by $\Rightarrow$ elimination, from 4 and 1].
>
> 6 $W \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a number, from the case 3 and 5].

> 7 **Case** $W$ is a sign.
>
> 8 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a sign})$ [G1].
>
> 9 $\sim\negthinspace (X :: L\text{ is a sign})$ [by $\Rightarrow$ elimination, from 8 and 1].
>
> 10 $W \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 7 and 9].

> 11 **Case** $W \doteq \varepsilon.$
>
> 12 $X :: L \mathrel{\sim\doteq} \varepsilon$ [T4], so $\varepsilon \mathrel{\sim\doteq} X :: L$ [C8, part 1].
>
> 13 $W \mathrel{\sim\doteq} X :: L$ [equality, from above and the case 11].

14 $W \mathrel{\sim\doteq} X :: L$ [by $\curlyvee$ elimination on 2, twice, which ends 3, 7 and 11].

15 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

16 $\bigwedge W\ \bigwedge X\ \bigwedge L\ (\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $X$ and $L$]. ∎

### 3.3 Definitions

The definitions are those of §2.2, with the two cases for tuples. They depend on the fixed mappings $A,$ $c,$ $d$ and $C$ of §3.1,
as those of §2.2 depend on $A_0,$ $b$ and $B$:

- **Steps**
  - $\mathrm{Step^1_T}(\tau; W, Y, V)$ stands for: $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y).$
  - $\mathrm{Step^2_T}(\tau; W, Y, V)$ stands for: $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \tau \curlywedge (L, d(X, L, Y), V_2) \in \tau \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
  - $\mathrm{Step_T}(\tau; W, Y, V)$ stands for: $\mathrm{Step^1_T}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_T}(\tau; W, Y, V).$
- **Records.** A tuple $\tau$ is called a ***record for tuples*** if $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step_T}(\tau; W, Y, V)).$ $\mathrm{Rec_T}(\tau)$ stands for this statement.
- **Values.** $\mathrm{Val_T}(W, Y, V)$ stands for: $\bigvee\tau\ (\mathrm{Rec_T}(\tau) \curlywedge (W, Y, V) \in \tau).$

### 3.4 Facts about records

R10 puts two tuples into one. Joined tuples (§1.1.3.6) cannot be used for this, because they are defined by recursion. R11
and R12 correspond to R3 and R4. New is R12, part 4, which puts two records together.

**R10 (some tuple has exactly the components of two given tuples).** $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

*Approach.* Induction on $\sigma$ with C4, where $\tau$ stays the same. For $\varepsilon,$ $\tau$ itself is the tuple that is needed.
For $X :: \sigma,$ $X$ is put in front of the tuple that the induction hypothesis gives for $\sigma.$

*Proof.* Let $\tau$ be any tuple. By C4, where $H(\sigma)$ is: $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

1 *Base.*

> 2 **Any** $U.$
>
> > 3 **Suppose** $U \in \tau.$
> >
> > 4 $U \in \varepsilon \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
>
> 5 $U \in \tau \Rightarrow U \in \varepsilon \curlyvee U \in \tau$ [by $\Rightarrow$ introduction, which ends 3].
>
> > 6 **Suppose** $U \in \varepsilon \curlyvee U \in \tau.$
> >
> > > 7 **Case** $U \in \varepsilon.$
> > >
> > > 8 $\sim\negthinspace (U \in \varepsilon)$ [T6, part 1].
> > >
> > > 9 $\sharp$ [by $\Rightarrow$ elimination, from 8 and the case 7].
> > >
> > > 10 $U \in \tau$ [by $\sharp$ elimination, from above].
> >
> > > 11 **Case** $U \in \tau.$
> > >
> > > 12 $U \in \tau$ [Supposition, from the case 11].
> >
> > 13 $U \in \tau$ [by $\curlyvee$ elimination on the supposition 6, which ends 7 and 11].
>
> 14 $U \in \varepsilon \curlyvee U \in \tau \Rightarrow U \in \tau$ [by $\Rightarrow$ introduction, which ends 6].
>
> 15 $U \in \tau \Leftrightarrow U \in \varepsilon \curlyvee U \in \tau$ [by $\curlywedge$ introduction, from 5 and 14].

16 $\bigwedge U\ (U \in \tau \Leftrightarrow U \in \varepsilon \curlyvee U \in \tau)$ [by $\bigwedge$ introduction, which ends 2].

17 $H(\varepsilon)$ [by $\bigvee$ introduction, with $\tau$ for $\rho,$ from above and the introduction of $\tau$].

18 *Step.*

> 19 **Any** $X$ and any tuple $\sigma.$
>
> > 20 **Suppose** $H(\sigma)$ (the induction hypothesis), that is, $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
> >
> > > 21 **Some** $\rho$ such that $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
> > >
> > > > 22 **Any** $U.$
> > > >
> > > > 23 $U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau$ [by $\bigwedge$ elimination, from the choice in 21].
> > > >
> > > > 24 *From left to right.*
> > > >
> > > > > 25 **Suppose** $U \in X :: \rho.$
> > > > >
> > > > > 26 $U \doteq X \curlyvee U \in \rho$ [T6, part 2, from left to right, from above].
> > > > >
> > > > > > 27 **Case** $U \doteq X.$
> > > > > >
> > > > > > 28 $U \doteq X \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from the case 27].
> > > > > >
> > > > > > 29 $U \in X :: \sigma$ [T6, part 2, from right to left, from above].
> > > > > >
> > > > > > 30 $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > > 31 **Case** $U \in \rho.$
> > > > > >
> > > > > > 32 $U \in \sigma \curlyvee U \in \tau$ [by $\curlywedge$ elimination on 23, then $\Rightarrow$ elimination, from the case 31].
> > > > > >
> > > > > > > 33 **Case** $U \in \sigma.$
> > > > > > >
> > > > > > > 34 $U \doteq X \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from the case 33].
> > > > > > >
> > > > > > > 35 $U \in X :: \sigma$ [T6, part 2, from right to left, from above].
> > > > > > >
> > > > > > > 36 $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
> > > > > >
> > > > > > > 37 **Case** $U \in \tau.$
> > > > > > >
> > > > > > > 38 $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from the case 37].
> > > > > >
> > > > > > 39 $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ elimination on 32, which ends 33 and 37].
> > > > >
> > > > > 40 $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ elimination on 26, which ends 27 and 31].
> > > >
> > > > 41 $U \in X :: \rho \Rightarrow U \in X :: \sigma \curlyvee U \in \tau$ [by $\Rightarrow$ introduction, which ends 25].
> > > >
> > > > 42 *From right to left.*
> > > >
> > > > > 43 **Suppose** $U \in X :: \sigma \curlyvee U \in \tau.$
> > > > >
> > > > > > 44 **Case** $U \in X :: \sigma.$
> > > > > >
> > > > > > 45 $U \doteq X \curlyvee U \in \sigma$ [T6, part 2, from left to right, from the case 44].
> > > > > >
> > > > > > > 46 **Case** $U \doteq X.$
> > > > > > >
> > > > > > > 47 $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ introduction, from the case 46].
> > > > > >
> > > > > > > 48 **Case** $U \in \sigma.$
> > > > > > >
> > > > > > > 49 $U \in \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from the case 48].
> > > > > > >
> > > > > > > 50 $U \in \rho$ [by $\curlywedge$ elimination on 23, then $\Rightarrow$ elimination, from 49].
> > > > > > >
> > > > > > > 51 $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ introduction, from above].
> > > > > >
> > > > > > 52 $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ elimination on 45, which ends 46 and 48].
> > > > >
> > > > > > 53 **Case** $U \in \tau.$
> > > > > >
> > > > > > 54 $U \in \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from the case 53].
> > > > > >
> > > > > > 55 $U \in \rho$ [by $\curlywedge$ elimination on 23, then $\Rightarrow$ elimination, from 54].
> > > > > >
> > > > > > 56 $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > 57 $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ elimination on the supposition 43, which ends 44 and 53].
> > > > >
> > > > > 58 $U \in X :: \rho$ [T6, part 2, from right to left, from above].
> > > >
> > > > 59 $U \in X :: \sigma \curlyvee U \in \tau \Rightarrow U \in X :: \rho$ [by $\Rightarrow$ introduction, which ends 43].
> > > >
> > > > 60 $U \in X :: \rho \Leftrightarrow U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlywedge$ introduction, from 41 and 59].
> > >
> > > 61 $\bigwedge U\ (U \in X :: \rho \Leftrightarrow U \in X :: \sigma \curlyvee U \in \tau)$ [by $\bigwedge$ introduction, which ends 22].
> > >
> > > 62 $H(X :: \sigma)$ [by $\bigvee$ introduction, with $X :: \rho$ for $\rho,$ from above].
> >
> > 63 $H(X :: \sigma)$ [by $\bigvee$ elimination on the supposition 20, which ends 21. The letter $\rho$ is not free in this statement].
>
> 64 $H(\sigma) \Rightarrow H(X :: \sigma)$ [by $\Rightarrow$ introduction, which ends 20].

65 $\bigwedge X\ \bigwedge \sigma\ (H(\sigma) \Rightarrow H(X :: \sigma))$ [by $\bigwedge$ introduction, which ends 19].

66 $\bigwedge \sigma\ H(\sigma)$ [C4, from 17 and 65].

67 $\bigwedge \tau\ \bigwedge \sigma\ H(\sigma)$ [by $\bigwedge$ introduction, which ends the scope of $\tau$]. ∎

---

**R11 (for tuples, a step remains possible in a larger tuple).**
$\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau) \Rightarrow (\mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_T}(\tau; W, Y, V)).$

*Approach.* As for R3. A step now uses at most two triples of $\sigma,$ and both are also in $\tau.$

*Proof.* Let $W,$ $Y$ and $V$ be anything, and $\sigma$ and $\tau$ any tuples. Suppose that
$\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau).$ Suppose that $\mathrm{Step_T}(\sigma; W, Y, V).$

1 $\mathrm{Step^1_T}(\sigma; W, Y, V) \curlyvee \mathrm{Step^2_T}(\sigma; W, Y, V)$ [definition of $\mathrm{Step_T},$ from the second supposition of the proof].

> 2 **Case** $\mathrm{Step^1_T}(\sigma; W, Y, V).$
>
> 3 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step^1_T},$ from the case 2].
>
> 4 $\mathrm{Step^1_T}(\tau; W, Y, V)$ [definition of $\mathrm{Step^1_T},$ from above].
>
> 5 $\mathrm{Step^1_T}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_T}(\tau; W, Y, V)$ [by $\curlyvee$ introduction, from above].

> 6 **Case** $\mathrm{Step^2_T}(\sigma; W, Y, V).$
>
> 7 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \sigma \curlywedge (L, d(X, L, Y), V_2) \in \sigma \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step^2_T},$ from the case 6].
>
> > 8 **Some** $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \sigma \curlywedge (L, d(X, L, Y), V_2) \in \sigma \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> >
> > 9 $(X, c(X, L, Y), V_1) \in \sigma \Rightarrow (X, c(X, L, Y), V_1) \in \tau$ [by $\bigwedge$ elimination, with $(X, c(X, L, Y), V_1)$ for $U,$ from the first supposition of the proof].
> >
> > 10 $(X, c(X, L, Y), V_1) \in \tau$ [by $\curlywedge$ elimination on the choice in 8, then $\Rightarrow$ elimination, from 9].
> >
> > 11 $(L, d(X, L, Y), V_2) \in \sigma \Rightarrow (L, d(X, L, Y), V_2) \in \tau$ [by $\bigwedge$ elimination, with $(L, d(X, L, Y), V_2)$ for $U,$ from the first supposition of the proof].
> >
> > 12 $(L, d(X, L, Y), V_2) \in \tau$ [by $\curlywedge$ elimination on the choice in 8, then $\Rightarrow$ elimination, from 11].
> >
> > 13 $W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \tau \curlywedge (L, d(X, L, Y), V_2) \in \tau \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 8, then $\curlywedge$ introduction, three times, from 10 and 12].
> >
> > 14 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \tau \curlywedge (L, d(X, L, Y), V_2) \in \tau \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, from above].
> >
> > 15 $\mathrm{Step^2_T}(\tau; W, Y, V)$ [definition of $\mathrm{Step^2_T},$ from above].
> >
> > 16 $\mathrm{Step^1_T}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_T}(\tau; W, Y, V)$ [by $\curlyvee$ introduction, from above].
>
> 17 $\mathrm{Step^1_T}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_T}(\tau; W, Y, V)$ [by $\bigvee$ elimination on 7, four times, which ends 8. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].

18 $\mathrm{Step^1_T}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_T}(\tau; W, Y, V)$ [by $\curlyvee$ elimination on 1, which ends 2 and 6].

19 $\mathrm{Step_T}(\tau; W, Y, V)$ [definition of $\mathrm{Step_T},$ from above].

20 $\mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_T}(\tau; W, Y, V)$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

21 $\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau) \Rightarrow (\mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_T}(\tau; W, Y, V))$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

22 This holds for all $W,$ $Y$ and $V,$ and all tuples $\sigma$ and $\tau$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y,$ $V,$ $\sigma$ and $\tau$]. ∎

---

**R12 (how records for tuples are obtained).**

1. *The empty tuple is a record:* $\mathrm{Rec_T}(\varepsilon).$
2. *A record can be extended by a possible step:* $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec_T}((W, Y, V) :: \sigma).$
3. *A value is what a step from a record gives:* $\mathrm{Val_T}(W, Y, V) \Leftrightarrow \bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V)).$
4. *Two records together are a record:* $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec_T}(\rho).$

*Approach.* As for R4.

*Proof of parts 1 to 3.* The steps are those of R4, parts 1 to 3, with $\mathrm{Step_T},$ $\mathrm{Rec_T}$ and $\mathrm{Val_T}$ in place of $\mathrm{Step_N},$ $\mathrm{Rec_N}$ and
$\mathrm{Val_N},$ with R11 in place of R3, and R12, part 2, in place of R4, part 2. This is possible because the proof of R4 does not
use what $\mathrm{Step_N}$ stands for. Besides T6 and C7, it uses only R3 and the definitions of $\mathrm{Rec_N}$ and $\mathrm{Val_N},$ and those of $\mathrm{Rec_T}$ and $\mathrm{Val_T}$ have the
same form. ∎

*Approach.* A triple in $\rho$ is in $\sigma$ or in $\tau,$ so its step is possible in one of these two records. R11 carries the step
over to $\rho,$ because $\rho$ contains all components of both.

*Proof of part 4.* Let $\sigma,$ $\tau$ and $\rho$ be any tuples. Suppose that
$\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

1 $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination on the supposition of the proof].

> 2 **Any** $U.$
>
> 3 $U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau$ [by $\bigwedge$ elimination, from 1].
>
> > 4 **Suppose** $U \in \sigma.$
> >
> > 5 $U \in \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
> >
> > 6 $U \in \rho$ [by $\curlywedge$ elimination on 3, then $\Rightarrow$ elimination, from 5].
>
> 7 $U \in \sigma \Rightarrow U \in \rho$ [by $\Rightarrow$ introduction, which ends 4].

8 $\bigwedge U\ (U \in \sigma \Rightarrow U \in \rho)$ [by $\bigwedge$ introduction, which ends 2].

> 9 **Any** $U.$
>
> 10 $U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau$ [by $\bigwedge$ elimination, from 1].
>
> > 11 **Suppose** $U \in \tau.$
> >
> > 12 $U \in \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
> >
> > 13 $U \in \rho$ [by $\curlywedge$ elimination on 10, then $\Rightarrow$ elimination, from 12].
>
> 14 $U \in \tau \Rightarrow U \in \rho$ [by $\Rightarrow$ introduction, which ends 11].

15 $\bigwedge U\ (U \in \tau \Rightarrow U \in \rho)$ [by $\bigwedge$ introduction, which ends 9].

> 16 **Any** $W,$ $Y$ and $V.$
>
> > 17 **Suppose** $(W, Y, V) \in \rho.$
> >
> > 18 $(W, Y, V) \in \rho \Leftrightarrow (W, Y, V) \in \sigma \curlyvee (W, Y, V) \in \tau$ [by $\bigwedge$ elimination, with $(W, Y, V)$ for $U,$ from 1].
> >
> > 19 $(W, Y, V) \in \sigma \curlyvee (W, Y, V) \in \tau$ [by $\curlywedge$ elimination on 18, then $\Rightarrow$ elimination, from the supposition 17].
> >
> > > 20 **Case** $(W, Y, V) \in \sigma.$
> > >
> > > 21 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \sigma \Rightarrow \mathrm{Step_T}(\sigma; W', Y', V'))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec_T}$].
> > >
> > > 22 $(W, Y, V) \in \sigma \Rightarrow \mathrm{Step_T}(\sigma; W, Y, V)$ [by $\bigwedge$ elimination, with $W$ for $W',$ $Y$ for $Y'$ and $V$ for $V',$ from above].
> > >
> > > 23 $\mathrm{Step_T}(\sigma; W, Y, V)$ [by $\Rightarrow$ elimination, from 22 and the case 20].
> > >
> > > 24 $\mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_T}(\rho; W, Y, V)$ [R11, from 8].
> > >
> > > 25 $\mathrm{Step_T}(\rho; W, Y, V)$ [by $\Rightarrow$ elimination, from 24 and 23].
> >
> > > 26 **Case** $(W, Y, V) \in \tau.$
> > >
> > > 27 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \tau \Rightarrow \mathrm{Step_T}(\tau; W', Y', V'))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec_T}$].
> > >
> > > 28 $(W, Y, V) \in \tau \Rightarrow \mathrm{Step_T}(\tau; W, Y, V)$ [by $\bigwedge$ elimination, with $W$ for $W',$ $Y$ for $Y'$ and $V$ for $V',$ from above].
> > >
> > > 29 $\mathrm{Step_T}(\tau; W, Y, V)$ [by $\Rightarrow$ elimination, from 28 and the case 26].
> > >
> > > 30 $\mathrm{Step_T}(\tau; W, Y, V) \Rightarrow \mathrm{Step_T}(\rho; W, Y, V)$ [R11, from 15].
> > >
> > > 31 $\mathrm{Step_T}(\rho; W, Y, V)$ [by $\Rightarrow$ elimination, from 30 and 29].
> >
> > 32 $\mathrm{Step_T}(\rho; W, Y, V)$ [by $\curlyvee$ elimination on 19, which ends 20 and 26].
>
> 33 $(W, Y, V) \in \rho \Rightarrow \mathrm{Step_T}(\rho; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 17].

34 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \rho \Rightarrow \mathrm{Step_T}(\rho; W, Y, V))$ [by $\bigwedge$ introduction, which ends 16].

35 $\mathrm{Rec_T}(\rho)$ [definition of $\mathrm{Rec_T},$ from above].

36 $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec_T}(\rho)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

37 This holds for all tuples $\sigma,$ $\tau$ and $\rho$ [by $\bigwedge$ introduction, which ends the scope of $\sigma,$ $\tau$ and $\rho$]. ∎

### 3.5 Exactly one value

R13 and R14 correspond to R5 and R6.

**R13** ($\mathrm{Val_T}$ **fulfills the equations of recursion**).

1. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, V) \Leftrightarrow V \doteq A(W, Y)).$
2. $\mathrm{Val_T}(X :: L, Y, V) \Leftrightarrow \bigvee V_1\ \bigvee V_2\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

*Approach.* As for R5, part 1. Here, R9 excludes the second form of a step.

*Proof of part 1.* Let $W,$ $Y$ and $V$ be anything. Suppose that $\mathrm{Simple}(W).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_T}(W, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V))$ [R12, part 3, from left to right, from above].
>
> > 4 **Some** $\sigma$ such that $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V).$
> >
> > 5 $\mathrm{Step^1_T}(\sigma; W, Y, V) \curlyvee \mathrm{Step^2_T}(\sigma; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Step_T}$].
> >
> > > 6 **Case** $\mathrm{Step^1_T}(\sigma; W, Y, V).$
> > >
> > > 7 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step^1_T},$ from the case 6].
> > >
> > > 8 $V \doteq A(W, Y)$ [by $\curlywedge$ elimination, from above].
> >
> > > 9 **Case** $\mathrm{Step^2_T}(\sigma; W, Y, V).$
> > >
> > > 10 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \sigma \curlywedge (L, d(X, L, Y), V_2) \in \sigma \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step^2_T},$ from the case 9].
> > >
> > > > 11 **Some** $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \sigma \curlywedge (L, d(X, L, Y), V_2) \in \sigma \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> > > >
> > > > 12 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [R9].
> > > >
> > > > 13 $W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ elimination, from 12 and the supposition of the proof].
> > > >
> > > > 14 $\sharp$ [by $\curlywedge$ elimination on the choice in 11, then $\Rightarrow$ elimination, from 13].
> > > >
> > > > 15 $V \doteq A(W, Y)$ [by $\sharp$ elimination, from above].
> > >
> > > 16 $V \doteq A(W, Y)$ [by $\bigvee$ elimination on 10, four times, which ends 11. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
> >
> > 17 $V \doteq A(W, Y)$ [by $\curlyvee$ elimination on 5, which ends 6 and 9].
>
> 18 $V \doteq A(W, Y)$ [by $\bigvee$ elimination on 3, which ends 4. The letter $\sigma$ is not free in this statement].

19 $\mathrm{Val_T}(W, Y, V) \Rightarrow V \doteq A(W, Y)$ [by $\Rightarrow$ introduction, which ends 2].

20 *From right to left.*

> 21 **Suppose** $V \doteq A(W, Y).$
>
> 22 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from the supposition of the proof and the supposition 21].
>
> 23 $\mathrm{Step^1_T}(\varepsilon; W, Y, V)$ [definition of $\mathrm{Step^1_T},$ from above].
>
> 24 $\mathrm{Step^1_T}(\varepsilon; W, Y, V) \curlyvee \mathrm{Step^2_T}(\varepsilon; W, Y, V)$ [by $\curlyvee$ introduction, from above].
>
> 25 $\mathrm{Step_T}(\varepsilon; W, Y, V)$ [definition of $\mathrm{Step_T},$ from above].
>
> 26 $\mathrm{Rec_T}(\varepsilon)$ [R12, part 1].
>
> 27 $\mathrm{Rec_T}(\varepsilon) \curlywedge \mathrm{Step_T}(\varepsilon; W, Y, V)$ [by $\curlywedge$ introduction, from 26 and 25].
>
> 28 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, with $\varepsilon$ for $\sigma,$ from above].
>
> 29 $\mathrm{Val_T}(W, Y, V)$ [R12, part 3, from right to left, from above].

30 $V \doteq A(W, Y) \Rightarrow \mathrm{Val_T}(W, Y, V)$ [by $\Rightarrow$ introduction, which ends 21].

31 $\mathrm{Val_T}(W, Y, V) \Leftrightarrow V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from 19 and 30].

32 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, V) \Leftrightarrow V \doteq A(W, Y))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

33 This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y$ and $V$]. ∎

*Approach.* As for R5, part 2, with R9 in place of N4, and T5 in place of N5. New is that from right to left, there are two
records, one with a triple for $X,$ and one with a triple for $L.$ R10 and R12, part 4, put them together into one.

*Proof of part 2.* Let $X,$ $Y$ and $V$ be anything, and $L$ any tuple. Let $Q(V)$ be the right side:
$\bigvee V_1\ \bigvee V_2\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_T}(X :: L, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; X :: L, Y, V))$ [R12, part 3, from left to right, from above].
>
> > 4 **Some** $\sigma$ such that $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; X :: L, Y, V).$
> >
> > 5 $\mathrm{Step^1_T}(\sigma; X :: L, Y, V) \curlyvee \mathrm{Step^2_T}(\sigma; X :: L, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Step_T}$].
> >
> > > 6 **Case** $\mathrm{Step^1_T}(\sigma; X :: L, Y, V).$
> > >
> > > 7 $\mathrm{Simple}(X :: L) \curlywedge V \doteq A(X :: L, Y)$ [definition of $\mathrm{Step^1_T},$ from the case 6].
> > >
> > > 8 $\mathrm{Simple}(X :: L)$ [by $\curlywedge$ elimination, from above].
> > >
> > > 9 $\mathrm{Simple}(X :: L) \Rightarrow X :: L \mathrel{\sim\doteq} X :: L$ [R9, with $X :: L$ for $W$].
> > >
> > > 10 $X :: L \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ elimination, from 9 and 8].
> > >
> > > 11 $X :: L \doteq X :: L$ [equality].
> > >
> > > 12 $\sharp$ [by $\Rightarrow$ elimination, from 10 and 11].
> > >
> > > 13 $Q(V)$ [by $\sharp$ elimination, from above].
> >
> > > 14 **Case** $\mathrm{Step^2_T}(\sigma; X :: L, Y, V).$
> > >
> > > 15 $\bigvee Z\ \bigvee M\ \bigvee V_1\ \bigvee V_2\ (X :: L \doteq Z :: M \curlywedge (Z, c(Z, M, Y), V_1) \in \sigma \curlywedge (M, d(Z, M, Y), V_2) \in \sigma \curlywedge V \doteq C(Z, M, Y, V_1, V_2))$ [definition of $\mathrm{Step^2_T},$ from the case 14].
> > >
> > > > 16 **Some** $Z,$ $M,$ $V_1$ and $V_2$ such that $X :: L \doteq Z :: M \curlywedge (Z, c(Z, M, Y), V_1) \in \sigma \curlywedge (M, d(Z, M, Y), V_2) \in \sigma \curlywedge V \doteq C(Z, M, Y, V_1, V_2).$
> > > >
> > > > 17 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on the choice in 16, then T5].
> > > >
> > > > 18 $(X, c(X, L, Y), V_1) \in \sigma$ [by $\curlywedge$ elimination on the choice in 16 and on 17, then equality].
> > > >
> > > > 19 $\mathrm{Rec_T}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma$ [by $\curlywedge$ elimination on the choice in 4, then $\curlywedge$ introduction, from 18].
> > > >
> > > > 20 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma)$ [by $\bigvee$ introduction, from above].
> > > >
> > > > 21 $\mathrm{Val_T}(X, c(X, L, Y), V_1)$ [definition of $\mathrm{Val_T},$ from above].
> > > >
> > > > 22 $(L, d(X, L, Y), V_2) \in \sigma$ [by $\curlywedge$ elimination on the choice in 16 and on 17, then equality].
> > > >
> > > > 23 $\mathrm{Rec_T}(\sigma) \curlywedge (L, d(X, L, Y), V_2) \in \sigma$ [by $\curlywedge$ elimination on the choice in 4, then $\curlywedge$ introduction, from 22].
> > > >
> > > > 24 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge (L, d(X, L, Y), V_2) \in \sigma)$ [by $\bigvee$ introduction, from above].
> > > >
> > > > 25 $\mathrm{Val_T}(L, d(X, L, Y), V_2)$ [definition of $\mathrm{Val_T},$ from above].
> > > >
> > > > 26 $V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 16 and on 17, then equality].
> > > >
> > > > 27 $\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 21, 25 and 26].
> > > >
> > > > 28 $Q(V)$ [by $\bigvee$ introduction, twice, from above].
> > >
> > > 29 $Q(V)$ [by $\bigvee$ elimination on 15, four times, which ends 16. The letters $Z,$ $M,$ $V_1$ and $V_2$ are not free in this statement].
> >
> > 30 $Q(V)$ [by $\curlyvee$ elimination on 5, which ends 6 and 14].
>
> 31 $Q(V)$ [by $\bigvee$ elimination on 3, which ends 4. The letter $\sigma$ is not free in this statement].

32 $\mathrm{Val_T}(X :: L, Y, V) \Rightarrow Q(V)$ [by $\Rightarrow$ introduction, which ends 2].

33 *From right to left.*

> 34 **Suppose** $Q(V),$ that is, $\bigvee V_1\ \bigvee V_2\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
>
> > 35 **Some** $V_1$ and $V_2$ such that $\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> >
> > 36 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma)$ [by $\curlywedge$ elimination on the choice in 35, then definition of $\mathrm{Val_T}$].
> >
> > > 37 **Some** $\sigma$ such that $\mathrm{Rec_T}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma.$
> > >
> > > 38 $\bigvee\tau\ (\mathrm{Rec_T}(\tau) \curlywedge (L, d(X, L, Y), V_2) \in \tau)$ [by $\curlywedge$ elimination on the choice in 35, then definition of $\mathrm{Val_T}$].
> > >
> > > > 39 **Some** $\tau$ such that $\mathrm{Rec_T}(\tau) \curlywedge (L, d(X, L, Y), V_2) \in \tau.$
> > > >
> > > > 40 $\bigvee\rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [R10].
> > > >
> > > > > 41 **Some** $\rho$ such that $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
> > > > >
> > > > > 42 $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination on the choice in 37 and on the choice in 39, then $\curlywedge$ introduction, twice, from the choice in 41].
> > > > >
> > > > > 43 $\mathrm{Rec_T}(\rho)$ [R12, part 4, from above].
> > > > >
> > > > > 44 $(X, c(X, L, Y), V_1) \in \sigma \curlyvee (X, c(X, L, Y), V_1) \in \tau$ [by $\curlywedge$ elimination on the choice in 37, then $\curlyvee$ introduction].
> > > > >
> > > > > 45 $(X, c(X, L, Y), V_1) \in \rho \Leftrightarrow (X, c(X, L, Y), V_1) \in \sigma \curlyvee (X, c(X, L, Y), V_1) \in \tau$ [by $\bigwedge$ elimination, with $(X, c(X, L, Y), V_1)$ for $U,$ from the choice in 41].
> > > > >
> > > > > 46 $(X, c(X, L, Y), V_1) \in \rho$ [by $\curlywedge$ elimination on 45, then $\Rightarrow$ elimination, from 44].
> > > > >
> > > > > 47 $(L, d(X, L, Y), V_2) \in \sigma \curlyvee (L, d(X, L, Y), V_2) \in \tau$ [by $\curlywedge$ elimination on the choice in 39, then $\curlyvee$ introduction].
> > > > >
> > > > > 48 $(L, d(X, L, Y), V_2) \in \rho \Leftrightarrow (L, d(X, L, Y), V_2) \in \sigma \curlyvee (L, d(X, L, Y), V_2) \in \tau$ [by $\bigwedge$ elimination, with $(L, d(X, L, Y), V_2)$ for $U,$ from the choice in 41].
> > > > >
> > > > > 49 $(L, d(X, L, Y), V_2) \in \rho$ [by $\curlywedge$ elimination on 48, then $\Rightarrow$ elimination, from 47].
> > > > >
> > > > > 50 $X :: L \doteq X :: L$ [equality].
> > > > >
> > > > > 51 $X :: L \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \rho \curlywedge (L, d(X, L, Y), V_2) \in \rho \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 35, then $\curlywedge$ introduction, three times, from 50, 46 and 49].
> > > > >
> > > > > 52 $\bigvee Z\ \bigvee M\ \bigvee V_1\ \bigvee V_2\ (X :: L \doteq Z :: M \curlywedge (Z, c(Z, M, Y), V_1) \in \rho \curlywedge (M, d(Z, M, Y), V_2) \in \rho \curlywedge V \doteq C(Z, M, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, with $X$ for $Z$ and $L$ for $M,$ from above and the introduction of $X$ and $L$].
> > > > >
> > > > > 53 $\mathrm{Step^2_T}(\rho; X :: L, Y, V)$ [definition of $\mathrm{Step^2_T},$ from above].
> > > > >
> > > > > 54 $\mathrm{Step^1_T}(\rho; X :: L, Y, V) \curlyvee \mathrm{Step^2_T}(\rho; X :: L, Y, V)$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > 55 $\mathrm{Step_T}(\rho; X :: L, Y, V)$ [definition of $\mathrm{Step_T},$ from above].
> > > > >
> > > > > 56 $\mathrm{Rec_T}(\rho) \curlywedge \mathrm{Step_T}(\rho; X :: L, Y, V)$ [by $\curlywedge$ introduction, from 43 and 55].
> > > > >
> > > > > 57 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; X :: L, Y, V))$ [by $\bigvee$ introduction, with $\rho$ for $\sigma,$ from above].
> > > > >
> > > > > 58 $\mathrm{Val_T}(X :: L, Y, V)$ [R12, part 3, from right to left, from above].
> > > >
> > > > 59 $\mathrm{Val_T}(X :: L, Y, V)$ [by $\bigvee$ elimination on 40, which ends 41. The letter $\rho$ is not free in this statement].
> > >
> > > 60 $\mathrm{Val_T}(X :: L, Y, V)$ [by $\bigvee$ elimination on 38, which ends 39. The letter $\tau$ is not free in this statement].
> >
> > 61 $\mathrm{Val_T}(X :: L, Y, V)$ [by $\bigvee$ elimination on 36, which ends 37. The letter $\sigma$ is not free in this statement].
>
> 62 $\mathrm{Val_T}(X :: L, Y, V)$ [by $\bigvee$ elimination on the supposition 34, twice, which ends 35. The letters $V_1$ and $V_2$ are not free in this statement].

63 $Q(V) \Rightarrow \mathrm{Val_T}(X :: L, Y, V)$ [by $\Rightarrow$ introduction, which ends 34].

64 $\mathrm{Val_T}(X :: L, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 32 and 63].

65 This holds for all $X,$ $Y$ and $V,$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $V$ and $L$]. ∎

---

**R14** (**for all** $X$ **and** $Y,$ **there is exactly one value**). $\bigvee V\ (\mathrm{Val_T}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X, Y, V') \Rightarrow V' \doteq V)).$

*Approach.* As for R6, but by R8. The induction hypothesis says that there is exactly one value for $X$ and $c(X, L, Y),$ and
exactly one for $L$ and $d(X, L, Y).$ R13, part 2, makes the only value for $X :: L$ and $Y$ from them.

*Proof.* By R8, where $H(X)$ is: $\bigwedge Y\ \bigvee V\ (\mathrm{Val_T}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X, Y, V') \Rightarrow V' \doteq V)).$

1 *Simple.*

> 2 **Any** $W.$
>
> > 3 **Suppose** $\mathrm{Simple}(W).$
> >
> > > 4 **Any** $Y.$
> > >
> > > 5 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, A(W, Y)) \Leftrightarrow A(W, Y) \doteq A(W, Y))$ [R13, part 1, with $A(W, Y)$ for $V$].
> > >
> > > 6 $\mathrm{Val_T}(W, Y, A(W, Y)) \Leftrightarrow A(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 5 and the supposition 3].
> > >
> > > 7 $A(W, Y) \doteq A(W, Y)$ [equality].
> > >
> > > 8 $\mathrm{Val_T}(W, Y, A(W, Y))$ [by $\curlywedge$ elimination on 6, then $\Rightarrow$ elimination, from 7].
> > >
> > > > 9 **Any** $V'.$
> > > >
> > > > 10 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y))$ [R13, part 1, with $V'$ for $V$].
> > > >
> > > > 11 $\mathrm{Val_T}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 10 and the supposition 3].
> > > >
> > > > 12 $\mathrm{Val_T}(W, Y, V') \Rightarrow V' \doteq A(W, Y)$ [by $\curlywedge$ elimination, from above].
> > >
> > > 13 $\bigwedge V'\ (\mathrm{Val_T}(W, Y, V') \Rightarrow V' \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends 9].
> > >
> > > 14 $\mathrm{Val_T}(W, Y, A(W, Y)) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(W, Y, V') \Rightarrow V' \doteq A(W, Y))$ [by $\curlywedge$ introduction, from 8 and 13].
> > >
> > > 15 $\bigvee V\ (\mathrm{Val_T}(W, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(W, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $A(W, Y)$ for $V,$ from above].
> >
> > 16 $H(W)$ [by $\bigwedge$ introduction, which ends 4].
>
> 17 $\mathrm{Simple}(W) \Rightarrow H(W)$ [by $\Rightarrow$ introduction, which ends 3].

18 $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W))$ [by $\bigwedge$ introduction, which ends 2].

19 *Tuples.*

> 20 **Any** $X$ and any tuple $L.$
>
> > 21 **Suppose** $H(X) \curlywedge H(L)$ (the induction hypothesis).
> >
> > > 22 **Any** $Y.$
> > >
> > > 23 $\bigvee V_1\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X, c(X, L, Y), V') \Rightarrow V' \doteq V_1))$ [by $\curlywedge$ elimination on the supposition 21, then $\bigwedge$ elimination, with $c(X, L, Y)$ for $Y$].
> > >
> > > > 24 **Some** $V_1$ such that $\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X, c(X, L, Y), V') \Rightarrow V' \doteq V_1).$
> > > >
> > > > 25 $\bigvee V_2\ (\mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(L, d(X, L, Y), V') \Rightarrow V' \doteq V_2))$ [by $\curlywedge$ elimination on the supposition 21, then $\bigwedge$ elimination, with $d(X, L, Y)$ for $Y$].
> > > >
> > > > > 26 **Some** $V_2$ such that $\mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(L, d(X, L, Y), V') \Rightarrow V' \doteq V_2).$
> > > > >
> > > > > 27 *The value.* $Z$ stands for $C(X, L, Y, V_1, V_2).$
> > > > >
> > > > > 28 $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].
> > > > >
> > > > > 29 $\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 24 and on the choice in 26, then $\curlywedge$ introduction, twice, from 28].
> > > > >
> > > > > 30 $\bigvee V_1\ \bigvee V_2\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, twice, from above].
> > > > >
> > > > > 31 $\mathrm{Val_T}(X :: L, Y, Z)$ [R13, part 2, from right to left, from above].
> > > > >
> > > > > 32 *No other value.*
> > > > >
> > > > > > 33 **Any** $V'.$
> > > > > >
> > > > > > > 34 **Suppose** $\mathrm{Val_T}(X :: L, Y, V').$
> > > > > > >
> > > > > > > 35 $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val_T}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2))$ [R13, part 2, from left to right, from above].
> > > > > > >
> > > > > > > > 36 **Some** $U_1$ and $U_2$ such that $\mathrm{Val_T}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2).$
> > > > > > > >
> > > > > > > > 37 $\mathrm{Val_T}(X, c(X, L, Y), U_1) \Rightarrow U_1 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 24, then $\bigwedge$ elimination, with $U_1$ for $V'$].
> > > > > > > >
> > > > > > > > 38 $U_1 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 36, then $\Rightarrow$ elimination, from 37].
> > > > > > > >
> > > > > > > > 39 $\mathrm{Val_T}(L, d(X, L, Y), U_2) \Rightarrow U_2 \doteq V_2$ [by $\curlywedge$ elimination on the choice in 26, then $\bigwedge$ elimination, with $U_2$ for $V'$].
> > > > > > > >
> > > > > > > > 40 $U_2 \doteq V_2$ [by $\curlywedge$ elimination on the choice in 36, then $\Rightarrow$ elimination, from 39].
> > > > > > > >
> > > > > > > > 41 $V' \doteq Z$ [by $\curlywedge$ elimination on the choice in 36, then equality, from 38, 40 and 28].
> > > > > > >
> > > > > > > 42 $V' \doteq Z$ [by $\bigvee$ elimination on 35, twice, which ends 36. The letters $U_1$ and $U_2$ are not free in this statement].
> > > > > >
> > > > > > 43 $\mathrm{Val_T}(X :: L, Y, V') \Rightarrow V' \doteq Z$ [by $\Rightarrow$ introduction, which ends 34].
> > > > >
> > > > > 44 $\bigwedge V'\ (\mathrm{Val_T}(X :: L, Y, V') \Rightarrow V' \doteq Z)$ [by $\bigwedge$ introduction, which ends 33].
> > > > >
> > > > > 45 $\mathrm{Val_T}(X :: L, Y, Z) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X :: L, Y, V') \Rightarrow V' \doteq Z)$ [by $\curlywedge$ introduction, from 31 and 44].
> > > > >
> > > > > 46 $\bigvee V\ (\mathrm{Val_T}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $Z$ for $V,$ from above].
> > > >
> > > > 47 $\bigvee V\ (\mathrm{Val_T}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 25, which ends 26. The letter $V_2$ is not free in this statement].
> > >
> > > 48 $\bigvee V\ (\mathrm{Val_T}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 23, which ends 24. The letter $V_1$ is not free in this statement].
> >
> > 49 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 22].
>
> 50 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 21].

51 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 20].

52 $\bigwedge X\ H(X)$ [R8, from 18 and 51]. ∎

### 3.6 The result

**R15 (recursion on tuples: there is a mapping that fulfills the equations).** Let $A,$ $C,$ $c$ and $d$ be mappings, with the values $A(W, Y),$ $C(X, L, Y, V_1, V_2),$
$c(X, L, Y)$ and $d(X, L, Y).$ Then $D(W, Y)$ can be defined for all $W$ and $Y$ so that:

1. $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y).$
2. $D(X :: L, Y) \doteq C(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))).$

By R14, $\mathrm{Val_T}(X, Y, V)$ is *functional*. $D$ is the mapping of $\mathrm{Val_T}.$ So the following two statements are cited as
*definition of* $D$: $\mathrm{Val_T}(X, Y, D(X, Y)),$ and $\mathrm{Val_T}(X, Y, V) \Rightarrow V \doteq D(X, Y).$

*Approach.* $D(W, Y)$ is a value for $W$ and $Y,$ and R13, part 1, says which one.

*Proof of part 1.* Let $W$ and $Y$ be anything. Suppose that $\mathrm{Simple}(W).$

1 $\mathrm{Val_T}(W, Y, D(W, Y))$ [definition of $D$].

2 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y))$ [R13, part 1, with $D(W, Y)$ for $V$].

3 $\mathrm{Val_T}(W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 2 and the supposition of the proof].

4 $D(W, Y) \doteq A(W, Y)$ [by $\curlywedge$ elimination on 3, then $\Rightarrow$ elimination, from 1].

5 $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge W\ \bigwedge Y\ (\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends the scope of $W$ and $Y$]. ∎

*Approach.* By R13, part 2, the right side is a value for $X :: L$ and $Y.$ By the definition of $D,$ it is $D(X :: L, Y).$

*Proof of part 2.* Let $X$ and $Y$ be anything, and $L$ any tuple. Let $V_1$ be $D(X, c(X, L, Y)),$ let $V_2$ be
$D(L, d(X, L, Y)),$ and let $Z$ be $C(X, L, Y, V_1, V_2).$

1 $\mathrm{Val_T}(X, c(X, L, Y), V_1)$ [definition of $D$].

2 $\mathrm{Val_T}(L, d(X, L, Y), V_2)$ [definition of $D$].

3 $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].

4 $\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 1, 2 and 3].

5 $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val_T}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), U_2) \curlywedge Z \doteq C(X, L, Y, U_1, U_2))$ [by $\bigvee$ introduction, twice, with $V_1$ for $U_1$ and $V_2$ for $U_2,$ from above and the introduction of $X,$ $Y$ and $L$].

6 $\mathrm{Val_T}(X :: L, Y, Z)$ [R13, part 2, from right to left, from above].

7 $\mathrm{Val_T}(X :: L, Y, Z) \Rightarrow Z \doteq D(X :: L, Y)$ [definition of $D$].

8 $Z \doteq D(X :: L, Y)$ [by $\Rightarrow$ elimination, from 7 and 6].

9 $D(X :: L, Y) \doteq C(X, L, Y, V_1, V_2)$ [equality, from 8 and 3].

10 This holds for all $X$ and $Y,$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

---

R15 gives T3, for the case that $D(X :: L, Y)$ uses *one* value $D(X, Z)$ and *one* value $D(L, Z').$ The three cases of T3 are
obtained as follows:

- $D(\varepsilon, Y)$ is $A(\varepsilon, Y),$ because $\varepsilon$ is *simple*.
- For $D(X :: L, Y),$ where $X$ is not a tuple, T3 allows only the value $D(L, Z').$ Then $C(X, L, Y, V_1, V_2)$ is defined without $V_1.$
- For $D(X :: L, Y),$ where $X$ is a tuple, $V_1$ and $V_2$ may be used.

$C$ is defined by R2, where $Q$ is: $X$ is a tuple. This is possible because $X\text{ is a tuple} \curlyvee \sim\negthinspace (X\text{ is a tuple})$ by G1. As with
numbers, a $D$ without a second argument is obtained if $0$ is always taken for $Y.$

## 4. Several recursive calls

### 4.1 Where they are needed

N3 allows "the values $D(k, Z)$ for one or more $Z$", and T3 something similar. R7 allows only one value $D(k, Z),$ and R15
only one value $D(X, Z)$ and one value $D(L, Z').$ With one exception, this is enough for all recursions of the draft:
C12, C13, C20, joined tuples, $\mathrm{lookup},$ split, inside, sums, and the smallest number. The exception is the value of a
function (§1.1.6.6). There, a defining equation can contain any number of recursive calls, as in the following example:

$$F(0, j) = j \qquad\qquad F(k\texttt{+1}, j) = \mathrm{sum}(F(k, j), F(k, j\texttt{+1}))$$

But a recursive call cannot stand inside another one (§1.1.6.4, condition 2). So for given $k$ and $Y,$ the second
arguments of all calls are known before any value is known. We call them the ***questions***. For the example, with $j$
for $Y,$ they are $j$ and $j\texttt{+1}.$

**Idea.** The questions form a tuple. Instead of $D(k, Y)$ for one $Y,$ we define a table for a whole tuple $L$ of second
arguments. It contains the pair $(Y, D(k, Y))$ for each component $Y$ of $L.$ The table for $k\texttt{+1}$ and $L$ needs only
*one* table for $k,$ namely the one for the questions of all components of $L,$ joined into one tuple. So R7 is enough
to define the tables. For tuples, R15 is enough in the same way.

This part comes after C13 and C14, because it uses component-by-component tuples, joined tuples and $\mathrm{lookup}.$ These can
be defined by R15. For everything that is not a tuple, the mappings of this part have the value $0,$ which is never
used.

### 4.2 Tables and questions

**Notation for the whole of §4.2.** $D$ stands for any mapping, and $E(Z)$ for the pair $(Z, D(Z)).$

**Tables.** $\bar E(L)$ (C13) is the tuple of the pairs $E(Z)$ for the components $Z$ of $L.$ It is called the ***table*** of
$D$ for $L.$

**R16 (tables and questions).**

1. *Every value can be looked up in the table:* $Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z)).$
2. *The joined tuple contains the questions of every component.* Let $Q$ be a mapping, and let $Q(Y)$ be a tuple for every $Y.$ Let $Q^+(L)$ be defined by R15: $Q^+(\varepsilon) \doteq \varepsilon,$ and $Q^+(Y :: L) \doteq Q(Y) \frown Q^+(L).$ Then $Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L).$

*Approach.* Induction on $L$ with C4. The table for $X :: L$ begins with the pair for $X.$ If $Z$ is $X,$ then $\mathrm{lookup}$
gives this pair. If not, then $Z \in L,$ and $\mathrm{lookup}$ goes on with the table for $L.$

*Proof of part 1.* By C4, where $H(L)$ is: $\bigwedge Z\ (Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z))).$

1 *Base.*

> 2 **Any** $Z.$
>
> > 3 **Suppose** $Z \in \varepsilon.$
> >
> > 4 $\sim\negthinspace (Z \in \varepsilon)$ [T6, part 1].
> >
> > 5 $\sharp$ [by $\Rightarrow$ elimination, from 4 and the supposition 3].
> >
> > 6 $\mathrm{lookup}(Z, \bar E(\varepsilon)) \doteq (Z, D(Z))$ [by $\sharp$ elimination, from above].
>
> 7 $Z \in \varepsilon \Rightarrow \mathrm{lookup}(Z, \bar E(\varepsilon)) \doteq (Z, D(Z))$ [by $\Rightarrow$ introduction, which ends 3].

8 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

9 *Step.*

> 10 **Any** $X$ and any tuple $L.$
>
> > 11 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 12 **Any** $Z.$
> > >
> > > > 13 **Suppose** $Z \in X :: L.$
> > > >
> > > > 14 $\bar E(X :: L) \doteq (X, D(X)) :: \bar E(L)$ [definition of $\bar E$ and of $E$].
> > > >
> > > > 15 $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [C9].
> > > >
> > > > > 16 **Case** $X \doteq Z.$
> > > > >
> > > > > 17 $\mathrm{lookup}(Z, (X, D(X)) :: \bar E(L)) \doteq (X, D(X))$ [definition of $\mathrm{lookup},$ from the case 16].
> > > > >
> > > > > 18 $\mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [equality, from 17, 14 and the case 16].
> > > >
> > > > > 19 **Case** $X \mathrel{\sim\doteq} Z.$
> > > > >
> > > > > 20 $\mathrm{lookup}(Z, (X, D(X)) :: \bar E(L)) \doteq \mathrm{lookup}(Z, \bar E(L))$ [definition of $\mathrm{lookup},$ from the case 19].
> > > > >
> > > > > 21 $Z \doteq X \curlyvee Z \in L$ [T6, part 2, from left to right, from the supposition 13].
> > > > >
> > > > > > 22 **Case** $Z \doteq X.$
> > > > > >
> > > > > > 23 $Z \mathrel{\sim\doteq} X$ [C8, part 1, from the case 19].
> > > > > >
> > > > > > 24 $\sharp$ [by $\Rightarrow$ elimination, from 23 and the case 22].
> > > > > >
> > > > > > 25 $Z \in L$ [by $\sharp$ elimination, from above].
> > > > >
> > > > > > 26 **Case** $Z \in L.$
> > > > > >
> > > > > > 27 $Z \in L$ [Supposition, from the case 26].
> > > > >
> > > > > 28 $Z \in L$ [by $\curlyvee$ elimination on 21, which ends 22 and 26].
> > > > >
> > > > > 29 $Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z))$ [by $\bigwedge$ elimination, from the supposition 11].
> > > > >
> > > > > 30 $\mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z))$ [by $\Rightarrow$ elimination, from 29 and 28].
> > > > >
> > > > > 31 $\mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [equality, from 20, 14 and 30].
> > > >
> > > > 32 $\mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [by $\curlyvee$ elimination on 15, which ends 16 and 19].
> > >
> > > 33 $Z \in X :: L \Rightarrow \mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [by $\Rightarrow$ introduction, which ends 13].
> >
> > 34 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 12].
>
> 35 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].

36 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 10].

37 $\bigwedge L\ H(L)$ [C4, from 8 and 36]. ∎

*Approach.* Induction on $L$ with C4. $Q^+(X :: L)$ is $Q(X)$ and $Q^+(L),$ joined. If $Y$ is $X,$ then $Z$ is in the first of these
tuples. If $Y \in L,$ then $Z$ is in the second one, by the induction hypothesis.

*Proof of part 2.* By C4, where $H(L)$ is: $\bigwedge Y\ \bigwedge Z\ (Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L)).$

1 *Base.*

> 2 **Any** $Y$ and $Z.$
>
> > 3 **Suppose** $Y \in \varepsilon \curlywedge Z \in Q(Y).$
> >
> > 4 $\sim\negthinspace (Y \in \varepsilon)$ [T6, part 1].
> >
> > 5 $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then $\Rightarrow$ elimination, from 4].
> >
> > 6 $Z \in Q^+(\varepsilon)$ [by $\sharp$ elimination, from above].
>
> 7 $Y \in \varepsilon \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(\varepsilon)$ [by $\Rightarrow$ introduction, which ends 3].

8 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

9 *Step.*

> 10 **Any** $X$ and any tuple $L.$
>
> > 11 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 12 **Any** $Y$ and $Z.$
> > >
> > > > 13 **Suppose** $Y \in X :: L \curlywedge Z \in Q(Y).$
> > > >
> > > > 14 $Y \doteq X \curlyvee Y \in L$ [by $\curlywedge$ elimination on the supposition 13, then T6, part 2, from left to right].
> > > >
> > > > > 15 **Case** $Y \doteq X.$
> > > > >
> > > > > 16 $Z \in Q(X)$ [by $\curlywedge$ elimination on the supposition 13, then equality, from the case 15].
> > > > >
> > > > > 17 $Z \in Q(X) \curlyvee Z \in Q^+(L)$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 18 **Case** $Y \in L.$
> > > > >
> > > > > 19 $Y \in L \curlywedge Z \in Q(Y)$ [by $\curlywedge$ elimination on the supposition 13, then $\curlywedge$ introduction, from the case 18].
> > > > >
> > > > > 20 $Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L)$ [by $\bigwedge$ elimination, from the supposition 11].
> > > > >
> > > > > 21 $Z \in Q^+(L)$ [by $\Rightarrow$ elimination, from 20 and 19].
> > > > >
> > > > > 22 $Z \in Q(X) \curlyvee Z \in Q^+(L)$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > 23 $Z \in Q(X) \curlyvee Z \in Q^+(L)$ [by $\curlyvee$ elimination on 14, which ends 15 and 18].
> > > >
> > > > 24 $Z \in Q(X) \frown Q^+(L)$ [C14, part 1, from right to left, from above].
> > > >
> > > > 25 $Z \in Q^+(X :: L)$ [definition of $Q^+,$ from above].
> > >
> > > 26 $Y \in X :: L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(X :: L)$ [by $\Rightarrow$ introduction, which ends 13].
> >
> > 27 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 12].
>
> 28 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].

29 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 10].

30 $\bigwedge L\ H(L)$ [C4, from 8 and 29]. ∎

### 4.3 Recursion with several calls

**R17 (recursion with several calls: all values that are asked for may be used).**

1. *Numbers.* Let $A_0,$ $R$ and $Q$ be mappings, with the values $A_0(Y),$ $R(k, Y, \tau)$ and $Q(k, Y),$ and let $Q(k, Y)$ be a tuple for all $k$ and $Y.$ Then $D(k, Y)$ can be defined for every number $k$ and every $Y$ so that $D(0, Y) \doteq A_0(Y),$ and $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))).$ Here, $E_k(Z)$ is the pair $(Z, D(k, Z)).$
2. *Tuples.* Let $A_0,$ $R$ and $Q$ be mappings, with the values $A_0(Y),$ $R(X, L, Y, \tau)$ and $Q(X, L, Y),$ and let $Q(X, L, Y)$ be a tuple for all $X,$ $L$ and $Y.$ Then $D(L, Y)$ can be defined for every tuple $L$ and every $Y$ so that $D(\varepsilon, Y) \doteq A_0(Y),$ and $D(X :: L, Y) \doteq R(X, L, Y, \bar E_L(Q(X, L, Y))).$ Here, $E_L(Z)$ is the pair $(Z, D(L, Z)).$

So for $k\texttt{+1}$ and $Y,$ the table of the values $D(k, Z)$ for all questions $Z$ may be used. By R16, part 1, each of these
values can be looked up in it.

*Definitions for part 1.* $L$ stands for the tuples of second arguments. The tables $J(k, L)$ are defined by R7,
with $L$ as the second argument:

- $A'(Y)$ is $(Y, A_0(Y)).$ $J(0, L)$ is $\bar A'(L).$
- $Q^+(k, L)$ is defined as in R16, part 2, with $Q(k, Y)$ for $Q(Y).$
- For every tuple $\tau,$ $M_\tau(Z)$ is $\mathrm{lookup}(Z, \tau),$ and $G_{k, \tau}(Y)$ is $(Y, R(k, Y, \bar M_\tau(Q(k, Y)))).$
- $J(k\texttt{+1}, L)$ is $\bar G_{k, \tau}(L),$ where $\tau$ is $J(k, Q^+(k, L)).$

For the only component $Y$ of the tuple $(Y),$ the table $J(k, (Y))$ has one pair. $D(k, Y)$ is the second component of this
pair, that is, of the first component of $J(k, (Y)).$ Finally, $G_k(Y)$ is $(Y, R(k, Y, \bar E_k(Q(k, Y)))).$ So the
equation that has to be proved for $k\texttt{+1}$ says that $E_{k\texttt{+1}}(Y) \doteq G_k(Y).$

*Approach.* Induction on $k$ with N2. We prove that $J(k, L)$ is the table of the values $D(k, Y)$ for all components $Y$ of
$L.$ For $k\texttt{+1},$ the table $\tau$ contains the values for $k$ and all questions (R16), so the pairs of $J(k\texttt{+1}, L)$ are
the right ones. The equations for $D$ follow from the tables for $(Y).$

*Proof of part 1.* $H(k)$ stands for: $\bigwedge L\ J(k, L) \doteq \bar E_k(L).$

1 *The equation for* $0.$

> 2 **Any** $Y.$
>
> 3 $J(0, (Y)) \doteq \bar A'((Y))$ [definition of $J$].
>
> 4 $\bar A'((Y)) \doteq ((Y, A_0(Y)))$ [definition of $\bar A'$ and of $A'$].
>
> 5 $J(0, (Y)) \doteq ((Y, A_0(Y)))$ [equality, from 3 and 4].
>
> 6 $D(0, Y) \doteq A_0(Y)$ [definition of $D,$ from above].

7 $\bigwedge Y\ D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, which ends 2].

8 *Base.*

> 9 **Any** tuple $L.$
>
> > 10 **Any** component $Y$ of $L.$
> >
> > 11 $D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ elimination, from 7].
> >
> > 12 $A'(Y) \doteq E_0(Y)$ [definition of $A'$ and of $E_0,$ from above].
>
> 13 $A'(Y) \doteq E_0(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, which ends 10].
>
> 14 $\bar A'(L) \doteq \bar E_0(L)$ [C13, part 1, from above].
>
> 15 $J(0, L) \doteq \bar A'(L)$ [definition of $J$].
>
> 16 $J(0, L) \doteq \bar E_0(L)$ [equality, from 15 and 14].

17 $H(0)$ [by $\bigwedge$ introduction, which ends 9].

18 *From* $k$ *to* $k\texttt{+1}.$

> 19 **Any** number $k.$
>
> > 20 **Suppose** $H(k).$
> >
> > 21 *The tables for* $k\texttt{+1}.$
> >
> > > 22 **Any** tuple $L.$ $\tau$ stands for $J(k, Q^+(k, L)).$
> > >
> > > 23 $\tau \doteq \bar E_k(Q^+(k, L))$ [by $\bigwedge$ elimination, with $Q^+(k, L)$ for $L,$ from the supposition 20].
> > >
> > > > 24 **Any** component $Y$ of $L.$
> > > >
> > > > > 25 **Any** component $Z$ of $Q(k, Y).$
> > > > >
> > > > > 26 $Y \in L \curlywedge Z \in Q(k, Y)$ [by $\curlywedge$ introduction, from 24 and 25].
> > > > >
> > > > > 27 $Z \in Q^+(k, L)$ [R16, part 2, from above].
> > > > >
> > > > > 28 $\mathrm{lookup}(Z, \bar E_k(Q^+(k, L))) \doteq (Z, D(k, Z))$ [R16, part 1, from above].
> > > > >
> > > > > 29 $\mathrm{lookup}(Z, \tau) \doteq (Z, D(k, Z))$ [equality, from 28 and 23].
> > > > >
> > > > > 30 $M_\tau(Z) \doteq E_k(Z)$ [definition of $M_\tau$ and of $E_k,$ from above].
> > > >
> > > > 31 $M_\tau(Z) \doteq E_k(Z)$ for every component $Z$ of $Q(k, Y)$ [by $\bigwedge$ introduction, which ends 25].
> > > >
> > > > 32 $\bar M_\tau(Q(k, Y)) \doteq \bar E_k(Q(k, Y))$ [C13, part 1, from above].
> > > >
> > > > 33 $(Y, R(k, Y, \bar M_\tau(Q(k, Y)))) \doteq (Y, R(k, Y, \bar E_k(Q(k, Y))))$ [equality, from above].
> > > >
> > > > 34 $G_{k, \tau}(Y) \doteq G_k(Y)$ [definition of $G_{k, \tau}$ and of $G_k,$ from above].
> > >
> > > 35 $G_{k, \tau}(Y) \doteq G_k(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, which ends 24].
> > >
> > > 36 $\bar G_{k, \tau}(L) \doteq \bar G_k(L)$ [C13, part 1, from above].
> > >
> > > 37 $J(k\texttt{+1}, L) \doteq \bar G_{k, \tau}(L)$ [definition of $J$].
> > >
> > > 38 $J(k\texttt{+1}, L) \doteq \bar G_k(L)$ [equality, from 37 and 36].
> >
> > 39 $\bigwedge L\ J(k\texttt{+1}, L) \doteq \bar G_k(L)$ [by $\bigwedge$ introduction, which ends 22].
> >
> > 40 *The equation for* $k\texttt{+1}.$
> >
> > > 41 **Any** $Y.$
> > >
> > > 42 $J(k\texttt{+1}, (Y)) \doteq \bar G_k((Y))$ [by $\bigwedge$ elimination, with $(Y)$ for $L,$ from 39].
> > >
> > > 43 $\bar G_k((Y)) \doteq ((Y, R(k, Y, \bar E_k(Q(k, Y)))))$ [definition of $\bar G_k$ and of $G_k$].
> > >
> > > 44 $J(k\texttt{+1}, (Y)) \doteq ((Y, R(k, Y, \bar E_k(Q(k, Y)))))$ [equality, from 42 and 43].
> > >
> > > 45 $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [definition of $D,$ from above].
> >
> > 46 $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\bigwedge$ introduction, which ends 41].
> >
> > 47 *The statement* $H(k\texttt{+1}).$
> >
> > > 48 **Any** tuple $L.$
> > >
> > > > 49 **Any** component $Y$ of $L.$
> > > >
> > > > 50 $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\bigwedge$ elimination, from 46].
> > > >
> > > > 51 $G_k(Y) \doteq E_{k\texttt{+1}}(Y)$ [definition of $G_k$ and of $E_{k\texttt{+1}},$ from above].
> > >
> > > 52 $G_k(Y) \doteq E_{k\texttt{+1}}(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, which ends 49].
> > >
> > > 53 $\bar G_k(L) \doteq \bar E_{k\texttt{+1}}(L)$ [C13, part 1, from above].
> > >
> > > 54 $J(k\texttt{+1}, L) \doteq \bar G_k(L)$ [by $\bigwedge$ elimination, from 39].
> > >
> > > 55 $J(k\texttt{+1}, L) \doteq \bar E_{k\texttt{+1}}(L)$ [equality, from 54 and 53].
> >
> > 56 $H(k\texttt{+1})$ [by $\bigwedge$ introduction, which ends 48].
> >
> > 57 $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\curlywedge$ introduction, from 46 and 56].
>
> 58 $H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 20].

59 $\bigwedge k\ (H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 19].

60 *The induction.*

> 61 **Any** number $k.$
>
> > 62 **Suppose** $H(k).$
> >
> > 63 $H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\bigwedge$ elimination, from 59].
> >
> > 64 $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\Rightarrow$ elimination, from 63 and the supposition 62].
> >
> > 65 $H(k\texttt{+1})$ [by $\curlywedge$ elimination, from above].
>
> 66 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 62].

67 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 61].

68 $\bigwedge k\ H(k)$ [N2, from 17 and 67].

69 *The equation for every number.*

> 70 **Any** number $k.$
>
> 71 $H(k)$ [by $\bigwedge$ elimination, from 68].
>
> 72 $H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\bigwedge$ elimination, from 59].
>
> 73 $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\Rightarrow$ elimination, from 72 and 71].
>
> 74 $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\curlywedge$ elimination, from above].

75 $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\bigwedge$ introduction, which ends 70].

76 $\bigwedge Y\ D(0, Y) \doteq A_0(Y) \curlywedge \bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\curlywedge$ introduction, from 7 and 75]. ∎

*Approach.* As for part 1, with R15 in place of R7, and C4 in place of N2.

*Proof of part 2.* The definitions and the steps are those of part 1, with the following exchanges. First, $N$ is written for
the tuples $L$ of second arguments, because $L$ is needed for the recursion. Then $\varepsilon$ takes the place of $0,$ $X :: L$
that of $k\texttt{+1},$ and $L$ that of $k.$ $Q,$ $Q^+,$ $R,$ $G$ and $G_\tau$ also depend on $X.$ R15 takes the place of R7, and C4
that of N2. In the use of R15, $J(X :: L, N)$ is defined in the same way whether $X$ is a tuple or not, and uses a value
$J(L, N'),$ but no value $J(X, N').$ Where part 1 says "**Any** number $k$", we have "**Any** $X$ and any tuple $L$". ∎

## 5. What would change in the draft

| Place | Change |
|---|---|
| §1.1.1.1 | N4 and N5 replace N3, and T4 to T6 replace T3. The numbering is settled then. |
| §1.1.1.3 | Under *Other uses*, the item for §1.1.3 is adapted to the table of §1.3. New are $U,$ $V$ and $\rho,$ and the letters for mappings, which replace what is said about $D,$ $E$ and $R.$ The table of the whole book stays as it is, because there, these letters range over other things, such as expressions. |
| §1.1.2 | *Functional statements* and *mappings* are introduced, as in §1.2, with R1. |
| §1.1.3.1 to §1.1.3.3 | C2, C3 and C6 are dropped with their proofs, and C7, part 1, from left to right, becomes T5. The remark after C6, on why nothing is *given* about difference, is dropped. |
| §1.1.3.5 | The definition of *component* is dropped, because T6 takes its place. |
| New, after C9 | R2 to R15 are added. C10 to C16 follow. |
| New, after C14 | R16 and R17 are added. |
| §1.1.3.4 and §1.1.3.7 | *Component* is no longer a condition that is defined by recursion. So it has to be proved that $Y \in L \curlyvee \sim\negthinspace (Y \in L).$ This is an induction with C4, C9 and T6. |
| C12, C13, C20, and the definitions that cite N3 or T3 | They cite R7 or R15. |
| §1.1.6.6 | The values of a function that is defined by recursion are obtained by R17. The questions are the tuples of the values of the other arguments of the recursive calls. |
| §1.1.8.8 | The last item is replaced: recursion could be *given* instead, but N4, N5 and T4 to T6 are more elementary. |

Nothing changes for the formal language and its rules (§1.1.6.4, §1.1.8). There, defining equations remain *given*
statements, and their truth is proved as before [C24].

**Reasons for the change.**

- What is *given* is simpler, and can be seen from what numbers and tuples are. That recursion defines something is a claim that needs a reason, and now it has one.
- §1.1.8.8 already says that the elementary facts are "already behind N3 and T3".
- N3 and T3 allow "the values $D(k, Z)$ for one or more $Z$". What this allows is not exact, and §1.1.6.6 has to argue that the value of a function has the required form. R7, R15 and R17 say exactly what is allowed.

**Reasons against it.**

- The proofs of recursion come early, and they are the longest ones up to there. The one for tuples partly repeats the one for numbers. A reader who accepts recursion could be told to skip both.
- T6 is a new *given*, while *component* is now defined.
- The notations $\mathrm{Step},$ $\mathrm{Rec}$ and $\mathrm{Val}$ are used only here, and there are two versions of each.

**What has been checked.** A program (Lean 4) has checked that these facts follow, without the law of excluded middle:

- R1 follows from the two statements that define a mapping (§1.2).
- R3 to R15 follow from G1, N1, N2, N4, N5, T1, T2 and T4 to T6. Of these facts, only R7 and R15 use the mapping $D.$ There, the two statements that define $D$ were suppositions.
- R3 to R7 do not need G1, T2 and T4. So recursion on numbers needs no induction on tuples, although its records are tuples.
- R2, R16 and R17 follow too. The equations of the definitions, C9, C13, part 1, C14, part 1, and the facts that are cited from this document were suppositions there.

The program followed the same ideas, but has not checked the steps above one by one.
