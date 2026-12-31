# Draft: section 1.1, founded on signs, numbers and tuples

This is a draft for chapter 1, which has not been changed. It contains:

- *Section 1.1*, written anew. §1.1.1 describes the primitive concepts, and §1.1.1.1 states what is *given* about them. Everything after it is defined or proved from this, and all proofs are written in numbered steps.
- *What else would change* in chapters 0 to 4.

**Trial (not decided yet).** §1.1.1.1 and §1.1.1.2 introduce the marks $\doteq$ and $\mathrel{\sim\doteq}.$ The
facts C1 to C9 (§1.1.3.1 to §1.1.3.3) and C30 (§1.1.7.6) are written with them and with the marks of logic. There,
the word *definitional* (§1.1.2.3) is not needed. All other parts still say *is* and *is not*, and are unchanged.

## 1.1 What is taken as given

This section has eight parts: *The primitive concepts* (§1.1.1), *How proofs are written* (§1.1.2), *First
consequences* (§1.1.3), *Kinds, objects and lists* (§1.1.4), *Terms and equations* (§1.1.5), *Function definitions*
(§1.1.6), *Statements* (§1.1.7), and *Logic and induction* (§1.1.8).

### 1.1.1 The primitive concepts

This subsection has four parts: *What is given* (§1.1.1.1), *The rules of logic* (§1.1.1.2), *Schematic letters*
(§1.1.1.3), and *Omitting universal quantifiers* (§1.1.1.4).

There are three primitive concepts: ***numbers***, ***signs*** and ***tuples***. They are not defined, but
only described here, together with the way in which they are written. What is *given* about them is stated in
§1.1.1.1. In both places, $j$ and $k$ stand for numbers, $L$ for tuples, and $X,$ $Y$ and $Z$ for anything that is a
number, a sign or a tuple.

- **Numbers.** The numbers are those with which we count, beginning with $0.$
  - The number after $k$ is written $k\texttt{+1}.$ Here, $\texttt{+1}$ is a single notation, which is written after a number. How it is connected with *sums* (Definition 1.9) is shown after their definition.
  - We write $1$ for $0\texttt{+1},$ $2$ for $1\texttt{+1},$ and so on.
- **Signs.** A sign is what is written as one unit in a language. Every sign is either a symbol or a mark:
  - A ***symbol*** is a sign with which $\mathbf T$ is written. The Description speaks about symbols. Later chapters study logics, which have their own symbols. Until then, *symbol* means a symbol of $\mathbf T.$
  - A ***mark*** is a sign with which the Description itself is written, such as $=$ and $\curlywedge.$ A word such as $\mathrm{pred}$ is a single mark. Definitions can introduce new marks.
  - The parentheses of $\mathbf T$ look like those of our own notation. Where they could be confused, we write $\ulcorner$ for the opening parenthesis of $\mathbf T,$ and $\urcorner$ for the closing one.
- **Tuples.** A tuple consists of finitely many things in a fixed order. Each of them is a number, a sign or again a tuple.
  - $\varepsilon$ is the ***empty tuple***. There is nothing in it.
  - $X :: L$ is the tuple in which $X$ comes first, followed by what is in $L,$ in the same order as there. $X$ is called its ***first component***, and $L$ its ***rest***.
  - A tuple that is not empty is written in parentheses. Between them stand its first component and, if its rest is not empty, a comma and then what stands between the parentheses of the rest. For example:
    - $(Z)$ is $Z :: \varepsilon.$
    - $(Y, Z)$ is $Y :: (Z).$
    - $(X, Y, Z)$ is $X :: (Y, Z).$
  - A tuple of the form $(X, Y)$ is called a ***pair***, and one of the form $(X, Y, Z)$ a ***triple***.

#### 1.1.1.1 What is given

What we accept without a definition or a proof is called ***given***. In this meaning, the word is always printed in
italics, except in headings. Each of the following statements about numbers, signs and tuples is a *given*. The
rules of logic are *given* too (§1.1.1.2). Everything else in chapters 1 to 4 is defined or proved from what is
*given*.

**The same.** $X \doteq Y$ says that $X$ and $Y$ are the same number, sign or tuple. In words, we also say that $X$
*is* $Y,$ or that $X$ *is the same as* $Y.$ In a sentence such as "The number is even" or in *is a number*, the word
*is* has another meaning, for which $\doteq$ is not used.

The mark $=$ has another use. It belongs to *equations* (Definition 1.2), which are tuples, and consist of two
*terms* (§1.1.5.3). For example, the equation $\mathrm{pred}(1) = 0$ is true, because both sides stand for the same
number (§1.1.6.3). But its two sides are different tuples. So it is not true that $\mathrm{pred}(1) \doteq 0,$ if we
speak about these terms.

That *it can be determined whether* something is true means here: it is true, or it is not true. This has to be
stated where it holds, because our logic does not say it for every statement (§1.1.1.2).

- **All three concepts**
  - **G1 (separation).** Nothing is more than one of these: a number, a sign, a tuple. This means: if $X$ is a number, then $X$ is not a sign, and not a tuple; if $X$ is a sign, then $X$ is not a number, and not a tuple; and if $X$ is a tuple, then $X$ is not a number, and not a sign. It can always be determined which of them it is: it is a number, a sign or a tuple, and for each of the three, it can be determined whether it is one.
- **Numbers**
  - **N1 (formation).**
    - $0$ is a number.
    - For any number $k,$ $k\texttt{+1}$ is a number.
  - **N2 (*induction*).** Let $H(k)$ be any statement about $k.$ To show that $H(k)$ for every number $k,$ we show two things:
    1. $H(0).$
    2. For every number $k,$ if $H(k),$ then $H(k\texttt{+1}).$
  - **N3 (*recursion*).**
    - To define a number, a sign or a tuple $D(k)$ for every number $k,$ we say what it is in each of these cases:
      1. $D(0).$
      2. $D(k\texttt{+1}).$ We may use $k$ and $D(k).$
    - $D$ can also have a ***second argument*** $Y,$ which is a number, a sign or a tuple. Then we say what $D$ is in these cases, for every $Y$:
      1. $D(0, Y).$
      2. $D(k\texttt{+1}, Y).$ We may use $k,$ $Y,$ and the values $D(k, Z)$ for one or more $Z.$
    - Each $Z$ can be any number, sign or tuple, and need not be $Y.$ This is possible because $D(k, Z)$ is already defined for all $Z$ when we come to $k\texttt{+1}.$
    - For example, let $D(0, j)$ be $j,$ and let $D(k\texttt{+1}, j)$ be $D(k, j\texttt{+1}).$ Here, $Y$ is $j,$ and $Z$ is $j\texttt{+1}.$ So $D(2, 5)$ is $D(1, 6),$ which is $D(0, 7),$ which is $7.$
- **Signs**
  - **S1 (marks and symbols).**
    - Every sign is either a mark or a symbol, and not both. It can always be determined which of the two it is.
    - For any two signs, it can be determined whether they are the same.
    - Marks that are introduced as different marks are different. For example, $=$ is not $\curlywedge.$
  - **S2 (the symbols).**
    - For every number $k,$ there are the four symbols $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k$ and $\mathsf r_k.$ Each of them, with its number, is a single symbol.
    - There are twelve symbols without a number: $\lambda,$ $\Pi,$ the opening and the closing parenthesis, the colon, the dot, $\vdash,$ $\equiv,$ $\mathsf{ctx},$ $\mu,$ the bar $\mid,$ and $\mathsf{end}.$
    - There are no other symbols.
  - **S3 (difference of symbols).**
    - The twelve symbols without a number are different from each other, and from all symbols with a number.
    - Two symbols with a number are the same only if they have the same letter and the same number.
- **Tuples**
  - **T1 (formation).**
    - $\varepsilon$ is a tuple.
    - For any $X$ and any tuple $L,$ $X :: L$ is a tuple.
  - **T2 (*induction*).** Let $H(L)$ be any statement about $L.$ To show that $H(L)$ for every tuple $L,$ we show two things:
    1. $H(\varepsilon).$
    2. Both of the following are true:
       - For every $X$ that is not a tuple and every tuple $L,$ if $H(L),$ then $H(X :: L).$
       - For every tuple $X$ and every tuple $L,$ if $H(X)$ and $H(L),$ then $H(X :: L).$
  - **T3 (*recursion*).**
    - To define a number, a sign or a tuple $D(L)$ for every tuple $L,$ we say what it is in each of these cases:
      1. $D(\varepsilon).$
      2. $D(X :: L),$ where $X$ is not a tuple. We may use $X,$ $L$ and $D(L).$
      3. $D(X :: L),$ where $X$ is a tuple. We may use $X,$ $L,$ $D(X)$ and $D(L).$
    - $D$ can also have a second argument $Y,$ as in N3. Then we say what $D$ is in these cases, for every $Y$:
      1. $D(\varepsilon, Y).$
      2. $D(X :: L, Y),$ where $X$ is not a tuple. We may use $X,$ $L,$ $Y,$ and the values $D(L, Z)$ for one or more $Z.$
      3. $D(X :: L, Y),$ where $X$ is a tuple. We may use $X,$ $L,$ $Y,$ and the values $D(X, Z)$ and $D(L, Z)$ for one or more $Z.$
    - Each $Z$ can be any number, sign or tuple, and need not be $Y.$ This is possible because these values are already defined for all $Z$ when we come to $X :: L.$
    - For example, let $D(\varepsilon, M)$ be $M,$ and let $D(X :: L, M)$ be $D(L, X :: M).$ Here, $Y$ is $M,$ and $Z$ is $X :: M.$ So $D((1, 2), \varepsilon)$ is $D((2), (1)),$ which is $D(\varepsilon, (2, 1)),$ which is $(2, 1).$

#### 1.1.1.2 The rules of logic

The rules of logic are *given* too. They say what may be concluded in a proof. Until Definition 1.4, a *statement*
is any English sentence that says something about numbers, signs and tuples. $P,$ $Q$ and $R$ stand for such
statements, and $P(X)$ stands for a statement about $X.$ $P(Y)$ is the same statement about $Y.$

A ***supposition*** is a statement that is used in a part of a proof as if it had been proved. $Q$ is proved
*from the supposition* $P$ if $Q$ is proved while $P$ is supposed. This does not show that $Q$ is true, but only
that $Q$ is true if $P$ is true. The same words are used for several suppositions: then it is shown that $Q$ is
true if all of them are true.

For example, suppose that $k \doteq 0.$ Then $k\texttt{+1} \doteq 0\texttt{+1},$ and $0\texttt{+1} \doteq 1.$ So the
statement $k\texttt{+1} \doteq 1$ has been proved from the supposition $k \doteq 0.$ This does not show that
$k\texttt{+1} \doteq 1$ for every number $k.$

**The marks of logic.** The following table contains marks that are used to write statements. A statement in the
second column is short for the words in the third column, and we use both ways of writing it:

| Mark | Statement | Read | What the statement says |
|---|---|---|---|
| $\curlywedge$ | $P \curlywedge Q$ | $P$ and $Q$ | Both $P$ and $Q$ are true. |
| $\curlyvee$ | $P \curlyvee Q$ | $P$ or $Q$ | At least one of $P$ and $Q$ is true. Both may be true. |
| $\Rightarrow$ | $P \Rightarrow Q$ | if $P,$ then $Q$ | If $P$ is true, then $Q$ is true. Whether $P$ is true is left open. |
| $\bigwedge$ | $\bigwedge X\ P(X)$ | for every $X,$ $P(X)$ | $P(X)$ is true, whatever number, sign or tuple $X$ is. |
| $\bigvee$ | $\bigvee X\ P(X)$ | for some $X,$ $P(X)$ | There is at least one number, sign or tuple $X$ for which $P(X)$ is true. |
| $\sharp$ | $\sharp$ | absurdity | This is never true. |

The mark $\sharp$ stands for ***absurdity***, by which we mean a statement of which nothing else is said than that
it is never true. So $\sharp$ stands for untruth in general, and not for a particular untrue statement, such as the
statement $0 \doteq 1.$

Parentheses show which parts of a statement belong together, as in $(P \curlywedge Q) \Rightarrow R.$ They may be
omitted if the following order, from the strongest to the weakest, shows where they belong:

1. $\doteq$ and $\mathrel{\sim\doteq}$ (see below), and words such as *is a number*;
2. $\bigwedge X,$ $\bigvee X$ and $\sim;$
3. $\curlywedge;$
4. $\curlyvee;$
5. $\Rightarrow$ and $\Leftrightarrow.$

For example, $X \doteq Y \curlywedge P \Rightarrow Q$ stands for $((X \doteq Y) \curlywedge P) \Rightarrow Q.$ The
same order is used in our formal language, and more examples are given there (§1.1.7.3).

**Shorthands.** There are three more marks, $\sim,$ $\Leftrightarrow$ and $\mathrel{\sim\doteq}.$ A statement that
is written with one of them is a shorthand for a statement that is written with the marks above:

| Mark | Shorthand | Stands for | Read |
|---|---|---|---|
| $\sim$ | $\sim\negthinspace P$ | $P \Rightarrow \sharp$ | not $P$ |
| $\Leftrightarrow$ | $P \Leftrightarrow Q$ | $(P \Rightarrow Q) \curlywedge (Q \Rightarrow P)$ | $P$ if and only if $Q$ |
| $\mathrel{\sim\doteq}$ | $X \mathrel{\sim\doteq} Y$ | $\sim\negthinspace (X \doteq Y)$ | $X$ is not $Y;$ or: $X$ and $Y$ are different |

A shorthand and the statement for which it stands are the same statement. So there are no rules below for $\sim,$
$\Leftrightarrow$ and $\mathrel{\sim\doteq}.$

**Is not, and different.** *Not* $P$ means: if $P,$ then $\sharp.$ This is a definition, and it applies to every
statement $P.$ It is also contained in the words *is not* and *different*, where it is less easy to see: that $X$ is
not $Y,$ or that $X$ and $Y$ are different, means $X \mathrel{\sim\doteq} Y,$ and this means
$X \doteq Y \Rightarrow \sharp.$ In the same way, that $X$ is not a number means
$\sim\negthinspace (X \text{ is a number}).$ So to prove $X \mathrel{\sim\doteq} Y,$ we suppose that $X \doteq Y,$
and prove $\sharp.$

This definition does not say which things are different, and neither do the rules for $\doteq,$ which are
Reflexivity and Substitutivity in the following table. These rules would also be right if there were only one thing.
That some things are different comes only from what is *given*: G1, S1 and S3 say so for numbers, signs and tuples.
Every other difference is proved from these, as in C2 (§1.1.3.1).

**Intuitionistic logic.** The logic of the Description is ***intuitionistic logic***. This means that its rules
do not contain the ***law of excluded middle***, which says $P \curlyvee \sim\negthinspace P$ for every statement
$P.$ If this law is added to the rules, the result is ***classical logic***. That the law is not among our
rules has two consequences for proofs:

- *Alternatives.* A proof may use $P \curlyvee \sim\negthinspace P$ only for a statement $P$ for which this is *given* or has been proved, as in G1 and C9. These are the statements for which *it can be determined whether* they are true (§1.1.1.1). For example, we may not use without a proof that Goldbach's conjecture is true or not true.
- *Proofs by contradiction.* If $\sharp$ is proved from the supposition $\sim\negthinspace P,$ we may conclude $\sim\sim\negthinspace P,$ but this alone does not allow us to conclude $P.$ When we may conclude $P$ is said in §1.1.8.7.

**Natural deduction.** Our rules are those of ***natural deduction***. In a system of rules of this kind, the
rules for a mark are of two sorts:

- An ***introduction rule*** for a mark leads to a statement that is formed with this mark. It says what has to be proved before we may conclude such a statement.
- An ***elimination rule*** for a mark uses a statement that is formed with this mark. It says what we may conclude from such a statement.

For example, $\Rightarrow$ introduction leads to $P \Rightarrow Q,$ when $Q$ has been proved from the supposition
$P.$ And $\Rightarrow$ elimination uses $P \Rightarrow Q$: from this statement and $P,$ we may conclude $Q.$ There
is no introduction rule for $\sharp.$ But other rules can lead to $\sharp.$ For example, $\Rightarrow$ elimination
leads from $\sim\negthinspace P$ and $P$ to $\sharp,$ because $\sim\negthinspace P$ stands for $P \Rightarrow \sharp.$

**The turnstile.** The rules lead from what has been proved to what may be concluded. To write them down, we have
to say from which suppositions something has been proved. $S$ stands for suppositions, that is, for finitely many
statements, possibly none. The mark $\Vdash$ is called the ***turnstile***:

- $S \Vdash P$ says that $P$ has been proved from the suppositions $S.$
- $\Vdash P$ says that $P$ has been proved without suppositions.
- $S, P$ is $S$ with $P$ added. So $S, P \Vdash Q$ says that $Q$ has been proved from the suppositions $S$ and the supposition $P.$

What stands after $\Vdash$ is always one whole statement. For example, $S \Vdash P \Rightarrow Q$ says that
$P \Rightarrow Q$ has been proved from $S.$ Two more phrases are used in the rules:

- $S'$ *includes all of* $S$ if every statement in $S$ is also in $S'.$ Order and repetitions do not matter.
- $X$ is *not free in* $S$ if no statement in $S$ says anything about $X.$ In the same way, $X$ is not free in $R$ if $R$ says nothing about $X.$ The exact meaning of *free in* follows in §1.1.7.4.

The mark $\Vdash$ belongs to the Description. It is not the symbol $\vdash$ of $\mathbf T$ (S2). In $\mathbf T,$
*contexts* (§3.1) play a part similar to that of $S.$

Statements in English are not numbers, signs or tuples, so $S$ is not a tuple here. We use $S$ and $\Vdash$ only
to write down the rules, and prove nothing about them. In §1.1.8.3, $S$ becomes a tuple of statements.

**The rules.** In the following table, $P,$ $Q$ and $R$ can be any statements, $X$ and $Y$ any numbers, signs or
tuples, and $S$ and $S'$ any suppositions. What is written with $\Vdash$ in the second column is called a
***premise*** of the rule, and the last column contains its ***conclusion***. The second column can also contain
other conditions. If the premises and the other conditions are fulfilled, we may conclude what the last column
says. Where the second column says "or", one of the two premises is enough.

| Rule | Premises | Conclusion |
|---|---|---|
| Supposition | $P$ is in $S$ | $S \Vdash P$ |
| Weakening | $S \Vdash P,$ and $S'$ includes all of $S$ | $S' \Vdash P$ |
| Given | $P$ is a *given* (§1.1.1.1) | $S \Vdash P$ |
| $\curlywedge$ introduction | $S \Vdash P$ and $S \Vdash Q$ | $S \Vdash P \curlywedge Q$ |
| $\curlywedge$ elimination | $S \Vdash P \curlywedge Q$ | $S \Vdash P;$ also $S \Vdash Q$ |
| $\curlyvee$ introduction | $S \Vdash P,$ or $S \Vdash Q$ | $S \Vdash P \curlyvee Q$ |
| $\curlyvee$ elimination | $S \Vdash P \curlyvee Q$ and $S, P \Vdash R$ and $S, Q \Vdash R$ | $S \Vdash R$ |
| $\Rightarrow$ introduction | $S, P \Vdash Q$ | $S \Vdash P \Rightarrow Q$ |
| $\Rightarrow$ elimination | $S \Vdash P \Rightarrow Q$ and $S \Vdash P$ | $S \Vdash Q$ |
| $\bigwedge$ introduction | $S \Vdash P(X),$ with $X$ not free in $S$ | $S \Vdash \bigwedge X\ P(X)$ |
| $\bigwedge$ elimination | $S \Vdash \bigwedge X\ P(X)$ | $S \Vdash P(Y)$ |
| $\bigvee$ introduction | $S \Vdash P(Y)$ | $S \Vdash \bigvee X\ P(X)$ |
| $\bigvee$ elimination | $S \Vdash \bigvee X\ P(X)$ and $S, P(X) \Vdash R,$ with $X$ not free in $S$ or $R$ | $S \Vdash R$ |
| $\sharp$ elimination | $S \Vdash \sharp$ | $S \Vdash P$ |
| Reflexivity | none | $S \Vdash X \doteq X$ |
| Substitutivity | $S \Vdash X \doteq Y$ and $S \Vdash P(X)$ | $S \Vdash P(Y)$ |

A rule ***discharges*** a supposition if this supposition is added to $S$ in a premise, and the conclusion has only
$S.$ There are three such rules:

- $\curlyvee$ elimination discharges $P$ in one premise, and $Q$ in another.
- $\Rightarrow$ introduction discharges $P.$
- $\bigvee$ elimination discharges $P(X).$

What has been proved without suppositions may be used under any suppositions [Weakening].

In §1.1.8.4, the same rules are stated once more in exact form, for the statements of Definition 1.4. The reason
why $X$ must not be free in certain statements is explained there.

**Every number, some number.** In the rules for $\bigwedge$ and $\bigvee,$ $X$ can be any number, sign or tuple.
For statements about every number or some number, the following abbreviations are used:

- $P(k)$ *for every number* $k$ stands for: for every $X,$ if $X$ is a number, then $P(X).$
- $P(k)$ *for some number* $k$ stands for: for some $X,$ $X$ is a number and $P(X).$

For example, suppose that $P(k)$ for every number $k.$ Since $2$ is a number, we may conclude $P(2)$ [by
$\bigwedge$ elimination and $\Rightarrow$ elimination]. Statements about every tuple or some tuple, and about every
sign or some sign, are abbreviations of the same form.

**Letters after** $\bigwedge$ **and** $\bigvee.$ The letter after $\bigwedge$ or $\bigvee$ shows what is meant
(§1.1.1.3). For example, $X$ stands for any number, sign or tuple, but $j,$ $k$ and $l$ stand only for numbers, and
$L$ and $M$ only for tuples. So the following statements are abbreviations:

- $\bigwedge k\ P(k)$ says that $P(k)$ for every number $k.$ It stands for $\bigwedge X\ (X \text{ is a number} \Rightarrow P(X)).$
- $\bigvee k\ P(k)$ says that $P(k)$ for some number $k.$ It stands for $\bigvee X\ (X \text{ is a number} \curlywedge P(X)).$
- $\bigwedge L\ P(L)$ says that $P(L)$ for every tuple $L.$ It stands for $\bigwedge X\ (X \text{ is a tuple} \Rightarrow P(X)).$
- $\bigvee L\ P(L)$ says that $P(L)$ for some tuple $L.$ It stands for $\bigvee X\ (X \text{ is a tuple} \curlywedge P(X)).$

#### 1.1.1.3 Schematic letters

Schematic letters (§0.4.2) are used to speak about things in general. The following table contains the schematic
letters of the whole book. A letter can stand for any of the things in its row, and we say that it ranges over
them. If a row names a section or a definition, the exact meaning of its letters is explained there. Until then,
they are used only in examples and explanations in chapter 0:

| Schematic letters | Range over |
|---|---|
| $i, j, k, l, m, n$ | numbers |
| $p, q, r$ | *objects* (§1.1.4.1) |
| $s, t, u, w$ | *lists* (§1.1.4.2) |
| $K$ | *kinds* (§1.1.4.1) |
| $F, G, H$ | *function symbols* (§1.1.5.2), and *functions* (Definition 1.3) |
| $W, X, Y, Z$ | terms (§1.1.5.3) |
| $\Theta$ | *domains* (§1.1.5.2) |
| $L$ | tuples of terms (Definition 1.1) |
| $\sigma, \tau$ | *replacements* (§1.1.5.6) |
| $\varphi$ | marks |
| $P, Q, R$ | *statements* (Definition 1.4), and *properties* (Definition 1.6) |
| $S$ | suppositions (§1.1.1.2), and tuples of statements (§1.1.8.3) |
| $x, y, z$ | variables of $\mathbf T$ (§2.2) |
| $a, b, c, d, e, f, g, h$ and $A, B, C, D, E, M, V$ | expressions (§2.3) |
| $\Gamma, \Delta$ | contexts (§3.1) |
| $J$ | what comes after $\vdash$ in a judgment (§3.2) |

A schematic letter with a subscript or with primes, such as $k_1,$ $k'$ or $k'',$ ranges over the same
things as the letter itself.

**Other uses.** In some places, a letter is used only for some of the things in its row, or for other
things:

- In §1.1.1 and §1.1.3, $W,$ $X,$ $Y$ and $Z$ stand for any numbers, signs and tuples, and $L,$ $M,$ $\sigma$ and $\tau$ for any tuples. $D$ and $E$ stand for what is defined by recursion, $R$ for what a recursion says, and $H$ for what is proved by induction.
- In §1.1.5 and §1.1.6, $\alpha$ and $\beta$ stand for *assignments* (§1.1.5.5), $M$ and $N$ for tuples of objects, and $H$ and $V$ for what is proved.
- In chapters 2 and 3, $s,$ $t$ and $u$ stand for strings of symbols, and $p$ and $q$ for symbols, if nothing else is said.
- In chapter 4, $s,$ $t,$ $u$ and $w$ stand for lists of expressions.

**Several objects.** Where this is said, $r$ stands for several objects. The exact meaning is
explained in §1.1.7.8.

**One kind at a time.** Within one definition, lemma or example, each of the letters $p,$ $q$ and $r$ stands for
objects of one *kind* (§1.1.4.1) only, and each of the letters $s,$ $t,$ $u$ and $w$ for lists of one kind only.

**Same or different.** Different letters may stand for the same thing. For example, $j$ and $k$ may
be the same number. Where two letters must stand for different things, this is said.

**Telling letters, symbols and words apart.** The way in which something is printed shows what it is:

- *Schematic letters* are printed in italic, such as $k,$ $s$ and $P,$ or are the Greek letters $\Gamma,$ $\Delta,$ $\Theta,$ $\sigma,$ $\tau,$ $\varphi,$ $\alpha$ and $\beta.$
- *Symbols* that are made of letters are printed in sans-serif type, such as $\mathsf v_0$ and $\mathsf{ctx}.$ For example, the $\mathsf c$ of $\mathsf c_0$ is part of a symbol, while $c$ is a schematic letter. Later, names of particular expressions are printed in this way too (§2.5). The Greek letters $\lambda,$ $\Pi$ and $\mu$ are symbols of $\mathbf T.$
- $\mathbf T,$ in bold type, is the name of the theory. The letter $T$ is not used as a schematic letter.
- *Typewriter type* is used only for the notation $\texttt{+1}$ (§1.1.1).
- *Words that the Description introduces* are printed in upright type, such as $\mathrm{pred}$ (§1.1.6.3) and $\mathrm{Occurs}$ (Definition 1.17).

#### 1.1.1.4 Omitting universal quantifiers

$\bigwedge X,$ or in words *for every* $X,$ is called a ***universal quantifier***.

**Convention.** Universal quantifiers at the very left of a *given* or a fact may be omitted.

For example, C8, part 1, says: $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X.$ Written in full, it is
$\bigwedge X\ \bigwedge Y\ (X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X).$ This is why its proof ends
with $\bigwedge$ introduction.

- **Parentheses.** In the full form, the statement after the quantifiers is written in parentheses.
- **Order.** The order of the omitted quantifiers does not matter.
- **Facts with several parts.** If the parts of a fact are enumerated, the convention applies to each part.

### 1.1.2 How proofs are written

This subsection has five parts: *Steps and their justifications* (§1.1.2.1), *Phrases* (§1.1.2.2), *The suppositions
of a step* (§1.1.2.3), *What a bracket can name* (§1.1.2.4), and *Brackets that stand for two rules* (§1.1.2.5).

The first consequences of what is *given* are proved in §1.1.3. For this, it must be clear how proofs are written.
At this point, statements are sentences in English (§1.1.1.2), and so proofs can only be described in words. This
description is used until §1.1.8. There, it is replaced by an exact one: when the kinds of objects (§1.1.4) and the
statements about them (§1.1.7) have been defined, a *proof* is defined too (Definition 1.8). §1.2 describes how
such proofs are written.

As in §1.1.1, $k$ stands for numbers, $L$ and $M$ for tuples, and $X,$ $Y$ and $Z$ for anything that is a number, a
sign or a tuple. $P$ and $Q$ stand for statements.

#### 1.1.2.1 Steps and their justifications

Every proof is a numbered list of steps. Most steps make one claim, and give its justification in brackets: the
rules of logic, *givens*, definitions and facts that are used, and the earlier steps. The rules of logic
(§1.1.1.2) are cited by their marks.

A step can also make several short claims, one after the other, as in: $P$ […], so $Q$ […]. Each claim has its own
bracket, and uses the claim before it. A step such as *Base* or *From left to right* is only a title for the steps
below it, and claims nothing.

Other steps consist of one of the phrases of §1.1.2.2, which suppose something, begin a case, make a choice or
introduce a letter. Such a step needs no justification, because it claims nothing. For example, the first of the
following two steps claims that there is such an $l,$ and has a justification. The second one makes a choice, and has
none:

1. $k$ is $l\texttt{+1}$ for some $l$ […].
2. Take $l$ such that $k$ is $l\texttt{+1}.$

#### 1.1.2.2 Phrases

The following table contains phrases that can be used in a proof, and says what they mean:

| Phrase | What it does | How it ends |
|---|---|---|
| Suppose that … | It makes a supposition, which may be used from here on. | If the supposition holds, then what has been proved from it holds [by $\Rightarrow$ introduction]. |
| Case: … | It supposes one of several alternatives. | The same statement has been proved in every case, so it is true [by $\curlyvee$ elimination]. |
| Take $Z$ such that … | The step before says that there is such a $Z.$ The phrase makes a ***choice***. From here on, $Z$ is one particular thing for which this holds. | A statement in which $Z$ is not free (§1.1.1.2) has been proved, so it is true without the choice [by $\bigvee$ elimination]. |
| Let $X$ be anything. | *Anything* means: any number, sign or tuple. Nothing else is supposed about $X.$ | What has been proved for $X$ is true for every $X$ [by $\bigwedge$ introduction]. |

What each phrase begins is ended by a later step. The column *How it ends* describes the effect of this step. A
supposition, a case or a choice may be used only until the step that ends it. When a choice has ended, $Z$ no longer
stands for the thing that was chosen.

**One phrase in each step.** Each phrase is ended by a step of its own. So a step contains only one phrase, and then its
number says what is ended:

- If letters are introduced and then something is supposed about them, these are two steps. First, the supposition is discharged, and then $\bigwedge$ introduction is used for the letters.
- If $\bigvee Z\ P(Z)$ is supposed or is a case, and then a $Z$ is chosen, these are two steps too, because they add two different statements: first $\bigvee Z\ P(Z),$ and then $P(Z)$ for the chosen $Z.$ The step with $\bigvee$ elimination discharges only the second one. It still uses the first one, which is discharged later.

In a proof by induction, the supposition that something holds for $k,$ or for $X$ and $L,$ is called the
***induction hypothesis***.

#### 1.1.2.3 The suppositions of a step

If a step claims $P,$ then this claim stands for $S \Vdash P$ (§1.1.1.2). Here, $S$ contains the suppositions that have
been made in earlier steps, and that are discharged neither in an earlier step nor in this one. There may be none.
Then the claim stands for $\Vdash P.$ For example, this is so for the last step of every proof, because everything that
was supposed in the proof has been discharged by then.

- If a step makes several claims, this holds for each of them, with the same $S.$
- If a step consists of a phrase, it claims nothing. It only changes $S$ for the steps after it.

$S$ is not written down in the steps. It is empty at the beginning of a proof, and only two things change it: a
phrase of §1.1.2.2, and a step that ends what a phrase began. All other steps leave $S$ as it is. The phrases have
the following effect on $S$:

- *Suppose that* $P$ — adds $P$ to $S.$
- *Case*: $P$ — adds $P$ to $S.$
- *Take* $Z$ *such that* $P(Z)$ — adds $P(Z)$ to $S.$ Before it, $S \Vdash \bigvee Z\ P(Z)$ has been proved, or $\bigvee Z\ P(Z)$ is in $S.$
- *Let* $X$ *be anything* — adds nothing to $S,$ but says that $X$ is not free in $S.$
- *Let* $k$ *be any number* — says that $k$ is not free in $S,$ and then adds to $S$ the supposition that $k$ is a number. The step with $\bigwedge$ introduction that ends it also discharges this supposition, by $\Rightarrow$ introduction. The same holds for tuples and signs.

The step that ends what a phrase began also discharges what the phrase added to $S$:

- For a supposition, we write in the bracket that the step *discharges* it.
- A case ends when its supposition is discharged.
- A choice ends when the statement that it added is discharged. The bracket names both premises of $\bigvee$ elimination, as in: [by $\bigvee$ elimination on 1, which discharges the choice in 2, from above]. Here, step 1 is $\bigvee Z\ P(Z),$ and step 2 is the choice.

**Conclusions without a supposition.** If $Q$ has been proved, then $P \Rightarrow Q$ may be concluded for any $P$
[by $\Rightarrow$ introduction], also if $P$ has not been supposed. The reason is Weakening: if $S \Vdash Q,$
then $S, P \Vdash Q.$ The step then discharges nothing, and the bracket does not say that it does. An
example:

1. $0$ is a number [N1].
2. If $X$ is a sign, then $0$ is a number [by $\Rightarrow$ introduction, from above].

**Negations.** *Not* $P$ means: if $P,$ then $\sharp$ (§1.1.1.2). So the rules for $\Rightarrow$ are also used for
negations:

- If *not* $P$ and $P$ have been proved, then $\sharp$ [by $\Rightarrow$ elimination]. Here, *not* $P$ is the implication $P \Rightarrow \sharp.$
- If $\sharp$ has been proved from the supposition $P,$ then *not* $P$ [by $\Rightarrow$ introduction, which discharges this supposition].

In a statement such as $\sim\negthinspace P,$ the implication is easy to see. It is less easy to see behind the words
*is not* and *different*. For these, the bracket contains the word *definitional*. It says that a statement with
these words is meant as the implication for which it stands by definition:

- For $\Rightarrow$ elimination, the word stands after the step that contains *is not* or *different*, as in: [by $\Rightarrow$ elimination, from 3 (definitional) and 4].
- For $\Rightarrow$ introduction, the word stands before the rule, because the conclusion contains *is not* or *different*, as in: [by definitional $\Rightarrow$ introduction, from above].

An example:

1. Suppose that $0$ is a tuple.
2. If $0$ is a tuple, then $0$ is not a number [G1].
3. $0$ is not a number [by $\Rightarrow$ elimination, from 2 and the supposition 1].
4. $0$ is a number [N1].
5. $\sharp$ [by $\Rightarrow$ elimination, from 3 (definitional) and 4].
6. $0$ is not a tuple [by definitional $\Rightarrow$ introduction, from above, which discharges the supposition 1].

Step 3 means: if $0$ is a number, then $\sharp.$ This is the implication that step 5 uses. No $\Rightarrow$
introduction has led to it, because it comes from a *given*. Step 6 means: if $0$ is a tuple, then $\sharp.$

#### 1.1.2.4 What a bracket can name

A bracket names one of the following:

- one rule of logic (if it is used several times in a row, the bracket says how often, and for *is not* and *different*, it contains the word *definitional*, as described in §1.1.2.3);
- one or more *givens*, definitions or facts;
- one of the two simple steps [equality] and [equivalence], which are described below;
- steps that are repeated with other letters;
- a combination of these, but only in the four exceptions described in §1.1.2.5.

**Citing steps.** The bracket also cites the earlier steps that are used, by their numbers. *From above* cites the
step directly above, that is, the last step written before this one.

**Citing conditions.** If a *given*, a definition or a fact has conditions, the bracket also cites a proof of each of
them.

**Citing facts.** If a fact has the form $P \Leftrightarrow Q,$ and only one direction is used, the bracket says which:
*from left to right* is $P \Rightarrow Q,$ and *from right to left* is $Q \Rightarrow P.$

**Citing definitions.** A definition says what a word or a notation means. If a bracket cites a definition, then the
word or notation has been replaced by its meaning, or the meaning by the word or notation. The bracket does not say
which of the two has been done, because this can be seen from the step.

**Simple steps.** The two simple steps have the following meanings:

- [equality]: Reflexivity or Substitutivity is used, once or several times. If it has been proved that $X$ is $Y,$ then we may put $Y$ for $X$ in a statement [Substitutivity]. We may also put $X$ for $Y,$ because $Y$ is $X$: let $P(Z)$ be the statement that $Z$ is $X.$ Then $P(X)$ [Reflexivity], so $P(Y)$ [Substitutivity].
- [equivalence]: one side of an *if and only if* is put in place of the other.

#### 1.1.2.5 Brackets that stand for two rules

There are only four exceptions, in which a bracket stands for two different rules. Each of them is shown with a
small example, whose steps are numbered as in a proof. Any other conclusion that needs several rules is divided into
several steps.

**Exception 1.** The bracket names $\curlywedge$ elimination and then one other rule. A step can use a part of a
conjunction that an earlier step has proved. The bracket cites the earlier step, and names $\curlywedge$ elimination
and then the rule that uses the part. In place of the other rule, there can also be [equality], a *given*, a
definition or a fact. The conjunction can also be a supposition, a case or a choice, and parts of several
conjunctions can be used. An example with a supposition:

1. Suppose that $X$ is $Y,$ and $L$ is $M.$
2. $X :: L$ is $Y :: L$ [by $\curlywedge$ elimination on the supposition 1, then equality].

The other three exceptions are about statements on every or some number, sign or tuple. Such a statement contains a
condition, namely that something is a number, a sign or a tuple (§1.1.1.2). The rule for this condition is used in
the same step, and is not named. The same holds for other conditions of this kind, as in *every component of* $L$ and
*some object of the kind* $K.$

**Exception 2.** The rule $\bigwedge$ elimination includes $\Rightarrow$ elimination. What is put in must be a
number, a sign or a tuple, as the statement requires. An example with numbers:

1. For every number $k,$ $k\texttt{+1}$ is a number [N1].
2. $2\texttt{+1}$ is a number [by $\bigwedge$ elimination, with $2$ for $k,$ from above].

**Exception 3.** The rule $\bigwedge$ introduction includes $\Rightarrow$ introduction. An example with tuples:

1. Let $L$ be any tuple.
2. $0 :: L$ is a tuple [T1].
3. For every tuple $L,$ $0 :: L$ is a tuple [by $\bigwedge$ introduction, from above, announced in 1].

Step 2 proves the statement for $L.$ Step 1 announced that $L$ can be any tuple. So the statement holds for every
tuple.

**Exception 4.** The rule $\bigvee$ introduction includes $\curlywedge$ introduction. An example with signs:

1. $\lambda$ is not $\Pi$ [S3].
2. For some sign $X,$ $X$ is not $\Pi$ [by $\bigvee$ introduction, with $\lambda$ for $X,$ from above].

### 1.1.3 First consequences

This subsection has eight parts: *The forms of numbers* (§1.1.3.1), *The forms of tuples* (§1.1.3.2), *When two
tuples are the same* (§1.1.3.3), *Defining conditions* (§1.1.3.4), *Components* (§1.1.3.5), *Joined tuples and
tuples of pairs* (§1.1.3.6), *What can be determined* (§1.1.3.7), and *Negations* (§1.1.3.8).

The facts C1 to C16 are proved from what is *given*, and are cited by these labels. $W,$ $X,$ $Y$ and $Z$ stand for
any numbers, signs and tuples, and $L$ and $M$ for any tuples. So $\bigwedge L$ means *for every tuple* $L,$ and
$\bigwedge k$ means *for every number* $k$ (§1.1.1.2). Universal quantifiers are often omitted (§1.1.1.4). For
example, C1 is meant for every number $k.$

$H(X)$ and $P(X)$ stand for statements about $X.$ In C4, C8, C10, C11 and C15, they can be any such statements. In the
other facts, $H(X)$ is one particular statement, and the proof says at the beginning which one. If C8 is cited, the
bracket says what $P(X)$ is.

#### 1.1.3.1 The forms of numbers

**C1 (the forms of numbers).** $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}.$

*Proof.* By N2, where $H(k)$ is: $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}.$

1. *Base.*
   1. $0 \doteq 0$ [equality], so $H(0)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $k$ be any number.
   2. Suppose that $H(k)$ (the induction hypothesis, which is not needed).
   3. $k\texttt{+1} \doteq k\texttt{+1}$ [equality], so $\bigvee l\ k\texttt{+1} \doteq l\texttt{+1}$ [by $\bigvee$ introduction, with $k$ for $l$], so $H(k\texttt{+1})$ [by $\curlyvee$ introduction].
   4. $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   5. $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge k\ H(k)$ [N2, from 1.1 and 2.5]. ∎

**C2 (zero and the other numbers).** $k\texttt{+1} \mathrel{\sim\doteq} 0.$

*Proof.* Let $D$ be defined by N3: $D(0) \doteq 0,$ and $D(k\texttt{+1}) \doteq \varepsilon.$

1. Let $k$ be any number.
2. Suppose that $k\texttt{+1} \doteq 0.$
3. $D(k\texttt{+1}) \doteq D(0)$ [equality, from the supposition 2].
4. $D(k\texttt{+1}) \doteq \varepsilon$ [definition of $D$].
5. $D(0) \doteq 0$ [definition of $D$].
6. $\varepsilon \doteq 0$ [equality, from 3, 4 and 5].
7. $\varepsilon$ is a tuple [T1].
8. $\varepsilon \text{ is a tuple} \Rightarrow \sim\negthinspace (\varepsilon \text{ is a number})$ [G1].
9. $\sim\negthinspace (\varepsilon \text{ is a number})$ [by $\Rightarrow$ elimination, from 8 and 7].
10. $0$ is a number [N1].
11. $\varepsilon$ is a number [equality, from 6 and 10].
12. $\sharp$ [by $\Rightarrow$ elimination, from 9 and 11].
13. $k\texttt{+1} \mathrel{\sim\doteq} 0$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
14. $\bigwedge k\ k\texttt{+1} \mathrel{\sim\doteq} 0$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C3 (the number before).** $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k.$

*Proof.* Let $D$ be defined by N3: $D(0) \doteq 0,$ and $D(k\texttt{+1}) \doteq k.$

1. Let $j$ and $k$ be any numbers.
2. Suppose that $j\texttt{+1} \doteq k\texttt{+1}.$
3. $D(j\texttt{+1}) \doteq D(k\texttt{+1})$ [equality, from the supposition 2].
4. $D(j\texttt{+1}) \doteq j$ [definition of $D$].
5. $D(k\texttt{+1}) \doteq k$ [definition of $D$].
6. $j \doteq k$ [equality, from 3, 4 and 5].
7. $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. $\bigwedge j\ \bigwedge k\ (j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k)$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

#### 1.1.3.2 The forms of tuples

**C4 (simple induction on tuples).**
$H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge L\ H(L).$

*Proof.* By T2, where $H(L)$ is the same statement as in C4.

1. Suppose that $H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)).$
2. *The empty tuple.*
   1. $H(\varepsilon)$ [by $\curlywedge$ elimination, from the supposition 1].
3. *First components that are not tuples.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L).$
   3. $H(L) \Rightarrow H(X :: L)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination].
   4. $H(L)$ [by $\curlywedge$ elimination, from the supposition 3.2].
   5. $H(X :: L)$ [by $\Rightarrow$ elimination, from 3.3 and 3.4].
   6. $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   7. $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. *First components that are tuples.*
   1. Let $M$ and $L$ be any tuples.
   2. Suppose that $H(M) \curlywedge H(L).$
   3. $H(L) \Rightarrow H(M :: L)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $M$ for $X$].
   4. $H(L)$ [by $\curlywedge$ elimination, from the supposition 4.2].
   5. $H(M :: L)$ [by $\Rightarrow$ elimination, from 4.3 and 4.4].
   6. $H(M) \curlywedge H(L) \Rightarrow H(M :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2].
   7. $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [by $\bigwedge$ introduction, from above, announced in 4.1].
5. $\bigwedge L\ H(L)$ [T2, from 2.1, 3.7 and 4.7].
6. $H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge L\ H(L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C5 (the forms of tuples).** $M \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ M \doteq X :: L.$

*Proof.* By C4, where $H(M)$ is: $M \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ M \doteq X :: L.$

1. *Base.*
   1. $\varepsilon \doteq \varepsilon$ [equality], so $H(\varepsilon)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $Y$ be anything and $M$ any tuple.
   2. Suppose that $H(M)$ (the induction hypothesis, which is not needed).
   3. $Y :: M \doteq Y :: M$ [equality], so $\bigvee X\ \bigvee L\ Y :: M \doteq X :: L$ [by $\bigvee$ introduction, twice, with $Y$ for $X$ and $M$ for $L$], so $H(Y :: M)$ [by $\curlyvee$ introduction].
   4. $H(M) \Rightarrow H(Y :: M)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   5. $\bigwedge Y\ \bigwedge M\ (H(M) \Rightarrow H(Y :: M))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge M\ H(M)$ [C4, from 1.1 and 2.5]. ∎

**C6 (empty and other tuples).** $X :: L \mathrel{\sim\doteq} \varepsilon.$

*Proof.* Let $D$ be defined by T3: $D(\varepsilon) \doteq 0,$ and $D(X :: L) \doteq 1.$

1. Let $X$ be anything and $L$ any tuple.
2. Suppose that $X :: L \doteq \varepsilon.$
3. $D(X :: L) \doteq D(\varepsilon)$ [equality, from the supposition 2].
4. $D(X :: L) \doteq 1$ [definition of $D$].
5. $D(\varepsilon) \doteq 0$ [definition of $D$].
6. $1 \doteq 0$ [equality, from 3, 4 and 5].
7. $1 \mathrel{\sim\doteq} 0$ [C2, with $0$ for $k,$ because $1 \doteq 0\texttt{+1}$].
8. $\sharp$ [by $\Rightarrow$ elimination, from 7 and 6].
9. $X :: L \mathrel{\sim\doteq} \varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $\bigwedge X\ \bigwedge L\ X :: L \mathrel{\sim\doteq} \varepsilon$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**Remark (why nothing is *given* about difference).** That $k\texttt{+1} \mathrel{\sim\doteq} 0,$ and that
$X :: L \mathrel{\sim\doteq} \varepsilon,$ need not be *given*, because it has been proved [C2, C6]. Recursion alone
does not show that any two things are different. The proofs need two things that are known to be different. In the
proof of C2, these are $\varepsilon$ and $0.$ They are different by G1, because one is a tuple, and the other is a
number. In the proof of C6, they are $1$ and $0,$ which are different by C2.

C6 can also be proved without C2, by using $\varepsilon$ and $0$ again, with $D(X :: L) \doteq \varepsilon$ in place of
$D(X :: L) \doteq 1.$ Then the proof contains the steps 7 to 12 of the proof of C2, which lead from
$\varepsilon \doteq 0$ to $\sharp.$ With $1$ and $0,$ the citation of C2 takes the place of these steps, and the proof
is shorter. The proof of C2 cannot use $1$ and $0,$ because $1 \doteq 0\texttt{+1}.$ That $1$ and $0$ are different is
itself a case of C2.

#### 1.1.3.3 When two tuples are the same

**C7 (when two tuples are the same).**

1. $X :: L \doteq Y :: M \Leftrightarrow X \doteq Y \curlywedge L \doteq M.$
2. $(X, Y) \doteq (X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'.$
3. $(X, Y, Z) \doteq (X', Y', Z') \Rightarrow X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'.$

*Proof of part 1.* Let $D$ and $E$ be defined by T3: $D(\varepsilon) \doteq 0,$ $E(\varepsilon) \doteq 0,$
$D(X :: L) \doteq X,$ and $E(X :: L) \doteq L.$

1. Let $X$ and $Y$ be anything, and $L$ and $M$ any tuples.
2. *From left to right.*
   1. Suppose that $X :: L \doteq Y :: M.$
   2. $D(X :: L) \doteq D(Y :: M)$ [equality, from the supposition 2.1].
   3. $D(X :: L) \doteq X$ [definition of $D$].
   4. $D(Y :: M) \doteq Y$ [definition of $D$].
   5. $X \doteq Y$ [equality, from 2.2, 2.3 and 2.4].
   6. $E(X :: L) \doteq E(Y :: M)$ [equality, from the supposition 2.1].
   7. $E(X :: L) \doteq L$ [definition of $E$].
   8. $E(Y :: M) \doteq M$ [definition of $E$].
   9. $L \doteq M$ [equality, from 2.6, 2.7 and 2.8].
   10. $X \doteq Y \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from 2.5 and 2.9].
   11. $X :: L \doteq Y :: M \Rightarrow X \doteq Y \curlywedge L \doteq M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $X \doteq Y \curlywedge L \doteq M.$
   2. $X :: L \doteq Y :: M$ [by $\curlywedge$ elimination on the supposition 3.1, then equality].
   3. $X \doteq Y \curlywedge L \doteq M \Rightarrow X :: L \doteq Y :: M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $X :: L \doteq Y :: M \Leftrightarrow X \doteq Y \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from 2.11 and 3.3].
5. This holds for all $X,$ $Y,$ $L$ and $M$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $X,$ $Y,$ $X'$ and $Y'$ be anything.
2. Suppose that $(X, Y) \doteq (X', Y').$
3. $X \doteq X' \curlywedge (Y) \doteq (Y')$ [part 1, from left to right, from the supposition 2, because $(X, Y) \doteq X :: (Y)$].
4. $Y \doteq Y' \curlywedge \varepsilon \doteq \varepsilon$ [by $\curlywedge$ elimination on 3, then part 1, from left to right, because $(Y) \doteq Y :: \varepsilon$].
5. $Y \doteq Y'$ [by $\curlywedge$ elimination, from above].
6. $X \doteq X' \curlywedge Y \doteq Y'$ [by $\curlywedge$ elimination on 3, then $\curlywedge$ introduction, from 5].
7. $(X, Y) \doteq (X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. This holds for all $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ be anything.
2. Suppose that $(X, Y, Z) \doteq (X', Y', Z').$
3. $X \doteq X' \curlywedge (Y, Z) \doteq (Y', Z')$ [part 1, from left to right, from the supposition 2, because $(X, Y, Z) \doteq X :: (Y, Z)$].
4. $Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\curlywedge$ elimination on 3, then part 2].
5. $X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\curlywedge$ elimination on 3, then $\curlywedge$ introduction, from 4].
6. $(X, Y, Z) \doteq (X', Y', Z') \Rightarrow X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
7. This holds for all $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**Example.** $((0, \lambda), 0) \mathrel{\sim\doteq} (0, \lambda, 0).$

*Proof.*

1. Suppose that $((0, \lambda), 0) \doteq (0, \lambda, 0).$
2. $(0, \lambda) \doteq 0 \curlywedge (0) \doteq (\lambda, 0)$ [C7, part 1, from left to right, from the supposition 1].
3. $(0, \lambda) \doteq 0$ [by $\curlywedge$ elimination, from above].
4. $(0, \lambda)$ is a tuple [T1].
5. $(0, \lambda) \text{ is a tuple} \Rightarrow \sim\negthinspace ((0, \lambda) \text{ is a number})$ [G1].
6. $\sim\negthinspace ((0, \lambda) \text{ is a number})$ [by $\Rightarrow$ elimination, from 5 and 4].
7. $0$ is a number [N1].
8. $(0, \lambda)$ is a number [equality, from 3 and 7].
9. $\sharp$ [by $\Rightarrow$ elimination, from 6 and 8].
10. $((0, \lambda), 0) \mathrel{\sim\doteq} (0, \lambda, 0)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C8 (when two things are different).**

1. $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X.$
2. $P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y.$
3. $L \mathrel{\sim\doteq} 0.$

*Proof of part 1.*

1. Let $X$ and $Y$ be anything.
2. Suppose that $X \mathrel{\sim\doteq} Y.$
3. Suppose that $Y \doteq X.$
4. $X \doteq Y$ [equality, from the supposition 3].
5. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and 4].
6. $Y \mathrel{\sim\doteq} X$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
7. $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. $\bigwedge X\ \bigwedge Y\ (X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X)$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $X$ and $Y$ be anything.
2. Suppose that $P(X) \curlywedge \sim\negthinspace P(Y).$
3. Suppose that $X \doteq Y.$
4. $P(Y)$ [by $\curlywedge$ elimination on the supposition 2, then equality, from the supposition 3].
5. $\sharp$ [by $\curlywedge$ elimination on the supposition 2, then $\Rightarrow$ elimination, from 4].
6. $X \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
7. $P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. $\bigwedge X\ \bigwedge Y\ (P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y)$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $L$ be any tuple.
2. $0$ is a number [N1].
3. $0 \text{ is a number} \Rightarrow \sim\negthinspace (0 \text{ is a tuple})$ [G1].
4. $\sim\negthinspace (0 \text{ is a tuple})$ [by $\Rightarrow$ elimination, from 3 and 2].
5. $L \mathrel{\sim\doteq} 0$ [part 2, where $P(X)$ is: $X$ is a tuple, from 1 and 4].
6. $\bigwedge L\ L \mathrel{\sim\doteq} 0$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C9 (same or not the same).** $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y.$

The proof has four parts, where $H(X)$ is: $\bigwedge Y\ (X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y)$:

1. $\bigwedge j\ \bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$
2. $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X).$
3. $H(X) \curlywedge H(L) \Rightarrow H(X :: L).$
4. $\bigwedge X\ H(X).$

*Proof of part 1.* By N2, where $H'(j)$ is: $\bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$

1. *Base.*
   1. Let $k$ be any number.
   2. $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].
   3. Case: $k \doteq 0.$
      1. $0 \doteq k$ [equality, from the case 1.3], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
   4. Case: $\bigvee l\ k \doteq l\texttt{+1}.$
      1. Take $l$ such that $k \doteq l\texttt{+1}.$
      2. $l\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $k \mathrel{\sim\doteq} 0$ [equality, with the choice in 1.4.1], so $0 \mathrel{\sim\doteq} k$ [C8, part 1], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
      3. $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 1.4, which discharges the choice in 1.4.1, from above. The letter $l$ is not free in this statement].
   5. $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 1.2. Both cases end with this statement: 1.3.1 and 1.4.3].
   6. $H'(0)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $j$ be any number.
   2. Suppose that $H'(j)$ (the induction hypothesis).
   3. Let $k$ be any number.
   4. $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}$ [C1].
   5. Case: $k \doteq 0.$
      1. $j\texttt{+1} \mathrel{\sim\doteq} 0$ [C2], so $j\texttt{+1} \mathrel{\sim\doteq} k$ [equality, with the case 2.5], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
   6. Case: $\bigvee l\ k \doteq l\texttt{+1}.$
      1. Take $l$ such that $k \doteq l\texttt{+1}.$
      2. $j \doteq l \curlyvee j \mathrel{\sim\doteq} l$ [by $\bigwedge$ elimination, with $l$ for $k,$ from the supposition 2.2].
      3. Case: $j \doteq l.$
         1. $j\texttt{+1} \doteq k$ [equality, from the case 2.6.3 and the choice in 2.6.1], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
      4. Case: $j \mathrel{\sim\doteq} l.$
         1. Suppose that $j\texttt{+1} \doteq k.$
         2. $j\texttt{+1} \doteq l\texttt{+1}$ [equality, from the supposition 2.6.4.1 and the choice in 2.6.1].
         3. $j \doteq l$ [C3, from above].
         4. $\sharp$ [by $\Rightarrow$ elimination, from the case 2.6.4 and 2.6.4.3].
         5. $j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.6.4.1].
         6. $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction, from above].
      5. $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 2.6.2. Both cases end with this statement: 2.6.3.1 and 2.6.4.6].
      6. $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\bigvee$ elimination on the case 2.6, which discharges the choice in 2.6.1, from above. The letter $l$ is not free in this statement].
   7. $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ elimination on 2.4. Both cases end with this statement: 2.5.1 and 2.6.6].
   8. $H'(j\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   9. $H'(j) \Rightarrow H'(j\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   10. $\bigwedge j\ (H'(j) \Rightarrow H'(j\texttt{+1}))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge j\ H'(j)$ [N2, from 1.6 and 2.10]. ∎

*Proof of part 2.*

1. Let $X$ be anything.
2. Suppose that $\sim\negthinspace (X \text{ is a tuple}).$
3. Let $Y$ be anything.
4. $X \text{ is a number} \curlyvee X \text{ is a sign}$ [G1, from the supposition 2].
5. Case: $X$ is a number.
   1. $Y \text{ is a number} \curlyvee \sim\negthinspace (Y \text{ is a number})$ [G1].
   2. Case: $Y$ is a number.
      1. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [part 1, from the case 5 and the case 5.2].
   3. Case: $\sim\negthinspace (Y \text{ is a number}).$
      1. $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a number, from the case 5 and the case 5.3].
      2. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
   4. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 5.1. Both cases end with this statement: 5.2.1 and 5.3.2].
6. Case: $X$ is a sign.
   1. $Y \text{ is a sign} \curlyvee \sim\negthinspace (Y \text{ is a sign})$ [G1].
   2. Case: $Y$ is a sign.
      1. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [S1, from the case 6 and the case 6.2].
   3. Case: $\sim\negthinspace (Y \text{ is a sign}).$
      1. $X \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from the case 6 and the case 6.3].
      2. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
   4. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 6.1. Both cases end with this statement: 6.2.1 and 6.3.2].
7. $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.4 and 6.4].
8. $H(X)$ [by $\bigwedge$ introduction, from above, announced in 3].
9. $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $\bigwedge X\ (\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X))$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $X$ be anything and $L$ any tuple.
2. Suppose that $H(X) \curlywedge H(L).$
3. Let $Y$ be anything.
4. $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].
5. Case: $Y$ is a tuple.
   1. $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 5].
   2. Case: $Y \doteq \varepsilon.$
      1. $X :: L \mathrel{\sim\doteq} \varepsilon$ [C6], so $X :: L \mathrel{\sim\doteq} Y$ [equality, with the case 5.2], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
   3. Case: $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
      1. Take $Z$ and $M$ such that $Y \doteq Z :: M.$
      2. $X :: L \doteq Z :: M \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [C7, part 1], so $X :: L \doteq Y \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [equality, with the choice in 5.3.1].
      3. $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, with $Z$ for $Y$].
      4. $L \doteq M \curlyvee L \mathrel{\sim\doteq} M$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, with $M$ for $Y$].
      5. Case: $X \doteq Z.$
         1. Case: $L \doteq M.$
            1. $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from the case 5.3.5 and the case 5.3.5.1].
            2. $X :: L \doteq Y$ [by $\curlywedge$ elimination on 5.3.2, then $\Rightarrow$ elimination, from 5.3.5.1.1].
            3. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
         2. Case: $L \mathrel{\sim\doteq} M.$
            1. Suppose that $X :: L \doteq Y.$
            2. $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 5.3.2, then $\Rightarrow$ elimination, from the supposition 5.3.5.2.1].
            3. $L \doteq M$ [by $\curlywedge$ elimination, from above].
            4. $\sharp$ [by $\Rightarrow$ elimination, from the case 5.3.5.2 and 5.3.5.2.3].
            5. $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.3.5.2.1].
            6. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
         3. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 5.3.4. Both cases end with this statement: 5.3.5.1.3 and 5.3.5.2.6].
      6. Case: $X \mathrel{\sim\doteq} Z.$
         1. Suppose that $X :: L \doteq Y.$
         2. $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on 5.3.2, then $\Rightarrow$ elimination, from the supposition 5.3.6.1].
         3. $X \doteq Z$ [by $\curlywedge$ elimination, from above].
         4. $\sharp$ [by $\Rightarrow$ elimination, from the case 5.3.6 and 5.3.6.3].
         5. $X :: L \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.3.6.1].
         6. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction, from above].
      7. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 5.3.3. Both cases end with this statement: 5.3.5.3 and 5.3.6.6].
      8. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 5.3, twice, which discharges the choice in 5.3.1, from above. The letters $Z$ and $M$ are not free in this statement].
   4. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 5.1. Both cases end with this statement: 5.2.1 and 5.3.8].
6. Case: $\sim\negthinspace (Y \text{ is a tuple}).$
   1. $X :: L$ is a tuple [T1], so $X :: L \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 6], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
7. $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.4 and 6.1].
8. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3].
9. $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 4.*

1. *The empty tuple.*
   1. Let $Y$ be anything.
   2. $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].
   3. Case: $Y$ is a tuple.
      1. $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C5, from the case 1.3].
      2. Case: $Y \doteq \varepsilon.$
         1. $\varepsilon \doteq Y$ [equality, from the case 1.3.2], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
      3. Case: $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
         1. Take $Z$ and $M$ such that $Y \doteq Z :: M.$
         2. $Z :: M \mathrel{\sim\doteq} \varepsilon$ [C6], so $Y \mathrel{\sim\doteq} \varepsilon$ [equality, with the choice in 1.3.3.1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 1], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
         3. $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 1.3.3, twice, which discharges the choice in 1.3.3.1, from above. The letters $Z$ and $M$ are not free in this statement].
      4. $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1.3.1. Both cases end with this statement: 1.3.2.1 and 1.3.3.3].
   4. Case: $\sim\negthinspace (Y \text{ is a tuple}).$
      1. $\varepsilon$ is a tuple [T1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C8, part 2, where $P(X)$ is: $X$ is a tuple, with the case 1.4], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
   5. $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1.2. Both cases end with this statement: 1.3.4 and 1.4.1].
   6. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *First components that are not tuples.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L).$
   3. $H(X)$ [by $\curlywedge$ elimination on the supposition 2.2, then part 2].
   4. $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 2.2, then part 3, from 2.3].
   5. $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   6. $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [part 3, with $M$ for $X$].
4. $\bigwedge L\ H(L)$ [T2, from 1.6, 2.6 and 3].
5. Let $X$ be anything.
6. $X \text{ is a tuple} \curlyvee \sim\negthinspace (X \text{ is a tuple})$ [G1].
7. Case: $X$ is a tuple.
   1. $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 4 and the case 7].
8. Case: $\sim\negthinspace (X \text{ is a tuple}).$
   1. $H(X)$ [part 2, from the case 8].
9. $H(X)$ [by $\curlyvee$ elimination on 6. Both cases end with this statement: 7.1 and 8.1].
10. $\bigwedge X\ H(X)$ [by $\bigwedge$ introduction, from above, announced in 5]. ∎

#### 1.1.3.4 Defining conditions

N3 and T3 define numbers, signs and tuples. That a number is even, for example, is none of these, but a
condition. A condition is defined by means of a number, which is $1$ if the condition holds, and $0$ if it does not.

**Example.** Let $D$ be defined by N3: $D(0)$ is $1.$ $D(k\texttt{+1})$ is $0$ if $D(k)$ is $1,$ and it is $1$
if $D(k)$ is not $1.$ That $k$ is even means that $D(k)$ is $1.$ So $0$ is even, $1$ is not even, and $2$ is
even.

When a condition is defined by recursion, this is what is meant, also where $1$ and $0$ are not mentioned. The
definition then says when the condition holds in each case of the recursion. It must be possible to determine
whether this is so. Otherwise, it would not be fixed whether the number is $1$ or $0.$ Which conditions can be
determined is shown in §1.1.3.7.

#### 1.1.3.5 Components

That $Y$ is a ***component*** of a tuple is a condition, which is defined by recursion [T3]:

- $\varepsilon$ has no components.
- $Y$ is a component of $X :: L$ if $Y$ is $X,$ or if $Y$ is a component of $L.$ It can be determined whether $Y$ is $X$ [C9].

C6 and C7 say exactly when two tuples are the same: they must have the same components in the same order.

**C10 (every component and some component).**

1. $P(X)$ for every component $X$ of $\varepsilon.$
2. $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L.$
3. It is not true that $P(X)$ for some component $X$ of $\varepsilon.$
4. $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L.$
5. It is not true that $P(X)$ for some component $X$ of $L$ if and only if $\sim\negthinspace P(X)$ for every component $X$ of $L.$

*Proof of part 1.*

1. Let $X$ be anything.
2. Suppose that $X$ is a component of $\varepsilon.$
3. $X$ is not a component of $\varepsilon$ [definition of *component*].
4. $\sharp$ [by $\Rightarrow$ elimination, from 3 (definitional) and the supposition 2].
5. $P(X)$ [by $\sharp$ elimination, from above].
6. If $X$ is a component of $\varepsilon,$ then $P(X)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
7. $P(X)$ for every component $X$ of $\varepsilon$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $Y$ be anything and $L$ any tuple.
2. *From left to right.*
   1. Suppose that $P(X)$ for every component $X$ of $Y :: L.$
   2. $Y$ is a component of $Y :: L$ [definition of *component*].
   3. $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition 2.1 and 2.2].
   4. Let $X$ be any component of $L.$
   5. $X$ is a component of $Y :: L$ [definition of *component*, from above].
   6. $P(X)$ [by $\bigwedge$ elimination, from the supposition 2.1 and 2.5].
   7. $P(X)$ for every component $X$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.4].
   8. $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 2.3 and 2.7].
   9. If the supposition 2.1 is true, then 2.8 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $P(Y),$ and $P(X)$ for every component $X$ of $L.$
   2. Let $X$ be any component of $Y :: L.$
   3. $X$ is $Y,$ or $X$ is a component of $L$ [definition of *component*, from above].
   4. Case: $X$ is $Y.$
      1. $P(X)$ [by $\curlywedge$ elimination on the supposition 3.1, then equality, from the case 3.4].
   5. Case: $X$ is a component of $L.$
      1. $P(X)$ [by $\curlywedge$ elimination on the supposition 3.1, then $\bigwedge$ elimination, from the case 3.5].
   6. $P(X)$ [by $\curlyvee$ elimination on 3.3. Both cases end with this statement: 3.4.1 and 3.5.1].
   7. $P(X)$ for every component $X$ of $Y :: L$ [by $\bigwedge$ introduction, from above, announced in 3.2].
   8. If the supposition 3.1 is true, then 3.7 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 2.9 and 3.8].
5. This holds for every $Y$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Suppose that $P(X)$ for some component $X$ of $\varepsilon.$
2. Take a component $X$ of $\varepsilon$ such that $P(X).$
3. $X$ is not a component of $\varepsilon$ [definition of *component*].
4. $\sharp$ [by $\curlywedge$ elimination on the choice in 2, then $\Rightarrow$ elimination, from 3 (definitional)].
5. $\sharp$ [by $\bigvee$ elimination on the supposition 1, which discharges the choice in 2, from above. The letter $X$ is not free in this statement].
6. It is not true that $P(X)$ for some component $X$ of $\varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 4.*

1. Let $Y$ be anything and $L$ any tuple.
2. *From left to right.*
   1. Suppose that $P(X)$ for some component $X$ of $Y :: L.$
   2. Take a component $X$ of $Y :: L$ such that $P(X).$
   3. $X$ is $Y,$ or $X$ is a component of $L$ [by $\curlywedge$ elimination on the choice in 2.2, then definition of *component*].
   4. Case: $X$ is $Y.$
      1. $P(Y)$ [by $\curlywedge$ elimination on the choice in 2.2, then equality, from the case 2.4].
      2. $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ introduction, from above].
   5. Case: $X$ is a component of $L.$
      1. $P(X)$ for some component $X$ of $L$ [by $\curlywedge$ elimination on the choice in 2.2, then $\bigvee$ introduction, from the case 2.5].
      2. $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ introduction, from above].
   6. $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ elimination on 2.3. Both cases end with this statement: 2.4.2 and 2.5.2].
   7. $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\bigvee$ elimination on the supposition 2.1, which discharges the choice in 2.2, from above. The letter $X$ is not free in this statement].
   8. If the supposition 2.1 is true, then 2.7 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $P(Y),$ or $P(X)$ for some component $X$ of $L.$
   2. Case: $P(Y).$
      1. $Y$ is a component of $Y :: L$ [definition of *component*].
      2. $P(X)$ for some component $X$ of $Y :: L$ [by $\bigvee$ introduction, with $Y$ for $X,$ from the case 3.2 and 3.2.1].
   3. Case: $P(X)$ for some component $X$ of $L.$
      1. Take a component $X$ of $L$ such that $P(X).$
      2. $X$ is a component of $Y :: L$ [by $\curlywedge$ elimination on the choice in 3.3.1, then definition of *component*].
      3. $P(X)$ for some component $X$ of $Y :: L$ [by $\curlywedge$ elimination on the choice in 3.3.1, then $\bigvee$ introduction, from 3.3.2].
      4. $P(X)$ for some component $X$ of $Y :: L$ [by $\bigvee$ elimination on the case 3.3, which discharges the choice in 3.3.1, from above. The letter $X$ is not free in this statement].
   4. $P(X)$ for some component $X$ of $Y :: L$ [by $\curlyvee$ elimination on the supposition 3.1. Both cases end with this statement: 3.2.2 and 3.3.4].
   5. If the supposition 3.1 is true, then 3.4 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlywedge$ introduction, from 2.8 and 3.5].
5. This holds for every $Y$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 5.*

1. Let $L$ be any tuple.
2. *From left to right.*
   1. Suppose that it is not true that $P(X)$ for some component $X$ of $L.$
   2. Let $X$ be any component of $L.$
   3. Suppose that $P(X).$
   4. $P(X)$ for some component $X$ of $L$ [by $\bigvee$ introduction, from 2.2 and the supposition 2.3].
   5. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2.1 and 2.4].
   6. $\sim\negthinspace P(X)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   7. $\sim\negthinspace P(X)$ for every component $X$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   8. If the supposition 2.1 is true, then 2.7 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $\sim\negthinspace P(X)$ for every component $X$ of $L.$
   2. Suppose that $P(X)$ for some component $X$ of $L.$
   3. Take a component $X$ of $L$ such that $P(X).$
   4. $\sim\negthinspace P(X)$ [by $\curlywedge$ elimination on the choice in 3.3, then $\bigwedge$ elimination, from the supposition 3.1].
   5. $\sharp$ [by $\curlywedge$ elimination on the choice in 3.3, then $\Rightarrow$ elimination, from 3.4].
   6. $\sharp$ [by $\bigvee$ elimination on the supposition 3.2, which discharges the choice in 3.3, from above. The letter $X$ is not free in this statement].
   7. It is not true that $P(X)$ for some component $X$ of $L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. If the supposition 3.1 is true, then 3.7 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. It is not true that $P(X)$ for some component $X$ of $L$ if and only if $\sim\negthinspace P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 2.8 and 3.8].
5. This holds for every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C11 (induction on components).** Suppose that for every tuple $L,$ if $H(X)$ for every component $X$ of $L$
that is a tuple, then $H(L).$ Then $H(L)$ for every tuple $L.$

*Proof.* Let $H'(L)$ be: $H(X)$ for every component $X$ of $L$ that is a tuple.

1. Suppose that for every tuple $L,$ if $H'(L),$ then $H(L).$
2. *The empty tuple.*
   1. Let $Y$ be any tuple.
   2. Suppose that $Y$ is a component of $\varepsilon.$
   3. $Y$ is not a component of $\varepsilon$ [definition of *component*].
   4. $\sharp$ [by $\Rightarrow$ elimination, from 2.3 (definitional) and the supposition 2.2].
   5. $H(Y)$ [by $\sharp$ elimination, from above].
   6. If $Y$ is a component of $\varepsilon,$ then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   7. $H'(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *First components that are not tuples.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $X$ is not a tuple, and that $H'(L).$
   3. Let $Y$ be any tuple.
   4. Suppose that $Y$ is a component of $X :: L.$
   5. $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 3.4].
   6. Case: $Y$ is $X.$
      1. $Y$ is not a tuple [by $\curlywedge$ elimination on the supposition 3.2, then equality, from the case 3.6].
      2. $\sharp$ [by $\Rightarrow$ elimination, from 3.6.1 (definitional), because $Y$ is a tuple by 3.3].
      3. $H(Y)$ [by $\sharp$ elimination, from above].
   7. Case: $Y$ is a component of $L.$
      1. $H(Y)$ [by $\curlywedge$ elimination on the supposition 3.2, then $\bigwedge$ elimination, from 3.3 and the case 3.7].
   8. $H(Y)$ [by $\curlyvee$ elimination on 3.5. Both cases end with this statement: 3.6.3 and 3.7.1].
   9. If $Y$ is a component of $X :: L,$ then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.4].
   10. $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   11. If $X$ is not a tuple, and $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   12. For every $X$ and every tuple $L,$ if $X$ is not a tuple, and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. *First components that are tuples.*
   1. Let $X$ and $L$ be any tuples.
   2. Suppose that $H'(X)$ and $H'(L).$
   3. If $H'(X),$ then $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from the supposition 1].
   4. $H'(X)$ [by $\curlywedge$ elimination, from the supposition 4.2].
   5. $H(X)$ [by $\Rightarrow$ elimination, from 4.3 and 4.4].
   6. Let $Y$ be any tuple.
   7. Suppose that $Y$ is a component of $X :: L.$
   8. $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 4.7].
   9. Case: $Y$ is $X.$
      1. $H(Y)$ [equality, from 4.5 and the case 4.9].
   10. Case: $Y$ is a component of $L.$
       1. $H(Y)$ [by $\curlywedge$ elimination on the supposition 4.2, then $\bigwedge$ elimination, from 4.6 and the case 4.10].
   11. $H(Y)$ [by $\curlyvee$ elimination on 4.8. Both cases end with this statement: 4.9.1 and 4.10.1].
   12. If $Y$ is a component of $X :: L,$ then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.7].
   13. $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 4.6].
   14. If $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2].
   15. For all tuples $X$ and $L,$ if $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 4.1].
5. $H'(L)$ for every tuple $L$ [T2, from 2.7, 3.12 and 4.15].
6. Let $L$ be any tuple.
7. $H'(L)$ [by $\bigwedge$ elimination, from 5].
8. If $H'(L),$ then $H(L)$ [by $\bigwedge$ elimination, from the supposition 1].
9. $H(L)$ [by $\Rightarrow$ elimination, from 8 and 7].
10. $H(L)$ for every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 6].
11. If the supposition 1 is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C12 (recursion on components).** Suppose that $R(L, M)$ is a number, a sign or a tuple for all tuples $L$ and
$M.$ Then $E(L)$ and $D(L)$ can be defined for every tuple $L$ so that:

1. $E(L)$ is $R(L, D(L)).$
2. $D(\varepsilon)$ is $\varepsilon.$
3. $D(X :: L)$ is $0 :: D(L)$ if $X$ is not a tuple.
4. $D(X :: L)$ is $E(X) :: D(L)$ if $X$ is a tuple.

So for each component $X$ of $L,$ $D(L)$ has the component $E(X)$ if $X$ is a tuple, and $0$ if it is not.
$E(L)$ is defined from $L$ and $D(L).$ We then say that $E$ is defined by ***recursion on components***. $E,$
$D$ and $R$ can also have a second argument, as in T3.

Often, $E$ is needed only for certain tuples, for example for terms. For everything else, also for numbers and
signs, $E$ is then $0,$ which is not mentioned each time.

*Proof.* Let $D$ be defined by T3: $D(\varepsilon)$ is $\varepsilon.$ $D(X :: L)$ is $0 :: D(L)$ if $X$ is not a
tuple, and $R(X, D(X)) :: D(L)$ if $X$ is a tuple. Let $E(L)$ be $R(L, D(L)).$

1. $E(L)$ is $R(L, D(L))$ for every tuple $L$ [definition of $E$].
2. $D(\varepsilon)$ is $\varepsilon$ [definition of $D$].
3. $D(X :: L)$ is $0 :: D(L)$ for every $X$ that is not a tuple, and every tuple $L$ [definition of $D$].
4. Let $X$ and $L$ be any tuples.
5. $D(X :: L)$ is $R(X, D(X)) :: D(L)$ [definition of $D$], so $D(X :: L)$ is $E(X) :: D(L)$ [definition of $E$].
6. $D(X :: L)$ is $E(X) :: D(L)$ for all tuples $X$ and $L$ [by $\bigwedge$ introduction, from above, announced in 4]. ∎

**C13 (component by component).** Let $D(X)$ and $E(X)$ be defined for every $X.$ $\bar D(L)$ is the tuple with
$D(Z)$ in place of each component $Z$ of $L.$ It is defined by T3: $\bar D(\varepsilon)$ is $\varepsilon,$ and
$\bar D(X :: L)$ is $D(X) :: \bar D(L).$ The same holds for $\bar E.$

1. If $D(Z)$ is $E(Z)$ for every component $Z$ of $L,$ then $\bar D(L)$ is $\bar E(L).$
2. If $D(Z)$ is $Z$ for every component $Z$ of $L,$ then $\bar D(L)$ is $L.$
3. If $E(D(Z))$ is $Z$ for every component $Z$ of $L,$ then $\bar E(\bar D(L))$ is $L.$
4. If $Y$ is a component of $\bar D(L),$ then $Y$ is $D(Z)$ for some component $Z$ of $L.$

*Proof of part 1.* By C4, where $H(L)$ is the statement of part 1 for $L.$

1. *Base.*
   1. $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].
   2. $\bar E(\varepsilon)$ is $\varepsilon$ [definition of $\bar E$].
   3. $\bar D(\varepsilon)$ is $\bar E(\varepsilon)$ [equality, from 1.1 and 1.2].
   4. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Suppose that $D(Z)$ is $E(Z)$ for every component $Z$ of $X :: L.$
   4. $X$ is a component of $X :: L$ [definition of *component*].
   5. $D(X)$ is $E(X)$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 2.3 and 2.4].
   6. Let $Z$ be any component of $L.$
   7. $Z$ is a component of $X :: L$ [definition of *component*, from above].
   8. $D(Z)$ is $E(Z)$ [by $\bigwedge$ elimination, from the supposition 2.3 and 2.7].
   9. $D(Z)$ is $E(Z)$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.6].
   10. $\bar D(L)$ is $\bar E(L)$ [by $\Rightarrow$ elimination, from the supposition 2.2 and 2.9].
   11. $D(X) :: \bar D(L)$ is $E(X) :: \bar E(L)$ [equality, from 2.5 and 2.10].
   12. $\bar D(X :: L)$ is $\bar E(X :: L)$ [definition of $\bar D$ and $\bar E,$ from above].
   13. $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   14. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   15. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.4 and 2.15]. ∎

*Proof of part 2.* By C4, where $H(L)$ is the statement of part 2 for $L.$

1. *Base.*
   1. $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].
   2. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Suppose that $D(Z)$ is $Z$ for every component $Z$ of $X :: L.$
   4. $X$ is a component of $X :: L$ [definition of *component*].
   5. $D(X)$ is $X$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 2.3 and 2.4].
   6. Let $Z$ be any component of $L.$
   7. $Z$ is a component of $X :: L$ [definition of *component*, from above].
   8. $D(Z)$ is $Z$ [by $\bigwedge$ elimination, from the supposition 2.3 and 2.7].
   9. $D(Z)$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.6].
   10. $\bar D(L)$ is $L$ [by $\Rightarrow$ elimination, from the supposition 2.2 and 2.9].
   11. $\bar D(X :: L)$ is $D(X) :: \bar D(L)$ [definition of $\bar D$].
   12. $\bar D(X :: L)$ is $X :: L$ [equality, from 2.5, 2.10 and 2.11].
   13. $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   14. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   15. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.2 and 2.15]. ∎

*Proof of part 3.* By C4, where $H(L)$ is the statement of part 3 for $L.$

1. *Base.*
   1. $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].
   2. $\bar E(\varepsilon)$ is $\varepsilon$ [definition of $\bar E$].
   3. $\bar E(\bar D(\varepsilon))$ is $\varepsilon$ [equality, from 1.1 and 1.2].
   4. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Suppose that $E(D(Z))$ is $Z$ for every component $Z$ of $X :: L.$
   4. $X$ is a component of $X :: L$ [definition of *component*].
   5. $E(D(X))$ is $X$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 2.3 and 2.4].
   6. Let $Z$ be any component of $L.$
   7. $Z$ is a component of $X :: L$ [definition of *component*, from above].
   8. $E(D(Z))$ is $Z$ [by $\bigwedge$ elimination, from the supposition 2.3 and 2.7].
   9. $E(D(Z))$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.6].
   10. $\bar E(\bar D(L))$ is $L$ [by $\Rightarrow$ elimination, from the supposition 2.2 and 2.9].
   11. $\bar D(X :: L)$ is $D(X) :: \bar D(L)$ [definition of $\bar D$].
   12. $\bar E(D(X) :: \bar D(L))$ is $E(D(X)) :: \bar E(\bar D(L))$ [definition of $\bar E$].
   13. $\bar E(\bar D(X :: L))$ is $X :: L$ [equality, from 2.5, 2.10, 2.11 and 2.12].
   14. $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   15. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   16. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.4 and 2.16]. ∎

*Proof of part 4.* By C4, where $H(L)$ is: every component $Y$ of $\bar D(L)$ is $D(Z)$ for some component $Z$
of $L.$

1. *Base.*
   1. Let $Y$ be anything.
   2. Suppose that $Y$ is a component of $\bar D(\varepsilon).$
   3. $Y$ is a component of $\varepsilon$ [definition of $\bar D,$ from the supposition 1.2].
   4. $Y$ is not a component of $\varepsilon$ [definition of *component*].
   5. $\sharp$ [by $\Rightarrow$ elimination, from 1.4 (definitional) and 1.3].
   6. $Y$ is $D(Z)$ for some component $Z$ of $\varepsilon$ [by $\sharp$ elimination, from above].
   7. If $Y$ is a component of $\bar D(\varepsilon),$ then $Y$ is $D(Z)$ for some component $Z$ of $\varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   8. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $Y$ be anything.
   4. Suppose that $Y$ is a component of $\bar D(X :: L).$
   5. $Y$ is a component of $D(X) :: \bar D(L)$ [definition of $\bar D,$ from the supposition 2.4].
   6. $Y$ is $D(X),$ or $Y$ is a component of $\bar D(L)$ [definition of *component*, from above].
   7. Case: $Y$ is $D(X).$
      1. $X$ is a component of $X :: L$ [definition of *component*].
      2. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ introduction, with $X$ for $Z,$ from the case 2.7 and 2.7.1].
   8. Case: $Y$ is a component of $\bar D(L).$
      1. $Y$ is $D(Z)$ for some component $Z$ of $L$ [by $\bigwedge$ elimination, from the supposition 2.2 and the case 2.8].
      2. Take a component $Z$ of $L$ such that $Y$ is $D(Z).$
      3. $Z$ is a component of $X :: L$ [by $\curlywedge$ elimination on the choice in 2.8.2, then definition of *component*].
      4. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\curlywedge$ elimination on the choice in 2.8.2, then $\bigvee$ introduction, from 2.8.3].
      5. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ elimination on 2.8.1, which discharges the choice in 2.8.2, from above. The letter $Z$ is not free in this statement].
   9. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\curlyvee$ elimination on 2.6. Both cases end with this statement: 2.7.2 and 2.8.5].
   10. If $Y$ is a component of $\bar D(X :: L),$ then $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.4].
   11. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   12. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.8 and 2.13]. ∎

#### 1.1.3.6 Joined tuples and tuples of pairs

**Joining tuples.** $L \frown M$ is the tuple with the components of $L,$ followed by those of $M.$ It is
defined by T3: $\varepsilon \frown M$ is $M,$ and $(X :: L) \frown M$ is $X :: (L \frown M).$

**Tuples of pairs.** A ***tuple of pairs*** is a tuple of which every component is a pair.

**First and second components.** The first component of $Z :: L$ is $Z$ (§1.1.1). The ***second component*** of
$Z :: L$ is the first component of $L.$ So the first and the second component of a pair $(Z, Y)$ are $Z$ and $Y.$ A
definition by recursion needs a value in every case. So we let the first component of $\varepsilon$ and of
everything that is not a tuple be $0,$ and likewise the second component. These values are never used.

**The first pair for** $X.$ Let $\sigma$ be a tuple of pairs. We define $\mathrm{lookup}(X, \sigma).$ It is the first of
the pairs in $\sigma$ whose first component is $X,$ or $0$ if there is no such pair. The definition uses T3, and has
a value for every tuple $\sigma$:

- $\mathrm{lookup}(X, \varepsilon)$ is $0.$
- $\mathrm{lookup}(X, W :: \sigma)$ is $W$ if the first component of $W$ is $X.$ Otherwise, it is $\mathrm{lookup}(X, \sigma).$ It can be determined which of these is the case [C9].

If $\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ then $(X, Y)$ is called the ***first pair for*** $X$ in $\sigma.$ That there
is no first pair for $X$ in $\sigma$ means that $\mathrm{lookup}(X, \sigma)$ is $0.$ The number $0$ is not a pair
[C8, part 3].

**Example.** Let $\sigma$ be $((1, 5), (2, 6), (1, 7)).$ Then $\mathrm{lookup}(1, \sigma)$ is $(1, 5),$
$\mathrm{lookup}(2, \sigma)$ is $(2, 6),$ and $\mathrm{lookup}(3, \sigma)$ is $0.$

**Changing the second components.** Let $D(X)$ be defined for every $X.$ $\sigma^D$ is the tuple with
$(Z, D(Y))$ in place of each pair $(Z, Y)$ in $\sigma.$ It is defined as in C13: in place of each component $W$ of
$\sigma,$ it has the pair $(Z, D(Y)),$ where $Z$ and $Y$ are the first and the second component of $W.$ So
$\varepsilon^D$ is $\varepsilon,$ and $((Z, Y) :: \sigma)^D$ is $(Z, D(Y)) :: \sigma^D.$

**Taking out a component.** $\mathrm{split}(L, M)$ is the pair of a component of $M$ and the tuple of the others. The
component is the one that stands in $M$ after as many components as $L$ has. If there is none, $\mathrm{split}(L, M)$
is $0.$ The definition uses T3, with $M$ as the second argument:

- $\mathrm{split}(\varepsilon, Y :: M)$ is $(Y, M),$ and $\mathrm{split}(\varepsilon, \varepsilon)$ is $0.$
- $\mathrm{split}(X :: L, W :: M)$ is $(Y, W :: N)$ if $\mathrm{split}(L, M)$ is $(Y, N).$ If $\mathrm{split}(L, M)$ is $0,$ then so is $\mathrm{split}(X :: L, W :: M),$ and $\mathrm{split}(X :: L, \varepsilon)$ is $0.$

For example, $\mathrm{split}((1), (5, 6, 7))$ is $(6, (5, 7)).$

**C14 (joined tuples and tuples of pairs).**

1. $Y$ is a component of $L \frown M$ if and only if $Y$ is a component of $L$ or of $M.$
2. If $W :: \sigma$ is a tuple of pairs, then $W$ is a pair, and $\sigma$ is a tuple of pairs.
3. If $\sigma$ is a tuple of pairs, then $\mathrm{lookup}(X, \sigma)$ is $0,$ or for some $Y,$ $\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $\sigma.$
4. Let $\sigma$ be a tuple of pairs, and $\tau$ any tuple. If $\mathrm{lookup}(X, \sigma)$ is not $0,$ then $\mathrm{lookup}(X, \sigma \frown \tau)$ is $\mathrm{lookup}(X, \sigma).$ If $\mathrm{lookup}(X, \sigma)$ is $0,$ then $\mathrm{lookup}(X, \sigma \frown \tau)$ is $\mathrm{lookup}(X, \tau).$
5. $\sigma^D$ is a tuple of pairs, for every tuple $\sigma.$
6. Let $\sigma$ be a tuple of pairs. For every $Y,$ if $\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ then $\mathrm{lookup}(X, \sigma^D)$ is $(X, D(Y)).$ If $\mathrm{lookup}(X, \sigma)$ is $0,$ then $\mathrm{lookup}(X, \sigma^D)$ is $0.$
7. $\bar D(L \frown M)$ is $\bar D(L) \frown \bar D(M)$ (C13).
8. $\mathrm{split}(L, L \frown (Y :: M))$ is $(Y, L \frown M).$
9. If $\mathrm{split}(L, M)$ is $(Y, N),$ then $\mathrm{split}(L, \bar D(M))$ is $(D(Y), \bar D(N)).$

*Proof of part 1.* By C4, where $H(L)$ is: for every $Y,$ $Y$ is a component of $L \frown M$ if and only if $Y$ is a
component of $L$ or of $M.$

1. Let $M$ be any tuple.
2. *Base.*
   1. Let $Y$ be anything.
   2. Suppose that $Y$ is a component of $\varepsilon \frown M.$
   3. $Y$ is a component of $M$ [definition of $L \frown M,$ from the supposition 2.2].
   4. $Y$ is a component of $\varepsilon$ or of $M$ [by $\curlyvee$ introduction, from above].
   5. If $Y$ is a component of $\varepsilon \frown M,$ then $Y$ is a component of $\varepsilon$ or of $M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   6. Suppose that $Y$ is a component of $\varepsilon$ or of $M.$
   7. Case: $Y$ is a component of $\varepsilon.$
      1. $Y$ is not a component of $\varepsilon$ [definition of *component*].
      2. $\sharp$ [by $\Rightarrow$ elimination, from 2.7.1 (definitional) and the case 2.7].
      3. $Y$ is a component of $\varepsilon \frown M$ [by $\sharp$ elimination, from above].
   8. Case: $Y$ is a component of $M.$
      1. $Y$ is a component of $\varepsilon \frown M$ [definition of $L \frown M,$ from the case 2.8].
   9. $Y$ is a component of $\varepsilon \frown M$ [by $\curlyvee$ elimination on the supposition 2.6. Both cases end with this statement: 2.7.3 and 2.8.1].
   10. If $Y$ is a component of $\varepsilon$ or of $M,$ then $Y$ is a component of $\varepsilon \frown M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.6].
   11. $Y$ is a component of $\varepsilon \frown M$ if and only if $Y$ is a component of $\varepsilon$ or of $M$ [by $\curlywedge$ introduction, from 2.5 and 2.10].
   12. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $Y$ be anything.
   4. $Y$ is a component of $L \frown M$ if and only if $Y$ is a component of $L$ or of $M$ [by $\bigwedge$ elimination, from the supposition 3.2].
   5. *From left to right.*
      1. Suppose that $Y$ is a component of $(X :: L) \frown M.$
      2. $Y$ is a component of $X :: (L \frown M)$ [definition of $L \frown M,$ from the supposition 3.5.1].
      3. $Y$ is $X,$ or $Y$ is a component of $L \frown M$ [definition of *component*, from above].
      4. Case: $Y$ is $X.$
         1. $Y$ is a component of $X :: L$ [definition of *component*, from the case 3.5.4].
         2. $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ introduction, from above].
      5. Case: $Y$ is a component of $L \frown M.$
         1. $Y$ is a component of $L$ or of $M$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from the case 3.5.5].
         2. Case: $Y$ is a component of $L.$
            1. $Y$ is a component of $X :: L$ [definition of *component*, from the case 3.5.5.2].
            2. $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ introduction, from above].
         3. Case: $Y$ is a component of $M.$
            1. $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ introduction, from the case 3.5.5.3].
         4. $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ elimination on 3.5.5.1. Both cases end with this statement: 3.5.5.2.2 and 3.5.5.3.1].
      6. $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ elimination on 3.5.3. Both cases end with this statement: 3.5.4.2 and 3.5.5.4].
      7. If $Y$ is a component of $(X :: L) \frown M,$ then $Y$ is a component of $X :: L$ or of $M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.5.1].
   6. *From right to left.*
      1. Suppose that $Y$ is a component of $X :: L$ or of $M.$
      2. Case: $Y$ is a component of $X :: L.$
         1. $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the case 3.6.2].
         2. Case: $Y$ is $X.$
            1. $Y$ is a component of $X :: (L \frown M)$ [definition of *component*, from the case 3.6.2.2].
         3. Case: $Y$ is a component of $L.$
            1. $Y$ is a component of $L$ or of $M$ [by $\curlyvee$ introduction, from the case 3.6.2.3].
            2. $Y$ is a component of $L \frown M$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from 3.6.2.3.1].
            3. $Y$ is a component of $X :: (L \frown M)$ [definition of *component*, from above].
         4. $Y$ is a component of $X :: (L \frown M)$ [by $\curlyvee$ elimination on 3.6.2.1. Both cases end with this statement: 3.6.2.2.1 and 3.6.2.3.3].
      3. Case: $Y$ is a component of $M.$
         1. $Y$ is a component of $L$ or of $M$ [by $\curlyvee$ introduction, from the case 3.6.3].
         2. $Y$ is a component of $L \frown M$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from 3.6.3.1].
         3. $Y$ is a component of $X :: (L \frown M)$ [definition of *component*, from above].
      4. $Y$ is a component of $X :: (L \frown M)$ [by $\curlyvee$ elimination on the supposition 3.6.1. Both cases end with this statement: 3.6.2.4 and 3.6.3.3].
      5. $Y$ is a component of $(X :: L) \frown M$ [definition of $L \frown M,$ from above].
      6. If $Y$ is a component of $X :: L$ or of $M,$ then $Y$ is a component of $(X :: L) \frown M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.6.1].
   7. $Y$ is a component of $(X :: L) \frown M$ if and only if $Y$ is a component of $X :: L$ or of $M$ [by $\curlywedge$ introduction, from 3.5.7 and 3.6.6].
   8. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   9. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   10. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.12 and 3.10].
5. This holds for every tuple $M$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $W$ be anything and $\sigma$ any tuple.
2. Suppose that $W :: \sigma$ is a tuple of pairs.
3. Every component of $W :: \sigma$ is a pair [definition of *tuple of pairs*, from the supposition 2].
4. $W$ is a component of $W :: \sigma$ [definition of *component*].
5. $W$ is a pair [by $\bigwedge$ elimination, from 3 and 4].
6. Let $Z$ be any component of $\sigma.$
7. $Z$ is a component of $W :: \sigma$ [definition of *component*, from above].
8. $Z$ is a pair [by $\bigwedge$ elimination, from 3 and 7].
9. Every component of $\sigma$ is a pair [by $\bigwedge$ introduction, from above, announced in 6].
10. $\sigma$ is a tuple of pairs [definition of *tuple of pairs*, from above].
11. $W$ is a pair, and $\sigma$ is a tuple of pairs [by $\curlywedge$ introduction, from 5 and 10].
12. If $W :: \sigma$ is a tuple of pairs, then $W$ is a pair, and $\sigma$ is a tuple of pairs [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
13. This holds for every $W$ and every tuple $\sigma$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* "The assertion for $\sigma$" means: $\mathrm{lookup}(X, \sigma)$ is $0,$ or for some $Y,$
$\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $\sigma.$ The proof is by C4, where $H(\sigma)$ is:
if $\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1. Let $X$ be anything.
2. *Base.*
   1. $\mathrm{lookup}(X, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].
   2. The assertion for $\varepsilon$ [by $\curlyvee$ introduction, from above].
   3. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
3. *Step.*
   1. Let $W$ be anything and $\sigma$ any tuple.
   2. Suppose that $H(\sigma)$ (the induction hypothesis).
   3. Suppose that $W :: \sigma$ is a tuple of pairs.
   4. $W$ is a pair, and $\sigma$ is a tuple of pairs [part 2, from the supposition 3.3].
   5. $W$ is $(Z, Y)$ for some $Z$ and $Y$ [by $\curlywedge$ elimination on 3.4, then definition of *pair*].
   6. Take $Z$ and $Y$ such that $W$ is $(Z, Y).$
   7. The first component of $W$ is $Z$ [definition of *first component*, from the choice in 3.6].
   8. $Z$ is $X,$ or $Z$ is not $X$ [C9].
   9. Case: $Z$ is $X.$
      1. The first component of $W$ is $X$ [equality, from 3.7 and the case 3.9].
      2. $\mathrm{lookup}(X, W :: \sigma)$ is $W$ [definition of $\mathrm{lookup},$ from above].
      3. $W$ is $(X, Y)$ [equality, from the choice in 3.6 and the case 3.9].
      4. $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y)$ [equality, from 3.9.2 and 3.9.3].
      5. $W$ is a component of $W :: \sigma$ [definition of *component*].
      6. $(X, Y)$ is a component of $W :: \sigma$ [equality, from 3.9.3 and 3.9.5].
      7. $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $W :: \sigma$ [by $\curlywedge$ introduction, from 3.9.4 and 3.9.6].
      8. For some $Y,$ $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $W :: \sigma$ [by $\bigvee$ introduction, from above].
      9. The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
   10. Case: $Z$ is not $X.$
       1. The first component of $W$ is not $X$ [equality, from 3.7 and the case 3.10].
       2. $\mathrm{lookup}(X, W :: \sigma)$ is $\mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from above].
       3. The assertion for $\sigma$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from the supposition 3.2].
       4. Case: $\mathrm{lookup}(X, \sigma)$ is $0.$
          1. $\mathrm{lookup}(X, W :: \sigma)$ is $0$ [equality, from 3.10.2 and the case 3.10.4].
          2. The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
       5. Case: for some $Y',$ $\mathrm{lookup}(X, \sigma)$ is $(X, Y'),$ and $(X, Y')$ is a component of $\sigma.$
          1. Take $Y'$ such that $\mathrm{lookup}(X, \sigma)$ is $(X, Y'),$ and $(X, Y')$ is a component of $\sigma.$
          2. $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y')$ [by $\curlywedge$ elimination on the choice in 3.10.5.1, then equality, from 3.10.2].
          3. $(X, Y')$ is a component of $W :: \sigma$ [by $\curlywedge$ elimination on the choice in 3.10.5.1, then definition of *component*].
          4. $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y'),$ and $(X, Y')$ is a component of $W :: \sigma$ [by $\curlywedge$ introduction, from 3.10.5.2 and 3.10.5.3].
          5. For some $Y,$ $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $W :: \sigma$ [by $\bigvee$ introduction, with $Y'$ for $Y,$ from above].
          6. The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
          7. The assertion for $W :: \sigma$ [by $\bigvee$ elimination on the case 3.10.5, which discharges the choice in 3.10.5.1, from above. The letter $Y'$ is not free in this statement].
       6. The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 3.10.3. Both cases end with this statement: 3.10.4.2 and 3.10.5.7].
   11. The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 3.8. Both cases end with this statement: 3.9.9 and 3.10.6].
   12. The assertion for $W :: \sigma$ [by $\bigvee$ elimination on 3.5, twice, which discharges the choice in 3.6, from above. The letters $Z$ and $Y$ are not free in this statement].
   13. $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   14. If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   15. For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(\sigma)$ for every tuple $\sigma$ [C4, from 2.3 and 3.15].
5. This holds for every $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 4.* "The assertion for $\sigma$" means: if $\mathrm{lookup}(X, \sigma)$ is not $0,$ then
$\mathrm{lookup}(X, \sigma \frown \tau)$ is $\mathrm{lookup}(X, \sigma),$ and if $\mathrm{lookup}(X, \sigma)$ is $0,$ then
$\mathrm{lookup}(X, \sigma \frown \tau)$ is $\mathrm{lookup}(X, \tau).$ The proof is by C4, where $H(\sigma)$ is: if $\sigma$
is a tuple of pairs, then the assertion for $\sigma.$

1. Let $X$ be anything and $\tau$ any tuple.
2. *Base.*
   1. $\mathrm{lookup}(X, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].
   2. Suppose that $\mathrm{lookup}(X, \varepsilon)$ is not $0.$
   3. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2.2 (definitional) and 2.1].
   4. $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \varepsilon)$ [by $\sharp$ elimination, from above].
   5. If $\mathrm{lookup}(X, \varepsilon)$ is not $0,$ then $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \varepsilon)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   6. $\varepsilon \frown \tau$ is $\tau$ [definition of $L \frown M$].
   7. $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [equality, from above].
   8. If $\mathrm{lookup}(X, \varepsilon)$ is $0,$ then $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [by $\Rightarrow$ introduction, from above].
   9. The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 2.5 and 2.8].
   10. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
3. *Step.*
   1. Let $W$ be anything and $\sigma$ any tuple.
   2. Suppose that $H(\sigma)$ (the induction hypothesis).
   3. Suppose that $W :: \sigma$ is a tuple of pairs.
   4. $W$ is a pair, and $\sigma$ is a tuple of pairs [part 2, from the supposition 3.3].
   5. $(W :: \sigma) \frown \tau$ is $W :: (\sigma \frown \tau)$ [definition of $L \frown M$].
   6. The first component of $W$ is $X,$ or the first component of $W$ is not $X$ [C9].
   7. Case: the first component of $W$ is $X.$
      1. $\mathrm{lookup}(X, W :: \sigma)$ is $W$ [definition of $\mathrm{lookup},$ from the case 3.7].
      2. $\mathrm{lookup}(X, W :: (\sigma \frown \tau))$ is $W$ [definition of $\mathrm{lookup},$ from the case 3.7].
      3. $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, W :: \sigma)$ [equality, from 3.5, 3.7.1 and 3.7.2].
      4. If $\mathrm{lookup}(X, W :: \sigma)$ is not $0,$ then $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, W :: \sigma)$ [by $\Rightarrow$ introduction, from above].
      5. Suppose that $\mathrm{lookup}(X, W :: \sigma)$ is $0.$
      6. $W$ is $0$ [equality, from 3.7.1 and the supposition 3.7.5].
      7. $W$ is a tuple [by $\curlywedge$ elimination on 3.4, then definition of *pair*].
      8. $W$ is not $0$ [C8, part 3, from above].
      9. $\sharp$ [by $\Rightarrow$ elimination, from 3.7.8 (definitional) and 3.7.6].
      10. $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [by $\sharp$ elimination, from above].
      11. If $\mathrm{lookup}(X, W :: \sigma)$ is $0,$ then $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.7.5].
      12. The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 3.7.4 and 3.7.11].
   8. Case: the first component of $W$ is not $X.$
      1. $\mathrm{lookup}(X, W :: \sigma)$ is $\mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from the case 3.8].
      2. $\mathrm{lookup}(X, W :: (\sigma \frown \tau))$ is $\mathrm{lookup}(X, \sigma \frown \tau)$ [definition of $\mathrm{lookup},$ from the case 3.8].
      3. $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, \sigma \frown \tau)$ [equality, from 3.5 and 3.8.2].
      4. The assertion for $\sigma$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from the supposition 3.2].
      5. The assertion for $W :: \sigma$ [equality, from 3.8.1, 3.8.3 and 3.8.4].
   9. The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 3.6. Both cases end with this statement: 3.7.12 and 3.8.5].
   10. $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   11. If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   12. For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(\sigma)$ for every tuple $\sigma$ [C4, from 2.10 and 3.12].
5. This holds for every $X$ and every tuple $\tau$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 5.*

1. Let $\sigma$ be any tuple.
2. Let $X$ be any component of $\sigma^D.$
3. $X$ is $(Z, D(Y))$ for some $Z$ and $Y,$ which are the first and the second component of a component of $\sigma$ [definition of $\sigma^D,$ and C13, part 4, from above].
4. Take $Z$ and $Y$ such that $X$ is $(Z, D(Y)),$ and $Z$ and $Y$ are the first and the second component of a component of $\sigma.$
5. $X$ is a pair [by $\curlywedge$ elimination on the choice in 4, then definition of *pair*].
6. $X$ is a pair [by $\bigvee$ elimination on 3, twice, which discharges the choice in 4, from above. The letters $Z$ and $Y$ are not free in this statement].
7. Every component of $\sigma^D$ is a pair [by $\bigwedge$ introduction, from above, announced in 2].
8. $\sigma^D$ is a tuple of pairs [definition of *tuple of pairs*, from above].
9. This holds for every tuple $\sigma$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 6.* "The assertion for $\sigma$" means: for every $Y,$ if $\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ then
$\mathrm{lookup}(X, \sigma^D)$ is $(X, D(Y)),$ and if $\mathrm{lookup}(X, \sigma)$ is $0,$ then $\mathrm{lookup}(X, \sigma^D)$ is
$0.$ The proof is by C4, where $H(\sigma)$ is: if $\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1. Let $X$ be anything.
2. *Base.*
   1. $\mathrm{lookup}(X, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].
   2. Let $Y$ be anything.
   3. Suppose that $\mathrm{lookup}(X, \varepsilon)$ is $(X, Y).$
   4. $(X, Y)$ is $0$ [equality, from 2.1 and the supposition 2.3].
   5. $(X, Y)$ is a tuple [T1], so $(X, Y)$ is not $0$ [C8, part 3].
   6. $\sharp$ [by $\Rightarrow$ elimination, from 2.5 (definitional) and 2.4].
   7. $\mathrm{lookup}(X, \varepsilon^D)$ is $(X, D(Y))$ [by $\sharp$ elimination, from above].
   8. If $\mathrm{lookup}(X, \varepsilon)$ is $(X, Y),$ then $\mathrm{lookup}(X, \varepsilon^D)$ is $(X, D(Y))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   9. This holds for every $Y$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   10. $\varepsilon^D$ is $\varepsilon$ [definition of $\sigma^D$].
   11. $\mathrm{lookup}(X, \varepsilon^D)$ is $0$ [equality, from 2.1 and 2.10].
   12. If $\mathrm{lookup}(X, \varepsilon)$ is $0,$ then $\mathrm{lookup}(X, \varepsilon^D)$ is $0$ [by $\Rightarrow$ introduction, from above].
   13. The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 2.9 and 2.12].
   14. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
3. *Step.*
   1. Let $W$ be anything and $\sigma$ any tuple.
   2. Suppose that $H(\sigma)$ (the induction hypothesis).
   3. Suppose that $W :: \sigma$ is a tuple of pairs.
   4. $W$ is a pair, and $\sigma$ is a tuple of pairs [part 2, from the supposition 3.3].
   5. $W$ is $(Z, Y)$ for some $Z$ and $Y$ [by $\curlywedge$ elimination on 3.4, then definition of *pair*].
   6. Take $Z$ and $Y$ such that $W$ is $(Z, Y).$
   7. $(W :: \sigma)^D$ is $(Z, D(Y)) :: \sigma^D$ [definition of $\sigma^D,$ from the choice in 3.6].
   8. The first component of $W$ is $Z$ [definition of *first component*, from the choice in 3.6].
   9. The first component of $(Z, D(Y))$ is $Z$ [definition of *first component*].
   10. $Z$ is $X,$ or $Z$ is not $X$ [C9].
   11. Case: $Z$ is $X.$
       1. The first component of $W$ is $X$ [equality, from 3.8 and the case 3.11].
       2. $\mathrm{lookup}(X, W :: \sigma)$ is $W$ [definition of $\mathrm{lookup},$ from above].
       3. The first component of $(Z, D(Y))$ is $X$ [equality, from 3.9 and the case 3.11].
       4. $\mathrm{lookup}(X, (Z, D(Y)) :: \sigma^D)$ is $(Z, D(Y))$ [definition of $\mathrm{lookup},$ from above].
       5. $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $(Z, D(Y))$ [equality, from 3.7 and 3.11.4].
       6. Let $Y'$ be anything.
       7. Suppose that $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y').$
       8. $(Z, Y)$ is $(X, Y')$ [equality, from the choice in 3.6, 3.11.2 and the supposition 3.11.7].
       9. $Z$ is $X,$ and $Y$ is $Y'$ [C7, part 2, from above].
       10. $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $(X, D(Y'))$ [by $\curlywedge$ elimination on 3.11.9, then equality, from 3.11.5].
       11. If $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y'),$ then $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $(X, D(Y'))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.11.7].
       12. This holds for every $Y'$ [by $\bigwedge$ introduction, from above, announced in 3.11.6].
       13. Suppose that $\mathrm{lookup}(X, W :: \sigma)$ is $0.$
       14. $W$ is $0$ [equality, from 3.11.2 and the supposition 3.11.13].
       15. $W$ is a tuple [by $\curlywedge$ elimination on 3.4, then definition of *pair*].
       16. $W$ is not $0$ [C8, part 3, from above].
       17. $\sharp$ [by $\Rightarrow$ elimination, from 3.11.16 (definitional) and 3.11.14].
       18. $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $0$ [by $\sharp$ elimination, from above].
       19. If $\mathrm{lookup}(X, W :: \sigma)$ is $0,$ then $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $0$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.11.13].
       20. The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 3.11.12 and 3.11.19].
   12. Case: $Z$ is not $X.$
       1. The first component of $W$ is not $X$ [equality, from 3.8 and the case 3.12].
       2. $\mathrm{lookup}(X, W :: \sigma)$ is $\mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from above].
       3. The first component of $(Z, D(Y))$ is not $X$ [equality, from 3.9 and the case 3.12].
       4. $\mathrm{lookup}(X, (Z, D(Y)) :: \sigma^D)$ is $\mathrm{lookup}(X, \sigma^D)$ [definition of $\mathrm{lookup},$ from above].
       5. $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $\mathrm{lookup}(X, \sigma^D)$ [equality, from 3.7 and 3.12.4].
       6. The assertion for $\sigma$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from the supposition 3.2].
       7. The assertion for $W :: \sigma$ [equality, from 3.12.2, 3.12.5 and 3.12.6].
   13. The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 3.10. Both cases end with this statement: 3.11.20 and 3.12.7].
   14. The assertion for $W :: \sigma$ [by $\bigvee$ elimination on 3.5, twice, which discharges the choice in 3.6, from above. The letters $Z$ and $Y$ are not free in this statement].
   15. $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   16. If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   17. For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(\sigma)$ for every tuple $\sigma$ [C4, from 2.14 and 3.17].
5. This holds for every $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 7.* By C4, where $H(L)$ is: $\bar D(L \frown M)$ is $\bar D(L) \frown \bar D(M).$

1. Let $M$ be any tuple.
2. *Base.*
   1. $\bar D(\varepsilon \frown M)$ is $\bar D(M)$ [definition of $L \frown M$].
   2. $\bar D(\varepsilon) \frown \bar D(M)$ is $\bar D(M)$ [definition of $\bar D$ and of $L \frown M$].
   3. $H(\varepsilon)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. $\bar D((X :: L) \frown M)$ is $D(X) :: \bar D(L \frown M)$ [definition of $L \frown M$ and of $\bar D$].
   4. $\bar D(X :: L) \frown \bar D(M)$ is $D(X) :: (\bar D(L) \frown \bar D(M))$ [definition of $\bar D$ and of $L \frown M$].
   5. $H(X :: L)$ [equality, from 3.3, 3.4 and the supposition 3.2].
   6. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   7. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.3 and 3.7].
5. This holds for every tuple $M$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 8.* By C4, where $H(L)$ is: $\mathrm{split}(L, L \frown (Y :: M))$ is $(Y, L \frown M).$

1. Let $Y$ be anything and $M$ any tuple.
2. *Base.*
   1. $\varepsilon \frown (Y :: M)$ is $Y :: M,$ and $\varepsilon \frown M$ is $M$ [definition of $L \frown M$].
   2. $\mathrm{split}(\varepsilon, Y :: M)$ is $(Y, M)$ [definition of $\mathrm{split}$].
   3. $H(\varepsilon)$ [by $\curlywedge$ elimination on 2.1, then equality, from 2.2].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. $(X :: L) \frown (Y :: M)$ is $X :: (L \frown (Y :: M))$ [definition of $L \frown M$].
   4. $\mathrm{split}(X :: L, X :: (L \frown (Y :: M)))$ is $(Y, X :: (L \frown M))$ [definition of $\mathrm{split},$ from the supposition 3.2].
   5. $(X :: L) \frown M$ is $X :: (L \frown M)$ [definition of $L \frown M$].
   6. $H(X :: L)$ [equality, from 3.3, 3.4 and 3.5].
   7. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.3 and 3.8].
5. This holds for every $Y$ and every tuple $M$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 9.* By C4, where $H(L)$ is: for all $M,$ $Y$ and $N,$ if $\mathrm{split}(L, M)$ is $(Y, N),$ then
$\mathrm{split}(L, \bar D(M))$ is $(D(Y), \bar D(N)).$

1. *Base.*
   1. Let $M$ and $N$ be any tuples and $Y$ anything.
   2. Suppose that $\mathrm{split}(\varepsilon, M)$ is $(Y, N).$
   3. $M$ is $\varepsilon,$ or $M$ is $W :: M'$ for some $W$ and $M'$ [C5].
   4. Case: $M$ is $\varepsilon.$
      1. $\mathrm{split}(\varepsilon, M)$ is $0$ [definition of $\mathrm{split},$ from the case 1.4].
      2. $(Y, N)$ is $0$ [equality, from the supposition 1.2 and 1.4.1].
      3. $(Y, N)$ is not $0$ [C8, part 3].
      4. $\sharp$ [by $\Rightarrow$ elimination, from 1.4.3 (definitional) and 1.4.2].
      5. $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\sharp$ elimination, from above].
   5. Case: $M$ is $W :: M'$ for some $W$ and $M'.$
      1. Take $W$ and $M'$ such that $M$ is $W :: M'.$
      2. $\mathrm{split}(\varepsilon, M)$ is $(W, M')$ [definition of $\mathrm{split},$ from the choice in 1.5.1].
      3. $(W, M')$ is $(Y, N)$ [equality, from the supposition 1.2 and 1.5.2].
      4. $W$ is $Y,$ and $M'$ is $N$ [C7, part 2, from above].
      5. $\bar D(M)$ is $D(W) :: \bar D(M')$ [definition of $\bar D,$ from the choice in 1.5.1].
      6. $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(W), \bar D(M'))$ [definition of $\mathrm{split},$ from above].
      7. $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlywedge$ elimination on 1.5.4, then equality, from 1.5.6].
      8. $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\bigvee$ elimination on the case 1.5, twice, which discharges the choice in 1.5.1, from above. The letters $W$ and $M'$ are not free in this statement].
   6. $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlyvee$ elimination on 1.3. Both cases end with this statement: 1.4.5 and 1.5.8].
   7. If the supposition 1.2 is true, then 1.6 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   8. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $M$ and $N$ be any tuples and $Y$ anything.
   4. Suppose that $\mathrm{split}(X :: L, M)$ is $(Y, N).$
   5. $(Y, N)$ is not $0$ [C8, part 3].
   6. $\mathrm{split}(X :: L, M)$ is $0,$ or for some $W,$ $M',$ $Y'$ and $N',$ $M$ is $W :: M',$ $\mathrm{split}(L, M')$ is $(Y', N'),$ and $\mathrm{split}(X :: L, M)$ is $(Y', W :: N')$ [definition of $\mathrm{split}$].
   7. Case: $\mathrm{split}(X :: L, M)$ is $0.$
      1. $(Y, N)$ is $0$ [equality, from the supposition 2.4 and the case 2.7].
      2. $\sharp$ [by $\Rightarrow$ elimination, from 2.5 (definitional) and 2.7.1].
      3. $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\sharp$ elimination, from above].
   8. Case: for some $W,$ $M',$ $Y'$ and $N',$ $M$ is $W :: M',$ $\mathrm{split}(L, M')$ is $(Y', N'),$ and $\mathrm{split}(X :: L, M)$ is $(Y', W :: N').$
      1. Take $W,$ $M',$ $Y'$ and $N'$ such that $M$ is $W :: M',$ $\mathrm{split}(L, M')$ is $(Y', N'),$ and $\mathrm{split}(X :: L, M)$ is $(Y', W :: N').$
      2. $(Y', W :: N')$ is $(Y, N)$ [by $\curlywedge$ elimination on the choice in 2.8.1, then equality, from the supposition 2.4].
      3. $Y'$ is $Y,$ and $W :: N'$ is $N$ [C7, part 2, from above].
      4. If $\mathrm{split}(L, M')$ is $(Y', N'),$ then $\mathrm{split}(L, \bar D(M'))$ is $(D(Y'), \bar D(N'))$ [by $\bigwedge$ elimination, three times, from the supposition 2.2].
      5. $\mathrm{split}(L, \bar D(M'))$ is $(D(Y'), \bar D(N'))$ [by $\curlywedge$ elimination on the choice in 2.8.1, then $\Rightarrow$ elimination, from above].
      6. $\bar D(M)$ is $D(W) :: \bar D(M')$ [by $\curlywedge$ elimination on the choice in 2.8.1, then definition of $\bar D$].
      7. $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y'), D(W) :: \bar D(N'))$ [definition of $\mathrm{split},$ from 2.8.5 and 2.8.6].
      8. $\bar D(W :: N')$ is $D(W) :: \bar D(N')$ [definition of $\bar D$].
      9. $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlywedge$ elimination on 2.8.3, then equality, from 2.8.7 and 2.8.8].
      10. $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\bigvee$ elimination on the case 2.8, four times, which discharges the choice in 2.8.1, from above. The letters $W,$ $M',$ $Y'$ and $N'$ are not free in this statement].
   9. $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlyvee$ elimination on 2.6. Both cases end with this statement: 2.7.3 and 2.8.10].
   10. If the supposition 2.4 is true, then 2.9 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.4].
   11. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   12. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.8 and 2.13]. ∎

#### 1.1.3.7 What can be determined

Only a condition for which it can be determined whether it holds can be defined by recursion (§1.1.3.4). Many
conditions are built from simpler ones. The following fact shows that it is enough if this can be determined for the
simpler ones.

**C15 (what can be determined).** In parts 1 to 4, suppose that it can be determined whether $P$ is true, and whether
$Q$ is true, as far as they occur. In parts 5 and 6, suppose that for every $X,$ it can be determined whether $P(X)$
is true. Then it can be determined whether each of the following is true:

1. $P$ and $Q.$
2. $P$ or $Q.$
3. If $P,$ then $Q.$
4. Not $P.$
5. $P(X)$ for every component $X$ of $L.$
6. $P(X)$ for some component $X$ of $L.$

*Proof of part 1.*

1. Suppose that $P \curlyvee \sim\negthinspace P,$ and $Q \curlyvee \sim\negthinspace Q.$
2. $P \curlyvee \sim\negthinspace P$ [by $\curlywedge$ elimination, from the supposition 1].
3. $Q \curlyvee \sim\negthinspace Q$ [by $\curlywedge$ elimination, from the supposition 1].
4. Case: $P.$
   1. Case: $Q.$
      1. $P \curlywedge Q$ [by $\curlywedge$ introduction, from the case 4 and the case 4.1].
      2. $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ introduction, from above].
   2. Case: $\sim\negthinspace Q.$
      1. Suppose that $P \curlywedge Q.$
      2. $Q$ [by $\curlywedge$ elimination, from the supposition 4.2.1].
      3. $\sharp$ [by $\Rightarrow$ elimination, from the case 4.2 and 4.2.2].
      4. $\sim\negthinspace (P \curlywedge Q)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2.1].
      5. $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ introduction, from above].
   3. $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.1.2 and 4.2.5].
5. Case: $\sim\negthinspace P.$
   1. Suppose that $P \curlywedge Q.$
   2. $P$ [by $\curlywedge$ elimination, from the supposition 5.1].
   3. $\sharp$ [by $\Rightarrow$ elimination, from the case 5 and 5.2].
   4. $\sim\negthinspace (P \curlywedge Q)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.1].
   5. $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ introduction, from above].
6. $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 4.3 and 5.5].
7. If the supposition 1 is true, then 6 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 2.*

1. Suppose that $P \curlyvee \sim\negthinspace P,$ and $Q \curlyvee \sim\negthinspace Q.$
2. $P \curlyvee \sim\negthinspace P$ [by $\curlywedge$ elimination, from the supposition 1].
3. $Q \curlyvee \sim\negthinspace Q$ [by $\curlywedge$ elimination, from the supposition 1].
4. Case: $P.$
   1. $P \curlyvee Q$ [by $\curlyvee$ introduction, from the case 4].
   2. $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ introduction, from above].
5. Case: $\sim\negthinspace P.$
   1. Case: $Q.$
      1. $P \curlyvee Q$ [by $\curlyvee$ introduction, from the case 5.1].
      2. $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ introduction, from above].
   2. Case: $\sim\negthinspace Q.$
      1. Suppose that $P \curlyvee Q.$
      2. Case: $P.$
         1. $\sharp$ [by $\Rightarrow$ elimination, from the case 5 and the case 5.2.2].
      3. Case: $Q.$
         1. $\sharp$ [by $\Rightarrow$ elimination, from the case 5.2 and the case 5.2.3].
      4. $\sharp$ [by $\curlyvee$ elimination on the supposition 5.2.1. Both cases end with this statement: 5.2.2.1 and 5.2.3.1].
      5. $\sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.2.1].
      6. $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ introduction, from above].
   3. $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 5.1.2 and 5.2.6].
6. $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 4.2 and 5.3].
7. If the supposition 1 is true, then 6 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 3.*

1. Suppose that $P \curlyvee \sim\negthinspace P,$ and $Q \curlyvee \sim\negthinspace Q.$
2. $P \curlyvee \sim\negthinspace P$ [by $\curlywedge$ elimination, from the supposition 1].
3. $Q \curlyvee \sim\negthinspace Q$ [by $\curlywedge$ elimination, from the supposition 1].
4. Case: $Q.$
   1. $P \Rightarrow Q$ [by $\Rightarrow$ introduction, from the case 4].
   2. $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ introduction, from above].
5. Case: $\sim\negthinspace Q.$
   1. Case: $P.$
      1. Suppose that $P \Rightarrow Q.$
      2. $Q$ [by $\Rightarrow$ elimination, from the supposition 5.1.1 and the case 5.1].
      3. $\sharp$ [by $\Rightarrow$ elimination, from the case 5 and 5.1.2].
      4. $\sim\negthinspace (P \Rightarrow Q)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.1.1].
      5. $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ introduction, from above].
   2. Case: $\sim\negthinspace P.$
      1. Suppose that $P.$
      2. $\sharp$ [by $\Rightarrow$ elimination, from the case 5.2 and the supposition 5.2.1].
      3. $Q$ [by $\sharp$ elimination, from above].
      4. $P \Rightarrow Q$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.2.1].
      5. $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ introduction, from above].
   3. $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 5.1.5 and 5.2.5].
6. $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.2 and 5.3].
7. If the supposition 1 is true, then 6 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 4.*

1. Suppose that $P \curlyvee \sim\negthinspace P.$
2. Case: $P.$
   1. Suppose that $\sim\negthinspace P.$
   2. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2.1 and the case 2].
   3. $\sim\sim\negthinspace P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   4. $\sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\curlyvee$ introduction, from above].
3. Case: $\sim\negthinspace P.$
   1. $\sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\curlyvee$ introduction, from the case 3].
4. $\sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\curlyvee$ elimination on the supposition 1. Both cases end with this statement: 2.4 and 3.1].
5. If the supposition 1 is true, then 4 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 5.* By C4, where $H(L)$ is: it can be determined whether $P(X)$ for every component $X$ of $L.$

1. Suppose that for every $X,$ it can be determined whether $P(X).$
2. *Base.*
   1. $P(X)$ for every component $X$ of $\varepsilon$ [C10, part 1].
   2. $H(\varepsilon)$ [by $\curlyvee$ introduction, from above].
3. *Step.*
   1. Let $Y$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. It can be determined whether $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition 1].
   4. It can be determined whether this is true: $P(Y),$ and $P(X)$ for every component $X$ of $L$ [part 1, from 3.3 and the supposition 3.2].
   5. $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L$ [C10, part 2].
   6. $H(Y :: L)$ [equivalence, from 3.4 and 3.5].
   7. If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.2 and 3.8].
5. If the supposition 1 is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 6.* By C4, where $H(L)$ is: it can be determined whether $P(X)$ for some component $X$ of $L.$

1. Suppose that for every $X,$ it can be determined whether $P(X).$
2. *Base.*
   1. It is not true that $P(X)$ for some component $X$ of $\varepsilon$ [C10, part 3].
   2. $H(\varepsilon)$ [by $\curlyvee$ introduction, from above].
3. *Step.*
   1. Let $Y$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. It can be determined whether $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition 1].
   4. It can be determined whether this is true: $P(Y),$ or $P(X)$ for some component $X$ of $L$ [part 2, from 3.3 and the supposition 3.2].
   5. $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L$ [C10, part 4].
   6. $H(Y :: L)$ [equivalence, from 3.4 and 3.5].
   7. If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.2 and 3.8].
5. If the supposition 1 is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**The conditions that are used below.** All conditions that are defined by recursion below are built from the
following ones, in the ways of C15:

- $X$ is $Y$ [C9]; $X$ is a number, a sign, a mark, a symbol or a tuple [G1, S1].
- $M$ is $Y :: L$ for some $Y$ and $L$ for which a further condition holds. This means that $M$ is not $\varepsilon,$ and that the condition holds for the first component of $M$ and for the rest of $M$ [C5, C7]. The first component and the rest are defined by T3: for $Y :: L,$ they are $Y$ and $L,$ and for $\varepsilon,$ they are $0.$ The forms $(Y, Z)$ and $(Y, Z, Z')$ are treated in the same way, one component after the other.
- $X$ is a function symbol that is *given* or has already been introduced. The marks that have been introduced so far can be gone through one by one.
- A condition that has already been defined by recursion. It means that a certain number is $1$ (§1.1.3.4), and whether this is so can be determined [C9].

#### 1.1.3.8 Negations

**C16 (negations).**

1. $\sim\negthinspace (P \curlyvee Q)$ if and only if $\sim\negthinspace P,$ and $\sim\negthinspace Q.$
2. If $P \Rightarrow Q,$ and $\sim\negthinspace Q,$ then $\sim\negthinspace P.$

*Proof of part 1.*

1. *From left to right.*
   1. Suppose that $\sim\negthinspace (P \curlyvee Q).$
   2. Suppose that $P.$
   3. $P \curlyvee Q$ [by $\curlyvee$ introduction, from the supposition 1.2].
   4. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 1.1 and 1.3].
   5. $\sim\negthinspace P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   6. Suppose that $Q.$
   7. $P \curlyvee Q$ [by $\curlyvee$ introduction, from the supposition 1.6].
   8. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 1.1 and 1.7].
   9. $\sim\negthinspace Q$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.6].
   10. $\sim\negthinspace P,$ and $\sim\negthinspace Q$ [by $\curlywedge$ introduction, from 1.5 and 1.9].
   11. If $\sim\negthinspace (P \curlyvee Q),$ then $\sim\negthinspace P,$ and $\sim\negthinspace Q$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.1].
2. *From right to left.*
   1. Suppose that $\sim\negthinspace P,$ and $\sim\negthinspace Q.$
   2. Suppose that $P \curlyvee Q.$
   3. Case: $P.$
      1. $\sharp$ [by $\curlywedge$ elimination on the supposition 2.1, then $\Rightarrow$ elimination, from the case 2.3].
   4. Case: $Q.$
      1. $\sharp$ [by $\curlywedge$ elimination on the supposition 2.1, then $\Rightarrow$ elimination, from the case 2.4].
   5. $\sharp$ [by $\curlyvee$ elimination on the supposition 2.2. Both cases end with this statement: 2.3.1 and 2.4.1].
   6. $\sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   7. If $\sim\negthinspace P,$ and $\sim\negthinspace Q,$ then $\sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. $\sim\negthinspace (P \curlyvee Q)$ if and only if $\sim\negthinspace P,$ and $\sim\negthinspace Q$ [by $\curlywedge$ introduction, from 1.11 and 2.7]. ∎

*Proof of part 2.*

1. Suppose that $P \Rightarrow Q,$ and $\sim\negthinspace Q.$
2. Suppose that $P.$
3. $Q$ [by $\curlywedge$ elimination on the supposition 1, then $\Rightarrow$ elimination, from the supposition 2].
4. $\sharp$ [by $\curlywedge$ elimination on the supposition 1, then $\Rightarrow$ elimination, from 3].
5. $\sim\negthinspace P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
6. If $P \Rightarrow Q,$ and $\sim\negthinspace Q,$ then $\sim\negthinspace P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

### 1.1.4 Kinds, objects and lists

This subsection has three parts: *Kinds and objects* (§1.1.4.1), *Lists* (§1.1.4.2), and *Facts about lists*
(§1.1.4.3).

#### 1.1.4.1 Kinds and objects

**Kinds.** The ***kinds*** are formed as follows, and there are no others:

1. The marks *number* and *symbol* are kinds.
2. If $K$ is a kind, then the pair $(\text{list}, K)$ is a kind. Its first component is the mark *list*. It is read "list of $K$".

**Of the kind** $K.$ What it means that something is ***of the kind*** $K$ is defined by recursion on the
components of $K$ [C12]:

| Kind | Of this kind are |
|---|---|
| number | the numbers |
| symbol | the symbols |
| list of $K$ | the tuples whose components are all of the kind $K$ |

An ***object*** is anything that is of some kind. So numbers, symbols, and certain tuples are objects.
Marks are not.

#### 1.1.4.2 Lists

A ***list*** is an object of the kind list of $K,$ for some kind $K.$ Its components are also called its
***entries***. As a list, $\varepsilon$ is also called the ***empty list***. A list of symbols is called a
***string of symbols***.

If it is clear that a list is meant, we also write it without the parentheses, as in $2, 0, 2.$ Strings of
symbols are written without commas, as in $\mathsf v_0\ \mathsf v_1.$

**Example.** $2, 0, 2$ is $2 :: (0 :: (2 :: \varepsilon)).$ It is a list of numbers. $4 :: 2$ is neither a list
nor another tuple, because $2$ is not a tuple [G1]. If we put $4$ in front of the list with the single entry
$2,$ we get $4 :: (2 :: \varepsilon),$ which is $4, 2.$

**One object can be of several kinds.** For example, $\varepsilon$ is a list of numbers and also a list of
symbols. This causes no confusion, because each of the *terms* (Definition 1.1) with which we speak about
objects has exactly one kind.

**Lists that are not objects.** We also speak of a list of *statements* (Definition 1.4), for example. This is a
tuple all of whose components are of this form. It contains marks, and so it is not an object.

#### 1.1.4.3 Facts about lists

**C17 (when a tuple is a list).** For every kind $K$:

1. $\varepsilon$ is of the kind list of $K.$
2. $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and $L$ is of the kind list of $K.$

*Proof of part 1.*

1. Let $K$ be any kind.
2. Every component of $\varepsilon$ is of the kind $K$ [C10, part 1].
3. $\varepsilon$ is of the kind list of $K$ [definition of *of the kind*, from above].
4. This holds for every kind $K$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $K$ be any kind, $X$ anything, and $L$ any tuple.
2. $X :: L$ is of the kind list of $K$ if and only if every component of $X :: L$ is of the kind $K$ [definition of *of the kind*].
3. Every component of $X :: L$ is of the kind $K$ if and only if $X$ is of the kind $K,$ and every component of $L$ is of the kind $K$ [C10, part 2].
4. $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and every component of $L$ is of the kind $K$ [equivalence, from 2 and 3].
5. $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and $L$ is of the kind list of $K$ [definition of *of the kind*, from above].
6. This holds for all $K,$ $X$ and $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

In C18 to C20, $p$ stands for objects of the kind $K,$ and $s$ and $t$ for lists of $K.$

**C18 (the forms of lists).** Every list of $K$ is $\varepsilon,$ or it is $p :: s$ for some $p$ and $s.$

*Proof.*

1. Let $K$ be any kind, and $t$ any list of $K.$
2. $t$ is $\varepsilon,$ or $t$ is $X :: L$ for some $X$ and $L$ [C5].
3. Case: $t$ is $\varepsilon.$
   1. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ introduction, from the case 3].
4. Case: $t$ is $X :: L$ for some $X$ and $L.$
   1. Take $X$ and $L$ such that $t$ is $X :: L.$
   2. $X :: L$ is a list of $K$ [equality, from 1 and the choice in 4.1].
   3. $X$ is of the kind $K,$ and $L$ is a list of $K$ [C17, part 2, from left to right, from above].
   4. $t$ is $p :: s$ for some $p$ and $s$ [by $\curlywedge$ elimination on 4.3, then $\bigvee$ introduction, twice, with $X$ for $p$ and $L$ for $s,$ from the choice in 4.1].
   5. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ introduction, from above].
   6. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\bigvee$ elimination on the case 4, twice, which discharges the choice in 4.1, from above. The letters $X$ and $L$ are not free in this statement].
5. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.1 and 4.6].
6. This holds for every kind $K$ and every list $t$ of $K$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C19 (induction on lists).** Suppose that $H(\varepsilon),$ and that for every $p$ and $s,$ if $H(s),$ then
$H(p :: s).$ Then $H(s)$ for every list $s$ of $K.$

*Proof.* Let $K$ be any kind, and let $H'(L)$ be: if $L$ is a list of $K,$ then $H(L).$

1. Suppose that $H(\varepsilon),$ and that for every $p$ and $s,$ if $H(s),$ then $H(p :: s).$
2. *Base.*
   1. $H(\varepsilon)$ [by $\curlywedge$ elimination on the supposition 1], so $H'(\varepsilon)$ [by $\Rightarrow$ introduction].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H'(L)$ (the induction hypothesis).
   3. Suppose that $X :: L$ is a list of $K.$
   4. $X$ is of the kind $K,$ and $L$ is a list of $K$ [C17, part 2, from left to right, from the supposition 3.3].
   5. $H(L)$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from the supposition 3.2].
   6. If $H(L),$ then $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 1 and on 3.4, then $\bigwedge$ elimination, with $X$ for $p$ and $L$ for $s$].
   7. $H(X :: L)$ [by $\Rightarrow$ elimination, from 3.6 and 3.5].
   8. $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   9. If $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   10. For every $X$ and every tuple $L,$ if $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H'(L)$ for every tuple $L$ [C4, from 2.1 and 3.10].
5. Let $s$ be any list of $K.$
6. If $s$ is a list of $K,$ then $H(s)$ [by $\bigwedge$ elimination, from 4, because every list is a tuple].
7. $H(s)$ [by $\Rightarrow$ elimination, from 6 and 5].
8. $H(s)$ for every list $s$ of $K$ [by $\bigwedge$ introduction, from above, announced in 5].
9. If the supposition 1 is true, then $H(s)$ for every list $s$ of $K$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C20 (recursion on lists).** Suppose that $Z$ is a number, a sign or a tuple, and so is $R(X, L, Y)$ for all
$X,$ $Y$ and all tuples $L.$ Then $E(s)$ can be defined for every list $s$ of $K$ so that:

1. $E(\varepsilon)$ is $Z.$
2. $E(p :: s)$ is $R(p, s, E(s)).$

$E$ can also have a second argument, as in T3.

*Proof.* Let $K$ be any kind. Let $E$ be defined by T3: $E(\varepsilon)$ is $Z.$ $E(X :: L)$ is $R(X, L, E(L))$ if
$X :: L$ is a list of $K,$ and $0$ if it is not.

1. $E(\varepsilon)$ is $Z$ [definition of $E$].
2. Let $p$ be any object of the kind $K,$ and $s$ any list of $K.$
3. $p :: s$ is a list of $K$ [C17, part 2, from right to left].
4. $E(p :: s)$ is $R(p, s, E(s))$ [definition of $E,$ from above].
5. $E(p :: s)$ is $R(p, s, E(s))$ for every $p$ and $s$ [by $\bigwedge$ introduction, from above, announced in 2]. ∎

### 1.1.5 Terms and equations

This subsection has seven parts: *Letters for objects* (§1.1.5.1), *Function symbols* (§1.1.5.2), *Terms*
(§1.1.5.3), *How terms are written* (§1.1.5.4), *The value of a term* (§1.1.5.5), *Replacing letters*
(§1.1.5.6), and *Equations* (§1.1.5.7).

From here to §1.1.7, we define the language in which we make exact statements about objects. Like the language
of $\mathbf T,$ it has exact rules, but it belongs to the Description. We call it ***our formal language***. It
consists of marks and of tuples. So what is *given* about tuples also applies to it, and its definition relies on
facts such as C7 and C12. This is why these facts are proved in English, before the language is defined. Our
formal language speaks only about objects, and not about all signs and tuples. The reasons are explained in
§1.1.8.9.

#### 1.1.5.1 Letters for objects

A letter such as $k$ has two uses. In our text, it is a schematic letter (§1.1.1.3), which stands for a number.
But it is also a part of *terms* (Definition 1.1) such as $k\texttt{+1}.$ Terms are tuples, so we must say what
such a part is. A ***letter for objects*** is a triple $(\varphi, n, K)$:

- $\varphi$ is one of the marks $i,$ $j,$ $k,$ $l,$ $m,$ $n,$ $p,$ $q,$ $r,$ $s,$ $t,$ $u$ and $w.$ Here, the marks themselves are meant, and not what they stand for in our text. So $\varphi$ can be the mark $k,$ but not a number for which $k$ stands. The marks are the letters in the first three rows of the table in §1.1.1.3.
- $n$ is a number. It is called the ***index*** of the letter.
- $K$ is a kind. The letter stands for objects of this kind.

The text says which kind is meant. Apart from the kind, letters for objects are written as follows:

| Letter for objects | Written |
|---|---|
| $(\varphi, 0, K)$ | $\varphi$ |
| $(\varphi, n, K),$ where $n$ is not $0$ | $\varphi_n$ |
| $(\varphi, 1, K),$ $(\varphi, 2, K)$ and $(\varphi, 3, K)$ | also $\varphi',$ $\varphi''$ and $\varphi'''$ |

For example, $(k, 2, \text{number})$ is written $k_2$ or $k''.$ Both are the same letter. Since every number can
be an index, there is always a letter that has not been used yet. This is proved in §1.1.7.5 [C29, part 4].

#### 1.1.5.2 Function symbols

A ***function symbol*** is a triple $(\varphi, \Theta, K)$ of a mark $\varphi,$ a tuple $\Theta$ whose
components are kinds, and a kind $K$:

- $\varphi$ is called its ***function mark***.
- $\Theta$ is called its ***domain***. It can be $\varepsilon.$
- $K$ is called its ***codomain***.

The domain and the codomain together are called its ***signature***. In spite of the usual name, a function
symbol is not a symbol in the sense of S1, but a tuple.

**The *given* function symbols** are those in the following table, for every kind $K.$ All others are introduced
by a *function definition* (Definition 1.3):

| Function mark | Domain | Codomain | Stands for |
|---|---|---|---|
| $0$ | $\varepsilon$ | number | the number $0$ |
| $\texttt{+1}$ | $(\text{number})$ | number | the next number |
| one mark for each of the twelve symbols without a number | $\varepsilon$ | symbol | this symbol |
| $\mathsf v,$ $\mathsf U,$ $\mathsf c,$ $\mathsf r$ | $(\text{number})$ | symbol | the symbol with this letter and number |
| $\varepsilon$ | $\varepsilon$ | list of $K$ | the empty list |
| $::$ | $(K, \text{list of } K)$ | list of $K$ | the list with this first entry and rest |

The marks in the table look like what they stand for. A term contains the mark, and stands for the object.

#### 1.1.5.3 Terms

**Definition 1.1 (term).** The ***terms*** are the following tuples, and no others. Each has a kind:

| Term | Its kind | Condition |
|---|---|---|
| a letter for objects $(\varphi, n, K)$ | $K$ | |
| $F :: L$ | the codomain of $F$ | $F$ is a *given* or already introduced function symbol, and $L$ *fits* its domain, as defined below |

A tuple $L$ ***fits*** a domain $\Theta$ in exactly the following two cases:

1. $L$ and $\Theta$ are both $\varepsilon.$
2. $L$ is $X :: L',$ $\Theta$ is $K :: \Theta',$ $X$ is a term of the kind $K,$ and $L'$ fits $\Theta'.$

Whether a tuple is a term depends only on itself and on which of its components are terms. So this is a
definition by recursion on components [C12].

The components of $L$ are called the ***arguments*** of $F$ in the term $F :: L.$ There is one for each component of
the domain, and it has exactly the kind that the domain requires.

**C21 (terms can be read in only one way).**

1. If $(\varphi, n, K)$ is a letter for objects, and $F$ is a function symbol, then $(\varphi, n, K)$ is not $F :: L.$
2. Each term has exactly one kind.
3. If $F :: L$ is a term, where $F$ is a function symbol, then $L$ fits the domain of $F,$ every component of $L$ is a term, and the domain of $F$ is the tuple of the kinds of the components of $L.$

By C7, the parts of a term are determined too: $\varphi,$ $n$ and $K$ in $(\varphi, n, K),$ and $F$ and $L$ in
$F :: L.$

*Proof of part 1.*

1. Let $(\varphi, n, K)$ be any letter for objects, $F$ any function symbol, and $L$ any tuple.
2. Suppose that $(\varphi, n, K)$ is $F :: L.$
3. $\varphi$ is $F,$ and $(n, K)$ is $L$ [C7, part 1, from left to right, from the supposition 2].
4. $\varphi$ is $F$ [by $\curlywedge$ elimination, from above].
5. $\varphi$ is a sign [definition of *letter for objects*].
6. $F$ is a tuple [definition of *function symbol*].
7. If $F$ is a tuple, then $F$ is not a sign [G1].
8. $F$ is not a sign [by $\Rightarrow$ elimination, from 7 and 6].
9. $\varphi$ is not $F$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from 5 and 8].
10. $\sharp$ [by $\Rightarrow$ elimination, from 9 (definitional) and 4].
11. $(\varphi, n, K)$ is not $F :: L$ [by definitional $\Rightarrow$ introduction, from above, which discharges the supposition 2].
12. This holds for all $(\varphi, n, K),$ $F$ and $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* Definition 1.1 gives each term a kind. It remains to show that there is only one.

1. Let $X$ be any term.
2. Suppose that $X$ has the kinds $K$ and $K'.$
3. $X$ is $(\varphi, n, K)$ for some $\varphi$ and $n,$ or $X$ is $F :: L$ for some $F$ and $L,$ where $K$ is the codomain of $F$ [by $\curlywedge$ elimination on the supposition 2, then Definition 1.1].
4. $X$ is $(\varphi', n', K')$ for some $\varphi'$ and $n',$ or $X$ is $F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'$ [by $\curlywedge$ elimination on the supposition 2, then Definition 1.1].
5. Case: $X$ is $(\varphi, n, K)$ for some $\varphi$ and $n.$
   1. Take $\varphi$ and $n$ such that $X$ is $(\varphi, n, K).$
   2. Case: $X$ is $(\varphi', n', K')$ for some $\varphi'$ and $n'.$
      1. Take $\varphi'$ and $n'$ such that $X$ is $(\varphi', n', K').$
      2. $(\varphi, n, K)$ is $(\varphi', n', K')$ [equality, from the choice in 5.1 and the choice in 5.2.1].
      3. $\varphi$ is $\varphi',$ $n$ is $n',$ and $K$ is $K'$ [C7, part 3, from above].
      4. $K$ is $K'$ [by $\curlywedge$ elimination, from above].
      5. $K$ is $K'$ [by $\bigvee$ elimination on the case 5.2, twice, which discharges the choice in 5.2.1, from above. The letters $\varphi'$ and $n'$ are not free in this statement].
   3. Case: $X$ is $F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'.$
      1. Take $F'$ and $L'$ such that $X$ is $F' :: L',$ and $K'$ is the codomain of $F'.$
      2. $(\varphi, n, K)$ is $F' :: L'$ [by $\curlywedge$ elimination on the choice in 5.3.1, then equality, from the choice in 5.1].
      3. $(\varphi, n, K)$ is not $F' :: L'$ [part 1].
      4. $\sharp$ [by $\Rightarrow$ elimination, from 5.3.3 (definitional) and 5.3.2].
      5. $K$ is $K'$ [by $\sharp$ elimination, from above].
      6. $K$ is $K'$ [by $\bigvee$ elimination on the case 5.3, twice, which discharges the choice in 5.3.1, from above. The letters $F'$ and $L'$ are not free in this statement].
   4. $K$ is $K'$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.2.5 and 5.3.6].
   5. $K$ is $K'$ [by $\bigvee$ elimination on the case 5, twice, which discharges the choice in 5.1, from above. The letters $\varphi$ and $n$ are not free in this statement].
6. Case: $X$ is $F :: L$ for some $F$ and $L,$ where $K$ is the codomain of $F.$
   1. Take $F$ and $L$ such that $X$ is $F :: L,$ and $K$ is the codomain of $F.$
   2. Case: $X$ is $(\varphi', n', K')$ for some $\varphi'$ and $n'.$
      1. Take $\varphi'$ and $n'$ such that $X$ is $(\varphi', n', K').$
      2. $(\varphi', n', K')$ is $F :: L$ [by $\curlywedge$ elimination on the choice in 6.1, then equality, from the choice in 6.2.1].
      3. $(\varphi', n', K')$ is not $F :: L$ [part 1].
      4. $\sharp$ [by $\Rightarrow$ elimination, from 6.2.3 (definitional) and 6.2.2].
      5. $K$ is $K'$ [by $\sharp$ elimination, from above].
      6. $K$ is $K'$ [by $\bigvee$ elimination on the case 6.2, twice, which discharges the choice in 6.2.1, from above. The letters $\varphi'$ and $n'$ are not free in this statement].
   3. Case: $X$ is $F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'.$
      1. Take $F'$ and $L'$ such that $X$ is $F' :: L',$ and $K'$ is the codomain of $F'.$
      2. $F :: L$ is $F' :: L'$ [by $\curlywedge$ elimination on the choice in 6.1 and on the choice in 6.3.1, then equality].
      3. $F$ is $F',$ and $L$ is $L'$ [C7, part 1, from left to right, from above].
      4. The codomain of $F$ is the codomain of $F'$ [by $\curlywedge$ elimination on 6.3.3, then equality].
      5. $K$ is $K'$ [by $\curlywedge$ elimination on the choice in 6.1 and on the choice in 6.3.1, then equality, from 6.3.4].
      6. $K$ is $K'$ [by $\bigvee$ elimination on the case 6.3, twice, which discharges the choice in 6.3.1, from above. The letters $F'$ and $L'$ are not free in this statement].
   4. $K$ is $K'$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 6.2.6 and 6.3.6].
   5. $K$ is $K'$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $K$ is $K'$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 5.5 and 6.5].
8. If $X$ has the kinds $K$ and $K',$ then $K$ is $K'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
9. This holds for every term $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* By C4. $D(Z)$ is the kind of $Z$ if $Z$ is a term, and $0$ if it is not. $\bar D(L)$ is defined from
$D$ as in C13. "The assertion for $L$ and $\Theta$" means: every component of $L$ is a term, and $\Theta$ is
$\bar D(L).$ $H(\Theta)$ is: for every tuple $L,$ if $L$ fits $\Theta,$ then the assertion for $L$ and $\Theta.$

1. *Base.*
   1. Let $L$ be any tuple.
   2. Suppose that $L$ fits $\varepsilon.$
   3. $L$ is $\varepsilon$ [definition of *fits*, from the supposition 1.2].
   4. Every component of $\varepsilon$ is a term [C10, part 1].
   5. $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].
   6. Every component of $L$ is a term [equality, from 1.3 and 1.4].
   7. $\varepsilon$ is $\bar D(L)$ [equality, from 1.3 and 1.5].
   8. The assertion for $L$ and $\varepsilon$ [by $\curlywedge$ introduction, from 1.6 and 1.7].
   9. If $L$ fits $\varepsilon,$ then the assertion for $L$ and $\varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   10. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $K$ be anything and $\Theta$ any tuple.
   2. Suppose that $H(\Theta)$ (the induction hypothesis).
   3. Let $L$ be any tuple.
   4. Suppose that $L$ fits $K :: \Theta.$
   5. $L$ is $X :: L'$ for some term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ [definition of *fits*, from the supposition 2.4].
   6. Take a term $X$ of the kind $K$ and a tuple $L'$ that fits $\Theta$ such that $L$ is $X :: L'.$
   7. The assertion for $L'$ and $\Theta$ [by $\curlywedge$ elimination on the choice in 2.6, then $\bigwedge$ elimination, with $L'$ for $L,$ from the supposition 2.2].
   8. $X$ is a term, and every component of $L'$ is a term [by $\curlywedge$ elimination on the choice in 2.6 and on 2.7, then $\curlywedge$ introduction].
   9. Every component of $X :: L'$ is a term [C10, part 2, from right to left, from above].
   10. Every component of $L$ is a term [by $\curlywedge$ elimination on the choice in 2.6, then equality, from 2.9].
   11. $\bar D(X :: L')$ is $D(X) :: \bar D(L')$ [definition of $\bar D$].
   12. $D(X)$ is $K$ [by $\curlywedge$ elimination on the choice in 2.6, then definition of $D$].
   13. $K :: \Theta$ is $\bar D(L)$ [by $\curlywedge$ elimination on the choice in 2.6 and on 2.7, then equality, from 2.11 and 2.12].
   14. The assertion for $L$ and $K :: \Theta$ [by $\curlywedge$ introduction, from 2.10 and 2.13].
   15. The assertion for $L$ and $K :: \Theta$ [by $\bigvee$ elimination on 2.5, twice, which discharges the choice in 2.6, from above. The letters $X$ and $L'$ are not free in this statement].
   16. If $L$ fits $K :: \Theta,$ then the assertion for $L$ and $K :: \Theta$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.4].
   17. $H(K :: \Theta)$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   18. If $H(\Theta),$ then $H(K :: \Theta)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   19. For every $K$ and every tuple $\Theta,$ if $H(\Theta),$ then $H(K :: \Theta)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(\Theta)$ for every tuple $\Theta$ [C4, from 1.10 and 2.19].
4. Let $F$ be any function symbol and $L$ any tuple.
5. Suppose that $F :: L$ is a term.
6. $F :: L$ is a letter for objects, or $F :: L$ is $F' :: L'$ for some $F'$ and $L',$ where $L'$ fits the domain of $F'$ [Definition 1.1, from the supposition 5].
7. Case: $F :: L$ is a letter for objects.
   1. $F :: L$ is not a letter for objects [part 1].
   2. $\sharp$ [by $\Rightarrow$ elimination, from 7.1 (definitional) and the case 7].
   3. $L$ fits the domain of $F$ [by $\sharp$ elimination, from above].
8. Case: $F :: L$ is $F' :: L'$ for some $F'$ and $L',$ where $L'$ fits the domain of $F'.$
   1. Take $F'$ and $L'$ such that $F :: L$ is $F' :: L',$ and $L'$ fits the domain of $F'.$
   2. $F$ is $F',$ and $L$ is $L'$ [by $\curlywedge$ elimination on the choice in 8.1, then C7, part 1, from left to right].
   3. $L$ fits the domain of $F$ [by $\curlywedge$ elimination on 8.2 and on the choice in 8.1, then equality].
   4. $L$ fits the domain of $F$ [by $\bigvee$ elimination on the case 8, twice, which discharges the choice in 8.1, from above. The letters $F'$ and $L'$ are not free in this statement].
9. $L$ fits the domain of $F$ [by $\curlyvee$ elimination on 6. Both cases end with this statement: 7.3 and 8.4].
10. The assertion for $L$ and the domain of $F$ [by $\bigwedge$ elimination, twice, with the domain of $F$ for $\Theta,$ from 3 and 9].
11. $L$ fits the domain of $F,$ and the assertion for $L$ and the domain of $F$ [by $\curlywedge$ introduction, from 9 and 10].
12. If $F :: L$ is a term, then 11 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 5].
13. This holds for every function symbol $F$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 4]. ∎

#### 1.1.5.4 How terms are written

The following table shows how the terms are written:

| Term | Written |
|---|---|
| a letter for objects | as described in §1.1.5.1 |
| $F :: L$ | the function mark of $F,$ directly followed by $L,$ as in $F(X)$ and $F(X, Y).$ If $L$ is $\varepsilon,$ only the function mark is written. |
| $\texttt{+1}(X)$ | $X\texttt{+1}$ |
| $\mathsf v(X)$ | $\mathsf v_X,$ and likewise for $\mathsf U,$ $\mathsf c$ and $\mathsf r$ |
| $::(X, Y)$ | $X :: Y$ |

The kinds are seen from the arguments. For $\varepsilon,$ they are seen from what stands beside it: in
$2 :: \varepsilon,$ it is the empty list of numbers. If nothing shows the kind, then what is said holds for every
kind $K.$

*Parentheses* are added where they are needed to show how a term is built, as in
$2 :: (0 :: \varepsilon).$ The notation $\texttt{+1}$ belongs only to the term directly before it.
So $k\texttt{+1}\texttt{+1}$ is the number after $k\texttt{+1},$ and $F(k)\texttt{+1}$ is the number
after $F(k).$

**Example.** Let $\mathrm{pred}$ be the function symbol $(\mathrm{pred}, (\text{number}), \text{number}).$ Then
$\mathrm{pred}(k)$ is the term $\mathrm{pred} :: (k),$ where $k$ is the letter $(k, 0, \text{number}).$

**Example.** Let $s$ stand for lists of symbols. Then $\mathsf v_{k\texttt{+1}} :: s$ is a term of the
kind list of symbols:

| Step | Term | Kind | Reason |
|---|---|---|---|
| 1 | $k$ | number | it is a letter for numbers |
| 2 | $k\texttt{+1}$ | number | from 1 |
| 3 | $\mathsf v_{k\texttt{+1}}$ | symbol | from 2 |
| 4 | $s$ | list of symbols | it is a letter for lists of symbols |
| 5 | $\mathsf v_{k\texttt{+1}} :: s$ | list of symbols | from 3 and 4 |

But $k :: s$ is not a term, because $k$ has the kind number, and not the kind symbol.

**Example.** Let $F$ have the domain $(\text{number}, \text{symbol}).$

| Written | Is it a term? | Reason |
|---|---|---|
| $F(k\texttt{+1}, \mathsf v_k)$ | yes | $k\texttt{+1}$ has the kind number, and $\mathsf v_k$ the kind symbol |
| $F(\mathsf v_k, k\texttt{+1})$ | no | the first argument must have the kind number |
| $F(k\texttt{+1})$ | no | the rest of the arguments is empty, but the rest of the domain is not |

#### 1.1.5.5 The value of a term

A term stands for an object as soon as it is fixed for which objects its letters
stand. This is made exact as follows.

An ***assignment*** $\alpha$ is a tuple of pairs $(k, p)$ of a letter for objects and an
object of its kind. The ***value*** $Y^\alpha$ of a term $Y$ under $\alpha$ is defined by recursion on
components [C12]:

- If $Y$ is a letter, and $(Y, p)$ is the *first pair for* $Y$ in $\alpha$ (§1.1.3.6), then $Y^\alpha$ is $p.$ If there is none, then $Y^\alpha$ is $0,$ $\lambda$ or $\varepsilon,$ depending on whether the kind of $Y$ is number, symbol, or a kind of lists.
- If $Y$ is $F :: L,$ then $Y^\alpha$ is $\hat F(L^\alpha).$ Here, $L^\alpha$ is the tuple with $Z^\alpha$ in place of each component $Z$ of $L$ [C13], and $\hat F(L^\alpha)$ is the value of $F$ for this tuple.

The *value* $\hat F(M)$ of a function symbol $F$ for a tuple $M$ of objects is found with the table in §1.1.5.2,
or with the definition of $F$ (§1.1.6.6), for every $M$ that *matches* the domain of $F.$ For any other $M,$
$\hat F(M)$ is $0.$ This is never needed [C23, part 7]. A tuple $M$ ***matches*** a domain $\Theta$ in exactly the
following two cases:

1. $M$ and $\Theta$ are both $\varepsilon.$
2. $M$ is $p :: M',$ $\Theta$ is $K :: \Theta',$ $p$ is an object of the kind $K,$ and $M'$ matches $\Theta'.$

That $Y^\alpha$ is always defined, and is an object of the kind of $Y,$ is proved in §1.1.6.7 [C23].

**Example.** Let $\alpha$ be $((k, 2)).$ The value of $k\texttt{+1}$ under $\alpha$ is $3,$ and the value of
$k\texttt{+1} :: \varepsilon$ is the list $(3).$

#### 1.1.5.6 Replacing letters

**Letters in a term.** That a letter for objects $k$ ***stands in*** a term $Y$ is defined by recursion on
components [C12]:

- If $Y$ is a letter, then $k$ stands in $Y$ if $k$ is $Y.$
- If $Y$ is $F :: L,$ then $k$ stands in $Y$ if it stands in a component of $L.$

**Replacing letters.** A ***replacement*** $\sigma$ is a tuple of pairs $(k, X)$ of a letter
for objects and a term of the same kind. The result $Y[\sigma]$ of carrying it out in a term $Y$ is defined by
recursion on components [C12]:

- If $Y$ is a letter, and $(Y, X)$ is the *first pair for* $Y$ in $\sigma$ (§1.1.3.6), then $Y[\sigma]$ is $X.$ If there is none, then $Y[\sigma]$ is $Y.$
- If $Y$ is $F :: L,$ then $Y[\sigma]$ is $F :: L[\sigma].$ Here, $L[\sigma]$ is the tuple with $Z[\sigma]$ in place of each component $Z$ of $L$ [C13].

If $\sigma$ is $((k, X)),$ we write $Y[X/k].$ If $\sigma$ is $((j, X), (k, Z)),$ we write $Y[X/j, Z/k],$ and
likewise for more pairs. All letters are replaced at the same time.

**C22 (replacing letters in a term).** Let $\sigma$ be a replacement.

1. If $L$ fits a domain $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits $\Theta.$
2. If $Y$ is a term, then $Y[\sigma]$ is a term of the same kind as $Y.$

*Proof of part 1.* By C4, where $H(\Theta)$ is: for every tuple $L,$ if $L$ fits $\Theta,$ and $Z[\sigma]$ is a term of
the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits $\Theta.$

1. Let $\sigma$ be any replacement.
2. *Base.*
   1. Let $L$ be any tuple.
   2. Suppose that $L$ fits $\varepsilon,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L.$
   3. $L$ is $\varepsilon$ [by $\curlywedge$ elimination on the supposition 2.2, then definition of *fits*].
   4. $\varepsilon[\sigma]$ is $\varepsilon$ [definition of $L[\sigma]$].
   5. $L[\sigma]$ is $\varepsilon$ [equality, from 2.3 and 2.4].
   6. $L[\sigma]$ fits $\varepsilon$ [definition of *fits*, from above].
   7. If the supposition 2.2 is true, then $L[\sigma]$ fits $\varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   8. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *Step.*
   1. Let $K$ be anything and $\Theta$ any tuple.
   2. Suppose that $H(\Theta)$ (the induction hypothesis).
   3. Let $L$ be any tuple.
   4. Suppose that $L$ fits $K :: \Theta,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L.$
   5. $L$ is $X :: L'$ for some term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ [by $\curlywedge$ elimination on the supposition 3.4, then definition of *fits*].
   6. Take a term $X$ of the kind $K$ and a tuple $L'$ that fits $\Theta$ such that $L$ is $X :: L'.$
   7. $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $X :: L'$ [by $\curlywedge$ elimination on the supposition 3.4 and on the choice in 3.6, then equality].
   8. $X[\sigma]$ is a term of the same kind as $X,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L'$ [C10, part 2, from left to right, from above].
   9. $X[\sigma]$ is a term of the kind $K$ [by $\curlywedge$ elimination on 3.8 and on the choice in 3.6, then equality].
   10. $L'$ fits $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L'$ [by $\curlywedge$ elimination on the choice in 3.6 and on 3.8, then $\curlywedge$ introduction].
   11. If 3.10 is true, then $L'[\sigma]$ fits $\Theta$ [by $\bigwedge$ elimination, with $L'$ for $L,$ from the supposition 3.2].
   12. $L'[\sigma]$ fits $\Theta$ [by $\Rightarrow$ elimination, from 3.11 and 3.10].
   13. $(X :: L')[\sigma]$ is $X[\sigma] :: L'[\sigma]$ [definition of $L[\sigma]$].
   14. $L[\sigma]$ is $X[\sigma] :: L'[\sigma]$ [by $\curlywedge$ elimination on the choice in 3.6, then equality, from 3.13].
   15. $L[\sigma]$ fits $K :: \Theta$ [definition of *fits*, from 3.9, 3.12 and 3.14].
   16. $L[\sigma]$ fits $K :: \Theta$ [by $\bigvee$ elimination on 3.5, twice, which discharges the choice in 3.6, from above. The letters $X$ and $L'$ are not free in this statement].
   17. If the supposition 3.4 is true, then $L[\sigma]$ fits $K :: \Theta$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.4].
   18. $H(K :: \Theta)$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   19. If $H(\Theta),$ then $H(K :: \Theta)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   20. For every $K$ and every tuple $\Theta,$ if $H(\Theta),$ then $H(K :: \Theta)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(\Theta)$ for every tuple $\Theta$ [C4, from 2.8 and 3.20].
5. This holds for every replacement $\sigma$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* Let $\sigma$ be any replacement. The proof is by C11, where $H(Y)$ is the
statement of part 2 for $Y.$

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term.
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1, from the supposition 3].
5. Case: $Y$ is a letter for objects.
   1. $\mathrm{lookup}(Y, \sigma)$ is $0,$ or for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma$ [definition of *replacement*, and C14, part 3].
   2. Case: $\mathrm{lookup}(Y, \sigma)$ is $0.$
      1. $Y[\sigma]$ is $Y$ [definition of $Y[\sigma],$ from the case 5.2].
      2. $Y[\sigma]$ is a term of the same kind as $Y$ [equality, from 5.2.1 and the supposition 3].
   3. Case: for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
      1. Take $X$ such that $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
      2. $Y[\sigma]$ is $X$ [by $\curlywedge$ elimination on the choice in 5.3.1, then definition of $Y[\sigma]$].
      3. $X$ is a term of the same kind as $Y$ [by $\curlywedge$ elimination on the choice in 5.3.1, then definition of *replacement*].
      4. $Y[\sigma]$ is a term of the same kind as $Y$ [equality, from 5.3.2 and 5.3.3].
      5. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\bigvee$ elimination on the case 5.3, which discharges the choice in 5.3.1, from above. The letter $X$ is not free in this statement].
   4. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 5.1. Both cases end with this statement: 5.2.2 and 5.3.5].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. $L$ fits the domain of $F$ [C21, part 3, from the supposition 3 and the choice in 6.1].
   3. Let $Z$ be any component of $L.$
   4. $Z$ is a term [C21, part 3, from the supposition 3, the choice in 6.1 and 6.3].
   5. $Z$ is a tuple [Definition 1.1, from above].
   6. $Z$ is a component of $Y$ [definition of *component*, from the choice in 6.1 and 6.3].
   7. If $Z$ is a term, then $Z[\sigma]$ is a term of the same kind as $Z$ [by $\bigwedge$ elimination, from the supposition 2, 6.5 and 6.6].
   8. $Z[\sigma]$ is a term of the same kind as $Z$ [by $\Rightarrow$ elimination, from 6.7 and 6.4].
   9. $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 6.3].
   10. $L[\sigma]$ fits the domain of $F$ [part 1, from 6.2 and 6.9].
   11. $F :: L[\sigma]$ is a term [Definition 1.1, from the choice in 6.1 and 6.10].
   12. The kind of $F :: L[\sigma]$ is the codomain of $F$ [Definition 1.1, from above].
   13. $Y[\sigma]$ is a term of the same kind as $Y$ [definition of $Y[\sigma],$ from the choice in 6.1, 6.11 and 6.12].
   14. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.4 and 6.14].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

#### 1.1.5.7 Equations

**Definition 1.2 (equation, instance).**

1. An ***equation*** is written $X = Y,$ where $X$ and $Y$ are terms of the same kind. $X$ is its ***left side***, and $Y$ its ***right side***. The equation says that $X$ and $Y$ stand for the same object. It is ***true*** if $X^\alpha$ is $Y^\alpha$ (§1.1.5.5) for every assignment $\alpha.$
2. An ***instance*** of an equation $X = Y$ is an equation $X[\sigma] = Y[\sigma],$ where $\sigma$ is a replacement (§1.1.5.6). So a letter that stands at several places is replaced by the same term at each of them.

**Example.** $k\texttt{+1} = 0$ is an equation. Its sides have different values under every assignment [C2].
$\mathsf v_k = k$ is not an equation, because its sides have different kinds.

**Example.** Let $F$ have one argument, a number, and let its value be a number. Then
$F(k\texttt{+1}) = F(k)\texttt{+1}$ is an equation. If we replace $k$ by $j\texttt{+1},$ we get the
instance $F(j\texttt{+1}\texttt{+1}) = F(j\texttt{+1})\texttt{+1}.$

### 1.1.6 Function definitions

This subsection has eight parts: *What a function definition is* (§1.1.6.1), *Explicit definition* (§1.1.6.2),
*Definition by cases* (§1.1.6.3), *Definition by recursion* (§1.1.6.4), *How function definitions are written*
(§1.1.6.5), *The value of a function* (§1.1.6.6), *Values have the right kind* (§1.1.6.7), and *True equations*
(§1.1.6.8).

#### 1.1.6.1 What a function definition is

Function symbols are introduced one after the other. For each function symbol, the function symbols that have
been introduced before it are called its ***earlier function symbols***. The *given* function symbols (§1.1.5.2)
are earlier than all others.

**Definition 1.3 (function definition, function).** A ***function definition*** introduces one new function
symbol $F$ (§1.1.5.2). The definition consists of one or more equations, called the ***defining equations*** of
$F.$ The definition has one of the three forms that are described in §1.1.6.2, §1.1.6.3 and §1.1.6.4, and each
defining equation fulfills the following conditions:

1. The left side is a term $F :: L$ (Definition 1.1), and $L$ is not $\varepsilon.$ Which arguments are allowed in it is said for each of the three forms. No letter occurs twice in the left side.
2. The right side is a term whose kind is the codomain of $F.$ Every letter in the right side is also in the left side.
3. The right side contains only earlier function symbols. Only the form of §1.1.6.4 allows $F$ itself on the right side, under the conditions stated there.

A ***function*** is a function symbol together with its defining equations. We write the function in
the same way as its function symbol, and speak of the function $F.$

**The defining equations are true.** That is, every instance of a defining equation is true. This is proved in
§1.1.6.8 [C24, parts 4 and 5].

A function is not an object. In particular, it cannot be an argument of a function, and there are no
lists of functions.

#### 1.1.6.2 Explicit definition

An ***explicit definition*** has one defining equation. On the left side, every argument is a
letter.

**Example.** The value of $\mathrm{pair}$ is the list of its two arguments. Both arguments have the
kind $K,$ and the value has the kind list of $K$:

$$\mathrm{pair}(p, q) = p :: (q :: \varepsilon)$$

For example, $\mathrm{pair}(1, 2) = 1 :: (2 :: \varepsilon)$ is an instance of this equation, with
$1$ for $p$ and $2$ for $q.$

#### 1.1.6.3 Definition by cases

In a ***definition by cases***, one of the arguments is the ***case argument***. There is one
defining equation for each form in the row of its kind:

| Kind of the case argument | Forms of the case argument on the left side |
|---|---|
| number | $0,$ and $k\texttt{+1}$ |
| symbol | each of the twelve symbols without a number, $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k,$ and $\mathsf r_k$ |
| list of $K$ | $\varepsilon,$ and $p :: s$ |

On the left side, every other argument is a letter.

**Example.** The value of $\mathrm{pred}$ is the number before its argument, and $0$ for $0.$ The
argument and the value are numbers:

$$\mathrm{pred}(0) = 0 \qquad\qquad \mathrm{pred}(k\texttt{+1}) = k$$

For example, $\mathrm{pred}(2)$ is $1.$ This is the second equation with $1$ for $k,$ because $2$ is
$1\texttt{+1}.$

**Example.** The value of $\mathrm{index}$ is the number of a symbol, and $0$ if the symbol has no
number. The argument is a symbol, and the value is a number. The following table contains the 16
defining equations. The last row stands for twelve of them, one for each symbol without a number:

| Left side | Right side |
|---|---|
| $\mathrm{index}(\mathsf v_k)$ | $k$ |
| $\mathrm{index}(\mathsf U_k)$ | $k$ |
| $\mathrm{index}(\mathsf c_k)$ | $k$ |
| $\mathrm{index}(\mathsf r_k)$ | $k$ |
| $\mathrm{index}(p),$ for each symbol $p$ without a number | $0$ |

For example, $\mathrm{index}(\mathsf v_3)$ is $3,$ and $\mathrm{index}(\lambda)$ is $0.$

#### 1.1.6.4 Definition by recursion

A definition by *recursion* (§1.1.1.1) has the same left sides as a definition by cases. The case argument is
called the ***recursion argument***. It is a number or a list. A term that begins with the new function symbol
$F$ is called a ***recursive call***. The right side of the equation for $k\texttt{+1}$ or for $p :: s$ can
contain recursive calls, under the following conditions:

1. In each recursive call, the recursion argument is the letter $k$ in the equation for $k\texttt{+1},$ and the letter $s$ in the equation for $p :: s.$
2. The other arguments of a recursive call do not contain $F.$

The right side of the equation for $0$ or for $\varepsilon$ contains no recursive calls.

**Example.** The value of $\mathrm{double}$ is twice its argument. The argument and the value are
numbers, and the argument is the recursion argument:

$$\mathrm{double}(0) = 0 \qquad\qquad \mathrm{double}(k\texttt{+1}) = \mathrm{double}(k)\texttt{+1}\texttt{+1}$$

The right side of the second equation contains one recursive call, $\mathrm{double}(k).$ Its
argument is the letter $k,$ as condition 1 requires. The following table shows how
$\mathrm{double}(2)$ is calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $\mathrm{double}(0) = 0$ | first equation |
| 2 | $\mathrm{double}(1) = 0\texttt{+1}\texttt{+1} = 2$ | second equation with $0$ for $k,$ and step 1 |
| 3 | $\mathrm{double}(2) = 2\texttt{+1}\texttt{+1} = 4$ | second equation with $1$ for $k,$ and step 2 |

**Example.** The value of $\mathrm{rev}$ for a list $s$ and $\varepsilon$ is $s$ in reverse order.
Both arguments and the value have the same kind, list of $K.$ The first argument is the recursion
argument:

$$\mathrm{rev}(\varepsilon, t) = t \qquad\qquad \mathrm{rev}(p :: s, t) = \mathrm{rev}(s, p :: t)$$

In the recursive call $\mathrm{rev}(s, p :: t),$ the first argument is the letter $s.$ The second is
the term $p :: t,$ which does not contain $\mathrm{rev}.$ The following table shows how a value is
calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $\mathrm{rev}(1 :: (2 :: \varepsilon), \varepsilon) = \mathrm{rev}(2 :: \varepsilon, 1 :: \varepsilon)$ | second equation with $1$ for $p,$ $2 :: \varepsilon$ for $s,$ and $\varepsilon$ for $t$ |
| 2 | $\mathrm{rev}(2 :: \varepsilon, 1 :: \varepsilon) = \mathrm{rev}(\varepsilon, 2 :: (1 :: \varepsilon))$ | second equation with $2$ for $p,$ $\varepsilon$ for $s,$ and $1 :: \varepsilon$ for $t$ |
| 3 | $\mathrm{rev}(\varepsilon, 2 :: (1 :: \varepsilon)) = 2 :: (1 :: \varepsilon)$ | first equation with $2 :: (1 :: \varepsilon)$ for $t$ |

**What is not allowed.** $F(0) = 0$ and $F(k\texttt{+1}) = F(k\texttt{+1})\texttt{+1}$ are not a
function definition, because the recursion argument in the recursive call is $k\texttt{+1},$ and not
$k.$ No function fulfills the second equation: if $n$ were its value for $k\texttt{+1},$ then $n$
would be $n\texttt{+1}.$

#### 1.1.6.5 How function definitions are written

- The signature is not always stated. It can be seen from the terms on both sides of the equations.
- If the kinds are not fixed by the equations, there is one definition for each possible kind. For
  example, there is one function symbol $\mathrm{pair}$ for each kind $K,$ namely
  $(\mathrm{pair}, (K, K), \text{list of } K).$ All of them have the same mark, and the arguments show
  which one is meant. If nothing shows the kind, then what is said holds for every kind, as
  for $\varepsilon$ (§1.1.5.4).
- A definition can introduce another way to write a function symbol with its arguments, for example
  with a mark between two arguments.

#### 1.1.6.6 The value of a function

**Pairing letters with objects.** Let $L$ be a tuple of letters for objects, and $M$ any tuple. $[L \mapsto M]$ is
the assignment that gives the components of $M$ to the letters in $L,$ in the same order. It is defined by T3, with
$M$ as the second argument, and has a value for all $L$ and $M$:

- $[\varepsilon \mapsto M]$ is $\varepsilon.$
- $[X :: L \mapsto \varepsilon]$ is $\varepsilon.$
- $[X :: L \mapsto Y :: M]$ is $(X, Y) :: [L \mapsto M]$ if $Y$ is an object of the kind of $X.$ If it is not, it is $[L \mapsto M].$

The second case and the last half of the third case are never needed. They make sure that the value is always an
assignment [C23, part 1].

**The values of** $F.$ Let $F$ be introduced by a function definition. The values of all earlier function
symbols have already been defined. For each defining equation, $X$ is its right side. The following says what
$\hat F(M)$ is for every tuple $M$ that matches the domain of $F.$

*Explicit definition.* Let $F :: L$ be the left side. $\hat F(M)$ is $X^\alpha,$ where $\alpha$ is
$[L \mapsto M].$

*Definition by cases or by recursion.* The arguments on each left side are $L_1 \frown (Z :: L_2),$ where $Z$ is
the case argument or recursion argument, and $L_1$ and $L_2$ are tuples of letters. $L$ is $L_1 \frown L_2.$ Let $K$
be the kind of $Z,$ and let $\Theta_1$ and $\Theta_2$ be the tuples of the kinds of the letters in $L_1$ and $L_2.$
The domain of $F$ is $\Theta_1 \frown (K :: \Theta_2)$ [C21, part 3, and C14, part 7]. That $N$ is *a tuple of objects
of the kinds of the other arguments* means that it matches $\Theta_1 \frown \Theta_2.$

If $M$ matches the domain of $F,$ then $\mathrm{split}(L_1, M)$ (§1.1.3.6) is $(q, N)$ for some object $q$ of the kind
$K$ and some tuple $N$ of objects of the kinds of the other arguments [C23, part 2]. $\hat F(M)$ is written
$\hat F\langle q, N \rangle.$ It is $X^\alpha,$ where $X$ and $\alpha$ depend on the form of $q.$

In the following table, $n,$ $p'$ and $s'$ are the objects of which $q$ is built:

| $q$ | Equation for | $\alpha$ | Defined by |
|---|---|---|---|
| the number $0$ | $0$ | $[L \mapsto N]$ | N3 |
| the number $n\texttt{+1}$ | $k\texttt{+1}$ | $(k, n) :: [L \mapsto N]$ | N3 |
| a symbol without a number | this symbol | $[L \mapsto N]$ | S2, S3 |
| the symbol $\mathsf v_n$ | $\mathsf v_k$ | $(k, n) :: [L \mapsto N]$ | S2, S3; likewise for $\mathsf U,$ $\mathsf c$ and $\mathsf r$ |
| the list $\varepsilon$ | $\varepsilon$ | $[L \mapsto N]$ | C20 |
| the list $p' :: s'$ | $p :: s$ | $(p, p') :: ((s, s') :: [L \mapsto N])$ | C20 |

*Recursive calls.* The recursion argument of a recursive call $F :: L'$ is the first component of
$\mathrm{split}(L_1, L').$ It is the letter $k$ or $s$ (§1.1.6.4, condition 1).
Its value under $\alpha$ is $n$ or $s'.$ So for $n\texttt{+1},$ $X^\alpha$ uses only values
$\hat F\langle n, N' \rangle,$ and for $p' :: s',$ only values $\hat F\langle s', N' \rangle.$ $N$ is the second
argument in the sense of N3 and T3. So it can be replaced by another one, namely $N'.$ $X$ is one particular
term, and the clauses that define $Y^\alpha$ reduce its value, component by component, to an expression in $n$ or $s',$
the other values under $\alpha,$ the values of earlier function symbols, and these values of $F.$ This
expression is what N3 and T3 require: it says what $\hat F\langle n\texttt{+1}, N \rangle$ or
$\hat F\langle p' :: s', N \rangle$ is.

#### 1.1.6.7 Values have the right kind

**Terms in a term.** That a term $Z$ *stands in* a term $Y$ is defined as for letters: $Z$ is $Y,$ or $Y$ is
$F :: L,$ and $Z$ stands in a component of $L.$

**C23 (values have the right kind).** $V(F)$ means: if $M$ matches the domain of $F,$ then $\hat F(M)$ is an
object of the kind of the codomain of $F.$

1. If $L$ is a tuple of letters for objects, then $[L \mapsto M]$ is an assignment for every tuple $M.$
2. Let $D(Z)$ be the kind of $Z$ for every term $Z,$ and $\bar D$ as in C13. If $M$ matches $\bar D(L) \frown (K :: \Theta),$ then for some object $q$ of the kind $K$ and some tuple $N$ that matches $\bar D(L) \frown \Theta,$ $\mathrm{split}(L, M)$ is $(q, N).$
3. Let $Y$ be a term, and $\alpha$ an assignment. Suppose that for every term $F' :: L$ that stands in $Y,$ if $L^\alpha$ matches the domain of $F',$ then $\hat F'(L^\alpha)$ is an object of the kind of the codomain of $F'.$ Then $Y^\alpha$ is an object of the kind of $Y.$
4. $V(F)$ for every *given* function symbol $F.$
5. If $F$ is introduced by a function definition, and $V(F')$ for every earlier function symbol $F',$ then $V(F).$
6. $V(F)$ for every function symbol $F.$
7. For every assignment $\alpha,$ $Y^\alpha$ is an object of the kind of $Y$ for every term $Y,$ and $L^\alpha$ matches the domain of $F$ for every term $F :: L.$

*Proof of part 1.* By C4, where $H(L)$ is: if every component of $L$ is a letter for objects, then $[L \mapsto M]$ is an
assignment for every tuple $M.$

1. *Base.*
   1. Let $M$ be any tuple.
   2. $[\varepsilon \mapsto M]$ is $\varepsilon$ [definition of $[L \mapsto M]$].
   3. $\varepsilon$ is an assignment [definition of *assignment*, and C10, part 1].
   4. $[\varepsilon \mapsto M]$ is an assignment [equality, from 1.2 and 1.3].
   5. $[\varepsilon \mapsto M]$ is an assignment for every tuple $M$ [by $\bigwedge$ introduction, from above, announced in 1.1].
   6. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Suppose that every component of $X :: L$ is a letter for objects.
   4. $X$ is a letter for objects, and every component of $L$ is a letter for objects [C10, part 2, from left to right, from the supposition 2.3].
   5. $[L \mapsto M]$ is an assignment for every tuple $M$ [by $\curlywedge$ elimination on 2.4, then $\Rightarrow$ elimination, from the supposition 2.2].
   6. Let $M$ be any tuple.
   7. $M$ is $\varepsilon,$ or $M$ is $Y :: M'$ for some $Y$ and $M'$ [C5].
   8. Case: $M$ is $\varepsilon.$
      1. $[X :: L \mapsto M]$ is $\varepsilon$ [definition of $[L \mapsto M],$ from the case 2.8].
      2. $\varepsilon$ is an assignment [definition of *assignment*, and C10, part 1].
      3. $[X :: L \mapsto M]$ is an assignment [equality, from 2.8.1 and 2.8.2].
   9. Case: $M$ is $Y :: M'$ for some $Y$ and $M'.$
      1. Take $Y$ and $M'$ such that $M$ is $Y :: M'.$
      2. $[L \mapsto M']$ is an assignment [by $\bigwedge$ elimination, with $M'$ for $M,$ from 2.5].
      3. $Y$ is an object of the kind of $X,$ or $Y$ is not an object of the kind of $X$ [C9, because *of the kind* is defined by recursion (§1.1.3.7)].
      4. Case: $Y$ is an object of the kind of $X.$
         1. $[X :: L \mapsto M]$ is $(X, Y) :: [L \mapsto M']$ [definition of $[L \mapsto M],$ from the choice in 2.9.1 and the case 2.9.4].
         2. $X$ is a letter for objects, and $Y$ is an object of the kind of $X$ [by $\curlywedge$ elimination on 2.4, then $\curlywedge$ introduction, from the case 2.9.4].
         3. $(X, Y) :: [L \mapsto M']$ is an assignment [definition of *assignment*, and C10, part 2, from right to left, from 2.9.4.2 and 2.9.2].
         4. $[X :: L \mapsto M]$ is an assignment [equality, from 2.9.4.1 and 2.9.4.3].
      5. Case: $Y$ is not an object of the kind of $X.$
         1. $[X :: L \mapsto M]$ is $[L \mapsto M']$ [definition of $[L \mapsto M],$ from the choice in 2.9.1 and the case 2.9.5].
         2. $[X :: L \mapsto M]$ is an assignment [equality, from 2.9.2 and 2.9.5.1].
      6. $[X :: L \mapsto M]$ is an assignment [by $\curlyvee$ elimination on 2.9.3. Both cases end with this statement: 2.9.4.4 and 2.9.5.2].
      7. $[X :: L \mapsto M]$ is an assignment [by $\bigvee$ elimination on the case 2.9, twice, which discharges the choice in 2.9.1, from above. The letters $Y$ and $M'$ are not free in this statement].
   10. $[X :: L \mapsto M]$ is an assignment [by $\curlyvee$ elimination on 2.7. Both cases end with this statement: 2.8.3 and 2.9.7].
   11. $[X :: L \mapsto M]$ is an assignment for every tuple $M$ [by $\bigwedge$ introduction, from above, announced in 2.6].
   12. $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.3].
   13. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   14. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.6 and 2.14]. ∎

*Proof of part 2.* By C4, where $H(L)$ is: for every $M,$ if $M$ matches $\bar D(L) \frown (K :: \Theta),$ then the
assertion for $L$ and $M.$ This assertion means: for some object $q$ of the kind $K$ and some tuple $N$ that
matches $\bar D(L) \frown \Theta,$ $\mathrm{split}(L, M)$ is $(q, N).$

1. Let $K$ be any kind and $\Theta$ any tuple.
2. *Base.*
   1. Let $M$ be any tuple that matches $\bar D(\varepsilon) \frown (K :: \Theta).$
   2. $\bar D(\varepsilon) \frown (K :: \Theta)$ is $K :: \Theta,$ and $\bar D(\varepsilon) \frown \Theta$ is $\Theta$ [definition of $\bar D$ and of $L \frown M$].
   3. $M$ matches $K :: \Theta$ [by $\curlywedge$ elimination on 2.2, then equality, from 2.1].
   4. $M$ is $q :: N$ for some object $q$ of the kind $K$ and some tuple $N$ that matches $\Theta$ [definition of *matches*, from above].
   5. Take an object $q$ of the kind $K$ and a tuple $N$ that matches $\Theta$ such that $M$ is $q :: N.$
   6. $\mathrm{split}(\varepsilon, M)$ is $(q, N)$ [by $\curlywedge$ elimination on the choice in 2.5, then definition of $\mathrm{split}$].
   7. $N$ matches $\bar D(\varepsilon) \frown \Theta$ [by $\curlywedge$ elimination on 2.2 and on the choice in 2.5, then equality].
   8. The assertion for $\varepsilon$ and $M$ [by $\curlywedge$ elimination on the choice in 2.5, then $\bigvee$ introduction, twice, from 2.6 and 2.7].
   9. The assertion for $\varepsilon$ and $M$ [by $\bigvee$ elimination on 2.4, twice, which discharges the choice in 2.5, from above. The letters $q$ and $N$ are not free in this statement].
   10. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $M$ be any tuple that matches $\bar D(X :: L) \frown (K :: \Theta).$
   4. $\bar D(X :: L) \frown (K :: \Theta)$ is $D(X) :: (\bar D(L) \frown (K :: \Theta))$ [definition of $\bar D$ and of $L \frown M$].
   5. $M$ matches $D(X) :: (\bar D(L) \frown (K :: \Theta))$ [equality, from 3.3 and 3.4].
   6. $M$ is $p :: M'$ for some object $p$ of the kind $D(X)$ and some tuple $M'$ that matches $\bar D(L) \frown (K :: \Theta)$ [definition of *matches*, from above].
   7. Take an object $p$ of the kind $D(X)$ and a tuple $M'$ that matches $\bar D(L) \frown (K :: \Theta)$ such that $M$ is $p :: M'.$
   8. The assertion for $L$ and $M'$ [by $\curlywedge$ elimination on the choice in 3.7, then $\bigwedge$ elimination, with $M'$ for $M,$ from the supposition 3.2].
   9. Take an object $q$ of the kind $K$ and a tuple $N$ that matches $\bar D(L) \frown \Theta$ such that $\mathrm{split}(L, M')$ is $(q, N).$
   10. $\mathrm{split}(X :: L, M)$ is $(q, p :: N)$ [by $\curlywedge$ elimination on the choice in 3.7 and on the choice in 3.9, then definition of $\mathrm{split}$].
   11. $p :: N$ matches $D(X) :: (\bar D(L) \frown \Theta)$ [by $\curlywedge$ elimination on the choice in 3.7 and on the choice in 3.9, then definition of *matches*].
   12. $\bar D(X :: L) \frown \Theta$ is $D(X) :: (\bar D(L) \frown \Theta)$ [definition of $\bar D$ and of $L \frown M$].
   13. $p :: N$ matches $\bar D(X :: L) \frown \Theta$ [equality, from 3.11 and 3.12].
   14. The assertion for $X :: L$ and $M$ [by $\curlywedge$ elimination on the choice in 3.9, then $\bigvee$ introduction, twice, with $p :: N$ for $N,$ from 3.10 and 3.13].
   15. The assertion for $X :: L$ and $M$ [by $\bigvee$ elimination on 3.8, twice, which discharges the choice in 3.9, from above. The letters $q$ and $N$ are not free in this statement].
   16. The assertion for $X :: L$ and $M$ [by $\bigvee$ elimination on 3.6, twice, which discharges the choice in 3.7, from above. The letters $p$ and $M'$ are not free in this statement].
   17. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   18. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   19. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.10 and 3.19].
5. This holds for every kind $K$ and every tuple $\Theta$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* Let $\alpha$ be any assignment. The proof is by C11, where $H(Y)$ is the statement of part 3 for
$Y.$ "The supposition of part 3" is its second sentence.

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term, and that the supposition of part 3 is true for $Y.$
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
5. Case: $Y$ is a letter for objects.
   1. $\mathrm{lookup}(Y, \alpha)$ is $0,$ or for some $X,$ $\mathrm{lookup}(Y, \alpha)$ is $(Y, X),$ and $(Y, X)$ is a component of $\alpha$ [definition of *assignment*, and C14, part 3].
   2. Case: $\mathrm{lookup}(Y, \alpha)$ is $0.$
      1. $0$ is a number [N1].
      2. $\lambda$ is a symbol [S2].
      3. $\varepsilon$ is a list of every kind [C17, part 1].
      4. $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from the case 5.2, 5.2.1, 5.2.2 and 5.2.3].
   3. Case: for some $X,$ $\mathrm{lookup}(Y, \alpha)$ is $(Y, X),$ and $(Y, X)$ is a component of $\alpha.$
      1. Take $X$ such that $\mathrm{lookup}(Y, \alpha)$ is $(Y, X),$ and $(Y, X)$ is a component of $\alpha.$
      2. $Y^\alpha$ is $X$ [by $\curlywedge$ elimination on the choice in 5.3.1, then definition of $Y^\alpha$].
      3. $X$ is an object of the kind of $Y$ [by $\curlywedge$ elimination on the choice in 5.3.1, then definition of *assignment*].
      4. $Y^\alpha$ is an object of the kind of $Y$ [equality, from 5.3.2 and 5.3.3].
      5. $Y^\alpha$ is an object of the kind of $Y$ [by $\bigvee$ elimination on the case 5.3, which discharges the choice in 5.3.1, from above. The letter $X$ is not free in this statement].
   4. $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 5.1. Both cases end with this statement: 5.2.4 and 5.3.5].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. $L$ fits the domain of $F$ [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 6.1].
   3. Let $Z$ be any component of $L.$
   4. $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 6.1 and 6.3].
   5. $Z$ is a tuple [Definition 1.1, from above].
   6. Every term that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 6.1 and 6.3].
   7. Let $F' :: L'$ be any term that stands in $Z.$
   8. $F' :: L'$ stands in $Y$ [by $\bigwedge$ elimination, from 6.6 and 6.7].
   9. If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 6.8].
   10. The supposition of part 3 is true for $Z$ [by $\bigwedge$ introduction, from above, announced in 6.7].
   11. $Z$ is a term, and the supposition of part 3 is true for $Z$ [by $\curlywedge$ introduction, from 6.4 and 6.10].
   12. $Z$ is a component of $Y$ [definition of *component*, from the choice in 6.1 and 6.3].
   13. If 6.11 is true, then $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, from the supposition 2, 6.5 and 6.12].
   14. $Z^\alpha$ is an object of the kind of $Z$ [by $\Rightarrow$ elimination, from 6.13 and 6.11].
   15. $Z^\alpha$ is an object of the kind of $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 6.3].
   16. $L^\alpha$ matches the domain of $F$ [the steps of C22, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 6.2 and 6.15].
   17. If $L^\alpha$ matches the domain of $F,$ then $\hat F(L^\alpha)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, because $Y$ stands in $Y$].
   18. $\hat F(L^\alpha)$ is an object of the kind of the codomain of $F$ [by $\Rightarrow$ elimination, from 6.17 and 6.16].
   19. $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from the choice in 6.1 and 6.18].
   20. $Y^\alpha$ is an object of the kind of $Y$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.4 and 6.20].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 4.* The cases are the six rows of the table in §1.1.5.2.

1. Let $F$ be any *given* function symbol, and let $M$ be any tuple that matches the domain of $F.$
2. The function mark of $F$ is $0,$ or it is the mark for a symbol without a number, or it is $\varepsilon,$ or it is $\texttt{+1},$ or it is $\mathsf v,$ $\mathsf U,$ $\mathsf c$ or $\mathsf r,$ or it is $::$ [the table in §1.1.5.2].
3. Case: it is $0.$
   1. $\hat F(M)$ is $0,$ and the codomain of $F$ is number [the table in §1.1.5.2, from the case 3].
   2. $0$ is a number [N1].
   3. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 3.1, then equality, from 3.2].
4. Case: it is the mark for a symbol without a number.
   1. $\hat F(M)$ is this symbol, and the codomain of $F$ is symbol [the table in §1.1.5.2, from the case 4].
   2. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 4.1, then S2].
5. Case: it is $\varepsilon.$
   1. $\hat F(M)$ is $\varepsilon,$ and the codomain of $F$ is list of $K$ for some kind $K$ [the table in §1.1.5.2, from the case 5].
   2. Take a kind $K$ such that the codomain of $F$ is list of $K.$
   3. $\varepsilon$ is a list of $K$ [C17, part 1].
   4. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 5.2, then equality, from 5.3].
   5. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 5.1, which discharges the choice in 5.2, from above. The letter $K$ is not free in this statement].
6. Case: it is $\texttt{+1}.$
   1. The domain of $F$ is $(\text{number}),$ and its codomain is number [the table in §1.1.5.2, from the case 6].
   2. $M$ matches $(\text{number})$ [by $\curlywedge$ elimination on 6.1, then equality, from 1].
   3. $M$ is $n :: M'$ for some number $n$ and some tuple $M'$ that matches $\varepsilon$ [definition of *matches*, from above].
   4. Take a number $n$ and a tuple $M'$ that matches $\varepsilon$ such that $M$ is $n :: M'.$
   5. $M'$ is $\varepsilon$ [by $\curlywedge$ elimination on the choice in 6.4, then definition of *matches*].
   6. $M$ is $(n)$ [by $\curlywedge$ elimination on the choice in 6.4, then equality, from 6.5].
   7. $\hat F(M)$ is $n\texttt{+1}$ [the table in §1.1.5.2, from the case 6 and 6.6].
   8. $n\texttt{+1}$ is a number [by $\curlywedge$ elimination on the choice in 6.4, then N1].
   9. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 6.1, then equality, from 6.7 and 6.8].
   10. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 6.3, twice, which discharges the choice in 6.4, from above. The letters $n$ and $M'$ are not free in this statement].
7. Case: it is $\mathsf v,$ $\mathsf U,$ $\mathsf c$ or $\mathsf r.$
   1. $\hat F(M)$ is an object of the kind of the codomain of $F$ [the steps 6.1 to 6.10, with *symbol* for *number* as the codomain, with $\mathsf v_n,$ $\mathsf U_n,$ $\mathsf c_n$ or $\mathsf r_n$ for $n\texttt{+1},$ and with S2 for N1].
8. Case: it is $::.$
   1. For some kind $K,$ the domain of $F$ is $(K, \text{list of } K),$ and its codomain is list of $K$ [the table in §1.1.5.2, from the case 8].
   2. Take a kind $K$ such that the domain of $F$ is $(K, \text{list of } K),$ and its codomain is list of $K.$
   3. $M$ matches $(K, \text{list of } K)$ [by $\curlywedge$ elimination on the choice in 8.2, then equality, from 1].
   4. $M$ is $p :: M'$ for some object $p$ of the kind $K$ and some tuple $M'$ that matches $(\text{list of } K)$ [definition of *matches*, from above].
   5. Take an object $p$ of the kind $K$ and a tuple $M'$ that matches $(\text{list of } K)$ such that $M$ is $p :: M'.$
   6. $M'$ is $s :: M''$ for some list $s$ of $K$ and some tuple $M''$ that matches $\varepsilon$ [by $\curlywedge$ elimination on the choice in 8.5, then definition of *matches*].
   7. Take a list $s$ of $K$ and a tuple $M''$ that matches $\varepsilon$ such that $M'$ is $s :: M''.$
   8. $M''$ is $\varepsilon$ [by $\curlywedge$ elimination on the choice in 8.7, then definition of *matches*].
   9. $M$ is $(p, s)$ [by $\curlywedge$ elimination on the choice in 8.5 and on the choice in 8.7, then equality, from 8.8].
   10. $\hat F(M)$ is $p :: s$ [the table in §1.1.5.2, from the case 8 and 8.9].
   11. $p$ is of the kind $K,$ and $s$ is a list of $K$ [by $\curlywedge$ elimination on the choice in 8.5 and on the choice in 8.7, then $\curlywedge$ introduction].
   12. $p :: s$ is a list of $K$ [C17, part 2, from right to left, from above].
   13. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 8.2, then equality, from 8.10 and 8.12].
   14. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 8.6, twice, which discharges the choice in 8.7, from above. The letters $s$ and $M''$ are not free in this statement].
   15. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 8.4, twice, which discharges the choice in 8.5, from above. The letters $p$ and $M'$ are not free in this statement].
   16. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 8.1, which discharges the choice in 8.2, from above. The letter $K$ is not free in this statement].
9. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlyvee$ elimination on 2, five times. All cases end with this statement: 3.3, 4.2, 5.5, 6.10, 7.1 and 8.16].
10. $V(F)$ for every *given* function symbol $F$ [by $\bigwedge$ introduction, twice, from above, announced in 1]. ∎

*Proof of part 5.*

1. Let $F$ be any function symbol that is introduced by a function definition.
2. Suppose that $V(F')$ for every earlier function symbol $F'$ of $F.$
3. The definition is explicit, or it is by cases or by recursion [Definition 1.3].
4. Case: the definition is explicit. $F :: L$ is the left side of its defining equation, and $X$ the right side.
   1. Let $M$ be any tuple that matches the domain of $F,$ and let $\alpha$ be $[L \mapsto M].$
   2. $\alpha$ is an assignment [part 1].
   3. Let $F' :: L'$ be any term that stands in $X.$
   4. $F'$ is earlier than $F$ [Definition 1.3, from above].
   5. $V(F')$ [by $\bigwedge$ elimination, from the supposition 2 and 4.4].
   6. If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L'^\alpha$ for $M,$ from above].
   7. This holds for every term $F' :: L'$ that stands in $X$ [by $\bigwedge$ introduction, from above, announced in 4.3].
   8. $X^\alpha$ is an object of the kind of $X$ [part 3, from 4.2 and 4.7].
   9. $\hat F(M)$ is $X^\alpha$ [definition of the values of $F,$ from 4.1].
   10. The kind of $X$ is the codomain of $F$ [Definition 1.3].
   11. $\hat F(M)$ is an object of the kind of the codomain of $F$ [equality, from 4.8, 4.9 and 4.10].
   12. $V(F)$ [by $\bigwedge$ introduction, from above, announced in 4.1].
5. Case: the definition is by cases or by recursion. That $F$ is *right for* $q$ means: for every tuple $N$ of objects of the kinds of the other arguments, $\hat F\langle q, N \rangle$ is an object of the kind of the codomain of $F.$
   1. The kind of the case argument is number, or it is symbol, or it is list of $K$ for some kind $K$ [definition of *kind*].
   2. Case: it is number.
      1. $F$ is right for $0$ [the steps 4.1 to 4.12, with $N$ for $M,$ $\hat F\langle 0, N \rangle$ for $\hat F(M),$ and the right side of the equation for $0$ for $X.$ This right side contains no recursive call].
      2. Let $n$ be any number.
      3. Suppose that $F$ is right for $n$ (the induction hypothesis).
      4. Let $N$ be any tuple of objects of the kinds of the other arguments, let $X$ be the right side of the equation for $k\texttt{+1},$ and let $\alpha$ be $(k, n) :: [L \mapsto N].$
      5. $\alpha$ is an assignment [definition of *assignment*, part 1, and C10, part 2, from right to left].
      6. Let $F' :: L'$ be any term that stands in $X.$
      7. Suppose that $L'^\alpha$ matches the domain of $F'.$
      8. $F'$ is earlier than $F,$ or $F'$ is $F$ [Definition 1.3, from above].
      9. Case: $F'$ is earlier than $F.$
         1. $V(F')$ [by $\bigwedge$ elimination, from the supposition 2 and the case 5.2.9].
         2. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L'^\alpha$ for $M,$ from 5.2.9.1 and the supposition 5.2.7].
      10. Case: $F'$ is $F.$
          1. $\mathrm{split}(L_1, L')$ is $(k, L'')$ for some $L''$ [§1.1.6.4, condition 1, from the case 5.2.10].
          2. Take $L''$ such that $\mathrm{split}(L_1, L')$ is $(k, L'').$
          3. $\mathrm{split}(L_1, L'^\alpha)$ is $(k^\alpha, L''^\alpha)$ [C14, part 9, from the choice in 5.2.10.2].
          4. $k^\alpha$ is $n$ [definition of $Y^\alpha,$ from 5.2.4].
          5. $\mathrm{split}(L_1, L'^\alpha)$ is $(q, N')$ for some $q$ and some tuple $N'$ of objects of the kinds of the other arguments [part 2, from the supposition 5.2.7 and the case 5.2.10].
          6. Take $q$ and a tuple $N'$ of objects of the kinds of the other arguments such that $\mathrm{split}(L_1, L'^\alpha)$ is $(q, N').$
          7. $(k^\alpha, L''^\alpha)$ is $(q, N')$ [by $\curlywedge$ elimination on the choice in 5.2.10.6, then equality, from 5.2.10.3].
          8. $k^\alpha$ is $q,$ and $L''^\alpha$ is $N'$ [C7, part 2, from above].
          9. $\mathrm{split}(L_1, L'^\alpha)$ is $(n, N')$ [by $\curlywedge$ elimination on 5.2.10.8, then equality, from 5.2.10.3 and 5.2.10.4].
          10. $\hat F'(L'^\alpha)$ is $\hat F\langle n, N' \rangle$ [definition of $\hat F\langle q, N \rangle,$ from the supposition 5.2.7, the case 5.2.10 and 5.2.10.9].
          11. $\hat F\langle n, N' \rangle$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 5.2.10.6, then $\bigwedge$ elimination, with $N'$ for $N,$ from the supposition 5.2.3].
          12. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [equality, from 5.2.10.10, 5.2.10.11 and the case 5.2.10].
          13. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigvee$ elimination on 5.2.10.5, twice, which discharges the choice in 5.2.10.6, from above. The letters $q$ and $N'$ are not free in this statement].
          14. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigvee$ elimination on 5.2.10.1, which discharges the choice in 5.2.10.2, from above. The letter $L''$ is not free in this statement].
      11. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlyvee$ elimination on 5.2.8. Both cases end with this statement: 5.2.9.2 and 5.2.10.14].
      12. If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.2.7].
      13. This holds for every term $F' :: L'$ that stands in $X$ [by $\bigwedge$ introduction, from above, announced in 5.2.6].
      14. $X^\alpha$ is an object of the kind of $X$ [part 3, from 5.2.5 and 5.2.13].
      15. $\hat F\langle n\texttt{+1}, N \rangle$ is $X^\alpha$ [definition of $\hat F\langle q, N \rangle,$ from 5.2.4].
      16. The kind of $X$ is the codomain of $F$ [Definition 1.3].
      17. $\hat F\langle n\texttt{+1}, N \rangle$ is an object of the kind of the codomain of $F$ [equality, from 5.2.14, 5.2.15 and 5.2.16].
      18. $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, from above, announced in 5.2.4].
      19. If $F$ is right for $n,$ then $F$ is right for $n\texttt{+1}$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.2.3].
      20. For every number $n,$ if $F$ is right for $n,$ then $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, from above, announced in 5.2.2].
      21. $F$ is right for every number $q$ [N2, from 5.2.1 and 5.2.20].
      22. $F$ is right for every $q$ of the kind of the case argument [equality, from the case 5.2 and 5.2.21].
   3. Case: it is symbol.
      1. $F$ is right for every symbol $q$ [the steps 4.1 to 4.12, for each form of symbols in S2, with $N$ for $M,$ $\hat F\langle q, N \rangle$ for $\hat F(M),$ the right side of the equation for this form for $X,$ and the assignment in the table of §1.1.6.6 for $\alpha.$ No equation contains a recursive call].
      2. $F$ is right for every $q$ of the kind of the case argument [equality, from the case 5.3 and 5.3.1].
   4. Case: it is list of $K$ for some kind $K.$
      1. Take a kind $K$ such that the kind of the case argument is list of $K.$
      2. $F$ is right for every list $q$ of $K$ [the steps 5.2.1 to 5.2.21, with $\varepsilon$ for $0,$ $p' :: s'$ for $n\texttt{+1},$ $s'$ for $n,$ $s$ for $k,$ $(p, p') :: ((s, s') :: [L \mapsto N])$ for $\alpha,$ and C19 for N2].
      3. $F$ is right for every $q$ of the kind of the case argument [equality, from the choice in 5.4.1 and 5.4.2].
      4. $F$ is right for every $q$ of the kind of the case argument [by $\bigvee$ elimination on the case 5.4, which discharges the choice in 5.4.1, from above. The letter $K$ is not free in this statement].
   5. $F$ is right for every $q$ of the kind of the case argument [by $\curlyvee$ elimination on 5.1, twice. All cases end with this statement: 5.2.22, 5.3.2 and 5.4.4].
   6. Let $M$ be any tuple that matches the domain of $F.$
   7. $\hat F(M)$ is $\hat F\langle q, N \rangle$ for some $q$ of the kind of the case argument and some tuple $N$ of objects of the kinds of the other arguments [part 2, and definition of $\hat F\langle q, N \rangle,$ from above].
   8. Take $q$ of the kind of the case argument and a tuple $N$ of objects of the kinds of the other arguments such that $\hat F(M)$ is $\hat F\langle q, N \rangle.$
   9. $\hat F\langle q, N \rangle$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 5.8, then $\bigwedge$ elimination, twice, from 5.5].
   10. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 5.8, then equality, from 5.9].
   11. $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 5.7, twice, which discharges the choice in 5.8, from above. The letters $q$ and $N$ are not free in this statement].
   12. $V(F)$ [by $\bigwedge$ introduction, from above, announced in 5.6].
6. $V(F)$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.12 and 5.12].
7. If $V(F')$ for every earlier function symbol $F'$ of $F,$ then $V(F)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. This holds for every function symbol $F$ that is introduced by a function definition [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 6.* By N2, where $H(n)$ is: $V(F)$ for every *given* function symbol $F,$ and for those of the first
$n$ function definitions. Definitions that differ only in the kinds (§1.1.6.5) count as one here.

1. *Base.*
   1. $H(0)$ [part 4].
2. *Step.*
   1. Let $n$ be any number.
   2. Suppose that $H(n)$ (the induction hypothesis).
   3. $V(F)$ for the function symbols $F$ of the next function definition, if there is one [part 5, from the supposition 2.2].
   4. $H(n\texttt{+1})$ [by $\curlywedge$ elimination on the supposition 2.2, then $\curlywedge$ introduction, from 2.3].
   5. If $H(n),$ then $H(n\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   6. For every $n,$ if $H(n),$ then $H(n\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(n)$ for every number $n$ [N2, from 1.1 and 2.6].
4. Let $F$ be any function symbol.
5. For some number $n,$ $F$ is *given* or belongs to the first $n$ function definitions [§1.1.6.1].
6. Take a number $n$ such that $F$ is *given* or belongs to the first $n$ function definitions.
7. $H(n)$ [by $\bigwedge$ elimination, from 3].
8. $V(F)$ [by $\bigwedge$ elimination, from 7 and the choice in 6].
9. $V(F)$ [by $\bigvee$ elimination on 5, which discharges the choice in 6, from above. The letter $n$ is not free in this statement].
10. $V(F)$ for every function symbol $F$ [by $\bigwedge$ introduction, from above, announced in 4]. ∎

*Proof of part 7.*

1. Let $Y$ be any term, and $\alpha$ any assignment.
2. Let $F' :: L$ be any term that stands in $Y.$
3. $V(F')$ [part 6].
4. If $L^\alpha$ matches the domain of $F',$ then $\hat F'(L^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L^\alpha$ for $M,$ from above].
5. This holds for every term $F' :: L$ that stands in $Y$ [by $\bigwedge$ introduction, from above, announced in 2].
6. $Y^\alpha$ is an object of the kind of $Y$ [part 3, from above].
7. This holds for every term $Y$ and every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 1].
8. Let $F :: L$ be any term, and $\alpha$ any assignment.
9. $L$ fits the domain of $F,$ and every component of $L$ is a term [C21, part 3, from above].
10. Let $Z$ be any component of $L.$
11. $Z$ is a term [by $\curlywedge$ elimination on 9, then $\bigwedge$ elimination, from 10].
12. $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, twice, from 7 and 11].
13. This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 10].
14. $L^\alpha$ matches the domain of $F$ [the steps of C22, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 9 and 13].
15. This holds for every term $F :: L$ and every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 8].
16. For every assignment $\alpha,$ $Y^\alpha$ is an object of the kind of $Y$ for every term $Y,$ and $L^\alpha$ matches the domain of $F$ for every term $F :: L$ [by $\curlywedge$ introduction, from 7 and 15]. ∎

#### 1.1.6.8 True equations

**C24 (true equations).** Let $\alpha$ and $\beta$ be assignments, $Y$ a term, and $\sigma$ a replacement.

1. If $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha$ is $Y^\beta.$
2. If $k$ is a component of a tuple $L$ of letters for objects, then the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$
3. If $\beta$ is $\sigma^\alpha \frown \alpha,$ then $Y[\sigma]^\alpha$ is $Y^\beta.$ Here, $\sigma^\alpha$ is $\sigma$ with $(k, X^\alpha)$ in place of each pair $(k, X).$
4. Every defining equation is *true* (Definition 1.2).
5. Every instance of a true equation is true.

*Proof of part 1.* Let $\alpha$ and $\beta$ be any assignments. The proof is by C11, where $H(Y)$ is: if $Y$ is a
term, and $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha$ is $Y^\beta.$

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term, and that $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y.$
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
5. Case: $Y$ is a letter for objects.
   1. $Y$ stands in $Y$ [definition of *stands in*].
   2. $Y^\alpha$ is $Y^\beta$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, with $Y$ for $k,$ from 5.1].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. Let $Z$ be any component of $L.$
   3. $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 6.1 and 6.2].
   4. $Z$ is a tuple [Definition 1.1, from above].
   5. Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 6.1 and 6.2].
   6. Let $k$ be any letter that stands in $Z.$
   7. $k$ stands in $Y$ [by $\bigwedge$ elimination, from 6.5 and 6.6].
   8. $k^\alpha$ is $k^\beta$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 6.7].
   9. $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, from above, announced in 6.6].
   10. $Z$ is a component of $Y$ [definition of *component*, from the choice in 6.1 and 6.2].
   11. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 6.4 and 6.10].
   12. $Z$ is a term, and $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Z$ [by $\curlywedge$ introduction, from 6.3 and 6.9].
   13. $Z^\alpha$ is $Z^\beta$ [by $\Rightarrow$ elimination, from 6.11 and 6.12].
   14. $Z^\alpha$ is $Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 6.2].
   15. $L^\alpha$ is $L^\beta$ [C13, part 1, from above].
   16. $Y^\alpha$ is $Y^\beta$ [definition of $Y^\alpha,$ from the choice in 6.1 and 6.15].
   17. $Y^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $Y^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.2 and 6.17].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 2.* By C4, where $H(L)$ is: if every component of $L$ is a letter for objects, then for every component
$k$ of $L,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$

1. Let $\alpha$ be any assignment.
2. *Base.*
   1. For every component $k$ of $\varepsilon,$ the value of $k$ under $[\varepsilon \mapsto \varepsilon^\alpha]$ is $k^\alpha$ [C10, part 1].
   2. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Suppose that every component of $X :: L$ is a letter for objects.
   4. $X$ is a letter for objects, and every component of $L$ is a letter for objects [C10, part 2, from left to right, from the supposition 3.3].
   5. For every component $k$ of $L,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [by $\curlywedge$ elimination on 3.4, then $\Rightarrow$ elimination, from the supposition 3.2].
   6. $X^\alpha$ is an object of the kind of $X$ [by $\curlywedge$ elimination on 3.4, then C23, part 7].
   7. $(X :: L)^\alpha$ is $X^\alpha :: L^\alpha$ [definition of $L^\alpha$].
   8. $[X :: L \mapsto X^\alpha :: L^\alpha]$ is $(X, X^\alpha) :: [L \mapsto L^\alpha]$ [definition of $[L \mapsto M],$ from 3.6].
   9. $[X :: L \mapsto (X :: L)^\alpha]$ is $(X, X^\alpha) :: [L \mapsto L^\alpha]$ [equality, from 3.7 and 3.8].
   10. Let $k$ be any component of $X :: L.$
   11. $X$ is $k,$ or $X$ is not $k$ [C9].
   12. Case: $X$ is $k.$
       1. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $X^\alpha$ [definition of $Y^\alpha,$ from 3.9 and the case 3.12].
       2. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [equality, from 3.12.1 and the case 3.12].
   13. Case: $X$ is not $k.$
       1. $k$ is $X,$ or $k$ is a component of $L$ [definition of *component*, from 3.10].
       2. Case: $k$ is $X.$
          1. $X$ is $k$ [equality, from the case 3.13.2].
          2. $\sharp$ [by $\Rightarrow$ elimination, from the case 3.13 (definitional) and 3.13.2.1].
          3. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\sharp$ elimination, from above].
       3. Case: $k$ is a component of $L.$
          1. The value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [by $\bigwedge$ elimination, from 3.5 and the case 3.13.3].
          2. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is its value under $[L \mapsto L^\alpha]$ [definition of $Y^\alpha,$ from 3.9 and the case 3.13].
          3. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [equality, from 3.13.3.1 and 3.13.3.2].
       4. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\curlyvee$ elimination on 3.13.1. Both cases end with this statement: 3.13.2.3 and 3.13.3.3].
   14. The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\curlyvee$ elimination on 3.11. Both cases end with this statement: 3.12.2 and 3.13.4].
   15. This holds for every component $k$ of $X :: L$ [by $\bigwedge$ introduction, from above, announced in 3.10].
   16. $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   17. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   18. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [C4, from 2.2 and 3.18].
5. This holds for every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* Let $\alpha$ and $\beta$ be any assignments and $\sigma$ any replacement, where $\beta$ is
$\sigma^\alpha \frown \alpha.$ The proof is by C11, where $H(Y)$ is: if $Y$ is a term, then $Y[\sigma]^\alpha$ is $Y^\beta.$

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term.
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1, from the supposition 3].
5. Case: $Y$ is a letter for objects.
   1. $\mathrm{lookup}(Y, \sigma)$ is $0,$ or for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma$ [definition of *replacement*, and C14, part 3].
   2. Case: $\mathrm{lookup}(Y, \sigma)$ is $0.$
      1. $\mathrm{lookup}(Y, \sigma^\alpha)$ is $0$ [definition of *replacement*, and C14, part 6, from the case 5.2].
      2. $\mathrm{lookup}(Y, \beta)$ is $\mathrm{lookup}(Y, \alpha)$ [C14, parts 4 and 5, from above].
      3. $Y^\beta$ is $Y^\alpha$ [definition of $Y^\alpha,$ from above].
      4. $Y[\sigma]$ is $Y$ [definition of $Y[\sigma],$ from the case 5.2].
      5. $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 5.2.3 and 5.2.4].
   3. Case: for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
      1. Take $X$ such that $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
      2. $\mathrm{lookup}(Y, \sigma^\alpha)$ is $(Y, X^\alpha)$ [by $\curlywedge$ elimination on the choice in 5.3.1, then definition of *replacement*, and C14, part 6].
      3. $(Y, X^\alpha)$ is a tuple [T1], so $(Y, X^\alpha)$ is not $0$ [C8, part 3].
      4. $\mathrm{lookup}(Y, \sigma^\alpha)$ is not $0$ [equality, from 5.3.2 and 5.3.3].
      5. $\mathrm{lookup}(Y, \beta)$ is $\mathrm{lookup}(Y, \sigma^\alpha)$ [C14, parts 4 and 5, from above].
      6. $\mathrm{lookup}(Y, \beta)$ is $(Y, X^\alpha)$ [equality, from 5.3.2 and 5.3.5].
      7. $Y^\beta$ is $X^\alpha$ [definition of $Y^\alpha,$ from above].
      8. $Y[\sigma]$ is $X$ [by $\curlywedge$ elimination on the choice in 5.3.1, then definition of $Y[\sigma]$].
      9. $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 5.3.7 and 5.3.8].
      10. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination on the case 5.3, which discharges the choice in 5.3.1, from above. The letter $X$ is not free in this statement].
   4. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 5.1. Both cases end with this statement: 5.2.5 and 5.3.10].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. Let $Z$ be any component of $L.$
   3. $Z$ is a term [C21, part 3, from the supposition 3, the choice in 6.1 and 6.2].
   4. $Z$ is a tuple [Definition 1.1, from above].
   5. $Z$ is a component of $Y$ [definition of *component*, from the choice in 6.1 and 6.2].
   6. If $Z$ is a term, then $Z[\sigma]^\alpha$ is $Z^\beta$ [by $\bigwedge$ elimination, from the supposition 2, 6.4 and 6.5].
   7. $Z[\sigma]^\alpha$ is $Z^\beta$ [by $\Rightarrow$ elimination, from 6.6 and 6.3].
   8. $Z[\sigma]^\alpha$ is $Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 6.2].
   9. $L[\sigma]^\alpha$ is $L^\beta$ [the steps of C13, part 1, with $Z[\sigma]^\alpha$ and $Z^\beta$ for $D(Z)$ and $E(Z),$ and $L[\sigma]^\alpha$ and $L^\beta$ for $\bar D(L)$ and $\bar E(L),$ from above].
   10. $Y[\sigma]^\alpha$ is $\hat F(L[\sigma]^\alpha)$ [definition of $Y[\sigma]$ and of $Y^\alpha,$ from the choice in 6.1].
   11. $Y^\beta$ is $\hat F(L^\beta)$ [definition of $Y^\alpha,$ from the choice in 6.1].
   12. $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 6.9, 6.10 and 6.11].
   13. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.4 and 6.13].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 4.* Let $Y = X$ be any defining equation of a function symbol $F,$ and $L$ the tuple of the letters
that are arguments in $Y.$ In a definition by cases or by recursion, $L$ is $L_1 \frown L_2.$

1. Let $\alpha$ be any assignment.
2. The equation belongs to an explicit definition, or to a definition by cases or by recursion [Definition 1.3].
3. Case: it belongs to an explicit definition.
   1. $L^\alpha$ matches the domain of $F$ [C23, part 7, because $Y$ is the term $F :: L$].
   2. $Y^\alpha$ is $\hat F(L^\alpha)$ [definition of $Y^\alpha$].
   3. $Y^\alpha$ is the value of $X$ under $[L \mapsto L^\alpha]$ [definition of the values of $F,$ from 3.1 and 3.2].
   4. $[L \mapsto L^\alpha]$ is an assignment [C23, part 1].
   5. Every letter that stands in $X$ is a component of $L$ [Definition 1.3].
   6. Let $k$ be any letter that stands in $X.$
   7. $k$ is a component of $L$ [by $\bigwedge$ elimination, from 3.5 and 3.6].
   8. The value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [part 2, from above].
   9. This holds for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, from above, announced in 3.6].
   10. The value of $X$ under $[L \mapsto L^\alpha]$ is $X^\alpha$ [part 1, from 3.4 and 3.9].
   11. $Y^\alpha$ is $X^\alpha$ [equality, from 3.3 and 3.10].
4. Case: it belongs to a definition by cases or by recursion. The arguments in $Y$ are $L_1 \frown (Z :: L_2),$ as in §1.1.6.6. $L'$ is the tuple of the letters in $Z,$ namely $\varepsilon,$ $(k)$ or $(p, s).$ $M$ is $(L_1 \frown (Z :: L_2))^\alpha.$
   1. $M$ matches the domain of $F$ [C23, part 7, because $Y$ is the term $F :: (L_1 \frown (Z :: L_2))$].
   2. $\mathrm{split}(L_1, L_1 \frown (Z :: L_2))$ is $(Z, L)$ [C14, part 8].
   3. $\mathrm{split}(L_1, M)$ is $(Z^\alpha, L^\alpha)$ [C14, part 9, from above].
   4. $Y^\alpha$ is $\hat F(M)$ [definition of $Y^\alpha$].
   5. $Y^\alpha$ is $\hat F\langle Z^\alpha, L^\alpha \rangle$ [definition of $\hat F\langle q, N \rangle,$ from 4.1, 4.3 and 4.4].
   6. Each letter in $L'$ has as its value under $\alpha$ an object of its kind [C23, part 7].
   7. $Z^\alpha$ is the object $q$ in the row for this equation in the table of §1.1.6.6, where $k^\alpha$ is taken for $n,$ $p^\alpha$ for $p',$ and $s^\alpha$ for $s'$ [definition of $Y^\alpha,$ from the table in §1.1.5.2].
   8. The assignment in this row is $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [definition of $[L \mapsto M]$ and of $L^\alpha,$ from 4.6].
   9. $Y^\alpha$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [definition of $\hat F\langle q, N \rangle,$ from 4.5, 4.7 and 4.8].
   10. $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is an assignment [C23, part 1].
   11. Every letter that stands in $X$ is a component of $L'$ or of $L$ [Definition 1.3].
   12. Let $k$ be any letter that stands in $X.$
   13. $k$ is a component of $L'$ or of $L$ [by $\bigwedge$ elimination, from 4.11 and 4.12].
   14. $k$ is a component of $L' \frown L$ [C14, part 1, from right to left, from above].
   15. The value of $k$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $k^\alpha$ [part 2, from above].
   16. This holds for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, from above, announced in 4.12].
   17. The value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $X^\alpha$ [part 1, from 4.10 and 4.16].
   18. $Y^\alpha$ is $X^\alpha$ [equality, from 4.9 and 4.17].
5. $Y^\alpha$ is $X^\alpha$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.11 and 4.18].
6. $Y^\alpha$ is $X^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 1].
7. $Y = X$ is true [Definition 1.2, from above]. ∎

*Proof of part 5.*

1. Let $X = Y$ be any equation, and $\sigma$ any replacement.
2. Suppose that $X = Y$ is true.
3. Let $\alpha$ be any assignment, and let $\beta$ be $\sigma^\alpha \frown \alpha.$
4. Let $W$ be any component of $\beta.$
5. $W$ is a component of $\sigma^\alpha$ or of $\alpha$ [C14, part 1, from left to right, from above].
6. Case: $W$ is a component of $\sigma^\alpha.$
   1. $W$ is $(k, Z^\alpha)$ for some component $(k, Z)$ of $\sigma$ [definition of $\sigma^\alpha,$ and C13, part 4, from the case 6].
   2. Take a component $(k, Z)$ of $\sigma$ such that $W$ is $(k, Z^\alpha).$
   3. $k$ is a letter for objects, and $Z$ is a term of its kind [by $\curlywedge$ elimination on the choice in 6.2, then definition of *replacement*].
   4. $Z^\alpha$ is an object of the kind of $Z$ [by $\curlywedge$ elimination on 6.3, then C23, part 7].
   5. $Z^\alpha$ is an object of the kind of $k$ [by $\curlywedge$ elimination on 6.3, then equality, from 6.4].
   6. $W$ is a pair of a letter for objects and an object of its kind [by $\curlywedge$ elimination on the choice in 6.2 and on 6.3, then $\bigvee$ introduction, twice, from 6.5].
   7. $W$ is a pair of a letter for objects and an object of its kind [by $\bigvee$ elimination on 6.1, twice, which discharges the choice in 6.2, from above. The letters $k$ and $Z$ are not free in this statement].
7. Case: $W$ is a component of $\alpha.$
   1. $W$ is a pair of a letter for objects and an object of its kind [definition of *assignment*, from the case 7].
8. $W$ is a pair of a letter for objects and an object of its kind [by $\curlyvee$ elimination on 5. Both cases end with this statement: 6.7 and 7.1].
9. This holds for every component $W$ of $\beta$ [by $\bigwedge$ introduction, from above, announced in 4].
10. $\beta$ is an assignment [definition of *assignment*, from above].
11. $X[\sigma]^\alpha$ is $X^\beta$ [part 3, from 3].
12. $Y[\sigma]^\alpha$ is $Y^\beta$ [part 3, from 3].
13. $X^\beta$ is $Y^\beta$ [Definition 1.2, from the supposition 2 and 10].
14. $X[\sigma]^\alpha$ is $Y[\sigma]^\alpha$ [equality, from 11, 12 and 13].
15. $X[\sigma]^\alpha$ is $Y[\sigma]^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 3].
16. $X[\sigma] = Y[\sigma]$ is true [Definition 1.2, from above].
17. If $X = Y$ is true, then $X[\sigma] = Y[\sigma]$ is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
18. This holds for every equation $X = Y$ and every replacement $\sigma$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

### 1.1.7 Statements

This subsection has nine parts: *The forms of statements* (§1.1.7.1), *Abbreviations* (§1.1.7.2), *Omitting
parentheses* (§1.1.7.3), *Free letters* (§1.1.7.4), *An unused index* (§1.1.7.5), *Substitution* (§1.1.7.6), *Facts
about substitution* (§1.1.7.7), *Properties* (§1.1.7.8), and *Schemas* (§1.1.7.9).

#### 1.1.7.1 The forms of statements

**Definition 1.4 (statement).** The ***statements*** are the following tuples, and no others. $X$ and $Y$ are
terms, and $P$ and $Q$ are statements:

| Name | Tuple | Written | Read | Condition |
|---|---|---|---|---|
| equation | $(=, X, Y)$ | $X = Y$ | $X$ is $Y$ | as in Definition 1.2 |
| ***conjunction*** | $(\curlywedge, P, Q)$ | $(P \curlywedge Q)$ | $P$ and $Q$ | |
| ***disjunction*** | $(\curlyvee, P, Q)$ | $(P \curlyvee Q)$ | $P$ or $Q,$ where both may be true | |
| ***implication*** | $(\Rightarrow, P, Q)$ | $(P \Rightarrow Q)$ | if $P,$ then $Q$ | |
| ***universal statement*** | $(\bigwedge, k, P)$ | $\bigwedge k\ P$ | for every $k,$ $P$ | instead of $k,$ there can be any letter for objects |
| ***existential statement*** | $(\bigvee, k, P)$ | $\bigvee k\ P$ | for some $k,$ $P;$ or: there is a $k$ such that $P$ | as for a universal statement |
| absurdity | $(\sharp)$ | $\sharp$ | absurdity (§1.1.1.2) | |

This is a definition by recursion on components [C12]. The mark $\sharp$ is the only component of the last tuple. We
write $\sharp$ for the mark and for the statement. The other six forms have two *parts*, which are the second and
the third component of the tuple.

**C25 (statements can be read in only one way).** Let $\varphi$ and $\varphi'$ be any of the marks $=,$
$\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee.$

1. $(\sharp)$ is never $(\varphi, X, Y).$
2. If $\varphi$ is not $\varphi',$ then $(\varphi, X, Y)$ is never $(\varphi', X', Y').$
3. If $(\varphi, X, Y)$ is $(\varphi, X', Y'),$ then $X$ is $X',$ and $Y$ is $Y'.$

The six marks are different from each other [S1]. So by parts 1 and 2, each statement has only one of the seven forms.
By part 3, the two parts of a statement that is not $\sharp$ are determined.

*Proof of part 1.* In $(\sharp)$ and in step 3, $\sharp$ is the mark. In step 6, $\sharp$ is what this step says
(§1.1.1.2).

1. Let $\varphi$ be any of the six marks, and let $X$ and $Y$ be anything.
2. Suppose that $(\sharp)$ is $(\varphi, X, Y).$
3. $\sharp$ is $\varphi,$ and $\varepsilon$ is $(X, Y)$ [C7, part 1, from left to right, from the supposition 2, because $(\sharp)$ is $\sharp :: \varepsilon,$ and $(\varphi, X, Y)$ is $\varphi :: (X, Y)$].
4. $\varepsilon$ is $(X, Y)$ [by $\curlywedge$ elimination, from above].
5. $(X, Y)$ is not $\varepsilon$ [C6], so $\varepsilon$ is not $(X, Y)$ [C8, part 1].
6. $\sharp$ [by $\Rightarrow$ elimination, from 5 (definitional) and 4].
7. $(\sharp)$ is not $(\varphi, X, Y)$ [by definitional $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. This holds for all $\varphi,$ $X$ and $Y$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $\varphi$ and $\varphi'$ be any of the six marks, and let $X,$ $Y,$ $X'$ and $Y'$ be anything.
2. Suppose that $\varphi$ is not $\varphi'.$
3. Suppose that $(\varphi, X, Y)$ is $(\varphi', X', Y').$
4. $\varphi$ is $\varphi',$ $X$ is $X',$ and $Y$ is $Y'$ [C7, part 3, from above].
5. $\varphi$ is $\varphi'$ [by $\curlywedge$ elimination, from above].
6. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 (definitional) and 5].
7. $(\varphi, X, Y)$ is not $(\varphi', X', Y')$ [by definitional $\Rightarrow$ introduction, from above, which discharges the supposition 3].
8. If $\varphi$ is not $\varphi',$ then $(\varphi, X, Y)$ is not $(\varphi', X', Y')$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
9. This holds for all $\varphi,$ $\varphi',$ $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $\varphi$ be any of the six marks, and let $X,$ $Y,$ $X'$ and $Y'$ be anything.
2. Suppose that $(\varphi, X, Y)$ is $(\varphi, X', Y').$
3. $\varphi$ is $\varphi,$ $X$ is $X',$ and $Y$ is $Y'$ [C7, part 3, from the supposition 2].
4. $X$ is $X',$ and $Y$ is $Y'$ [by $\curlywedge$ elimination, from above].
5. If $(\varphi, X, Y)$ is $(\varphi, X', Y'),$ then $X$ is $X',$ and $Y$ is $Y'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
6. This holds for all $\varphi,$ $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**Letters in statements.** Of the letters in the table of §1.1.1.3, only those in the first three rows are also
parts of terms and statements, namely as the first components of letters for objects (§1.1.5.1). For example,
$\bigwedge k\ k\texttt{+1} \ne 0$ contains $(k, 0, \text{number}),$ and so it contains the mark $k.$ The other
letters of the table are used in two ways:

- Letters such as $F,$ $X$ and $P$ stand for parts of our language, namely function symbols, terms and statements. A statement contains what such a letter stands for, and not the letter itself.
- Letters such as $x,$ $a$ and $\Gamma$ stand for particular symbols and lists. A statement that is written with such a letter is an abbreviation for one without it. For variables and expressions, this is explained in §2.3.

#### 1.1.7.2 Abbreviations

The following are abbreviations for statements:

| Written | Stands for | Read |
|---|---|---|
| $\sim\negthinspace P$ | $(P \Rightarrow \sharp)$ | not $P,$ the ***negation*** of $P$ |
| $X \ne Y$ | $\sim\negthinspace X = Y$ | $X$ is not $Y$ |
| $(P \Leftrightarrow Q)$ | $((P \Rightarrow Q) \curlywedge (Q \Rightarrow P))$ | $P$ if and only if $Q$ |

A definition can introduce a mark as a further abbreviation for a statement. A word that
abbreviates a statement begins with a capital letter, and a word in a function symbol begins with a
small letter.

**Marks that look like symbols.** $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge,$ $\bigvee,$
$\sharp,$ $\sim$ and $\Leftrightarrow$ are marks, and statements are not objects. Later chapters study
logics whose formulas contain symbols such as $\wedge,$ $\vee,$ $\to,$ $\forall$ and $\exists.$ These belong
to the logics that are studied. For example, $\curlywedge$ and $\wedge$ are both read as "and", but
$\curlywedge$ joins statements of the Description, and $\wedge$ joins formulas of a logic.

The lemmas, and the steps by which we prove them, are written with the marks $\curlywedge,$
$\curlyvee$ and so on. In explanations, we also use the words in the column *Read*.

#### 1.1.7.3 Omitting parentheses

The parentheses in Definition 1.4 and in the table of abbreviations are omitted in two cases:

- *The statement stands alone.* Then nothing is written beside its outer parentheses, and they are omitted.
- *The order of strength shows where the parentheses belong.* The order goes from the strongest to the weakest:
  1. $=$ and $\ne,$ and marks that a definition introduces, such as $\le$ (Definition 1.10);
  2. $\bigwedge k,$ $\bigvee k$ and $\sim;$
  3. $\curlywedge;$
  4. $\curlyvee;$
  5. $\Rightarrow$ and $\Leftrightarrow.$ If $\Rightarrow$ or $\Leftrightarrow$ joins two statements, and one of the two is itself formed with $\Rightarrow$ or $\Leftrightarrow,$ then the parentheses of this one are written, as in $P \Rightarrow (Q \Rightarrow R).$

To read a statement, we begin with the strongest: first, all equations are formed, then the
statements with $\bigwedge k,$ $\bigvee k$ and $\sim,$ and so on. The following table shows
examples:

| Written | Stands for | Does not stand for |
|---|---|---|
| $P \curlywedge Q \Rightarrow R$ | $((P \curlywedge Q) \Rightarrow R)$ | $(P \curlywedge (Q \Rightarrow R))$ |
| $\bigvee k\ P \curlywedge Q$ | $(\bigvee k\ P \curlywedge Q),$ where only $P$ belongs to $\bigvee k$ | $\bigvee k\ (P \curlywedge Q)$ |
| $\sim\negthinspace P \curlyvee Q$ | $(\sim\negthinspace P \curlyvee Q),$ where only $P$ belongs to $\sim$ | $\sim\negthinspace (P \curlyvee Q)$ |
| $P \curlywedge Q \curlyvee R$ | $((P \curlywedge Q) \curlyvee R)$ | $(P \curlywedge (Q \curlyvee R))$ |

$P \curlywedge Q \curlywedge R$ stands for $(P \curlywedge Q) \curlywedge R,$ and likewise for
$\curlyvee.$

*Extra parentheses.* Parentheses may also be written around other statements, as in
$\sim\negthinspace (P).$ Extra parentheses only show where the statement begins and ends.

#### 1.1.7.4 Free letters

That a letter for objects is ***free in*** a statement or ***bound*** in it is defined by recursion on
components [C12]:

- Every letter in an equation is free in this equation.
- A letter is free in a conjunction, a disjunction or an implication if it is free in one of the two
  statements of which it is built.
- The free letters of $\bigwedge k\ P$ and of $\bigvee k\ P$ are those of $P,$ except $k.$ We say
  that $\bigwedge$ and $\bigvee$ bind the letter $k$ in $P.$
- No letter is free in $\sharp.$

That a letter *stands in* a statement is defined in the same way, but $k$ also stands in $\bigwedge k\ P$ and in
$\bigvee k\ P$:

- A letter stands in an equation if it stands in one of its two sides (§1.1.5.6).
- It stands in a conjunction, a disjunction or an implication if it stands in one of the two statements.
- It stands in $\bigwedge k\ P$ and in $\bigvee k\ P$ if it is $k,$ or if it stands in $P.$
- No letter stands in $\sharp.$

**Example.** In the statement $\bigvee j\ k = j\texttt{+1},$ the letter $k$ is free, and $j$ is
bound. The statement says something about $k,$ but not about $j.$

#### 1.1.7.5 An unused index

When a term is put into $\bigwedge j\ Q,$ the letter $j$ must sometimes be replaced by one that has not been used
(§1.1.7.6). This part proves that there is always such a letter. As in §1.1.3, $W,$ $X$ and $Y$ stand here for any
numbers, signs and tuples, and $L$ and $M$ for any tuples, if nothing else is said.

**Sums.** $\mathrm{sum}(j, k)$ is defined by N3, with $k$ as the second argument: $\mathrm{sum}(0, k)$ is $k,$ and
$\mathrm{sum}(j\texttt{+1}, k)$ is $\mathrm{sum}(j, k)\texttt{+1}.$ That $m$ is ***greater than*** $n$ means: for some
$i,$ $m$ is $\mathrm{sum}(n, i\texttt{+1}).$

Definitions 1.9 and 1.10 introduce sums and the order of the numbers in our formal language. They cannot be used here,
because that language is not completely defined before §1.1.7.6.

**C26 (sums).**

1. $\mathrm{sum}(k, 0)$ is $k.$
2. $\mathrm{sum}(j, k\texttt{+1})$ is $\mathrm{sum}(j, k)\texttt{+1}.$
3. $\mathrm{sum}(j, k)$ is $\mathrm{sum}(k, j).$
4. If $m$ is greater than $n,$ then $m$ is not $n.$
5. $n\texttt{+1}$ is greater than $n.$
6. If $m$ is greater than $n,$ then $m\texttt{+1}$ is greater than $n.$
7. If $m$ is greater than $n,$ then $\mathrm{sum}(k, m)$ is greater than $n.$
8. $\mathrm{sum}(n\texttt{+1}, k)$ is greater than $n.$

*Proof of part 1.* By N2, where $H(k)$ is: $\mathrm{sum}(k, 0)$ is $k.$

1. *Base.*
   1. $H(0)$ [definition of $\mathrm{sum}$].
2. *Step.*
   1. Let $k$ be any number.
   2. Suppose that $H(k)$ (the induction hypothesis).
   3. $\mathrm{sum}(k\texttt{+1}, 0)$ is $\mathrm{sum}(k, 0)\texttt{+1}$ [definition of $\mathrm{sum}$].
   4. $H(k\texttt{+1})$ [equality, from the supposition 2.2 and 2.3].
   5. If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   6. For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(k)$ for every number $k$ [N2, from 1.1 and 2.6]. ∎

*Proof of part 2.* By N2, where $H(j)$ is: $\mathrm{sum}(j, k\texttt{+1})$ is $\mathrm{sum}(j, k)\texttt{+1}.$

1. Let $k$ be any number.
2. *Base.*
   1. $\mathrm{sum}(0, k\texttt{+1})$ is $k\texttt{+1}$ [definition of $\mathrm{sum}$].
   2. $\mathrm{sum}(0, k)$ is $k$ [definition of $\mathrm{sum}$].
   3. $H(0)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $j$ be any number.
   2. Suppose that $H(j)$ (the induction hypothesis).
   3. $\mathrm{sum}(j\texttt{+1}, k\texttt{+1})$ is $\mathrm{sum}(j, k\texttt{+1})\texttt{+1}$ [definition of $\mathrm{sum}$].
   4. $\mathrm{sum}(j\texttt{+1}, k)$ is $\mathrm{sum}(j, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
   5. $H(j\texttt{+1})$ [equality, from the supposition 3.2, 3.3 and 3.4].
   6. If $H(j),$ then $H(j\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   7. For every $j,$ if $H(j),$ then $H(j\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(j)$ for every number $j$ [N2, from 2.3 and 3.7].
5. This holds for every number $k$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* By N2, where $H(j)$ is: $\mathrm{sum}(j, k)$ is $\mathrm{sum}(k, j).$

1. Let $k$ be any number.
2. *Base.*
   1. $\mathrm{sum}(0, k)$ is $k$ [definition of $\mathrm{sum}$].
   2. $\mathrm{sum}(k, 0)$ is $k$ [part 1].
   3. $H(0)$ [equality, from 2.1 and 2.2].
3. *Step.*
   1. Let $j$ be any number.
   2. Suppose that $H(j)$ (the induction hypothesis).
   3. $\mathrm{sum}(j\texttt{+1}, k)$ is $\mathrm{sum}(j, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
   4. $\mathrm{sum}(k, j\texttt{+1})$ is $\mathrm{sum}(k, j)\texttt{+1}$ [part 2].
   5. $H(j\texttt{+1})$ [equality, from the supposition 3.2, 3.3 and 3.4].
   6. If $H(j),$ then $H(j\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   7. For every $j,$ if $H(j),$ then $H(j\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(j)$ for every number $j$ [N2, from 2.3 and 3.7].
5. This holds for every number $k$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 4.* By N2, where $H(n)$ is: $\mathrm{sum}(n, i\texttt{+1})$ is not $n,$ for every number $i.$

1. *Base.*
   1. Let $i$ be any number.
   2. $\mathrm{sum}(0, i\texttt{+1})$ is $i\texttt{+1}$ [definition of $\mathrm{sum}$].
   3. $i\texttt{+1}$ is not $0$ [C2].
   4. $\mathrm{sum}(0, i\texttt{+1})$ is not $0$ [equality, from 1.2 and 1.3].
   5. $H(0)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $n$ be any number.
   2. Suppose that $H(n)$ (the induction hypothesis).
   3. Let $i$ be any number.
   4. Suppose that $\mathrm{sum}(n\texttt{+1}, i\texttt{+1})$ is $n\texttt{+1}.$
   5. $\mathrm{sum}(n\texttt{+1}, i\texttt{+1})$ is $\mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ [definition of $\mathrm{sum}$].
   6. $\mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ is $n\texttt{+1}$ [equality, from the supposition 2.4 and 2.5].
   7. $\mathrm{sum}(n, i\texttt{+1})$ is $n$ [C3, from above].
   8. $\mathrm{sum}(n, i\texttt{+1})$ is not $n$ [by $\bigwedge$ elimination, from the supposition 2.2].
   9. $\sharp$ [by $\Rightarrow$ elimination, from 2.8 (definitional) and 2.7].
   10. $\mathrm{sum}(n\texttt{+1}, i\texttt{+1})$ is not $n\texttt{+1}$ [by definitional $\Rightarrow$ introduction, from above, which discharges the supposition 2.4].
   11. $H(n\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   12. If $H(n),$ then $H(n\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. For every $n,$ if $H(n),$ then $H(n\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(n)$ for every number $n$ [N2, from 1.5 and 2.13].
4. Let $m$ and $n$ be any numbers.
5. Suppose that $m$ is greater than $n.$
6. $m$ is $\mathrm{sum}(n, i\texttt{+1})$ for some $i$ [definition of *greater than*, from the supposition 5].
7. Take $i$ such that $m$ is $\mathrm{sum}(n, i\texttt{+1}).$
8. $\mathrm{sum}(n, i\texttt{+1})$ is not $n$ [by $\bigwedge$ elimination, twice, from 3].
9. $m$ is not $n$ [equality, from the choice in 7 and 8].
10. $m$ is not $n$ [by $\bigvee$ elimination on 6, which discharges the choice in 7, from above. The letter $i$ is not free in this statement].
11. If $m$ is greater than $n,$ then $m$ is not $n$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5].
12. This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, from above, announced in 4]. ∎

*Proof of part 5.*

1. Let $n$ be any number.
2. $\mathrm{sum}(n, 0\texttt{+1})$ is $\mathrm{sum}(n, 0)\texttt{+1}$ [part 2].
3. $\mathrm{sum}(n, 0)$ is $n$ [part 1].
4. $n\texttt{+1}$ is $\mathrm{sum}(n, 0\texttt{+1})$ [equality, from 2 and 3].
5. For some $i,$ $n\texttt{+1}$ is $\mathrm{sum}(n, i\texttt{+1})$ [by $\bigvee$ introduction, with $0$ for $i,$ from above].
6. $n\texttt{+1}$ is greater than $n$ [definition of *greater than*, from above].
7. This holds for every number $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 6.*

1. Let $m$ and $n$ be any numbers.
2. Suppose that $m$ is greater than $n.$
3. $m$ is $\mathrm{sum}(n, i\texttt{+1})$ for some $i$ [definition of *greater than*, from the supposition 2].
4. Take $i$ such that $m$ is $\mathrm{sum}(n, i\texttt{+1}).$
5. $\mathrm{sum}(n, i\texttt{+1}\texttt{+1})$ is $\mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ [part 2].
6. $m\texttt{+1}$ is $\mathrm{sum}(n, i\texttt{+1}\texttt{+1})$ [equality, from the choice in 4 and 5].
7. For some $l,$ $m\texttt{+1}$ is $\mathrm{sum}(n, l\texttt{+1})$ [by $\bigvee$ introduction, with $i\texttt{+1}$ for $l,$ from above].
8. $m\texttt{+1}$ is greater than $n$ [definition of *greater than*, from above].
9. $m\texttt{+1}$ is greater than $n$ [by $\bigvee$ elimination on 3, which discharges the choice in 4, from above. The letter $i$ is not free in this statement].
10. If $m$ is greater than $n,$ then $m\texttt{+1}$ is greater than $n$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
11. This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 7.* By N2, where $H(k)$ is: $\mathrm{sum}(k, m)$ is greater than $n.$

1. Let $m$ and $n$ be any numbers.
2. Suppose that $m$ is greater than $n.$
3. *Base.*
   1. $\mathrm{sum}(0, m)$ is $m$ [definition of $\mathrm{sum}$].
   2. $H(0)$ [equality, from the supposition 2 and 3.1].
4. *Step.*
   1. Let $k$ be any number.
   2. Suppose that $H(k)$ (the induction hypothesis).
   3. $\mathrm{sum}(k, m)\texttt{+1}$ is greater than $n$ [part 6, from the supposition 4.2].
   4. $\mathrm{sum}(k\texttt{+1}, m)$ is $\mathrm{sum}(k, m)\texttt{+1}$ [definition of $\mathrm{sum}$].
   5. $H(k\texttt{+1})$ [equality, from 4.3 and 4.4].
   6. If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2].
   7. For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 4.1].
5. $H(k)$ for every number $k$ [N2, from 3.2 and 4.7].
6. If $m$ is greater than $n,$ then $H(k)$ for every number $k$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
7. This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 8.*

1. Let $n$ and $k$ be any numbers.
2. $\mathrm{sum}(n\texttt{+1}, k)$ is $\mathrm{sum}(n, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
3. $\mathrm{sum}(n, k\texttt{+1})$ is $\mathrm{sum}(n, k)\texttt{+1}$ [part 2].
4. $\mathrm{sum}(n\texttt{+1}, k)$ is $\mathrm{sum}(n, k\texttt{+1})$ [equality, from 2 and 3].
5. For some $i,$ $\mathrm{sum}(n\texttt{+1}, k)$ is $\mathrm{sum}(n, i\texttt{+1})$ [by $\bigvee$ introduction, with $k$ for $i,$ from above].
6. $\mathrm{sum}(n\texttt{+1}, k)$ is greater than $n$ [definition of *greater than*, from above].
7. This holds for all numbers $n$ and $k$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**The smallest number with a property.** Suppose that for every number $n,$ it can be determined whether $P(n).$ Then
$\mathrm{least}(n)$ is defined by N3. It is found by trying $0,$ $1,$ $2,$ and so on, up to $n$:

- $\mathrm{least}(0)$ is $0.$
- $\mathrm{least}(n\texttt{+1})$ is $\mathrm{least}(n)$ if $P(\mathrm{least}(n)).$ Otherwise, it is $n\texttt{+1}.$

If $P(n)$ for some $n,$ then $\mathrm{least}(n)$ is called the ***smallest number*** with $P.$ The following fact shows
that $P$ is true for it, that every such $n$ gives the same number, and that no number for which $P$ is true is
smaller.

**C27 (the smallest number with a property).** Suppose that for every number $n,$ it can be determined whether $P(n).$

1. If $P(n),$ then $P(\mathrm{least}(n)).$
2. If $P(\mathrm{least}(n)),$ then $\mathrm{least}(\mathrm{sum}(k, n))$ is $\mathrm{least}(n).$
3. If $P(m)$ and $P(n),$ then $\mathrm{least}(m)$ is $\mathrm{least}(n).$
4. If $P(m)$ and $P(n),$ then $m$ is $\mathrm{least}(n),$ or $m$ is greater than $\mathrm{least}(n).$

*Proof of part 1.*

1. Let $n$ be any number.
2. Suppose that $P(n).$
3. $n$ is $0,$ or $n$ is $l\texttt{+1}$ for some $l$ [C1].
4. Case: $n$ is $0.$
   1. $\mathrm{least}(n)$ is $n$ [definition of $\mathrm{least},$ from the case 4].
   2. $P(\mathrm{least}(n))$ [equality, from the supposition 2 and 4.1].
5. Case: $n$ is $l\texttt{+1}$ for some $l.$
   1. Take $l$ such that $n$ is $l\texttt{+1}.$
   2. $P(\mathrm{least}(l)),$ or not $P(\mathrm{least}(l))$ [the condition of C27].
   3. Case: $P(\mathrm{least}(l)).$
      1. $\mathrm{least}(n)$ is $\mathrm{least}(l)$ [definition of $\mathrm{least},$ from the choice in 5.1 and the case 5.3].
      2. $P(\mathrm{least}(n))$ [equality, from the case 5.3 and 5.3.1].
   4. Case: not $P(\mathrm{least}(l)).$
      1. $\mathrm{least}(n)$ is $n$ [definition of $\mathrm{least},$ from the choice in 5.1 and the case 5.4].
      2. $P(\mathrm{least}(n))$ [equality, from the supposition 2 and 5.4.1].
   5. $P(\mathrm{least}(n))$ [by $\curlyvee$ elimination on 5.2. Both cases end with this statement: 5.3.2 and 5.4.2].
   6. $P(\mathrm{least}(n))$ [by $\bigvee$ elimination on the case 5, which discharges the choice in 5.1, from above. The letter $l$ is not free in this statement].
6. $P(\mathrm{least}(n))$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.2 and 5.6].
7. If $P(n),$ then $P(\mathrm{least}(n))$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. This holds for every number $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* By N2, where $H(k)$ is: $\mathrm{least}(\mathrm{sum}(k, n))$ is $\mathrm{least}(n).$

1. Let $n$ be any number.
2. Suppose that $P(\mathrm{least}(n)).$
3. *Base.*
   1. $\mathrm{sum}(0, n)$ is $n$ [definition of $\mathrm{sum}$].
   2. $H(0)$ [equality, from above].
4. *Step.*
   1. Let $k$ be any number.
   2. Suppose that $H(k)$ (the induction hypothesis).
   3. $P(\mathrm{least}(\mathrm{sum}(k, n)))$ [equality, from the supposition 2 and the supposition 4.2].
   4. $\mathrm{least}(\mathrm{sum}(k, n)\texttt{+1})$ is $\mathrm{least}(\mathrm{sum}(k, n))$ [definition of $\mathrm{least},$ from above].
   5. $\mathrm{sum}(k\texttt{+1}, n)$ is $\mathrm{sum}(k, n)\texttt{+1}$ [definition of $\mathrm{sum}$].
   6. $H(k\texttt{+1})$ [equality, from the supposition 4.2, 4.4 and 4.5].
   7. If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2].
   8. For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 4.1].
5. $H(k)$ for every number $k$ [N2, from 3.2 and 4.8].
6. If $P(\mathrm{least}(n)),$ then $H(k)$ for every number $k$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
7. This holds for every number $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $m$ and $n$ be any numbers.
2. Suppose that $P(m)$ and $P(n).$
3. $P(\mathrm{least}(m))$ [by $\curlywedge$ elimination on the supposition 2, then part 1].
4. $P(\mathrm{least}(n))$ [by $\curlywedge$ elimination on the supposition 2, then part 1].
5. $\mathrm{least}(\mathrm{sum}(n, m))$ is $\mathrm{least}(m)$ [part 2, from 3].
6. $\mathrm{least}(\mathrm{sum}(m, n))$ is $\mathrm{least}(n)$ [part 2, from 4].
7. $\mathrm{sum}(m, n)$ is $\mathrm{sum}(n, m)$ [C26, part 3].
8. $\mathrm{least}(m)$ is $\mathrm{least}(n)$ [equality, from 5, 6 and 7].
9. If $P(m)$ and $P(n),$ then $\mathrm{least}(m)$ is $\mathrm{least}(n)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 4.* By N2, where $H(m)$ is: $m$ is $\mathrm{least}(m),$ or $m$ is greater than $\mathrm{least}(m).$

1. *Base.*
   1. $0$ is $\mathrm{least}(0)$ [definition of $\mathrm{least}$].
   2. $H(0)$ [by $\curlyvee$ introduction, from above].
2. *Step.*
   1. Let $m$ be any number.
   2. Suppose that $H(m)$ (the induction hypothesis).
   3. $P(\mathrm{least}(m)),$ or not $P(\mathrm{least}(m))$ [the condition of C27].
   4. Case: $P(\mathrm{least}(m)).$
      1. $\mathrm{least}(m\texttt{+1})$ is $\mathrm{least}(m)$ [definition of $\mathrm{least},$ from the case 2.4].
      2. Case: $m$ is $\mathrm{least}(m).$
         1. $m\texttt{+1}$ is greater than $m$ [C26, part 5].
         2. $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [equality, from the case 2.4.2 and 2.4.2.1].
      3. Case: $m$ is greater than $\mathrm{least}(m).$
         1. $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [C26, part 6, from the case 2.4.3].
      4. $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [by $\curlyvee$ elimination on the supposition 2.2. Both cases end with this statement: 2.4.2.2 and 2.4.3.1].
      5. $m\texttt{+1}$ is greater than $\mathrm{least}(m\texttt{+1})$ [equality, from 2.4.1 and 2.4.4].
      6. $H(m\texttt{+1})$ [by $\curlyvee$ introduction, from above].
   5. Case: not $P(\mathrm{least}(m)).$
      1. $m\texttt{+1}$ is $\mathrm{least}(m\texttt{+1})$ [definition of $\mathrm{least},$ from the case 2.5].
      2. $H(m\texttt{+1})$ [by $\curlyvee$ introduction, from above].
   6. $H(m\texttt{+1})$ [by $\curlyvee$ elimination on 2.3. Both cases end with this statement: 2.4.6 and 2.5.2].
   7. If $H(m),$ then $H(m\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   8. For every $m,$ if $H(m),$ then $H(m\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(m)$ for every number $m$ [N2, from 1.2 and 2.8].
4. Let $m$ and $n$ be any numbers.
5. Suppose that $P(m)$ and $P(n).$
6. $\mathrm{least}(m)$ is $\mathrm{least}(n)$ [part 3, from the supposition 5].
7. $m$ is $\mathrm{least}(m),$ or $m$ is greater than $\mathrm{least}(m)$ [by $\bigwedge$ elimination, from 3].
8. $m$ is $\mathrm{least}(n),$ or $m$ is greater than $\mathrm{least}(n)$ [equality, from 6 and 7].
9. If $P(m)$ and $P(n),$ then $m$ is $\mathrm{least}(n),$ or $m$ is greater than $\mathrm{least}(n)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5].
10. This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, from above, announced in 4]. ∎

**What lies in a tuple.** $\mathrm{inside}(L)$ is the tuple of the components of $L,$ of the components of these
components, and so on. It is defined by T3:

- $\mathrm{inside}(\varepsilon)$ is $\varepsilon.$
- $\mathrm{inside}(Y :: L)$ is $Y :: \mathrm{inside}(L)$ if $Y$ is not a tuple.
- $\mathrm{inside}(Y :: L)$ is $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ if $Y$ is a tuple.

That $X$ ***lies in*** $L$ means that $X$ is a component of $\mathrm{inside}(L).$ For example, $1,$ $(2, 3),$ $2$ and
$3$ lie in $(1, (2, 3)).$

**C28 (what lies in a tuple).**

1. $Y$ lies in $Y :: L.$ If $X$ lies in $L,$ then $X$ lies in $Y :: L.$
2. If $Y$ is a tuple, and $X$ lies in $Y,$ then $X$ lies in $Y :: L.$
3. Every component of $L$ lies in $L.$
4. If $Y$ is a tuple and a component of $L,$ and $X$ lies in $Y,$ then $X$ lies in $L.$
5. If $Y$ is a term, and the letter $k$ stands in $Y,$ then $k$ is $Y,$ or $k$ lies in $Y.$
6. If $P$ is a statement, and the letter $k$ is free in $P,$ then $k$ stands in $P.$
7. If $P$ is a statement, and the letter $k$ stands in $P,$ then $k$ lies in $P.$

*Proof of part 1.*

1. Let $X$ and $Y$ be anything, and $L$ any tuple.
2. $Y$ is a tuple, or $Y$ is not a tuple [G1].
3. Case: $Y$ is a tuple.
   1. $\mathrm{inside}(Y :: L)$ is $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of $\mathrm{inside},$ from the case 3].
   2. $Y$ is a component of $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of *component*].
   3. $Y$ lies in $Y :: L$ [definition of *lies in*, from 3.1 and 3.2].
   4. Suppose that $X$ lies in $L.$
   5. $X$ is a component of $\mathrm{inside}(L)$ [definition of *lies in*, from the supposition 3.4].
   6. $X$ is a component of $\mathrm{inside}(Y)$ or of $\mathrm{inside}(L)$ [by $\curlyvee$ introduction, from above].
   7. $X$ is a component of $\mathrm{inside}(Y) \frown \mathrm{inside}(L)$ [C14, part 1, from right to left, from above].
   8. $X$ is a component of $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of *component*, from above].
   9. $X$ lies in $Y :: L$ [definition of *lies in*, from 3.1 and 3.8].
   10. If $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.4].
   11. $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 3.3 and 3.10].
4. Case: $Y$ is not a tuple.
   1. $\mathrm{inside}(Y :: L)$ is $Y :: \mathrm{inside}(L)$ [definition of $\mathrm{inside},$ from the case 4].
   2. $Y$ is a component of $Y :: \mathrm{inside}(L)$ [definition of *component*].
   3. $Y$ lies in $Y :: L$ [definition of *lies in*, from 4.1 and 4.2].
   4. Suppose that $X$ lies in $L.$
   5. $X$ is a component of $\mathrm{inside}(L)$ [definition of *lies in*, from the supposition 4.4].
   6. $X$ is a component of $Y :: \mathrm{inside}(L)$ [definition of *component*, from above].
   7. $X$ lies in $Y :: L$ [definition of *lies in*, from 4.1 and 4.6].
   8. If $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.4].
   9. $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 4.3 and 4.8].
5. $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.11 and 4.9].
6. This holds for all $X,$ $Y$ and $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $X$ be anything, and $Y$ and $L$ any tuples.
2. Suppose that $X$ lies in $Y.$
3. $\mathrm{inside}(Y :: L)$ is $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of $\mathrm{inside},$ because $Y$ is a tuple by 1].
4. $X$ is a component of $\mathrm{inside}(Y)$ [definition of *lies in*, from the supposition 2].
5. $X$ is a component of $\mathrm{inside}(Y)$ or of $\mathrm{inside}(L)$ [by $\curlyvee$ introduction, from above].
6. $X$ is a component of $\mathrm{inside}(Y) \frown \mathrm{inside}(L)$ [C14, part 1, from right to left, from above].
7. $X$ is a component of $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of *component*, from above].
8. $X$ lies in $Y :: L$ [definition of *lies in*, from 3 and 7].
9. If $X$ lies in $Y,$ then $X$ lies in $Y :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every $X$ and all tuples $Y$ and $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* By C4, where $H(L)$ is: every component of $L$ lies in $L.$

1. *Base.*
   1. $H(\varepsilon)$ [C10, part 1].
2. *Step.*
   1. Let $Y$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $X$ be any component of $L.$
   4. $X$ lies in $L$ [by $\bigwedge$ elimination, from the supposition 2.2 and 2.3].
   5. If $X$ lies in $L,$ then $X$ lies in $Y :: L$ [part 1].
   6. $X$ lies in $Y :: L$ [by $\Rightarrow$ elimination, from 2.5 and 2.4].
   7. Every component of $L$ lies in $Y :: L$ [by $\bigwedge$ introduction, from above, announced in 2.3].
   8. $Y$ lies in $Y :: L$ [part 1].
   9. $Y$ lies in $Y :: L,$ and every component of $L$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 2.8 and 2.7].
   10. $H(Y :: L)$ [C10, part 2, from right to left, from above].
   11. If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   12. For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.1 and 2.12]. ∎

*Proof of part 4.* By C4, where $H(L)$ is: for every component $Y$ of $L$ that is a tuple, everything that lies in $Y$
lies in $L.$

1. *Base.*
   1. $H(\varepsilon)$ [C10, part 1].
2. *Step.*
   1. Let $W$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. Let $Y$ be any component of $W :: L$ that is a tuple, and let $X$ be anything that lies in $Y.$
   4. $Y$ is $W,$ or $Y$ is a component of $L$ [definition of *component*, from above].
   5. Case: $Y$ is $W.$
      1. $X$ lies in $Y :: L$ [part 2, from 2.3].
      2. $X$ lies in $W :: L$ [equality, from the case 2.5 and 2.5.1].
   6. Case: $Y$ is a component of $L.$
      1. $X$ lies in $L$ [by $\bigwedge$ elimination, twice, from the supposition 2.2, the case 2.6 and 2.3].
      2. If $X$ lies in $L,$ then $X$ lies in $W :: L$ [part 1].
      3. $X$ lies in $W :: L$ [by $\Rightarrow$ elimination, from 2.6.2 and 2.6.1].
   7. $X$ lies in $W :: L$ [by $\curlyvee$ elimination on 2.4. Both cases end with this statement: 2.5.2 and 2.6.3].
   8. $H(W :: L)$ [by $\bigwedge$ introduction, twice, from above, announced in 2.3].
   9. If $H(L),$ then $H(W :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   10. For every $W$ and every tuple $L,$ if $H(L),$ then $H(W :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.1 and 2.10]. ∎

*Proof of part 5.* Let $k$ be any letter for objects. The proof is by C11, where $H(Y)$ is: if $Y$ is a term, and $k$
stands in $Y,$ then $k$ is $Y,$ or $k$ lies in $Y.$

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term, and that $k$ stands in $Y.$
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
5. Case: $Y$ is a letter for objects.
   1. $k$ is $Y$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the case 5].
   2. $k$ is $Y,$ or $k$ lies in $Y$ [by $\curlyvee$ introduction, from above].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. $k$ stands in $Z$ for some component $Z$ of $L$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 6.1].
   3. Take a component $Z$ of $L$ such that $k$ stands in $Z.$
   4. $Z$ is a term [by $\curlywedge$ elimination on the supposition 3 and on the choice in 6.3, then C21, part 3, from the choice in 6.1].
   5. $Z$ is a tuple [Definition 1.1, from above].
   6. $Z$ is a component of $Y$ [by $\curlywedge$ elimination on the choice in 6.3, then definition of *component*, from the choice in 6.1].
   7. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 6.5 and 6.6].
   8. $Z$ is a term, and $k$ stands in $Z$ [by $\curlywedge$ elimination on the choice in 6.3, then $\curlywedge$ introduction, from 6.4].
   9. $k$ is $Z,$ or $k$ lies in $Z$ [by $\Rightarrow$ elimination, from 6.7 and 6.8].
   10. Case: $k$ is $Z.$
       1. $Z$ lies in $Y$ [part 3, from 6.6].
       2. $k$ lies in $Y$ [equality, from the case 6.10 and 6.10.1].
   11. Case: $k$ lies in $Z.$
       1. $k$ lies in $Y$ [part 4, from 6.5, 6.6 and the case 6.11].
   12. $k$ lies in $Y$ [by $\curlyvee$ elimination on 6.9. Both cases end with this statement: 6.10.2 and 6.11.1].
   13. $k$ is $Y,$ or $k$ lies in $Y$ [by $\curlyvee$ introduction, from above].
   14. $k$ is $Y,$ or $k$ lies in $Y$ [by $\bigvee$ elimination on 6.2, which discharges the choice in 6.3, from above. The letter $Z$ is not free in this statement].
   15. $k$ is $Y,$ or $k$ lies in $Y$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $k$ is $Y,$ or $k$ lies in $Y$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.2 and 6.15].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 6.* Let $k$ be any letter for objects. The proof is by C11, where $H(P)$ is: if $P$ is a statement, and
$k$ is free in $P,$ then $k$ stands in $P.$

1. Let $P$ be any tuple.
2. Suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
3. Suppose that $P$ is a statement, and that $k$ is free in $P.$
4. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.4].
5. Case: $P$ is an equation.
   1. $k$ stands in $P$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the case 5].
6. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
   1. Take statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
   2. $k$ is free in $Q,$ or $k$ is free in $R$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the choice in 6.1].
   3. Case: $k$ is free in $Q.$
      1. $Q$ is a component of $P$ [definition of *component*, from the choice in 6.1].
      2. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 6.1, then Definition 1.4].
      3. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 6.3.1 and 6.3.2].
      4. $Q$ is a statement, and $k$ is free in $Q$ [by $\curlywedge$ elimination on the choice in 6.1, then $\curlywedge$ introduction, from the case 6.3].
      5. $k$ stands in $Q$ [by $\Rightarrow$ elimination, from 6.3.3 and 6.3.4].
      6. $k$ stands in $P$ [definition of *stands in*, from the choice in 6.1 and 6.3.5].
   4. Case: $k$ is free in $R.$
      1. $k$ stands in $P$ [the steps 6.3.1 to 6.3.6, with $R$ for $Q$].
   5. $k$ stands in $P$ [by $\curlyvee$ elimination on 6.2. Both cases end with this statement: 6.3.6 and 6.4.1].
   6. $k$ stands in $P$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $Q$ and $R$ are not free in this statement].
7. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
   1. Take a letter $j$ and a statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
   2. $k$ is free in $Q$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the choice in 7.1].
   3. $Q$ is a component of $P$ [definition of *component*, from the choice in 7.1].
   4. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 7.1, then Definition 1.4].
   5. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 7.3 and 7.4].
   6. $Q$ is a statement, and $k$ is free in $Q$ [by $\curlywedge$ elimination on the choice in 7.1, then $\curlywedge$ introduction, from 7.2].
   7. $k$ stands in $Q$ [by $\Rightarrow$ elimination, from 7.5 and 7.6].
   8. $k$ stands in $P$ [definition of *stands in*, from the choice in 7.1 and 7.7].
   9. $k$ stands in $P$ [by $\bigvee$ elimination on the case 7, twice, which discharges the choice in 7.1, from above. The letters $j$ and $Q$ are not free in this statement].
8. Case: $P$ is $\sharp.$
   1. $k$ is not free in $P$ [definition of *free in*, from the case 8].
   2. $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then $\Rightarrow$ elimination, from 8.1 (definitional)].
   3. $k$ stands in $P$ [by $\sharp$ elimination, from above].
9. $k$ stands in $P$ [by $\curlyvee$ elimination on 4, three times. All cases end with this statement: 5.1, 6.6, 7.9 and 8.3].
10. $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
11. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
12. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
13. $H(P)$ for every tuple $P$ [C11, from above]. ∎

*Proof of part 7.* Let $k$ be any letter for objects. The proof is by C11, where $H(P)$ is: if $P$ is a statement, and
$k$ stands in $P,$ then $k$ lies in $P.$

1. Let $P$ be any tuple.
2. Suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
3. Suppose that $P$ is a statement, and that $k$ stands in $P.$
4. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.4].
5. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$
   1. Take terms $X$ and $Y$ such that $P$ is $X = Y.$
   2. $k$ stands in $X,$ or $k$ stands in $Y$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 5.1].
   3. Case: $k$ stands in $X.$
      1. $X$ is a component of $P$ [definition of *component*, from the choice in 5.1].
      2. $X$ is a tuple [by $\curlywedge$ elimination on the choice in 5.1, then Definition 1.1].
      3. $k$ is $X,$ or $k$ lies in $X$ [by $\curlywedge$ elimination on the choice in 5.1, then part 5, from the case 5.3].
      4. Case: $k$ is $X.$
         1. $X$ lies in $P$ [part 3, from 5.3.1].
         2. $k$ lies in $P$ [equality, from the case 5.3.4 and 5.3.4.1].
      5. Case: $k$ lies in $X.$
         1. $k$ lies in $P$ [part 4, from 5.3.1, 5.3.2 and the case 5.3.5].
      6. $k$ lies in $P$ [by $\curlyvee$ elimination on 5.3.3. Both cases end with this statement: 5.3.4.2 and 5.3.5.1].
   4. Case: $k$ stands in $Y.$
      1. $k$ lies in $P$ [the steps 5.3.1 to 5.3.6, with $Y$ for $X$].
   5. $k$ lies in $P$ [by $\curlyvee$ elimination on 5.2. Both cases end with this statement: 5.3.6 and 5.4.1].
   6. $k$ lies in $P$ [by $\bigvee$ elimination on the case 5, twice, which discharges the choice in 5.1, from above. The letters $X$ and $Y$ are not free in this statement].
6. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
   1. Take statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
   2. $k$ stands in $Q,$ or $k$ stands in $R$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 6.1].
   3. Case: $k$ stands in $Q.$
      1. $Q$ is a component of $P$ [definition of *component*, from the choice in 6.1].
      2. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 6.1, then Definition 1.4].
      3. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 6.3.1 and 6.3.2].
      4. $Q$ is a statement, and $k$ stands in $Q$ [by $\curlywedge$ elimination on the choice in 6.1, then $\curlywedge$ introduction, from the case 6.3].
      5. $k$ lies in $Q$ [by $\Rightarrow$ elimination, from 6.3.3 and 6.3.4].
      6. $k$ lies in $P$ [part 4, from 6.3.1, 6.3.2 and 6.3.5].
   4. Case: $k$ stands in $R.$
      1. $k$ lies in $P$ [the steps 6.3.1 to 6.3.6, with $R$ for $Q$].
   5. $k$ lies in $P$ [by $\curlyvee$ elimination on 6.2. Both cases end with this statement: 6.3.6 and 6.4.1].
   6. $k$ lies in $P$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $Q$ and $R$ are not free in this statement].
7. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
   1. Take a letter $j$ and a statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
   2. $k$ is $j,$ or $k$ stands in $Q$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 7.1].
   3. Case: $k$ is $j.$
      1. $j$ is a component of $P$ [definition of *component*, from the choice in 7.1].
      2. $j$ lies in $P$ [part 3, from above].
      3. $k$ lies in $P$ [equality, from the case 7.3 and 7.3.2].
   4. Case: $k$ stands in $Q.$
      1. $Q$ is a component of $P$ [definition of *component*, from the choice in 7.1].
      2. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 7.1, then Definition 1.4].
      3. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 7.4.1 and 7.4.2].
      4. $Q$ is a statement, and $k$ stands in $Q$ [by $\curlywedge$ elimination on the choice in 7.1, then $\curlywedge$ introduction, from the case 7.4].
      5. $k$ lies in $Q$ [by $\Rightarrow$ elimination, from 7.4.3 and 7.4.4].
      6. $k$ lies in $P$ [part 4, from 7.4.1, 7.4.2 and 7.4.5].
   5. $k$ lies in $P$ [by $\curlyvee$ elimination on 7.2. Both cases end with this statement: 7.3.3 and 7.4.6].
   6. $k$ lies in $P$ [by $\bigvee$ elimination on the case 7, twice, which discharges the choice in 7.1, from above. The letters $j$ and $Q$ are not free in this statement].
8. Case: $P$ is $\sharp.$
   1. $k$ does not stand in $P$ [definition of *stands in*, from the case 8].
   2. $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then $\Rightarrow$ elimination, from 8.1].
   3. $k$ lies in $P$ [by $\sharp$ elimination, from above].
9. $k$ lies in $P$ [by $\curlyvee$ elimination on 4, three times. All cases end with this statement: 5.6, 6.6, 7.6 and 8.3].
10. $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
11. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
12. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
13. $H(P)$ for every tuple $P$ [C11, from above]. ∎

**A number that is greater than every index.** $\mathrm{idx}(X)$ is the second component of $X$ (§1.1.3.6) if this is a
number, and $0$ otherwise. So $\mathrm{idx}((\varphi, n, K))$ is $n.$ $\mathrm{above}(L)$ is defined by T3:
$\mathrm{above}(\varepsilon)$ is $0,$ and $\mathrm{above}(X :: L)$ is
$\mathrm{sum}(\mathrm{idx}(X)\texttt{+1}, \mathrm{above}(L)).$

**Unused.** In C29, let $P$ be a statement $\bigwedge j\ Q$ or $\bigvee j\ Q,$ where $j$ is the letter
$(\varphi, m, K),$ and let $\sigma$ be a replacement. "The terms" are the terms $k[\sigma]$ for the letters $k$ that
are free in $P.$ A number $n$ is ***unused*** if the letter $(\varphi, n, K)$ stands neither in $Q$ nor in one of the
terms.

**C29 (an unused index).**

1. For every letter $i$ for objects, it can be determined whether $i$ stands in one of the terms.
2. For every number $n,$ it can be determined whether $n$ is unused.
3. $\mathrm{above}(L)$ is greater than $\mathrm{idx}(X)$ for every component $X$ of $L.$
4. There is an unused number.

*Proof of part 1.* $P'(X)$ means: $X$ is a letter for objects that is free in $P,$ and $i$ stands in $X[\sigma].$

1. Let $i$ be any letter for objects.
2. For every $X,$ it can be determined whether $P'(X)$ [C15, part 1, and C9, because the two parts of $P'(X)$ are defined by recursion (§1.1.3.7)].
3. It can be determined whether $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [C15, part 6, from above].
4. *From left to right.*
   1. Suppose that $P'(X)$ for some component $X$ of $\mathrm{inside}(P).$
   2. Take a component $X$ of $\mathrm{inside}(P)$ such that $P'(X).$
   3. $i$ stands in one of the terms [by $\curlywedge$ elimination on the choice in 4.2, then $\bigvee$ introduction, with $X$ for $k$].
   4. $i$ stands in one of the terms [by $\bigvee$ elimination on the supposition 4.1, which discharges the choice in 4.2, from above. The letter $X$ is not free in this statement].
   5. If the supposition 4.1 is true, then $i$ stands in one of the terms [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.1].
5. *From right to left.*
   1. Suppose that $i$ stands in one of the terms, which means: in $k[\sigma]$ for some letter $k$ that is free in $P.$
   2. Take a letter $k$ that is free in $P$ such that $i$ stands in $k[\sigma].$
   3. $k$ stands in $P$ [by $\curlywedge$ elimination on the choice in 5.2, then C28, part 6].
   4. $k$ lies in $P$ [C28, part 7, from above].
   5. $k$ is a component of $\mathrm{inside}(P)$ [definition of *lies in*, from above].
   6. $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\bigvee$ introduction, with $k$ for $X,$ from the choice in 5.2 and 5.5].
   7. $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\bigvee$ elimination on the supposition 5.1, which discharges the choice in 5.2, from above. The letter $k$ is not free in this statement].
   8. If the supposition 5.1 is true, then 5.7 is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.1].
6. $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ if and only if $i$ stands in one of the terms [by $\curlywedge$ introduction, from 4.5 and 5.8].
7. It can be determined whether $i$ stands in one of the terms [equivalence, from 3 and 6].
8. This holds for every letter $i$ for objects [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $n$ be any number, and let $i$ be the letter $(\varphi, n, K).$
2. It can be determined whether $i$ stands in $Q$ [C9, because *stands in* is defined by recursion (§1.1.3.7)].
3. It can be determined whether $i$ does not stand in $Q$ [C15, part 4, from above].
4. It can be determined whether $i$ stands in one of the terms [part 1].
5. It can be determined whether $i$ does not stand in one of the terms [C15, part 4, from above].
6. It can be determined whether $n$ is unused [definition of *unused*, and C15, part 1, from 3 and 5].
7. This holds for every number $n$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.* By C4, where $H(L)$ is the statement of part 3 for $L.$

1. *Base.*
   1. $H(\varepsilon)$ [C10, part 1].
2. *Step.*
   1. Let $Y$ be anything and $L$ any tuple.
   2. Suppose that $H(L)$ (the induction hypothesis).
   3. $\mathrm{above}(Y :: L)$ is $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ [definition of $\mathrm{above}$].
   4. $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ is greater than $\mathrm{idx}(Y)$ [C26, part 8].
   5. $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(Y)$ [equality, from 2.3 and 2.4].
   6. Let $X$ be any component of $L.$
   7. $\mathrm{above}(L)$ is greater than $\mathrm{idx}(X)$ [by $\bigwedge$ elimination, from the supposition 2.2 and 2.6].
   8. $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ is greater than $\mathrm{idx}(X)$ [C26, part 7, from above].
   9. $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(X)$ [equality, from 2.3 and 2.8].
   10. This holds for every component $X$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.6].
   11. $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(Y),$ and it is greater than $\mathrm{idx}(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 2.5 and 2.10].
   12. $H(Y :: L)$ [C10, part 2, from right to left, from above].
   13. If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   14. For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C4, from 1.1 and 2.14]. ∎

*Proof of part 4.* $W$ is $\mathrm{inside}(P) \frown \mathrm{inside}(\sigma),$ $n$ is $\mathrm{above}(W),$ and $i$ is the letter
$(\varphi, n, K).$

1. *The letter* $i$ *is new.*
   1. Suppose that $i$ is a component of $W.$
   2. $\mathrm{above}(W)$ is greater than $\mathrm{idx}(i)$ [part 3, from the supposition 1.1].
   3. $\mathrm{idx}(i)$ is $n$ [definition of $\mathrm{idx}$].
   4. $n$ is greater than $n$ [equality, from 1.2 and 1.3, because $n$ is $\mathrm{above}(W)$].
   5. $n$ is not $n$ [C26, part 4, from above].
   6. $n$ is $n$ [equality].
   7. $\sharp$ [by $\Rightarrow$ elimination, from 1.5 (definitional) and 1.6].
   8. $i$ is not a component of $W$ [by definitional $\Rightarrow$ introduction, from above, which discharges the supposition 1.1].
   9. $i$ is a component of $W$ if and only if $i$ is a component of $\mathrm{inside}(P)$ or of $\mathrm{inside}(\sigma)$ [C14, part 1].
   10. It is not true that $i$ is a component of $\mathrm{inside}(P)$ or of $\mathrm{inside}(\sigma)$ [equivalence, from 1.8 and 1.9].
   11. $i$ does not lie in $P,$ and $i$ does not lie in $\sigma$ [definition of *lies in*, and C16, part 1, from left to right, from above].
2. *The statement* $Q.$
   1. Suppose that $i$ stands in $Q.$
   2. $Q$ is a statement, a tuple and a component of $P$ [Definition 1.4, and definition of *component*].
   3. $i$ lies in $Q$ [by $\curlywedge$ elimination on 2.2, then C28, part 7, from the supposition 2.1].
   4. $i$ lies in $P$ [by $\curlywedge$ elimination on 2.2, then C28, part 4, from 2.3].
   5. $\sharp$ [by $\curlywedge$ elimination on 1.11, then $\Rightarrow$ elimination, from 2.4].
   6. $i$ does not stand in $Q$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *The terms.*
   1. Suppose that $i$ stands in one of the terms, which means: in $k[\sigma]$ for some letter $k$ that is free in $P.$
   2. Take a letter $k$ that is free in $P$ such that $i$ stands in $k[\sigma].$
   3. $\mathrm{lookup}(k, \sigma)$ is $0,$ or for some $X,$ $\mathrm{lookup}(k, \sigma)$ is $(k, X),$ and $(k, X)$ is a component of $\sigma$ [definition of *replacement*, and C14, part 3].
   4. Case: $\mathrm{lookup}(k, \sigma)$ is $0.$
      1. $k[\sigma]$ is $k$ [definition of $Y[\sigma],$ from the case 3.4].
      2. $i$ stands in $k$ [by $\curlywedge$ elimination on the choice in 3.2, then equality, from 3.4.1].
      3. $i$ is $k$ [definition of *stands in*, from above].
      4. $k$ stands in $P$ [by $\curlywedge$ elimination on the choice in 3.2, then C28, part 6].
      5. $k$ lies in $P$ [C28, part 7, from above].
      6. $i$ lies in $P$ [equality, from 3.4.3 and 3.4.5].
      7. $\sharp$ [by $\curlywedge$ elimination on 1.11, then $\Rightarrow$ elimination, from 3.4.6].
   5. Case: for some $X,$ $\mathrm{lookup}(k, \sigma)$ is $(k, X),$ and $(k, X)$ is a component of $\sigma.$
      1. Take $X$ such that $\mathrm{lookup}(k, \sigma)$ is $(k, X),$ and $(k, X)$ is a component of $\sigma.$
      2. $k[\sigma]$ is $X$ [by $\curlywedge$ elimination on the choice in 3.5.1, then definition of $Y[\sigma]$].
      3. $i$ stands in $X$ [by $\curlywedge$ elimination on the choice in 3.2, then equality, from 3.5.2].
      4. $X$ is a term [by $\curlywedge$ elimination on the choice in 3.5.1, then definition of *replacement*].
      5. $X$ is a tuple [Definition 1.1, from above].
      6. $X$ is a component of $(k, X)$ [definition of *component*].
      7. $i$ is $X,$ or $i$ lies in $X$ [C28, part 5, from 3.5.3 and 3.5.4].
      8. Case: $i$ is $X.$
         1. $X$ lies in $(k, X)$ [C28, part 3, from 3.5.6].
         2. $i$ lies in $(k, X)$ [equality, from the case 3.5.8 and 3.5.8.1].
      9. Case: $i$ lies in $X.$
         1. $i$ lies in $(k, X)$ [C28, part 4, from 3.5.5, 3.5.6 and the case 3.5.9].
      10. $i$ lies in $(k, X)$ [by $\curlyvee$ elimination on 3.5.7. Both cases end with this statement: 3.5.8.2 and 3.5.9.1].
      11. $i$ lies in $\sigma$ [by $\curlywedge$ elimination on the choice in 3.5.1, then C28, part 4, from 3.5.10].
      12. $\sharp$ [by $\curlywedge$ elimination on 1.11, then $\Rightarrow$ elimination, from 3.5.11].
      13. $\sharp$ [by $\bigvee$ elimination on the case 3.5, which discharges the choice in 3.5.1, from above. The letter $X$ is not free in this statement].
   6. $\sharp$ [by $\curlyvee$ elimination on 3.3. Both cases end with this statement: 3.4.7 and 3.5.13].
   7. $\sharp$ [by $\bigvee$ elimination on the supposition 3.1, which discharges the choice in 3.2, from above. The letter $k$ is not free in this statement].
   8. $i$ does not stand in one of the terms [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $n$ is unused [definition of *unused*, from 2.6 and 3.8].
5. There is an unused number [by $\bigvee$ introduction, from above]. ∎

#### 1.1.7.6 Substitution

**Definition 1.5 (substitution).** Let $\sigma$ be a replacement (§1.1.5.6). The statement $P[\sigma]$ is
defined by recursion on components [C12]. It depends on the form of $P$:

- *An equation* $X = Y.$ $P[\sigma]$ is $X[\sigma] = Y[\sigma].$
- *A conjunction, a disjunction or an implication.* $\sigma$ is carried out in both of the statements of which $P$ is built.
- $\bigwedge j\ Q.$ $P[\sigma]$ is $\bigwedge i\ Q[(j, i) :: \sigma].$ The pair $(j, i)$ stands first. So $j$ is replaced by $i$ in $Q,$ even if $\sigma$ has a pair for $j$ too. The letter $i$ is chosen so that no letter in a term that is put in becomes bound. These terms are $k[\sigma]$ for the letters $k$ that are free in $P$:
  - If $j$ stands in none of these terms, then $i$ is $j.$ Whether this is so can be determined [C29, part 1].
  - Otherwise, $i$ is $j$ with another index. It is the smallest index for which $i$ stands neither in $Q$ nor in any of these terms. There is such an index [C29, part 4], and the smallest one is found by trying $0,$ $1,$ $2,$ and so on [C27, and C29, part 2].
- $\bigvee j\ Q.$ The same holds with $\bigvee$ for $\bigwedge.$
- $\sharp.$ $P[\sigma]$ is $\sharp.$

$P[X/k]$ and $P[X/j, Y/k]$ are written as for terms. $P[X/k]$ is called the result of the ***substitution*** of $X$
for $k$ in $P.$

The notation $[X/k]$ applies only to the statement directly before it. So $\bigwedge j\ Q[X/k]$ is
$\bigwedge j\ (Q[X/k]).$ If several substitutions follow each other, they are carried out from left to right. If
$P$ is written with an abbreviation, the substitution is carried out in the statement for which it stands.

**Example.** Let $P$ be the statement $\bigvee j\ j = k\texttt{+1}.$ Then $P[j/k]$ is the statement
$\bigvee j'\ j' = j\texttt{+1}.$ It is not $\bigvee j\ j = j\texttt{+1},$ which is false.

In the following proof, both kinds of equality occur. $P \doteq (X = Y)$ says that $P$ is the equation $X = Y.$ The
parentheses only show what belongs together, and do not form a tuple. In $P \doteq \sharp,$ $\sharp$ is the
statement, and not the mark.

**C30 (substitution in a statement).**
$P \text{ is a statement} \curlywedge \sigma \text{ is a replacement} \Rightarrow P[\sigma] \text{ is a statement}.$

*Proof.* By C11, where $H(P)$ is: for every replacement $\sigma,$
$P \text{ is a statement} \Rightarrow P[\sigma] \text{ is a statement}.$

1. Let $P$ be any tuple.
2. Suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
3. Let $\sigma$ be any replacement.
4. Suppose that $P$ is a statement.
5. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P \doteq (\bigwedge j\ Q) \curlyvee P \doteq (\bigvee j\ Q)$ for some $j$ and $Q,$ or $P \doteq \sharp$ [Definition 1.4, from the supposition 4].
6. Case: $P \doteq (X = Y)$ for some terms $X$ and $Y$ of the same kind.
   1. Take terms $X$ and $Y$ of the same kind such that $P \doteq (X = Y).$
   2. $X[\sigma]$ is a term of the same kind as $X$ [C22, part 2].
   3. $Y[\sigma]$ is a term of the same kind as $Y$ [C22, part 2].
   4. $X[\sigma]$ and $Y[\sigma]$ have the same kind [by $\curlywedge$ elimination on the choice in 6.1, then equality, from 6.2 and 6.3].
   5. $X[\sigma] = Y[\sigma]$ is a statement [Definition 1.4, from 6.2, 6.3 and 6.4].
   6. $P[\sigma] \doteq (X[\sigma] = Y[\sigma])$ [by $\curlywedge$ elimination on the choice in 6.1, then Definition 1.5].
   7. $P[\sigma]$ is a statement [equality, from 6.5 and 6.6].
   8. $P[\sigma]$ is a statement [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $X$ and $Y$ are not free in this statement].
7. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
   1. Take statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
   2. $Q$ is a component of $P$ [definition of *component*, from the choice in 7.1].
   3. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 7.1, then Definition 1.4].
   4. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 7.2 and 7.3].
   5. $Q \text{ is a statement} \Rightarrow Q[\sigma] \text{ is a statement}$ [by $\bigwedge$ elimination, from above].
   6. $Q[\sigma]$ is a statement [by $\curlywedge$ elimination on the choice in 7.1, then $\Rightarrow$ elimination, from above].
   7. $R[\sigma]$ is a statement [the steps 7.2 to 7.6, with $R$ for $Q$].
   8. The conjunction of $Q[\sigma]$ and $R[\sigma]$ is a statement [Definition 1.4, from 7.6 and 7.7].
   9. The disjunction of $Q[\sigma]$ and $R[\sigma]$ is a statement [Definition 1.4, from 7.6 and 7.7].
   10. The implication of $Q[\sigma]$ and $R[\sigma]$ is a statement [Definition 1.4, from 7.6 and 7.7].
   11. $P[\sigma]$ is a statement [Definition 1.5, from 7.8, 7.9 and 7.10].
   12. $P[\sigma]$ is a statement [by $\bigvee$ elimination on the case 7, twice, which discharges the choice in 7.1, from above. The letters $Q$ and $R$ are not free in this statement].
8. Case: $P \doteq (\bigwedge j\ Q) \curlyvee P \doteq (\bigvee j\ Q)$ for some letter $j$ and some statement $Q.$
   1. Take a letter $j$ and a statement $Q$ such that $P \doteq (\bigwedge j\ Q) \curlyvee P \doteq (\bigvee j\ Q).$
   2. The letter $i$ of Definition 1.5 has the kind of $j$ [Definition 1.5].
   3. $(j, i) :: \sigma$ is a replacement [definition of *replacement*, from above].
   4. $Q$ is a component of $P$ [definition of *component*, from the choice in 8.1].
   5. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 8.1, then Definition 1.4].
   6. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 8.4 and 8.5].
   7. $Q \text{ is a statement} \Rightarrow Q[(j, i) :: \sigma] \text{ is a statement}$ [by $\bigwedge$ elimination, with $(j, i) :: \sigma$ for $\sigma,$ from 8.6 and 8.3].
   8. $Q[(j, i) :: \sigma]$ is a statement [by $\curlywedge$ elimination on the choice in 8.1, then $\Rightarrow$ elimination, from above].
   9. $\bigwedge i\ Q[(j, i) :: \sigma]$ is a statement [Definition 1.4, from above].
   10. $\bigvee i\ Q[(j, i) :: \sigma]$ is a statement [Definition 1.4, from 8.8].
   11. $P[\sigma]$ is a statement [Definition 1.5, from 8.9 and 8.10].
   12. $P[\sigma]$ is a statement [by $\bigvee$ elimination on the case 8, twice, which discharges the choice in 8.1, from above. The letters $j$ and $Q$ are not free in this statement].
9. Case: $P \doteq \sharp.$
   1. $P[\sigma] \doteq \sharp$ [Definition 1.5, from the case 9].
   2. $P[\sigma]$ is a statement [equality, from above, because $\sharp$ is a statement by Definition 1.4].
10. $P[\sigma]$ is a statement [by $\curlyvee$ elimination on 5, three times. All cases end with this statement: 6.8, 7.12, 8.12 and 9.2].
11. $P \text{ is a statement} \Rightarrow P[\sigma] \text{ is a statement}$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4].
12. $H(P)$ [by $\bigwedge$ introduction, from above, announced in 3].
13. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
14. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
15. $H(P)$ for every tuple $P$ [C11, from above]. ∎

#### 1.1.7.7 Facts about substitution

**C31 (only the free letters matter).** Let $\sigma$ and $\tau$ be replacements, $Y$ a term, and $P$ a
statement.

1. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma]$ is $Y[\tau].$
2. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma]$ is $P[\tau].$
3. $Y[\varepsilon]$ is $Y,$ and $P[\varepsilon]$ is $P.$
4. If $k$ is not free in $P,$ then $P[X/k]$ is $P.$

*Proof of part 1.* Let $\sigma$ and $\tau$ be any replacements. The proof is by C11, where $H(Y)$ is: if $Y$ is a
term, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma]$ is $Y[\tau].$

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term, and that $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y.$
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
5. Case: $Y$ is a letter for objects.
   1. $Y$ stands in $Y$ [definition of *stands in*].
   2. $Y[\sigma]$ is $Y[\tau]$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, with $Y$ for $k,$ from 5.1].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. Let $Z$ be any component of $L.$
   3. $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 6.1 and 6.2].
   4. $Z$ is a tuple [Definition 1.1, from above].
   5. Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 6.1 and 6.2].
   6. Let $k$ be any letter that stands in $Z.$
   7. $k$ stands in $Y$ [by $\bigwedge$ elimination, from 6.5 and 6.6].
   8. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 6.7].
   9. $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, from above, announced in 6.6].
   10. $Z$ is a component of $Y$ [definition of *component*, from the choice in 6.1 and 6.2].
   11. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 6.4 and 6.10].
   12. $Z$ is a term, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Z$ [by $\curlywedge$ introduction, from 6.3 and 6.9].
   13. $Z[\sigma]$ is $Z[\tau]$ [by $\Rightarrow$ elimination, from 6.11 and 6.12].
   14. $Z[\sigma]$ is $Z[\tau]$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 6.2].
   15. $L[\sigma]$ is $L[\tau]$ [C13, part 1, from above].
   16. $Y[\sigma]$ is $Y[\tau]$ [definition of $Y[\sigma],$ from the choice in 6.1 and 6.15].
   17. $Y[\sigma]$ is $Y[\tau]$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $Y[\sigma]$ is $Y[\tau]$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.2 and 6.17].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 2.* By C11, where $H(P)$ is: for all replacements $\sigma$ and $\tau,$ if $P$ is a statement, and
$k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma]$ is $P[\tau].$

1. Let $P$ be any tuple.
2. Suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
3. Let $\sigma$ and $\tau$ be any replacements.
4. Suppose that $P$ is a statement, and that $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P.$
5. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.4].
6. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$
   1. Take terms $X$ and $Y$ such that $P$ is $X = Y.$
   2. Every letter that stands in $X$ is free in $P$ [definition of *free in*, from the choice in 6.1].
   3. Let $k$ be any letter that stands in $X.$
   4. $k$ is free in $P$ [by $\bigwedge$ elimination, from 6.2 and 6.3].
   5. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 6.4].
   6. $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, from above, announced in 6.3].
   7. $X[\sigma]$ is $X[\tau]$ [part 1, from above].
   8. $Y[\sigma]$ is $Y[\tau]$ [the steps 6.2 to 6.7, with $Y$ for $X$].
   9. $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from 6.7 and 6.8].
   10. $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $X$ and $Y$ are not free in this statement].
7. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
   1. Take statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
   2. Every letter that is free in $Q$ is free in $P$ [definition of *free in*, from the choice in 7.1].
   3. Let $k$ be any letter that is free in $Q.$
   4. $k$ is free in $P$ [by $\bigwedge$ elimination, from 7.2 and 7.3].
   5. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 7.4].
   6. $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, from above, announced in 7.3].
   7. $Q$ is a component of $P$ [definition of *component*, from the choice in 7.1].
   8. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 7.1, then Definition 1.4].
   9. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 7.7 and 7.8].
   10. If $Q$ is a statement, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q,$ then $Q[\sigma]$ is $Q[\tau]$ [by $\bigwedge$ elimination, twice, from above].
   11. $Q$ is a statement, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q$ [by $\curlywedge$ elimination on the choice in 7.1, then $\curlywedge$ introduction, from 7.6].
   12. $Q[\sigma]$ is $Q[\tau]$ [by $\Rightarrow$ elimination, from 7.10 and 7.11].
   13. $R[\sigma]$ is $R[\tau]$ [the steps 7.2 to 7.12, with $R$ for $Q$].
   14. $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from 7.12 and 7.13].
   15. $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination on the case 7, twice, which discharges the choice in 7.1, from above. The letters $Q$ and $R$ are not free in this statement].
8. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
   1. Take a letter $j$ and a statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
   2. The letter $i$ is the same for $\sigma$ and for $\tau$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.5].
   3. Let $k$ be any letter that is free in $Q.$
   4. $k$ is $j,$ or $k$ is not $j$ [C9].
   5. Case: $k$ is $j.$
      1. $k[(j, i) :: \sigma]$ is $i$ [definition of $Y[\sigma],$ from the case 8.5].
      2. $k[(j, i) :: \tau]$ is $i$ [definition of $Y[\sigma],$ from the case 8.5].
      3. $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [equality, from 8.5.1 and 8.5.2].
   6. Case: $k$ is not $j.$
      1. $k$ is free in $P$ [definition of *free in*, from the choice in 8.1, 8.3 and the case 8.6].
      2. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 8.6.1].
      3. $k[(j, i) :: \sigma]$ is $k[\sigma]$ [definition of $Y[\sigma],$ from the case 8.6].
      4. $k[(j, i) :: \tau]$ is $k[\tau]$ [definition of $Y[\sigma],$ from the case 8.6].
      5. $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [equality, from 8.6.2, 8.6.3 and 8.6.4].
   7. $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [by $\curlyvee$ elimination on 8.4. Both cases end with this statement: 8.5.3 and 8.6.5].
   8. This holds for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, from above, announced in 8.3].
   9. $Q$ is a component of $P$ [definition of *component*, from the choice in 8.1].
   10. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 8.1, then Definition 1.4].
   11. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 8.9 and 8.10].
   12. If $Q$ is a statement, and $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q,$ then $Q[(j, i) :: \sigma]$ is $Q[(j, i) :: \tau]$ [by $\bigwedge$ elimination, twice, with $(j, i) :: \sigma$ for $\sigma$ and $(j, i) :: \tau$ for $\tau,$ from above, because $i$ has the kind of $j$ by Definition 1.5].
   13. $Q$ is a statement, and $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q$ [by $\curlywedge$ elimination on the choice in 8.1, then $\curlywedge$ introduction, from 8.8].
   14. $Q[(j, i) :: \sigma]$ is $Q[(j, i) :: \tau]$ [by $\Rightarrow$ elimination, from 8.12 and 8.13].
   15. $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from 8.2 and 8.14].
   16. $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination on the case 8, twice, which discharges the choice in 8.1, from above. The letters $j$ and $Q$ are not free in this statement].
9. Case: $P$ is $\sharp.$
   1. $P[\sigma]$ is $\sharp$ [Definition 1.5, from the case 9].
   2. $P[\tau]$ is $\sharp$ [Definition 1.5, from the case 9].
   3. $P[\sigma]$ is $P[\tau]$ [equality, from 9.1 and 9.2].
10. $P[\sigma]$ is $P[\tau]$ [by $\curlyvee$ elimination on 5, three times. All cases end with this statement: 6.10, 7.15, 8.16 and 9.3].
11. If the supposition 4 is true, then $P[\sigma]$ is $P[\tau]$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4].
12. $H(P)$ [by $\bigwedge$ introduction, from above, announced in 3].
13. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
14. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
15. $H(P)$ for every tuple $P$ [C11, from above]. ∎

*Proof of part 3, for terms.* By C11, where $H(Y)$ is: if $Y$ is a term, then $Y[\varepsilon]$ is $Y.$

1. Let $Y$ be any tuple.
2. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
3. Suppose that $Y$ is a term.
4. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1, from the supposition 3].
5. Case: $Y$ is a letter for objects.
   1. $\mathrm{lookup}(Y, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].
   2. $Y[\varepsilon]$ is $Y$ [definition of $Y[\sigma],$ from 5.1 and the case 5].
6. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. Let $Z$ be any component of $L.$
   3. $Z$ is a term [C21, part 3, from the supposition 3, the choice in 6.1 and 6.2].
   4. $Z$ is a tuple [Definition 1.1, from above].
   5. $Z$ is a component of $Y$ [definition of *component*, from the choice in 6.1 and 6.2].
   6. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 6.4 and 6.5].
   7. $Z[\varepsilon]$ is $Z$ [by $\Rightarrow$ elimination, from 6.6 and 6.3].
   8. $Z[\varepsilon]$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 6.2].
   9. $L[\varepsilon]$ is $L$ [C13, part 2, from above].
   10. $Y[\varepsilon]$ is $Y$ [definition of $Y[\sigma],$ from the choice in 6.1 and 6.9].
   11. $Y[\varepsilon]$ is $Y$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $F$ and $L$ are not free in this statement].
7. $Y[\varepsilon]$ is $Y$ [by $\curlyvee$ elimination on 4. Both cases end with this statement: 5.2 and 6.11].
8. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
9. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
11. $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 3, for statements.* By C11, where $H(P)$ is: if $P$ is a statement, then $P[\varepsilon]$ is $P.$

1. Let $P$ be any tuple.
2. Suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
3. Suppose that $P$ is a statement.
4. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [Definition 1.4, from the supposition 3].
5. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$
   1. Take terms $X$ and $Y$ such that $P$ is $X = Y.$
   2. $X[\varepsilon]$ is $X$ [part 3, for terms].
   3. $Y[\varepsilon]$ is $Y$ [part 3, for terms].
   4. $P[\varepsilon]$ is $P$ [Definition 1.5, from 5.2 and 5.3].
   5. $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination on the case 5, twice, which discharges the choice in 5.1, from above. The letters $X$ and $Y$ are not free in this statement].
6. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
   1. Take statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
   2. $Q$ is a component of $P$ [definition of *component*, from the choice in 6.1].
   3. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 6.1, then Definition 1.4].
   4. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 6.2 and 6.3].
   5. $Q[\varepsilon]$ is $Q$ [by $\curlywedge$ elimination on the choice in 6.1, then $\Rightarrow$ elimination, from 6.4].
   6. $R[\varepsilon]$ is $R$ [the steps 6.2 to 6.5, with $R$ for $Q$].
   7. $P[\varepsilon]$ is $P$ [Definition 1.5, from 6.5 and 6.6].
   8. $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination on the case 6, twice, which discharges the choice in 6.1, from above. The letters $Q$ and $R$ are not free in this statement].
7. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
   1. Take a letter $j$ and a statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
   2. $j$ is not free in $P$ [definition of *free in*, from the choice in 7.1].
   3. Let $k$ be any letter that is free in $P.$
   4. $k$ is not $j$ [C8, part 2, for the statement that $X$ is free in $P,$ from 7.3 and 7.2].
   5. $j$ is not $k$ [C8, part 1, from above].
   6. $j$ does not stand in $k$ [definition of *stands in*, from above].
   7. $k[\varepsilon]$ is $k$ [part 3, for terms].
   8. $j$ does not stand in $k[\varepsilon]$ [equality, from 7.6 and 7.7].
   9. This holds for every letter $k$ that is free in $P$ [by $\bigwedge$ introduction, from above, announced in 7.3].
   10. The letter $i$ is $j$ [Definition 1.5, from above].
   11. Let $k$ be any letter for objects.
   12. $j$ is $k,$ or $j$ is not $k$ [C9].
   13. Case: $j$ is $k.$
       1. $k[(j, j) :: \varepsilon]$ is $j$ [definition of $Y[\sigma],$ from the case 7.13].
       2. $k[\varepsilon]$ is $k$ [part 3, for terms].
       3. $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ [equality, from 7.13.1, 7.13.2 and the case 7.13].
   14. Case: $j$ is not $k.$
       1. $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ [definition of $Y[\sigma],$ from the case 7.14].
   15. $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ [by $\curlyvee$ elimination on 7.12. Both cases end with this statement: 7.13.3 and 7.14.1].
   16. This holds for every letter $k$ for objects [by $\bigwedge$ introduction, from above, announced in 7.11].
   17. $Q[(j, j) :: \varepsilon]$ is $Q[\varepsilon]$ [by $\curlywedge$ elimination on the choice in 7.1, then part 2, from 7.16].
   18. $Q$ is a component of $P$ [definition of *component*, from the choice in 7.1].
   19. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 7.1, then Definition 1.4].
   20. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 7.18 and 7.19].
   21. $Q[\varepsilon]$ is $Q$ [by $\curlywedge$ elimination on the choice in 7.1, then $\Rightarrow$ elimination, from 7.20].
   22. $P[\varepsilon]$ is $P$ [Definition 1.5, from the choice in 7.1, 7.10, 7.17 and 7.21].
   23. $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination on the case 7, twice, which discharges the choice in 7.1, from above. The letters $j$ and $Q$ are not free in this statement].
8. Case: $P$ is $\sharp.$
   1. $P[\varepsilon]$ is $\sharp$ [Definition 1.5, from the case 8].
   2. $P[\varepsilon]$ is $P$ [equality, from 8.1 and the case 8].
9. $P[\varepsilon]$ is $P$ [by $\curlyvee$ elimination on 4, three times. All cases end with this statement: 5.5, 6.8, 7.23 and 8.2].
10. $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3].
11. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
12. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
13. $H(P)$ for every tuple $P$ [C11, from above]. ∎

*Proof of part 4.*

1. Let $P$ be any statement, $k$ any letter for objects, and $X$ any term of the kind of $k.$
2. Suppose that $k$ is not free in $P.$
3. Let $j$ be any letter that is free in $P.$
4. $j$ is not $k$ [C8, part 2, for the statement that $X$ is free in $P,$ from 3 and the supposition 2].
5. $j[X/k]$ is $j[\varepsilon]$ [definition of $Y[\sigma],$ and C8, part 1, from above].
6. $j[X/k]$ is $j[\varepsilon]$ for every letter $j$ that is free in $P$ [by $\bigwedge$ introduction, from above, announced in 3].
7. $P[X/k]$ is $P[\varepsilon]$ [part 2, from above].
8. $P[\varepsilon]$ is $P$ [part 3, for statements].
9. $P[X/k]$ is $P$ [equality, from 7 and 8].
10. If $k$ is not free in $P,$ then $P[X/k]$ is $P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
11. This holds for all $P,$ $k$ and $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C32 (exchanging a letter and back).** Let $j$ and $k$ be different letters for objects of the same kind.

1. If $j$ does not stand in the term $Y,$ then $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y.$
2. If $j$ does not stand in the statement $P,$ then $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j]$ is $P.$

*Proof of part 1.* "The assertion" means: $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y.$ The proof is by
C11, where $H(Y)$ is: if $Y$ is a term, and $j$ does not stand in $Y,$ then the assertion.

1. Let $j$ and $k$ be any letters for objects of the same kind.
2. Suppose that $j$ is not $k.$
3. $k$ is not $j$ [C8, part 1, from the supposition 2].
4. Let $Y$ be any tuple.
5. Suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
6. Suppose that $Y$ is a term, and that $j$ does not stand in $Y.$
7. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 6, then Definition 1.1].
8. Case: $Y$ is a letter for objects.
   1. $Y$ is $k,$ or $Y$ is not $k$ [C9].
   2. Case: $Y$ is $k.$
      1. $Y[j/k]$ is $j$ [definition of $Y[\sigma],$ from the case 8.2].
      2. $j[k/j]$ is $k$ [definition of $Y[\sigma]$].
      3. $k$ does not stand in $j$ [definition of *stands in*, from 3].
      4. $k$ does not stand in $Y[j/k]$ [equality, from 8.2.1 and 8.2.3].
      5. $Y[j/k][k/j]$ is $Y$ [equality, from 8.2.1, 8.2.2 and the case 8.2].
      6. The assertion [by $\curlywedge$ introduction, from 8.2.4 and 8.2.5].
   3. Case: $Y$ is not $k.$
      1. $j$ is not $Y$ [by $\curlywedge$ elimination on the supposition 6, then definition of *stands in*, from the case 8].
      2. $k$ is not $Y$ [C8, part 1, from the case 8.3].
      3. $Y[j/k]$ is $Y$ [definition of $Y[\sigma],$ from 8.3.2].
      4. $Y[k/j]$ is $Y$ [definition of $Y[\sigma],$ from 8.3.1].
      5. $k$ does not stand in $Y$ [definition of *stands in*, from 8.3.2].
      6. $k$ does not stand in $Y[j/k]$ [equality, from 8.3.3 and 8.3.5].
      7. $Y[j/k][k/j]$ is $Y$ [equality, from 8.3.3 and 8.3.4].
      8. The assertion [by $\curlywedge$ introduction, from 8.3.6 and 8.3.7].
   4. The assertion [by $\curlyvee$ elimination on 8.1. Both cases end with this statement: 8.2.6 and 8.3.8].
9. Case: $Y$ is $F :: L$ for some $F$ and $L.$
   1. Take $F$ and $L$ such that $Y$ is $F :: L.$
   2. For every component $Z$ of $L,$ $j$ does not stand in $Z$ [by $\curlywedge$ elimination on the supposition 6, then definition of *stands in*, and C10, part 5, from left to right, from the choice in 9.1].
   3. Let $Z$ be any component of $L.$
   4. $Z$ is a term [by $\curlywedge$ elimination on the supposition 6, then C21, part 3, from the choice in 9.1 and 9.3].
   5. $Z$ is a tuple [Definition 1.1, from above].
   6. $Z$ is a component of $Y$ [definition of *component*, from the choice in 9.1 and 9.3].
   7. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 5, 9.5 and 9.6].
   8. $j$ does not stand in $Z$ [by $\bigwedge$ elimination, from 9.2 and 9.3].
   9. $Z$ is a term, and $j$ does not stand in $Z$ [by $\curlywedge$ introduction, from 9.4 and 9.8].
   10. $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\Rightarrow$ elimination, from 9.7 and 9.9].
   11. This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 9.3].
   12. Let $Z$ be any component of $L.$
   13. $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\bigwedge$ elimination, from 9.11 and 9.12].
   14. $Z[j/k][k/j]$ is $Z$ [by $\curlywedge$ elimination, from above].
   15. $Z[j/k][k/j]$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 9.12].
   16. $L[j/k][k/j]$ is $L$ [C13, part 3, from above].
   17. Let $W$ be any component of $L[j/k].$
   18. $W$ is $Z[j/k]$ for some component $Z$ of $L$ [C13, part 4, from above].
   19. Take a component $Z$ of $L$ such that $W$ is $Z[j/k].$
   20. $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\curlywedge$ elimination on the choice in 9.19, then $\bigwedge$ elimination, from 9.11].
   21. $k$ does not stand in $W$ [by $\curlywedge$ elimination on the choice in 9.19 and on 9.20, then equality].
   22. $k$ does not stand in $W$ [by $\bigvee$ elimination on 9.18, which discharges the choice in 9.19, from above. The letter $Z$ is not free in this statement].
   23. For every component $W$ of $L[j/k],$ $k$ does not stand in $W$ [by $\bigwedge$ introduction, from above, announced in 9.17].
   24. $k$ does not stand in $Y[j/k]$ [definition of $Y[\sigma]$ and of *stands in*, and C10, part 5, from right to left, from the choice in 9.1 and 9.23].
   25. $Y[j/k][k/j]$ is $Y$ [definition of $Y[\sigma],$ from the choice in 9.1 and 9.16].
   26. The assertion [by $\curlywedge$ introduction, from 9.24 and 9.25].
   27. The assertion [by $\bigvee$ elimination on the case 9, twice, which discharges the choice in 9.1, from above. The letters $F$ and $L$ are not free in this statement].
10. The assertion [by $\curlyvee$ elimination on 7. Both cases end with this statement: 8.4 and 9.27].
11. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 6].
12. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5].
13. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 4].
14. $H(Y)$ for every tuple $Y$ [C11, from above].
15. If $j$ is not $k,$ then $H(Y)$ for every tuple $Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
16. This holds for all letters $j$ and $k$ for objects of the same kind [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* "The assertion" means: $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j]$ is
$P.$ The proof is by C11, where $H(P)$ is: if $P$ is a statement, and $j$ does not stand in $P,$ then the assertion.

1. Let $j$ and $k$ be any letters for objects of the same kind.
2. Suppose that $j$ is not $k.$
3. $k$ is not $j$ [C8, part 1, from the supposition 2].
4. Let $P$ be any tuple.
5. Suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
6. Suppose that $P$ is a statement, and that $j$ does not stand in $P.$
7. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 6, then Definition 1.4].
8. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$
   1. Take terms $X$ and $Y$ such that $P$ is $X = Y.$
   2. $j$ does not stand in $X,$ and $j$ does not stand in $Y$ [by $\curlywedge$ elimination on the supposition 6, then definition of *stands in*, and C16, part 1, from left to right, from the choice in 8.1].
   3. $k$ does not stand in $X[j/k],$ and $X[j/k][k/j]$ is $X$ [by $\curlywedge$ elimination on 8.2, then part 1].
   4. $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y$ [by $\curlywedge$ elimination on 8.2, then part 1].
   5. $j$ is not free in $P$ [definition of *free in*, and C16, part 1, from right to left, from the choice in 8.1 and 8.2].
   6. $k$ does not stand in $X[j/k],$ and $k$ does not stand in $Y[j/k]$ [by $\curlywedge$ elimination on 8.3 and on 8.4, then $\curlywedge$ introduction].
   7. $k$ is not free in $P[j/k]$ [Definition 1.5, definition of *free in*, and C16, part 1, from right to left, from the choice in 8.1 and 8.6].
   8. $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 8.3 and on 8.4, then Definition 1.5, twice, from the choice in 8.1].
   9. The assertion [by $\curlywedge$ introduction, twice, from 8.5, 8.7 and 8.8].
   10. The assertion [by $\bigvee$ elimination on the case 8, twice, which discharges the choice in 8.1, from above. The letters $X$ and $Y$ are not free in this statement].
9. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
   1. Take statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
   2. $j$ does not stand in $Q,$ and $j$ does not stand in $R$ [by $\curlywedge$ elimination on the supposition 6, then definition of *stands in*, and C16, part 1, from left to right, from the choice in 9.1].
   3. $Q$ is a component of $P$ [definition of *component*, from the choice in 9.1].
   4. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 9.1, then Definition 1.4].
   5. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 5, 9.3 and 9.4].
   6. $Q$ is a statement, and $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the choice in 9.1 and on 9.2, then $\curlywedge$ introduction].
   7. $j$ is not free in $Q,$ $k$ is not free in $Q[j/k],$ and $Q[j/k][k/j]$ is $Q$ [by $\Rightarrow$ elimination, from 9.5 and 9.6].
   8. $j$ is not free in $R,$ $k$ is not free in $R[j/k],$ and $R[j/k][k/j]$ is $R$ [the steps 9.3 to 9.7, with $R$ for $Q$].
   9. $j$ is not free in $Q,$ and $j$ is not free in $R$ [by $\curlywedge$ elimination on 9.7 and on 9.8, then $\curlywedge$ introduction].
   10. $j$ is not free in $P$ [definition of *free in*, and C16, part 1, from right to left, from the choice in 9.1 and 9.9].
   11. $k$ is not free in $Q[j/k],$ and $k$ is not free in $R[j/k]$ [by $\curlywedge$ elimination on 9.7 and on 9.8, then $\curlywedge$ introduction].
   12. $k$ is not free in $P[j/k]$ [Definition 1.5, definition of *free in*, and C16, part 1, from right to left, from the choice in 9.1 and 9.11].
   13. $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 9.7 and on 9.8, then Definition 1.5, twice, from the choice in 9.1].
   14. The assertion [by $\curlywedge$ introduction, twice, from 9.10, 9.12 and 9.13].
   15. The assertion [by $\bigvee$ elimination on the case 9, twice, which discharges the choice in 9.1, from above. The letters $Q$ and $R$ are not free in this statement].
10. Case: $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q$ for some letter $i$ and some statement $Q.$ The steps are written for $\bigwedge.$ For $\bigvee,$ put $\bigvee$ for $\bigwedge.$
    1. Take a letter $i$ and a statement $Q$ such that $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q.$
    2. $j$ is not $i,$ and $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the supposition 6, then definition of *stands in*, and C16, part 1, from left to right, from the choice in 10.1].
    3. $j$ is not $i$ [by $\curlywedge$ elimination, from above].
    4. $i$ is not $j$ [C8, part 1, from above].
    5. $Q$ is a component of $P$ [definition of *component*, from the choice in 10.1].
    6. $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 10.1, then Definition 1.4].
    7. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 5, 10.5 and 10.6].
    8. $Q$ is a statement, and $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the choice in 10.1 and on 10.2, then $\curlywedge$ introduction].
    9. $j$ is not free in $Q,$ $k$ is not free in $Q[j/k],$ and $Q[j/k][k/j]$ is $Q$ [by $\Rightarrow$ elimination, from 10.7 and 10.8].
    10. If $j$ is free in $P,$ then $j$ is free in $Q$ [definition of *free in*, from the choice in 10.1].
    11. $j$ is not free in $P$ [by $\curlywedge$ elimination on 10.9, then C16, part 2, from 10.10].
    12. $i$ is $k,$ or $i$ is not $k$ [C9].
    13. Case: $i$ is $k.$
        1. $k$ is not free in $P$ [definition of *free in*, from the choice in 10.1 and the case 10.13].
        2. $P[j/k]$ is $P$ [C31, part 4, from above].
        3. $P[k/j]$ is $P$ [C31, part 4, from 10.11].
        4. $k$ is not free in $P[j/k]$ [equality, from 10.13.1 and 10.13.2].
        5. $P[j/k][k/j]$ is $P$ [equality, from 10.13.2 and 10.13.3].
        6. The assertion [by $\curlywedge$ introduction, twice, from 10.11, 10.13.4 and 10.13.5].
    14. Case: $i$ is not $k.$
        1. $i$ is not free in $P$ [definition of *free in*, from the choice in 10.1].
        2. Let $l$ be any letter that is free in $P.$
        3. $l$ is not $i$ [C8, part 2, for the statement that $X$ is free in $P,$ from 10.14.2 and 10.14.1].
        4. $i$ is not $l$ [C8, part 1, from above].
        5. $k$ is $l,$ or $k$ is not $l$ [C9].
        6. Case: $k$ is $l.$
           1. $l[j/k]$ is $j$ [definition of $Y[\sigma],$ from the case 10.14.6].
           2. $i$ does not stand in $j$ [definition of *stands in*, from 10.4].
           3. $i$ does not stand in $l[j/k]$ [equality, from 10.14.6.1 and 10.14.6.2].
        7. Case: $k$ is not $l.$
           1. $l[j/k]$ is $l$ [definition of $Y[\sigma],$ from the case 10.14.7].
           2. $i$ does not stand in $l$ [definition of *stands in*, from 10.14.4].
           3. $i$ does not stand in $l[j/k]$ [equality, from 10.14.7.1 and 10.14.7.2].
        8. $i$ does not stand in $l[j/k]$ [by $\curlyvee$ elimination on 10.14.5. Both cases end with this statement: 10.14.6.3 and 10.14.7.3].
        9. This holds for every letter $l$ that is free in $P$ [by $\bigwedge$ introduction, from above, announced in 10.14.2].
        10. $P[j/k]$ is $\bigwedge i\ Q[i/i, j/k]$ [Definition 1.5, from the choice in 10.1 and 10.14.9].
        11. Let $l$ be any letter for objects.
        12. $i$ is $l,$ or $i$ is not $l$ [C9].
        13. Case: $i$ is $l.$
            1. $l[i/i, j/k]$ is $i$ [definition of $Y[\sigma],$ from the case 10.14.13].
            2. $i[j/k]$ is $i$ [definition of $Y[\sigma],$ and C8, part 1, from the case 10.14].
            3. $l[i/i, j/k]$ is $l[j/k]$ [equality, from 10.14.13.1, 10.14.13.2 and the case 10.14.13].
        14. Case: $i$ is not $l.$
            1. $l[i/i, j/k]$ is $l[j/k]$ [definition of $Y[\sigma],$ from the case 10.14.14].
        15. $l[i/i, j/k]$ is $l[j/k]$ [by $\curlyvee$ elimination on 10.14.12. Both cases end with this statement: 10.14.13.3 and 10.14.14.1].
        16. This holds for every letter $l$ for objects [by $\bigwedge$ introduction, from above, announced in 10.14.11].
        17. $Q[i/i, j/k]$ is $Q[j/k]$ [by $\curlywedge$ elimination on the choice in 10.1, then C31, part 2, from 10.14.16].
        18. $P[j/k]$ is $\bigwedge i\ Q[j/k]$ [equality, from 10.14.10 and 10.14.17].
        19. If $k$ is free in $P[j/k],$ then $k$ is free in $Q[j/k]$ [definition of *free in*, from above].
        20. $k$ is not free in $P[j/k]$ [by $\curlywedge$ elimination on 10.9, then C16, part 2, from 10.14.19].
        21. $i$ is not free in $P[j/k]$ [definition of *free in*, from 10.14.18].
        22. For every letter $l$ that is free in $P[j/k],$ $i$ does not stand in $l[k/j]$ [the steps 10.14.2 to 10.14.9, with $P[j/k]$ for $P,$ and with $j$ and $k$ exchanged. 10.14.21 takes the place of 10.14.1, and the case 10.14 that of 10.4].
        23. $P[j/k][k/j]$ is $\bigwedge i\ Q[j/k][i/i, k/j]$ [Definition 1.5, from 10.14.18 and 10.14.22].
        24. $l[i/i, k/j]$ is $l[k/j]$ for every letter $l$ for objects [the steps 10.14.11 to 10.14.16, with $j$ and $k$ exchanged. 10.4 takes the place of the case 10.14].
        25. $Q[j/k]$ is a statement [by $\curlywedge$ elimination on the choice in 10.1, then C30].
        26. $Q[j/k][i/i, k/j]$ is $Q[j/k][k/j]$ [C31, part 2, from 10.14.24 and 10.14.25].
        27. $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 10.9, then equality, from the choice in 10.1, 10.14.23 and 10.14.26].
        28. The assertion [by $\curlywedge$ introduction, twice, from 10.11, 10.14.20 and 10.14.27].
    15. The assertion [by $\curlyvee$ elimination on 10.12. Both cases end with this statement: 10.13.6 and 10.14.28].
    16. The assertion [by $\bigvee$ elimination on the case 10, twice, which discharges the choice in 10.1, from above. The letters $i$ and $Q$ are not free in this statement].
11. Case: $P$ is $\sharp.$
    1. $P[j/k]$ is $P$ [Definition 1.5, from the case 11].
    2. $P[k/j]$ is $P$ [Definition 1.5, from the case 11].
    3. $j$ is not free in $P$ [definition of *free in*, from the case 11].
    4. $k$ is not free in $P$ [definition of *free in*, from the case 11].
    5. $k$ is not free in $P[j/k]$ [equality, from 11.1 and 11.4].
    6. $P[j/k][k/j]$ is $P$ [equality, from 11.1 and 11.2].
    7. The assertion [by $\curlywedge$ introduction, twice, from 11.3, 11.5 and 11.6].
12. The assertion [by $\curlyvee$ elimination on 7, three times. All cases end with this statement: 8.10, 9.15, 10.16 and 11.7].
13. $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 6].
14. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5].
15. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 4].
16. $H(P)$ for every tuple $P$ [C11, from above].
17. If $j$ is not $k,$ then $H(P)$ for every tuple $P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
18. This holds for all letters $j$ and $k$ for objects of the same kind [by $\bigwedge$ introduction, from above, announced in 1]. ∎

#### 1.1.7.8 Properties

**Definition 1.6 (property).** A ***property*** of objects of the kind $K$ is a pair $(k, P)$ of a letter $k$
for objects of this kind and a statement $P.$ The letter $k$ can be free in $P,$ but need not be. We write
$P(k)$ for the statement $P,$ and $P(X)$ for $P[X/k],$ where $X$ is a term of the kind $K.$ With other letters,
we write, for example, $P(s).$

A property of two objects is a triple $(j, k, P),$ where $j$ and $k$ are different letters for objects. We write
$P(j, k)$ for $P,$ and $P(X, Y)$ for $P[X/j, Y/k].$ So both letters are replaced at the same time. The same
holds for properties of more than two objects.

**Several objects.** Where this is said, $r$ stands for a tuple whose components are different letters for
objects. Then:

- $F(k, r)$ is the term $F :: (k :: r).$
- $\bigwedge r\ P$ is defined by recursion [T3]: it is $P$ if $r$ is $\varepsilon,$ and $\bigwedge j \bigwedge r'\ P$ if $r$ is $j :: r'.$ The same holds for $\bigvee.$

For example, if $r$ is $(j, p),$ then $F(k, r)$ is $F(k, j, p),$ and $\bigwedge r\ P(r)$ is
$\bigwedge j \bigwedge p\ P(j, p).$

**Example.** If $P(k)$ is the statement $\mathrm{pred}(k\texttt{+1}) = k,$ then $P(k\texttt{+1})$ is
the statement $\mathrm{pred}(k\texttt{+1}\texttt{+1}) = k\texttt{+1}.$

**Example.** If $P(j, k)$ is the statement $j = k\texttt{+1},$ then $P(k, j)$ is the statement
$k = j\texttt{+1}.$ If we first put $k$ for $j,$ and then $j$ for $k,$ we get $j = j\texttt{+1}$
instead.

**Only one.** That there is only one $k$ with $P(k)$ means
$\bigwedge j \bigwedge k\ (P(j) \curlywedge P(k) \Rightarrow j = k).$

#### 1.1.7.9 Schemas

**Definition 1.7 (schema, instance).** A ***schema*** is a statement or a sentence that is written with
schematic letters for other things than objects, namely for tuples such as statements, properties, terms,
function symbols and kinds. It can have a condition on them. For every choice of these things that fulfills the
condition, it gives one particular statement or sentence. This is called an ***instance of the schema***. To
state a schema is to state all its instances.

**Example.** $P \Rightarrow (Q \Rightarrow P)$ is a schema. If $P$ stands for $k = 0,$ and $Q$ for
$\sharp,$ we get the instance $k = 0 \Rightarrow (\sharp \Rightarrow k = 0).$ The schema
itself is not a statement in the sense of Definition 1.4, because $P$ and $Q$ are not statements,
but letters for statements.

**Letters for objects.** $k\texttt{+1} \ne 0$ is not a schema, but one statement. The letter $k$ is
a term (Definition 1.1), and a part of the statement itself.

### 1.1.8 Logic and induction

This subsection has nine parts: *When a statement is true* (§1.1.8.1), *The given statements* (§1.1.8.2),
*Sequents and proofs* (§1.1.8.3), *The exact form of the rules* (§1.1.8.4), *Derived rules for equality*
(§1.1.8.5), *Derived rules for bound letters* (§1.1.8.6), *The law of excluded middle* (§1.1.8.7), *Could less
be given?* (§1.1.8.8), and *Why our formal language speaks only about objects* (§1.1.8.9).

#### 1.1.8.1 When a statement is true

The column *Read* in Definition 1.4 has the following exact meaning, for an assignment $\alpha$:

| Statement | It is true under $\alpha$ if and only if |
|---|---|
| $X = Y$ | $X^\alpha$ is $Y^\alpha$ |
| $P \curlywedge Q$ | $P$ is true under $\alpha,$ and $Q$ is true under $\alpha$ |
| $P \curlyvee Q$ | $P$ is true under $\alpha,$ or $Q$ is true under $\alpha$ |
| $P \Rightarrow Q$ | if $P$ is true under $\alpha,$ then $Q$ is true under $\alpha$ |
| $\bigwedge k\ P$ | $P$ is true under $(k, p) :: \alpha$ for every object $p$ of the kind of $k$ |
| $\bigvee k\ P$ | $P$ is true under $(k, p) :: \alpha$ for some object $p$ of the kind of $k$ |
| $\sharp$ | absurdity, so $\sharp$ is never true |

A statement is *true* if it is true under every assignment. For equations, this agrees with Definition 1.2. This
is not a definition by recursion on components: because of the rows for $\bigwedge$ and $\bigvee,$ it cannot
always be determined whether a statement is true. The table only says in English what each statement says. It
explains why we accept the *given* statements and the rules. No proof of a statement uses it.

#### 1.1.8.2 The given statements

The ***given statements*** are those in the table below. Proofs begin with them. They are *given*, like the rules of
logic. The last column says which *given* of §1.1.1.1, or which fact, each of them expresses as a statement in the
sense of Definition 1.4. That the defining equations are true has been proved [C24]. In the two rows on
induction, "it holds for $k$" means that the statement $P(k)$ is true, and likewise for $s.$

Each statement is meant for all objects for which its free letters can stand. So, written in full, it begins
with $\bigwedge$ for each of these letters. For example, the first one is $\bigwedge k\ k\texttt{+1} \ne 0.$

| Cited as | Statement | For | Expresses |
|---|---|---|---|
| Numbers | $k\texttt{+1} \ne 0$ | | C2 |
| Symbols | $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ | symbols $p$ | S2 |
| Symbols | $X \ne Y$ | any two different symbols $X$ and $Y$ without a number | S3 |
| Symbols | $X \ne \mathsf v_k \curlywedge X \ne \mathsf U_k \curlywedge X \ne \mathsf c_k \curlywedge X \ne \mathsf r_k$ | each symbol $X$ without a number | S3 |
| Symbols | $\mathsf v_j \ne \mathsf U_k \curlywedge \mathsf v_j \ne \mathsf c_k \curlywedge \mathsf v_j \ne \mathsf r_k$ | | S3 |
| Symbols | $\mathsf U_j \ne \mathsf c_k \curlywedge \mathsf U_j \ne \mathsf r_k \curlywedge \mathsf c_j \ne \mathsf r_k$ | | S3 |
| Symbols | $(\mathsf v_j = \mathsf v_k \Rightarrow j = k) \curlywedge (\mathsf U_j = \mathsf U_k \Rightarrow j = k)$ | | S3 |
| Symbols | $(\mathsf c_j = \mathsf c_k \Rightarrow j = k) \curlywedge (\mathsf r_j = \mathsf r_k \Rightarrow j = k)$ | | S3 |
| the definition of the function | the defining equations | every function definition | C24 |
| Induction on numbers | $P(0) \curlywedge \bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1})) \Rightarrow \bigwedge k\ P(k)$ | every property $P(k)$ of numbers | N2 |
| Induction on lists | $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s)$ | every kind $K,$ and every property $P(s)$ of lists of $K$ | C19 |

Formation (N1, T1) is not in the table, because it is contained in the definition of terms. C1 and C3, and C6
and C7 for lists, are not in the table either, because they can be proved from it (Lemmas 1.1 and 1.8).

Here, $\mathrm{Plain}(p)$ says that $p$ is one of the twelve symbols without a number. It stands for:

$$p = \lambda \curlyvee p = \Pi \curlyvee p = \ulcorner \curlyvee p = \urcorner \curlyvee p = {:} \curlyvee p = {.} \curlyvee p = {\vdash} \curlyvee p = {\equiv} \curlyvee p = \mathsf{ctx} \curlyvee p = \mu \curlyvee p = {\mid} \curlyvee p = \mathsf{end}$$

#### 1.1.8.3 Sequents and proofs

Some statements are only supposed to be true. They are called suppositions (§1.1.1.2). $S$ stands for a tuple
of statements, which can be $\varepsilon.$ $S, P$ is $S \frown (P),$ that is, $S$ with $P$ added at the end.

A ***sequent*** is a pair $(S, P)$ of a tuple $S$ of statements and a statement $P.$ It is written
$S \Vdash P.$ If $S$ is $\varepsilon,$ it is written $\Vdash P.$ It says that under every assignment
under which all components of $S$ are true, $P$ is true. A ***rule*** says which sequents may be added to a
tuple of sequents.

In §1.1.1.2, $S \Vdash P$ says that $P$ has been proved from $S.$ From here on, $S \Vdash P$ is only a pair, also
if $P$ has not been proved from $S.$ What *proved from* means is defined with the help of such pairs:

**Definition 1.8 (proof).** A ***proof*** is a tuple $W$ of sequents that is not $\varepsilon,$ and fulfills
this condition: whenever $W$ is $L \frown (Z :: M),$ the sequent $Z$ may be added to $L$ by one of the rules in
§1.1.8.4. So $L$ is the tuple of the sequents before $Z.$ $P$ is ***proved from*** $S$ if there is a proof
whose last component is $S \Vdash P.$ $P$ is ***proved*** if it is proved from $\varepsilon.$

**The rules are *given*.** They are chosen so that they lead from what is true to what is true. This is not proved
here. We accept the rules, as we accept the *givens* of §1.1.1.1.

#### 1.1.8.4 The exact form of the rules

**The same rules as before.** The following table contains the rules of §1.1.1.2, under the same names. There,
they are rules for English statements about any numbers, signs and tuples. Here, they are rules for the
statements of Definition 1.4, which speak about objects. So it can be stated exactly when a rule may be used.
The rule *Given* now says that the *given* statements of §1.1.8.2 may be used.

**How to read the table.** Each row of the following table is a schema (Definition 1.7). Whatever statements,
properties, terms and tuples of statements its letters stand for, the sequent in the last column may be added to
a tuple of sequents if this tuple contains the premises, that is, the sequents in the second column, and the
other conditions there are fulfilled. Where the second column says "or", one of the two premises is enough. The
following is used in the table:

- $S'$ *includes all of* $S$ if every component of $S$ is a component of $S'.$
- $k$ is *not free in* $S$ if it is not free in any component of $S.$
- In the rules for $\bigwedge$ and $\bigvee,$ $X$ is a term of the kind of $k,$ and instead of $k,$ there can be any letter for objects.
- In the last two rules, $X$ and $Y$ are terms of the same kind.

| Rule | Premises | Conclusion |
|---|---|---|
| Supposition | $P$ is a component of $S$ | $S \Vdash P$ |
| Weakening | $S \Vdash P,$ and $S'$ includes all of $S$ | $S' \Vdash P$ |
| Given | $P$ is a *given* statement (§1.1.8.2) | $S \Vdash P$ |
| $\curlywedge$ introduction | $S \Vdash P$ and $S \Vdash Q$ | $S \Vdash P \curlywedge Q$ |
| $\curlywedge$ elimination | $S \Vdash P \curlywedge Q$ | $S \Vdash P;$ also $S \Vdash Q$ |
| $\curlyvee$ introduction | $S \Vdash P,$ or $S \Vdash Q$ | $S \Vdash P \curlyvee Q$ |
| $\curlyvee$ elimination | $S \Vdash P \curlyvee Q$ and $S, P \Vdash R$ and $S, Q \Vdash R$ | $S \Vdash R$ |
| $\Rightarrow$ introduction | $S, P \Vdash Q$ | $S \Vdash P \Rightarrow Q$ |
| $\Rightarrow$ elimination | $S \Vdash P \Rightarrow Q$ and $S \Vdash P$ | $S \Vdash Q$ |
| $\bigwedge$ introduction | $S \Vdash P(k),$ with $k$ not free in $S$ | $S \Vdash \bigwedge k\ P(k)$ |
| $\bigwedge$ elimination | $S \Vdash \bigwedge k\ P(k)$ | $S \Vdash P(X)$ |
| $\bigvee$ introduction | $S \Vdash P(X)$ | $S \Vdash \bigvee k\ P(k)$ |
| $\bigvee$ elimination | $S \Vdash \bigvee k\ P(k)$ and $S, P(k) \Vdash R,$ with $k$ not free in $S$ or $R$ | $S \Vdash R$ |
| $\sharp$ elimination | $S \Vdash \sharp$ | $S \Vdash P$ |
| Reflexivity | none | $S \Vdash X = X$ |
| Substitutivity | $S \Vdash X = Y$ and $S \Vdash P(X)$ | $S \Vdash P(Y)$ |

An abbreviation and the statement for which it stands are the same statement. So there are no rules
for $\sim$ and $\Leftrightarrow.$

**Example.** The following table shows a proof of the statement
$\bigwedge k\ (k = 0 \Rightarrow 0 = k).$

| Step | Sequent | Rule |
|---|---|---|
| 1 | $k = 0 \Vdash k = 0$ | Supposition |
| 2 | $k = 0 \Vdash k = k$ | Reflexivity |
| 3 | $k = 0 \Vdash 0 = k$ | Substitutivity, from 1 and 2, where $P(j)$ is $j = k$ |
| 4 | $\Vdash k = 0 \Rightarrow 0 = k$ | $\Rightarrow$ introduction, from 3 |
| 5 | $\Vdash \bigwedge k\ (k = 0 \Rightarrow 0 = k)$ | $\bigwedge$ introduction, from 4 |

**Rules that need no earlier sequent.** These are Supposition, Given and Reflexivity. So the first
sequent of every proof is added by one of them.

**Weakening.** What is proved from some suppositions is also proved from more suppositions, and their
order and repetitions do not matter. In particular, what is proved may be used under any
suppositions.

**Checking a proof.** To check whether a sequent may be added by a rule, we only look at how the
statements are written, and not at what they mean. For example, for $\Rightarrow$ elimination, we
check that one earlier sequent has $\Rightarrow$ between two statements, and that the first of them
is the statement of another earlier sequent.

**The conditions on free letters.** The rule $\bigwedge$ introduction leads from $P(k)$ to a
statement about every number. This is only right if nothing is supposed about $k.$ Without the
condition, the sequent $k = 0 \Vdash \bigwedge k\ k = 0$ could be added after step 1 of the example.
So if one number were $0,$ then all numbers would be $0.$ In the rule $\bigvee$
elimination, $k$ is some object with the property $P,$ and nothing else may be supposed about it.
Also, $R$ must not say anything about $k,$ because it is concluded without the supposition $P(k).$

#### 1.1.8.5 Derived rules for equality

A ***derived rule*** says that a sequent is proved if certain other sequents are proved. These other sequents
are called its *conditions*. Its proof is a tuple of sequents, in which each one is added by a rule of the table
or by a derived rule that has already been proved. After that, it can be used like a rule of the table. In the
first three derived rules, $j$ is a letter that does not stand in $X,$ $Y$ or $Z.$

**1. Symmetry.** If $X = Y$ is proved from $S,$ then so is $Y = X.$

*Proof.* Let $P(j)$ be $j = X.$

1. $S \Vdash X = Y$ [the condition].
2. $S \Vdash X = X$ [Reflexivity]. This is $S \Vdash P(X).$
3. $S \Vdash Y = X$ [Substitutivity, from 1 and 2]. This is $S \Vdash P(Y).$ ∎

**2. Transitivity.** If $X = Y$ and $Y = Z$ are proved from $S,$ then so is $X = Z.$

*Proof.* Let $P(j)$ be $X = j.$

1. $S \Vdash Y = Z$ [the second condition].
2. $S \Vdash X = Y$ [the first condition]. This is $S \Vdash P(Y).$
3. $S \Vdash X = Z$ [Substitutivity, with $Y$ for $X$ and $Z$ for $Y,$ from 1 and 2]. This is $S \Vdash P(Z).$ ∎

**3. Symmetry for** $\ne.$ If $X \ne Y$ is proved from $S,$ then so is $Y \ne X.$

*Proof.* $X \ne Y$ stands for $X = Y \Rightarrow \sharp,$ and $Y \ne X$ for $Y = X \Rightarrow \sharp.$

1. $S \Vdash X \ne Y$ [the condition].
2. $S, Y = X \Vdash X \ne Y$ [Weakening, from 1].
3. $S, Y = X \Vdash Y = X$ [Supposition].
4. $S, Y = X \Vdash X = Y$ [Symmetry, from 3].
5. $S, Y = X \Vdash \sharp$ [by $\Rightarrow$ elimination, from 2 (definitional) and 4].
6. $S \Vdash Y \ne X$ [by definitional $\Rightarrow$ introduction, from 5]. ∎

#### 1.1.8.6 Derived rules for bound letters

Two statements $P$ and $Q$ ***can be proved from each other*** if $Q$ is proved from $P,$ and $P$ from $Q.$ In
that case, if one of them is proved from $S,$ then so is the other.

*Proof for* $P.$ For $Q,$ exchange $P$ and $Q.$

1. $P \Vdash Q$ [the condition].
2. $S, P \Vdash Q$ [Weakening, from 1].
3. $S \Vdash P \Rightarrow Q$ [by $\Rightarrow$ introduction, from 2].
4. $S \Vdash P$ [the condition].
5. $S \Vdash Q$ [by $\Rightarrow$ elimination, from 3 and 4]. ∎

**4. Renaming.** Let $j$ be a letter of the kind of $k$ that does not stand in $P(k),$ and is not $k.$

1. $\bigwedge k\ P(k)$ and $\bigwedge j\ P(j)$ can be proved from each other.
2. $\bigvee k\ P(k)$ and $\bigvee j\ P(j)$ can be proved from each other.

By C32, part 2, $j$ is not free in $P(k),$ $k$ is not free in $P(j),$ and $P(j)[k/j]$ is $P(k).$ By definition,
$P(k)[j/k]$ is $P(j).$ The following proofs use nothing else about $j$ and $k.$ These statements remain true when
$P(k)$ and $j$ are exchanged with $P(j)$ and $k.$ So the other direction is proved in the same way.

*Proof of part 1.*

1. $\bigwedge k\ P(k) \Vdash \bigwedge k\ P(k)$ [Supposition].
2. $\bigwedge k\ P(k) \Vdash P(j)$ [by $\bigwedge$ elimination, with $j$ for $X,$ from 1].
3. $\bigwedge k\ P(k) \Vdash \bigwedge j\ P(j)$ [by $\bigwedge$ introduction, from 2. The letter $j$ is not free in $\bigwedge k\ P(k)$].

The other direction is proved by the same steps, with $j$ and $k$ exchanged. ∎

*Proof of part 2.*

1. $\bigvee k\ P(k) \Vdash \bigvee k\ P(k)$ [Supposition].
2. $\bigvee k\ P(k), P(k) \Vdash P(k)$ [Supposition]. This is $\bigvee k\ P(k), P(k) \Vdash P(j)[k/j].$
3. $\bigvee k\ P(k), P(k) \Vdash \bigvee j\ P(j)$ [by $\bigvee$ introduction, with $k$ for $X,$ from 2].
4. $\bigvee k\ P(k) \Vdash \bigvee j\ P(j)$ [by $\bigvee$ elimination, from 1 and 3. The letter $k$ is not free in $\bigvee j\ P(j)$ and in $\bigvee k\ P(k)$].

The other direction is proved by the same steps, with $j$ and $k$ exchanged. ∎

**5. Order.** $\bigwedge j \bigwedge k\ P$ and $\bigwedge k \bigwedge j\ P$ can be proved from each other.

*Proof.* Let $Q$ be $\bigwedge j \bigwedge k\ P.$ $l[j/j]$ is $l[\varepsilon]$ for every letter $l,$ and so
$P[j/j]$ is $P$ [C31, parts 2 and 3]. In the same way, $P[k/k]$ is $P.$

1. $Q \Vdash \bigwedge j \bigwedge k\ P$ [Supposition].
2. $Q \Vdash \bigwedge k\ P$ [by $\bigwedge$ elimination, with $j$ for $X,$ from 1].
3. $Q \Vdash P$ [by $\bigwedge$ elimination, with $k$ for $X,$ from 2].
4. $Q \Vdash \bigwedge j\ P$ [by $\bigwedge$ introduction, from 3. The letter $j$ is not free in $Q$].
5. $Q \Vdash \bigwedge k \bigwedge j\ P$ [by $\bigwedge$ introduction, from 4. The letter $k$ is not free in $Q$].

The other direction is proved by the same steps, with $j$ and $k$ exchanged. ∎

**6. Replacing a part.** Let $P$ and $Q$ be statements that can be proved from each other, and let $R$ be any
statement. Then the two statements in each row can be proved from each other:

| | With $P$ | With $Q$ |
|---|---|---|
| 1 | $P \curlywedge R$ | $Q \curlywedge R$ |
| 2 | $P \curlyvee R$ | $Q \curlyvee R$ |
| 3 | $P \Rightarrow R$ | $Q \Rightarrow R$ |
| 4 | $R \Rightarrow P$ | $R \Rightarrow Q$ |
| 5 | $\bigwedge k\ P$ | $\bigwedge k\ Q$ |
| 6 | $\bigvee k\ P$ | $\bigvee k\ Q$ |

The same holds for $R \curlywedge P$ and $R \curlyvee P,$ with the two parts exchanged. If $P$ stands deeper
inside a statement, the rows are used several times, from the inside to the outside.

In each proof, the statement with $Q$ is proved from the statement with $P,$ which is the only statement in $S.$
The other direction is proved by the same steps, with $P$ and $Q$ exchanged. "Exchange" means that $Q$ is proved
from $S$ if $P$ is, or $P$ if $Q$ is, as shown before rule 4.

In rows 5 and 6, $P[k/k]$ is $P,$ and $Q[k/k]$ is $Q,$ as in rule 5.

*Proof of row 1.*

1. $S \Vdash P \curlywedge R$ [Supposition].
2. $S \Vdash P$ [by $\curlywedge$ elimination, from 1].
3. $S \Vdash R$ [by $\curlywedge$ elimination, from 1].
4. $S \Vdash Q$ [Exchange, from 2].
5. $S \Vdash Q \curlywedge R$ [by $\curlywedge$ introduction, from 4 and 3]. ∎

*Proof of row 2.*

1. $S \Vdash P \curlyvee R$ [Supposition].
2. $S, P \Vdash P$ [Supposition].
3. $S, P \Vdash Q$ [Exchange, from 2].
4. $S, P \Vdash Q \curlyvee R$ [by $\curlyvee$ introduction, from 3].
5. $S, R \Vdash R$ [Supposition].
6. $S, R \Vdash Q \curlyvee R$ [by $\curlyvee$ introduction, from 5].
7. $S \Vdash Q \curlyvee R$ [by $\curlyvee$ elimination, from 1, 4 and 6]. ∎

*Proof of row 3.*

1. $S, Q \Vdash P \Rightarrow R$ [Supposition].
2. $S, Q \Vdash Q$ [Supposition].
3. $S, Q \Vdash P$ [Exchange, from 2].
4. $S, Q \Vdash R$ [by $\Rightarrow$ elimination, from 1 and 3].
5. $S \Vdash Q \Rightarrow R$ [by $\Rightarrow$ introduction, from 4]. ∎

*Proof of row 4.*

1. $S, R \Vdash R \Rightarrow P$ [Supposition].
2. $S, R \Vdash R$ [Supposition].
3. $S, R \Vdash P$ [by $\Rightarrow$ elimination, from 1 and 2].
4. $S, R \Vdash Q$ [Exchange, from 3].
5. $S \Vdash R \Rightarrow Q$ [by $\Rightarrow$ introduction, from 4]. ∎

*Proof of row 5.*

1. $S \Vdash \bigwedge k\ P$ [Supposition].
2. $S \Vdash P$ [by $\bigwedge$ elimination, with $k$ for $X,$ from 1].
3. $S \Vdash Q$ [Exchange, from 2].
4. $S \Vdash \bigwedge k\ Q$ [by $\bigwedge$ introduction, from 3. The letter $k$ is not free in $\bigwedge k\ P$]. ∎

*Proof of row 6.*

1. $S \Vdash \bigvee k\ P$ [Supposition].
2. $S, P \Vdash P$ [Supposition].
3. $S, P \Vdash Q$ [Exchange, from 2].
4. $S, P \Vdash \bigvee k\ Q$ [by $\bigvee$ introduction, with $k$ for $X,$ from 3].
5. $S \Vdash \bigvee k\ Q$ [by $\bigvee$ elimination, from 1 and 4. The letter $k$ is not free in $\bigvee k\ Q$ and in $\bigvee k\ P$]. ∎

By 4 and 6, a bound letter can be renamed wherever it is bound in a statement.

#### 1.1.8.7 The law of excluded middle

The rules of §1.1.8.4 are those of intuitionistic logic (§1.1.1.2). They do not contain the law of
excluded middle, which says $P \curlyvee \sim\negthinspace P$ for every statement $P.$ This has the
following consequences for proofs.

A proof may be based on the alternatives $P$ and $\sim\negthinspace P$ if
$P \curlyvee \sim\negthinspace P$ has been proved. In this case, $P$ may also be proved by supposing
$\sim\negthinspace P$ and proving $\sharp$ from it: if $P,$ there is nothing more to prove, and if
$\sim\negthinspace P,$ then $\sharp,$ and so $P$ [by $\sharp$ elimination].

If $P \curlyvee \sim\negthinspace P$ has not been proved, this way of proving $P$ is not available. If
$\sharp$ is proved from $\sim\negthinspace P,$ then $\Rightarrow$ introduction gives
$\sim\sim\negthinspace P,$ and not $P.$ By contrast, to prove $\sim\negthinspace P,$ we may always
suppose $P$ and prove $\sharp,$ since $\sim\negthinspace P$ stands for $P \Rightarrow \sharp.$

**Remark.** What is *given* in this section, together with the rules, is itself a theory in the sense
of §0.1.1. It is known as *Heyting arithmetic*, in a form with symbols and lists. The functions are
known as *primitive recursive functions*. These names are mentioned only for readers who know them.
Nothing in this book depends on them.

#### 1.1.8.8 Could less be given?

- *Explicit definitions* (§1.1.6.2) give nothing that definitions by cases do not give. For example, instead of $F(k) = k\texttt{+1}\texttt{+1},$ we can take the equations $F(0) = 0\texttt{+1}\texttt{+1}$ and $F(k\texttt{+1}) = k\texttt{+1}\texttt{+1}\texttt{+1}.$ Since every number is $0$ or $k\texttt{+1}$ for some $k$ (Lemma 1.1), the explicit equation can be proved from them. For lists, the same is possible with Lemma 1.8, and for symbols with the first statement about them in the table of §1.1.8.2.
- *The form* $\sharp$ of statements could be left out. $\sharp$ could be an abbreviation for $0 = 1,$ because these two statements can be proved from each other: $0 = 1$ from $\sharp$ [by $\sharp$ elimination], and $\sharp$ from $0 = 1$ [by $\Rightarrow$ elimination, because $0 \ne 1$ by Numbers and Symmetry for $\ne$]. But $\sharp$ stands for untruth in general, and not for a particular untrue statement. So it has a form of its own.
- *The statement cited as Numbers,* $k\texttt{+1} \ne 0,$ could be proved from Symbols, with a function that has the value $\lambda$ for $0$ and $\Pi$ for $k\texttt{+1}.$ The proof of C2 cannot be repeated here, because it uses recursion with values of different kinds, and all values of a function are of the kind of its codomain. The statement is *given*, so that the facts about numbers do not depend on symbols.
- *S3* could be reduced to fewer statements. It is stated in full, so that it shows which symbols are different.
- *C2, C3, C6 and C7* are proved from recursion. We accept recursion because we have in mind that each number and each tuple is formed in only one way. So these facts are already behind N3 and T3. But the proofs are not circular, because they use only what N3, T3 and G1 say.

#### 1.1.8.9 Why our formal language speaks only about objects

Numbers, symbols and lists are objects, but marks are not, and neither are tuples such as $(2, \lambda).$ So the
facts about all tuples, such as C5 and C7, are proved in English and are not statements in the sense of
Definition 1.4. This is a choice. Our formal language could be extended to all numbers, signs and tuples. Here
is what this would mean, and why it is not done.

**The alternative.** There would be two more kinds: *anything*, for all numbers, signs and tuples, and *tuple*,
for all tuples. There would be a function symbol with the mark $::,$ the domain (anything, tuple) and the
codomain tuple. T2 would become a *given* statement, like Induction on numbers.

**What it would cost**

1. *Conversions.* Each term has exactly one kind [C21]. So $2,$ which has the kind number, could not be used where the kind anything is required. We would need function symbols that lead from the other kinds to this one, for example $\mathrm{num}$ for numbers, $\mathrm{sym}$ for symbols and $\mathrm{tup}$ for tuples. Then the tuple $(2, \lambda)$ would be written $\mathrm{num}(2) :: (\mathrm{sym}(\lambda) :: \varepsilon),$ and the tuple $((2))$ would be written $\mathrm{tup}(\mathrm{num}(2) :: \varepsilon) :: \varepsilon.$ If a term could have several kinds instead, C21 would no longer hold, and the kind of a term would not be determined by the term.
2. *Two versions of each list.* A term of the kind list of $K$ would not have the kind tuple. So lists would need a conversion too, and facts about tuples could be used for lists only by means of it.
3. *More forms of function definitions.* A definition by cases on anything would have to cover numbers, marks, symbols and tuples. A recursion on tuples would use the values for $X$ and for $L,$ as in T3. The definitions and proofs of §1.1.6 would have to cover these forms.
4. *More given statements.* G1 would have to be expressed by statements about the conversions. The marks would need function symbols of their own, and statements that say which of them are different.

**What it would bring**

1. *Formal versions of the facts about tuples.* Facts such as C5 and C7 could be written as statements, and proved with the rules of §1.1.8.4.
2. *But no better foundation.* Our formal language is defined with the help of these facts: C7 shows that terms can be read in only one way, C9 and C15 show that conditions can be determined, and C12 allows the definitions by recursion on components. So they must be proved before there are formal statements. If they were proved only with the formal rules, the argument would be circular. A second, formal proof would come too late to justify the definitions.
3. *And no use in the chapters that follow.* After this section, the statements of chapters 1 to 4 speak only about numbers, symbols and lists.

**Conclusion.** The extension would make the language and all definitions about it longer, but chapters 1 to 4
do not need it, and nothing in them would be better justified by it. So our formal language is limited to
objects. The proofs in English are no less strict: they follow the same rules (§1.1.1.2), and every step names
its justification.

## What else would change

- **Chapter 0.** §0.2 introduces marks and symbols. §0.5.2 speaks of forming and comparing tuples instead of lists. §0.5.3 says that signs, numbers and tuples are *given*, and that the language of the Description is described with their help. Where it says that the logic of the Description is intuitionistic, it points to §1.1.1.2. In the table of §0.4.3, the rows *function* and *induction* are adapted.
- **Chapter 1.** [Signs (§1.1)] becomes [Symbols (§1.1)]. In §1.2.2 and §1.2.5, sequents are written $S \Vdash P,$ and no longer with the word *from*. In §1.2, the notation is called marks, $S$ is a tuple of statements instead of a list, and *choice* and *induction hypothesis* are no longer defined, because §1.1.2.2 defines them. In the section on lists, *What is given* points to §1.1.4.2.
- **References to what follows.** Where "the table" means a table that has not been shown yet, it becomes "the following table", in all chapters.
- **Discharging.** In all proofs of chapters 1, 2 and 4, "ends the supposition" becomes "discharges the supposition". A choice is a step of its own, "Take $k$ such that …", and the step that ends it names both premises of $\bigvee$ elimination, as described in §1.1.2.2 and §1.1.2.3.
- **Brackets in proofs.** In chapters 1, 2 and 4, the bracket [conjunctions] is no longer used. The brackets follow §1.1.2.4 and §1.1.2.5: they name one rule, apart from the four exceptions, and other conclusions are divided into several steps. $\bigwedge$ introduction and $\Rightarrow$ introduction also cite the step that they use, often as *from above*. If $\Rightarrow$ introduction or $\Rightarrow$ elimination is used for *is not* or *different*, the bracket contains the word *definitional* (§1.1.2.3). A cited equivalence gets its direction. §1.2.3 no longer describes *conjunctions* as a routine step.
- **Absurdity.** In chapter 1, $\sharp$ is no longer an abbreviation for $0 = 1,$ but a form of statement of its own.
- **Chapters 2 to 4.** *Sign* becomes *symbol* where a sign of $\mathbf T$ is meant. In Lemma 2.3, $L$ is a tuple of terms that fits the rest of the domain. The numbers of cited sections change as the table below shows.
- **All chapters.** Where *given* has the meaning of §1.1.1.1, it is printed in italics.
- **Style rules and notes.** The words *sign*, *mark* and *symbol*, and the reasons for this foundation, are added.

**New numbers of sections.** §1.1.1.1 keeps its number. In all chapters, references to the other parts of §1.1
change:

| Subject | In chapter 1 now | In this draft |
|---|---|---|
| Schematic letters | §1.1.1.2 | §1.1.1.3 |
| Kinds, objects and lists | §1.1.1.3 | §1.1.4 |
| Terms and equations | §1.1.2 | §1.1.5 |
| Function definitions | §1.1.3 | §1.1.6 |
| Statements | §1.1.4 | §1.1.7 |
| Logic and induction | §1.1.5 | §1.1.8 |
