# Draft: section 1.1, founded on signs, numbers and tuples

This is a draft for chapter 1, which has not been changed. It contains:

- *Section 1.1*, written anew. §1.1.1 describes the primitive concepts, and §1.1.1.1 states what is *given* about them. Everything after it is defined or proved from this, and all proofs are written in numbered steps.
- *What else would change* in chapters 0 to 4.

## 1.1 What is taken as given

This section has eight parts: *The primitive concepts* (§1.1.1), *How proofs are written* (§1.1.2), *First
consequences* (§1.1.3), *Kinds, objects and lists* (§1.1.4), *Terms and equations* (§1.1.5), *Function definitions*
(§1.1.6), *Statements* (§1.1.7), and *Logic and induction* (§1.1.8).

### 1.1.1 The primitive concepts

This subsection has three parts: *What is given* (§1.1.1.1), *The rules of logic* (§1.1.1.2), and *Schematic
letters* (§1.1.1.3).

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
*given*. "Is" and "is the same as" mean the same.

- **All three concepts**
  - **G1 (separation).** Nothing is more than one of these: a number, a sign, a tuple. It can always be determined which of them it is.
- **Numbers**
  - **N1 (formation).**
    - $0$ is a number.
    - For any number $k,$ $k\texttt{+1}$ is a number.
  - **N2 (difference).** $k\texttt{+1}$ is never $0.$
  - **N3 (*induction*).** To show that something holds for every number, we show two things:
    1. It holds for $0.$
    2. For any number $k,$ if it holds for $k,$ then it holds for $k\texttt{+1}.$
  - **N4 (*recursion*).**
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
  - **T2 (*induction*).** To show that something holds for every tuple, we show two things:
    1. It holds for the empty tuple.
    2. Both of the following are true:
       - For any $X$ that is not a tuple and any tuple $L,$ if it holds for $L,$ then it holds for $X :: L.$
       - For any tuple $X$ and any tuple $L,$ if it holds for both $X$ and $L,$ then it holds for $X :: L.$
  - **T3 (*recursion*).**
    - To define a number, a sign or a tuple $D(L)$ for every tuple $L,$ we say what it is in each of these cases:
      1. $D(\varepsilon).$
      2. $D(X :: L),$ where $X$ is not a tuple. We may use $X,$ $L$ and $D(L).$
      3. $D(X :: L),$ where $X$ is a tuple. We may use $X,$ $L,$ $D(X)$ and $D(L).$
    - $D$ can also have a second argument $Y,$ as in N4. Then we say what $D$ is in these cases, for every $Y$:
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

For example, suppose that $k$ is $0.$ Then $k\texttt{+1}$ is $0\texttt{+1},$ which is $1.$ So the statement that
$k\texttt{+1}$ is $1$ has been proved from the supposition that $k$ is $0.$ This does not show that
$k\texttt{+1}$ is $1$ for every number $k.$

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

The mark $\sharp$ stands for ***absurdity***, by which we mean a statement of which nothing else is said than that it
is never true. So $\sharp$ stands for untruth in general, and not for a particular untrue statement, such as the
statement that $0$ is $1.$

Parentheses show which parts of a statement belong together, as in $(P \curlywedge Q) \Rightarrow R.$

**Shorthands.** There are two more marks, $\sim$ and $\Leftrightarrow.$ A statement that is written with one of
them is a shorthand for a statement that is written with the marks above:

| Mark | Shorthand | Stands for | Read |
|---|---|---|---|
| $\sim$ | $\sim\negthinspace P$ | $P \Rightarrow \sharp$ | not $P$ |
| $\Leftrightarrow$ | $P \Leftrightarrow Q$ | $(P \Rightarrow Q) \curlywedge (Q \Rightarrow P)$ | $P$ if and only if $Q$ |

So *not* $P$ says that $P$ leads to absurdity. For example, that $X$ is not $Y$ stands for: if $X$ is $Y,$ then
$\sharp.$ A shorthand and the statement for which it stands are the same statement. So there are no
rules below for $\sim$ and $\Leftrightarrow.$

**Intuitionistic logic.** The logic of the Description is ***intuitionistic logic***. This means that its rules
do not contain the ***law of excluded middle***, which says $P \curlyvee \sim\negthinspace P$ for every statement
$P.$ If this law is added to the rules, the result is ***classical logic***. That the law is not among our
rules has two consequences for proofs:

- *Alternatives.* A proof may use $P \curlyvee \sim\negthinspace P$ only for a statement $P$ for which this is *given* or has been proved, as in G1 and C7. For example, we may not use without a proof that Goldbach's conjecture is true or not true.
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
| Reflexivity | none | $S \Vdash X \text{ is } X$ |
| Substitutivity | $S \Vdash X \text{ is } Y$ and $S \Vdash P(X)$ | $S \Vdash P(Y)$ |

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

- In §1.1.1 and §1.1.3, $X,$ $Y$ and $Z$ stand for any numbers, signs and tuples, and $L$ and $M$ for any tuples. $D$ and $E$ stand for what is defined by recursion, $R$ for what a recursion says, and $H$ for what is proved by induction.
- In §1.1.5 and §1.1.6, $\alpha$ and $\beta$ stand for *assignments* (§1.1.5.5), $M$ and $N$ for tuples of objects, and $H$ and $V$ for what is proved.
- In chapters 2 and 3, $s,$ $t$ and $u$ stand for strings of symbols, and $p$ and $q$ for symbols, if nothing else is said.
- In chapter 4, $s,$ $t,$ $u$ and $w$ stand for lists of expressions.

**Several objects.** Where this is said, $r$ stands for several objects. The exact meaning is
explained in §1.1.7.7.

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

A step can also contain one of the phrases of §1.1.2.2, which suppose something, begin a case, make a choice or
introduce a letter. The phrase itself needs no justification, because it claims nothing. But if the step also claims
something, then this claim needs a justification, as in any other step. For example, the following step claims that
there is such an $l,$ and then makes a choice:

- $k$ is $l\texttt{+1}$ for some $l$ […]. Take such an $l.$

The justification stands in the bracket after the claim. *Take such an* $l$ has none.

#### 1.1.2.2 Phrases

The following table contains phrases that can be used in a proof, and says what they mean:

| Phrase | What it does | How it ends |
|---|---|---|
| Suppose that … | It makes a supposition, which may be used from here on. | If the supposition holds, then what has been proved from it holds [by $\Rightarrow$ introduction]. |
| Case: … | It supposes one of several alternatives. | The same statement has been proved in every case, so it is true [by $\curlyvee$ elimination]. |
| … for some $Z.$ Take such a $Z.$ | It makes a ***choice***. From here on, $Z$ is one particular thing for which this holds. | A statement in which $Z$ is not free (§1.1.1.2) has been proved, so it is true without the choice [by $\bigvee$ elimination]. |
| Let $X$ be anything. | *Anything* means: any number, sign or tuple. Nothing else is supposed about $X.$ | What has been proved for $X$ is true for every $X$ [by $\bigwedge$ introduction]. |

What each phrase begins is ended by a later step. The column *How it ends* describes the effect of this step. A
supposition, a case or a choice may be used only until the step that ends it. When a choice has ended, $Z$ no longer
stands for the thing that was chosen.

In a proof by induction, the supposition that something holds for $k,$ or for $X$ and $L,$ is called the
***induction hypothesis***.

#### 1.1.2.3 The suppositions of a step

If a step claims $P,$ then this claim stands for $S \Vdash P$ (§1.1.1.2). Here, $S$ contains the suppositions that have
been made in earlier steps, and that are discharged neither in an earlier step nor in this one. There may be none.
Then the claim stands for $\Vdash P.$ For example, this is so for the last step of every proof, because everything that
was supposed in the proof has been discharged by then.

- If a step makes several claims, this holds for each of them, with the same $S.$
- If a step makes a claim and also contains a phrase, as in *Take such an* $l,$ then the phrase changes $S$ only for the steps after it.
- If a step contains only a phrase, it claims nothing. It only changes $S$ for the steps after it.

$S$ is not written down in the steps. It is empty at the beginning of a proof, and only two things change it: a
phrase of §1.1.2.2, and a step that ends what a phrase began. All other steps leave $S$ as it is. The phrases have
the following effect on $S$:

- *Suppose that* $P$ — adds $P$ to $S.$
- *Case*: $P$ — adds $P$ to $S.$
- *Take such a* $Z$ — adds the statement that has been proved for some $Z.$
- *Let* $X$ *be anything* — adds nothing to $S,$ but says that $X$ is not free in $S.$
- *Let* $k$ *be any number* — says that $k$ is not free in $S,$ and then adds to $S$ the supposition that $k$ is a number. The step with $\bigwedge$ introduction that ends it also discharges this supposition, by $\Rightarrow$ introduction. The same holds for tuples and signs.

The step that ends what a phrase began also discharges what the phrase added to $S$:

- For a supposition, we write in the bracket that the step *discharges* it.
- A case ends when its supposition is discharged.
- A choice ends when the statement that it added is discharged.

#### 1.1.2.4 What a bracket can name

A bracket names one of the following:

- one rule of logic (if it is used several times in a row, the bracket says how often);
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

1. For every number $k,$ $k\texttt{+1}$ is not $0$ [N2].
2. $2\texttt{+1}$ is not $0$ [by $\bigwedge$ elimination, with $2$ for $k,$ from above].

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

This subsection has seven parts: *The forms of numbers* (§1.1.3.1), *The forms of tuples* (§1.1.3.2), *When two
tuples are the same* (§1.1.3.3), *Defining conditions* (§1.1.3.4), *Components* (§1.1.3.5), *Joined tuples and
tuples of pairs* (§1.1.3.6), and *What can be determined* (§1.1.3.7).

The facts C1 to C11 are proved from what is *given*, and are cited by these labels. As in §1.1.1, $X,$ $Y$ and
$Z$ stand for any numbers, signs and tuples, and $L$ and $M$ for any tuples. $H(X)$ stands for a statement about
$X.$ In C3 and C8, it can be any such statement. In the other facts, it is one particular statement, and the proof
says at the beginning which one.

#### 1.1.3.1 The forms of numbers

**C1 (the forms of numbers).** Every number is $0,$ or it is $l\texttt{+1}$ for some $l.$

*Proof.* By N3, where $H(k)$ is: $k$ is $0,$ or $k$ is $l\texttt{+1}$ for some $l.$

1. *Base.*
   1. $0$ is $0$ [equality], so $H(0)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $k$ be any number, and suppose that $H(k)$ (the induction hypothesis, which is not needed).
   2. $k\texttt{+1}$ is $k\texttt{+1}$ [equality], so $k\texttt{+1}$ is $l\texttt{+1}$ for some $l$ [by $\bigvee$ introduction, with $k$ for $l$], so $H(k\texttt{+1})$ [by $\curlyvee$ introduction].
   3. If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   4. For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(k)$ for every number $k$ [N3, from 1.1 and 2.4]. ∎

**C2 (the number before).** If $j\texttt{+1}$ is $k\texttt{+1},$ then $j$ is $k.$

*Proof.* Let $D$ be defined by N4: $D(0)$ is $0,$ and $D(k\texttt{+1})$ is $k.$

1. Let $j$ and $k$ be any numbers, and suppose that $j\texttt{+1}$ is $k\texttt{+1}.$
2. $D(j\texttt{+1})$ is $D(k\texttt{+1})$ [equality, from the supposition 1].
3. $D(j\texttt{+1})$ is $j$ [definition of $D$].
4. $D(k\texttt{+1})$ is $k$ [definition of $D$].
5. $j$ is $k$ [equality, from 2, 3 and 4].
6. If $j\texttt{+1}$ is $k\texttt{+1},$ then $j$ is $k$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
7. For all $j$ and $k,$ if $j\texttt{+1}$ is $k\texttt{+1},$ then $j$ is $k$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

#### 1.1.3.2 The forms of tuples

**C3 (simple induction on tuples).** Suppose that $H(\varepsilon),$ and that for every $X$ and every tuple $L,$
if $H(L),$ then $H(X :: L).$ Then $H(L)$ for every tuple $L.$

*Proof.*

1. Suppose that $H(\varepsilon),$ and that for every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L).$
2. *First components that are not tuples.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $X$ is not a tuple, and that $H(L).$
   2. If $H(L),$ then $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination].
   3. $H(L)$ [by $\curlywedge$ elimination, from the supposition 2.1].
   4. $H(X :: L)$ [by $\Rightarrow$ elimination, from 2.2 and 2.3].
   5. If $X$ is not a tuple, and $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   6. For every $X$ and every tuple $L,$ if $X$ is not a tuple, and $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *First components that are tuples.*
   1. Let $X$ and $L$ be any tuples, and suppose that $H(X)$ and $H(L).$
   2. If $H(L),$ then $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination].
   3. $H(L)$ [by $\curlywedge$ elimination, from the supposition 3.1].
   4. $H(X :: L)$ [by $\Rightarrow$ elimination, from 3.2 and 3.3].
   5. If $H(X)$ and $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
   6. For all tuples $X$ and $L,$ if $H(X)$ and $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H(L)$ for every tuple $L$ [by $\curlywedge$ elimination on the supposition 1, then T2, from 2.6 and 3.6].
5. If the supposition 1 is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C4 (the forms of tuples).** Every tuple is $\varepsilon,$ or it is $X :: L$ for some $X$ and $L.$

*Proof.* By C3, where $H(M)$ is: $M$ is $\varepsilon,$ or $M$ is $X :: L$ for some $X$ and $L.$

1. *Base.*
   1. $\varepsilon$ is $\varepsilon$ [equality], so $H(\varepsilon)$ [by $\curlyvee$ introduction].
2. *Step.*
   1. Let $Y$ be anything and $M$ any tuple, and suppose that $H(M)$ (the induction hypothesis, which is not needed).
   2. $Y :: M$ is $Y :: M$ [equality], so $Y :: M$ is $X :: L$ for some $X$ and $L$ [by $\bigvee$ introduction, twice, with $Y$ for $X$ and $M$ for $L$], so $H(Y :: M)$ [by $\curlyvee$ introduction].
   3. If $H(M),$ then $H(Y :: M)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   4. For every $Y$ and every tuple $M,$ if $H(M),$ then $H(Y :: M)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(M)$ for every tuple $M$ [C3, from 1.1 and 2.4]. ∎

**C5 (empty and other tuples).** $X :: L$ is never $\varepsilon.$

*Proof.* Let $D$ be defined by T3: $D(\varepsilon)$ is $0,$ and $D(X :: L)$ is $1.$

1. Let $X$ be anything and $L$ any tuple.
2. Suppose that $X :: L$ is $\varepsilon.$
3. $D(X :: L)$ is $D(\varepsilon)$ [equality, from the supposition 2].
4. $D(X :: L)$ is $1$ [definition of $D$].
5. $D(\varepsilon)$ is $0$ [definition of $D$].
6. $1$ is $0$ [equality, from 3, 4 and 5].
7. $1$ is not $0$ [N2, with $0$ for $k,$ because $1$ is $0\texttt{+1}$].
8. $\sharp$ [by $\Rightarrow$ elimination, from 7 and 6].
9. $X :: L$ is not $\varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. For every $X$ and every tuple $L,$ $X :: L$ is not $\varepsilon$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**Remark (why numbers have one *given* more than tuples).** Formation, induction and recursion are *given* for both.
Only N2 has no counterpart, because the corresponding fact about tuples is proved [C5]. This proof needs two
things that are known to be different, namely $1$ and $0.$ Recursion alone does not show that any two things are
different.

#### 1.1.3.3 When two tuples are the same

**C6 (when two tuples are the same).**

1. $X :: L$ is $Y :: M$ if and only if $X$ is $Y,$ and $L$ is $M.$
2. If $(X, Y)$ is $(X', Y'),$ then $X$ is $X',$ and $Y$ is $Y'.$
3. If $(X, Y, Z)$ is $(X', Y', Z'),$ then $X$ is $X',$ $Y$ is $Y',$ and $Z$ is $Z'.$

*Proof of part 1.* Let $D$ and $E$ be defined by T3: $D(\varepsilon)$ and $E(\varepsilon)$ are $0,$ $D(X :: L)$
is $X,$ and $E(X :: L)$ is $L.$

1. Let $X$ and $Y$ be anything, and $L$ and $M$ any tuples.
2. *From left to right.*
   1. Suppose that $X :: L$ is $Y :: M.$
   2. $D(X :: L)$ is $D(Y :: M)$ [equality, from the supposition 2.1].
   3. $D(X :: L)$ is $X$ [definition of $D$].
   4. $D(Y :: M)$ is $Y$ [definition of $D$].
   5. $X$ is $Y$ [equality, from 2.2, 2.3 and 2.4].
   6. $E(X :: L)$ is $E(Y :: M)$ [equality, from the supposition 2.1].
   7. $E(X :: L)$ is $L$ [definition of $E$].
   8. $E(Y :: M)$ is $M$ [definition of $E$].
   9. $L$ is $M$ [equality, from 2.6, 2.7 and 2.8].
   10. $X$ is $Y,$ and $L$ is $M$ [by $\curlywedge$ introduction, from 2.5 and 2.9].
   11. If $X :: L$ is $Y :: M,$ then $X$ is $Y,$ and $L$ is $M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $X$ is $Y,$ and $L$ is $M.$
   2. $X :: L$ is $Y :: M$ [by $\curlywedge$ elimination on the supposition 3.1, then equality].
   3. If $X$ is $Y,$ and $L$ is $M,$ then $X :: L$ is $Y :: M$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $X :: L$ is $Y :: M$ if and only if $X$ is $Y,$ and $L$ is $M$ [by $\curlywedge$ introduction, from 2.11 and 3.3].
5. This holds for all $X,$ $Y,$ $L$ and $M$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.*

1. Let $X,$ $Y,$ $X'$ and $Y'$ be anything, and suppose that $(X, Y)$ is $(X', Y').$
2. $X$ is $X',$ and $(Y)$ is $(Y')$ [part 1, from left to right, from the supposition 1, because $(X, Y)$ is $X :: (Y)$].
3. $Y$ is $Y',$ and $\varepsilon$ is $\varepsilon$ [by $\curlywedge$ elimination on 2, then part 1, from left to right, because $(Y)$ is $Y :: \varepsilon$].
4. $Y$ is $Y'$ [by $\curlywedge$ elimination, from above].
5. $X$ is $X',$ and $Y$ is $Y'$ [by $\curlywedge$ elimination on 2, then $\curlywedge$ introduction, from 4].
6. If $(X, Y)$ is $(X', Y'),$ then $X$ is $X',$ and $Y$ is $Y'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
7. This holds for all $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ be anything, and suppose that $(X, Y, Z)$ is $(X', Y', Z').$
2. $X$ is $X',$ and $(Y, Z)$ is $(Y', Z')$ [part 1, from left to right, from the supposition 1, because $(X, Y, Z)$ is $X :: (Y, Z)$].
3. $Y$ is $Y',$ and $Z$ is $Z'$ [by $\curlywedge$ elimination on 2, then part 2].
4. $X$ is $X',$ $Y$ is $Y',$ and $Z$ is $Z'$ [by $\curlywedge$ elimination on 2, then $\curlywedge$ introduction, from 3].
5. If $(X, Y, Z)$ is $(X', Y', Z'),$ then $X$ is $X',$ $Y$ is $Y',$ and $Z$ is $Z'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
6. This holds for all $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**Example.** $((0, \lambda), 0)$ and $(0, \lambda, 0)$ are different.

*Proof.*

1. Suppose that $((0, \lambda), 0)$ is $(0, \lambda, 0).$
2. $(0, \lambda)$ is $0,$ and $(0)$ is $(\lambda, 0)$ [C6, part 1, from left to right, from the supposition 1].
3. $(0, \lambda)$ is $0$ [by $\curlywedge$ elimination, from above].
4. $(0, \lambda)$ is a tuple [T1], so $(0, \lambda)$ is not a number [G1].
5. $0$ is a number [N1].
6. $(0, \lambda)$ is not $0$ [equality, from 4 and 5].
7. $\sharp$ [by $\Rightarrow$ elimination, from 6 and 3].
8. $((0, \lambda), 0)$ is not $(0, \lambda, 0)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C7 (same or not the same).** For all $X$ and $Y,$ $X$ is $Y,$ or $X$ is not $Y.$

The proof has four parts, where $H(X)$ is: for every $Y,$ $X$ is $Y,$ or $X$ is not $Y$:

1. For all numbers $j$ and $k,$ $j$ is $k,$ or $j$ is not $k.$
2. If $X$ is not a tuple, then $H(X).$
3. If $H(X)$ and $H(L),$ then $H(X :: L).$
4. $H(X)$ for every $X.$

*Proof of part 1.* By N3, where $H'(j)$ is: for every number $k,$ $j$ is $k,$ or $j$ is not $k.$

1. *Base.*
   1. Let $k$ be any number.
   2. $k$ is $0,$ or $k$ is $l\texttt{+1}$ for some $l$ [C1].
   3. Case: $k$ is $0.$
      1. $0$ is $k$ [equality, from the case 1.3], so $0$ is $k,$ or $0$ is not $k$ [by $\curlyvee$ introduction].
   4. Case: $k$ is $l\texttt{+1}$ for some $l.$ Take such an $l.$
      1. $l\texttt{+1}$ is not $0$ [N2], so $0$ is not $k$ [equality, with the case 1.4], so $0$ is $k,$ or $0$ is not $k$ [by $\curlyvee$ introduction].
      2. $0$ is $k,$ or $0$ is not $k$ [by $\bigvee$ elimination, which ends the choice in 1.4, from above. The letter $l$ is not free in this statement].
   5. $0$ is $k,$ or $0$ is not $k$ [by $\curlyvee$ elimination on 1.2. Both cases end with this statement: 1.3.1 and 1.4.2].
   6. $H'(0)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $j$ be any number, and suppose that $H'(j)$ (the induction hypothesis).
   2. Let $k$ be any number.
   3. $k$ is $0,$ or $k$ is $l\texttt{+1}$ for some $l$ [C1].
   4. Case: $k$ is $0.$
      1. $j\texttt{+1}$ is not $0$ [N2], so $j\texttt{+1}$ is not $k$ [equality, with the case 2.4], so $j\texttt{+1}$ is $k,$ or $j\texttt{+1}$ is not $k$ [by $\curlyvee$ introduction].
   5. Case: $k$ is $l\texttt{+1}$ for some $l.$ Take such an $l.$
      1. $j$ is $l,$ or $j$ is not $l$ [by $\bigwedge$ elimination, with $l$ for $k,$ from the supposition 2.1].
      2. Case: $j$ is $l.$
         1. $j\texttt{+1}$ is $k$ [equality, from the case 2.5.2 and the case 2.5], so $j\texttt{+1}$ is $k,$ or $j\texttt{+1}$ is not $k$ [by $\curlyvee$ introduction].
      3. Case: $j$ is not $l.$
         1. Suppose that $j\texttt{+1}$ is $k.$
         2. $j\texttt{+1}$ is $l\texttt{+1}$ [equality, from the supposition 2.5.3.1 and the choice in 2.5].
         3. $j$ is $l$ [C2, from above].
         4. $\sharp$ [by $\Rightarrow$ elimination, from the case 2.5.3 and 2.5.3.3].
         5. $j\texttt{+1}$ is not $k$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.5.3.1].
         6. $j\texttt{+1}$ is $k,$ or $j\texttt{+1}$ is not $k$ [by $\curlyvee$ introduction, from above].
      4. $j\texttt{+1}$ is $k,$ or $j\texttt{+1}$ is not $k$ [by $\curlyvee$ elimination on 2.5.1. Both cases end with this statement: 2.5.2.1 and 2.5.3.6].
      5. $j\texttt{+1}$ is $k,$ or $j\texttt{+1}$ is not $k$ [by $\bigvee$ elimination, which ends the choice in 2.5, from above. The letter $l$ is not free in this statement].
   6. $j\texttt{+1}$ is $k,$ or $j\texttt{+1}$ is not $k$ [by $\curlyvee$ elimination on 2.3. Both cases end with this statement: 2.4.1 and 2.5.5].
   7. $H'(j\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   8. If $H'(j),$ then $H'(j\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   9. For every $j,$ if $H'(j),$ then $H'(j\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H'(j)$ for every number $j$ [N3, from 1.6 and 2.9]. ∎

*Proof of part 2.*

1. Let $X$ be anything, and suppose that $X$ is not a tuple.
2. Let $Y$ be anything.
3. $X$ and $Y$ are both numbers or both signs, or this is not the case [G1].
4. Case: $X$ and $Y$ are both numbers or both signs.
   1. Case: $X$ and $Y$ are both numbers.
      1. $X$ is $Y,$ or $X$ is not $Y$ [by $\curlywedge$ elimination on the case 4.1, then part 1].
   2. Case: $X$ and $Y$ are both signs.
      1. $X$ is $Y,$ or $X$ is not $Y$ [by $\curlywedge$ elimination on the case 4.2, then S1].
   3. $X$ is $Y,$ or $X$ is not $Y$ [by $\curlyvee$ elimination on the case 4. Both cases end with this statement: 4.1.1 and 4.2.1].
5. Case: $X$ and $Y$ are neither both numbers nor both signs.
   1. Suppose that $X$ is $Y.$
   2. $X$ is a number or a sign [G1, from the supposition 1].
   3. Case: $X$ is a number.
      1. $Y$ is a number [equality, from the case 5.3 and the supposition 5.1].
      2. $X$ and $Y$ are both numbers [by $\curlywedge$ introduction, from the case 5.3 and 5.3.1].
      3. $X$ and $Y$ are both numbers or both signs [by $\curlyvee$ introduction, from above].
   4. Case: $X$ is a sign.
      1. $Y$ is a sign [equality, from the case 5.4 and the supposition 5.1].
      2. $X$ and $Y$ are both signs [by $\curlywedge$ introduction, from the case 5.4 and 5.4.1].
      3. $X$ and $Y$ are both numbers or both signs [by $\curlyvee$ introduction, from above].
   5. $X$ and $Y$ are both numbers or both signs [by $\curlyvee$ elimination on 5.2. Both cases end with this statement: 5.3.3 and 5.4.3].
   6. $\sharp$ [by $\Rightarrow$ elimination, from the case 5 and 5.5].
   7. $X$ is not $Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 5.1].
   8. $X$ is $Y,$ or $X$ is not $Y$ [by $\curlyvee$ introduction, from above].
6. $X$ is $Y,$ or $X$ is not $Y$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.3 and 5.8].
7. $H(X)$ [by $\bigwedge$ introduction, from above, announced in 2].
8. If $X$ is not a tuple, then $H(X)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. For every $X,$ if $X$ is not a tuple, then $H(X)$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 3.*

1. Let $X$ be anything and $L$ any tuple, and suppose that $H(X)$ and $H(L).$
2. Let $Y$ be anything.
3. $Y$ is a tuple, or $Y$ is not a tuple [G1].
4. Case: $Y$ is a tuple.
   1. $Y$ is $\varepsilon,$ or $Y$ is $Z :: M$ for some $Z$ and $M$ [C4, from the case 4].
   2. Case: $Y$ is $\varepsilon.$
      1. $X :: L$ is not $\varepsilon$ [C5], so $X :: L$ is not $Y$ [equality, with the case 4.2], so $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ introduction].
   3. Case: $Y$ is $Z :: M$ for some $Z$ and $M.$ Take such $Z$ and $M.$
      1. $X :: L$ is $Y$ if and only if $X$ is $Z,$ and $L$ is $M$ [C6, part 1, with the choice in 4.3].
      2. $X$ is $Z,$ or $X$ is not $Z$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $Z$ for $Y$].
      3. $L$ is $M,$ or $L$ is not $M$ [by $\curlywedge$ elimination on the supposition 1, then $\bigwedge$ elimination, with $M$ for $Y$].
      4. Case: $X$ is $Z.$
         1. Case: $L$ is $M.$
            1. $X$ is $Z,$ and $L$ is $M$ [by $\curlywedge$ introduction, from the case 4.3.4 and the case 4.3.4.1].
            2. $X :: L$ is $Y$ [by $\curlywedge$ elimination on 4.3.1, then $\Rightarrow$ elimination, from 4.3.4.1.1].
            3. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ introduction, from above].
         2. Case: $L$ is not $M.$
            1. Suppose that $X :: L$ is $Y.$
            2. $X$ is $Z,$ and $L$ is $M$ [by $\curlywedge$ elimination on 4.3.1, then $\Rightarrow$ elimination, from the supposition 4.3.4.2.1].
            3. $L$ is $M$ [by $\curlywedge$ elimination, from above].
            4. $\sharp$ [by $\Rightarrow$ elimination, from the case 4.3.4.2 and 4.3.4.2.3].
            5. $X :: L$ is not $Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.3.4.2.1].
            6. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ introduction, from above].
         3. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ elimination on 4.3.3. Both cases end with this statement: 4.3.4.1.3 and 4.3.4.2.6].
      5. Case: $X$ is not $Z.$
         1. Suppose that $X :: L$ is $Y.$
         2. $X$ is $Z,$ and $L$ is $M$ [by $\curlywedge$ elimination on 4.3.1, then $\Rightarrow$ elimination, from the supposition 4.3.5.1].
         3. $X$ is $Z$ [by $\curlywedge$ elimination, from above].
         4. $\sharp$ [by $\Rightarrow$ elimination, from the case 4.3.5 and 4.3.5.3].
         5. $X :: L$ is not $Y$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.3.5.1].
         6. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ introduction, from above].
      6. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ elimination on 4.3.2. Both cases end with this statement: 4.3.4.3 and 4.3.5.6].
      7. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\bigvee$ elimination, twice, which ends the choice in 4.3, from above. The letters $Z$ and $M$ are not free in this statement].
   4. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ elimination on 4.1. Both cases end with this statement: 4.2.1 and 4.3.7].
5. Case: $Y$ is not a tuple.
   1. $X :: L$ is a tuple [T1], so $X :: L$ is not $Y$ [equality, with the case 5], so $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ introduction].
6. $X :: L$ is $Y,$ or $X :: L$ is not $Y$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.4 and 5.1].
7. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2].
8. If $H(X)$ and $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. For every $X$ and every tuple $L,$ if $H(X)$ and $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 4.*

1. *The empty tuple.*
   1. Let $Y$ be anything.
   2. $Y$ is a tuple, or $Y$ is not a tuple [G1].
   3. Case: $Y$ is a tuple.
      1. $Y$ is $\varepsilon,$ or $Y$ is $Z :: M$ for some $Z$ and $M$ [C4, from the case 1.3].
      2. Case: $Y$ is $\varepsilon.$
         1. $\varepsilon$ is $Y$ [equality, from the case 1.3.2], so $\varepsilon$ is $Y,$ or $\varepsilon$ is not $Y$ [by $\curlyvee$ introduction].
      3. Case: $Y$ is $Z :: M$ for some $Z$ and $M.$ Take such $Z$ and $M.$
         1. $Z :: M$ is not $\varepsilon$ [C5], so $\varepsilon$ is not $Y$ [equality, with the case 1.3.3], so $\varepsilon$ is $Y,$ or $\varepsilon$ is not $Y$ [by $\curlyvee$ introduction].
         2. $\varepsilon$ is $Y,$ or $\varepsilon$ is not $Y$ [by $\bigvee$ elimination, twice, which ends the choice in 1.3.3, from above. The letters $Z$ and $M$ are not free in this statement].
      4. $\varepsilon$ is $Y,$ or $\varepsilon$ is not $Y$ [by $\curlyvee$ elimination on 1.3.1. Both cases end with this statement: 1.3.2.1 and 1.3.3.2].
   4. Case: $Y$ is not a tuple.
      1. $\varepsilon$ is a tuple [T1], so $\varepsilon$ is not $Y$ [equality, with the case 1.4], so $\varepsilon$ is $Y,$ or $\varepsilon$ is not $Y$ [by $\curlyvee$ introduction].
   5. $\varepsilon$ is $Y,$ or $\varepsilon$ is not $Y$ [by $\curlyvee$ elimination on 1.2. Both cases end with this statement: 1.3.4 and 1.4.1].
   6. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *First components that are not tuples.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $X$ is not a tuple, and that $H(L).$
   2. $H(X)$ [by $\curlywedge$ elimination on the supposition 2.1, then part 2].
   3. $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 2.1, then part 3, from 2.2].
   4. If $X$ is not a tuple, and $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   5. For every $X$ and every tuple $L,$ if $X$ is not a tuple, and $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. For all tuples $X$ and $L,$ if $H(X)$ and $H(L),$ then $H(X :: L)$ [part 3].
4. $H(L)$ for every tuple $L$ [T2, from 1.6, 2.5 and 3].
5. Let $X$ be anything.
6. $X$ is a tuple, or $X$ is not a tuple [G1].
7. Case: $X$ is a tuple.
   1. $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from 4 and the case 7].
8. Case: $X$ is not a tuple.
   1. $H(X)$ [part 2, from the case 8].
9. $H(X)$ [by $\curlyvee$ elimination on 6. Both cases end with this statement: 7.1 and 8.1].
10. $H(X)$ for every $X$ [by $\bigwedge$ introduction, from above, announced in 5]. ∎

#### 1.1.3.4 Defining conditions

N4 and T3 define numbers, signs and tuples. That a number is even, for example, is none of these, but a
condition. A condition is defined by means of a number, which is $1$ if the condition holds, and $0$ if it does not.

**Example.** Let $D$ be defined by N4: $D(0)$ is $1.$ $D(k\texttt{+1})$ is $0$ if $D(k)$ is $1,$ and it is $1$
if $D(k)$ is not $1.$ That $k$ is even means that $D(k)$ is $1.$ So $0$ is even, $1$ is not even, and $2$ is
even.

When a condition is defined by recursion, this is what is meant, also where $1$ and $0$ are not mentioned. The
definition then says when the condition holds in each case of the recursion. It must be possible to determine
whether this is so. Otherwise, it would not be fixed whether the number is $1$ or $0.$ Which conditions can be
determined is shown in §1.1.3.7.

#### 1.1.3.5 Components

That $Y$ is a ***component*** of a tuple is a condition, which is defined by recursion [T3]:

- $\varepsilon$ has no components.
- $Y$ is a component of $X :: L$ if $Y$ is $X,$ or if $Y$ is a component of $L.$ It can be determined whether $Y$ is $X$ [C7].

C5 and C6 say exactly when two tuples are the same: they must have the same components in the same order.

**C8 (induction on components).** Suppose that for every tuple $L,$ if $H(X)$ for every component $X$ of $L$
that is a tuple, then $H(L).$ Then $H(L)$ for every tuple $L.$

*Proof.* Let $H'(L)$ be: $H(X)$ for every component $X$ of $L$ that is a tuple.

1. Suppose that for every tuple $L,$ if $H'(L),$ then $H(L).$
2. *The empty tuple.*
   1. Let $Y$ be any tuple, and suppose that $Y$ is a component of $\varepsilon.$
   2. $Y$ is not a component of $\varepsilon$ [definition of *component*].
   3. $\sharp$ [by $\Rightarrow$ elimination, from 2.2 and the supposition 2.1].
   4. $H(Y)$ [by $\sharp$ elimination, from above].
   5. If $Y$ is a component of $\varepsilon,$ then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   6. $H'(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. *First components that are not tuples.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $X$ is not a tuple, and that $H'(L).$
   2. Let $Y$ be any tuple, and suppose that $Y$ is a component of $X :: L.$
   3. $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 3.2].
   4. Case: $Y$ is $X.$
      1. $Y$ is not a tuple [by $\curlywedge$ elimination on the supposition 3.1, then equality, from the case 3.4].
      2. $\sharp$ [by $\Rightarrow$ elimination, from 3.4.1, because $Y$ is a tuple by 3.2].
      3. $H(Y)$ [by $\sharp$ elimination, from above].
   5. Case: $Y$ is a component of $L.$
      1. $H(Y)$ [by $\curlywedge$ elimination on the supposition 3.1, then $\bigwedge$ elimination, from 3.2 and the case 3.5].
   6. $H(Y)$ [by $\curlyvee$ elimination on 3.3. Both cases end with this statement: 3.4.3 and 3.5.1].
   7. If $Y$ is a component of $X :: L,$ then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.2].
   9. If $X$ is not a tuple, and $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
   10. For every $X$ and every tuple $L,$ if $X$ is not a tuple, and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. *First components that are tuples.*
   1. Let $X$ and $L$ be any tuples, and suppose that $H'(X)$ and $H'(L).$
   2. If $H'(X),$ then $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from the supposition 1].
   3. $H'(X)$ [by $\curlywedge$ elimination, from the supposition 4.1].
   4. $H(X)$ [by $\Rightarrow$ elimination, from 4.2 and 4.3].
   5. Let $Y$ be any tuple, and suppose that $Y$ is a component of $X :: L.$
   6. $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 4.5].
   7. Case: $Y$ is $X.$
      1. $H(Y)$ [equality, from 4.4 and the case 4.7].
   8. Case: $Y$ is a component of $L.$
      1. $H(Y)$ [by $\curlywedge$ elimination on the supposition 4.1, then $\bigwedge$ elimination, from 4.5 and the case 4.8].
   9. $H(Y)$ [by $\curlyvee$ elimination on 4.6. Both cases end with this statement: 4.7.1 and 4.8.1].
   10. If $Y$ is a component of $X :: L,$ then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.5].
   11. $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 4.5].
   12. If $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.1].
   13. For all tuples $X$ and $L,$ if $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 4.1].
5. $H'(L)$ for every tuple $L$ [T2, from 2.6, 3.10 and 4.13].
6. Let $L$ be any tuple.
7. $H'(L)$ [by $\bigwedge$ elimination, from 5].
8. If $H'(L),$ then $H(L)$ [by $\bigwedge$ elimination, from the supposition 1].
9. $H(L)$ [by $\Rightarrow$ elimination, from 8 and 7].
10. $H(L)$ for every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 6].
11. If the supposition 1 is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C9 (recursion on components).** Suppose that $R(L, M)$ is a number, a sign or a tuple for all tuples $L$ and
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

**C10 (component by component).** Let $D(X)$ and $E(X)$ be defined for every $X.$ $\bar D(L)$ is the tuple with
$D(Z)$ in place of each component $Z$ of $L.$ It is defined by T3: $\bar D(\varepsilon)$ is $\varepsilon,$ and
$\bar D(X :: L)$ is $D(X) :: \bar D(L).$ The same holds for $\bar E.$

1. If $D(Z)$ is $E(Z)$ for every component $Z$ of $L,$ then $\bar D(L)$ is $\bar E(L).$
2. If $D(Z)$ is $Z$ for every component $Z$ of $L,$ then $\bar D(L)$ is $L.$
3. If $E(D(Z))$ is $Z$ for every component $Z$ of $L,$ then $\bar E(\bar D(L))$ is $L.$
4. If $Y$ is a component of $\bar D(L),$ then $Y$ is $D(Z)$ for some component $Z$ of $L.$

*Proof of part 1.* By C3, where $H(L)$ is the statement of part 1 for $L.$

1. *Base.*
   1. $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].
   2. $\bar E(\varepsilon)$ is $\varepsilon$ [definition of $\bar E$].
   3. $\bar D(\varepsilon)$ is $\bar E(\varepsilon)$ [equality, from 1.1 and 1.2].
   4. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $H(L)$ (the induction hypothesis).
   2. Suppose that $D(Z)$ is $E(Z)$ for every component $Z$ of $X :: L.$
   3. $X$ is a component of $X :: L$ [definition of *component*].
   4. $D(X)$ is $E(X)$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 2.2 and 2.3].
   5. Let $Z$ be any component of $L.$
   6. $Z$ is a component of $X :: L$ [definition of *component*, from above].
   7. $D(Z)$ is $E(Z)$ [by $\bigwedge$ elimination, from the supposition 2.2 and 2.6].
   8. $D(Z)$ is $E(Z)$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.5].
   9. $\bar D(L)$ is $\bar E(L)$ [by $\Rightarrow$ elimination, from the supposition 2.1 and 2.8].
   10. $D(X) :: \bar D(L)$ is $E(X) :: \bar E(L)$ [equality, from 2.4 and 2.9].
   11. $\bar D(X :: L)$ is $\bar E(X :: L)$ [definition of $\bar D$ and $\bar E,$ from above].
   12. $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   13. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   14. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C3, from 1.4 and 2.14]. ∎

*Proof of part 2.* The steps are those of part 1, with $X$ for $E(X),$ $Z$ for $E(Z),$ and with $\varepsilon,$
$L$ and $X :: L$ for $\bar E(\varepsilon),$ $\bar E(L)$ and $\bar E(X :: L).$ ∎

*Proof of part 3.* The steps are those of part 2, with $E(D(X))$ for $D(X),$ $E(D(Z))$ for $D(Z),$ and with
$\bar E(\bar D(\varepsilon)),$ $\bar E(\bar D(L))$ and $\bar E(\bar D(X :: L))$ for $\bar D(\varepsilon),$
$\bar D(L)$ and $\bar D(X :: L).$ ∎

*Proof of part 4.* By C3, where $H(L)$ is: every component $Y$ of $\bar D(L)$ is $D(Z)$ for some component $Z$
of $L.$

1. *Base.*
   1. Let $Y$ be anything, and suppose that $Y$ is a component of $\bar D(\varepsilon).$
   2. $Y$ is a component of $\varepsilon$ [definition of $\bar D,$ from the supposition 1.1].
   3. $Y$ is not a component of $\varepsilon$ [definition of *component*].
   4. $\sharp$ [by $\Rightarrow$ elimination, from 1.3 and 1.2].
   5. $Y$ is $D(Z)$ for some component $Z$ of $\varepsilon$ [by $\sharp$ elimination, from above].
   6. If $Y$ is a component of $\bar D(\varepsilon),$ then $Y$ is $D(Z)$ for some component $Z$ of $\varepsilon$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.1].
   7. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $H(L)$ (the induction hypothesis).
   2. Let $Y$ be anything, and suppose that $Y$ is a component of $\bar D(X :: L).$
   3. $Y$ is a component of $D(X) :: \bar D(L)$ [definition of $\bar D,$ from the supposition 2.2].
   4. $Y$ is $D(X),$ or $Y$ is a component of $\bar D(L)$ [definition of *component*, from above].
   5. Case: $Y$ is $D(X).$
      1. $X$ is a component of $X :: L$ [definition of *component*].
      2. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ introduction, with $X$ for $Z,$ from the case 2.5 and 2.5.1].
   6. Case: $Y$ is a component of $\bar D(L).$
      1. $Y$ is $D(Z)$ for some component $Z$ of $L$ [by $\bigwedge$ elimination, from the supposition 2.1 and the case 2.6]. Take such a $Z.$
      2. $Z$ is a component of $X :: L$ [by $\curlywedge$ elimination on the choice in 2.6.1, then definition of *component*].
      3. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\curlywedge$ elimination on the choice in 2.6.1, then $\bigvee$ introduction, from 2.6.2].
      4. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ elimination, which ends the choice in 2.6.1, from above. The letter $Z$ is not free in this statement].
   7. $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\curlyvee$ elimination on 2.4. Both cases end with this statement: 2.5.2 and 2.6.4].
   8. If $Y$ is a component of $\bar D(X :: L),$ then $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   9. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   10. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   11. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C3, from 1.7 and 2.11]. ∎

#### 1.1.3.6 Joined tuples and tuples of pairs

**Joining tuples.** $L \frown M$ is the tuple with the components of $L,$ followed by those of $M.$ It is
defined by T3: $\varepsilon \frown M$ is $M,$ and $(X :: L) \frown M$ is $X :: (L \frown M).$

**The first pair for** $X.$ Let $\sigma$ be a tuple whose components are pairs. The ***first pair for*** $X$ in
$\sigma$ is defined by T3:

- In $\varepsilon,$ there is none. This is expressed by the number $0,$ which is not a pair [G1].
- In $(Z, Y) :: \sigma',$ it is $(Z, Y)$ if $Z$ is $X.$ If $Z$ is not $X,$ it is the first pair for $X$ in $\sigma',$ if there is one there, and otherwise there is none, which is again expressed by $0.$

**C11 (joined tuples and tuples of pairs).** Let $\sigma$ and $\tau$ be tuples whose components are pairs.

1. $Y$ is a component of $L \frown M$ if and only if $Y$ is a component of $L$ or of $M.$
2. If there is a first pair for $X$ in $\sigma,$ then it is also the first pair for $X$ in $\sigma \frown \tau.$ If there is none, then the first pair for $X$ in $\sigma \frown \tau$ is the one in $\tau,$ or there is none in both.
3. Let $\sigma^D$ be $\sigma$ with $(Z, D(Y))$ in place of each pair $(Z, Y)$ [C10]. If $(X, Y)$ is the first pair for $X$ in $\sigma,$ then $(X, D(Y))$ is the first pair for $X$ in $\sigma^D.$ If there is none in $\sigma,$ then there is none in $\sigma^D.$
4. $\bar D(L \frown M)$ is $\bar D(L) \frown \bar D(M)$ [C10].

*Proof of part 1.* By C3, where $H(L)$ is the statement of part 1 for $L$ and every $Y.$

1. *Base.*
   1. Let $Y$ be anything.
   2. $Y$ is a component of $\varepsilon \frown M$ if and only if $Y$ is a component of $M$ [definition of $L \frown M$].
   3. $Y$ is not a component of $\varepsilon$ [definition of *component*].
   4. $Y$ is a component of $\varepsilon \frown M$ if and only if $Y$ is a component of $\varepsilon$ or of $M$ [equivalence, from 1.2 and 1.3].
   5. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $H(L)$ (the induction hypothesis).
   2. Let $Y$ be anything.
   3. $Y$ is a component of $(X :: L) \frown M$ if and only if $Y$ is a component of $X :: (L \frown M)$ [definition of $L \frown M$].
   4. $Y$ is a component of $(X :: L) \frown M$ if and only if $Y$ is $X,$ or $Y$ is a component of $L \frown M$ [definition of *component*, from above].
   5. $Y$ is a component of $(X :: L) \frown M$ if and only if $Y$ is $X,$ or $Y$ is a component of $L$ or of $M$ [equivalence, from 2.4 and the supposition 2.1].
   6. $Y$ is a component of $(X :: L) \frown M$ if and only if $Y$ is a component of $X :: L$ or of $M$ [definition of *component*, from above].
   7. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   8. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   9. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C3, from 1.5 and 2.9]. ∎

*Proof of part 2.* By C3, where $H(\sigma)$ is: if the components of $\sigma$ are pairs, then part 2 holds for
$\sigma.$ "The assertion" means the statement of part 2 for the tuple in question.

1. *Base.*
   1. There is no first pair for $X$ in $\varepsilon$ [definition of *first pair for*].
   2. $\varepsilon \frown \tau$ is $\tau$ [definition of $L \frown M$].
   3. Suppose that there is a first pair for $X$ in $\varepsilon.$
   4. $\sharp$ [by $\Rightarrow$ elimination, from 1.1 and the supposition 1.3].
   5. This pair is also the first pair for $X$ in $\varepsilon \frown \tau$ [by $\sharp$ elimination, from above].
   6. If there is a first pair for $X$ in $\varepsilon,$ then it is also the first pair for $X$ in $\varepsilon \frown \tau$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.3].
   7. The first pair for $X$ in $\varepsilon \frown \tau$ is the one in $\tau,$ or there is none in both [equality, from 1.2].
   8. If there is no first pair for $X$ in $\varepsilon,$ then 1.7 holds [by $\Rightarrow$ introduction, from above].
   9. The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 1.6 and 1.8].
   10. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $W$ be anything and $\sigma$ any tuple, and suppose that $H(\sigma)$ (the induction hypothesis).
   2. Suppose that the components of $W :: \sigma$ are pairs.
   3. $W$ is $(Z, Y)$ for some $Z$ and $Y$ [definition of *component*, from the supposition 2.2]. Take such $Z$ and $Y.$
   4. $(W :: \sigma) \frown \tau$ is $(Z, Y) :: (\sigma \frown \tau)$ [definition of $L \frown M,$ from the choice in 2.3].
   5. $Z$ is $X,$ or $Z$ is not $X$ [C7].
   6. Case: $Z$ is $X.$
      1. $(Z, Y)$ is the first pair for $X$ in $W :: \sigma$ [definition of *first pair for*, from the choice in 2.3 and the case 2.6].
      2. $(Z, Y)$ is the first pair for $X$ in $(W :: \sigma) \frown \tau$ [definition of *first pair for*, from 2.4 and the case 2.6].
      3. The first pair for $X$ in $W :: \sigma$ is also the one in $(W :: \sigma) \frown \tau$ [equality, from 2.6.1 and 2.6.2].
      4. If there is a first pair for $X$ in $W :: \sigma,$ then 2.6.3 holds [by $\Rightarrow$ introduction, from above].
      5. Suppose that there is no first pair for $X$ in $W :: \sigma.$
      6. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2.6.5 and 2.6.1].
      7. The first pair for $X$ in $(W :: \sigma) \frown \tau$ is the one in $\tau,$ or there is none in both [by $\sharp$ elimination, from above].
      8. If there is no first pair for $X$ in $W :: \sigma,$ then 2.6.7 holds [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.6.5].
      9. The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 2.6.4 and 2.6.8].
   7. Case: $Z$ is not $X.$
      1. The first pair for $X$ in $W :: \sigma$ is the one in $\sigma,$ or there is none in both [definition of *first pair for*, from the case 2.7].
      2. The first pair for $X$ in $(W :: \sigma) \frown \tau$ is the one in $\sigma \frown \tau,$ or there is none in both [definition of *first pair for*, from 2.4 and the case 2.7].
      3. The components of $\sigma$ are pairs [definition of *component*, from the supposition 2.2].
      4. The assertion for $\sigma$ [by $\Rightarrow$ elimination, from the supposition 2.1 and 2.7.3].
      5. The assertion for $W :: \sigma$ [equality, from 2.7.1, 2.7.2 and 2.7.4].
   8. The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 2.5. Both cases end with this statement: 2.6.9 and 2.7.5].
   9. The assertion for $W :: \sigma$ [by $\bigvee$ elimination, twice, which ends the choice in 2.3, from above. The letters $Z$ and $Y$ are not free in this statement].
   10. $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   11. If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   12. For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(\sigma)$ for every tuple $\sigma$ [C3, from 1.10 and 2.12]. ∎

*Proof of part 3.* By C3, where $H(\sigma)$ is: if the components of $\sigma$ are pairs, then part 3 holds for
$\sigma.$ "The assertion" means the statement of part 3 for the tuple in question.

1. *Base.*
   1. There is no first pair for $X$ in $\varepsilon$ [definition of *first pair for*].
   2. $\varepsilon^D$ is $\varepsilon$ [definition of $\sigma^D$].
   3. Let $Y'$ be anything, and suppose that $(X, Y')$ is the first pair for $X$ in $\varepsilon.$
   4. $\sharp$ [by $\Rightarrow$ elimination, from 1.1 and the supposition 1.3].
   5. $(X, D(Y'))$ is the first pair for $X$ in $\varepsilon^D$ [by $\sharp$ elimination, from above].
   6. If $(X, Y')$ is the first pair for $X$ in $\varepsilon,$ then $(X, D(Y'))$ is the first pair for $X$ in $\varepsilon^D$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.3].
   7. This holds for every $Y'$ [by $\bigwedge$ introduction, from above, announced in 1.3].
   8. There is no first pair for $X$ in $\varepsilon^D$ [equality, from 1.1 and 1.2].
   9. If there is no first pair for $X$ in $\varepsilon,$ then there is none in $\varepsilon^D$ [by $\Rightarrow$ introduction, from above].
   10. The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 1.7 and 1.9].
   11. $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].
2. *Step.*
   1. Let $W$ be anything and $\sigma$ any tuple, and suppose that $H(\sigma)$ (the induction hypothesis).
   2. Suppose that the components of $W :: \sigma$ are pairs.
   3. $W$ is $(Z, Y)$ for some $Z$ and $Y$ [definition of *component*, from the supposition 2.2]. Take such $Z$ and $Y.$
   4. $(W :: \sigma)^D$ is $(Z, D(Y)) :: \sigma^D$ [definition of $\sigma^D,$ from the choice in 2.3].
   5. $Z$ is $X,$ or $Z$ is not $X$ [C7].
   6. Case: $Z$ is $X.$
      1. $(Z, Y)$ is the first pair for $X$ in $W :: \sigma$ [definition of *first pair for*, from the choice in 2.3 and the case 2.6].
      2. $(Z, D(Y))$ is the first pair for $X$ in $(W :: \sigma)^D$ [definition of *first pair for*, from 2.4 and the case 2.6].
      3. Let $Y'$ be anything, and suppose that $(X, Y')$ is the first pair for $X$ in $W :: \sigma.$
      4. $(X, Y')$ is $(Z, Y)$ [equality, from 2.6.1 and the supposition 2.6.3].
      5. $X$ is $Z,$ and $Y'$ is $Y$ [C6, part 2, from above].
      6. $Y'$ is $Y$ [by $\curlywedge$ elimination, from above].
      7. $(X, D(Y'))$ is the first pair for $X$ in $(W :: \sigma)^D$ [equality, from 2.6.2, 2.6.6 and the case 2.6].
      8. If $(X, Y')$ is the first pair for $X$ in $W :: \sigma,$ then $(X, D(Y'))$ is the first pair for $X$ in $(W :: \sigma)^D$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.6.3].
      9. This holds for every $Y'$ [by $\bigwedge$ introduction, from above, announced in 2.6.3].
      10. Suppose that there is no first pair for $X$ in $W :: \sigma.$
      11. $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2.6.10 and 2.6.1].
      12. There is no first pair for $X$ in $(W :: \sigma)^D$ [by $\sharp$ elimination, from above].
      13. If there is no first pair for $X$ in $W :: \sigma,$ then there is none in $(W :: \sigma)^D$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.6.10].
      14. The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 2.6.9 and 2.6.13].
   7. Case: $Z$ is not $X.$
      1. The first pair for $X$ in $W :: \sigma$ is the one in $\sigma,$ or there is none in both [definition of *first pair for*, from the choice in 2.3 and the case 2.7].
      2. The first pair for $X$ in $(W :: \sigma)^D$ is the one in $\sigma^D,$ or there is none in both [definition of *first pair for*, from 2.4 and the case 2.7].
      3. The components of $\sigma$ are pairs [definition of *component*, from the supposition 2.2].
      4. The assertion for $\sigma$ [by $\Rightarrow$ elimination, from the supposition 2.1 and 2.7.3].
      5. The assertion for $W :: \sigma$ [equality, from 2.7.1, 2.7.2 and 2.7.4].
   8. The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 2.5. Both cases end with this statement: 2.6.14 and 2.7.5].
   9. The assertion for $W :: \sigma$ [by $\bigvee$ elimination, twice, which ends the choice in 2.3, from above. The letters $Z$ and $Y$ are not free in this statement].
   10. $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   11. If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   12. For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(\sigma)$ for every tuple $\sigma$ [C3, from 1.11 and 2.12]. ∎

*Proof of part 4.* By C3, where $H(L)$ is the statement of part 4 for $L.$

1. *Base.*
   1. $\varepsilon \frown M$ is $M$ [definition of $L \frown M$].
   2. $\bar D(\varepsilon) \frown \bar D(M)$ is $\bar D(M)$ [definition of $\bar D$ and of $L \frown M$].
   3. $H(\varepsilon)$ [equality, from 1.1 and 1.2].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $H(L)$ (the induction hypothesis).
   2. $\bar D((X :: L) \frown M)$ is $D(X) :: \bar D(L \frown M)$ [definition of $L \frown M$ and of $\bar D$].
   3. $\bar D(X :: L) \frown \bar D(M)$ is $D(X) :: (\bar D(L) \frown \bar D(M))$ [definition of $\bar D$ and of $L \frown M$].
   4. $H(X :: L)$ [equality, from 2.2, 2.3 and the supposition 2.1].
   5. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   6. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C3, from 1.3 and 2.6]. ∎

#### 1.1.3.7 What can be determined

Only a condition that can be determined can be defined by recursion (§1.1.3.4). A condition can be determined if
it is built in the following ways, and all conditions that are defined by recursion below are built in these
ways:

- $X$ is $Y$ [C7]; $X$ is a number, a sign, a mark, a symbol or a tuple [G1, S1].
- $X$ is a function symbol that is *given* or has already been introduced. The marks that have been introduced so far can be gone through one by one.
- A condition that has already been defined by recursion.
- *And, or, if …, then, not*, applied to such conditions.
- *For every component* $X$ *of* $L,$ and *for some component* $X$ *of* $L,$ applied to such a condition on $X.$ By T3, the first is $1$ for $\varepsilon,$ and for $Y :: L$ if it is $1$ for $L$ and the condition holds for $Y.$ The second is $0$ for $\varepsilon,$ and $1$ for $Y :: L$ if it is $1$ for $L,$ or if the condition holds for $Y.$

### 1.1.4 Kinds, objects and lists

This subsection has three parts: *Kinds and objects* (§1.1.4.1), *Lists* (§1.1.4.2), and *Facts about lists*
(§1.1.4.3).

#### 1.1.4.1 Kinds and objects

**Kinds.** The ***kinds*** are formed as follows, and there are no others:

1. The marks *number* and *symbol* are kinds.
2. If $K$ is a kind, then the pair $(\text{list}, K)$ is a kind. Its first component is the mark *list*. It is read "list of $K$".

**Of the kind** $K.$ What it means that something is ***of the kind*** $K$ is defined by recursion on the
components of $K$ [C9]:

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

**C12 (when a tuple is a list).** For every kind $K$:

1. $\varepsilon$ is of the kind list of $K.$
2. $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and $L$ is of the kind list of $K.$

*Proof of part 1.*

1. Let $X$ be anything, and suppose that $X$ is a component of $\varepsilon.$
2. $X$ is not a component of $\varepsilon$ [definition of *component*].
3. $\sharp$ [by $\Rightarrow$ elimination, from 2 and the supposition 1].
4. $X$ is of the kind $K$ [by $\sharp$ elimination, from above].
5. If $X$ is a component of $\varepsilon,$ then $X$ is of the kind $K$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
6. Every component of $\varepsilon$ is of the kind $K$ [by $\bigwedge$ introduction, from above, announced in 1].
7. $\varepsilon$ is of the kind list of $K$ [definition of *of the kind*, from above]. ∎

*Proof of part 2.*

1. Let $X$ be anything, and $L$ any tuple.
2. *From left to right.*
   1. Suppose that $X :: L$ is of the kind list of $K.$
   2. Every component of $X :: L$ is of the kind $K$ [definition of *of the kind*, from the supposition 2.1].
   3. $X$ is a component of $X :: L$ [definition of *component*].
   4. $X$ is of the kind $K$ [by $\bigwedge$ elimination, from 2.2 and 2.3].
   5. Let $Y$ be any component of $L.$
   6. $Y$ is a component of $X :: L$ [definition of *component*, from above].
   7. $Y$ is of the kind $K$ [by $\bigwedge$ elimination, from 2.2 and 2.6].
   8. Every component of $L$ is of the kind $K$ [by $\bigwedge$ introduction, from above, announced in 2.5].
   9. $L$ is of the kind list of $K$ [definition of *of the kind*, from above].
   10. $X$ is of the kind $K,$ and $L$ is of the kind list of $K$ [by $\curlywedge$ introduction, from 2.4 and 2.9].
   11. If $X :: L$ is of the kind list of $K,$ then $X$ is of the kind $K,$ and $L$ is of the kind list of $K$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
3. *From right to left.*
   1. Suppose that $X$ is of the kind $K,$ and $L$ is of the kind list of $K.$
   2. Every component of $L$ is of the kind $K$ [by $\curlywedge$ elimination on the supposition 3.1, then definition of *of the kind*].
   3. Let $Y$ be anything, and suppose that $Y$ is a component of $X :: L.$
   4. $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 3.3].
   5. Case: $Y$ is $X.$
      1. $Y$ is of the kind $K$ [by $\curlywedge$ elimination on the supposition 3.1, then equality, from the case 3.5].
   6. Case: $Y$ is a component of $L.$
      1. $Y$ is of the kind $K$ [by $\bigwedge$ elimination, from 3.2 and the case 3.6].
   7. $Y$ is of the kind $K$ [by $\curlyvee$ elimination on 3.4. Both cases end with this statement: 3.5.1 and 3.6.1].
   8. If $Y$ is a component of $X :: L,$ then $Y$ is of the kind $K$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.3].
   9. Every component of $X :: L$ is of the kind $K$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   10. $X :: L$ is of the kind list of $K$ [definition of *of the kind*, from above].
   11. If $X$ is of the kind $K,$ and $L$ is of the kind list of $K,$ then $X :: L$ is of the kind list of $K$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
4. $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and $L$ is of the kind list of $K$ [by $\curlywedge$ introduction, from 2.11 and 3.11].
5. This holds for every $X$ and every tuple $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

In C13 to C15, $p$ stands for objects of the kind $K,$ and $s$ and $t$ for lists of $K.$

**C13 (the forms of lists).** Every list of $K$ is $\varepsilon,$ or it is $p :: s$ for some $p$ and $s.$

*Proof.*

1. Let $t$ be any list of $K.$
2. $t$ is $\varepsilon,$ or $t$ is $X :: L$ for some $X$ and $L$ [C4].
3. Case: $t$ is $\varepsilon.$
   1. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ introduction, from the case 3].
4. Case: $t$ is $X :: L$ for some $X$ and $L.$ Take such $X$ and $L.$
   1. $X :: L$ is a list of $K$ [equality, from 1 and the choice in 4].
   2. $X$ is of the kind $K,$ and $L$ is a list of $K$ [C12, part 2, from left to right, from above].
   3. $t$ is $p :: s$ for some $p$ and $s$ [by $\curlywedge$ elimination on 4.2, then $\bigvee$ introduction, twice, with $X$ for $p$ and $L$ for $s,$ from the choice in 4].
   4. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ introduction, from above].
   5. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\bigvee$ elimination, twice, which ends the choice in 4, from above. The letters $X$ and $L$ are not free in this statement].
5. $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.1 and 4.5].
6. This holds for every list $t$ of $K$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C14 (induction on lists).** Suppose that $H(\varepsilon),$ and that for every $p$ and $s,$ if $H(s),$ then
$H(p :: s).$ Then $H(s)$ for every list $s$ of $K.$

*Proof.* Let $H'(L)$ be: if $L$ is a list of $K,$ then $H(L).$

1. Suppose that $H(\varepsilon),$ and that for every $p$ and $s,$ if $H(s),$ then $H(p :: s).$
2. *Base.*
   1. $H(\varepsilon)$ [by $\curlywedge$ elimination on the supposition 1], so $H'(\varepsilon)$ [by $\Rightarrow$ introduction].
3. *Step.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $H'(L)$ (the induction hypothesis).
   2. Suppose that $X :: L$ is a list of $K.$
   3. $X$ is of the kind $K,$ and $L$ is a list of $K$ [C12, part 2, from left to right, from the supposition 3.2].
   4. $H(L)$ [by $\curlywedge$ elimination on 3.3, then $\Rightarrow$ elimination, from the supposition 3.1].
   5. If $H(L),$ then $H(X :: L)$ [by $\curlywedge$ elimination on the supposition 1 and on 3.3, then $\bigwedge$ elimination, with $X$ for $p$ and $L$ for $s$].
   6. $H(X :: L)$ [by $\Rightarrow$ elimination, from 3.5 and 3.4].
   7. $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.2].
   8. If $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 3.1].
   9. For every $X$ and every tuple $L,$ if $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. $H'(L)$ for every tuple $L$ [C3, from 2.1 and 3.9].
5. Let $s$ be any list of $K.$
6. If $s$ is a list of $K,$ then $H(s)$ [by $\bigwedge$ elimination, from 4, because every list is a tuple].
7. $H(s)$ [by $\Rightarrow$ elimination, from 6 and 5].
8. $H(s)$ for every list $s$ of $K$ [by $\bigwedge$ introduction, from above, announced in 5].
9. If the supposition 1 is true, then $H(s)$ for every list $s$ of $K$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

**C15 (recursion on lists).** Suppose that $Z$ is a number, a sign or a tuple, and so is $R(X, L, Y)$ for all
$X,$ $Y$ and all tuples $L.$ Then $E(s)$ can be defined for every list $s$ of $K$ so that:

1. $E(\varepsilon)$ is $Z.$
2. $E(p :: s)$ is $R(p, s, E(s)).$

$E$ can also have a second argument, as in T3.

*Proof.* Let $E$ be defined by T3: $E(\varepsilon)$ is $Z.$ $E(X :: L)$ is $R(X, L, E(L))$ if $X :: L$ is a list
of $K,$ and $0$ if it is not.

1. $E(\varepsilon)$ is $Z$ [definition of $E$].
2. Let $p$ be any object of the kind $K,$ and $s$ any list of $K.$
3. $p :: s$ is a list of $K$ [C12, part 2, from right to left].
4. $E(p :: s)$ is $R(p, s, E(s))$ [definition of $E,$ from above].
5. $E(p :: s)$ is $R(p, s, E(s))$ for every $p$ and $s$ [by $\bigwedge$ introduction, from above, announced in 2]. ∎

### 1.1.5 Terms and equations

This subsection has seven parts: *Letters for objects* (§1.1.5.1), *Function symbols* (§1.1.5.2), *Terms*
(§1.1.5.3), *How terms are written* (§1.1.5.4), *The value of a term* (§1.1.5.5), *Replacing letters*
(§1.1.5.6), and *Equations* (§1.1.5.7).

From here to §1.1.7, we define the language in which we make exact statements about objects. Like the language
of $\mathbf T,$ it has exact rules, but it belongs to the Description. We call it ***our formal language***. It
consists of marks and of tuples. So what is *given* about tuples also applies to it, and its definition relies on
facts such as C6 and C9. This is why these facts are proved in English, before the language is defined. Our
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
be an index, there is always a letter that has not been used yet.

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
definition by recursion on components [C9].

The components of $L$ are called the ***arguments*** of $F$ in the term $F :: L.$ There is one for each component of
the domain, and it has exactly the kind that the domain requires.

**C16 (terms can be read in only one way).**

1. If $(\varphi, n, K)$ is a letter for objects, and $F$ is a function symbol, then $(\varphi, n, K)$ is not $F :: L.$
2. Each term has exactly one kind.

By C6, the parts of a term are determined too: $\varphi,$ $n$ and $K$ in $(\varphi, n, K),$ and $F$ and $L$ in
$F :: L.$

*Proof of part 1.*

1. Let $(\varphi, n, K)$ be any letter for objects, $F$ any function symbol, and $L$ any tuple.
2. Suppose that $(\varphi, n, K)$ is $F :: L.$
3. $\varphi$ is $F,$ and $(n, K)$ is $L$ [C6, part 1, from left to right, from the supposition 2].
4. $\varphi$ is $F$ [by $\curlywedge$ elimination, from above].
5. $\varphi$ is a sign [definition of *letter for objects*].
6. $F$ is a tuple [definition of *function symbol*], so $F$ is not a sign [G1].
7. $\varphi$ is not $F$ [equality, from 5 and 6].
8. $\sharp$ [by $\Rightarrow$ elimination, from 7 and 4].
9. $(\varphi, n, K)$ is not $F :: L$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. This holds for all $(\varphi, n, K),$ $F$ and $L$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

*Proof of part 2.* Definition 1.1 gives each term a kind. It remains to show that there is only one.

1. Let $X$ be any term, and suppose that $X$ has the kinds $K$ and $K'.$
2. $X$ is a letter for objects $(\varphi, n, K_1),$ or $X$ is $F :: L$ for some function symbol $F$ [Definition 1.1].
3. Case: $X$ is a letter for objects $(\varphi, n, K_1)$ for some $\varphi,$ $n$ and $K_1.$ Take such $\varphi,$ $n$ and $K_1.$
   1. $X$ is not $F :: L$ for any function symbol $F$ [part 1].
   2. $K$ is $K_1$ [by $\curlywedge$ elimination on the supposition 1, then Definition 1.1, from 3.1 and C6, part 3].
   3. $K'$ is $K_1$ [by $\curlywedge$ elimination on the supposition 1, then Definition 1.1, from 3.1 and C6, part 3].
   4. $K$ is $K'$ [equality, from 3.2 and 3.3].
   5. $K$ is $K'$ [by $\bigvee$ elimination, three times, which ends the choice in 3, from above. The letters $\varphi,$ $n$ and $K_1$ are not free in this statement].
4. Case: $X$ is $F :: L$ for some function symbol $F$ and some $L.$ Take such $F$ and $L.$
   1. $X$ is not a letter for objects [part 1].
   2. $K$ is the codomain of $F$ [by $\curlywedge$ elimination on the supposition 1, then Definition 1.1, from 4.1 and C6, part 1, from left to right].
   3. $K'$ is the codomain of $F$ [by $\curlywedge$ elimination on the supposition 1, then Definition 1.1, from 4.1 and C6, part 1, from left to right].
   4. $F$ has only one codomain [C6, part 3].
   5. $K$ is $K'$ [equality, from 4.2, 4.3 and 4.4].
   6. $K$ is $K'$ [by $\bigvee$ elimination, twice, which ends the choice in 4, from above. The letters $F$ and $L$ are not free in this statement].
5. $K$ is $K'$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.5 and 4.6].
6. If $X$ has the kinds $K$ and $K',$ then $K$ is $K'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
7. This holds for every term $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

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

An ***assignment*** $\alpha$ is a tuple whose components are pairs $(k, p)$ of a letter for objects and an
object of its kind. The ***value*** $Y^\alpha$ of a term $Y$ under $\alpha$ is defined by recursion on
components [C9]:

- If $Y$ is a letter, and $(Y, p)$ is the first pair for $Y$ in $\alpha,$ then $Y^\alpha$ is $p.$ If there is none, then $Y^\alpha$ is $0,$ $\lambda$ or $\varepsilon,$ depending on whether the kind of $Y$ is number, symbol, or a kind of lists.
- If $Y$ is $F :: L,$ then $Y^\alpha$ is $\hat F(L^\alpha).$ Here, $L^\alpha$ is the tuple with $Z^\alpha$ in place of each component $Z$ of $L$ [C10], and $\hat F(L^\alpha)$ is the value of $F$ for this tuple.

The *value* $\hat F(M)$ of a function symbol $F$ for a tuple $M$ of objects is found with the table in §1.1.5.2,
or with the definition of $F$ (§1.1.6.6), for every $M$ that *matches* the domain of $F.$ For any other $M,$
$\hat F(M)$ is $0.$ This is never needed, as C18 shows. A tuple $M$ ***matches*** a domain $\Theta$ in exactly the
following two cases:

1. $M$ and $\Theta$ are both $\varepsilon.$
2. $M$ is $p :: M',$ $\Theta$ is $K :: \Theta',$ $p$ is an object of the kind $K,$ and $M'$ matches $\Theta'.$

That $Y^\alpha$ is always defined, and is an object of the kind of $Y,$ is proved in §1.1.6.7 [C18].

**Example.** Let $\alpha$ be $((k, 2)).$ The value of $k\texttt{+1}$ under $\alpha$ is $3,$ and the value of
$k\texttt{+1} :: \varepsilon$ is the list $(3).$

#### 1.1.5.6 Replacing letters

**Letters in a term.** That a letter for objects $k$ ***stands in*** a term $Y$ is defined by recursion on
components [C9]:

- If $Y$ is a letter, then $k$ stands in $Y$ if $k$ is $Y.$
- If $Y$ is $F :: L,$ then $k$ stands in $Y$ if it stands in a component of $L.$

**Replacing letters.** A ***replacement*** $\sigma$ is a tuple whose components are pairs $(k, X)$ of a letter
for objects and a term of the same kind. The result $Y[\sigma]$ of carrying it out in a term $Y$ is defined by
recursion on components [C9]:

- If $Y$ is a letter, and $(Y, X)$ is the *first pair for* $Y$ in $\sigma$ (§1.1.3.6), then $Y[\sigma]$ is $X.$ If there is none, then $Y[\sigma]$ is $Y.$
- If $Y$ is $F :: L,$ then $Y[\sigma]$ is $F :: L[\sigma].$ Here, $L[\sigma]$ is the tuple with $Z[\sigma]$ in place of each component $Z$ of $L$ [C10].

If $\sigma$ is $((k, X)),$ we write $Y[X/k].$ If $\sigma$ is $((j, X), (k, Z)),$ we write $Y[X/j, Z/k],$ and
likewise for more pairs. All letters are replaced at the same time.

**C17 (replacing letters in a term).** Let $\sigma$ be a replacement.

1. If $L$ fits a domain $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits $\Theta.$
2. If $Y$ is a term, then $Y[\sigma]$ is a term of the same kind as $Y.$

*Proof of part 1.* By C3, where $H(L)$ is the statement of part 1 for $L$ and every $\Theta.$

1. *Base.*
   1. Let $\Theta$ be any domain. Suppose that $\varepsilon$ fits $\Theta,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $\varepsilon.$
   2. $\varepsilon[\sigma]$ is $\varepsilon$ [definition of $L[\sigma]$].
   3. $\varepsilon[\sigma]$ fits $\Theta$ [by $\curlywedge$ elimination on the supposition 1.1, then equality, from 1.2].
   4. If the supposition 1.1 is true, then $\varepsilon[\sigma]$ fits $\Theta$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.1].
   5. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $X$ be anything and $L$ any tuple, and suppose that $H(L)$ (the induction hypothesis).
   2. Let $\Theta$ be any domain. Suppose that $X :: L$ fits $\Theta,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $X :: L.$
   3. $\Theta$ is $K :: \Theta'$ for some $K$ and $\Theta',$ where $X$ is a term of the kind $K,$ and $L$ fits $\Theta'$ [by $\curlywedge$ elimination on the supposition 2.2, then definition of *fits*]. Take such $K$ and $\Theta'.$
   4. $X$ is a component of $X :: L$ [definition of *component*].
   5. $X[\sigma]$ is a term of the same kind as $X$ [by $\curlywedge$ elimination on the supposition 2.2, then $\bigwedge$ elimination, with $X$ for $Z,$ from 2.4].
   6. $X[\sigma]$ is a term of the kind $K$ [by $\curlywedge$ elimination on the choice in 2.3, then equality, from 2.5].
   7. Let $Z$ be any component of $L.$
   8. $Z$ is a component of $X :: L$ [definition of *component*, from above].
   9. $Z[\sigma]$ is a term of the same kind as $Z$ [by $\curlywedge$ elimination on the supposition 2.2, then $\bigwedge$ elimination, from 2.8].
   10. $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 2.7].
   11. $L$ fits $\Theta',$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L$ [by $\curlywedge$ elimination on the choice in 2.3, then $\curlywedge$ introduction, from 2.10].
   12. If 2.11 is true, then $L[\sigma]$ fits $\Theta'$ [by $\bigwedge$ elimination, with $\Theta'$ for $\Theta,$ from the supposition 2.1].
   13. $L[\sigma]$ fits $\Theta'$ [by $\Rightarrow$ elimination, from 2.12 and 2.11].
   14. $X[\sigma] :: L[\sigma]$ fits $K :: \Theta'$ [definition of *fits*, from 2.6 and 2.13].
   15. $(X :: L)[\sigma]$ fits $\Theta$ [by $\curlywedge$ elimination on the choice in 2.3, then definition of $L[\sigma],$ from 2.14].
   16. $(X :: L)[\sigma]$ fits $\Theta$ [by $\bigvee$ elimination, twice, which ends the choice in 2.3, from above. The letters $K$ and $\Theta'$ are not free in this statement].
   17. If the supposition 2.2 is true, then $(X :: L)[\sigma]$ fits $\Theta$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   18. $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   19. If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   20. For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ [C3, from 1.5 and 2.20]. ∎

*Proof of part 2.* By C8, where $H(Y)$ is the statement of part 2 for $Y.$

1. Let $Y$ be any tuple, and suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
2. Suppose that $Y$ is a term.
3. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1].
4. Case: $Y$ is a letter for objects.
   1. There is a first pair for $Y$ in $\sigma,$ or there is none [definition of *first pair for*].
   2. Case: there is a first pair for $Y$ in $\sigma.$
      1. $Y[\sigma]$ is a term of the same kind as $Y$ [definition of *replacement*].
   3. Case: there is no first pair for $Y$ in $\sigma.$
      1. $Y[\sigma]$ is $Y$ [definition of $Y[\sigma]$], so $Y[\sigma]$ is a term of the same kind as $Y$ [equality].
   4. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 4.1. Both cases end with this statement: 4.2.1 and 4.3.1].
5. Case: $Y$ is $F :: L$ for some $F$ and $L.$ Take such $F$ and $L.$
   1. $L$ fits the domain of $F$ [Definition 1.1].
   2. Let $Z$ be any component of $L.$
   3. $Z$ is a term [Definition 1.1].
   4. $Z$ is a tuple [Definition 1.1, from above].
   5. $Z$ is a component of $Y$ [definition of *component*].
   6. If $Z$ is a term, then $Z[\sigma]$ is a term of the same kind as $Z$ [by $\bigwedge$ elimination, from the supposition 1, 5.4 and 5.5].
   7. $Z[\sigma]$ is a term of the same kind as $Z$ [by $\Rightarrow$ elimination, from 5.6 and 5.3].
   8. $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.2].
   9. $L[\sigma]$ fits the domain of $F$ [part 1, from 5.1 and 5.8].
   10. $F :: L[\sigma]$ is a term [Definition 1.1, from above].
   11. The kind of $F :: L[\sigma]$ is the codomain of $F$ [Definition 1.1, from above].
   12. $Y[\sigma]$ is a term of the same kind as $Y$ [definition of $Y[\sigma],$ from 5.10 and 5.11].
   13. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $F$ and $L$ are not free in this statement].
6. $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.4 and 5.13].
7. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
10. $H(Y)$ for every tuple $Y$ [C8, from above]. ∎

#### 1.1.5.7 Equations

**Definition 1.2 (equation, instance).**

1. An ***equation*** is written $X = Y,$ where $X$ and $Y$ are terms of the same kind. $X$ is its ***left side***, and $Y$ its ***right side***. The equation says that $X$ and $Y$ stand for the same object. It is ***true*** if $X^\alpha$ is $Y^\alpha$ (§1.1.5.5) for every assignment $\alpha.$
2. An ***instance*** of an equation $X = Y$ is an equation $X[\sigma] = Y[\sigma],$ where $\sigma$ is a replacement (§1.1.5.6). So a letter that stands at several places is replaced by the same term at each of them.

**Example.** $k\texttt{+1} = 0$ is an equation. Its sides have different values under every assignment [N2].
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
§1.1.6.8 [C19, parts 4 and 5].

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

**Pairing letters with objects.** Let $L$ be a tuple of letters for objects, and $M$ a tuple of objects.
$[L \mapsto M]$ is the assignment that is defined by T3: $[\varepsilon \mapsto M]$ is $\varepsilon,$ and
$[k :: L \mapsto p :: M]$ is $(k, p) :: [L \mapsto M].$ It is used only if there are as many letters as objects,
and each object has the kind of its letter.

**The values of** $F.$ Let $F$ be introduced by a function definition. The values of all earlier function
symbols have already been defined. For each defining equation, $X$ is its right side.

*Explicit definition.* Let $F :: L$ be the left side. $\hat F(M)$ is $X^\alpha,$ where $\alpha$ is
$[L \mapsto M].$

*Definition by cases or by recursion.* The arguments on each left side are $L_1 \frown (Z :: L_2),$ where $Z$ is
the case argument or recursion argument, and $L_1$ and $L_2$ are tuples of letters. $L$ is $L_1 \frown L_2.$ If
$M$ matches the domain of $F,$ then $M$ is $N_1 \frown (q :: N_2),$ where $q$ stands at the place of $Z.$ $N$ is
$N_1 \frown N_2.$ $\hat F(M)$ is written $\hat F\langle q, N \rangle.$ It is $X^\alpha,$ where $X$ and $\alpha$
depend on the form of $q.$

In the following table, $n,$ $p'$ and $s'$ are the objects of which $q$ is built:

| $q$ | Equation for | $\alpha$ | Defined by |
|---|---|---|---|
| the number $0$ | $0$ | $[L \mapsto N]$ | N4 |
| the number $n\texttt{+1}$ | $k\texttt{+1}$ | $(k, n) :: [L \mapsto N]$ | N4 |
| a symbol without a number | this symbol | $[L \mapsto N]$ | S2, S3 |
| the symbol $\mathsf v_n$ | $\mathsf v_k$ | $(k, n) :: [L \mapsto N]$ | S2, S3; likewise for $\mathsf U,$ $\mathsf c$ and $\mathsf r$ |
| the list $\varepsilon$ | $\varepsilon$ | $[L \mapsto N]$ | C15 |
| the list $p' :: s'$ | $p :: s$ | $(p, p') :: ((s, s') :: [L \mapsto N])$ | C15 |

*Recursive calls.* The recursion argument of a recursive call is the letter $k$ or $s$ (§1.1.6.4, condition 1).
Its value under $\alpha$ is $n$ or $s'.$ So for $n\texttt{+1},$ $X^\alpha$ uses only values
$\hat F\langle n, N' \rangle,$ and for $p' :: s',$ only values $\hat F\langle s', N' \rangle.$ $N$ is the second
argument in the sense of N4 and T3. So it can be replaced by another one, namely $N'.$ $X$ is one particular
term. So its value is found from $\alpha$ and these values in finitely many steps.

#### 1.1.6.7 Values have the right kind

**Terms in a term.** That a term $Z$ *stands in* a term $Y$ is defined as for letters: $Z$ is $Y,$ or $Y$ is
$F :: L,$ and $Z$ stands in a component of $L.$

**C18 (values have the right kind).** $V(F)$ means: if $M$ matches the domain of $F,$ then $\hat F(M)$ is an
object of the kind of the codomain of $F.$

1. Let $Y$ be a term, and $\alpha$ an assignment. Suppose that for every term $F' :: L$ that stands in $Y,$ if $L^\alpha$ matches the domain of $F',$ then $\hat F'(L^\alpha)$ is an object of the kind of the codomain of $F'.$ Then $Y^\alpha$ is an object of the kind of $Y.$
2. $V(F)$ for every *given* function symbol $F.$
3. If $F$ is introduced by a function definition, and $V(F')$ for every earlier function symbol $F',$ then $V(F).$
4. $V(F)$ for every function symbol $F.$
5. $Y^\alpha$ is an object of the kind of $Y$ for every term $Y$ and every assignment $\alpha.$

*Proof of part 1.* By C8, where $H(Y)$ is the statement of part 1 for $Y$ and the assignment $\alpha$ of part 1.

1. Let $Y$ be any tuple, and suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
2. Suppose that $Y$ is a term, and that the supposition of part 1 is true for $Y.$
3. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1].
4. Case: $Y$ is a letter for objects.
   1. There is a first pair for $Y$ in $\alpha,$ or there is none [definition of *first pair for*].
   2. Case: there is a first pair $(Y, p)$ for $Y$ in $\alpha.$
      1. $Y^\alpha$ is an object of the kind of $Y$ [definition of *assignment*].
   3. Case: there is no first pair for $Y$ in $\alpha.$
      1. $0$ is a number [N1].
      2. $\lambda$ is a symbol [S2].
      3. $\varepsilon$ is a list of every kind [C12, part 1].
      4. $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from 4.3.1, 4.3.2 and 4.3.3].
   4. $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 4.1. Both cases end with this statement: 4.2.1 and 4.3.4].
5. Case: $Y$ is $F :: L$ for some $F$ and $L.$ Take such $F$ and $L.$
   1. $L$ fits the domain of $F$ [Definition 1.1].
   2. Let $Z$ be any component of $L.$
   3. $Z$ is a term [Definition 1.1].
   4. $Z$ is a tuple [Definition 1.1, from above].
   5. Every term that stands in $Z$ stands in $Y$ [definition of *stands in*].
   6. Let $F' :: L'$ be any term that stands in $Z.$
   7. $F' :: L'$ stands in $Y$ [by $\bigwedge$ elimination, from 5.5 and 5.6].
   8. If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, from 5.7].
   9. The supposition of part 1 is true for $Z$ [by $\bigwedge$ introduction, from above, announced in 5.6].
   10. $Z$ is a term, and the supposition of part 1 is true for $Z$ [by $\curlywedge$ introduction, from 5.3 and 5.9].
   11. $Z$ is a component of $Y$ [definition of *component*].
   12. If 5.10 is true, then $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, from the supposition 1, 5.4 and 5.11].
   13. $Z^\alpha$ is an object of the kind of $Z$ [by $\Rightarrow$ elimination, from 5.12 and 5.10].
   14. $Z^\alpha$ is an object of the kind of $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.2].
   15. $L^\alpha$ matches the domain of $F$ [the steps of C17, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 5.1 and 5.14].
   16. If $L^\alpha$ matches the domain of $F,$ then $\hat F(L^\alpha)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, because $Y$ stands in $Y$].
   17. $\hat F(L^\alpha)$ is an object of the kind of the codomain of $F$ [by $\Rightarrow$ elimination, from 5.16 and 5.15].
   18. $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from above].
   19. $Y^\alpha$ is an object of the kind of $Y$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $F$ and $L$ are not free in this statement].
6. $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.4 and 5.19].
7. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
10. $H(Y)$ for every tuple $Y$ [C8, from above]. ∎

*Proof of part 2.* The table in §1.1.5.2 has six rows.

1. $0$ is a number, and $n\texttt{+1}$ is a number for every number $n$ [N1].
2. The twelve symbols without a number are symbols, and for every number $n,$ $\mathsf v_n,$ $\mathsf U_n,$ $\mathsf c_n$ and $\mathsf r_n$ are symbols [S2].
3. $\varepsilon$ is a list of $K$ [C12, part 1].
4. $p :: s$ is a list of $K$ for every $p$ of the kind $K$ and every list $s$ of $K$ [C12, part 2, from right to left].
5. $V(F)$ for every *given* function symbol $F$ [by $\curlywedge$ elimination on 1 and 2, then definition of *matches*, from 3 and 4]. ∎

*Proof of part 3.*

1. Suppose that $V(F')$ for every earlier function symbol $F'$ of $F.$
2. The definition is explicit, or it is by cases or by recursion [Definition 1.3].
3. Case: the definition is explicit.
   1. Let $M$ be any tuple that matches the domain of $F.$
   2. Every function symbol in $X$ is earlier than $F$ [Definition 1.3].
   3. Let $F' :: L'$ be any term that stands in $X.$
   4. $F'$ is earlier than $F$ [by $\bigwedge$ elimination, from 3.2 and 3.3].
   5. $V(F')$ [by $\bigwedge$ elimination, from the supposition 1 and 3.4].
   6. If $L'^\alpha$ matches the domain of $F',$ where $\alpha$ is $[L \mapsto M],$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [definition of $V(F),$ from above].
   7. The supposition of part 1 is true for $X$ and $[L \mapsto M]$ [by $\bigwedge$ introduction, from above, announced in 3.3].
   8. $\hat F(M)$ is an object of the kind of $X$ [part 1, from above].
   9. $\hat F(M)$ is an object of the kind of the codomain of $F$ [Definition 1.3, from above].
   10. $V(F)$ [by $\bigwedge$ introduction, from above, announced in 3.1].
4. Case: the definition is by cases or by recursion. That $F$ is *right for* $q$ means: for every tuple $N$ of objects of the kinds of the other arguments, $\hat F\langle q, N \rangle$ is an object of the kind of the codomain of $F.$
   1. $q$ is a number, a symbol or a list [§1.1.6.3 and §1.1.6.4].
   2. Case: $q$ is a number.
      1. $F$ is right for $0$ [the steps 3.1 to 3.10, with $N$ for $M$ and $\hat F\langle 0, N \rangle$ for $\hat F(M),$ because the equation for $0$ contains no recursive call].
      2. Let $n$ be any number, and suppose that $F$ is right for $n$ (the induction hypothesis).
      3. Let $N$ be any tuple of objects of the kinds of the other arguments, and let $\alpha$ be $(k, n) :: [L \mapsto N].$
      4. Let $F' :: L'$ be any term that stands in $X,$ and suppose that $L'^\alpha$ matches the domain of $F'.$
      5. $F'$ is earlier than $F,$ or $F'$ is $F$ [Definition 1.3].
      6. Case: $F'$ is earlier than $F.$
         1. $V(F')$ [by $\bigwedge$ elimination, from the supposition 1 and the case 4.2.6].
         2. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [definition of $V(F),$ from 4.2.6.1 and the supposition 4.2.4].
      7. Case: $F'$ is $F.$
         1. The recursion argument in $L'$ is the letter $k$ [§1.1.6.4, condition 1].
         2. The value of $k$ under $\alpha$ is $n$ [definition of $Y^\alpha$].
         3. $\hat F'(L'^\alpha)$ is $\hat F\langle n, N' \rangle$ for some $N'$ of the kinds of the other arguments [definition of $\hat F\langle q, N \rangle,$ from 4.2.7.1, 4.2.7.2 and the supposition 4.2.4]. Take such an $N'.$
         4. $\hat F\langle n, N' \rangle$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 4.2.7.3, then $\bigwedge$ elimination, with $N'$ for $N,$ from the supposition 4.2.2].
         5. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlywedge$ elimination on the choice in 4.2.7.3, then equality, from 4.2.7.4 and the case 4.2.7].
         6. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigvee$ elimination, which ends the choice in 4.2.7.3, from above. The letter $N'$ is not free in this statement].
      8. $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlyvee$ elimination on 4.2.5. Both cases end with this statement: 4.2.6.2 and 4.2.7.6].
      9. If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2.4].
      10. The supposition of part 1 is true for $X$ and $\alpha$ [by $\bigwedge$ introduction, from above, announced in 4.2.4].
      11. $\hat F\langle n\texttt{+1}, N \rangle$ is an object of the kind of $X$ [part 1, from above].
      12. $\hat F\langle n\texttt{+1}, N \rangle$ is an object of the kind of the codomain of $F$ [Definition 1.3, from above].
      13. $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, from above, announced in 4.2.3].
      14. If $F$ is right for $n,$ then $F$ is right for $n\texttt{+1}$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 4.2.2].
      15. For every $n,$ if $F$ is right for $n,$ then $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, from above, announced in 4.2.2].
      16. $F$ is right for every number $q$ [N3, from 4.2.1 and 4.2.15].
   3. Case: $q$ is a symbol.
      1. $F$ is right for every symbol $q$ [the steps 3.1 to 3.10, with $N$ for $M$ and $\hat F\langle q, N \rangle$ for $\hat F(M),$ for each form in S2, because no equation contains a recursive call].
   4. Case: $q$ is a list.
      1. $F$ is right for every list $q$ [the steps 4.2.1 to 4.2.16, with $\varepsilon$ for $0,$ $p' :: s'$ for $n\texttt{+1},$ $s'$ for $n,$ $s$ for $k,$ $(p, p') :: ((s, s') :: [L \mapsto N])$ for $\alpha,$ and C14 for N3].
   5. $F$ is right for every $q$ of the kind of the case argument [by $\curlyvee$ elimination on 4.1, twice. All cases end with this statement: 4.2.16, 4.3.1 and 4.4.1].
   6. $V(F)$ [definition of $\hat F\langle q, N \rangle,$ from above].
5. $V(F)$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.10 and 4.6].
6. If $V(F')$ for every earlier function symbol $F'$ of $F,$ then $V(F)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1]. ∎

*Proof of part 4.* By N3, where $H(n)$ is: $V(F)$ for every *given* function symbol, and for those of the first
$n$ function definitions. Definitions that differ only in the kinds (§1.1.6.5) count as one here.

1. *Base.*
   1. $H(0)$ [part 2].
2. *Step.*
   1. Let $n$ be any number, and suppose that $H(n)$ (the induction hypothesis).
   2. $V(F)$ for the function symbol $F$ of the next function definition, if there is one [part 3, from the supposition 2.1].
   3. $H(n\texttt{+1})$ [by $\curlywedge$ elimination on the supposition 2.1, then $\curlywedge$ introduction, from 2.2].
   4. If $H(n),$ then $H(n\texttt{+1})$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   5. For every $n,$ if $H(n),$ then $H(n\texttt{+1})$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $V(F)$ for every function symbol $F$ [N3, from 1.1 and 2.5]. ∎

*Proof of part 5.*

1. $Y^\alpha$ is an object of the kind of $Y$ for every term $Y$ and every assignment $\alpha$ [part 1, from part 4]. ∎

#### 1.1.6.8 True equations

**C19 (true equations).** Let $\alpha$ and $\beta$ be assignments, $Y$ a term, and $\sigma$ a replacement.

1. If $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha$ is $Y^\beta.$
2. If $k$ is a component of a tuple $L$ of letters for objects, then the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$
3. If $\beta$ is $\sigma^\alpha \frown \alpha,$ then $Y[\sigma]^\alpha$ is $Y^\beta.$ Here, $\sigma^\alpha$ is $\sigma$ with $(k, X^\alpha)$ in place of each pair $(k, X).$
4. Every defining equation is *true* (Definition 1.2).
5. Every instance of a true equation is true.

*Proof of part 1.* By C8, where $H(Y)$ is: if $Y$ is a term, then part 1 holds for $Y.$

1. Let $Y$ be any tuple, and suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
2. Suppose that $Y$ is a term, and that $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y.$
3. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1].
4. Case: $Y$ is a letter for objects.
   1. $Y$ stands in $Y$ [definition of *stands in*].
   2. $Y^\alpha$ is $Y^\beta$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, with $Y$ for $k,$ from 4.1].
5. Case: $Y$ is $F :: L$ for some $F$ and $L.$ Take such $F$ and $L.$
   1. Let $Z$ be any component of $L.$
   2. $Z$ is a term [Definition 1.1].
   3. $Z$ is a tuple [Definition 1.1, from above].
   4. Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*].
   5. Let $k$ be any letter that stands in $Z.$
   6. $k$ stands in $Y$ [by $\bigwedge$ elimination, from 5.4 and 5.5].
   7. $k^\alpha$ is $k^\beta$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, from 5.6].
   8. $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, from above, announced in 5.5].
   9. $Z$ is a component of $Y$ [definition of *component*].
   10. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 1, 5.3 and 5.9].
   11. $Z^\alpha$ is $Z^\beta$ [by $\Rightarrow$ elimination, twice, from 5.10, 5.2 and 5.8].
   12. $Z^\alpha$ is $Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.1].
   13. $L^\alpha$ is $L^\beta$ [C10, part 1, from above].
   14. $Y^\alpha$ is $Y^\beta$ [definition of $Y^\alpha,$ from above].
   15. $Y^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $F$ and $L$ are not free in this statement].
6. $Y^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.2 and 5.15].
7. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
10. $H(Y)$ for every tuple $Y$ [C8, from above]. ∎

*Proof of part 2.* By C3, where $H(L)$ is the statement of part 2 for $L$ and every $k.$

1. *Base.*
   1. Let $k$ be any letter for objects, and suppose that $k$ is a component of $\varepsilon.$
   2. $k$ is not a component of $\varepsilon$ [definition of *component*].
   3. $\sharp$ [by $\Rightarrow$ elimination, from 1.2 and the supposition 1.1].
   4. The value of $k$ under $[\varepsilon \mapsto \varepsilon^\alpha]$ is $k^\alpha$ [by $\sharp$ elimination, from above].
   5. If $k$ is a component of $\varepsilon,$ then the value of $k$ under $[\varepsilon \mapsto \varepsilon^\alpha]$ is $k^\alpha$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.1].
   6. $H(\varepsilon)$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *Step.*
   1. Let $j$ be any letter for objects and $L$ any tuple of such letters, and suppose that $H(L)$ (the induction hypothesis).
   2. Let $k$ be any letter for objects, and suppose that $k$ is a component of $j :: L.$
   3. $[j :: L \mapsto (j :: L)^\alpha]$ is $(j, j^\alpha) :: [L \mapsto L^\alpha]$ [definition of $[L \mapsto M]$].
   4. $k$ is $j,$ or $k$ is not $j$ [C7].
   5. Case: $k$ is $j.$
      1. The value of $k$ under $[j :: L \mapsto (j :: L)^\alpha]$ is $k^\alpha$ [definition of $Y^\alpha,$ from 2.3 and the case 2.5].
   6. Case: $k$ is not $j.$
      1. $k$ is a component of $L$ [definition of *component*, from the supposition 2.2 and the case 2.6].
      2. The value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [by $\bigwedge$ elimination, from the supposition 2.1 and 2.6.1].
      3. The value of $k$ under $[j :: L \mapsto (j :: L)^\alpha]$ is its value under $[L \mapsto L^\alpha]$ [definition of $Y^\alpha,$ from 2.3 and the case 2.6].
      4. The value of $k$ under $[j :: L \mapsto (j :: L)^\alpha]$ is $k^\alpha$ [equality, from 2.6.2 and 2.6.3].
   7. The value of $k$ under $[j :: L \mapsto (j :: L)^\alpha]$ is $k^\alpha$ [by $\curlyvee$ elimination on 2.4. Both cases end with this statement: 2.5.1 and 2.6.4].
   8. If $k$ is a component of $j :: L,$ then the value of $k$ under $[j :: L \mapsto (j :: L)^\alpha]$ is $k^\alpha$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.2].
   9. $H(j :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.2].
   10. If $H(L),$ then $H(j :: L)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   11. For every $j$ and $L,$ if $H(L),$ then $H(j :: L)$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. $H(L)$ for every tuple $L$ of letters for objects [C3, from 1.6 and 2.11]. ∎

*Proof of part 3.* By C8, where $H(Y)$ is: if $Y$ is a term, then $Y[\sigma]^\alpha$ is $Y^\beta.$

1. Let $Y$ be any tuple, and suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
2. Suppose that $Y$ is a term.
3. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1].
4. Case: $Y$ is a letter for objects.
   1. There is a first pair for $Y$ in $\sigma,$ or there is none [definition of *first pair for*].
   2. Case: there is a first pair for $Y$ in $\sigma,$ namely $(Y, X)$ for some $X.$ Take such an $X.$
      1. $(Y, X^\alpha)$ is the first pair for $Y$ in $\sigma^\alpha$ [C11, part 3, from the case 4.2].
      2. $(Y, X^\alpha)$ is the first pair for $Y$ in $\beta$ [C11, part 2, from above].
      3. $Y^\beta$ is $X^\alpha$ [definition of $Y^\alpha,$ from above].
      4. $Y[\sigma]$ is $X$ [definition of $Y[\sigma],$ from the case 4.2].
      5. $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 4.2.3 and 4.2.4].
      6. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination, which ends the choice in 4.2, from above. The letter $X$ is not free in this statement].
   3. Case: there is no first pair for $Y$ in $\sigma.$
      1. There is no first pair for $Y$ in $\sigma^\alpha$ [C11, part 3, from the case 4.3].
      2. The first pair for $Y$ in $\beta$ is the one in $\alpha,$ or there is none in both [C11, part 2, from above].
      3. $Y^\beta$ is $Y^\alpha$ [definition of $Y^\alpha,$ from above].
      4. $Y[\sigma]$ is $Y$ [definition of $Y[\sigma],$ from the case 4.3].
      5. $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 4.3.3 and 4.3.4].
   4. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 4.1. Both cases end with this statement: 4.2.6 and 4.3.5].
5. Case: $Y$ is $F :: L$ for some $F$ and $L.$ Take such $F$ and $L.$
   1. Let $Z$ be any component of $L.$
   2. $Z$ is a term [Definition 1.1].
   3. $Z$ is a tuple [Definition 1.1, from above].
   4. $Z$ is a component of $Y$ [definition of *component*].
   5. If $Z$ is a term, then $Z[\sigma]^\alpha$ is $Z^\beta$ [by $\bigwedge$ elimination, from the supposition 1, 5.3 and 5.4].
   6. $Z[\sigma]^\alpha$ is $Z^\beta$ [by $\Rightarrow$ elimination, from 5.5 and 5.2].
   7. $Z[\sigma]^\alpha$ is $Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.1].
   8. $L[\sigma]^\alpha$ is $L^\beta$ [the steps of C10, part 1, with $Z[\sigma]^\alpha$ and $Z^\beta$ for $D(Z)$ and $E(Z),$ and $L[\sigma]^\alpha$ and $L^\beta$ for $\bar D(L)$ and $\bar E(L),$ from above].
   9. $Y[\sigma]^\alpha$ is $\hat F(L[\sigma]^\alpha)$ [definition of $Y[\sigma]$ and of $Y^\alpha$].
   10. $Y^\beta$ is $\hat F(L^\beta)$ [definition of $Y^\alpha$].
   11. $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 5.8, 5.9 and 5.10].
   12. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $F$ and $L$ are not free in this statement].
6. $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.4 and 5.12].
7. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
10. $H(Y)$ for every tuple $Y$ [C8, from above]. ∎

*Proof of part 4.* Let $Y = X$ be the defining equation, and $L$ the tuple of the letters that are arguments in
$Y.$ In a definition by cases or by recursion, $L$ is $L_1 \frown L_2.$

1. Let $\alpha$ be any assignment.
2. The equation belongs to an explicit definition, or to a definition by cases or by recursion [Definition 1.3].
3. Case: it belongs to an explicit definition.
   1. $Y^\alpha$ is $\hat F(L^\alpha)$ [definition of $Y^\alpha$], so $Y^\alpha$ is the value of $X$ under $[L \mapsto L^\alpha]$ [definition of the values of $F$].
   2. Every letter that stands in $X$ is a component of $L$ [Definition 1.3].
   3. For every letter $k$ that stands in $X,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [part 2, from above].
   4. The value of $X$ under $[L \mapsto L^\alpha]$ is $X^\alpha$ [part 1, from above].
   5. $Y^\alpha$ is $X^\alpha$ [equality, from 3.1 and 3.4].
4. Case: it belongs to a definition by cases or by recursion. The arguments in $Y$ are $L_1 \frown (Z :: L_2),$ as above. $L'$ is the tuple of the letters in $Z,$ namely $\varepsilon,$ $(k)$ or $(p, s).$
   1. $(L_1 \frown (Z :: L_2))^\alpha$ is $L_1^\alpha \frown (Z^\alpha :: L_2^\alpha)$ [C11, part 4].
   2. $L^\alpha$ is $L_1^\alpha \frown L_2^\alpha$ [C11, part 4].
   3. $Y^\alpha$ is $\hat F\langle Z^\alpha, L^\alpha \rangle$ [definition of $Y^\alpha$ and of $\hat F\langle q, N \rangle,$ from 4.1 and 4.2].
   4. $Z^\alpha$ has the form of the row for this equation in the table above [definition of $Y^\alpha,$ from the table in §1.1.5.2].
   5. The parts of $Z^\alpha$ are the values under $\alpha$ of the letters in $L'$ [definition of $Y^\alpha,$ from the table in §1.1.5.2].
   6. $Y^\alpha$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [definition of $\hat F\langle q, N \rangle,$ from 4.3, 4.4 and 4.5].
   7. Every letter that stands in $X$ is a component of $L'$ or of $L$ [Definition 1.3].
   8. Every letter that stands in $X$ is a component of $L' \frown L$ [C11, part 1, from right to left, from above].
   9. For every letter $k$ that stands in $X,$ the value of $k$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $k^\alpha$ [part 2, from above].
   10. The value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $X^\alpha$ [part 1, from above].
   11. $Y^\alpha$ is $X^\alpha$ [equality, from 4.6 and 4.10].
5. $Y^\alpha$ is $X^\alpha$ [by $\curlyvee$ elimination on 2. Both cases end with this statement: 3.5 and 4.11].
6. $Y^\alpha$ is $X^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 1].
7. $Y = X$ is true [Definition 1.2, from above]. ∎

*Proof of part 5.*

1. Let $X = Y$ be any equation, and $\sigma$ any replacement. Suppose that $X = Y$ is true.
2. Let $\alpha$ be any assignment, and let $\beta$ be $\sigma^\alpha \frown \alpha.$
3. Let $(k, Z)$ be any pair in $\sigma.$
4. $Z$ is a term of the kind of $k$ [definition of *replacement*].
5. $Z^\alpha$ is an object of the kind of $k$ [C18, part 5, from above].
6. This holds for every pair $(k, Z)$ in $\sigma$ [by $\bigwedge$ introduction, from above, announced in 3].
7. $\beta$ is an assignment [C11, part 1, from left to right, from above].
8. $X[\sigma]^\alpha$ is $X^\beta$ [part 3].
9. $Y[\sigma]^\alpha$ is $Y^\beta$ [part 3].
10. $X^\beta$ is $Y^\beta$ [Definition 1.2, from the supposition 1 and 7].
11. $X[\sigma]^\alpha$ is $Y[\sigma]^\alpha$ [equality, from 8, 9 and 10].
12. $X[\sigma]^\alpha$ is $Y[\sigma]^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, from above, announced in 2].
13. $X[\sigma] = Y[\sigma]$ is true [Definition 1.2, from above].
14. If $X = Y$ is true, then $X[\sigma] = Y[\sigma]$ is true [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
15. This holds for every equation $X = Y$ and every replacement $\sigma$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

### 1.1.7 Statements

This subsection has eight parts: *The forms of statements* (§1.1.7.1), *Abbreviations* (§1.1.7.2), *Omitting
parentheses* (§1.1.7.3), *Free letters* (§1.1.7.4), *Substitution* (§1.1.7.5), *Facts about substitution*
(§1.1.7.6), *Properties* (§1.1.7.7), and *Schemas* (§1.1.7.8).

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

This is a definition by recursion on components [C9]. The mark $\sharp$ is the only component of the last tuple. We
write $\sharp$ for the mark and for the statement. The other six forms have two *parts*, which are the second and
the third component of the tuple.

**C20 (statements can be read in only one way).** Each statement has only one of the seven forms. If it is not
$\sharp,$ then its two parts are determined.

*Proof.* In $(\sharp)$ and in step 1.3, $\sharp$ is the mark. In step 1.6, $\sharp$ is what this step says (§1.1.1.2).

1. *Absurdity and the other forms.*
   1. Let $\varphi$ be any mark, and let $X$ and $Y$ be anything.
   2. Suppose that $(\sharp)$ is $(\varphi, X, Y).$
   3. $\sharp$ is $\varphi,$ and $\varepsilon$ is $(X, Y)$ [C6, part 1, from left to right, from the supposition 1.2, because $(\sharp)$ is $\sharp :: \varepsilon,$ and $(\varphi, X, Y)$ is $\varphi :: (X, Y)$].
   4. $\varepsilon$ is $(X, Y)$ [by $\curlywedge$ elimination, from above].
   5. $(X, Y)$ is not $\varepsilon$ [C5], so $\varepsilon$ is not $(X, Y)$ [equality].
   6. $\sharp$ [by $\Rightarrow$ elimination, from 1.5 and 1.4].
   7. $(\sharp)$ is not $(\varphi, X, Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1.2].
   8. This holds for all $\varphi,$ $X$ and $Y$ [by $\bigwedge$ introduction, from above, announced in 1.1].
2. *The forms with two parts.*
   1. Let $P$ be any statement, and suppose that $P$ is $(\varphi, X, Y),$ and also $(\varphi', X', Y'),$ by Definition 1.4.
   2. $(\varphi, X, Y)$ is $(\varphi', X', Y')$ [by $\curlywedge$ elimination on the supposition 2.1, then equality].
   3. $\varphi$ is $\varphi',$ $X$ is $X',$ and $Y$ is $Y'$ [C6, part 3, from above].
   4. The marks $=,$ $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee$ are different [S1].
   5. $P$ has only one of the six forms with two parts [by $\curlywedge$ elimination on 2.3, then Definition 1.4, from 2.4].
   6. $P$ has only one of these six forms, and its two parts are determined [by $\curlywedge$ elimination on 2.3, then $\curlywedge$ introduction, from 2.5].
   7. If the supposition 2.1 is true, then 2.6 holds [by $\Rightarrow$ introduction, from above, which discharges the supposition 2.1].
   8. This holds for every statement $P$ [by $\bigwedge$ introduction, from above, announced in 2.1].
3. Each statement has only one of the seven forms, and if it is not $\sharp,$ then its two parts are determined [by $\curlywedge$ introduction, from 1.8 and 2.8]. ∎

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
components [C9]:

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

#### 1.1.7.5 Substitution

**Definition 1.5 (substitution).** Let $\sigma$ be a replacement (§1.1.5.6). The statement $P[\sigma]$ is
defined by recursion on components [C9]. It depends on the form of $P$:

- *An equation* $X = Y.$ $P[\sigma]$ is $X[\sigma] = Y[\sigma].$
- *A conjunction, a disjunction or an implication.* $\sigma$ is carried out in both of the statements of which $P$ is built.
- $\bigwedge j\ Q.$ $P[\sigma]$ is $\bigwedge i\ Q[(j, i) :: \sigma].$ The pair $(j, i)$ stands first. So $j$ is replaced by $i$ in $Q,$ even if $\sigma$ has a pair for $j$ too. The letter $i$ is chosen so that no letter in a term that is put in becomes bound. These terms are $k[\sigma]$ for the letters $k$ that are free in $P$:
  - If $j$ stands in none of these terms, then $i$ is $j.$
  - Otherwise, $i$ is $j$ with another index. It is the smallest index for which $i$ stands neither in $Q$ nor in any of these terms, and is found by trying $0,$ $1,$ $2,$ and so on. There is such an index, because only finitely many letters stand in $Q$ and in these terms.
- $\bigvee j\ Q.$ The same holds with $\bigvee$ for $\bigwedge.$
- $\sharp.$ $P[\sigma]$ is $\sharp.$

$P[X/k]$ and $P[X/j, Y/k]$ are written as for terms. $P[X/k]$ is called the result of the ***substitution*** of $X$
for $k$ in $P.$

The notation $[X/k]$ applies only to the statement directly before it. So $\bigwedge j\ Q[X/k]$ is
$\bigwedge j\ (Q[X/k]).$ If several substitutions follow each other, they are carried out from left to right. If
$P$ is written with an abbreviation, the substitution is carried out in the statement for which it stands.

**Example.** Let $P$ be the statement $\bigvee j\ j = k\texttt{+1}.$ Then $P[j/k]$ is the statement
$\bigvee j'\ j' = j\texttt{+1}.$ It is not $\bigvee j\ j = j\texttt{+1},$ which is false.

**C21 (substitution in a statement).** If $P$ is a statement, and $\sigma$ is a replacement, then $P[\sigma]$ is a statement.

*Proof.* By C8, where $H(P)$ is: if $P$ is a statement, then $P[\sigma]$ is a statement for every replacement
$\sigma.$

1. Let $P$ be any tuple, and suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
2. Let $\sigma$ be any replacement, and suppose that $P$ is a statement.
3. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q,$ or $P$ is $\sharp$ [Definition 1.4].
4. Case: $P$ is $X = Y$ for some terms $X$ and $Y$ of the same kind. Take such $X$ and $Y.$
   1. $X[\sigma]$ is a term of the same kind as $X$ [C17, part 2].
   2. $Y[\sigma]$ is a term of the same kind as $Y$ [C17, part 2].
   3. $X[\sigma]$ and $Y[\sigma]$ have the same kind [by $\curlywedge$ elimination on the choice in 4, then equality, from 4.1 and 4.2].
   4. $X[\sigma] = Y[\sigma]$ is a statement [Definition 1.4, from 4.1, 4.2 and 4.3].
   5. $P[\sigma]$ is a statement [Definition 1.5, from above].
   6. $P[\sigma]$ is a statement [by $\bigvee$ elimination, twice, which ends the choice in 4, from above. The letters $X$ and $Y$ are not free in this statement].
5. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$ Take such $Q$ and $R.$
   1. $Q$ is a component of $P$ [definition of *component*, from the choice in 5].
   2. $Q$ is a tuple [Definition 1.4].
   3. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 5.1 and 5.2].
   4. $Q[\tau]$ is a statement for every replacement $\tau$ [by $\curlywedge$ elimination on the choice in 5, then $\Rightarrow$ elimination, from 5.3].
   5. $Q[\sigma]$ is a statement [by $\bigwedge$ elimination, with $\sigma$ for $\tau,$ from above].
   6. $R[\sigma]$ is a statement [the steps 5.1 to 5.5, with $R$ for $Q$].
   7. The conjunction of $Q[\sigma]$ and $R[\sigma]$ is a statement [Definition 1.4, from 5.5 and 5.6].
   8. The disjunction of $Q[\sigma]$ and $R[\sigma]$ is a statement [Definition 1.4, from 5.5 and 5.6].
   9. The implication of $Q[\sigma]$ and $R[\sigma]$ is a statement [Definition 1.4, from 5.5 and 5.6].
   10. $P[\sigma]$ is a statement [Definition 1.5, from 5.7, 5.8 and 5.9].
   11. $P[\sigma]$ is a statement [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $Q$ and $R$ are not free in this statement].
6. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$ Take such $j$ and $Q.$
   1. The letter $i$ of Definition 1.5 has the kind of $j$ [Definition 1.5].
   2. $(j, i) :: \sigma$ is a replacement [definition of *replacement*, from above].
   3. $Q$ is a component of $P$ [definition of *component*, from the choice in 6].
   4. $Q$ is a tuple [Definition 1.4].
   5. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 6.3 and 6.4].
   6. $Q[\tau]$ is a statement for every replacement $\tau$ [by $\curlywedge$ elimination on the choice in 6, then $\Rightarrow$ elimination, from 6.5].
   7. $Q[(j, i) :: \sigma]$ is a statement [by $\bigwedge$ elimination, with $(j, i) :: \sigma$ for $\tau,$ from 6.6 and 6.2].
   8. $\bigwedge i\ Q[(j, i) :: \sigma]$ is a statement [Definition 1.4, from above].
   9. $\bigvee i\ Q[(j, i) :: \sigma]$ is a statement [Definition 1.4, from 6.7].
   10. $P[\sigma]$ is a statement [Definition 1.5, from 6.8 and 6.9].
   11. $P[\sigma]$ is a statement [by $\bigvee$ elimination, twice, which ends the choice in 6, from above. The letters $j$ and $Q$ are not free in this statement].
7. Case: $P$ is $\sharp.$
   1. $P[\sigma]$ is $\sharp$ [Definition 1.5, from the case 7].
   2. $P[\sigma]$ is a statement [Definition 1.4, from above].
8. $P[\sigma]$ is a statement [by $\curlyvee$ elimination on 3, three times. All cases end with this statement: 4.6, 5.11, 6.11 and 7.2].
9. If $P$ is a statement, then $P[\sigma]$ is a statement [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $H(P)$ [by $\bigwedge$ introduction, from above, announced in 2].
11. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
12. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
13. $H(P)$ for every tuple $P$ [C8, from above]. ∎

#### 1.1.7.6 Facts about substitution

**C22 (only the free letters matter).** Let $\sigma$ and $\tau$ be replacements, $Y$ a term, and $P$ a
statement.

1. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma]$ is $Y[\tau].$
2. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma]$ is $P[\tau].$
3. $Y[\varepsilon]$ is $Y,$ and $P[\varepsilon]$ is $P.$
4. If $k$ is not free in $P,$ then $P[X/k]$ is $P.$

*Proof of part 1.* By C8, where $H(Y)$ is: if $Y$ is a term, then part 1 holds for $Y.$

1. Let $Y$ be any tuple, and suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
2. Suppose that $Y$ is a term, and that $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y.$
3. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1].
4. Case: $Y$ is a letter for objects.
   1. $Y$ stands in $Y$ [definition of *stands in*].
   2. $Y[\sigma]$ is $Y[\tau]$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, with $Y$ for $k,$ from 4.1].
5. Case: $Y$ is $F :: L$ for some $F$ and $L.$ Take such $F$ and $L.$
   1. Let $Z$ be any component of $L.$
   2. $Z$ is a term [Definition 1.1].
   3. $Z$ is a tuple [Definition 1.1, from above].
   4. Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*].
   5. Let $k$ be any letter that stands in $Z.$
   6. $k$ stands in $Y$ [by $\bigwedge$ elimination, from 5.4 and 5.5].
   7. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, from 5.6].
   8. $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, from above, announced in 5.5].
   9. $Z$ is a component of $Y$ [definition of *component*].
   10. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 1, 5.3 and 5.9].
   11. $Z[\sigma]$ is $Z[\tau]$ [by $\Rightarrow$ elimination, twice, from 5.10, 5.2 and 5.8].
   12. $Z[\sigma]$ is $Z[\tau]$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.1].
   13. $L[\sigma]$ is $L[\tau]$ [C10, part 1, from above].
   14. $Y[\sigma]$ is $Y[\tau]$ [definition of $Y[\sigma],$ from above].
   15. $Y[\sigma]$ is $Y[\tau]$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $F$ and $L$ are not free in this statement].
6. $Y[\sigma]$ is $Y[\tau]$ [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.2 and 5.15].
7. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
10. $H(Y)$ for every tuple $Y$ [C8, from above]. ∎

*Proof of part 2.* By C8, where $H(P)$ is: if $P$ is a statement, then part 2 holds for $P$ and all $\sigma$ and
$\tau.$

1. Let $P$ be any tuple, and suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
2. Let $\sigma$ and $\tau$ be any replacements. Suppose that $P$ is a statement, and that $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P.$
3. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q,$ or $P$ is $\sharp$ [Definition 1.4].
4. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$ Take such $X$ and $Y.$
   1. Every letter that stands in $X$ is free in $P$ [definition of *free in*].
   2. Let $k$ be any letter that stands in $X.$
   3. $k$ is free in $P$ [by $\bigwedge$ elimination, from 4.1 and 4.2].
   4. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, from 4.3].
   5. $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, from above, announced in 4.2].
   6. $X[\sigma]$ is $X[\tau]$ [part 1, from above].
   7. $Y[\sigma]$ is $Y[\tau]$ [the steps 4.1 to 4.6, with $Y$ for $X$].
   8. $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from 4.6 and 4.7].
   9. $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination, twice, which ends the choice in 4, from above. The letters $X$ and $Y$ are not free in this statement].
5. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$ Take such $Q$ and $R.$
   1. Every letter that is free in $Q$ is free in $P$ [definition of *free in*].
   2. Let $k$ be any letter that is free in $Q.$
   3. $k$ is free in $P$ [by $\bigwedge$ elimination, from 5.1 and 5.2].
   4. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, from 5.3].
   5. $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, from above, announced in 5.2].
   6. $Q$ is a component of $P$ [definition of *component*, from the choice in 5].
   7. $Q$ is a tuple [Definition 1.4].
   8. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 5.6 and 5.7].
   9. Part 2 holds for $Q$ and all replacements [by $\curlywedge$ elimination on the choice in 5, then $\Rightarrow$ elimination, from 5.8].
   10. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q,$ then $Q[\sigma]$ is $Q[\tau]$ [by $\bigwedge$ elimination, from above].
   11. $Q[\sigma]$ is $Q[\tau]$ [by $\Rightarrow$ elimination, from 5.10 and 5.5].
   12. $R[\sigma]$ is $R[\tau]$ [the steps 5.1 to 5.11, with $R$ for $Q$].
   13. $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from 5.11 and 5.12].
   14. $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $Q$ and $R$ are not free in this statement].
6. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$ Take such $j$ and $Q.$
   1. The letter $i$ is the same for $\sigma$ and for $\tau$ [by $\curlywedge$ elimination on the supposition 2, then Definition 1.5].
   2. Let $k$ be any letter, and suppose that $k$ is free in $Q.$
   3. $k$ is $j,$ or $k$ is not $j$ [C7].
   4. Case: $k$ is $j.$
      1. $k[(j, i) :: \sigma]$ is $i$ [definition of $Y[\sigma],$ from the case 6.4].
      2. $k[(j, i) :: \tau]$ is $i$ [definition of $Y[\sigma],$ from the case 6.4].
      3. $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [equality, from 6.4.1 and 6.4.2].
   5. Case: $k$ is not $j.$
      1. $k$ is free in $P$ [definition of *free in*, from the supposition 6.2 and the case 6.5].
      2. $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 2, then $\bigwedge$ elimination, from 6.5.1].
      3. $k[(j, i) :: \sigma]$ is $k[\sigma]$ [definition of $Y[\sigma],$ from the case 6.5].
      4. $k[(j, i) :: \tau]$ is $k[\tau]$ [definition of $Y[\sigma],$ from the case 6.5].
      5. $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [equality, from 6.5.2, 6.5.3 and 6.5.4].
   6. $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [by $\curlyvee$ elimination on 6.3. Both cases end with this statement: 6.4.3 and 6.5.5].
   7. If $k$ is free in $Q,$ then $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 6.2].
   8. This holds for every letter $k$ [by $\bigwedge$ introduction, from above, announced in 6.2].
   9. $Q$ is a component of $P$ [definition of *component*, from the choice in 6].
   10. $Q$ is a tuple [Definition 1.4].
   11. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 6.9 and 6.10].
   12. Part 2 holds for $Q$ and all replacements [by $\curlywedge$ elimination on the choice in 6, then $\Rightarrow$ elimination, from 6.11].
   13. If $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q,$ then $Q[(j, i) :: \sigma]$ is $Q[(j, i) :: \tau]$ [by $\bigwedge$ elimination, with $(j, i) :: \sigma$ for $\sigma$ and $(j, i) :: \tau$ for $\tau,$ from above, because $i$ has the kind of $j$ by Definition 1.5].
   14. $Q[(j, i) :: \sigma]$ is $Q[(j, i) :: \tau]$ [by $\Rightarrow$ elimination, from 6.13 and 6.8].
   15. $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from 6.1 and 6.14].
   16. $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination, twice, which ends the choice in 6, from above. The letters $j$ and $Q$ are not free in this statement].
7. Case: $P$ is $\sharp.$
   1. $P[\sigma]$ is $\sharp$ [Definition 1.5, from the case 7].
   2. $P[\tau]$ is $\sharp$ [Definition 1.5, from the case 7].
   3. $P[\sigma]$ is $P[\tau]$ [equality, from 7.1 and 7.2].
8. $P[\sigma]$ is $P[\tau]$ [by $\curlyvee$ elimination on 3, three times. All cases end with this statement: 4.9, 5.14, 6.16 and 7.3].
9. If the supposition 2 is true, then $P[\sigma]$ is $P[\tau]$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. $H(P)$ [by $\bigwedge$ introduction, from above, announced in 2].
11. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
12. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
13. $H(P)$ for every tuple $P$ [C8, from above]. ∎

*Proof of part 3, for terms.* The steps are those of part 1, with $\varepsilon$ for $\sigma,$ with $Y,$ $Z$ and
$L$ for $Y[\tau],$ $Z[\tau]$ and $L[\tau],$ and with $k$ for $k[\tau].$ In step 5.13, C10, part 2, is used
instead of part 1. The second half of the supposition 2 is not needed, because $k[\varepsilon]$ is $k$
[definition of $Y[\sigma]$]. ∎

*Proof of part 3, for statements.* By C8, where $H(P)$ is: if $P$ is a statement, then $P[\varepsilon]$ is $P.$

1. Let $P$ be any tuple, and suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
2. Suppose that $P$ is a statement.
3. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q,$ or $P$ is $\sharp$ [Definition 1.4].
4. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$ Take such $X$ and $Y.$
   1. $X[\varepsilon]$ is $X$ [part 3, for terms].
   2. $Y[\varepsilon]$ is $Y$ [part 3, for terms].
   3. $P[\varepsilon]$ is $P$ [Definition 1.5, from 4.1 and 4.2].
   4. $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination, twice, which ends the choice in 4, from above. The letters $X$ and $Y$ are not free in this statement].
5. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$ Take such $Q$ and $R.$
   1. $Q$ is a component of $P$ [definition of *component*, from the choice in 5].
   2. $Q$ is a tuple [Definition 1.4].
   3. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 5.1 and 5.2].
   4. $Q[\varepsilon]$ is $Q$ [by $\curlywedge$ elimination on the choice in 5, then $\Rightarrow$ elimination, from 5.3].
   5. $R[\varepsilon]$ is $R$ [the steps 5.1 to 5.4, with $R$ for $Q$].
   6. $P[\varepsilon]$ is $P$ [Definition 1.5, from 5.4 and 5.5].
   7. $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $Q$ and $R$ are not free in this statement].
6. Case: $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$ Take such $j$ and $Q.$
   1. $k[\varepsilon]$ is $k$ for every letter $k$ [definition of $Y[\sigma]$].
   2. $j$ is not free in $P$ [definition of *free in*].
   3. $j$ stands in none of the terms $k[\varepsilon]$ for the letters $k$ that are free in $P$ [definition of *stands in*, from 6.1 and 6.2].
   4. The letter $i$ is $j$ [Definition 1.5, from above].
   5. $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ for every letter $k$ [definition of $Y[\sigma]$].
   6. $Q[(j, j) :: \varepsilon]$ is $Q[\varepsilon]$ [part 2, from above].
   7. $Q$ is a component of $P$ [definition of *component*, from the choice in 6].
   8. $Q$ is a tuple [Definition 1.4].
   9. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 6.7 and 6.8].
   10. $Q[\varepsilon]$ is $Q$ [by $\curlywedge$ elimination on the choice in 6, then $\Rightarrow$ elimination, from 6.9].
   11. $P[\varepsilon]$ is $P$ [Definition 1.5, from 6.4, 6.6 and 6.10].
   12. $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination, twice, which ends the choice in 6, from above. The letters $j$ and $Q$ are not free in this statement].
7. Case: $P$ is $\sharp.$
   1. $P[\varepsilon]$ is $\sharp$ [Definition 1.5, from the case 7].
   2. $P[\varepsilon]$ is $P$ [equality, from 7.1 and the case 7].
8. $P[\varepsilon]$ is $P$ [by $\curlyvee$ elimination on 3, three times. All cases end with this statement: 4.4, 5.7, 6.12 and 7.2].
9. $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
11. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
12. $H(P)$ for every tuple $P$ [C8, from above]. ∎

*Proof of part 4.*

1. Let $P$ be any statement, $k$ any letter for objects, and $X$ any term of the same kind.
2. Suppose that $k$ is not free in $P.$
3. $j[X/k]$ is $j[\varepsilon]$ for every letter $j$ that is free in $P$ [definition of $Y[\sigma],$ because $j$ is not $k$ by the supposition 2].
4. $P[X/k]$ is $P[\varepsilon]$ [part 2, from above].
5. $P[\varepsilon]$ is $P$ [part 3, for statements].
6. $P[X/k]$ is $P$ [equality, from 4 and 5].
7. If $k$ is not free in $P,$ then $P[X/k]$ is $P$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. This holds for all $P,$ $k$ and $X$ [by $\bigwedge$ introduction, from above, announced in 1]. ∎

**C23 (exchanging a letter and back).** Let $j$ and $k$ be different letters for objects of the same kind.

1. If $j$ does not stand in the term $Y,$ then $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y.$
2. If $j$ does not stand in the statement $P,$ then $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j]$ is $P.$

*Proof of part 1.* By C8, where $H(Y)$ is: if $Y$ is a term, then part 1 holds for $Y.$ "The assertion" means:
$k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y.$

1. Let $Y$ be any tuple, and suppose that $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
2. Suppose that $Y$ is a term, and that $j$ does not stand in $Y.$
3. $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1].
4. Case: $Y$ is a letter for objects.
   1. $Y$ is $k,$ or $Y$ is not $k$ [C7].
   2. Case: $Y$ is $k.$
      1. $Y[j/k]$ is $j$ [definition of $Y[\sigma],$ from the case 4.2].
      2. $j[k/j]$ is $k$ [definition of $Y[\sigma]$].
      3. $k$ does not stand in $j$ [definition of *stands in*, because $j$ and $k$ are different].
      4. $k$ does not stand in $Y[j/k]$ [equality, from 4.2.1 and 4.2.3].
      5. $Y[j/k][k/j]$ is $Y$ [equality, from 4.2.1, 4.2.2 and the case 4.2].
      6. The assertion [by $\curlywedge$ introduction, from 4.2.4 and 4.2.5].
   3. Case: $Y$ is not $k.$
      1. $Y$ is not $j$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
      2. $Y[j/k]$ is $Y$ [definition of $Y[\sigma],$ from the case 4.3].
      3. $Y[k/j]$ is $Y$ [definition of $Y[\sigma],$ from 4.3.1].
      4. $k$ does not stand in $Y$ [definition of *stands in*, from the case 4.3].
      5. $k$ does not stand in $Y[j/k]$ [equality, from 4.3.2 and 4.3.4].
      6. $Y[j/k][k/j]$ is $Y$ [equality, from 4.3.2 and 4.3.3].
      7. The assertion [by $\curlywedge$ introduction, from 4.3.5 and 4.3.6].
   4. The assertion [by $\curlyvee$ elimination on 4.1. Both cases end with this statement: 4.2.6 and 4.3.7].
5. Case: $Y$ is $F :: L$ for some $F$ and $L.$ Take such $F$ and $L.$
   1. Let $Z$ be any component of $L.$
   2. $Z$ is a term [Definition 1.1].
   3. $Z$ is a tuple [Definition 1.1, from above].
   4. $j$ does not stand in $Z$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
   5. $Z$ is a component of $Y$ [definition of *component*].
   6. $H(Z)$ [by $\bigwedge$ elimination, from the supposition 1, 5.3 and 5.5].
   7. $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\Rightarrow$ elimination, twice, from 5.6, 5.2 and 5.4].
   8. This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.1].
   9. Let $Z$ be any component of $L.$
   10. $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\bigwedge$ elimination, from 5.8 and 5.9].
   11. $Z[j/k][k/j]$ is $Z$ [by $\curlywedge$ elimination, from above].
   12. $Z[j/k][k/j]$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, from above, announced in 5.9].
   13. $L[j/k][k/j]$ is $L$ [C10, part 3, from above].
   14. Every component of $L[j/k]$ is $Z[j/k]$ for some component $Z$ of $L$ [C10, part 4].
   15. Let $W$ be any component of $L[j/k].$
   16. $W$ is $Z[j/k]$ for some component $Z$ of $L$ [by $\bigwedge$ elimination, from 5.14 and 5.15]. Take such a $Z.$
   17. $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\curlywedge$ elimination on the choice in 5.16, then $\bigwedge$ elimination, from 5.8].
   18. $k$ does not stand in $W$ [by $\curlywedge$ elimination on the choice in 5.16 and on 5.17, then equality].
   19. $k$ does not stand in $W$ [by $\bigvee$ elimination, which ends the choice in 5.16, from above. The letter $Z$ is not free in this statement].
   20. This holds for every component $W$ of $L[j/k]$ [by $\bigwedge$ introduction, from above, announced in 5.15].
   21. $k$ does not stand in $Y[j/k]$ [definition of *stands in*, from above].
   22. $Y[j/k][k/j]$ is $Y$ [definition of $Y[\sigma],$ from 5.13].
   23. The assertion [by $\curlywedge$ introduction, from 5.21 and 5.22].
   24. The assertion [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $F$ and $L$ are not free in this statement].
6. The assertion [by $\curlyvee$ elimination on 3. Both cases end with this statement: 4.4 and 5.24].
7. $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
8. If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
9. This holds for every tuple $Y$ [by $\bigwedge$ introduction, from above, announced in 1].
10. $H(Y)$ for every tuple $Y$ [C8, from above]. ∎

*Proof of part 2.* By C8, where $H(P)$ is: if $P$ is a statement, then part 2 holds for $P.$ "The assertion"
means: $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j]$ is $P.$

1. Let $P$ be any tuple, and suppose that $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
2. Suppose that $P$ is a statement, and that $j$ does not stand in $P.$
3. $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q,$ or $P$ is $\sharp$ [Definition 1.4].
4. Case: $P$ is $X = Y$ for some terms $X$ and $Y.$ Take such $X$ and $Y.$
   1. $j$ does not stand in $X$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
   2. $j$ does not stand in $Y$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
   3. $k$ does not stand in $X[j/k],$ and $X[j/k][k/j]$ is $X$ [part 1, from 4.1].
   4. $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y$ [part 1, from 4.2].
   5. $j$ is not free in $P$ [definition of *free in*, from 4.1 and 4.2].
   6. $k$ is not free in $P[j/k]$ [by $\curlywedge$ elimination on 4.3 and on 4.4, then definition of *free in*].
   7. $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 4.3 and on 4.4, then Definition 1.5, twice].
   8. The assertion [by $\curlywedge$ introduction, from 4.5, 4.6 and 4.7].
   9. The assertion [by $\bigvee$ elimination, twice, which ends the choice in 4, from above. The letters $X$ and $Y$ are not free in this statement].
5. Case: $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$ Take such $Q$ and $R.$
   1. $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
   2. $Q$ is a component of $P$ [definition of *component*, from the choice in 5].
   3. $Q$ is a tuple [Definition 1.4].
   4. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 5.2 and 5.3].
   5. $j$ is not free in $Q,$ $k$ is not free in $Q[j/k],$ and $Q[j/k][k/j]$ is $Q$ [by $\curlywedge$ elimination on the choice in 5, then $\Rightarrow$ elimination, twice, from 5.4 and 5.1].
   6. $j$ is not free in $R,$ $k$ is not free in $R[j/k],$ and $R[j/k][k/j]$ is $R$ [the steps 5.1 to 5.5, with $R$ for $Q$].
   7. $j$ is not free in $P$ [by $\curlywedge$ elimination on 5.5 and on 5.6, then definition of *free in*].
   8. $k$ is not free in $P[j/k]$ [by $\curlywedge$ elimination on 5.5 and on 5.6, then definition of *free in*].
   9. $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 5.5 and on 5.6, then Definition 1.5, twice].
   10. The assertion [by $\curlywedge$ introduction, from 5.7, 5.8 and 5.9].
   11. The assertion [by $\bigvee$ elimination, twice, which ends the choice in 5, from above. The letters $Q$ and $R$ are not free in this statement].
6. Case: $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q$ for some letter $i$ and some statement $Q.$ Take such $i$ and $Q.$ The steps are written for $\bigwedge.$ For $\bigvee,$ put $\bigvee$ for $\bigwedge.$
   1. $i$ is not $j$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
   2. $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the supposition 2, then definition of *stands in*].
   3. $Q$ is a component of $P$ [definition of *component*, from the choice in 6].
   4. $Q$ is a tuple [Definition 1.4].
   5. $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 1, 6.3 and 6.4].
   6. $j$ is not free in $Q,$ $k$ is not free in $Q[j/k],$ and $Q[j/k][k/j]$ is $Q$ [by $\curlywedge$ elimination on the choice in 6, then $\Rightarrow$ elimination, twice, from 6.5 and 6.2].
   7. $j$ is not free in $P$ [by $\curlywedge$ elimination on 6.6, then definition of *free in*].
   8. $i$ is $k,$ or $i$ is not $k$ [C7].
   9. Case: $i$ is $k.$
      1. $k$ is not free in $P$ [definition of *free in*, from the case 6.9].
      2. $P[j/k]$ is $P$ [C22, part 4, from above].
      3. $P[k/j]$ is $P$ [C22, part 4, from 6.7].
      4. $k$ is not free in $P[j/k]$ [equality, from 6.9.1 and 6.9.2].
      5. $P[j/k][k/j]$ is $P$ [equality, from 6.9.2 and 6.9.3].
      6. The assertion [by $\curlywedge$ introduction, from 6.7, 6.9.4 and 6.9.5].
   10. Case: $i$ is not $k.$
      1. For every letter $l$ that is free in $P,$ $l[j/k]$ is $j$ or $l$ [definition of $Y[\sigma]$].
      2. $i$ stands in none of the terms $l[j/k]$ for the letters $l$ that are free in $P$ [definition of *stands in*, from 6.1 and 6.10.1, because $i$ is not free in $P$].
      3. $P[j/k]$ is $\bigwedge i\ Q[i/i, j/k]$ [Definition 1.5, from above].
      4. $l[i/i, j/k]$ is $l[j/k]$ for every letter $l$ [definition of $Y[\sigma],$ from the case 6.10].
      5. $Q[i/i, j/k]$ is $Q[j/k]$ [C22, part 2, from above].
      6. $P[j/k]$ is $\bigwedge i\ Q[j/k]$ [equality, from 6.10.3 and 6.10.5].
      7. $k$ is not free in $P[j/k]$ [by $\curlywedge$ elimination on 6.6, then definition of *free in*, from 6.10.6].
      8. For every letter $l$ that is free in $P[j/k],$ $l[k/j]$ is $k$ or $l$ [definition of $Y[\sigma]$].
      9. $i$ is not free in $P[j/k]$ [definition of *free in*, from 6.10.6].
      10. $i$ stands in none of the terms $l[k/j]$ for the letters $l$ that are free in $P[j/k]$ [definition of *stands in*, from the case 6.10, 6.10.8 and 6.10.9].
      11. $P[j/k][k/j]$ is $\bigwedge i\ Q[j/k][i/i, k/j]$ [Definition 1.5, from 6.10.6 and 6.10.10].
      12. $l[i/i, k/j]$ is $l[k/j]$ for every letter $l$ [definition of $Y[\sigma],$ from 6.1].
      13. $Q[j/k][i/i, k/j]$ is $Q[j/k][k/j]$ [C22, part 2, from above].
      14. $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 6.6, then equality, from 6.10.11 and 6.10.13].
      15. The assertion [by $\curlywedge$ introduction, from 6.7, 6.10.7 and 6.10.14].
   11. The assertion [by $\curlyvee$ elimination on 6.8. Both cases end with this statement: 6.9.6 and 6.10.15].
   12. The assertion [by $\bigvee$ elimination, twice, which ends the choice in 6, from above. The letters $i$ and $Q$ are not free in this statement].
7. Case: $P$ is $\sharp.$
   1. $P[j/k]$ is $P$ [Definition 1.5, from the case 7].
   2. $P[k/j]$ is $P$ [Definition 1.5, from the case 7].
   3. $j$ is not free in $P$ [definition of *free in*, from the case 7].
   4. $k$ is not free in $P$ [definition of *free in*, from the case 7].
   5. $k$ is not free in $P[j/k]$ [equality, from 7.1 and 7.4].
   6. $P[j/k][k/j]$ is $P$ [equality, from 7.1 and 7.2].
   7. The assertion [by $\curlywedge$ introduction, from 7.3, 7.5 and 7.6].
8. The assertion [by $\curlyvee$ elimination on 3, three times. All cases end with this statement: 4.9, 5.11, 6.12 and 7.7].
9. $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 2].
10. If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, from above, which discharges the supposition 1].
11. This holds for every tuple $P$ [by $\bigwedge$ introduction, from above, announced in 1].
12. $H(P)$ for every tuple $P$ [C8, from above]. ∎

#### 1.1.7.7 Properties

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

#### 1.1.7.8 Schemas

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
sense of Definition 1.4. That the defining equations are true has been proved [C19]. In the two rows on
induction, "it holds for $k$" means that the statement $P(k)$ is true, and likewise for $s.$

Each statement is meant for all objects for which its free letters can stand. So, written in full, it begins
with $\bigwedge$ for each of these letters. For example, the first one is $\bigwedge k\ k\texttt{+1} \ne 0.$

| Cited as | Statement | For | Expresses |
|---|---|---|---|
| Numbers | $k\texttt{+1} \ne 0$ | | N2 |
| Symbols | $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ | symbols $p$ | S2 |
| Symbols | $X \ne Y$ | any two different symbols $X$ and $Y$ without a number | S3 |
| Symbols | $X \ne \mathsf v_k \curlywedge X \ne \mathsf U_k \curlywedge X \ne \mathsf c_k \curlywedge X \ne \mathsf r_k$ | each symbol $X$ without a number | S3 |
| Symbols | $\mathsf v_j \ne \mathsf U_k \curlywedge \mathsf v_j \ne \mathsf c_k \curlywedge \mathsf v_j \ne \mathsf r_k$ | | S3 |
| Symbols | $\mathsf U_j \ne \mathsf c_k \curlywedge \mathsf U_j \ne \mathsf r_k \curlywedge \mathsf c_j \ne \mathsf r_k$ | | S3 |
| Symbols | $(\mathsf v_j = \mathsf v_k \Rightarrow j = k) \curlywedge (\mathsf U_j = \mathsf U_k \Rightarrow j = k)$ | | S3 |
| Symbols | $(\mathsf c_j = \mathsf c_k \Rightarrow j = k) \curlywedge (\mathsf r_j = \mathsf r_k \Rightarrow j = k)$ | | S3 |
| the definition of the function | the defining equations | every function definition | C19 |
| Induction on numbers | $P(0) \curlywedge \bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1})) \Rightarrow \bigwedge k\ P(k)$ | every property $P(k)$ of numbers | N3 |
| Induction on lists | $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s)$ | every kind $K,$ and every property $P(s)$ of lists of $K$ | C14 |

Formation (N1, T1) is not in the table, because it is contained in the definition of terms. C1 and C2, and C5
and C6 for lists, are not in the table either, because they can be proved from it (Lemmas 1.1 and 1.8).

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
5. $S, Y = X \Vdash \sharp$ [by $\Rightarrow$ elimination, from 2 and 4].
6. $S \Vdash Y \ne X$ [by $\Rightarrow$ introduction, from 5]. ∎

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

By C23, part 2, $j$ is not free in $P(k),$ $k$ is not free in $P(j),$ and $P(j)[k/j]$ is $P(k).$ So everything
that is said about $P(k)$ and $j$ here also holds for $P(j)$ and $k.$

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

*Proof.* Let $Q$ be $\bigwedge j \bigwedge k\ P.$ $P[j/j]$ and $P[k/k]$ are $P$ [C22].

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
- *N2* could be proved from S3, with a function that has the value $\lambda$ for $0$ and $\Pi$ for $k\texttt{+1}.$ It is *given*, so that the facts about numbers do not depend on symbols.
- *S3* could be reduced to fewer statements. It is stated in full, so that it shows which symbols are different.
- *C2, C5 and C6* are proved from recursion. We accept recursion because we have in mind that each number and each tuple is formed in only one way. So these facts are already behind N4 and T3. But the proofs are not circular, because they use only what N4 and T3 say.

#### 1.1.8.9 Why our formal language speaks only about objects

Numbers, symbols and lists are objects, but marks are not, and neither are tuples such as $(2, \lambda).$ So the
facts about all tuples, such as C4 and C6, are proved in English and are not statements in the sense of
Definition 1.4. This is a choice. Our formal language could be extended to all numbers, signs and tuples. Here
is what this would mean, and why it is not done.

**The alternative.** There would be two more kinds: *anything*, for all numbers, signs and tuples, and *tuple*,
for all tuples. There would be a function symbol with the mark $::,$ the domain (anything, tuple) and the
codomain tuple. T2 would become a *given* statement, like Induction on numbers.

**What it would cost**

1. *Conversions.* Each term has exactly one kind [C16]. So $2,$ which has the kind number, could not be used where the kind anything is required. We would need function symbols that lead from the other kinds to this one, for example $\mathrm{num}$ for numbers, $\mathrm{sym}$ for symbols and $\mathrm{tup}$ for tuples. Then the tuple $(2, \lambda)$ would be written $\mathrm{num}(2) :: (\mathrm{sym}(\lambda) :: \varepsilon),$ and the tuple $((2))$ would be written $\mathrm{tup}(\mathrm{num}(2) :: \varepsilon) :: \varepsilon.$ If a term could have several kinds instead, C16 would no longer hold, and the kind of a term would not be determined by the term.
2. *Two versions of each list.* A term of the kind list of $K$ would not have the kind tuple. So lists would need a conversion too, and facts about tuples could be used for lists only by means of it.
3. *More forms of function definitions.* A definition by cases on anything would have to cover numbers, marks, symbols and tuples. A recursion on tuples would use the values for $X$ and for $L,$ as in T3. The definitions and proofs of §1.1.6 would have to cover these forms.
4. *More given statements.* G1 would have to be expressed by statements about the conversions. The marks would need function symbols of their own, and statements that say which of them are different.

**What it would bring**

1. *Formal versions of the facts about tuples.* Facts such as C4 and C6 could be written as statements, and proved with the rules of §1.1.8.4.
2. *But no better foundation.* Our formal language is defined with the help of these facts: C6 shows that terms can be read in only one way, C7 shows that conditions can be determined, and C9 allows the definitions by recursion on components. So they must be proved before there are formal statements. If they were proved only with the formal rules, the argument would be circular. A second, formal proof would come too late to justify the definitions.
3. *And no use in the chapters that follow.* After this section, the statements of chapters 1 to 4 speak only about numbers, symbols and lists.

**Conclusion.** The extension would make the language and all definitions about it longer, but chapters 1 to 4
do not need it, and nothing in them would be better justified by it. So our formal language is limited to
objects. The proofs in English are no less strict: they follow the same rules (§1.1.1.2), and every step names
its justification.

## What else would change

- **Chapter 0.** §0.2 introduces marks and symbols. §0.5.2 speaks of forming and comparing tuples instead of lists. §0.5.3 says that signs, numbers and tuples are *given*, and that the language of the Description is described with their help. Where it says that the logic of the Description is intuitionistic, it points to §1.1.1.2. In the table of §0.4.3, the rows *function* and *induction* are adapted.
- **Chapter 1.** [Signs (§1.1)] becomes [Symbols (§1.1)]. In §1.2.2 and §1.2.5, sequents are written $S \Vdash P,$ and no longer with the word *from*. In §1.2, the notation is called marks, $S$ is a tuple of statements instead of a list, and *choice* and *induction hypothesis* are no longer defined, because §1.1.2.2 defines them. In the section on lists, *What is given* points to §1.1.4.2.
- **References to what follows.** Where "the table" means a table that has not been shown yet, it becomes "the following table", in all chapters.
- **Discharging.** In all proofs of chapters 1, 2 and 4, "ends the supposition" becomes "discharges the supposition". "Ends the choice" stays.
- **Brackets in proofs.** In chapters 1, 2 and 4, the bracket [conjunctions] is no longer used. The brackets follow §1.1.2.4 and §1.1.2.5: they name one rule, apart from the four exceptions, and other conclusions are divided into several steps. $\bigwedge$ introduction and $\Rightarrow$ introduction also cite the step that they use, often as *from above*. A cited equivalence gets its direction. §1.2.3 no longer describes *conjunctions* as a routine step.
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
