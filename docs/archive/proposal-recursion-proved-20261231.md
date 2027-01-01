# Proposal: recursion proved from more elementary givens

Written on 2026-12-31. This is a proposal for section 1.1, and nothing has been decided. The draft
[draft-section-1-1-tuples.md](draft-section-1-1-tuples.md) has not been changed for it. The labels N1 to N3, T1 to T3,
G1, and C1 to C32, and the numbers of sections, are those of this draft. New *givens* have the labels N4, N5, and T4 to
T6. New facts have the labels R1 to R14.

**In short.** In the draft, recursion is *given* [N3, T3], and the elementary facts about numbers and tuples are proved
from it [C2, C3, C6, C7]. Here it is the other way round: the elementary facts are *given*, and recursion is proved [R11,
R12]. This also needs a *given* on components [T6], and the notion of a *mapping* (§1.2).

This document has seven parts: *What is given* (§1), *The forms of numbers, signs and tuples* (§2), *Records* (§3),
*Exactly one value* (§4), *Recursion* (§5), *Several recursive calls* (§6), and *What would change in the draft* (§7).

## 1. What is given

### 1.1 The new givens

N3 and T3 are replaced by the following *givens*. G1, N1, N2, S1 to S3, T1 and T2 stay as they are.

- **Numbers**
  - **N4 (zero and the other numbers).** $k\texttt{+1} \mathrel{\sim\doteq} 0.$
  - **N5 (the number before).** $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k.$
- **Tuples**
  - **T4 (empty and other tuples).** $X :: L \mathrel{\sim\doteq} \varepsilon.$
  - **T5 (when two tuples are the same).** $X :: L \doteq Y :: M \Rightarrow X \doteq Y \curlywedge L \doteq M.$
  - **T6 (components).** We write $Y \in L$ for: $Y$ is a ***component*** of $L.$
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
is the mapping of a *functional* statement. For recursion, R10 proves that there is such a statement.

**R1 (writing a statement without the mapping).** Let $P$ be *functional*, let $D$ be its mapping, and let $Q(V)$ be any
statement about $V.$ Then:

$Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V)).$

So $D$ can be removed from a statement, one place after the other, and nothing new is *given* with mappings. The direction
from right to left is true only because there is *only one* $V$ with $P(X, V).$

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

**R2 (values by cases).** Suppose that $Q \curlyvee \sim\negthinspace Q.$ Then there is exactly one $V$ for which
$(Q \curlywedge V \doteq X) \curlyvee (\sim\negthinspace Q \curlywedge V \doteq Y).$

If $Q \curlyvee \sim\negthinspace Q$ for all things of which $Q$ speaks, then this statement about $V$ is *functional*. So a mapping may be
defined by cases, with the value $X$ if $Q,$ and the value $Y$ otherwise, whenever it can be determined whether $Q.$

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

$Q$ stands for statements in §1 and §3, and for a mapping in §6. $M_\tau$ (§6.3) is a mapping, although $M$ stands for
tuples.

As in §1.1.1.4, universal quantifiers at the very left of a *given* or a fact are omitted. $P \curlywedge Q \curlywedge R$
stands for $(P \curlywedge Q) \curlywedge R$ if $P,$ $Q$ and $R$ are statements, and likewise for $\curlyvee.$

## 2. The forms of numbers, signs and tuples

**Simple things.** $W$ is called ***simple*** if $W \doteq 0 \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon.$
$\mathrm{Simple}(W)$ stands for this statement.

So everything is of exactly one of three forms: it is *simple*, or it is $k\texttt{+1},$ or it is $X :: L.$
R3 is induction for all numbers, signs and tuples together. R4 says that the three forms exclude each other.

**R3 (induction on everything).**
$\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1})) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge X\ H(X).$

*Proof.* Suppose that
$\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1})) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)).$

1 *Numbers.*

2 $0 \doteq 0$ [equality], so $0 \doteq 0 \curlyvee 0\text{ is a sign} \curlyvee 0 \doteq \varepsilon$ [by $\curlyvee$ introduction, twice], so $\mathrm{Simple}(0)$ [definition of $\mathrm{Simple}$].

3 $\mathrm{Simple}(0) \Rightarrow H(0)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $0$ for $W$].

4 $H(0)$ [by $\Rightarrow$ elimination, from 3 and 2].

5 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\curlywedge$ elimination, from the supposition of the proof].

6 $\bigwedge k\ H(k)$ [N2, from 4 and 5].

7 *Signs.*

> 8 **Any** sign $X.$
>
> 9 $X \doteq 0 \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ introduction, twice, from above], so $\mathrm{Simple}(X)$ [definition of $\mathrm{Simple}$].
>
> 10 $\mathrm{Simple}(X) \Rightarrow H(X)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $X$ for $W$].
>
> 11 $H(X)$ [by $\Rightarrow$ elimination, from 10 and 9].

12 $H(X)$ for every sign $X$ [by $\bigwedge$ introduction, which ends 8].

13 *Tuples.*

14 $\varepsilon \doteq \varepsilon$ [equality], so $\varepsilon \doteq 0 \curlyvee \varepsilon\text{ is a sign} \curlyvee \varepsilon \doteq \varepsilon$ [by $\curlyvee$ introduction], so $\mathrm{Simple}(\varepsilon)$ [definition of $\mathrm{Simple}$].

15 $\mathrm{Simple}(\varepsilon) \Rightarrow H(\varepsilon)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $\varepsilon$ for $W$].

16 $H(\varepsilon)$ [by $\Rightarrow$ elimination, from 15 and 14].

> 17 **Any** $X$ and any tuple $L.$
>
> > 18 **Suppose** $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L).$
> >
> > 19 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X\text{ is a tuple}$ [G1].
> >
> > > 20 **Case** $X$ is a number.
> > >
> > > 21 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $k,$ from 6 and the case 20].
> >
> > > 22 **Case** $X$ is a sign.
> > >
> > > 23 $H(X)$ [by $\bigwedge$ elimination, from 12 and the case 22].
> >
> > > 24 **Case** $X$ is a tuple.
> > >
> > > 25 $\sharp$ [by $\curlywedge$ elimination on the supposition 18, then $\Rightarrow$ elimination, from the case 24].
> > >
> > > 26 $H(X)$ [by $\sharp$ elimination, from above].
> >
> > 27 $H(X)$ [by $\curlyvee$ elimination on 19, twice, which ends 20, 22 and 24].
> >
> > 28 $H(X) \curlywedge H(L)$ [by $\curlywedge$ elimination on the supposition 18, then $\curlywedge$ introduction, from above].
> >
> > 29 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination].
> >
> > 30 $H(X :: L)$ [by $\Rightarrow$ elimination, from 29 and 28].
>
> 31 $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 18].

32 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 17].

> 33 **Any** tuples $M$ and $L.$
>
> 34 $H(M) \curlywedge H(L) \Rightarrow H(M :: L)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $M$ for $X$].

35 $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [by $\bigwedge$ introduction, which ends 33].

36 $\bigwedge L\ H(L)$ [T2, from 16, 32 and 35].

> 37 **Any** $X.$
>
> 38 $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X\text{ is a tuple}$ [G1].
>
> > 39 **Case** $X$ is a number.
> >
> > 40 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $k,$ from 6 and the case 39].
>
> > 41 **Case** $X$ is a sign.
> >
> > 42 $H(X)$ [by $\bigwedge$ elimination, from 12 and the case 41].
>
> > 43 **Case** $X$ is a tuple.
> >
> > 44 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 36 and the case 43].
>
> 45 $H(X)$ [by $\curlyvee$ elimination on 38, twice, which ends 39, 41 and 43].

46 $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, which ends 37].

47 If the supposition of the proof is true, then 46 is true [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

**R4 (the forms exclude each other).**

1. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1}.$
2. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L.$
3. $k\texttt{+1} \mathrel{\sim\doteq} X :: L.$

*Proof of part 1.* Let $W$ be anything and $k$ any number. Suppose that $\mathrm{Simple}(W).$

1 $k\texttt{+1}$ is a number [N1].

2 $W \doteq 0 \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon$ [definition of $\mathrm{Simple},$ from the supposition of the proof].

> 3 **Case** $W \doteq 0.$
>
> 4 $k\texttt{+1} \mathrel{\sim\doteq} 0$ [N4], so $0 \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 1].
>
> 5 $W \mathrel{\sim\doteq} k\texttt{+1}$ [equality, from above and the case 3].

> 6 **Case** $W$ is a sign.
>
> 7 $k\texttt{+1}\text{ is a number} \Rightarrow \sim\negthinspace (k\texttt{+1}\text{ is a sign})$ [G1].
>
> 8 $\sim\negthinspace (k\texttt{+1}\text{ is a sign})$ [by $\Rightarrow$ elimination, from 7 and 1].
>
> 9 $W \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 6 and 8].

> 10 **Case** $W \doteq \varepsilon.$
>
> 11 $k\texttt{+1}\text{ is a number} \Rightarrow \sim\negthinspace (k\texttt{+1}\text{ is a tuple})$ [G1].
>
> 12 $\sim\negthinspace (k\texttt{+1}\text{ is a tuple})$ [by $\Rightarrow$ elimination, from 11 and 1].
>
> 13 $\varepsilon$ is a tuple [T1].
>
> 14 $\varepsilon \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, from 13 and 12].
>
> 15 $W \mathrel{\sim\doteq} k\texttt{+1}$ [equality, from above and the case 10].

16 $W \mathrel{\sim\doteq} k\texttt{+1}$ [by $\curlyvee$ elimination on 2, twice, which ends 3, 6 and 10].

17 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1}$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

18 $\bigwedge W\ \bigwedge k\ (\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1})$ [by $\bigwedge$ introduction, which ends the scope of $W$ and $k$]. ∎

*Proof of part 2.* Let $W$ and $X$ be anything and $L$ any tuple. Suppose that $\mathrm{Simple}(W).$

1 $X :: L$ is a tuple [T1].

2 $W \doteq 0 \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon$ [definition of $\mathrm{Simple},$ from the supposition of the proof].

> 3 **Case** $W \doteq 0.$
>
> 4 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a number})$ [G1].
>
> 5 $\sim\negthinspace (X :: L\text{ is a number})$ [by $\Rightarrow$ elimination, from 4 and 1].
>
> 6 $0$ is a number [N1].
>
> 7 $0 \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a number, from 6 and 5].
>
> 8 $W \mathrel{\sim\doteq} X :: L$ [equality, from above and the case 3].

> 9 **Case** $W$ is a sign.
>
> 10 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a sign})$ [G1].
>
> 11 $\sim\negthinspace (X :: L\text{ is a sign})$ [by $\Rightarrow$ elimination, from 10 and 1].
>
> 12 $W \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 9 and 11].

> 13 **Case** $W \doteq \varepsilon.$
>
> 14 $X :: L \mathrel{\sim\doteq} \varepsilon$ [T4], so $\varepsilon \mathrel{\sim\doteq} X :: L$ [C8, part 1].
>
> 15 $W \mathrel{\sim\doteq} X :: L$ [equality, from above and the case 13].

16 $W \mathrel{\sim\doteq} X :: L$ [by $\curlyvee$ elimination on 2, twice, which ends 3, 9 and 13].

17 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

18 $\bigwedge W\ \bigwedge X\ \bigwedge L\ (\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $X$ and $L$]. ∎

*Proof of part 3.* Let $k$ be any number, $X$ anything, and $L$ any tuple.

1 $k\texttt{+1}$ is a number [N1].

2 $X :: L$ is a tuple [T1].

3 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a number})$ [G1].

4 $\sim\negthinspace (X :: L\text{ is a number})$ [by $\Rightarrow$ elimination, from 3 and 2].

5 $k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a number, from 1 and 4].

6 $\bigwedge k\ \bigwedge X\ \bigwedge L\ k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [by $\bigwedge$ introduction, which ends the scope of $k,$ $X$ and $L$]. ∎

## 3. Records

### 3.1 What is to be defined

We want to define a mapping $D$ with two arguments $X$ and $Y,$ by recursion on $X.$ $Y$ is called the second argument. We
suppose that the mappings $A,$ $B,$ $b,$ $C,$ $c$ and $d$ have already been defined. Their values are used as follows:

- $A(W, Y)$ is the value for a *simple* $W.$
- $B(k, Y, V)$ is the value for $k\texttt{+1}$ if $V$ is the value for $k$ with $b(k, Y)$ as the second argument.
- $C(X, L, Y, V_1, V_2)$ is the value for $X :: L$ if $V_1$ is the value for $X$ with $c(X, L, Y)$ as the second argument, and $V_2$ is the value for $L$ with $d(X, L, Y)$ as the second argument.

So $D$ shall fulfill the following equations. In the first one, $W$ is *simple*:

1. $D(W, Y) \doteq A(W, Y).$
2. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$
3. $D(X :: L, Y) \doteq C(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))).$

These equations are not a definition of $D,$ because $D$ stands on both sides. The idea is to write the calculation of a
value down in a tuple.

**Example.** Let $A(W, Y)$ be $0,$ let $B(k, Y, V)$ be $V\texttt{+1}\texttt{+1},$ and let $b(k, Y)$ be $Y.$ Then the value for $k\texttt{+1}$ is
the value for $k,$ increased by 2. The calculation of the value for $2,$ with $0$ as the second argument, is the
following tuple of triples:

$$((2, 0, 4),\ (1, 0, 2),\ (0, 0, 0))$$

A triple $(W, Y, V)$ says that $V$ is the value for $W$ and $Y.$ For each triple in the tuple, the triples that are
needed for it are in the tuple too: for $(2, 0, 4),$ this is $(1, 0, 2),$ for $(1, 0, 2),$ it is $(0, 0, 0),$ and
$(0, 0, 0)$ needs none. Such a tuple is called a *record*.

### 3.2 Definitions

**Steps.** Let $P(X, Y, V)$ be any statement about $X,$ $Y$ and $V.$ $\mathrm{Step}(P; W, Y, V)$ says that $V$ is
obtained as the equations require, if the values that they use are those with $P.$ It has one part for each of the three forms
of $W,$ which are: *simple*, $k\texttt{+1},$ and $X :: L.$

- $\mathrm{Step}^1(P; W, Y, V)$ stands for: $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y).$
- $\mathrm{Step}^2(P; W, Y, V)$ stands for: $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
- $\mathrm{Step}^3(P; W, Y, V)$ stands for: $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
- $\mathrm{Step}(P; W, Y, V)$ stands for: $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V).$

Two statements are used for $P$: one in the definition of records, and one in the definition of values.

**Records.** If $P(X, Y, V)$ is $(X, Y, V) \in \tau,$ we write $\mathrm{Step}(\tau; W, Y, V)$ for $\mathrm{Step}(P; W, Y, V),$ and
likewise for the three parts. A tuple $\tau$ is called a ***record*** if
$\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V)).$ $\mathrm{Rec}(\tau)$ stands for this statement.
A record can have components that are not triples. Nothing is said about them, and they do no harm.

**Values.** $\mathrm{Val}(W, Y, V)$ stands for: $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau).$ If $P$ is this statement, we
write $\mathrm{Step}(\mathrm{Val}; W, Y, V).$

### 3.3 Facts about steps

R5 says what $\mathrm{Step}(P; W, Y, V)$ means if $W$ has one of the three forms. R6 says that $\mathrm{Step}(P; W, Y, V)$ remains true if $P$ is
replaced by a statement $P'$ that is true whenever $P$ is.

**R5 (steps for the three forms).** Let $P(X, Y, V)$ be any statement about $X,$ $Y$ and $V.$

1. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Leftrightarrow V \doteq A(W, Y)).$
2. $\mathrm{Step}(P; k\texttt{+1}, Y, V) \Leftrightarrow \bigvee V_1\ (P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
3. $\mathrm{Step}(P; X :: L, Y, V) \Leftrightarrow \bigvee V_1\ \bigvee V_2\ (P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

*Proof of part 1.* Let $W,$ $Y$ and $V$ be anything. Suppose that $\mathrm{Simple}(W).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Step}(P; W, Y, V).$
>
> 3 $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
>
> > 4 **Case** $\mathrm{Step}^1(P; W, Y, V).$
> >
> > 5 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step}^1,$ from the case 4].
> >
> > 6 $V \doteq A(W, Y)$ [by $\curlywedge$ elimination, from above].
>
> > 7 **Case** $\mathrm{Step}^2(P; W, Y, V).$
> >
> > 8 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 7].
> >
> > > 9 **Some** $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
> > >
> > > 10 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1}$ [R4, part 1].
> > >
> > > 11 $W \mathrel{\sim\doteq} k\texttt{+1}$ [by $\Rightarrow$ elimination, from 10 and the supposition of the proof].
> > >
> > > 12 $\sharp$ [by $\curlywedge$ elimination on the choice in 9, then $\Rightarrow$ elimination, from 11].
> > >
> > > 13 $V \doteq A(W, Y)$ [by $\sharp$ elimination, from above].
> >
> > 14 $V \doteq A(W, Y)$ [by $\bigvee$ elimination on 8, twice, which ends 9. The letters $k$ and $V_1$ are not free in this statement].
>
> > 15 **Case** $\mathrm{Step}^3(P; W, Y, V).$
> >
> > 16 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 15].
> >
> > > 17 **Some** $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> > >
> > > 18 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [R4, part 2].
> > >
> > > 19 $W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ elimination, from 18 and the supposition of the proof].
> > >
> > > 20 $\sharp$ [by $\curlywedge$ elimination on the choice in 17, then $\Rightarrow$ elimination, from 19].
> > >
> > > 21 $V \doteq A(W, Y)$ [by $\sharp$ elimination, from above].
> >
> > 22 $V \doteq A(W, Y)$ [by $\bigvee$ elimination on 16, four times, which ends 17. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
>
> 23 $V \doteq A(W, Y)$ [by $\curlyvee$ elimination on 3, twice, which ends 4, 7 and 15].

24 $\mathrm{Step}(P; W, Y, V) \Rightarrow V \doteq A(W, Y)$ [by $\Rightarrow$ introduction, which ends 2].

25 *From right to left.*

> 26 **Suppose** $V \doteq A(W, Y).$
>
> 27 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from the supposition of the proof and the supposition 26].
>
> 28 $\mathrm{Step}^1(P; W, Y, V)$ [definition of $\mathrm{Step}^1,$ from above].
>
> 29 $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
>
> 30 $\mathrm{Step}(P; W, Y, V)$ [definition of $\mathrm{Step},$ from above].

31 $V \doteq A(W, Y) \Rightarrow \mathrm{Step}(P; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 26].

32 $\mathrm{Step}(P; W, Y, V) \Leftrightarrow V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from 24 and 31].

33 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Leftrightarrow V \doteq A(W, Y))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

34 This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y$ and $V$]. ∎

*Proof of part 2.* Let $k$ be any number, and let $Y$ and $V$ be anything. Let $Q(V)$ be the right side:
$\bigvee V_1\ (P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Step}(P; k\texttt{+1}, Y, V).$
>
> 3 $\mathrm{Step}^1(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^2(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^3(P; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step},$ from above].
>
> > 4 **Case** $\mathrm{Step}^1(P; k\texttt{+1}, Y, V).$
> >
> > 5 $\mathrm{Simple}(k\texttt{+1}) \curlywedge V \doteq A(k\texttt{+1}, Y)$ [definition of $\mathrm{Step}^1,$ from the case 4].
> >
> > 6 $\mathrm{Simple}(k\texttt{+1})$ [by $\curlywedge$ elimination, from above].
> >
> > 7 $\mathrm{Simple}(k\texttt{+1}) \Rightarrow k\texttt{+1} \mathrel{\sim\doteq} k\texttt{+1}$ [R4, part 1, with $k\texttt{+1}$ for $W$].
> >
> > 8 $k\texttt{+1} \mathrel{\sim\doteq} k\texttt{+1}$ [by $\Rightarrow$ elimination, from 7 and 6].
> >
> > 9 $k\texttt{+1} \doteq k\texttt{+1}$ [equality].
> >
> > 10 $\sharp$ [by $\Rightarrow$ elimination, from 8 and 9].
> >
> > 11 $Q(V)$ [by $\sharp$ elimination, from above].
>
> > 12 **Case** $\mathrm{Step}^2(P; k\texttt{+1}, Y, V).$
> >
> > 13 $\bigvee j\ \bigvee V_1\ (k\texttt{+1} \doteq j\texttt{+1} \curlywedge P(j, b(j, Y), V_1) \curlywedge V \doteq B(j, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 12].
> >
> > > 14 **Some** $j$ and $V_1$ such that $k\texttt{+1} \doteq j\texttt{+1} \curlywedge P(j, b(j, Y), V_1) \curlywedge V \doteq B(j, Y, V_1).$
> > >
> > > 15 $k \doteq j$ [by $\curlywedge$ elimination on the choice in 14, then N5].
> > >
> > > 16 $P(k, b(k, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 14, then equality, from 15].
> > >
> > > 17 $V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 14, then equality, from 15].
> > >
> > > 18 $P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ introduction, from 16 and 17].
> > >
> > > 19 $Q(V)$ [by $\bigvee$ introduction, from above].
> >
> > 20 $Q(V)$ [by $\bigvee$ elimination on 13, twice, which ends 14. The letters $j$ and $V_1$ are not free in this statement].
>
> > 21 **Case** $\mathrm{Step}^3(P; k\texttt{+1}, Y, V).$
> >
> > 22 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (k\texttt{+1} \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 21].
> >
> > > 23 **Some** $X,$ $L,$ $V_1$ and $V_2$ such that $k\texttt{+1} \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> > >
> > > 24 $k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [R4, part 3].
> > >
> > > 25 $\sharp$ [by $\curlywedge$ elimination on the choice in 23, then $\Rightarrow$ elimination, from 24].
> > >
> > > 26 $Q(V)$ [by $\sharp$ elimination, from above].
> >
> > 27 $Q(V)$ [by $\bigvee$ elimination on 22, four times, which ends 23. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
>
> 28 $Q(V)$ [by $\curlyvee$ elimination on 3, twice, which ends 4, 12 and 21].

29 $\mathrm{Step}(P; k\texttt{+1}, Y, V) \Rightarrow Q(V)$ [by $\Rightarrow$ introduction, which ends 2].

30 *From right to left.*

> 31 **Suppose** $Q(V),$ that is, $\bigvee V_1\ (P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
>
> > 32 **Some** $V_1$ such that $P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
> >
> > 33 $k\texttt{+1} \doteq k\texttt{+1}$ [equality].
> >
> > 34 $k\texttt{+1} \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 32, then $\curlywedge$ introduction, twice, from 33].
> >
> > 35 $\bigvee j\ \bigvee V_1\ (k\texttt{+1} \doteq j\texttt{+1} \curlywedge P(j, b(j, Y), V_1) \curlywedge V \doteq B(j, Y, V_1))$ [by $\bigvee$ introduction, twice, with $k$ for $j,$ from above and the introduction of $k$].
> >
> > 36 $\mathrm{Step}^2(P; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step}^2,$ from above].
> >
> > 37 $\mathrm{Step}^1(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^2(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^3(P; k\texttt{+1}, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
> >
> > 38 $\mathrm{Step}(P; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step},$ from above].
>
> 39 $\mathrm{Step}(P; k\texttt{+1}, Y, V)$ [by $\bigvee$ elimination on the supposition 31, which ends 32. The letter $V_1$ is not free in this statement].

40 $Q(V) \Rightarrow \mathrm{Step}(P; k\texttt{+1}, Y, V)$ [by $\Rightarrow$ introduction, which ends 31].

41 $\mathrm{Step}(P; k\texttt{+1}, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 29 and 40].

42 This holds for every number $k,$ and for all $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $k,$ $Y$ and $V$]. ∎

*Proof of part 3.* Let $X,$ $Y$ and $V$ be anything, and $L$ any tuple. Let $Q(V)$ be the right side:
$\bigvee V_1\ \bigvee V_2\ (P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Step}(P; X :: L, Y, V).$
>
> 3 $\mathrm{Step}^1(P; X :: L, Y, V) \curlyvee \mathrm{Step}^2(P; X :: L, Y, V) \curlyvee \mathrm{Step}^3(P; X :: L, Y, V)$ [definition of $\mathrm{Step},$ from above].
>
> > 4 **Case** $\mathrm{Step}^1(P; X :: L, Y, V).$
> >
> > 5 $\mathrm{Simple}(X :: L) \curlywedge V \doteq A(X :: L, Y)$ [definition of $\mathrm{Step}^1,$ from the case 4].
> >
> > 6 $\mathrm{Simple}(X :: L)$ [by $\curlywedge$ elimination, from above].
> >
> > 7 $\mathrm{Simple}(X :: L) \Rightarrow X :: L \mathrel{\sim\doteq} X :: L$ [R4, part 2, with $X :: L$ for $W$].
> >
> > 8 $X :: L \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ elimination, from 7 and 6].
> >
> > 9 $X :: L \doteq X :: L$ [equality].
> >
> > 10 $\sharp$ [by $\Rightarrow$ elimination, from 8 and 9].
> >
> > 11 $Q(V)$ [by $\sharp$ elimination, from above].
>
> > 12 **Case** $\mathrm{Step}^2(P; X :: L, Y, V).$
> >
> > 13 $\bigvee k\ \bigvee V_1\ (X :: L \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 12].
> >
> > > 14 **Some** $k$ and $V_1$ such that $X :: L \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
> > >
> > > 15 $k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [R4, part 3].
> > >
> > > 16 $X :: L \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 1, from above].
> > >
> > > 17 $\sharp$ [by $\curlywedge$ elimination on the choice in 14, then $\Rightarrow$ elimination, from 16].
> > >
> > > 18 $Q(V)$ [by $\sharp$ elimination, from above].
> >
> > 19 $Q(V)$ [by $\bigvee$ elimination on 13, twice, which ends 14. The letters $k$ and $V_1$ are not free in this statement].
>
> > 20 **Case** $\mathrm{Step}^3(P; X :: L, Y, V).$
> >
> > 21 $\bigvee Z\ \bigvee M\ \bigvee V_1\ \bigvee V_2\ (X :: L \doteq Z :: M \curlywedge P(Z, c(Z, M, Y), V_1) \curlywedge P(M, d(Z, M, Y), V_2) \curlywedge V \doteq C(Z, M, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 20].
> >
> > > 22 **Some** $Z,$ $M,$ $V_1$ and $V_2$ such that $X :: L \doteq Z :: M \curlywedge P(Z, c(Z, M, Y), V_1) \curlywedge P(M, d(Z, M, Y), V_2) \curlywedge V \doteq C(Z, M, Y, V_1, V_2).$
> > >
> > > 23 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on the choice in 22, then T5].
> > >
> > > 24 $P(X, c(X, L, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 22 and on 23, then equality].
> > >
> > > 25 $P(L, d(X, L, Y), V_2)$ [by $\curlywedge$ elimination on the choice in 22 and on 23, then equality].
> > >
> > > 26 $V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 22 and on 23, then equality].
> > >
> > > 27 $P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 24, 25 and 26].
> > >
> > > 28 $Q(V)$ [by $\bigvee$ introduction, twice, from above].
> >
> > 29 $Q(V)$ [by $\bigvee$ elimination on 21, four times, which ends 22. The letters $Z,$ $M,$ $V_1$ and $V_2$ are not free in this statement].
>
> 30 $Q(V)$ [by $\curlyvee$ elimination on 3, twice, which ends 4, 12 and 20].

31 $\mathrm{Step}(P; X :: L, Y, V) \Rightarrow Q(V)$ [by $\Rightarrow$ introduction, which ends 2].

32 *From right to left.*

> 33 **Suppose** $Q(V),$ that is, $\bigvee V_1\ \bigvee V_2\ (P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
>
> > 34 **Some** $V_1$ and $V_2$ such that $P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> >
> > 35 $X :: L \doteq X :: L$ [equality].
> >
> > 36 $X :: L \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 34, then $\curlywedge$ introduction, three times, from 35].
> >
> > 37 $\bigvee Z\ \bigvee M\ \bigvee V_1\ \bigvee V_2\ (X :: L \doteq Z :: M \curlywedge P(Z, c(Z, M, Y), V_1) \curlywedge P(M, d(Z, M, Y), V_2) \curlywedge V \doteq C(Z, M, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, with $X$ for $Z$ and $L$ for $M,$ from above and the introduction of $X$ and $L$].
> >
> > 38 $\mathrm{Step}^3(P; X :: L, Y, V)$ [definition of $\mathrm{Step}^3,$ from above].
> >
> > 39 $\mathrm{Step}^1(P; X :: L, Y, V) \curlyvee \mathrm{Step}^2(P; X :: L, Y, V) \curlyvee \mathrm{Step}^3(P; X :: L, Y, V)$ [by $\curlyvee$ introduction, from above].
> >
> > 40 $\mathrm{Step}(P; X :: L, Y, V)$ [definition of $\mathrm{Step},$ from above].
>
> 41 $\mathrm{Step}(P; X :: L, Y, V)$ [by $\bigvee$ elimination on the supposition 33, twice, which ends 34. The letters $V_1$ and $V_2$ are not free in this statement].

42 $Q(V) \Rightarrow \mathrm{Step}(P; X :: L, Y, V)$ [by $\Rightarrow$ introduction, which ends 33].

43 $\mathrm{Step}(P; X :: L, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 31 and 42].

44 This holds for all $X,$ $Y$ and $V,$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $V$ and $L$]. ∎

**R6 (from** $P$ **to** $P'$**).** Let $P(X, Y, V)$ and $P'(X, Y, V)$ be any statements about $X,$ $Y$ and $V.$

$\bigwedge X\ \bigwedge Y\ \bigwedge V\ (P(X, Y, V) \Rightarrow P'(X, Y, V)) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Rightarrow \mathrm{Step}(P'; W, Y, V)).$

*Proof.* Let $W,$ $Y$ and $V$ be anything. Suppose that
$\bigwedge X\ \bigwedge Y\ \bigwedge V\ (P(X, Y, V) \Rightarrow P'(X, Y, V)).$ Suppose that
$\mathrm{Step}(P; W, Y, V).$

1 $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V)$ [definition of $\mathrm{Step},$ from the second supposition of the proof].

> 2 **Case** $\mathrm{Step}^1(P; W, Y, V).$
>
> 3 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step}^1,$ from the case 2].
>
> 4 $\mathrm{Step}^1(P'; W, Y, V)$ [definition of $\mathrm{Step}^1,$ from above].
>
> 5 $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].

> 6 **Case** $\mathrm{Step}^2(P; W, Y, V).$
>
> 7 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 6].
>
> > 8 **Some** $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
> >
> > 9 $P(k, b(k, Y), V_1) \Rightarrow P'(k, b(k, Y), V_1)$ [by $\bigwedge$ elimination, with $k$ for $X,$ $b(k, Y)$ for $Y,$ and $V_1$ for $V,$ from the first supposition of the proof].
> >
> > 10 $P'(k, b(k, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 8, then $\Rightarrow$ elimination, from 9].
> >
> > 11 $W \doteq k\texttt{+1} \curlywedge P'(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 8, then $\curlywedge$ introduction, twice, from 10].
> >
> > 12 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P'(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, twice, from above].
> >
> > 13 $\mathrm{Step}^2(P'; W, Y, V)$ [definition of $\mathrm{Step}^2,$ from above].
> >
> > 14 $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
>
> 15 $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\bigvee$ elimination on 7, twice, which ends 8. The letters $k$ and $V_1$ are not free in this statement].

> 16 **Case** $\mathrm{Step}^3(P; W, Y, V).$
>
> 17 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 16].
>
> > 18 **Some** $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> >
> > 19 $P(X, c(X, L, Y), V_1) \Rightarrow P'(X, c(X, L, Y), V_1)$ [by $\bigwedge$ elimination, with $c(X, L, Y)$ for $Y,$ and $V_1$ for $V,$ from the first supposition of the proof].
> >
> > 20 $P'(X, c(X, L, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 18, then $\Rightarrow$ elimination, from 19].
> >
> > 21 $P(L, d(X, L, Y), V_2) \Rightarrow P'(L, d(X, L, Y), V_2)$ [by $\bigwedge$ elimination, with $L$ for $X,$ $d(X, L, Y)$ for $Y,$ and $V_2$ for $V,$ from the first supposition of the proof].
> >
> > 22 $P'(L, d(X, L, Y), V_2)$ [by $\curlywedge$ elimination on the choice in 18, then $\Rightarrow$ elimination, from 21].
> >
> > 23 $W \doteq X :: L \curlywedge P'(X, c(X, L, Y), V_1) \curlywedge P'(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 18, then $\curlywedge$ introduction, three times, from 20 and 22].
> >
> > 24 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P'(X, c(X, L, Y), V_1) \curlywedge P'(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, from above].
> >
> > 25 $\mathrm{Step}^3(P'; W, Y, V)$ [definition of $\mathrm{Step}^3,$ from above].
> >
> > 26 $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ introduction, from above].
>
> 27 $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\bigvee$ elimination on 17, four times, which ends 18. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].

28 $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ elimination on 1, twice, which ends 2, 6 and 16].

29 $\mathrm{Step}(P'; W, Y, V)$ [definition of $\mathrm{Step},$ from above].

30 $\mathrm{Step}(P; W, Y, V) \Rightarrow \mathrm{Step}(P'; W, Y, V)$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

31 $\bigwedge X\ \bigwedge Y\ \bigwedge V\ (P(X, Y, V) \Rightarrow P'(X, Y, V)) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Rightarrow \mathrm{Step}(P'; W, Y, V))$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

32 This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y$ and $V$]. ∎

### 3.4 Facts about records

A value for $X :: L$ needs a record for $X$ and a record for $L.$ R7 is used to put both into one tuple. Joined tuples
(§1.1.3.6) cannot be used for this, because they are defined by recursion.

**R7 (putting two tuples together).** $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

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

**R8 (records).**

1. $\mathrm{Rec}(\varepsilon).$
2. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec}((W, Y, V) :: \sigma).$
3. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec}(\rho).$

*Proof of part 1.*

> 1 **Any** $W,$ $Y$ and $V.$
>
> > 2 **Suppose** $(W, Y, V) \in \varepsilon.$
> >
> > 3 $\sim\negthinspace ((W, Y, V) \in \varepsilon)$ [T6, part 1].
> >
> > 4 $\sharp$ [by $\Rightarrow$ elimination, from 3 and the supposition 2].
> >
> > 5 $\mathrm{Step}(\varepsilon; W, Y, V)$ [by $\sharp$ elimination, from above].
>
> 6 $(W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step}(\varepsilon; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 2].

7 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step}(\varepsilon; W, Y, V))$ [by $\bigwedge$ introduction, which ends 1].

8 $\mathrm{Rec}(\varepsilon)$ [definition of $\mathrm{Rec},$ from above]. ∎

*Proof of part 2.* Let $W,$ $Y$ and $V$ be anything, and $\sigma$ any tuple. Let $\tau$ be $(W, Y, V) :: \sigma.$
Suppose that $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V).$

1 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \sigma \Rightarrow \mathrm{Step}(\sigma; W', Y', V'))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec}$].

> 2 **Any** $X,$ $Z$ and $U.$
>
> > 3 **Suppose** $(X, Z, U) \in \sigma.$
> >
> > 4 $(X, Z, U) \doteq (W, Y, V) \curlyvee (X, Z, U) \in \sigma$ [by $\curlyvee$ introduction, from above].
> >
> > 5 $(X, Z, U) \in \tau$ [T6, part 2, from right to left, from above].
>
> 6 $(X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \tau$ [by $\Rightarrow$ introduction, which ends 3].

7 $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \tau)$ [by $\bigwedge$ introduction, which ends 2].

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
> > > 13 $\mathrm{Step}(\sigma; W', Y', V')$ [by $\curlywedge$ elimination on the supposition of the proof and on 12, then equality].
> >
> > > 14 **Case** $(W', Y', V') \in \sigma.$
> > >
> > > 15 $(W', Y', V') \in \sigma \Rightarrow \mathrm{Step}(\sigma; W', Y', V')$ [by $\bigwedge$ elimination, from 1].
> > >
> > > 16 $\mathrm{Step}(\sigma; W', Y', V')$ [by $\Rightarrow$ elimination, from 15 and the case 14].
> >
> > 17 $\mathrm{Step}(\sigma; W', Y', V')$ [by $\curlyvee$ elimination on 10, which ends 11 and 14].
> >
> > 18 $\mathrm{Step}(\sigma; W', Y', V') \Rightarrow \mathrm{Step}(\tau; W', Y', V')$ [R6, from 7].
> >
> > 19 $\mathrm{Step}(\tau; W', Y', V')$ [by $\Rightarrow$ elimination, from 18 and 17].
>
> 20 $(W', Y', V') \in \tau \Rightarrow \mathrm{Step}(\tau; W', Y', V')$ [by $\Rightarrow$ introduction, which ends 9].

21 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \tau \Rightarrow \mathrm{Step}(\tau; W', Y', V'))$ [by $\bigwedge$ introduction, which ends 8].

22 $\mathrm{Rec}(\tau)$ [definition of $\mathrm{Rec},$ from above].

23 $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec}((W, Y, V) :: \sigma)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

24 This holds for all $W,$ $Y$ and $V,$ and every tuple $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y,$ $V$ and $\sigma$]. ∎

*Proof of part 3.* Let $\sigma,$ $\tau$ and $\rho$ be any tuples. Suppose that
$\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

1 $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination on the supposition of the proof].

2 *More values.*

> 3 **Any** $X,$ $Z$ and $U.$
>
> > 4 **Suppose** $(X, Z, U) \in \sigma.$
> >
> > 5 $(X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\curlyvee$ introduction, from above].
> >
> > 6 $(X, Z, U) \in \rho \Leftrightarrow (X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\bigwedge$ elimination, with $(X, Z, U)$ for $U,$ from 1].
> >
> > 7 $(X, Z, U) \in \rho$ [by $\curlywedge$ elimination on 6, then $\Rightarrow$ elimination, from 5].
>
> 8 $(X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \rho$ [by $\Rightarrow$ introduction, which ends 4].

9 $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \rho)$ [by $\bigwedge$ introduction, which ends 3].

> 10 **Any** $X,$ $Z$ and $U.$
>
> > 11 **Suppose** $(X, Z, U) \in \tau.$
> >
> > 12 $(X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\curlyvee$ introduction, from above].
> >
> > 13 $(X, Z, U) \in \rho \Leftrightarrow (X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\bigwedge$ elimination, with $(X, Z, U)$ for $U,$ from 1].
> >
> > 14 $(X, Z, U) \in \rho$ [by $\curlywedge$ elimination on 13, then $\Rightarrow$ elimination, from 12].
>
> 15 $(X, Z, U) \in \tau \Rightarrow (X, Z, U) \in \rho$ [by $\Rightarrow$ introduction, which ends 11].

16 $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \tau \Rightarrow (X, Z, U) \in \rho)$ [by $\bigwedge$ introduction, which ends 10].

> 17 **Any** $W,$ $Y$ and $V.$
>
> > 18 **Suppose** $(W, Y, V) \in \rho.$
> >
> > 19 $(W, Y, V) \in \rho \Leftrightarrow (W, Y, V) \in \sigma \curlyvee (W, Y, V) \in \tau$ [by $\bigwedge$ elimination, with $(W, Y, V)$ for $U,$ from 1].
> >
> > 20 $(W, Y, V) \in \sigma \curlyvee (W, Y, V) \in \tau$ [by $\curlywedge$ elimination on 19, then $\Rightarrow$ elimination, from the supposition 18].
> >
> > > 21 **Case** $(W, Y, V) \in \sigma.$
> > >
> > > 22 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \sigma \Rightarrow \mathrm{Step}(\sigma; W, Y, V))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec}$].
> > >
> > > 23 $(W, Y, V) \in \sigma \Rightarrow \mathrm{Step}(\sigma; W, Y, V)$ [by $\bigwedge$ elimination, from above].
> > >
> > > 24 $\mathrm{Step}(\sigma; W, Y, V)$ [by $\Rightarrow$ elimination, from 23 and the case 21].
> > >
> > > 25 $\mathrm{Step}(\sigma; W, Y, V) \Rightarrow \mathrm{Step}(\rho; W, Y, V)$ [R6, from 9].
> > >
> > > 26 $\mathrm{Step}(\rho; W, Y, V)$ [by $\Rightarrow$ elimination, from 25 and 24].
> >
> > > 27 **Case** $(W, Y, V) \in \tau.$
> > >
> > > 28 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec}$].
> > >
> > > 29 $(W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V)$ [by $\bigwedge$ elimination, from above].
> > >
> > > 30 $\mathrm{Step}(\tau; W, Y, V)$ [by $\Rightarrow$ elimination, from 29 and the case 27].
> > >
> > > 31 $\mathrm{Step}(\tau; W, Y, V) \Rightarrow \mathrm{Step}(\rho; W, Y, V)$ [R6, from 16].
> > >
> > > 32 $\mathrm{Step}(\rho; W, Y, V)$ [by $\Rightarrow$ elimination, from 31 and 30].
> >
> > 33 $\mathrm{Step}(\rho; W, Y, V)$ [by $\curlyvee$ elimination on 20, which ends 21 and 27].
>
> 34 $(W, Y, V) \in \rho \Rightarrow \mathrm{Step}(\rho; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 18].

35 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \rho \Rightarrow \mathrm{Step}(\rho; W, Y, V))$ [by $\bigwedge$ introduction, which ends 17].

36 $\mathrm{Rec}(\rho)$ [definition of $\mathrm{Rec},$ from above].

37 $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec}(\rho)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

38 This holds for all tuples $\sigma,$ $\tau$ and $\rho$ [by $\bigwedge$ introduction, which ends the scope of $\sigma,$ $\tau$ and $\rho$]. ∎

## 4. Exactly one value

$\mathrm{Val}(W, Y, V)$ says that there is a record in which $V$ is the value for $W$ and $Y.$ R9 says that these values fulfill
the equations of §3.1, and R10 that there is exactly one of them for all $W$ and $Y.$

**R9 (values and steps).** $\mathrm{Val}(W, Y, V) \Leftrightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V).$

*Proof.* Let $W,$ $Y$ and $V$ be anything.

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val}(W, Y, V).$
>
> 3 $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau)$ [definition of $\mathrm{Val},$ from above].
>
> > 4 **Some** $\tau$ such that $\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau.$
> >
> > > 5 **Any** $X,$ $Z$ and $U.$
> > >
> > > > 6 **Suppose** $(X, Z, U) \in \tau.$
> > > >
> > > > 7 $\mathrm{Rec}(\tau) \curlywedge (X, Z, U) \in \tau$ [by $\curlywedge$ elimination on the choice in 4, then $\curlywedge$ introduction, from the supposition 6].
> > > >
> > > > 8 $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (X, Z, U) \in \tau)$ [by $\bigvee$ introduction, from above].
> > > >
> > > > 9 $\mathrm{Val}(X, Z, U)$ [definition of $\mathrm{Val},$ from above].
> > >
> > > 10 $(X, Z, U) \in \tau \Rightarrow \mathrm{Val}(X, Z, U)$ [by $\Rightarrow$ introduction, which ends 6].
> >
> > 11 $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \tau \Rightarrow \mathrm{Val}(X, Z, U))$ [by $\bigwedge$ introduction, which ends 5].
> >
> > 12 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V))$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Rec}$].
> >
> > 13 $(W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V)$ [by $\bigwedge$ elimination, from above].
> >
> > 14 $\mathrm{Step}(\tau; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then $\Rightarrow$ elimination, from 13].
> >
> > 15 $\mathrm{Step}(\tau; W, Y, V) \Rightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V)$ [R6, from 11].
> >
> > 16 $\mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\Rightarrow$ elimination, from 15 and 14].
>
> 17 $\mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\bigvee$ elimination on 3, which ends 4. The letter $\tau$ is not free in this statement].

18 $\mathrm{Val}(W, Y, V) \Rightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 2].

19 *From right to left.*

> 20 **Suppose** $\mathrm{Step}(\mathrm{Val}; W, Y, V).$
>
> 21 $\mathrm{Step}^1(\mathrm{Val}; W, Y, V) \curlyvee \mathrm{Step}^2(\mathrm{Val}; W, Y, V) \curlyvee \mathrm{Step}^3(\mathrm{Val}; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
>
> > 22 **Case** $\mathrm{Step}^1(\mathrm{Val}; W, Y, V).$
> >
> > 23 $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step}^1,$ from the case 22].
> >
> > 24 $\mathrm{Step}^1(\varepsilon; W, Y, V)$ [definition of $\mathrm{Step}^1,$ from above].
> >
> > 25 $\mathrm{Step}^1(\varepsilon; W, Y, V) \curlyvee \mathrm{Step}^2(\varepsilon; W, Y, V) \curlyvee \mathrm{Step}^3(\varepsilon; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
> >
> > 26 $\mathrm{Step}(\varepsilon; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
> >
> > 27 $\mathrm{Rec}(\varepsilon)$ [R8, part 1].
> >
> > 28 $\mathrm{Rec}(\varepsilon) \curlywedge \mathrm{Step}(\varepsilon; W, Y, V)$ [by $\curlywedge$ introduction, from 27 and 26].
> >
> > 29 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, with $\varepsilon$ for $\sigma,$ from above].
>
> > 30 **Case** $\mathrm{Step}^2(\mathrm{Val}; W, Y, V).$
> >
> > 31 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge \mathrm{Val}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 30].
> >
> > > 32 **Some** $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge \mathrm{Val}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
> > >
> > > 33 $\mathrm{Val}(k, b(k, Y), V_1)$ [by $\curlywedge$ elimination, from the choice in 32].
> > >
> > > 34 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma)$ [definition of $\mathrm{Val},$ from above].
> > >
> > > > 35 **Some** $\sigma$ such that $\mathrm{Rec}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma.$
> > > >
> > > > 36 $W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 32 and on the choice in 35, then $\curlywedge$ introduction, twice].
> > > >
> > > > 37 $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, twice, from above].
> > > >
> > > > 38 $\mathrm{Step}^2(\sigma; W, Y, V)$ [definition of $\mathrm{Step}^2,$ from above].
> > > >
> > > > 39 $\mathrm{Step}^1(\sigma; W, Y, V) \curlyvee \mathrm{Step}^2(\sigma; W, Y, V) \curlyvee \mathrm{Step}^3(\sigma; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
> > > >
> > > > 40 $\mathrm{Step}(\sigma; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
> > > >
> > > > 41 $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 35, then $\curlywedge$ introduction, from 40].
> > > >
> > > > 42 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, from above].
> > >
> > > 43 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 34, which ends 35. The letter $\sigma$ is not free in this statement].
> >
> > 44 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 31, twice, which ends 32. The letters $k$ and $V_1$ are not free in this statement].
>
> > 45 **Case** $\mathrm{Step}^3(\mathrm{Val}; W, Y, V).$
> >
> > 46 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge \mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 45].
> >
> > > 47 **Some** $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge \mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
> > >
> > > 48 $\mathrm{Val}(X, c(X, L, Y), V_1)$ [by $\curlywedge$ elimination, from the choice in 47].
> > >
> > > 49 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma)$ [definition of $\mathrm{Val},$ from above].
> > >
> > > > 50 **Some** $\sigma$ such that $\mathrm{Rec}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma.$
> > > >
> > > > 51 $\mathrm{Val}(L, d(X, L, Y), V_2)$ [by $\curlywedge$ elimination, from the choice in 47].
> > > >
> > > > 52 $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (L, d(X, L, Y), V_2) \in \tau)$ [definition of $\mathrm{Val},$ from above].
> > > >
> > > > > 53 **Some** $\tau$ such that $\mathrm{Rec}(\tau) \curlywedge (L, d(X, L, Y), V_2) \in \tau.$
> > > > >
> > > > > 54 $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [R7].
> > > > >
> > > > > > 55 **Some** $\rho$ such that $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
> > > > > >
> > > > > > 56 $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination on the choice in 50 and on the choice in 53, then $\curlywedge$ introduction, twice, from the choice in 55].
> > > > > >
> > > > > > 57 $\mathrm{Rec}(\rho)$ [R8, part 3, from above].
> > > > > >
> > > > > > 58 $(X, c(X, L, Y), V_1) \in \sigma \curlyvee (X, c(X, L, Y), V_1) \in \tau$ [by $\curlywedge$ elimination on the choice in 50, then $\curlyvee$ introduction].
> > > > > >
> > > > > > 59 $(X, c(X, L, Y), V_1) \in \rho \Leftrightarrow (X, c(X, L, Y), V_1) \in \sigma \curlyvee (X, c(X, L, Y), V_1) \in \tau$ [by $\bigwedge$ elimination, with $(X, c(X, L, Y), V_1)$ for $U,$ from the choice in 55].
> > > > > >
> > > > > > 60 $(X, c(X, L, Y), V_1) \in \rho$ [by $\curlywedge$ elimination on 59, then $\Rightarrow$ elimination, from 58].
> > > > > >
> > > > > > 61 $(L, d(X, L, Y), V_2) \in \sigma \curlyvee (L, d(X, L, Y), V_2) \in \tau$ [by $\curlywedge$ elimination on the choice in 53, then $\curlyvee$ introduction].
> > > > > >
> > > > > > 62 $(L, d(X, L, Y), V_2) \in \rho \Leftrightarrow (L, d(X, L, Y), V_2) \in \sigma \curlyvee (L, d(X, L, Y), V_2) \in \tau$ [by $\bigwedge$ elimination, with $(L, d(X, L, Y), V_2)$ for $U,$ from the choice in 55].
> > > > > >
> > > > > > 63 $(L, d(X, L, Y), V_2) \in \rho$ [by $\curlywedge$ elimination on 62, then $\Rightarrow$ elimination, from 61].
> > > > > >
> > > > > > 64 $W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \rho \curlywedge (L, d(X, L, Y), V_2) \in \rho \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 47, then $\curlywedge$ introduction, three times, from 60 and 63].
> > > > > >
> > > > > > 65 $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \rho \curlywedge (L, d(X, L, Y), V_2) \in \rho \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, from above].
> > > > > >
> > > > > > 66 $\mathrm{Step}^3(\rho; W, Y, V)$ [definition of $\mathrm{Step}^3,$ from above].
> > > > > >
> > > > > > 67 $\mathrm{Step}^1(\rho; W, Y, V) \curlyvee \mathrm{Step}^2(\rho; W, Y, V) \curlyvee \mathrm{Step}^3(\rho; W, Y, V)$ [by $\curlyvee$ introduction, from above].
> > > > > >
> > > > > > 68 $\mathrm{Step}(\rho; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
> > > > > >
> > > > > > 69 $\mathrm{Rec}(\rho) \curlywedge \mathrm{Step}(\rho; W, Y, V)$ [by $\curlywedge$ introduction, from 57 and 68].
> > > > > >
> > > > > > 70 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, with $\rho$ for $\sigma,$ from above].
> > > > >
> > > > > 71 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 54, which ends 55. The letter $\rho$ is not free in this statement].
> > > >
> > > > 72 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 52, which ends 53. The letter $\tau$ is not free in this statement].
> > >
> > > 73 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 49, which ends 50. The letter $\sigma$ is not free in this statement].
> >
> > 74 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 46, four times, which ends 47. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
>
> 75 $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\curlyvee$ elimination on 21, twice, which ends 22, 30 and 45].
>
> > 76 **Some** $\sigma$ such that $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V).$
> >
> > 77 $\mathrm{Rec}((W, Y, V) :: \sigma)$ [R8, part 2, from the choice in 76].
> >
> > 78 $(W, Y, V) \doteq (W, Y, V)$ [equality].
> >
> > 79 $(W, Y, V) \doteq (W, Y, V) \curlyvee (W, Y, V) \in \sigma$ [by $\curlyvee$ introduction, from above].
> >
> > 80 $(W, Y, V) \in (W, Y, V) :: \sigma$ [T6, part 2, from right to left, from above].
> >
> > 81 $\mathrm{Rec}((W, Y, V) :: \sigma) \curlywedge (W, Y, V) \in (W, Y, V) :: \sigma$ [by $\curlywedge$ introduction, from 77 and 80].
> >
> > 82 $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau)$ [by $\bigvee$ introduction, with $(W, Y, V) :: \sigma$ for $\tau,$ from above and the introduction of $W,$ $Y$ and $V$].
> >
> > 83 $\mathrm{Val}(W, Y, V)$ [definition of $\mathrm{Val},$ from above].
>
> 84 $\mathrm{Val}(W, Y, V)$ [by $\bigvee$ elimination on 75, which ends 76. The letter $\sigma$ is not free in this statement].

85 $\mathrm{Step}(\mathrm{Val}; W, Y, V) \Rightarrow \mathrm{Val}(W, Y, V)$ [by $\Rightarrow$ introduction, which ends 20].

86 $\mathrm{Val}(W, Y, V) \Leftrightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\curlywedge$ introduction, from 18 and 85].

87 This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y$ and $V$]. ∎

**R10** ($\mathrm{Val}$ **is functional**). $\bigvee V\ (\mathrm{Val}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, Y, V') \Rightarrow V' \doteq V)).$

*Proof.* By R3, where $H(X)$ is: $\bigwedge Y\ \bigvee V\ (\mathrm{Val}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, Y, V') \Rightarrow V' \doteq V)).$

1 *Simple.*

> 2 **Any** $W.$
>
> > 3 **Suppose** $\mathrm{Simple}(W).$
> >
> > > 4 **Any** $Y.$
> > >
> > > > 5 **Any** $V'.$
> > > >
> > > > 6 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(\mathrm{Val}; W, Y, V') \Leftrightarrow V' \doteq A(W, Y))$ [R5, part 1, with $V'$ for $V$].
> > > >
> > > > 7 $\mathrm{Step}(\mathrm{Val}; W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 6 and the supposition 3].
> > > >
> > > > 8 $\mathrm{Val}(W, Y, V') \Leftrightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V')$ [R9, with $V'$ for $V$].
> > > >
> > > > 9 $\mathrm{Val}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [equivalence, from 8 and 7].
> > >
> > > 10 $\bigwedge V'\ (\mathrm{Val}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends 5].
> > >
> > > 11 $\mathrm{Val}(W, Y, A(W, Y)) \Leftrightarrow A(W, Y) \doteq A(W, Y)$ [by $\bigwedge$ elimination, with $A(W, Y)$ for $V',$ from above].
> > >
> > > 12 $A(W, Y) \doteq A(W, Y)$ [equality].
> > >
> > > 13 $\mathrm{Val}(W, Y, A(W, Y))$ [by $\curlywedge$ elimination on 11, then $\Rightarrow$ elimination, from 12].
> > >
> > > > 14 **Any** $V'.$
> > > >
> > > > 15 $\mathrm{Val}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [by $\bigwedge$ elimination, from 10].
> > > >
> > > > 16 $\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq A(W, Y)$ [by $\curlywedge$ elimination, from above].
> > >
> > > 17 $\bigwedge V'\ (\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends 14].
> > >
> > > 18 $\mathrm{Val}(W, Y, A(W, Y)) \curlywedge \bigwedge V'\ (\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq A(W, Y))$ [by $\curlywedge$ introduction, from 13 and 17].
> > >
> > > 19 $\bigvee V\ (\mathrm{Val}(W, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $A(W, Y)$ for $V,$ from above].
> >
> > 20 $H(W)$ [by $\bigwedge$ introduction, which ends 4].
>
> 21 $\mathrm{Simple}(W) \Rightarrow H(W)$ [by $\Rightarrow$ introduction, which ends 3].

22 $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W))$ [by $\bigwedge$ introduction, which ends 2].

23 *Numbers.*

> 24 **Any** number $k.$
>
> > 25 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > > 26 **Any** $Y.$
> > >
> > > 27 $\bigvee V_1\ (\mathrm{Val}(k, b(k, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(k, b(k, Y), V') \Rightarrow V' \doteq V_1))$ [by $\bigwedge$ elimination, with $b(k, Y)$ for $Y,$ from the supposition 25].
> > >
> > > > 28 **Some** $V_1$ such that $\mathrm{Val}(k, b(k, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(k, b(k, Y), V') \Rightarrow V' \doteq V_1).$
> > > >
> > > > 29 *The value.*
> > > >
> > > > 30 $B(k, Y, V_1) \doteq B(k, Y, V_1)$ [equality].
> > > >
> > > > 31 $\mathrm{Val}(k, b(k, Y), V_1) \curlywedge B(k, Y, V_1) \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 28, then $\curlywedge$ introduction, from 30].
> > > >
> > > > 32 $\bigvee V_2\ (\mathrm{Val}(k, b(k, Y), V_2) \curlywedge B(k, Y, V_1) \doteq B(k, Y, V_2))$ [by $\bigvee$ introduction, with $V_1$ for $V_2,$ from above].
> > > >
> > > > 33 $\mathrm{Step}(\mathrm{Val}; k\texttt{+1}, Y, B(k, Y, V_1))$ [R5, part 2, from right to left, from above].
> > > >
> > > > 34 $\mathrm{Val}(k\texttt{+1}, Y, B(k, Y, V_1))$ [R9, from right to left, from above].
> > > >
> > > > 35 *No other value.*
> > > >
> > > > > 36 **Any** $V'.$
> > > > >
> > > > > > 37 **Suppose** $\mathrm{Val}(k\texttt{+1}, Y, V').$
> > > > > >
> > > > > > 38 $\mathrm{Step}(\mathrm{Val}; k\texttt{+1}, Y, V')$ [R9, from left to right, from above].
> > > > > >
> > > > > > 39 $\bigvee V_2\ (\mathrm{Val}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2))$ [R5, part 2, from left to right, from above].
> > > > > >
> > > > > > > 40 **Some** $V_2$ such that $\mathrm{Val}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2).$
> > > > > > >
> > > > > > > 41 $\mathrm{Val}(k, b(k, Y), V_2) \Rightarrow V_2 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 28, then $\bigwedge$ elimination, with $V_2$ for $V'$].
> > > > > > >
> > > > > > > 42 $V_2 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 40, then $\Rightarrow$ elimination, from 41].
> > > > > > >
> > > > > > > 43 $V' \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 40, then equality, from 42].
> > > > > >
> > > > > > 44 $V' \doteq B(k, Y, V_1)$ [by $\bigvee$ elimination on 39, which ends 40. The letter $V_2$ is not free in this statement].
> > > > >
> > > > > 45 $\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1)$ [by $\Rightarrow$ introduction, which ends 37].
> > > >
> > > > 46 $\bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1))$ [by $\bigwedge$ introduction, which ends 36].
> > > >
> > > > 47 $\mathrm{Val}(k\texttt{+1}, Y, B(k, Y, V_1)) \curlywedge \bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1))$ [by $\curlywedge$ introduction, from 34 and 46].
> > > >
> > > > 48 $\bigvee V\ (\mathrm{Val}(k\texttt{+1}, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $B(k, Y, V_1)$ for $V,$ from above].
> > >
> > > 49 $\bigvee V\ (\mathrm{Val}(k\texttt{+1}, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 27, which ends 28. The letter $V_1$ is not free in this statement].
> >
> > 50 $H(k\texttt{+1})$ [by $\bigwedge$ introduction, which ends 26].
>
> 51 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 25].

52 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 24].

53 *Tuples.*

> 54 **Any** $X$ and any tuple $L.$
>
> > 55 **Suppose** $H(X) \curlywedge H(L)$ (the induction hypothesis).
> >
> > > 56 **Any** $Y.$
> > >
> > > 57 $\bigvee V_1\ (\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, c(X, L, Y), V') \Rightarrow V' \doteq V_1))$ [by $\curlywedge$ elimination on the supposition 55, then $\bigwedge$ elimination, with $c(X, L, Y)$ for $Y$].
> > >
> > > > 58 **Some** $V_1$ such that $\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, c(X, L, Y), V') \Rightarrow V' \doteq V_1).$
> > > >
> > > > 59 $\bigvee V_2\ (\mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge \bigwedge V'\ (\mathrm{Val}(L, d(X, L, Y), V') \Rightarrow V' \doteq V_2))$ [by $\curlywedge$ elimination on the supposition 55, then $\bigwedge$ elimination, with $d(X, L, Y)$ for $Y$].
> > > >
> > > > > 60 **Some** $V_2$ such that $\mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge \bigwedge V'\ (\mathrm{Val}(L, d(X, L, Y), V') \Rightarrow V' \doteq V_2).$
> > > > >
> > > > > 61 *The value.* $Z$ stands for $C(X, L, Y, V_1, V_2).$
> > > > >
> > > > > 62 $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].
> > > > >
> > > > > 63 $\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 58 and on the choice in 60, then $\curlywedge$ introduction, twice, from 62].
> > > > >
> > > > > 64 $\bigvee V_1\ \bigvee V_2\ (\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, twice, from above].
> > > > >
> > > > > 65 $\mathrm{Step}(\mathrm{Val}; X :: L, Y, Z)$ [R5, part 3, from right to left, from above].
> > > > >
> > > > > 66 $\mathrm{Val}(X :: L, Y, Z)$ [R9, from right to left, from above].
> > > > >
> > > > > 67 *No other value.*
> > > > >
> > > > > > 68 **Any** $V'.$
> > > > > >
> > > > > > > 69 **Suppose** $\mathrm{Val}(X :: L, Y, V').$
> > > > > > >
> > > > > > > 70 $\mathrm{Step}(\mathrm{Val}; X :: L, Y, V')$ [R9, from left to right, from above].
> > > > > > >
> > > > > > > 71 $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2))$ [R5, part 3, from left to right, from above].
> > > > > > >
> > > > > > > > 72 **Some** $U_1$ and $U_2$ such that $\mathrm{Val}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2).$
> > > > > > > >
> > > > > > > > 73 $\mathrm{Val}(X, c(X, L, Y), U_1) \Rightarrow U_1 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 58, then $\bigwedge$ elimination, with $U_1$ for $V'$].
> > > > > > > >
> > > > > > > > 74 $U_1 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 72, then $\Rightarrow$ elimination, from 73].
> > > > > > > >
> > > > > > > > 75 $\mathrm{Val}(L, d(X, L, Y), U_2) \Rightarrow U_2 \doteq V_2$ [by $\curlywedge$ elimination on the choice in 60, then $\bigwedge$ elimination, with $U_2$ for $V'$].
> > > > > > > >
> > > > > > > > 76 $U_2 \doteq V_2$ [by $\curlywedge$ elimination on the choice in 72, then $\Rightarrow$ elimination, from 75].
> > > > > > > >
> > > > > > > > 77 $V' \doteq Z$ [by $\curlywedge$ elimination on the choice in 72, then equality, from 74, 76 and 62].
> > > > > > >
> > > > > > > 78 $V' \doteq Z$ [by $\bigvee$ elimination on 71, twice, which ends 72. The letters $U_1$ and $U_2$ are not free in this statement].
> > > > > >
> > > > > > 79 $\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq Z$ [by $\Rightarrow$ introduction, which ends 69].
> > > > >
> > > > > 80 $\bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq Z)$ [by $\bigwedge$ introduction, which ends 68].
> > > > >
> > > > > 81 $\mathrm{Val}(X :: L, Y, Z) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq Z)$ [by $\curlywedge$ introduction, from 66 and 80].
> > > > >
> > > > > 82 $\bigvee V\ (\mathrm{Val}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $Z$ for $V,$ from above].
> > > >
> > > > 83 $\bigvee V\ (\mathrm{Val}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 59, which ends 60. The letter $V_2$ is not free in this statement].
> > >
> > > 84 $\bigvee V\ (\mathrm{Val}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 57, which ends 58. The letter $V_1$ is not free in this statement].
> >
> > 85 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 56].
>
> 86 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 55].

87 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 54].

88 $\bigwedge X\ H(X)$ [R3, from 22, 52 and 87]. ∎

## 5. Recursion

By R10, $\mathrm{Val}(X, Y, V)$ is *functional*. $D$ is the mapping of $\mathrm{Val}.$ So the following two statements are cited as
*definition of* $D$: $\mathrm{Val}(X, Y, D(X, Y)),$ and $\mathrm{Val}(X, Y, V) \Rightarrow V \doteq D(X, Y).$

**R11 (recursion on everything).** $D$ fulfills the equations of §3.1:

1. $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y).$
2. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$
3. $D(X :: L, Y) \doteq C(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))).$

*Proof of part 1.* Let $W$ and $Y$ be anything. Suppose that $\mathrm{Simple}(W).$

1 $\mathrm{Val}(W, Y, D(W, Y))$ [definition of $D$].

2 $\mathrm{Step}(\mathrm{Val}; W, Y, D(W, Y))$ [R9, from left to right, from above].

3 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(\mathrm{Val}; W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y))$ [R5, part 1, with $D(W, Y)$ for $V$].

4 $\mathrm{Step}(\mathrm{Val}; W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 3 and the supposition of the proof].

5 $D(W, Y) \doteq A(W, Y)$ [by $\curlywedge$ elimination on 4, then $\Rightarrow$ elimination, from 2].

6 $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge W\ \bigwedge Y\ (\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends the scope of $W$ and $Y$]. ∎

*Proof of part 2.* Let $k$ be any number and $Y$ anything. Let $Z$ be $B(k, Y, D(k, b(k, Y))).$

1 $\mathrm{Val}(k, b(k, Y), D(k, b(k, Y)))$ [definition of $D$].

2 $Z \doteq B(k, Y, D(k, b(k, Y)))$ [definition of $Z$].

3 $\mathrm{Val}(k, b(k, Y), D(k, b(k, Y))) \curlywedge Z \doteq B(k, Y, D(k, b(k, Y)))$ [by $\curlywedge$ introduction, from 1 and 2].

4 $\bigvee V_1\ (\mathrm{Val}(k, b(k, Y), V_1) \curlywedge Z \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, with $D(k, b(k, Y))$ for $V_1,$ from above and the introduction of $k$ and $Y$].

5 $\mathrm{Step}(\mathrm{Val}; k\texttt{+1}, Y, Z)$ [R5, part 2, from right to left, from above].

6 $\mathrm{Val}(k\texttt{+1}, Y, Z)$ [R9, from right to left, from above].

7 $\mathrm{Val}(k\texttt{+1}, Y, Z) \Rightarrow Z \doteq D(k\texttt{+1}, Y)$ [definition of $D$].

8 $Z \doteq D(k\texttt{+1}, Y)$ [by $\Rightarrow$ elimination, from 7 and 6].

9 $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [equality, from 8 and 2].

10 $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [by $\bigwedge$ introduction, which ends the scope of $k$ and $Y$]. ∎

*Proof of part 3.* Let $X$ and $Y$ be anything, and $L$ any tuple. Let $V_1$ be $D(X, c(X, L, Y)),$ let $V_2$ be
$D(L, d(X, L, Y)),$ and let $Z$ be $C(X, L, Y, V_1, V_2).$

1 $\mathrm{Val}(X, c(X, L, Y), V_1)$ [definition of $D$].

2 $\mathrm{Val}(L, d(X, L, Y), V_2)$ [definition of $D$].

3 $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].

4 $\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 1, 2 and 3].

5 $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), U_2) \curlywedge Z \doteq C(X, L, Y, U_1, U_2))$ [by $\bigvee$ introduction, twice, with $V_1$ for $U_1$ and $V_2$ for $U_2,$ from above and the introduction of $X,$ $Y$ and $L$].

6 $\mathrm{Step}(\mathrm{Val}; X :: L, Y, Z)$ [R5, part 3, from right to left, from above].

7 $\mathrm{Val}(X :: L, Y, Z)$ [R9, from right to left, from above].

8 $\mathrm{Val}(X :: L, Y, Z) \Rightarrow Z \doteq D(X :: L, Y)$ [definition of $D$].

9 $Z \doteq D(X :: L, Y)$ [by $\Rightarrow$ elimination, from 8 and 7].

10 $D(X :: L, Y) \doteq C(X, L, Y, V_1, V_2)$ [equality, from 9 and 3].

11 This holds for all $X$ and $Y,$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

R12 gives N3 and T3, for the case that the value for $k\texttt{+1}$ uses *one* value for $k,$ and the value for $X :: L$ one
value for $X$ and one for $L.$ A $D$ without a second argument is obtained if $0$ is always taken for $Y.$

**R12 (recursion on numbers and on tuples).**

1. Let $A_0,$ $B$ and $b$ be mappings, with the values $A_0(Y),$ $B(k, Y, V)$ and $b(k, Y).$ Then $D(k, Y)$ can be defined for every number $k$ and every $Y$ so that $D(0, Y) \doteq A_0(Y),$ and $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$
2. Let $A_0,$ $C_1,$ $C_2,$ $c$ and $d$ be mappings, with the values $A_0(Y),$ $C_1(X, L, Y, V_2),$ $C_2(X, L, Y, V_1, V_2),$ $c(X, L, Y)$ and $d(X, L, Y).$ Then $D(L, Y)$ can be defined for every tuple $L$ and every $Y$ so that:
   - $D(\varepsilon, Y) \doteq A_0(Y).$
   - $D(X :: L, Y) \doteq C_1(X, L, Y, D(L, d(X, L, Y))),$ if $X$ is not a tuple.
   - $D(X :: L, Y) \doteq C_2(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))),$ if $X$ is a tuple.

*Proof of part 1.* Let $A(W, Y)$ be $A_0(Y),$ and let $C(X, L, Y, V_1, V_2),$ $c(X, L, Y)$ and $d(X, L, Y)$ be $0.$ $D$ is
defined from these as in R11.

1 $0 \doteq 0$ [equality], so $0 \doteq 0 \curlyvee 0\text{ is a sign} \curlyvee 0 \doteq \varepsilon$ [by $\curlyvee$ introduction, twice], so $\mathrm{Simple}(0)$ [definition of $\mathrm{Simple}$].

> 2 **Any** $Y.$
>
> 3 $\mathrm{Simple}(0) \Rightarrow D(0, Y) \doteq A(0, Y)$ [R11, part 1, with $0$ for $W$].
>
> 4 $D(0, Y) \doteq A(0, Y)$ [by $\Rightarrow$ elimination, from 3 and 1].
>
> 5 $D(0, Y) \doteq A_0(Y)$ [definition of $A,$ from above].

6 $\bigwedge Y\ D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, which ends 2].

7 $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [R11, part 2]. ∎

*Proof of part 2.* Let $A(W, Y)$ be $A_0(Y),$ and let $B(k, Y, V)$ and $b(k, Y)$ be $0.$ Let $C(X, L, Y, V_1, V_2)$ be
$C_2(X, L, Y, V_1, V_2)$ if $X$ is a tuple, and $C_1(X, L, Y, V_2)$ otherwise [R2, because $X\text{ is a tuple} \curlyvee \sim\negthinspace (X\text{ is a tuple})$ by
G1]. $D$ is defined from these as in R11.

1 $\varepsilon \doteq \varepsilon$ [equality], so $\varepsilon \doteq 0 \curlyvee \varepsilon\text{ is a sign} \curlyvee \varepsilon \doteq \varepsilon$ [by $\curlyvee$ introduction], so $\mathrm{Simple}(\varepsilon)$ [definition of $\mathrm{Simple}$].

> 2 **Any** $Y.$
>
> 3 $\mathrm{Simple}(\varepsilon) \Rightarrow D(\varepsilon, Y) \doteq A(\varepsilon, Y)$ [R11, part 1, with $\varepsilon$ for $W$].
>
> 4 $D(\varepsilon, Y) \doteq A(\varepsilon, Y)$ [by $\Rightarrow$ elimination, from 3 and 1].
>
> 5 $D(\varepsilon, Y) \doteq A_0(Y)$ [definition of $A,$ from above].

6 $\bigwedge Y\ D(\varepsilon, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, which ends 2].

> 7 **Any** $X$ and $Y,$ and any tuple $L.$ $V_1$ is $D(X, c(X, L, Y)),$ and $V_2$ is $D(L, d(X, L, Y)).$
>
> 8 $D(X :: L, Y) \doteq C(X, L, Y, V_1, V_2)$ [R11, part 3].
>
> > 9 **Suppose** $\sim\negthinspace (X\text{ is a tuple}).$
> >
> > 10 $D(X :: L, Y) \doteq C_1(X, L, Y, V_2)$ [definition of $C,$ from 8 and the supposition 9].
>
> 11 $\sim\negthinspace (X\text{ is a tuple}) \Rightarrow D(X :: L, Y) \doteq C_1(X, L, Y, V_2)$ [by $\Rightarrow$ introduction, which ends 9].
>
> > 12 **Suppose** $X$ is a tuple.
> >
> > 13 $D(X :: L, Y) \doteq C_2(X, L, Y, V_1, V_2)$ [definition of $C,$ from 8 and the supposition 12].
>
> 14 $X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq C_2(X, L, Y, V_1, V_2)$ [by $\Rightarrow$ introduction, which ends 12].
>
> 15 $(\sim\negthinspace (X\text{ is a tuple}) \Rightarrow D(X :: L, Y) \doteq C_1(X, L, Y, V_2)) \curlywedge (X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq C_2(X, L, Y, V_1, V_2))$ [by $\curlywedge$ introduction, from 11 and 14].

16 This holds for all $X$ and $Y,$ and every tuple $L$ [by $\bigwedge$ introduction, which ends 7]. ∎

## 6. Several recursive calls

### 6.1 Where they are needed

N3 allows "the values $D(k, Z)$ for one or more $Z$". R12 allows only one. With one exception, this is enough for all
recursions of the draft: C12, C13, C20, joined tuples, $\mathrm{lookup},$ split, inside, sums, and the smallest number. The
exception is the value of a function (§1.1.6.6). There, a defining equation can contain any number of recursive calls, as
in the following example:

$$F(0, j) = j \qquad\qquad F(k\texttt{+1}, j) = \mathrm{sum}(F(k, j), F(k, j\texttt{+1}))$$

But a recursive call cannot stand inside another one (§1.1.6.4, condition 2). So for given $k$ and $Y,$ the second
arguments of all calls are known before any value is known. We call them the ***questions***. For the example, with $j$
for $Y,$ they are $j$ and $j\texttt{+1}.$

**Idea.** The questions form a tuple. Instead of $D(k, Y)$ for one $Y,$ we define a table for a whole tuple $L$ of second
arguments. It contains the pair $(Y, D(k, Y))$ for each component $Y$ of $L.$ The table for $k\texttt{+1}$ and $L$ needs only
*one* table for $k,$ namely the one for the questions of all components of $L,$ joined into one tuple. So R12 is enough
to define the tables.

This part comes after C13 and C14, because it uses component-by-component tuples, joined tuples and $\mathrm{lookup}.$ These can
be defined by R12. For everything that is not a tuple, the mappings of this part have the value $0,$ which is never
used.

### 6.2 Tables and questions

Let $D$ be a mapping, and let $E(Z)$ be the pair $(Z, D(Z)).$ Then $\bar E(L)$ (C13) is the tuple of these pairs
for the components $Z$ of $L.$ It is called the ***table*** of $D$ for $L.$

**R13 (tables and questions).**

1. $Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z)).$
2. Let $Q$ be a mapping, and let $Q(Y)$ be a tuple for every $Y.$ Let $Q^+(L)$ be defined by R12, part 2: $Q^+(\varepsilon) \doteq \varepsilon,$ and $Q^+(Y :: L) \doteq Q(Y) \frown Q^+(L).$ Then $Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L).$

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

### 6.3 Recursion with several calls

**R14 (recursion with several calls).**

1. Let $A_0,$ $R$ and $Q$ be mappings, with the values $A_0(Y),$ $R(k, Y, \tau)$ and $Q(k, Y),$ and let $Q(k, Y)$ be a tuple for all $k$ and $Y.$ Then $D(k, Y)$ can be defined for every number $k$ and every $Y$ so that $D(0, Y) \doteq A_0(Y),$ and $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))).$ Here, $E_k(Z)$ is the pair $(Z, D(k, Z)).$
2. Let $A_0,$ $R$ and $Q$ be mappings, with the values $A_0(Y),$ $R(X, L, Y, \tau)$ and $Q(X, L, Y),$ and let $Q(X, L, Y)$ be a tuple for all $X,$ $L$ and $Y.$ Then $D(L, Y)$ can be defined for every tuple $L$ and every $Y$ so that $D(\varepsilon, Y) \doteq A_0(Y),$ and $D(X :: L, Y) \doteq R(X, L, Y, \bar E_L(Q(X, L, Y))).$ Here, $E_L(Z)$ is the pair $(Z, D(L, Z)).$

So for $k\texttt{+1}$ and $Y,$ the table of the values $D(k, Z)$ for all questions $Z$ may be used. By R13, part 1, each of these
values can be looked up in it.

*Definitions for part 1.* $L$ stands for the tuples of second arguments. The tables $J(k, L)$ are defined by R12, part 1,
with $L$ as the second argument:

- $A'(Y)$ is $(Y, A_0(Y)).$ $J(0, L)$ is $\bar A'(L).$
- $Q^+(k, L)$ is defined as in R13, part 2, with $Q(k, Y)$ for $Q(Y).$
- For every tuple $\tau,$ $M_\tau(Z)$ is $\mathrm{lookup}(Z, \tau),$ and $G_{k, \tau}(Y)$ is $(Y, R(k, Y, \bar M_\tau(Q(k, Y)))).$
- $J(k\texttt{+1}, L)$ is $\bar G_{k, \tau}(L),$ where $\tau$ is $J(k, Q^+(k, L)).$

For the only component $Y$ of the tuple $(Y),$ the table $J(k, (Y))$ has one pair. $D(k, Y)$ is the second component of this
pair, that is, of the first component of $J(k, (Y)).$ Finally, $G_k(Y)$ is $(Y, R(k, Y, \bar E_k(Q(k, Y)))).$ So the
equation that has to be proved for $k\texttt{+1}$ says that $E_{k\texttt{+1}}(Y) \doteq G_k(Y).$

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
> > > > > 27 $Z \in Q^+(k, L)$ [R13, part 2, from above].
> > > > >
> > > > > 28 $\mathrm{lookup}(Z, \bar E_k(Q^+(k, L))) \doteq (Z, D(k, Z))$ [R13, part 1, from above].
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

*Proof of part 2.* The definitions and the steps are those of part 1, with the following exchanges. First, $N$ is written for
the tuples $L$ of second arguments, because $L$ is needed for the recursion. Then $\varepsilon$ takes the place of $0,$ $X :: L$
that of $k\texttt{+1},$ and $L$ that of $k.$ $Q,$ $Q^+,$ $R,$ $G$ and $G_\tau$ also depend on $X.$ R12, part 2, takes the place of
R12, part 1, and C4 that of N2. In the use of R12, part 2, the value for $X :: L$ is the same whether $X$ is a tuple or
not, and does not use the value for $X.$ Where part 1 says "**Any** number $k$", we have "**Any** $X$ and any
tuple $L$". ∎

## 7. What would change in the draft

| Place | Change |
|---|---|
| §1.1.1.1 | N4 and N5 replace N3, and T4 to T6 replace T3. The numbering is settled then. |
| §1.1.1.3 | Under *Other uses*, the item for §1.1.3 is adapted to the table of §1.3. New are $U,$ $V$ and $\rho,$ and the letters for mappings, which replace what is said about $D,$ $E$ and $R.$ The table of the whole book stays as it is, because there, these letters range over other things, such as expressions. |
| §1.1.2 | *Functional statements* and *mappings* are introduced, as in §1.2, with R1. |
| §1.1.3.1 to §1.1.3.3 | C2, C3 and C6 are dropped with their proofs, and C7, part 1, from left to right, becomes T5. The remark after C6, on why nothing is *given* about difference, is dropped. |
| §1.1.3.5 | The definition of *component* is dropped, because T6 takes its place. |
| New, after C9 | R2 to R12 are added. C10 to C16 follow. |
| New, after C14 | R13 and R14 are added. |
| §1.1.3.4 and §1.1.3.7 | *Component* is no longer a condition that is defined by recursion. So it has to be proved that $Y \in L \curlyvee \sim\negthinspace (Y \in L).$ This is an induction with C4, C9 and T6. |
| C12, C13, C20, and the definitions that cite N3 or T3 | They cite R12. |
| §1.1.6.6 | The values of a function that is defined by recursion are obtained by R14. The questions are the tuples of the values of the other arguments of the recursive calls. |
| §1.1.8.8 | The last item is replaced: recursion could be *given* instead, but N4, N5 and T4 to T6 are more elementary. |

Nothing changes for the formal language and its rules (§1.1.6.4, §1.1.8). There, defining equations remain *given*
statements, and their truth is proved as before [C24].

**Reasons for the change.**

- What is *given* is simpler, and can be seen from what numbers and tuples are. That recursion defines something is a claim that needs a reason, and now it has one.
- §1.1.8.8 already says that the elementary facts are "already behind N3 and T3".
- N3 and T3 allow "the values $D(k, Z)$ for one or more $Z$". What this allows is not exact, and §1.1.6.6 has to argue that the value of a function has the required form. R12 and R14 say exactly what is allowed.

**Reasons against it.**

- The proof of recursion comes early, and it is the longest one up to there. A reader who accepts recursion could be told to skip it.
- T6 is a new *given*, while *component* is now defined.
- The notation $\mathrm{Step}(P; W, Y, V),$ with a statement $P$ as an argument, is used only here.

**What has been checked.** A program (Lean 4) has checked that these facts follow, without the law of excluded middle:

- R1 follows from the two statements that define a mapping (§1.2).
- R3 to R11 follow from G1, N1, N2, N4, N5, T1, T2 and T4 to T6. Of these facts, only R11 uses a mapping. There, the two statements that define $D$ were suppositions.
- R2, R12, part 2, R13 and R14 follow too. The equations of the definitions, C9, C13, part 1, C14, part 1, and the facts that are cited from this document were suppositions there. R12, part 1, was not checked separately. It is a special case of R11.

The program followed the same ideas, but has not checked the steps above one by one.
