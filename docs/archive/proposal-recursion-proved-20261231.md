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

*Proof.*

1. Let $X$ be anything.
2. *From left to right.*
   1. Suppose that $Q(D(X)).$
   2. $P(X, D(X))$ [definition of $D$].
   3. $P(X, D(X)) \curlywedge Q(D(X))$ [by $\curlywedge$ introduction, from 2.2 and the supposition 2.1].
   4. $\bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\bigvee$ introduction, with $D(X)$ for $V,$ from above].
   5. $Q(D(X)) \Rightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $\bigvee V\ (P(X, V) \curlywedge Q(V)).$
   2. Take $V$ such that $P(X, V) \curlywedge Q(V).$
   3. $P(X, V) \Rightarrow V \doteq D(X)$ [definition of $D$].
   4. $V \doteq D(X)$ [by $\curlywedge$ elimination on the choice in 3.2, then $\Rightarrow$ elimination, from 3.3].
   5. $Q(D(X))$ [by $\curlywedge$ elimination on the choice in 3.2, then equality, from 3.4].
   6. $Q(D(X))$ [by $\bigvee$ elimination on the supposition 3.1, which discharges the choice in 3.2, from above. The letter $V$ is not free in this statement].
   7. $\bigvee V\ (P(X, V) \curlywedge Q(V)) \Rightarrow Q(D(X))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\curlywedge$ introduction, from 2.5 and 3.7].
5. This holds for every $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**R2 (values by cases).** Suppose that $Q \curlyvee \sim\negthinspace Q.$ Then there is exactly one $V$ for which
$(Q \curlywedge V \doteq X) \curlyvee (\sim\negthinspace Q \curlywedge V \doteq Y).$

If $Q \curlyvee \sim\negthinspace Q$ for all things of which $Q$ speaks, then this statement about $V$ is *functional*. So a mapping may be
defined by cases, with the value $X$ if $Q,$ and the value $Y$ otherwise, whenever it can be determined whether $Q.$

*Proof.* Let $P(V)$ be: $(Q \curlywedge V \doteq X) \curlyvee (\sim\negthinspace Q \curlywedge V \doteq Y).$

1. Suppose that $Q \curlyvee \sim\negthinspace Q.$
2. Case: $Q.$
   1. $X \doteq X$ [equality], so $Q \curlywedge X \doteq X$ [by $\curlywedge$ introduction, with the case 2], so $P(X)$ [by $\curlyvee$ introduction].
   2. Let $V'$ be anything.
   3. Suppose that $P(V').$
   4. Case: $Q \curlywedge V' \doteq X.$
      1. $V' \doteq X$ [by $\curlywedge$ elimination, from the case 2.4].
   5. Case: $\sim\negthinspace Q \curlywedge V' \doteq Y.$
      1. $\sharp$ [by $\curlywedge$ elimination on the case 2.5, then $\Rightarrow$ elimination, from the case 2].
      2. $V' \doteq X$ [by $\sharp$ elimination, from above].
   6. $V' \doteq X$ [by $\curlyvee$ elimination on the supposition 2.3. Both cases end with this statement: 2.4.1 and 2.5.2].
   7. $P(V') \Rightarrow V' \doteq X$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   8. $\bigwedge V'\ (P(V') \Rightarrow V' \doteq X)$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   9. $P(X) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq X)$ [by $\curlywedge$ introduction, from 2.1 and 2.8].
   10. $\bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $X$ for $V,$ from above].
3. Case: $\sim\negthinspace Q.$
   1. $Y \doteq Y$ [equality], so $\sim\negthinspace Q \curlywedge Y \doteq Y$ [by $\curlywedge$ introduction, with the case 3], so $P(Y)$ [by $\curlyvee$ introduction].
   2. Let $V'$ be anything.
   3. Suppose that $P(V').$
   4. Case: $Q \curlywedge V' \doteq X.$
      1. $\sharp$ [by $\curlywedge$ elimination on the case 3.4, then $\Rightarrow$ elimination, from the case 3].
      2. $V' \doteq Y$ [by $\sharp$ elimination, from above].
   5. Case: $\sim\negthinspace Q \curlywedge V' \doteq Y.$
      1. $V' \doteq Y$ [by $\curlywedge$ elimination, from the case 3.5].
   6. $V' \doteq Y$ [by $\curlyvee$ elimination on the supposition 3.3. Both cases end with this statement: 3.4.2 and 3.5.1].
   7. $P(V') \Rightarrow V' \doteq Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   8. $\bigwedge V'\ (P(V') \Rightarrow V' \doteq Y)$ [by $\bigwedge$ introduction, from above, announced in 3.2].
   9. $P(Y) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq Y)$ [by $\curlywedge$ introduction, from 3.1 and 3.8].
   10. $\bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $Y$ for $V,$ from above].
4. $\bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\curlyvee$ elimination on the supposition 1. Both cases end with this statement: 2.10 and 3.10].
5. $Q \curlyvee \sim\negthinspace Q \Rightarrow \bigvee V\ (P(V) \curlywedge \bigwedge V'\ (P(V') \Rightarrow V' \doteq V))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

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

$\mathrm{Simple}(W)$ stands for: $W \doteq 0 \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon.$ So everything is of exactly one of three forms: it is simple,
or it is $k\texttt{+1},$ or it is $X :: L.$ R3 is induction for all numbers, signs and tuples together. R4 says that the three
forms exclude each other.

**R3 (induction on everything).**
$\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1})) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge X\ H(X).$

*Proof.*

1. Suppose that $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1})) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)).$
2. *Numbers.*
   1. $0 \doteq 0$ [equality], so $0 \doteq 0 \curlyvee 0\text{ is a sign} \curlyvee 0 \doteq \varepsilon$ [by $\curlyvee$ introduction, twice], so $\mathrm{Simple}(0)$ [definition of $\mathrm{Simple}$].
   2. $\mathrm{Simple}(0) \Rightarrow H(0)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $0$ for $W$].
   3. $H(0)$ [by $\Rightarrow$ elimination, from 2.2 and 2.1].
   4. $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\curlywedge$ elimination, from the supposition 1].
   5. $\bigwedge k\ H(k)$ [N2, from 2.3 and 2.4].
3. *Signs.*
   1. Let $X$ be any sign.
   2. $X \doteq 0 \curlyvee X\text{ is a sign} \curlyvee X \doteq \varepsilon$ [by $\curlyvee$ introduction, twice, from above], so $\mathrm{Simple}(X)$ [definition of $\mathrm{Simple}$].
   3. $\mathrm{Simple}(X) \Rightarrow H(X)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $X$ for $W$].
   4. $H(X)$ [by $\Rightarrow$ elimination, from 3.3 and 3.2].
   5. $H(X)$ for every sign $X$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. *Tuples.*
   1. $\varepsilon \doteq \varepsilon$ [equality], so $\varepsilon \doteq 0 \curlyvee \varepsilon\text{ is a sign} \curlyvee \varepsilon \doteq \varepsilon$ [by $\curlyvee$ introduction], so $\mathrm{Simple}(\varepsilon)$ [definition of $\mathrm{Simple}$].
   2. $\mathrm{Simple}(\varepsilon) \Rightarrow H(\varepsilon)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $\varepsilon$ for $W$].
   3. $H(\varepsilon)$ [by $\Rightarrow$ elimination, from 4.2 and 4.1].
   4. Let $X$ be anything and $L$ any tuple.
   5. Suppose that $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L).$
   6. $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X\text{ is a tuple}$ [G1].
   7. Case: $X$ is a number.
      1. $H(X)$ [by $\bigwedge$ elimination, with $X$ for $k,$ from 2.5 and the case 4.7].
   8. Case: $X$ is a sign.
      1. $H(X)$ [by $\bigwedge$ elimination, from 3.5 and the case 4.8].
   9. Case: $X$ is a tuple.
      1. $\sharp$ [by $\curlywedge$ elimination on the supposition 4.5, then $\Rightarrow$ elimination, from the case 4.9].
      2. $H(X)$ [by $\sharp$ elimination, from above].
   10. $H(X)$ [by $\curlyvee$ elimination on 4.6, twice. All cases end with this statement: 4.7.1, 4.8.1 and 4.9.2].
   11. $H(X) \curlywedge H(L)$ [by $\curlywedge$ elimination on the supposition 4.5, then $\curlywedge$ introduction, from above].
   12. $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination].
   13. $H(X :: L)$ [by $\Rightarrow$ elimination, from 4.12 and 4.11].
   14. $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.5].
   15. $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X\text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 4.4].
   16. Let $M$ and $L$ be any tuples.
   17. $H(M) \curlywedge H(L) \Rightarrow H(M :: L)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $M$ for $X$].
   18. $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [by $\bigwedge$ introduction, from above, announced in 4.16].
   19. $\bigwedge L\ H(L)$ [T2, from 4.3, 4.15 and 4.18].
5. Let $X$ be anything.
6. $X\text{ is a number} \curlyvee X\text{ is a sign} \curlyvee X\text{ is a tuple}$ [G1].
7. Case: $X$ is a number.
   1. $H(X)$ [by $\bigwedge$ elimination, with $X$ for $k,$ from 2.5 and the case 7].
8. Case: $X$ is a sign.
   1. $H(X)$ [by $\bigwedge$ elimination, from 3.5 and the case 8].
9. Case: $X$ is a tuple.
   1. $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 4.19 and the case 9].
10. $H(X)$ [by $\curlyvee$ elimination on 6, twice. All cases end with this statement: 7.1, 8.1 and 9.1].
11. $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, from above, announced in 5].
12. If the supposition 1 is true, then 11 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**R4 (the forms exclude each other).**

1. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1}.$
2. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L.$
3. $k\texttt{+1} \mathrel{\sim\doteq} X :: L.$

*Proof of part 1.*

1. Let $W$ be anything and $k$ any number.
2. Suppose that $\mathrm{Simple}(W).$
3. $k\texttt{+1}$ is a number [N1].
4. $W \doteq 0 \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon$ [definition of $\mathrm{Simple},$ from the supposition 2].
5. Case: $W \doteq 0.$
   1. $k\texttt{+1} \mathrel{\sim\doteq} 0$ [N4], so $0 \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 1].
   2. $W \mathrel{\sim\doteq} k\texttt{+1}$ [equality, from above and the case 5].
6. Case: $W$ is a sign.
   1. $k\texttt{+1}\text{ is a number} \Rightarrow \sim\negthinspace (k\texttt{+1}\text{ is a sign})$ [G1].
   2. $\sim\negthinspace (k\texttt{+1}\text{ is a sign})$ [by $\Rightarrow$ elimination, from 6.1 and 3].
   3. $W \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 6 and 6.2].
7. Case: $W \doteq \varepsilon.$
   1. $k\texttt{+1}\text{ is a number} \Rightarrow \sim\negthinspace (k\texttt{+1}\text{ is a tuple})$ [G1].
   2. $\sim\negthinspace (k\texttt{+1}\text{ is a tuple})$ [by $\Rightarrow$ elimination, from 7.1 and 3].
   3. $\varepsilon$ is a tuple [T1].
   4. $\varepsilon \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, from 7.3 and 7.2].
   5. $W \mathrel{\sim\doteq} k\texttt{+1}$ [equality, from above and the case 7].
8. $W \mathrel{\sim\doteq} k\texttt{+1}$ [by $\curlyvee$ elimination on 4, twice. All cases end with this statement: 5.2, 6.3 and 7.5].
9. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1}$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $\bigwedge W\ \bigwedge k\ (\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $W$ and $X$ be anything and $L$ any tuple.
2. Suppose that $\mathrm{Simple}(W).$
3. $X :: L$ is a tuple [T1].
4. $W \doteq 0 \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon$ [definition of $\mathrm{Simple},$ from the supposition 2].
5. Case: $W \doteq 0.$
   1. $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a number})$ [G1].
   2. $\sim\negthinspace (X :: L\text{ is a number})$ [by $\Rightarrow$ elimination, from 5.1 and 3].
   3. $0$ is a number [N1].
   4. $0 \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a number, from 5.3 and 5.2].
   5. $W \mathrel{\sim\doteq} X :: L$ [equality, from above and the case 5].
6. Case: $W$ is a sign.
   1. $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a sign})$ [G1].
   2. $\sim\negthinspace (X :: L\text{ is a sign})$ [by $\Rightarrow$ elimination, from 6.1 and 3].
   3. $W \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 6 and 6.2].
7. Case: $W \doteq \varepsilon.$
   1. $X :: L \mathrel{\sim\doteq} \varepsilon$ [T4], so $\varepsilon \mathrel{\sim\doteq} X :: L$ [C8, part 1].
   2. $W \mathrel{\sim\doteq} X :: L$ [equality, from above and the case 7].
8. $W \mathrel{\sim\doteq} X :: L$ [by $\curlyvee$ elimination on 4, twice. All cases end with this statement: 5.5, 6.3 and 7.2].
9. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $\bigwedge W\ \bigwedge X\ \bigwedge L\ (\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L)$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $k$ be any number, $X$ anything, and $L$ any tuple.
2. $k\texttt{+1}$ is a number [N1].
3. $X :: L$ is a tuple [T1].
4. $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a number})$ [G1].
5. $\sim\negthinspace (X :: L\text{ is a number})$ [by $\Rightarrow$ elimination, from 4 and 3].
6. $k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [C8, part 2, where $P(X)$ is: $X$ is a number, from 2 and 5].
7. $\bigwedge k\ \bigwedge X\ \bigwedge L\ k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

## 3. Records

### 3.1 What is to be defined

We want to define a mapping $D$ with two arguments $X$ and $Y,$ by recursion on $X.$ $Y$ is called the second argument. We
suppose that the mappings $A,$ $B,$ $b,$ $C,$ $c$ and $d$ have already been defined. Their values are used as follows:

- $A(W, Y)$ is the value for a simple $W.$
- $B(k, Y, V)$ is the value for $k\texttt{+1}$ if $V$ is the value for $k$ with $b(k, Y)$ as the second argument.
- $C(X, L, Y, V_1, V_2)$ is the value for $X :: L$ if $V_1$ is the value for $X$ with $c(X, L, Y)$ as the second argument, and $V_2$ is the value for $L$ with $d(X, L, Y)$ as the second argument.

So $D$ shall fulfill the following equations. In the first one, $W$ is simple:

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

Let $P(X, Y, V)$ be any statement about $X,$ $Y$ and $V.$ The following says that $V$ is obtained as the equations
require, if the values that they use are those with $P$:

- $\mathrm{Step}^1(P; W, Y, V)$ stands for: $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y).$
- $\mathrm{Step}^2(P; W, Y, V)$ stands for: $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
- $\mathrm{Step}^3(P; W, Y, V)$ stands for: $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
- $\mathrm{Step}(P; W, Y, V)$ stands for: $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V).$

Two such statements $P$ are used:

- If $P(X, Y, V)$ is $(X, Y, V) \in \tau,$ we write $\mathrm{Step}(\tau; W, Y, V)$ for $\mathrm{Step}(P; W, Y, V),$ and likewise for the three parts.
- $\mathrm{Rec}(\tau)$ stands for: $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V)).$ Then $\tau$ is called a ***record***.
- $\mathrm{Val}(W, Y, V)$ stands for: $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau).$ This is the second $P$ that is used. Then we write $\mathrm{Step}(\mathrm{Val}; W, Y, V).$

A record can have components that are not triples. Nothing is said about them, and they do no harm.

### 3.3 Facts about steps

R5 says what $\mathrm{Step}(P; W, Y, V)$ means if $W$ has one of the three forms. R6 says that $\mathrm{Step}(P; W, Y, V)$ remains true if $P$ is
replaced by a statement $P'$ that is true whenever $P$ is.

**R5 (steps for the three forms).** Let $P(X, Y, V)$ be any statement about $X,$ $Y$ and $V.$

1. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Leftrightarrow V \doteq A(W, Y)).$
2. $\mathrm{Step}(P; k\texttt{+1}, Y, V) \Leftrightarrow \bigvee V_1\ (P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
3. $\mathrm{Step}(P; X :: L, Y, V) \Leftrightarrow \bigvee V_1\ \bigvee V_2\ (P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

*Proof of part 1.*

1. Let $W,$ $Y$ and $V$ be anything.
2. Suppose that $\mathrm{Simple}(W).$
3. *From left to right.*
   1. Suppose that $\mathrm{Step}(P; W, Y, V).$
   2. $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
   3. Case: $\mathrm{Step}^1(P; W, Y, V).$
      1. $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step}^1,$ from the case 3.3].
      2. $V \doteq A(W, Y)$ [by $\curlywedge$ elimination, from above].
   4. Case: $\mathrm{Step}^2(P; W, Y, V).$
      1. $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 3.4].
      2. Take $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
      3. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} k\texttt{+1}$ [R4, part 1].
      4. $W \mathrel{\sim\doteq} k\texttt{+1}$ [by $\Rightarrow$ elimination, from 3.4.3 and the supposition 2].
      5. $\sharp$ [by $\curlywedge$ elimination on the choice in 3.4.2, then $\Rightarrow$ elimination, from 3.4.4].
      6. $V \doteq A(W, Y)$ [by $\sharp$ elimination, from above].
      7. $V \doteq A(W, Y)$ [by $\bigvee$ elimination on 3.4.1, twice, which discharges the choice in 3.4.2, from above. The letters $k$ and $V_1$ are not free in this statement].
   5. Case: $\mathrm{Step}^3(P; W, Y, V).$
      1. $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 3.5].
      2. Take $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
      3. $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [R4, part 2].
      4. $W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ elimination, from 3.5.3 and the supposition 2].
      5. $\sharp$ [by $\curlywedge$ elimination on the choice in 3.5.2, then $\Rightarrow$ elimination, from 3.5.4].
      6. $V \doteq A(W, Y)$ [by $\sharp$ elimination, from above].
      7. $V \doteq A(W, Y)$ [by $\bigvee$ elimination on 3.5.1, four times, which discharges the choice in 3.5.2, from above. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
   6. $V \doteq A(W, Y)$ [by $\curlyvee$ elimination on 3.2, twice. All cases end with this statement: 3.3.2, 3.4.7 and 3.5.7].
   7. $\mathrm{Step}(P; W, Y, V) \Rightarrow V \doteq A(W, Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. *From right to left.*
   1. Suppose that $V \doteq A(W, Y).$
   2. $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from the supposition 2 and the supposition 4.1].
   3. $\mathrm{Step}^1(P; W, Y, V)$ [definition of $\mathrm{Step}^1,$ from above].
   4. $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
   5. $\mathrm{Step}(P; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
   6. $V \doteq A(W, Y) \Rightarrow \mathrm{Step}(P; W, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.1].
5. $\mathrm{Step}(P; W, Y, V) \Leftrightarrow V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from 3.7 and 4.6].
6. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Leftrightarrow V \doteq A(W, Y))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
7. This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* Let $Q(V)$ be the right side: $\bigvee V_1\ (P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$

1. Let $k$ be any number, and let $Y$ and $V$ be anything.
2. *From left to right.*
   1. Suppose that $\mathrm{Step}(P; k\texttt{+1}, Y, V).$
   2. $\mathrm{Step}^1(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^2(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^3(P; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step},$ from above].
   3. Case: $\mathrm{Step}^1(P; k\texttt{+1}, Y, V).$
      1. $\mathrm{Simple}(k\texttt{+1}) \curlywedge V \doteq A(k\texttt{+1}, Y)$ [definition of $\mathrm{Step}^1,$ from the case 2.3].
      2. $\mathrm{Simple}(k\texttt{+1})$ [by $\curlywedge$ elimination, from above].
      3. $\mathrm{Simple}(k\texttt{+1}) \Rightarrow k\texttt{+1} \mathrel{\sim\doteq} k\texttt{+1}$ [R4, part 1, with $k\texttt{+1}$ for $W$].
      4. $k\texttt{+1} \mathrel{\sim\doteq} k\texttt{+1}$ [by $\Rightarrow$ elimination, from 2.3.3 and 2.3.2].
      5. $k\texttt{+1} \doteq k\texttt{+1}$ [equality].
      6. $\sharp$ [by $\Rightarrow$ elimination, from 2.3.4 and 2.3.5].
      7. $Q(V)$ [by $\sharp$ elimination, from above].
   4. Case: $\mathrm{Step}^2(P; k\texttt{+1}, Y, V).$
      1. $\bigvee j\ \bigvee V_1\ (k\texttt{+1} \doteq j\texttt{+1} \curlywedge P(j, b(j, Y), V_1) \curlywedge V \doteq B(j, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 2.4].
      2. Take $j$ and $V_1$ such that $k\texttt{+1} \doteq j\texttt{+1} \curlywedge P(j, b(j, Y), V_1) \curlywedge V \doteq B(j, Y, V_1).$
      3. $k \doteq j$ [by $\curlywedge$ elimination on the choice in 2.4.2, then N5].
      4. $P(k, b(k, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 2.4.2, then equality, from 2.4.3].
      5. $V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 2.4.2, then equality, from 2.4.3].
      6. $P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ introduction, from 2.4.4 and 2.4.5].
      7. $Q(V)$ [by $\bigvee$ introduction, from above].
      8. $Q(V)$ [by $\bigvee$ elimination on 2.4.1, twice, which discharges the choice in 2.4.2, from above. The letters $j$ and $V_1$ are not free in this statement].
   5. Case: $\mathrm{Step}^3(P; k\texttt{+1}, Y, V).$
      1. $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (k\texttt{+1} \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 2.5].
      2. Take $X,$ $L,$ $V_1$ and $V_2$ such that $k\texttt{+1} \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
      3. $k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [R4, part 3].
      4. $\sharp$ [by $\curlywedge$ elimination on the choice in 2.5.2, then $\Rightarrow$ elimination, from 2.5.3].
      5. $Q(V)$ [by $\sharp$ elimination, from above].
      6. $Q(V)$ [by $\bigvee$ elimination on 2.5.1, four times, which discharges the choice in 2.5.2, from above. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
   6. $Q(V)$ [by $\curlyvee$ elimination on 2.2, twice. All cases end with this statement: 2.3.7, 2.4.8 and 2.5.6].
   7. $\mathrm{Step}(P; k\texttt{+1}, Y, V) \Rightarrow Q(V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $Q(V),$ that is, $\bigvee V_1\ (P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$
   2. Take $V_1$ such that $P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
   3. $k\texttt{+1} \doteq k\texttt{+1}$ [equality].
   4. $k\texttt{+1} \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 3.2, then $\curlywedge$ introduction, twice, from 3.3].
   5. $\bigvee j\ \bigvee V_1\ (k\texttt{+1} \doteq j\texttt{+1} \curlywedge P(j, b(j, Y), V_1) \curlywedge V \doteq B(j, Y, V_1))$ [by $\bigvee$ introduction, twice, with $k$ for $j,$ from above].
   6. $\mathrm{Step}^2(P; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step}^2,$ from above].
   7. $\mathrm{Step}^1(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^2(P; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step}^3(P; k\texttt{+1}, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
   8. $\mathrm{Step}(P; k\texttt{+1}, Y, V)$ [definition of $\mathrm{Step},$ from above].
   9. $\mathrm{Step}(P; k\texttt{+1}, Y, V)$ [by $\bigvee$ elimination on the supposition 3.1, which discharges the choice in 3.2, from above. The letter $V_1$ is not free in this statement].
   10. $Q(V) \Rightarrow \mathrm{Step}(P; k\texttt{+1}, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $\mathrm{Step}(P; k\texttt{+1}, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 2.7 and 3.10].
5. This holds for every number $k,$ and for all $Y$ and $V$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* Let $Q(V)$ be the right side:
$\bigvee V_1\ \bigvee V_2\ (P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

1. Let $X,$ $Y$ and $V$ be anything, and $L$ any tuple.
2. *From left to right.*
   1. Suppose that $\mathrm{Step}(P; X :: L, Y, V).$
   2. $\mathrm{Step}^1(P; X :: L, Y, V) \curlyvee \mathrm{Step}^2(P; X :: L, Y, V) \curlyvee \mathrm{Step}^3(P; X :: L, Y, V)$ [definition of $\mathrm{Step},$ from above].
   3. Case: $\mathrm{Step}^1(P; X :: L, Y, V).$
      1. $\mathrm{Simple}(X :: L) \curlywedge V \doteq A(X :: L, Y)$ [definition of $\mathrm{Step}^1,$ from the case 2.3].
      2. $\mathrm{Simple}(X :: L)$ [by $\curlywedge$ elimination, from above].
      3. $\mathrm{Simple}(X :: L) \Rightarrow X :: L \mathrel{\sim\doteq} X :: L$ [R4, part 2, with $X :: L$ for $W$].
      4. $X :: L \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ elimination, from 2.3.3 and 2.3.2].
      5. $X :: L \doteq X :: L$ [equality].
      6. $\sharp$ [by $\Rightarrow$ elimination, from 2.3.4 and 2.3.5].
      7. $Q(V)$ [by $\sharp$ elimination, from above].
   4. Case: $\mathrm{Step}^2(P; X :: L, Y, V).$
      1. $\bigvee k\ \bigvee V_1\ (X :: L \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 2.4].
      2. Take $k$ and $V_1$ such that $X :: L \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
      3. $k\texttt{+1} \mathrel{\sim\doteq} X :: L$ [R4, part 3].
      4. $X :: L \mathrel{\sim\doteq} k\texttt{+1}$ [C8, part 1, from above].
      5. $\sharp$ [by $\curlywedge$ elimination on the choice in 2.4.2, then $\Rightarrow$ elimination, from 2.4.4].
      6. $Q(V)$ [by $\sharp$ elimination, from above].
      7. $Q(V)$ [by $\bigvee$ elimination on 2.4.1, twice, which discharges the choice in 2.4.2, from above. The letters $k$ and $V_1$ are not free in this statement].
   5. Case: $\mathrm{Step}^3(P; X :: L, Y, V).$
      1. $\bigvee Z\ \bigvee M\ \bigvee V_1\ \bigvee V_2\ (X :: L \doteq Z :: M \curlywedge P(Z, c(Z, M, Y), V_1) \curlywedge P(M, d(Z, M, Y), V_2) \curlywedge V \doteq C(Z, M, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 2.5].
      2. Take $Z,$ $M,$ $V_1$ and $V_2$ such that $X :: L \doteq Z :: M \curlywedge P(Z, c(Z, M, Y), V_1) \curlywedge P(M, d(Z, M, Y), V_2) \curlywedge V \doteq C(Z, M, Y, V_1, V_2).$
      3. $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on the choice in 2.5.2, then T5].
      4. $P(X, c(X, L, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 2.5.2 and on 2.5.3, then equality].
      5. $P(L, d(X, L, Y), V_2)$ [by $\curlywedge$ elimination on the choice in 2.5.2 and on 2.5.3, then equality].
      6. $V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 2.5.2 and on 2.5.3, then equality].
      7. $P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 2.5.4, 2.5.5 and 2.5.6].
      8. $Q(V)$ [by $\bigvee$ introduction, twice, from above].
      9. $Q(V)$ [by $\bigvee$ elimination on 2.5.1, four times, which discharges the choice in 2.5.2, from above. The letters $Z,$ $M,$ $V_1$ and $V_2$ are not free in this statement].
   6. $Q(V)$ [by $\curlyvee$ elimination on 2.2, twice. All cases end with this statement: 2.3.7, 2.4.7 and 2.5.9].
   7. $\mathrm{Step}(P; X :: L, Y, V) \Rightarrow Q(V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $Q(V),$ that is, $\bigvee V_1\ \bigvee V_2\ (P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
   2. Take $V_1$ and $V_2$ such that $P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
   3. $X :: L \doteq X :: L$ [equality].
   4. $X :: L \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 3.2, then $\curlywedge$ introduction, three times, from 3.3].
   5. $\bigvee Z\ \bigvee M\ \bigvee V_1\ \bigvee V_2\ (X :: L \doteq Z :: M \curlywedge P(Z, c(Z, M, Y), V_1) \curlywedge P(M, d(Z, M, Y), V_2) \curlywedge V \doteq C(Z, M, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, with $X$ for $Z$ and $L$ for $M,$ from above].
   6. $\mathrm{Step}^3(P; X :: L, Y, V)$ [definition of $\mathrm{Step}^3,$ from above].
   7. $\mathrm{Step}^1(P; X :: L, Y, V) \curlyvee \mathrm{Step}^2(P; X :: L, Y, V) \curlyvee \mathrm{Step}^3(P; X :: L, Y, V)$ [by $\curlyvee$ introduction, from above].
   8. $\mathrm{Step}(P; X :: L, Y, V)$ [definition of $\mathrm{Step},$ from above].
   9. $\mathrm{Step}(P; X :: L, Y, V)$ [by $\bigvee$ elimination on the supposition 3.1, twice, which discharges the choice in 3.2, from above. The letters $V_1$ and $V_2$ are not free in this statement].
   10. $Q(V) \Rightarrow \mathrm{Step}(P; X :: L, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $\mathrm{Step}(P; X :: L, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 2.7 and 3.10].
5. This holds for all $X,$ $Y$ and $V,$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**R6 (from** $P$ **to** $P'$**).** Let $P(X, Y, V)$ and $P'(X, Y, V)$ be any statements about $X,$ $Y$ and $V.$

$\bigwedge X\ \bigwedge Y\ \bigwedge V\ (P(X, Y, V) \Rightarrow P'(X, Y, V)) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Rightarrow \mathrm{Step}(P'; W, Y, V)).$

*Proof.*

1. Let $W,$ $Y$ and $V$ be anything.
2. Suppose that $\bigwedge X\ \bigwedge Y\ \bigwedge V\ (P(X, Y, V) \Rightarrow P'(X, Y, V)).$
3. Suppose that $\mathrm{Step}(P; W, Y, V).$
4. $\mathrm{Step}^1(P; W, Y, V) \curlyvee \mathrm{Step}^2(P; W, Y, V) \curlyvee \mathrm{Step}^3(P; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
5. Case: $\mathrm{Step}^1(P; W, Y, V).$
   1. $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step}^1,$ from the case 5].
   2. $\mathrm{Step}^1(P'; W, Y, V)$ [definition of $\mathrm{Step}^1,$ from above].
   3. $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
6. Case: $\mathrm{Step}^2(P; W, Y, V).$
   1. $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 6].
   2. Take $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge P(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
   3. $P(k, b(k, Y), V_1) \Rightarrow P'(k, b(k, Y), V_1)$ [by $\bigwedge$ elimination, with $k$ for $X,$ $b(k, Y)$ for $Y,$ and $V_1$ for $V,$ from the supposition 2].
   4. $P'(k, b(k, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 6.2, then $\Rightarrow$ elimination, from 6.3].
   5. $W \doteq k\texttt{+1} \curlywedge P'(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 6.2, then $\curlywedge$ introduction, twice, from 6.4].
   6. $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge P'(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, twice, from above].
   7. $\mathrm{Step}^2(P'; W, Y, V)$ [definition of $\mathrm{Step}^2,$ from above].
   8. $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
   9. $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\bigvee$ elimination on 6.1, twice, which discharges the choice in 6.2, from above. The letters $k$ and $V_1$ are not free in this statement].
7. Case: $\mathrm{Step}^3(P; W, Y, V).$
   1. $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 7].
   2. Take $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge P(X, c(X, L, Y), V_1) \curlywedge P(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
   3. $P(X, c(X, L, Y), V_1) \Rightarrow P'(X, c(X, L, Y), V_1)$ [by $\bigwedge$ elimination, with $c(X, L, Y)$ for $Y,$ and $V_1$ for $V,$ from the supposition 2].
   4. $P'(X, c(X, L, Y), V_1)$ [by $\curlywedge$ elimination on the choice in 7.2, then $\Rightarrow$ elimination, from 7.3].
   5. $P(L, d(X, L, Y), V_2) \Rightarrow P'(L, d(X, L, Y), V_2)$ [by $\bigwedge$ elimination, with $L$ for $X,$ $d(X, L, Y)$ for $Y,$ and $V_2$ for $V,$ from the supposition 2].
   6. $P'(L, d(X, L, Y), V_2)$ [by $\curlywedge$ elimination on the choice in 7.2, then $\Rightarrow$ elimination, from 7.5].
   7. $W \doteq X :: L \curlywedge P'(X, c(X, L, Y), V_1) \curlywedge P'(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 7.2, then $\curlywedge$ introduction, three times, from 7.4 and 7.6].
   8. $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge P'(X, c(X, L, Y), V_1) \curlywedge P'(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, from above].
   9. $\mathrm{Step}^3(P'; W, Y, V)$ [definition of $\mathrm{Step}^3,$ from above].
   10. $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ introduction, from above].
   11. $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\bigvee$ elimination on 7.1, four times, which discharges the choice in 7.2, from above. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
8. $\mathrm{Step}^1(P'; W, Y, V) \curlyvee \mathrm{Step}^2(P'; W, Y, V) \curlyvee \mathrm{Step}^3(P'; W, Y, V)$ [by $\curlyvee$ elimination on 4, twice. All cases end with this statement: 5.3, 6.9 and 7.11].
9. $\mathrm{Step}(P'; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
10. $\mathrm{Step}(P; W, Y, V) \Rightarrow \mathrm{Step}(P'; W, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
11. $\bigwedge X\ \bigwedge Y\ \bigwedge V\ (P(X, Y, V) \Rightarrow P'(X, Y, V)) \Rightarrow (\mathrm{Step}(P; W, Y, V) \Rightarrow \mathrm{Step}(P'; W, Y, V))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
12. This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

### 3.4 Facts about records

A value for $X :: L$ needs a record for $X$ and a record for $L.$ R7 is used to put both into one tuple. Joined tuples
(§1.1.3.6) cannot be used for this, because they are defined by recursion.

**R7 (putting two tuples together).** $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

*Proof.* Let $\tau$ be any tuple. By C4, where $H(\sigma)$ is: $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

1. *Base.*
   1. Let $U$ be anything.
   2. Suppose that $U \in \tau.$
   3. $U \in \varepsilon \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
   4. $U \in \tau \Rightarrow U \in \varepsilon \curlyvee U \in \tau$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   5. Suppose that $U \in \varepsilon \curlyvee U \in \tau.$
   6. Case: $U \in \varepsilon.$
      1. $\sim\negthinspace (U \in \varepsilon)$ [T6, part 1].
      2. $\sharp$ [by $\Rightarrow$ elimination, from 1.6.1 and the case 1.6].
      3. $U \in \tau$ [by $\sharp$ elimination, from above].
   7. Case: $U \in \tau.$
      1. $U \in \tau$ [Supposition, from the case 1.7].
   8. $U \in \tau$ [by $\curlyvee$ elimination on the supposition 1.5. Both cases end with this statement: 1.6.3 and 1.7.1].
   9. $U \in \varepsilon \curlyvee U \in \tau \Rightarrow U \in \tau$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.5].
   10. $U \in \tau \Leftrightarrow U \in \varepsilon \curlyvee U \in \tau$ [by $\curlywedge$ introduction, from 1.4 and 1.9].
   11. $\bigwedge U\ (U \in \tau \Leftrightarrow U \in \varepsilon \curlyvee U \in \tau)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
   12. $H(\varepsilon)$ [by $\bigvee$ introduction, with $\tau$ for $\rho,$ from above].
2. *Step.*
   1. Let $X$ be anything and $\sigma$ any tuple.
   2. Suppose that $H(\sigma)$ (the induction hypothesis), that is, $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
   3. Take $\rho$ such that $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
   4. Let $U$ be anything.
   5. $U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau$ [by $\bigwedge$ elimination, from the choice in 2.3].
   6. *From left to right.*
      1. Suppose that $U \in X :: \rho.$
      2. $U \doteq X \curlyvee U \in \rho$ [T6, part 2, from left to right, from above].
      3. Case: $U \doteq X.$
         1. $U \doteq X \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from the case 2.6.3].
         2. $U \in X :: \sigma$ [T6, part 2, from right to left, from above].
         3. $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
      4. Case: $U \in \rho.$
         1. $U \in \sigma \curlyvee U \in \tau$ [by $\curlywedge$ elimination on 2.5, then $\Rightarrow$ elimination, from the case 2.6.4].
         2. Case: $U \in \sigma.$
            1. $U \doteq X \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from the case 2.6.4.2].
            2. $U \in X :: \sigma$ [T6, part 2, from right to left, from above].
            3. $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from above].
         3. Case: $U \in \tau.$
            1. $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from the case 2.6.4.3].
         4. $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ elimination on 2.6.4.1. Both cases end with this statement: 2.6.4.2.3 and 2.6.4.3.1].
      5. $U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlyvee$ elimination on 2.6.2. Both cases end with this statement: 2.6.3.3 and 2.6.4.4].
      6. $U \in X :: \rho \Rightarrow U \in X :: \sigma \curlyvee U \in \tau$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.6.1].
   7. *From right to left.*
      1. Suppose that $U \in X :: \sigma \curlyvee U \in \tau.$
      2. Case: $U \in X :: \sigma.$
         1. $U \doteq X \curlyvee U \in \sigma$ [T6, part 2, from left to right, from the case 2.7.2].
         2. Case: $U \doteq X.$
            1. $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ introduction, from the case 2.7.2.2].
         3. Case: $U \in \sigma.$
            1. $U \in \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from the case 2.7.2.3].
            2. $U \in \rho$ [by $\curlywedge$ elimination on 2.5, then $\Rightarrow$ elimination, from 2.7.2.3.1].
            3. $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ introduction, from above].
         4. $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ elimination on 2.7.2.1. Both cases end with this statement: 2.7.2.2.1 and 2.7.2.3.3].
      3. Case: $U \in \tau.$
         1. $U \in \sigma \curlyvee U \in \tau$ [by $\curlyvee$ introduction, from the case 2.7.3].
         2. $U \in \rho$ [by $\curlywedge$ elimination on 2.5, then $\Rightarrow$ elimination, from 2.7.3.1].
         3. $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ introduction, from above].
      4. $U \doteq X \curlyvee U \in \rho$ [by $\curlyvee$ elimination on the supposition 2.7.1. Both cases end with this statement: 2.7.2.4 and 2.7.3.3].
      5. $U \in X :: \rho$ [T6, part 2, from right to left, from above].
      6. $U \in X :: \sigma \curlyvee U \in \tau \Rightarrow U \in X :: \rho$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.7.1].
   8. $U \in X :: \rho \Leftrightarrow U \in X :: \sigma \curlyvee U \in \tau$ [by $\curlywedge$ introduction, from 2.6.6 and 2.7.6].
   9. $\bigwedge U\ (U \in X :: \rho \Leftrightarrow U \in X :: \sigma \curlyvee U \in \tau)$ [by $\bigwedge$ introduction, from above, announced in 2.4].
   10. $H(X :: \sigma)$ [by $\bigvee$ introduction, with $X :: \rho$ for $\rho,$ from above].
   11. $H(X :: \sigma)$ [by $\bigvee$ elimination on the supposition 2.2, which discharges the choice in 2.3, from above. The letter $\rho$ is not free in this statement].
   12. $H(\sigma) \Rightarrow H(X :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. $\bigwedge X\ \bigwedge \sigma\ (H(\sigma) \Rightarrow H(X :: \sigma))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge \sigma\ H(\sigma)$ [C4, from 1.12 and 2.13]. ∎

**R8 (records).**

1. $\mathrm{Rec}(\varepsilon).$
2. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec}((W, Y, V) :: \sigma).$
3. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec}(\rho).$

*Proof of part 1.*

1. Let $W,$ $Y$ and $V$ be anything.
2. Suppose that $(W, Y, V) \in \varepsilon.$
3. $\sim\negthinspace ((W, Y, V) \in \varepsilon)$ [T6, part 1].
4. $\sharp$ [by $\Rightarrow$ elimination, from 3 and the supposition 2].
5. $\mathrm{Step}(\varepsilon; W, Y, V)$ [by $\sharp$ elimination, from above].
6. $(W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step}(\varepsilon; W, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
7. $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step}(\varepsilon; W, Y, V))$ [by $\bigwedge$ introduction, from above, announced in 1].
8. $\mathrm{Rec}(\varepsilon)$ [definition of $\mathrm{Rec},$ from above]. ∎

*Proof of part 2.* Let $\tau$ be $(W, Y, V) :: \sigma.$

1. Let $W,$ $Y$ and $V$ be anything, and $\sigma$ any tuple.
2. Suppose that $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V).$
3. $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \sigma \Rightarrow \mathrm{Step}(\sigma; W', Y', V'))$ [by $\curlywedge$ elimination on the supposition 2, then definition of $\mathrm{Rec}$].
4. Let $X,$ $Z$ and $U$ be anything.
5. Suppose that $(X, Z, U) \in \sigma.$
6. $(X, Z, U) \doteq (W, Y, V) \curlyvee (X, Z, U) \in \sigma$ [by $\curlyvee$ introduction, from above].
7. $(X, Z, U) \in \tau$ [T6, part 2, from right to left, from above].
8. $(X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \tau$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5].
9. $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \tau)$ [by $\bigwedge$ introduction, from above, announced in 4].
10. Let $W',$ $Y'$ and $V'$ be anything.
11. Suppose that $(W', Y', V') \in \tau.$
12. $(W', Y', V') \doteq (W, Y, V) \curlyvee (W', Y', V') \in \sigma$ [T6, part 2, from left to right, from above].
13. Case: $(W', Y', V') \doteq (W, Y, V).$
    1. $W' \doteq W \curlywedge Y' \doteq Y \curlywedge V' \doteq V$ [C7, part 3, from the case 13].
    2. $\mathrm{Step}(\sigma; W', Y', V')$ [by $\curlywedge$ elimination on the supposition 2 and on 13.1, then equality].
14. Case: $(W', Y', V') \in \sigma.$
    1. $(W', Y', V') \in \sigma \Rightarrow \mathrm{Step}(\sigma; W', Y', V')$ [by $\bigwedge$ elimination, from 3].
    2. $\mathrm{Step}(\sigma; W', Y', V')$ [by $\Rightarrow$ elimination, from 14.1 and the case 14].
15. $\mathrm{Step}(\sigma; W', Y', V')$ [by $\curlyvee$ elimination on 12. Both cases end with this statement: 13.2 and 14.2].
16. $\mathrm{Step}(\sigma; W', Y', V') \Rightarrow \mathrm{Step}(\tau; W', Y', V')$ [R6, from 9].
17. $\mathrm{Step}(\tau; W', Y', V')$ [by $\Rightarrow$ elimination, from 16 and 15].
18. $(W', Y', V') \in \tau \Rightarrow \mathrm{Step}(\tau; W', Y', V')$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 11].
19. $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \tau \Rightarrow \mathrm{Step}(\tau; W', Y', V'))$ [by $\bigwedge$ introduction, from above, announced in 10].
20. $\mathrm{Rec}(\tau)$ [definition of $\mathrm{Rec},$ from above].
21. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec}((W, Y, V) :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
22. This holds for all $W,$ $Y$ and $V,$ and every tuple $\sigma$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $\sigma,$ $\tau$ and $\rho$ be any tuples.
2. Suppose that $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
3. $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination, from above].
4. *More values.*
   1. Let $X,$ $Z$ and $U$ be anything.
   2. Suppose that $(X, Z, U) \in \sigma.$
   3. $(X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\curlyvee$ introduction, from above].
   4. $(X, Z, U) \in \rho \Leftrightarrow (X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\bigwedge$ elimination, with $(X, Z, U)$ for $U,$ from 3].
   5. $(X, Z, U) \in \rho$ [by $\curlywedge$ elimination on 4.4, then $\Rightarrow$ elimination, from 4.3].
   6. $(X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \rho$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2].
   7. $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \sigma \Rightarrow (X, Z, U) \in \rho)$ [by $\bigwedge$ introduction, from above, announced in 4.1].
   8. Let $X,$ $Z$ and $U$ be anything.
   9. Suppose that $(X, Z, U) \in \tau.$
   10. $(X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\curlyvee$ introduction, from above].
   11. $(X, Z, U) \in \rho \Leftrightarrow (X, Z, U) \in \sigma \curlyvee (X, Z, U) \in \tau$ [by $\bigwedge$ elimination, with $(X, Z, U)$ for $U,$ from 3].
   12. $(X, Z, U) \in \rho$ [by $\curlywedge$ elimination on 4.11, then $\Rightarrow$ elimination, from 4.10].
   13. $(X, Z, U) \in \tau \Rightarrow (X, Z, U) \in \rho$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.9].
   14. $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \tau \Rightarrow (X, Z, U) \in \rho)$ [by $\bigwedge$ introduction, from above, announced in 4.8].
5. Let $W,$ $Y$ and $V$ be anything.
6. Suppose that $(W, Y, V) \in \rho.$
7. $(W, Y, V) \in \rho \Leftrightarrow (W, Y, V) \in \sigma \curlyvee (W, Y, V) \in \tau$ [by $\bigwedge$ elimination, with $(W, Y, V)$ for $U,$ from 3].
8. $(W, Y, V) \in \sigma \curlyvee (W, Y, V) \in \tau$ [by $\curlywedge$ elimination on 7, then $\Rightarrow$ elimination, from the supposition 6].
9. Case: $(W, Y, V) \in \sigma.$
   1. $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \sigma \Rightarrow \mathrm{Step}(\sigma; W, Y, V))$ [by $\curlywedge$ elimination on the supposition 2, then definition of $\mathrm{Rec}$].
   2. $(W, Y, V) \in \sigma \Rightarrow \mathrm{Step}(\sigma; W, Y, V)$ [by $\bigwedge$ elimination, from above].
   3. $\mathrm{Step}(\sigma; W, Y, V)$ [by $\Rightarrow$ elimination, from 9.2 and the case 9].
   4. $\mathrm{Step}(\sigma; W, Y, V) \Rightarrow \mathrm{Step}(\rho; W, Y, V)$ [R6, from 4.7].
   5. $\mathrm{Step}(\rho; W, Y, V)$ [by $\Rightarrow$ elimination, from 9.4 and 9.3].
10. Case: $(W, Y, V) \in \tau.$
    1. $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V))$ [by $\curlywedge$ elimination on the supposition 2, then definition of $\mathrm{Rec}$].
    2. $(W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V)$ [by $\bigwedge$ elimination, from above].
    3. $\mathrm{Step}(\tau; W, Y, V)$ [by $\Rightarrow$ elimination, from 10.2 and the case 10].
    4. $\mathrm{Step}(\tau; W, Y, V) \Rightarrow \mathrm{Step}(\rho; W, Y, V)$ [R6, from 4.14].
    5. $\mathrm{Step}(\rho; W, Y, V)$ [by $\Rightarrow$ elimination, from 10.4 and 10.3].
11. $\mathrm{Step}(\rho; W, Y, V)$ [by $\curlyvee$ elimination on 8. Both cases end with this statement: 9.5 and 10.5].
12. $(W, Y, V) \in \rho \Rightarrow \mathrm{Step}(\rho; W, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 6].
13. $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \rho \Rightarrow \mathrm{Step}(\rho; W, Y, V))$ [by $\bigwedge$ introduction, from above, announced in 5].
14. $\mathrm{Rec}(\rho)$ [definition of $\mathrm{Rec},$ from above].
15. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec}(\rho)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
16. This holds for all tuples $\sigma,$ $\tau$ and $\rho$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

## 4. Exactly one value

$\mathrm{Val}(W, Y, V)$ says that there is a record in which $V$ is the value for $W$ and $Y.$ R9 says that these values fulfill
the equations of §3.1, and R10 that there is exactly one of them for all $W$ and $Y.$

**R9 (values and steps).** $\mathrm{Val}(W, Y, V) \Leftrightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V).$

*Proof.*

1. Let $W,$ $Y$ and $V$ be anything.
2. *From left to right.*
   1. Suppose that $\mathrm{Val}(W, Y, V).$
   2. $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau)$ [definition of $\mathrm{Val},$ from above].
   3. Take $\tau$ such that $\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau.$
   4. Let $X,$ $Z$ and $U$ be anything.
   5. Suppose that $(X, Z, U) \in \tau.$
   6. $\mathrm{Rec}(\tau) \curlywedge (X, Z, U) \in \tau$ [by $\curlywedge$ elimination on the choice in 2.3, then $\curlywedge$ introduction, from the supposition 2.5].
   7. $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (X, Z, U) \in \tau)$ [by $\bigvee$ introduction, from above].
   8. $\mathrm{Val}(X, Z, U)$ [definition of $\mathrm{Val},$ from above].
   9. $(X, Z, U) \in \tau \Rightarrow \mathrm{Val}(X, Z, U)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.5].
   10. $\bigwedge X\ \bigwedge Z\ \bigwedge U\ ((X, Z, U) \in \tau \Rightarrow \mathrm{Val}(X, Z, U))$ [by $\bigwedge$ introduction, from above, announced in 2.4].
   11. $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V))$ [by $\curlywedge$ elimination on the choice in 2.3, then definition of $\mathrm{Rec}$].
   12. $(W, Y, V) \in \tau \Rightarrow \mathrm{Step}(\tau; W, Y, V)$ [by $\bigwedge$ elimination, from above].
   13. $\mathrm{Step}(\tau; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 2.3, then $\Rightarrow$ elimination, from 2.12].
   14. $\mathrm{Step}(\tau; W, Y, V) \Rightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V)$ [R6, from 2.10].
   15. $\mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\Rightarrow$ elimination, from 2.14 and 2.13].
   16. $\mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\bigvee$ elimination on 2.2, which discharges the choice in 2.3, from above. The letter $\tau$ is not free in this statement].
   17. $\mathrm{Val}(W, Y, V) \Rightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $\mathrm{Step}(\mathrm{Val}; W, Y, V).$
   2. $\mathrm{Step}^1(\mathrm{Val}; W, Y, V) \curlyvee \mathrm{Step}^2(\mathrm{Val}; W, Y, V) \curlyvee \mathrm{Step}^3(\mathrm{Val}; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
   3. Case: $\mathrm{Step}^1(\mathrm{Val}; W, Y, V).$
      1. $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y)$ [definition of $\mathrm{Step}^1,$ from the case 3.3].
      2. $\mathrm{Step}^1(\varepsilon; W, Y, V)$ [definition of $\mathrm{Step}^1,$ from above].
      3. $\mathrm{Step}^1(\varepsilon; W, Y, V) \curlyvee \mathrm{Step}^2(\varepsilon; W, Y, V) \curlyvee \mathrm{Step}^3(\varepsilon; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
      4. $\mathrm{Step}(\varepsilon; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
      5. $\mathrm{Rec}(\varepsilon)$ [R8, part 1].
      6. $\mathrm{Rec}(\varepsilon) \curlywedge \mathrm{Step}(\varepsilon; W, Y, V)$ [by $\curlywedge$ introduction, from 3.3.5 and 3.3.4].
      7. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, with $\varepsilon$ for $\sigma,$ from above].
   4. Case: $\mathrm{Step}^2(\mathrm{Val}; W, Y, V).$
      1. $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge \mathrm{Val}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1))$ [definition of $\mathrm{Step}^2,$ from the case 3.4].
      2. Take $k$ and $V_1$ such that $W \doteq k\texttt{+1} \curlywedge \mathrm{Val}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1).$
      3. $\mathrm{Val}(k, b(k, Y), V_1)$ [by $\curlywedge$ elimination, from the choice in 3.4.2].
      4. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma)$ [definition of $\mathrm{Val},$ from above].
      5. Take $\sigma$ such that $\mathrm{Rec}(\sigma) \curlywedge (k, b(k, Y), V_1) \in \sigma.$
      6. $W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 3.4.2 and on the choice in 3.4.5, then $\curlywedge$ introduction, twice].
      7. $\bigvee k\ \bigvee V_1\ (W \doteq k\texttt{+1} \curlywedge (k, b(k, Y), V_1) \in \sigma \curlywedge V \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, twice, from above].
      8. $\mathrm{Step}^2(\sigma; W, Y, V)$ [definition of $\mathrm{Step}^2,$ from above].
      9. $\mathrm{Step}^1(\sigma; W, Y, V) \curlyvee \mathrm{Step}^2(\sigma; W, Y, V) \curlyvee \mathrm{Step}^3(\sigma; W, Y, V)$ [by $\curlyvee$ introduction, twice, from above].
      10. $\mathrm{Step}(\sigma; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
      11. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V)$ [by $\curlywedge$ elimination on the choice in 3.4.5, then $\curlywedge$ introduction, from 3.4.10].
      12. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, from above].
      13. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3.4.4, which discharges the choice in 3.4.5, from above. The letter $\sigma$ is not free in this statement].
      14. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3.4.1, twice, which discharges the choice in 3.4.2, from above. The letters $k$ and $V_1$ are not free in this statement].
   5. Case: $\mathrm{Step}^3(\mathrm{Val}; W, Y, V).$
      1. $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge \mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [definition of $\mathrm{Step}^3,$ from the case 3.5].
      2. Take $X,$ $L,$ $V_1$ and $V_2$ such that $W \doteq X :: L \curlywedge \mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2).$
      3. $\mathrm{Val}(X, c(X, L, Y), V_1)$ [by $\curlywedge$ elimination, from the choice in 3.5.2].
      4. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma)$ [definition of $\mathrm{Val},$ from above].
      5. Take $\sigma$ such that $\mathrm{Rec}(\sigma) \curlywedge (X, c(X, L, Y), V_1) \in \sigma.$
      6. $\mathrm{Val}(L, d(X, L, Y), V_2)$ [by $\curlywedge$ elimination, from the choice in 3.5.2].
      7. $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (L, d(X, L, Y), V_2) \in \tau)$ [definition of $\mathrm{Val},$ from above].
      8. Take $\tau$ such that $\mathrm{Rec}(\tau) \curlywedge (L, d(X, L, Y), V_2) \in \tau.$
      9. $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [R7].
      10. Take $\rho$ such that $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
      11. $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Rec}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination on the choice in 3.5.5 and on the choice in 3.5.8, then $\curlywedge$ introduction, twice, from the choice in 3.5.10].
      12. $\mathrm{Rec}(\rho)$ [R8, part 3, from above].
      13. $(X, c(X, L, Y), V_1) \in \sigma \curlyvee (X, c(X, L, Y), V_1) \in \tau$ [by $\curlywedge$ elimination on the choice in 3.5.5, then $\curlyvee$ introduction].
      14. $(X, c(X, L, Y), V_1) \in \rho \Leftrightarrow (X, c(X, L, Y), V_1) \in \sigma \curlyvee (X, c(X, L, Y), V_1) \in \tau$ [by $\bigwedge$ elimination, with $(X, c(X, L, Y), V_1)$ for $U,$ from the choice in 3.5.10].
      15. $(X, c(X, L, Y), V_1) \in \rho$ [by $\curlywedge$ elimination on 3.5.14, then $\Rightarrow$ elimination, from 3.5.13].
      16. $(L, d(X, L, Y), V_2) \in \sigma \curlyvee (L, d(X, L, Y), V_2) \in \tau$ [by $\curlywedge$ elimination on the choice in 3.5.8, then $\curlyvee$ introduction].
      17. $(L, d(X, L, Y), V_2) \in \rho \Leftrightarrow (L, d(X, L, Y), V_2) \in \sigma \curlyvee (L, d(X, L, Y), V_2) \in \tau$ [by $\bigwedge$ elimination, with $(L, d(X, L, Y), V_2)$ for $U,$ from the choice in 3.5.10].
      18. $(L, d(X, L, Y), V_2) \in \rho$ [by $\curlywedge$ elimination on 3.5.17, then $\Rightarrow$ elimination, from 3.5.16].
      19. $W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \rho \curlywedge (L, d(X, L, Y), V_2) \in \rho \curlywedge V \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 3.5.2, then $\curlywedge$ introduction, three times, from 3.5.15 and 3.5.18].
      20. $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \rho \curlywedge (L, d(X, L, Y), V_2) \in \rho \curlywedge V \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, four times, from above].
      21. $\mathrm{Step}^3(\rho; W, Y, V)$ [definition of $\mathrm{Step}^3,$ from above].
      22. $\mathrm{Step}^1(\rho; W, Y, V) \curlyvee \mathrm{Step}^2(\rho; W, Y, V) \curlyvee \mathrm{Step}^3(\rho; W, Y, V)$ [by $\curlyvee$ introduction, from above].
      23. $\mathrm{Step}(\rho; W, Y, V)$ [definition of $\mathrm{Step},$ from above].
      24. $\mathrm{Rec}(\rho) \curlywedge \mathrm{Step}(\rho; W, Y, V)$ [by $\curlywedge$ introduction, from 3.5.12 and 3.5.23].
      25. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, with $\rho$ for $\sigma,$ from above].
      26. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3.5.9, which discharges the choice in 3.5.10, from above. The letter $\rho$ is not free in this statement].
      27. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3.5.7, which discharges the choice in 3.5.8, from above. The letter $\tau$ is not free in this statement].
      28. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3.5.4, which discharges the choice in 3.5.5, from above. The letter $\sigma$ is not free in this statement].
      29. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\bigvee$ elimination on 3.5.1, four times, which discharges the choice in 3.5.2, from above. The letters $X,$ $L,$ $V_1$ and $V_2$ are not free in this statement].
   6. $\bigvee \sigma\ (\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V))$ [by $\curlyvee$ elimination on 3.2, twice. All cases end with this statement: 3.3.7, 3.4.14 and 3.5.29].
   7. Take $\sigma$ such that $\mathrm{Rec}(\sigma) \curlywedge \mathrm{Step}(\sigma; W, Y, V).$
   8. $\mathrm{Rec}((W, Y, V) :: \sigma)$ [R8, part 2, from the choice in 3.7].
   9. $(W, Y, V) \doteq (W, Y, V)$ [equality].
   10. $(W, Y, V) \doteq (W, Y, V) \curlyvee (W, Y, V) \in \sigma$ [by $\curlyvee$ introduction, from above].
   11. $(W, Y, V) \in (W, Y, V) :: \sigma$ [T6, part 2, from right to left, from above].
   12. $\mathrm{Rec}((W, Y, V) :: \sigma) \curlywedge (W, Y, V) \in (W, Y, V) :: \sigma$ [by $\curlywedge$ introduction, from 3.8 and 3.11].
   13. $\bigvee \tau\ (\mathrm{Rec}(\tau) \curlywedge (W, Y, V) \in \tau)$ [by $\bigvee$ introduction, with $(W, Y, V) :: \sigma$ for $\tau,$ from above].
   14. $\mathrm{Val}(W, Y, V)$ [definition of $\mathrm{Val},$ from above].
   15. $\mathrm{Val}(W, Y, V)$ [by $\bigvee$ elimination on 3.6, which discharges the choice in 3.7, from above. The letter $\sigma$ is not free in this statement].
   16. $\mathrm{Step}(\mathrm{Val}; W, Y, V) \Rightarrow \mathrm{Val}(W, Y, V)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $\mathrm{Val}(W, Y, V) \Leftrightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V)$ [by $\curlywedge$ introduction, from 2.17 and 3.16].
5. This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**R10** ($\mathrm{Val}$ **is functional**). $\bigvee V\ (\mathrm{Val}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, Y, V') \Rightarrow V' \doteq V)).$

*Proof.* By R3, where $H(X)$ is: $\bigwedge Y\ \bigvee V\ (\mathrm{Val}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, Y, V') \Rightarrow V' \doteq V)).$

1. *Simple.*
   1. Let $W$ be anything.
   2. Suppose that $\mathrm{Simple}(W).$
   3. Let $Y$ be anything.
   4. Let $V'$ be anything.
   5. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(\mathrm{Val}; W, Y, V') \Leftrightarrow V' \doteq A(W, Y))$ [R5, part 1, with $V'$ for $V$].
   6. $\mathrm{Step}(\mathrm{Val}; W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 1.5 and the supposition 1.2].
   7. $\mathrm{Val}(W, Y, V') \Leftrightarrow \mathrm{Step}(\mathrm{Val}; W, Y, V')$ [R9, with $V'$ for $V$].
   8. $\mathrm{Val}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [equivalence, from 1.7 and 1.6].
   9. $\bigwedge V'\ (\mathrm{Val}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y))$ [by $\bigwedge$ introduction, from above, announced in 1.4].
   10. $\mathrm{Val}(W, Y, A(W, Y)) \Leftrightarrow A(W, Y) \doteq A(W, Y)$ [by $\bigwedge$ elimination, with $A(W, Y)$ for $V',$ from above].
   11. $A(W, Y) \doteq A(W, Y)$ [equality].
   12. $\mathrm{Val}(W, Y, A(W, Y))$ [by $\curlywedge$ elimination on 1.10, then $\Rightarrow$ elimination, from 1.11].
   13. Let $V'$ be anything.
   14. $\mathrm{Val}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y)$ [by $\bigwedge$ elimination, from 1.9].
   15. $\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq A(W, Y)$ [by $\curlywedge$ elimination, from above].
   16. $\bigwedge V'\ (\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq A(W, Y))$ [by $\bigwedge$ introduction, from above, announced in 1.13].
   17. $\mathrm{Val}(W, Y, A(W, Y)) \curlywedge \bigwedge V'\ (\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq A(W, Y))$ [by $\curlywedge$ introduction, from 1.12 and 1.16].
   18. $\bigvee V\ (\mathrm{Val}(W, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(W, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $A(W, Y)$ for $V,$ from above].
   19. $H(W)$ [by $\bigwedge$ introduction, from above, announced in 1.3].
   20. $\mathrm{Simple}(W) \Rightarrow H(W)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   21. $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W))$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Numbers.*
   1. Let $k$ be any number.
   2. Suppose that $H(k)$ (the induction hypothesis).
   3. Let $Y$ be anything.
   4. $\bigvee V_1\ (\mathrm{Val}(k, b(k, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(k, b(k, Y), V') \Rightarrow V' \doteq V_1))$ [by $\bigwedge$ elimination, with $b(k, Y)$ for $Y,$ from the supposition 2.2].
   5. Take $V_1$ such that $\mathrm{Val}(k, b(k, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(k, b(k, Y), V') \Rightarrow V' \doteq V_1).$
   6. *The value.*
      1. $B(k, Y, V_1) \doteq B(k, Y, V_1)$ [equality].
      2. $\mathrm{Val}(k, b(k, Y), V_1) \curlywedge B(k, Y, V_1) \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 2.5, then $\curlywedge$ introduction, from 2.6.1].
      3. $\bigvee V_2\ (\mathrm{Val}(k, b(k, Y), V_2) \curlywedge B(k, Y, V_1) \doteq B(k, Y, V_2))$ [by $\bigvee$ introduction, with $V_1$ for $V_2,$ from above].
      4. $\mathrm{Step}(\mathrm{Val}; k\texttt{+1}, Y, B(k, Y, V_1))$ [R5, part 2, from right to left, from above].
      5. $\mathrm{Val}(k\texttt{+1}, Y, B(k, Y, V_1))$ [R9, from right to left, from above].
   7. *No other value.*
      1. Let $V'$ be anything.
      2. Suppose that $\mathrm{Val}(k\texttt{+1}, Y, V').$
      3. $\mathrm{Step}(\mathrm{Val}; k\texttt{+1}, Y, V')$ [R9, from left to right, from above].
      4. $\bigvee V_2\ (\mathrm{Val}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2))$ [R5, part 2, from left to right, from above].
      5. Take $V_2$ such that $\mathrm{Val}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2).$
      6. $\mathrm{Val}(k, b(k, Y), V_2) \Rightarrow V_2 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 2.5, then $\bigwedge$ elimination, with $V_2$ for $V'$].
      7. $V_2 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 2.7.5, then $\Rightarrow$ elimination, from 2.7.6].
      8. $V' \doteq B(k, Y, V_1)$ [by $\curlywedge$ elimination on the choice in 2.7.5, then equality, from 2.7.7].
      9. $V' \doteq B(k, Y, V_1)$ [by $\bigvee$ elimination on 2.7.4, which discharges the choice in 2.7.5, from above. The letter $V_2$ is not free in this statement].
      10. $\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.7.2].
      11. $\bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1))$ [by $\bigwedge$ introduction, from above, announced in 2.7.1].
   8. $\mathrm{Val}(k\texttt{+1}, Y, B(k, Y, V_1)) \curlywedge \bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq B(k, Y, V_1))$ [by $\curlywedge$ introduction, from 2.6.5 and 2.7.11].
   9. $\bigvee V\ (\mathrm{Val}(k\texttt{+1}, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $B(k, Y, V_1)$ for $V,$ from above].
   10. $\bigvee V\ (\mathrm{Val}(k\texttt{+1}, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(k\texttt{+1}, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 2.4, which discharges the choice in 2.5, from above. The letter $V_1$ is not free in this statement].
   11. $H(k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   12. $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *Tuples.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(X) \curlywedge H(L)$ (the induction hypothesis).
   3. Let $Y$ be anything.
   4. $\bigvee V_1\ (\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, c(X, L, Y), V') \Rightarrow V' \doteq V_1))$ [by $\curlywedge$ elimination on the supposition 3.2, then $\bigwedge$ elimination, with $c(X, L, Y)$ for $Y$].
   5. Take $V_1$ such that $\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \bigwedge V'\ (\mathrm{Val}(X, c(X, L, Y), V') \Rightarrow V' \doteq V_1).$
   6. $\bigvee V_2\ (\mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge \bigwedge V'\ (\mathrm{Val}(L, d(X, L, Y), V') \Rightarrow V' \doteq V_2))$ [by $\curlywedge$ elimination on the supposition 3.2, then $\bigwedge$ elimination, with $d(X, L, Y)$ for $Y$].
   7. Take $V_2$ such that $\mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge \bigwedge V'\ (\mathrm{Val}(L, d(X, L, Y), V') \Rightarrow V' \doteq V_2).$
   8. *The value.* $Z$ stands for $C(X, L, Y, V_1, V_2).$
      1. $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].
      2. $\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ elimination on the choice in 3.5 and on the choice in 3.7, then $\curlywedge$ introduction, twice, from 3.8.1].
      3. $\bigvee V_1\ \bigvee V_2\ (\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2))$ [by $\bigvee$ introduction, twice, from above].
      4. $\mathrm{Step}(\mathrm{Val}; X :: L, Y, Z)$ [R5, part 3, from right to left, from above].
      5. $\mathrm{Val}(X :: L, Y, Z)$ [R9, from right to left, from above].
   9. *No other value.*
      1. Let $V'$ be anything.
      2. Suppose that $\mathrm{Val}(X :: L, Y, V').$
      3. $\mathrm{Step}(\mathrm{Val}; X :: L, Y, V')$ [R9, from left to right, from above].
      4. $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2))$ [R5, part 3, from left to right, from above].
      5. Take $U_1$ and $U_2$ such that $\mathrm{Val}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2).$
      6. $\mathrm{Val}(X, c(X, L, Y), U_1) \Rightarrow U_1 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 3.5, then $\bigwedge$ elimination, with $U_1$ for $V'$].
      7. $U_1 \doteq V_1$ [by $\curlywedge$ elimination on the choice in 3.9.5, then $\Rightarrow$ elimination, from 3.9.6].
      8. $\mathrm{Val}(L, d(X, L, Y), U_2) \Rightarrow U_2 \doteq V_2$ [by $\curlywedge$ elimination on the choice in 3.7, then $\bigwedge$ elimination, with $U_2$ for $V'$].
      9. $U_2 \doteq V_2$ [by $\curlywedge$ elimination on the choice in 3.9.5, then $\Rightarrow$ elimination, from 3.9.8].
      10. $V' \doteq Z$ [by $\curlywedge$ elimination on the choice in 3.9.5, then equality, from 3.9.7, 3.9.9 and 3.8.1].
      11. $V' \doteq Z$ [by $\bigvee$ elimination on 3.9.4, twice, which discharges the choice in 3.9.5, from above. The letters $U_1$ and $U_2$ are not free in this statement].
      12. $\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq Z$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.9.2].
      13. $\bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq Z)$ [by $\bigwedge$ introduction, from above, announced in 3.9.1].
   10. $\mathrm{Val}(X :: L, Y, Z) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq Z)$ [by $\curlywedge$ introduction, from 3.8.5 and 3.9.13].
   11. $\bigvee V\ (\mathrm{Val}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ introduction, with $Z$ for $V,$ from above].
   12. $\bigvee V\ (\mathrm{Val}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 3.6, which discharges the choice in 3.7, from above. The letter $V_2$ is not free in this statement].
   13. $\bigvee V\ (\mathrm{Val}(X :: L, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val}(X :: L, Y, V') \Rightarrow V' \doteq V))$ [by $\bigvee$ elimination on 3.4, which discharges the choice in 3.5, from above. The letter $V_1$ is not free in this statement].
   14. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   15. $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   16. $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $\bigwedge X\ H(X)$ [R3, from 1.21, 2.13 and 3.16]. ∎

## 5. Recursion

By R10, $\mathrm{Val}(X, Y, V)$ is *functional*. $D$ is the mapping of $\mathrm{Val}.$ So the following two statements are cited as
*definition of* $D$: $\mathrm{Val}(X, Y, D(X, Y)),$ and $\mathrm{Val}(X, Y, V) \Rightarrow V \doteq D(X, Y).$

**R11 (recursion on everything).** $D$ fulfills the equations of §3.1:

1. $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y).$
2. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$
3. $D(X :: L, Y) \doteq C(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))).$

*Proof of part 1.*

1. Let $W$ and $Y$ be anything.
2. Suppose that $\mathrm{Simple}(W).$
3. $\mathrm{Val}(W, Y, D(W, Y))$ [definition of $D$].
4. $\mathrm{Step}(\mathrm{Val}; W, Y, D(W, Y))$ [R9, from left to right, from above].
5. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Step}(\mathrm{Val}; W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y))$ [R5, part 1, with $D(W, Y)$ for $V$].
6. $\mathrm{Step}(\mathrm{Val}; W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 5 and the supposition 2].
7. $D(W, Y) \doteq A(W, Y)$ [by $\curlywedge$ elimination on 6, then $\Rightarrow$ elimination, from 4].
8. $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
9. $\bigwedge W\ \bigwedge Y\ (\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y))$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* Let $Z$ be $B(k, Y, D(k, b(k, Y))).$

1. Let $k$ be any number and $Y$ anything.
2. $\mathrm{Val}(k, b(k, Y), D(k, b(k, Y)))$ [definition of $D$].
3. $Z \doteq B(k, Y, D(k, b(k, Y)))$ [definition of $Z$].
4. $\mathrm{Val}(k, b(k, Y), D(k, b(k, Y))) \curlywedge Z \doteq B(k, Y, D(k, b(k, Y)))$ [by $\curlywedge$ introduction, from 2 and 3].
5. $\bigvee V_1\ (\mathrm{Val}(k, b(k, Y), V_1) \curlywedge Z \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, with $D(k, b(k, Y))$ for $V_1,$ from above].
6. $\mathrm{Step}(\mathrm{Val}; k\texttt{+1}, Y, Z)$ [R5, part 2, from right to left, from above].
7. $\mathrm{Val}(k\texttt{+1}, Y, Z)$ [R9, from right to left, from above].
8. $\mathrm{Val}(k\texttt{+1}, Y, Z) \Rightarrow Z \doteq D(k\texttt{+1}, Y)$ [definition of $D$].
9. $Z \doteq D(k\texttt{+1}, Y)$ [by $\Rightarrow$ elimination, from 8 and 7].
10. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [equality, from 9 and 3].
11. $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* Let $V_1$ be $D(X, c(X, L, Y)),$ let $V_2$ be $D(L, d(X, L, Y)),$ and let $Z$ be
$C(X, L, Y, V_1, V_2).$

1. Let $X$ and $Y$ be anything, and $L$ any tuple.
2. $\mathrm{Val}(X, c(X, L, Y), V_1)$ [definition of $D$].
3. $\mathrm{Val}(L, d(X, L, Y), V_2)$ [definition of $D$].
4. $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].
5. $\mathrm{Val}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 2, 3 and 4].
6. $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val}(L, d(X, L, Y), U_2) \curlywedge Z \doteq C(X, L, Y, U_1, U_2))$ [by $\bigvee$ introduction, twice, with $V_1$ for $U_1$ and $V_2$ for $U_2,$ from above].
7. $\mathrm{Step}(\mathrm{Val}; X :: L, Y, Z)$ [R5, part 3, from right to left, from above].
8. $\mathrm{Val}(X :: L, Y, Z)$ [R9, from right to left, from above].
9. $\mathrm{Val}(X :: L, Y, Z) \Rightarrow Z \doteq D(X :: L, Y)$ [definition of $D$].
10. $Z \doteq D(X :: L, Y)$ [by $\Rightarrow$ elimination, from 9 and 8].
11. $D(X :: L, Y) \doteq C(X, L, Y, V_1, V_2)$ [equality, from 10 and 4].
12. This holds for all $X$ and $Y,$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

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

1. $0 \doteq 0$ [equality], so $0 \doteq 0 \curlyvee 0\text{ is a sign} \curlyvee 0 \doteq \varepsilon$ [by $\curlyvee$ introduction, twice], so $\mathrm{Simple}(0)$ [definition of $\mathrm{Simple}$].
2. Let $Y$ be anything.
3. $\mathrm{Simple}(0) \Rightarrow D(0, Y) \doteq A(0, Y)$ [R11, part 1, with $0$ for $W$].
4. $D(0, Y) \doteq A(0, Y)$ [by $\Rightarrow$ elimination, from 3 and 1].
5. $D(0, Y) \doteq A_0(Y)$ [definition of $A,$ from above].
6. $\bigwedge Y\ D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, from above, announced in 2].
7. $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [R11, part 2]. ∎

*Proof of part 2.* Let $A(W, Y)$ be $A_0(Y),$ and let $B(k, Y, V)$ and $b(k, Y)$ be $0.$ Let $C(X, L, Y, V_1, V_2)$ be
$C_2(X, L, Y, V_1, V_2)$ if $X$ is a tuple, and $C_1(X, L, Y, V_2)$ otherwise [R2, because $X\text{ is a tuple} \curlyvee \sim\negthinspace (X\text{ is a tuple})$ by
G1]. $D$ is defined from these as in R11.

1. $\varepsilon \doteq \varepsilon$ [equality], so $\varepsilon \doteq 0 \curlyvee \varepsilon\text{ is a sign} \curlyvee \varepsilon \doteq \varepsilon$ [by $\curlyvee$ introduction], so $\mathrm{Simple}(\varepsilon)$ [definition of $\mathrm{Simple}$].
2. Let $Y$ be anything.
3. $\mathrm{Simple}(\varepsilon) \Rightarrow D(\varepsilon, Y) \doteq A(\varepsilon, Y)$ [R11, part 1, with $\varepsilon$ for $W$].
4. $D(\varepsilon, Y) \doteq A(\varepsilon, Y)$ [by $\Rightarrow$ elimination, from 3 and 1].
5. $D(\varepsilon, Y) \doteq A_0(Y)$ [definition of $A,$ from above].
6. $\bigwedge Y\ D(\varepsilon, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, from above, announced in 2].
7. Let $X$ and $Y$ be anything, and $L$ any tuple. $V_1$ is $D(X, c(X, L, Y)),$ and $V_2$ is $D(L, d(X, L, Y)).$
8. $D(X :: L, Y) \doteq C(X, L, Y, V_1, V_2)$ [R11, part 3].
9. Suppose that $\sim\negthinspace (X\text{ is a tuple}).$
10. $D(X :: L, Y) \doteq C_1(X, L, Y, V_2)$ [definition of $C,$ from 8 and the supposition 9].
11. $\sim\negthinspace (X\text{ is a tuple}) \Rightarrow D(X :: L, Y) \doteq C_1(X, L, Y, V_2)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 9].
12. Suppose that $X$ is a tuple.
13. $D(X :: L, Y) \doteq C_2(X, L, Y, V_1, V_2)$ [definition of $C,$ from 8 and the supposition 12].
14. $X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq C_2(X, L, Y, V_1, V_2)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 12].
15. $(\sim\negthinspace (X\text{ is a tuple}) \Rightarrow D(X :: L, Y) \doteq C_1(X, L, Y, V_2)) \curlywedge (X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq C_2(X, L, Y, V_1, V_2))$ [by $\curlywedge$ introduction, from 11 and 14].
16. This holds for all $X$ and $Y,$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 7]. ∎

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

1. *Base.*
   1. Let $Z$ be anything.
   2. Suppose that $Z \in \varepsilon.$
   3. $\sim\negthinspace (Z \in \varepsilon)$ [T6, part 1].
   4. $\sharp$ [by $\Rightarrow$ elimination, from 1.3 and the supposition 1.2].
   5. $\mathrm{lookup}(Z, \bar E(\varepsilon)) \doteq (Z, D(Z))$ [by $\sharp$ elimination, from above].
   6. $Z \in \varepsilon \Rightarrow \mathrm{lookup}(Z, \bar E(\varepsilon)) \doteq (Z, D(Z))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   7. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $Z$ be anything.
   4. Suppose that $Z \in X :: L.$
   5. $\bar E(X :: L) \doteq (X, D(X)) :: \bar E(L)$ [definition of $\bar E$ and of $E$].
   6. $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [C9].
   7. Case: $X \doteq Z.$
      1. $\mathrm{lookup}(Z, (X, D(X)) :: \bar E(L)) \doteq (X, D(X))$ [definition of $\mathrm{lookup},$ from the case 2.7].
      2. $\mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [equality, from 2.7.1, 2.5 and the case 2.7].
   8. Case: $X \mathrel{\sim\doteq} Z.$
      1. $\mathrm{lookup}(Z, (X, D(X)) :: \bar E(L)) \doteq \mathrm{lookup}(Z, \bar E(L))$ [definition of $\mathrm{lookup},$ from the case 2.8].
      2. $Z \doteq X \curlyvee Z \in L$ [T6, part 2, from left to right, from the supposition 2.4].
      3. Case: $Z \doteq X.$
         1. $Z \mathrel{\sim\doteq} X$ [C8, part 1, from the case 2.8].
         2. $\sharp$ [by $\Rightarrow$ elimination, from 2.8.3.1 and the case 2.8.3].
         3. $Z \in L$ [by $\sharp$ elimination, from above].
      4. Case: $Z \in L.$
         1. $Z \in L$ [Supposition, from the case 2.8.4].
      5. $Z \in L$ [by $\curlyvee$ elimination on 2.8.2. Both cases end with this statement: 2.8.3.3 and 2.8.4.1].
      6. $Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z))$ [by $\bigwedge$ elimination, from the supposition 2.2].
      7. $\mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z))$ [by $\Rightarrow$ elimination, from 2.8.6 and 2.8.5].
      8. $\mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [equality, from 2.8.1, 2.5 and 2.8.7].
   9. $\mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [by $\curlyvee$ elimination on 2.6. Both cases end with this statement: 2.7.2 and 2.8.8].
   10. $Z \in X :: L \Rightarrow \mathrm{lookup}(Z, \bar E(X :: L)) \doteq (Z, D(Z))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.4].
   11. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   12. $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge L\ H(L)$ [C4, from 1.7 and 2.13]. ∎

*Proof of part 2.* By C4, where $H(L)$ is: $\bigwedge Y\ \bigwedge Z\ (Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L)).$

1. *Base.*
   1. Let $Y$ and $Z$ be anything.
   2. Suppose that $Y \in \varepsilon \curlywedge Z \in Q(Y).$
   3. $\sim\negthinspace (Y \in \varepsilon)$ [T6, part 1].
   4. $\sharp$ [by $\curlywedge$ elimination on the supposition 1.2, then $\Rightarrow$ elimination, from 1.3].
   5. $Z \in Q^+(\varepsilon)$ [by $\sharp$ elimination, from above].
   6. $Y \in \varepsilon \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(\varepsilon)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   7. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $Y$ and $Z$ be anything.
   4. Suppose that $Y \in X :: L \curlywedge Z \in Q(Y).$
   5. $Y \doteq X \curlyvee Y \in L$ [by $\curlywedge$ elimination on the supposition 2.4, then T6, part 2, from left to right].
   6. Case: $Y \doteq X.$
      1. $Z \in Q(X)$ [by $\curlywedge$ elimination on the supposition 2.4, then equality, from the case 2.6].
      2. $Z \in Q(X) \curlyvee Z \in Q^+(L)$ [by $\curlyvee$ introduction, from above].
   7. Case: $Y \in L.$
      1. $Y \in L \curlywedge Z \in Q(Y)$ [by $\curlywedge$ elimination on the supposition 2.4, then $\curlywedge$ introduction, from the case 2.7].
      2. $Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L)$ [by $\bigwedge$ elimination, from the supposition 2.2].
      3. $Z \in Q^+(L)$ [by $\Rightarrow$ elimination, from 2.7.2 and 2.7.1].
      4. $Z \in Q(X) \curlyvee Z \in Q^+(L)$ [by $\curlyvee$ introduction, from above].
   8. $Z \in Q(X) \curlyvee Z \in Q^+(L)$ [by $\curlyvee$ elimination on 2.5. Both cases end with this statement: 2.6.2 and 2.7.4].
   9. $Z \in Q(X) \frown Q^+(L)$ [C14, part 1, from right to left, from above].
   10. $Z \in Q^+(X :: L)$ [definition of $Q^+,$ from above].
   11. $Y \in X :: L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.4].
   12. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   13. $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   14. $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge L\ H(L)$ [C4, from 1.7 and 2.14]. ∎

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

1. *The equation for* $0.$
   1. Let $Y$ be anything.
   2. $J(0, (Y)) \doteq \bar A'((Y))$ [definition of $J$].
   3. $\bar A'((Y)) \doteq ((Y, A_0(Y)))$ [definition of $\bar A'$ and of $A'$].
   4. $J(0, (Y)) \doteq ((Y, A_0(Y)))$ [equality, from 1.2 and 1.3].
   5. $D(0, Y) \doteq A_0(Y)$ [definition of $D,$ from above].
   6. $\bigwedge Y\ D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Base.*
   1. Let $L$ be any tuple.
   2. Let $Y$ be any component of $L.$
   3. $D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ elimination, from 1.6].
   4. $A'(Y) \doteq E_0(Y)$ [definition of $A'$ and of $E_0,$ from above].
   5. $A'(Y) \doteq E_0(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   6. $\bar A'(L) \doteq \bar E_0(L)$ [C13, part 1, from above].
   7. $J(0, L) \doteq \bar A'(L)$ [definition of $J$].
   8. $J(0, L) \doteq \bar E_0(L)$ [equality, from 2.7 and 2.6].
   9. $H(0)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *From* $k$ *to* $k\texttt{+1}.$
   1. Let $k$ be any number.
   2. Suppose that $H(k).$
   3. *The tables for* $k\texttt{+1}.$
      1. Let $L$ be any tuple. $\tau$ stands for $J(k, Q^+(k, L)).$
      2. $\tau \doteq \bar E_k(Q^+(k, L))$ [by $\bigwedge$ elimination, with $Q^+(k, L)$ for $L,$ from the supposition 3.2].
      3. Let $Y$ be any component of $L.$
      4. Let $Z$ be any component of $Q(k, Y).$
      5. $Y \in L \curlywedge Z \in Q(k, Y)$ [by $\curlywedge$ introduction, from 3.3.3 and 3.3.4].
      6. $Z \in Q^+(k, L)$ [R13, part 2, from above].
      7. $\mathrm{lookup}(Z, \bar E_k(Q^+(k, L))) \doteq (Z, D(k, Z))$ [R13, part 1, from above].
      8. $\mathrm{lookup}(Z, \tau) \doteq (Z, D(k, Z))$ [equality, from 3.3.7 and 3.3.2].
      9. $M_\tau(Z) \doteq E_k(Z)$ [definition of $M_\tau$ and of $E_k,$ from above].
      10. $M_\tau(Z) \doteq E_k(Z)$ for every component $Z$ of $Q(k, Y)$ [by $\bigwedge$ introduction, from above, announced in 3.3.4].
      11. $\bar M_\tau(Q(k, Y)) \doteq \bar E_k(Q(k, Y))$ [C13, part 1, from above].
      12. $(Y, R(k, Y, \bar M_\tau(Q(k, Y)))) \doteq (Y, R(k, Y, \bar E_k(Q(k, Y))))$ [equality, from above].
      13. $G_{k, \tau}(Y) \doteq G_k(Y)$ [definition of $G_{k, \tau}$ and of $G_k,$ from above].
      14. $G_{k, \tau}(Y) \doteq G_k(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, from above, announced in 3.3.3].
      15. $\bar G_{k, \tau}(L) \doteq \bar G_k(L)$ [C13, part 1, from above].
      16. $J(k\texttt{+1}, L) \doteq \bar G_{k, \tau}(L)$ [definition of $J$].
      17. $J(k\texttt{+1}, L) \doteq \bar G_k(L)$ [equality, from 3.3.16 and 3.3.15].
      18. $\bigwedge L\ J(k\texttt{+1}, L) \doteq \bar G_k(L)$ [by $\bigwedge$ introduction, from above, announced in 3.3.1].
   4. *The equation for* $k\texttt{+1}.$
      1. Let $Y$ be anything.
      2. $J(k\texttt{+1}, (Y)) \doteq \bar G_k((Y))$ [by $\bigwedge$ elimination, with $(Y)$ for $L,$ from 3.3.18].
      3. $\bar G_k((Y)) \doteq ((Y, R(k, Y, \bar E_k(Q(k, Y)))))$ [definition of $\bar G_k$ and of $G_k$].
      4. $J(k\texttt{+1}, (Y)) \doteq ((Y, R(k, Y, \bar E_k(Q(k, Y)))))$ [equality, from 3.4.2 and 3.4.3].
      5. $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [definition of $D,$ from above].
      6. $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\bigwedge$ introduction, from above, announced in 3.4.1].
   5. *The statement* $H(k\texttt{+1}).$
      1. Let $L$ be any tuple.
      2. Let $Y$ be any component of $L.$
      3. $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\bigwedge$ elimination, from 3.4.6].
      4. $G_k(Y) \doteq E_{k\texttt{+1}}(Y)$ [definition of $G_k$ and of $E_{k\texttt{+1}},$ from above].
      5. $G_k(Y) \doteq E_{k\texttt{+1}}(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, from above, announced in 3.5.2].
      6. $\bar G_k(L) \doteq \bar E_{k\texttt{+1}}(L)$ [C13, part 1, from above].
      7. $J(k\texttt{+1}, L) \doteq \bar G_k(L)$ [by $\bigwedge$ elimination, from 3.3.18].
      8. $J(k\texttt{+1}, L) \doteq \bar E_{k\texttt{+1}}(L)$ [equality, from 3.5.7 and 3.5.6].
      9. $H(k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 3.5.1].
   6. $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\curlywedge$ introduction, from 3.4.6 and 3.5.9].
   7. $H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. $\bigwedge k\ (H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1}))$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. *The induction.*
   1. Let $k$ be any number.
   2. Suppose that $H(k).$
   3. $H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\bigwedge$ elimination, from 3.8].
   4. $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\Rightarrow$ elimination, from 4.3 and the supposition 4.2].
   5. $H(k\texttt{+1})$ [by $\curlywedge$ elimination, from above].
   6. $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2].
   7. $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, from above, announced in 4.1].
   8. $\bigwedge k\ H(k)$ [N2, from 2.9 and 4.7].
5. *The equation for every number.*
   1. Let $k$ be any number.
   2. $H(k)$ [by $\bigwedge$ elimination, from 4.8].
   3. $H(k) \Rightarrow \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\bigwedge$ elimination, from 3.8].
   4. $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))) \curlywedge H(k\texttt{+1})$ [by $\Rightarrow$ elimination, from 5.3 and 5.2].
   5. $\bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\curlywedge$ elimination, from above].
   6. $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\bigwedge$ introduction, from above, announced in 5.1].
6. $\bigwedge Y\ D(0, Y) \doteq A_0(Y) \curlywedge \bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y)))$ [by $\curlywedge$ introduction, from 1.6 and 5.6]. ∎

*Proof of part 2.* The definitions and the steps are those of part 1, with the following exchanges. First, $N$ is written for
the tuples $L$ of second arguments, because $L$ is needed for the recursion. Then $\varepsilon$ takes the place of $0,$ $X :: L$
that of $k\texttt{+1},$ and $L$ that of $k.$ $Q,$ $Q^+,$ $R,$ $G$ and $G_\tau$ also depend on $X.$ R12, part 2, takes the place of
R12, part 1, and C4 that of N2. In the use of R12, part 2, the value for $X :: L$ is the same whether $X$ is a tuple or
not, and does not use the value for $X.$ Where part 1 says "Let $k$ be any number", we have "Let $X$ be anything and $L$ any
tuple". ∎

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
