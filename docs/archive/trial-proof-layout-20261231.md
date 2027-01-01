# Trial: how the scope of suppositions and letters is shown in proofs

**Decided.** The author chose the layout with vertical lines and simple numbers. All proofs of the book have it since
2027-01-01 (§1.1.2.2 of the book).

This file shows the proofs of R1 and C9 in three new layouts. It is only a trial, and nothing in the draft of section
1.1 or in the proposal on recursion has been changed for it. The proofs themselves are the same as there. Only the
layout, the numbers and the wording of the phrases are new.

## The problem

In the present form, two things are hard to see:

1. Where a supposition ends. The steps that depend on it stand at the same level as the steps that do not. So it could go unnoticed if the same supposition were discharged twice.
2. Whether a letter stands for anything of its kind, or for one thing that has been chosen.

## The rules of the new form

**Blocks.** A block begins with one of these phrases, which is printed in bold type:

| Phrase | What it begins | Which rule ends the block |
|---|---|---|
| **Suppose** $P.$ | a supposition | $\Rightarrow$ introduction |
| **Any** $X.$ | a letter for any number, sign or tuple | $\bigwedge$ introduction |
| **Some** $X$ such that $P(X).$ | a choice | $\bigvee$ elimination |
| **Case** $P.$ | one of several alternatives | $\curlyvee$ elimination, which ends all the cases together |

The step directly after a block ends it, and says so: "which ends 2.1". For cases, this is the step directly after the
last of them. What the phrase introduces is available only in the block, and no later step cites a step in the block.
The step that ends the block uses the last step in it, so this step is not cited.

**The exception.** What holds for the whole proof is introduced before step 1, with *Let* and *Suppose that*. It does not
open a block, because otherwise all numbers would begin with 1.

## The three layouts

- **Layout A:** nested numbers, without indentation. A step stands in the block 2.1 exactly if its number begins with 2.1, followed by a dot.
- **Layout B:** the same numbers, and a vertical line on the left of each block.
- **Layout C:** the vertical lines, but the steps are numbered 1, 2, 3 and so on. The lines alone show the blocks.

Layout C was added because the nested numbers become long in part 1 of C9. The longest one is 2.1.1.1.3.1.3.1.3, and in
layout C, this step has the number 28.

| Proof | Steps | Largest number of blocks inside each other | Longest nested number |
|---|---|---|---|
| R1 | 16 | 2 | 4 levels |
| C9, part 1 | 37 | 7 | 9 levels |
| C9, part 2 | 21 | 2 | 3 levels |
| C9, part 3 | 39 | 6 | 7 levels |
| C9, part 4 | 33 | 4 | 6 levels |

## R1

**R1 (writing a statement without the mapping).** Let $P$ be *functional*, let $D$ be its mapping, and let $Q(V)$ be any
statement about $V.$ Then $Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V)).$

### R1 in layout A

*Proof.* Let $X$ be anything.

1 *From left to right.*

1.1 **Suppose** $Q(D(X)).$

1.1.1 $P(X, D(X))$ [definition of $D$].

1.1.2 $P(X, D(X)) \curlywedge Q(D(X))$ [by $\curlywedge$ introduction, from 1.1.1 and the supposition 1.1].

1.1.3 $\bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\bigvee$ introduction, with $D(X)$ for $V,$ from above].

1.2 $Q(D(X)) \Rightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\Rightarrow$ introduction, which ends 1.1].

2 *From right to left.*

2.1 **Suppose** $\bigvee V\ (P(X, V) \curlywedge Q(V)).$

2.1.1 **Some** $V$ such that $P(X, V) \curlywedge Q(V).$

2.1.1.1 $P(X, V) \Rightarrow V \doteq D(X)$ [definition of $D$].

2.1.1.2 $V \doteq D(X)$ [by $\curlywedge$ elimination on the choice in 2.1.1, then $\Rightarrow$ elimination, from 2.1.1.1].

2.1.1.3 $Q(D(X))$ [by $\curlywedge$ elimination on the choice in 2.1.1, then equality, from 2.1.1.2].

2.1.2 $Q(D(X))$ [by $\bigvee$ elimination on the supposition 2.1, which ends 2.1.1. The letter $V$ is not free in this statement].

2.2 $\bigvee V\ (P(X, V) \curlywedge Q(V)) \Rightarrow Q(D(X))$ [by $\Rightarrow$ introduction, which ends 2.1].

3 $Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\curlywedge$ introduction, from 1.2 and 2.2].

4 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

### R1 in layout B

*Proof.* Let $X$ be anything.

1 *From left to right.*

> 1.1 **Suppose** $Q(D(X)).$
>
> 1.1.1 $P(X, D(X))$ [definition of $D$].
>
> 1.1.2 $P(X, D(X)) \curlywedge Q(D(X))$ [by $\curlywedge$ introduction, from 1.1.1 and the supposition 1.1].
>
> 1.1.3 $\bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\bigvee$ introduction, with $D(X)$ for $V,$ from above].

1.2 $Q(D(X)) \Rightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\Rightarrow$ introduction, which ends 1.1].

2 *From right to left.*

> 2.1 **Suppose** $\bigvee V\ (P(X, V) \curlywedge Q(V)).$
>
> > 2.1.1 **Some** $V$ such that $P(X, V) \curlywedge Q(V).$
> >
> > 2.1.1.1 $P(X, V) \Rightarrow V \doteq D(X)$ [definition of $D$].
> >
> > 2.1.1.2 $V \doteq D(X)$ [by $\curlywedge$ elimination on the choice in 2.1.1, then $\Rightarrow$ elimination, from 2.1.1.1].
> >
> > 2.1.1.3 $Q(D(X))$ [by $\curlywedge$ elimination on the choice in 2.1.1, then equality, from 2.1.1.2].
>
> 2.1.2 $Q(D(X))$ [by $\bigvee$ elimination on the supposition 2.1, which ends 2.1.1. The letter $V$ is not free in this statement].

2.2 $\bigvee V\ (P(X, V) \curlywedge Q(V)) \Rightarrow Q(D(X))$ [by $\Rightarrow$ introduction, which ends 2.1].

3 $Q(D(X)) \Leftrightarrow \bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\curlywedge$ introduction, from 1.2 and 2.2].

4 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

### R1 in layout C

*Proof.* Let $X$ be anything.

1 *From left to right.*

> 2 **Suppose** $Q(D(X)).$
>
> 3 $P(X, D(X))$ [definition of $D$].
>
> 4 $P(X, D(X)) \curlywedge Q(D(X))$ [by $\curlywedge$ introduction, from 3 and the supposition 2].
>
> 5 $\bigvee V\ (P(X, V) \curlywedge Q(V))$ [by $\bigvee$ introduction, with $D(X)$ for $V,$ from above].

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

## C9

**C9 (same or not the same).** $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y.$

The proof has four parts, where $H(X)$ is: $\bigwedge Y\ (X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y)$:

1. $\bigwedge j\ \bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$
2. $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X).$
3. $H(X) \curlywedge H(L) \Rightarrow H(X :: L).$
4. $\bigwedge X\ H(X).$

### C9 in layout A

*Proof of part 1.* By N2, where $H'(j)$ is: $\bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$

1 *Base.*

1.1 **Any** number $k.$

1.1.1 $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].

1.1.2 **Case** $k \doteq 0.$

1.1.2.1 $0 \doteq k$ [equality, from the case 1.1.2], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].

1.1.3 **Case** $\bigvee l\ k \doteq l\texttt{+1}.$

1.1.3.1 **Some** $l$ such that $k \doteq l\texttt{+1}.$

1.1.3.1.1 $l\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $k \mathrel{\sim\doteq} 0$ [equality, with the choice in 1.1.3.1], so $0 \mathrel{\sim\doteq} k$ [C8, part 1], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].

1.1.3.2 $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 1.1.3, which ends 1.1.3.1. The letter $l$ is not free in this statement].

1.1.4 $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 1.1.1, which ends 1.1.2 and 1.1.3].

1.2 $H'(0)$ [by $\bigwedge$ introduction, which ends 1.1].

2 *Step.*

2.1 **Any** number $j.$

2.1.1 **Suppose** $H'(j)$ (the induction hypothesis).

2.1.1.1 **Any** number $k.$

2.1.1.1.1 $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].

2.1.1.1.2 **Case** $k \doteq 0.$

2.1.1.1.2.1 $j\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $j\texttt{+1} \mathrel{\sim\doteq} k$ [equality, with the case 2.1.1.1.2], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].

2.1.1.1.3 **Case** $\bigvee l\ k \doteq l\texttt{+1}.$

2.1.1.1.3.1 **Some** $l$ such that $k \doteq l\texttt{+1}.$

2.1.1.1.3.1.1 $j \doteq l \curlyvee j \mathrel{\sim\doteq} l$ [by $\bigwedge$ elimination, with $l$ for $k,$ from the supposition 2.1.1].

2.1.1.1.3.1.2 **Case** $j \doteq l.$

2.1.1.1.3.1.2.1 $j\texttt{+1} \doteq k$ [equality, from the case 2.1.1.1.3.1.2 and the choice in 2.1.1.1.3.1], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].

2.1.1.1.3.1.3 **Case** $j \mathrel{\sim\doteq} l.$

2.1.1.1.3.1.3.1 **Suppose** $j\texttt{+1} \doteq k.$

2.1.1.1.3.1.3.1.1 $j\texttt{+1} \doteq l\texttt{+1}$ [equality, from the supposition 2.1.1.1.3.1.3.1 and the choice in 2.1.1.1.3.1].

2.1.1.1.3.1.3.1.2 $j \doteq l$ [C3, from above].

2.1.1.1.3.1.3.1.3 $\sharp$ [by $\Rightarrow$ elimination, from the case 2.1.1.1.3.1.3 and 2.1.1.1.3.1.3.1.2].

2.1.1.1.3.1.3.2 $j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\Rightarrow$ introduction, which ends 2.1.1.1.3.1.3.1].

2.1.1.1.3.1.3.3 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction, from above].

2.1.1.1.3.1.4 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 2.1.1.1.3.1.1, which ends 2.1.1.1.3.1.2 and 2.1.1.1.3.1.3].

2.1.1.1.3.2 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 2.1.1.1.3, which ends 2.1.1.1.3.1. The letter $l$ is not free in this statement].

2.1.1.1.4 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 2.1.1.1.1, which ends 2.1.1.1.2 and 2.1.1.1.3].

2.1.1.2 $H'(j\texttt{+1})$ [by $\bigwedge$ introduction, which ends 2.1.1.1].

2.1.2 $H'(j) \Rightarrow H'(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 2.1.1].

2.2 $\bigwedge j\ (H'(j) \Rightarrow H'(j\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 2.1].

3 $\bigwedge j\ H'(j)$ [N2, from 1.2 and 2.2]. ∎

*Proof of part 2.* Let $X$ be anything. Suppose that $\sim\negthinspace (X \text{ is a tuple}).$ Let $Y$ be anything.

1 $X \text{ is a number} \curlyvee X \text{ is a sign}$ [G1, from the supposition of the proof].

2 **Case** $X$ is a number.

2.1 $Y \text{ is a number} \curlyvee \sim\negthinspace (Y \text{ is a number})$ [G1].

2.2 **Case** $Y$ is a number.

2.2.1 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [part 1, from the case 2 and the case 2.2].

2.3 **Case** $\sim\negthinspace (Y \text{ is a number}).$

2.3.1 $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a number, from the case 2 and the case 2.3].

2.3.2 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].

2.4 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.1, which ends 2.2 and 2.3].

3 **Case** $X$ is a sign.

3.1 $Y \text{ is a sign} \curlyvee \sim\negthinspace (Y \text{ is a sign})$ [G1].

3.2 **Case** $Y$ is a sign.

3.2.1 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [S1, from the case 3 and the case 3.2].

3.3 **Case** $\sim\negthinspace (Y \text{ is a sign}).$

3.3.1 $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 3 and the case 3.3].

3.3.2 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].

3.4 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 3.1, which ends 3.2 and 3.3].

4 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 3].

5 $H(X)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

6 $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge X\ (\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X))$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 3.* Let $X$ be anything and $L$ any tuple. Suppose that $H(X) \curlywedge H(L).$ Let $Y$ be anything.

1 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].

2 **Case** $Y$ is a tuple.

2.1 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 2].

2.2 **Case** $Y \doteq \varepsilon.$

2.2.1 $X :: L \mathrel{\sim\doteq} \varepsilon$ [C6], so $X :: L \mathrel{\sim\doteq} Y$ [equality, with the case 2.2], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

2.3 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$

2.3.1 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$

2.3.1.1 $X :: L \doteq Z :: M \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [C7, part 1], so $X :: L \doteq Y \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [equality, with the choice in 2.3.1].

2.3.1.2 $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $Z$ for $Y$].

2.3.1.3 $L \doteq M \curlyvee L \mathrel{\sim\doteq} M$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $M$ for $Y$].

2.3.1.4 **Case** $X \doteq Z.$

2.3.1.4.1 **Case** $L \doteq M.$

2.3.1.4.1.1 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from the case 2.3.1.4 and the case 2.3.1.4.1].

2.3.1.4.1.2 $X :: L \doteq Y$ [by $\curlywedge$ elimination on 2.3.1.1, then $\Rightarrow$ elimination, from 2.3.1.4.1.1].

2.3.1.4.1.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].

2.3.1.4.2 **Case** $L \mathrel{\sim\doteq} M.$

2.3.1.4.2.1 **Suppose** $X :: L \doteq Y.$

2.3.1.4.2.1.1 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 2.3.1.1, then $\Rightarrow$ elimination, from the supposition 2.3.1.4.2.1].

2.3.1.4.2.1.2 $L \doteq M$ [by $\curlywedge$ elimination, from above].

2.3.1.4.2.1.3 $\sharp$ [by $\Rightarrow$ elimination, from the case 2.3.1.4.2 and 2.3.1.4.2.1.2].

2.3.1.4.2.2 $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends 2.3.1.4.2.1].

2.3.1.4.2.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].

2.3.1.4.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.3.1.3, which ends 2.3.1.4.1 and 2.3.1.4.2].

2.3.1.5 **Case** $X \mathrel{\sim\doteq} Z.$

2.3.1.5.1 **Suppose** $X :: L \doteq Y.$

2.3.1.5.1.1 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 2.3.1.1, then $\Rightarrow$ elimination, from the supposition 2.3.1.5.1].

2.3.1.5.1.2 $X \doteq Z$ [by $\curlywedge$ elimination, from above].

2.3.1.5.1.3 $\sharp$ [by $\Rightarrow$ elimination, from the case 2.3.1.5 and 2.3.1.5.1.2].

2.3.1.5.2 $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends 2.3.1.5.1].

2.3.1.5.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].

2.3.1.6 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.3.1.2, which ends 2.3.1.4 and 2.3.1.5].

2.3.2 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 2.3, twice, which ends 2.3.1. The letters $Z$ and $M$ are not free in this statement].

2.4 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.1, which ends 2.2 and 2.3].

3 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$

3.1 $X :: L$ is a tuple [T1], so $X :: L \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 3], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

4 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 3].

5 $H(X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

6 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $L$]. ∎

*Proof of part 4.*

1 *The empty tuple.*

1.1 **Any** $Y.$

1.1.1 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].

1.1.2 **Case** $Y$ is a tuple.

1.1.2.1 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 1.1.2].

1.1.2.2 **Case** $Y \doteq \varepsilon.$

1.1.2.2.1 $\varepsilon \doteq Y$ [equality, from the case 1.1.2.2], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

1.1.2.3 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$

1.1.2.3.1 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$

1.1.2.3.1.1 $Z :: M \mathrel{\sim\doteq} \varepsilon$ [C6], so $Y \mathrel{\sim\doteq} \varepsilon$ [equality, with the choice in 1.1.2.3.1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 1], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

1.1.2.3.2 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 1.1.2.3, twice, which ends 1.1.2.3.1. The letters $Z$ and $M$ are not free in this statement].

1.1.2.4 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1.1.2.1, which ends 1.1.2.2 and 1.1.2.3].

1.1.3 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$

1.1.3.1 $\varepsilon$ is a tuple [T1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 1.1.3], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

1.1.4 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1.1.1, which ends 1.1.2 and 1.1.3].

1.2 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 1.1].

2 *First components that are not tuples.*

2.1 **Any** $X$ and any tuple $L.$

2.1.1 **Suppose** $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L).$

2.1.1.1 $H(X)$ [by $\curlywedge$ elimination on the supposition 2.1.1, then part 2].

2.1.1.2 $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 2.1.1, then part 3, from 2.1.1.1].

2.1.2 $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 2.1.1].

2.2 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 2.1].

3 $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [part 3, with $M$ for $X$].

4 $\bigwedge L\ H(L)$ [T2, from 1.2, 2.2 and 3].

5 **Any** $X.$

5.1 $X \text{ is a tuple} \curlyvee \sim\negthinspace (X \text{ is a tuple})$ [G1].

5.2 **Case** $X$ is a tuple.

5.2.1 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 4 and the case 5.2].

5.3 **Case** $\sim\negthinspace (X \text{ is a tuple}).$

5.3.1 $H(X)$ [part 2, from the case 5.3].

5.4 $H(X)$ [by $\curlyvee$ elimination on 5.1, which ends 5.2 and 5.3].

6 $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, which ends 5]. ∎

### C9 in layout B

*Proof of part 1.* By N2, where $H'(j)$ is: $\bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$

1 *Base.*

> 1.1 **Any** number $k.$
>
> 1.1.1 $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].
>
> > 1.1.2 **Case** $k \doteq 0.$
> >
> > 1.1.2.1 $0 \doteq k$ [equality, from the case 1.1.2], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
>
> > 1.1.3 **Case** $\bigvee l\ k \doteq l\texttt{+1}.$
> >
> > > 1.1.3.1 **Some** $l$ such that $k \doteq l\texttt{+1}.$
> > >
> > > 1.1.3.1.1 $l\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $k \mathrel{\sim\doteq} 0$ [equality, with the choice in 1.1.3.1], so $0 \mathrel{\sim\doteq} k$ [C8, part 1], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
> >
> > 1.1.3.2 $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 1.1.3, which ends 1.1.3.1. The letter $l$ is not free in this statement].
>
> 1.1.4 $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 1.1.1, which ends 1.1.2 and 1.1.3].

1.2 $H'(0)$ [by $\bigwedge$ introduction, which ends 1.1].

2 *Step.*

> 2.1 **Any** number $j.$
>
> > 2.1.1 **Suppose** $H'(j)$ (the induction hypothesis).
> >
> > > 2.1.1.1 **Any** number $k.$
> > >
> > > 2.1.1.1.1 $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].
> > >
> > > > 2.1.1.1.2 **Case** $k \doteq 0.$
> > > >
> > > > 2.1.1.1.2.1 $j\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $j\texttt{+1} \mathrel{\sim\doteq} k$ [equality, with the case 2.1.1.1.2], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
> > >
> > > > 2.1.1.1.3 **Case** $\bigvee l\ k \doteq l\texttt{+1}.$
> > > >
> > > > > 2.1.1.1.3.1 **Some** $l$ such that $k \doteq l\texttt{+1}.$
> > > > >
> > > > > 2.1.1.1.3.1.1 $j \doteq l \curlyvee j \mathrel{\sim\doteq} l$ [by $\bigwedge$ elimination, with $l$ for $k,$ from the supposition 2.1.1].
> > > > >
> > > > > > 2.1.1.1.3.1.2 **Case** $j \doteq l.$
> > > > > >
> > > > > > 2.1.1.1.3.1.2.1 $j\texttt{+1} \doteq k$ [equality, from the case 2.1.1.1.3.1.2 and the choice in 2.1.1.1.3.1], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
> > > > >
> > > > > > 2.1.1.1.3.1.3 **Case** $j \mathrel{\sim\doteq} l.$
> > > > > >
> > > > > > > 2.1.1.1.3.1.3.1 **Suppose** $j\texttt{+1} \doteq k.$
> > > > > > >
> > > > > > > 2.1.1.1.3.1.3.1.1 $j\texttt{+1} \doteq l\texttt{+1}$ [equality, from the supposition 2.1.1.1.3.1.3.1 and the choice in 2.1.1.1.3.1].
> > > > > > >
> > > > > > > 2.1.1.1.3.1.3.1.2 $j \doteq l$ [C3, from above].
> > > > > > >
> > > > > > > 2.1.1.1.3.1.3.1.3 $\sharp$ [by $\Rightarrow$ elimination, from the case 2.1.1.1.3.1.3 and 2.1.1.1.3.1.3.1.2].
> > > > > >
> > > > > > 2.1.1.1.3.1.3.2 $j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\Rightarrow$ introduction, which ends 2.1.1.1.3.1.3.1].
> > > > > >
> > > > > > 2.1.1.1.3.1.3.3 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > 2.1.1.1.3.1.4 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 2.1.1.1.3.1.1, which ends 2.1.1.1.3.1.2 and 2.1.1.1.3.1.3].
> > > >
> > > > 2.1.1.1.3.2 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 2.1.1.1.3, which ends 2.1.1.1.3.1. The letter $l$ is not free in this statement].
> > >
> > > 2.1.1.1.4 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 2.1.1.1.1, which ends 2.1.1.1.2 and 2.1.1.1.3].
> >
> > 2.1.1.2 $H'(j\texttt{+1})$ [by $\bigwedge$ introduction, which ends 2.1.1.1].
>
> 2.1.2 $H'(j) \Rightarrow H'(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 2.1.1].

2.2 $\bigwedge j\ (H'(j) \Rightarrow H'(j\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 2.1].

3 $\bigwedge j\ H'(j)$ [N2, from 1.2 and 2.2]. ∎

*Proof of part 2.* Let $X$ be anything. Suppose that $\sim\negthinspace (X \text{ is a tuple}).$ Let $Y$ be anything.

1 $X \text{ is a number} \curlyvee X \text{ is a sign}$ [G1, from the supposition of the proof].

> 2 **Case** $X$ is a number.
>
> 2.1 $Y \text{ is a number} \curlyvee \sim\negthinspace (Y \text{ is a number})$ [G1].
>
> > 2.2 **Case** $Y$ is a number.
> >
> > 2.2.1 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [part 1, from the case 2 and the case 2.2].
>
> > 2.3 **Case** $\sim\negthinspace (Y \text{ is a number}).$
> >
> > 2.3.1 $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a number, from the case 2 and the case 2.3].
> >
> > 2.3.2 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
>
> 2.4 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.1, which ends 2.2 and 2.3].

> 3 **Case** $X$ is a sign.
>
> 3.1 $Y \text{ is a sign} \curlyvee \sim\negthinspace (Y \text{ is a sign})$ [G1].
>
> > 3.2 **Case** $Y$ is a sign.
> >
> > 3.2.1 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [S1, from the case 3 and the case 3.2].
>
> > 3.3 **Case** $\sim\negthinspace (Y \text{ is a sign}).$
> >
> > 3.3.1 $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 3 and the case 3.3].
> >
> > 3.3.2 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
>
> 3.4 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 3.1, which ends 3.2 and 3.3].

4 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 3].

5 $H(X)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

6 $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge X\ (\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X))$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 3.* Let $X$ be anything and $L$ any tuple. Suppose that $H(X) \curlywedge H(L).$ Let $Y$ be anything.

1 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].

> 2 **Case** $Y$ is a tuple.
>
> 2.1 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 2].
>
> > 2.2 **Case** $Y \doteq \varepsilon.$
> >
> > 2.2.1 $X :: L \mathrel{\sim\doteq} \varepsilon$ [C6], so $X :: L \mathrel{\sim\doteq} Y$ [equality, with the case 2.2], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
>
> > 2.3 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
> >
> > > 2.3.1 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$
> > >
> > > 2.3.1.1 $X :: L \doteq Z :: M \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [C7, part 1], so $X :: L \doteq Y \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [equality, with the choice in 2.3.1].
> > >
> > > 2.3.1.2 $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $Z$ for $Y$].
> > >
> > > 2.3.1.3 $L \doteq M \curlyvee L \mathrel{\sim\doteq} M$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $M$ for $Y$].
> > >
> > > > 2.3.1.4 **Case** $X \doteq Z.$
> > > >
> > > > > 2.3.1.4.1 **Case** $L \doteq M.$
> > > > >
> > > > > 2.3.1.4.1.1 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from the case 2.3.1.4 and the case 2.3.1.4.1].
> > > > >
> > > > > 2.3.1.4.1.2 $X :: L \doteq Y$ [by $\curlywedge$ elimination on 2.3.1.1, then $\Rightarrow$ elimination, from 2.3.1.4.1.1].
> > > > >
> > > > > 2.3.1.4.1.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 2.3.1.4.2 **Case** $L \mathrel{\sim\doteq} M.$
> > > > >
> > > > > > 2.3.1.4.2.1 **Suppose** $X :: L \doteq Y.$
> > > > > >
> > > > > > 2.3.1.4.2.1.1 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 2.3.1.1, then $\Rightarrow$ elimination, from the supposition 2.3.1.4.2.1].
> > > > > >
> > > > > > 2.3.1.4.2.1.2 $L \doteq M$ [by $\curlywedge$ elimination, from above].
> > > > > >
> > > > > > 2.3.1.4.2.1.3 $\sharp$ [by $\Rightarrow$ elimination, from the case 2.3.1.4.2 and 2.3.1.4.2.1.2].
> > > > >
> > > > > 2.3.1.4.2.2 $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends 2.3.1.4.2.1].
> > > > >
> > > > > 2.3.1.4.2.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > 2.3.1.4.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.3.1.3, which ends 2.3.1.4.1 and 2.3.1.4.2].
> > >
> > > > 2.3.1.5 **Case** $X \mathrel{\sim\doteq} Z.$
> > > >
> > > > > 2.3.1.5.1 **Suppose** $X :: L \doteq Y.$
> > > > >
> > > > > 2.3.1.5.1.1 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 2.3.1.1, then $\Rightarrow$ elimination, from the supposition 2.3.1.5.1].
> > > > >
> > > > > 2.3.1.5.1.2 $X \doteq Z$ [by $\curlywedge$ elimination, from above].
> > > > >
> > > > > 2.3.1.5.1.3 $\sharp$ [by $\Rightarrow$ elimination, from the case 2.3.1.5 and 2.3.1.5.1.2].
> > > >
> > > > 2.3.1.5.2 $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends 2.3.1.5.1].
> > > >
> > > > 2.3.1.5.3 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
> > >
> > > 2.3.1.6 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.3.1.2, which ends 2.3.1.4 and 2.3.1.5].
> >
> > 2.3.2 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 2.3, twice, which ends 2.3.1. The letters $Z$ and $M$ are not free in this statement].
>
> 2.4 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 2.1, which ends 2.2 and 2.3].

> 3 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$
>
> 3.1 $X :: L$ is a tuple [T1], so $X :: L \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 3], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

4 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 3].

5 $H(X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

6 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $L$]. ∎

*Proof of part 4.*

1 *The empty tuple.*

> 1.1 **Any** $Y.$
>
> 1.1.1 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].
>
> > 1.1.2 **Case** $Y$ is a tuple.
> >
> > 1.1.2.1 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 1.1.2].
> >
> > > 1.1.2.2 **Case** $Y \doteq \varepsilon.$
> > >
> > > 1.1.2.2.1 $\varepsilon \doteq Y$ [equality, from the case 1.1.2.2], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
> >
> > > 1.1.2.3 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
> > >
> > > > 1.1.2.3.1 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$
> > > >
> > > > 1.1.2.3.1.1 $Z :: M \mathrel{\sim\doteq} \varepsilon$ [C6], so $Y \mathrel{\sim\doteq} \varepsilon$ [equality, with the choice in 1.1.2.3.1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 1], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
> > >
> > > 1.1.2.3.2 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 1.1.2.3, twice, which ends 1.1.2.3.1. The letters $Z$ and $M$ are not free in this statement].
> >
> > 1.1.2.4 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1.1.2.1, which ends 1.1.2.2 and 1.1.2.3].
>
> > 1.1.3 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$
> >
> > 1.1.3.1 $\varepsilon$ is a tuple [T1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 1.1.3], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
>
> 1.1.4 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1.1.1, which ends 1.1.2 and 1.1.3].

1.2 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 1.1].

2 *First components that are not tuples.*

> 2.1 **Any** $X$ and any tuple $L.$
>
> > 2.1.1 **Suppose** $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L).$
> >
> > 2.1.1.1 $H(X)$ [by $\curlywedge$ elimination on the supposition 2.1.1, then part 2].
> >
> > 2.1.1.2 $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 2.1.1, then part 3, from 2.1.1.1].
>
> 2.1.2 $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 2.1.1].

2.2 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 2.1].

3 $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [part 3, with $M$ for $X$].

4 $\bigwedge L\ H(L)$ [T2, from 1.2, 2.2 and 3].

> 5 **Any** $X.$
>
> 5.1 $X \text{ is a tuple} \curlyvee \sim\negthinspace (X \text{ is a tuple})$ [G1].
>
> > 5.2 **Case** $X$ is a tuple.
> >
> > 5.2.1 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 4 and the case 5.2].
>
> > 5.3 **Case** $\sim\negthinspace (X \text{ is a tuple}).$
> >
> > 5.3.1 $H(X)$ [part 2, from the case 5.3].
>
> 5.4 $H(X)$ [by $\curlyvee$ elimination on 5.1, which ends 5.2 and 5.3].

6 $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, which ends 5]. ∎

### C9 in layout C

*Proof of part 1.* By N2, where $H'(j)$ is: $\bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$

1 *Base.*

> 2 **Any** number $k.$
>
> 3 $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].
>
> > 4 **Case** $k \doteq 0.$
> >
> > 5 $0 \doteq k$ [equality, from the case 4], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
>
> > 6 **Case** $\bigvee l\ k \doteq l\texttt{+1}.$
> >
> > > 7 **Some** $l$ such that $k \doteq l\texttt{+1}.$
> > >
> > > 8 $l\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $k \mathrel{\sim\doteq} 0$ [equality, with the choice in 7], so $0 \mathrel{\sim\doteq} k$ [C8, part 1], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
> >
> > 9 $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 6, which ends 7. The letter $l$ is not free in this statement].
>
> 10 $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 3, which ends 4 and 6].

11 $H'(0)$ [by $\bigwedge$ introduction, which ends 2].

12 *Step.*

> 13 **Any** number $j.$
>
> > 14 **Suppose** $H'(j)$ (the induction hypothesis).
> >
> > > 15 **Any** number $k.$
> > >
> > > 16 $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].
> > >
> > > > 17 **Case** $k \doteq 0.$
> > > >
> > > > 18 $j\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $j\texttt{+1} \mathrel{\sim\doteq} k$ [equality, with the case 17], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
> > >
> > > > 19 **Case** $\bigvee l\ k \doteq l\texttt{+1}.$
> > > >
> > > > > 20 **Some** $l$ such that $k \doteq l\texttt{+1}.$
> > > > >
> > > > > 21 $j \doteq l \curlyvee j \mathrel{\sim\doteq} l$ [by $\bigwedge$ elimination, with $l$ for $k,$ from the supposition 14].
> > > > >
> > > > > > 22 **Case** $j \doteq l.$
> > > > > >
> > > > > > 23 $j\texttt{+1} \doteq k$ [equality, from the case 22 and the choice in 20], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
> > > > >
> > > > > > 24 **Case** $j \mathrel{\sim\doteq} l.$
> > > > > >
> > > > > > > 25 **Suppose** $j\texttt{+1} \doteq k.$
> > > > > > >
> > > > > > > 26 $j\texttt{+1} \doteq l\texttt{+1}$ [equality, from the supposition 25 and the choice in 20].
> > > > > > >
> > > > > > > 27 $j \doteq l$ [C3, from above].
> > > > > > >
> > > > > > > 28 $\sharp$ [by $\Rightarrow$ elimination, from the case 24 and 27].
> > > > > >
> > > > > > 29 $j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\Rightarrow$ introduction, which ends 25].
> > > > > >
> > > > > > 30 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > 31 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 21, which ends 22 and 24].
> > > >
> > > > 32 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 19, which ends 20. The letter $l$ is not free in this statement].
> > >
> > > 33 $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 16, which ends 17 and 19].
> >
> > 34 $H'(j\texttt{+1})$ [by $\bigwedge$ introduction, which ends 15].
>
> 35 $H'(j) \Rightarrow H'(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 14].

36 $\bigwedge j\ (H'(j) \Rightarrow H'(j\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 13].

37 $\bigwedge j\ H'(j)$ [N2, from 11 and 36]. ∎

*Proof of part 2.* Let $X$ be anything. Suppose that $\sim\negthinspace (X \text{ is a tuple}).$ Let $Y$ be anything.

1 $X \text{ is a number} \curlyvee X \text{ is a sign}$ [G1, from the supposition of the proof].

> 2 **Case** $X$ is a number.
>
> 3 $Y \text{ is a number} \curlyvee \sim\negthinspace (Y \text{ is a number})$ [G1].
>
> > 4 **Case** $Y$ is a number.
> >
> > 5 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [part 1, from the case 2 and the case 4].
>
> > 6 **Case** $\sim\negthinspace (Y \text{ is a number}).$
> >
> > 7 $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a number, from the case 2 and the case 6].
> >
> > 8 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
>
> 9 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 3, which ends 4 and 6].

> 10 **Case** $X$ is a sign.
>
> 11 $Y \text{ is a sign} \curlyvee \sim\negthinspace (Y \text{ is a sign})$ [G1].
>
> > 12 **Case** $Y$ is a sign.
> >
> > 13 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [S1, from the case 10 and the case 12].
>
> > 14 **Case** $\sim\negthinspace (Y \text{ is a sign}).$
> >
> > 15 $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 10 and the case 14].
> >
> > 16 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
>
> 17 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 11, which ends 12 and 14].

18 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 10].

19 $H(X)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

20 $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

21 $\bigwedge X\ (\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X))$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 3.* Let $X$ be anything and $L$ any tuple. Suppose that $H(X) \curlywedge H(L).$ Let $Y$ be anything.

1 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].

> 2 **Case** $Y$ is a tuple.
>
> 3 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 2].
>
> > 4 **Case** $Y \doteq \varepsilon.$
> >
> > 5 $X :: L \mathrel{\sim\doteq} \varepsilon$ [C6], so $X :: L \mathrel{\sim\doteq} Y$ [equality, with the case 4], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
>
> > 6 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
> >
> > > 7 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$
> > >
> > > 8 $X :: L \doteq Z :: M \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [C7, part 1], so $X :: L \doteq Y \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [equality, with the choice in 7].
> > >
> > > 9 $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $Z$ for $Y$].
> > >
> > > 10 $L \doteq M \curlyvee L \mathrel{\sim\doteq} M$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $M$ for $Y$].
> > >
> > > > 11 **Case** $X \doteq Z.$
> > > >
> > > > > 12 **Case** $L \doteq M.$
> > > > >
> > > > > 13 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from the case 11 and the case 12].
> > > > >
> > > > > 14 $X :: L \doteq Y$ [by $\curlywedge$ elimination on 8, then $\Rightarrow$ elimination, from 13].
> > > > >
> > > > > 15 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 16 **Case** $L \mathrel{\sim\doteq} M.$
> > > > >
> > > > > > 17 **Suppose** $X :: L \doteq Y.$
> > > > > >
> > > > > > 18 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 8, then $\Rightarrow$ elimination, from the supposition 17].
> > > > > >
> > > > > > 19 $L \doteq M$ [by $\curlywedge$ elimination, from above].
> > > > > >
> > > > > > 20 $\sharp$ [by $\Rightarrow$ elimination, from the case 16 and 19].
> > > > >
> > > > > 21 $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends 17].
> > > > >
> > > > > 22 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > 23 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 10, which ends 12 and 16].
> > >
> > > > 24 **Case** $X \mathrel{\sim\doteq} Z.$
> > > >
> > > > > 25 **Suppose** $X :: L \doteq Y.$
> > > > >
> > > > > 26 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 8, then $\Rightarrow$ elimination, from the supposition 25].
> > > > >
> > > > > 27 $X \doteq Z$ [by $\curlywedge$ elimination, from above].
> > > > >
> > > > > 28 $\sharp$ [by $\Rightarrow$ elimination, from the case 24 and 27].
> > > >
> > > > 29 $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends 25].
> > > >
> > > > 30 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
> > >
> > > 31 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 9, which ends 11 and 24].
> >
> > 32 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $Z$ and $M$ are not free in this statement].
>
> 33 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 3, which ends 4 and 6].

> 34 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$
>
> 35 $X :: L$ is a tuple [T1], so $X :: L \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 34], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

36 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 34].

37 $H(X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

38 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

39 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $L$]. ∎

*Proof of part 4.*

1 *The empty tuple.*

> 2 **Any** $Y.$
>
> 3 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].
>
> > 4 **Case** $Y$ is a tuple.
> >
> > 5 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 4].
> >
> > > 6 **Case** $Y \doteq \varepsilon.$
> > >
> > > 7 $\varepsilon \doteq Y$ [equality, from the case 6], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
> >
> > > 8 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
> > >
> > > > 9 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$
> > > >
> > > > 10 $Z :: M \mathrel{\sim\doteq} \varepsilon$ [C6], so $Y \mathrel{\sim\doteq} \varepsilon$ [equality, with the choice in 9], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 1], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
> > >
> > > 11 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $Z$ and $M$ are not free in this statement].
> >
> > 12 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 5, which ends 6 and 8].
>
> > 13 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$
> >
> > 14 $\varepsilon$ is a tuple [T1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 13], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
>
> 15 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 3, which ends 4 and 13].

16 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

17 *First components that are not tuples.*

> 18 **Any** $X$ and any tuple $L.$
>
> > 19 **Suppose** $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L).$
> >
> > 20 $H(X)$ [by $\curlywedge$ elimination on the supposition 19, then part 2].
> >
> > 21 $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 19, then part 3, from 20].
>
> 22 $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 19].

23 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 18].

24 $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [part 3, with $M$ for $X$].

25 $\bigwedge L\ H(L)$ [T2, from 16, 23 and 24].

> 26 **Any** $X.$
>
> 27 $X \text{ is a tuple} \curlyvee \sim\negthinspace (X \text{ is a tuple})$ [G1].
>
> > 28 **Case** $X$ is a tuple.
> >
> > 29 $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 25 and the case 28].
>
> > 30 **Case** $\sim\negthinspace (X \text{ is a tuple}).$
> >
> > 31 $H(X)$ [part 2, from the case 30].
>
> 32 $H(X)$ [by $\curlyvee$ elimination on 27, which ends 28 and 30].

33 $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, which ends 26]. ∎
