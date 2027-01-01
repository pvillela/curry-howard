# Draft: section 1.1, founded on signs, numbers and tuples

**Incorporated on 2027-01-01.** The author accepted this draft together with
[proposal-recursion-proved-20261231.md](proposal-recursion-proved-20261231.md). §1.1 of the book now contains both, with new
labels and section numbers, and replaces this file. It is kept as a record, and is no longer changed.

This was a draft for chapter 1. It contains:

- *Section 1.1*, written anew. §1.1.1 describes the primitive concepts, and §1.1.1.1 states what is *given* about them. Everything after it is defined or proved from this, and all proofs are written in numbered steps.
- *What else would change* in chapters 0 to 4.

**Trial (accepted on 2027-01-01, and used in the whole of §1.1 of the book).** §1.1.1.1 and §1.1.1.2 introduce the marks $\doteq$ and $\mathrel{\sim\doteq}.$ The
facts C1 to C9 (§1.1.3.1 to §1.1.3.3) and C30 (§1.1.7.6) are written with them and with the marks of logic, and so are
the examples in §1.1.2. There,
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

For example, $X \doteq Y \curlywedge P \Rightarrow Q$ stands for $((X \doteq Y) \curlywedge P) \Rightarrow Q.$ If
$\curlywedge$ or $\curlyvee$ is used several times in a row, the parts are joined from left to right:
$P \curlywedge Q \curlywedge R$ stands for $(P \curlywedge Q) \curlywedge R,$ and $P \curlyvee Q \curlyvee R$ for
$(P \curlyvee Q) \curlyvee R.$ The same order is used in our formal language, and more examples are given there (§1.1.7.3).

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
to say from which suppositions something has been proved, and which letters have been introduced for this. $S$ stands
for both: it contains finitely many letters and statements, possibly none. The statements in $S$ are the suppositions.
The mark $\Vdash$ is called the ***turnstile***:

- $S \Vdash P$ says that $P$ has been proved from the suppositions in $S,$ for whatever the letters in $S$ stand for.
- $\Vdash P$ says that $P$ has been proved without suppositions and without introduced letters.
- $S, P$ is $S$ with the statement $P$ added. So $S, P \Vdash Q$ says that $Q$ has been proved from what is in $S$ and the supposition $P.$
- $S, X$ is $S$ with the letter $X$ added, which must not be in $S$ already. So $S, X \Vdash P(X)$ says that $P(X)$ has been proved from what is in $S,$ for whatever $X$ stands for.

What stands after $\Vdash$ is always one whole statement. For example, $S \Vdash P \Rightarrow Q$ says that
$P \Rightarrow Q$ has been proved from $S.$ Two more phrases are used in the rules:

- $S'$ *includes all of* $S$ if every letter and every statement in $S$ is also in $S'.$ Order and repetitions do not matter.
- $X$ is *not free in* $R$ if $R$ says nothing about $X.$ The exact meaning of *free in* follows in §1.1.7.4.

**Letters have to be introduced.** A letter that stands for a number, a sign or a tuple may only be used if it is in $S.$
So in $S \Vdash P,$ every letter that is free in $P$ or in a supposition in $S$ is itself in $S.$ But $S$ can also contain
letters that are not free in $P.$ They show that the proof of $P$ depends on them. For example, $X \Vdash X \doteq X$ leads
to $X \Vdash \bigvee V\ V \doteq V$ [by $\bigvee$ introduction, with $X$ for $V$]. This says: if some $X$ is given, then
there is a $V$ with $V \doteq V.$ It does not say $\Vdash \bigvee V\ V \doteq V.$ To prove this, we need a thing that can be
written without a letter that has to be introduced, such as $0.$

This concerns only letters that stand for numbers, signs or tuples. Letters for statements, such as $P$ and $H,$ are not in
$S.$ A letter that is an abbreviation is not in $S$ either, but the letters in the expression for which it stands are.

The mark $\Vdash$ belongs to the Description. It is not the symbol $\vdash$ of $\mathbf T$ (S2). In $\mathbf T,$
*contexts* (§3.1) play a part similar to that of $S.$

Statements in English are not numbers, signs or tuples, so $S$ is not a tuple here. We use $S$ and $\Vdash$ only
to write down the rules, and prove nothing about them. In §1.1.8.3, $S$ becomes a tuple of statements.

**The rules.** In the following table, $P,$ $Q$ and $R$ can be any statements, $X$ and $Y$ any numbers, signs or
tuples, and $S$ and $S'$ any letters and suppositions. In the rules for $\bigwedge$ and $\bigvee,$ $Y$ can also be written with
letters, as in $k\texttt{+1}.$ What is written with $\Vdash$ in the second column is called a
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
| $\bigwedge$ introduction | $S, X \Vdash P(X)$ | $S \Vdash \bigwedge X\ P(X)$ |
| $\bigwedge$ elimination | $S \Vdash \bigwedge X\ P(X),$ and every letter in $Y$ is in $S$ | $S \Vdash P(Y)$ |
| $\bigvee$ introduction | $S \Vdash P(Y),$ and every letter in $Y$ is in $S$ | $S \Vdash \bigvee X\ P(X)$ |
| $\bigvee$ elimination | $S \Vdash \bigvee X\ P(X)$ and $S, X, P(X) \Vdash R,$ with $X$ not free in $R$ | $S \Vdash R$ |
| $\sharp$ elimination | $S \Vdash \sharp$ | $S \Vdash P$ |
| Reflexivity | none | $S \Vdash X \doteq X$ |
| Substitutivity | $S \Vdash X \doteq Y$ and $S \Vdash P(X)$ | $S \Vdash P(Y)$ |

A rule ***discharges*** a supposition if this supposition is added to $S$ in a premise, and the conclusion has only
$S.$ There are three such rules:

- $\curlyvee$ elimination discharges $P$ in one premise, and $Q$ in another.
- $\Rightarrow$ introduction discharges $P.$
- $\bigvee$ elimination discharges $P(X).$

In the same way, $\bigwedge$ introduction and $\bigvee$ elimination take the letter $X$ out of $S.$ This is called the end
of the ***scope*** of $X.$

What has been proved without suppositions and letters may be used with any $S$ [Weakening].

In §1.1.8.4, the rules are stated once more in exact form, for the statements of Definition 1.4. There, $S$ contains no
letters, and the reason is explained. It is also explained there why $X$ must not be free in certain statements.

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
| $S$ | letters and suppositions (§1.1.1.2), and tuples of statements (§1.1.8.3) |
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

This subsection has five parts: *Steps and their justifications* (§1.1.2.1), *Phrases and blocks* (§1.1.2.2), *What a step
depends on* (§1.1.2.3), *What a bracket can name* (§1.1.2.4), and *Brackets that stand for two rules* (§1.1.2.5).

The first consequences of what is *given* are proved in §1.1.3. For this, it must be clear how proofs are written.
At this point, statements are sentences in English (§1.1.1.2), and so proofs can only be described in words. This
description is used until §1.1.8. There, it is replaced by an exact one: when the kinds of objects (§1.1.4) and the
statements about them (§1.1.7) have been defined, a *proof* is defined too (Definition 1.8). §1.2 describes how
such proofs are written.

As in §1.1.1, $k$ stands for numbers, $L$ and $M$ for tuples, and $X,$ $Y$ and $Z$ for anything that is a number, a
sign or a tuple. $P$ and $Q$ stand for statements.

#### 1.1.2.1 Steps and their justifications

Every proof is a sequence of steps, which are numbered 1, 2, 3 and so on. Most steps make one claim, and give its
justification in brackets: the rules of logic, *givens*, definitions and facts that are used, and the earlier steps. The
rules of logic (§1.1.1.2) are cited by their marks. Only the formal proofs of §1.1.8 have another form, which is described
there.

A step can also make several short claims, one after the other, as in: $P$ […], so $Q$ […]. Each claim has its own
bracket, and uses the claim before it. A step such as *Base* or *From left to right* is only a title for the steps
after it, and claims nothing.

Other steps consist of one of the phrases of §1.1.2.2, which suppose something, begin a case, make a choice or
introduce a letter. Such a step needs no justification, because it claims nothing.

#### 1.1.2.2 Phrases and blocks

A phrase introduces something that is available only in a part of the proof. This part is called a ***block***. It begins
with the phrase, and is marked by a vertical line on the left. The following table contains the phrases, which are printed
in bold type:

| Phrase | What it does | Which rule ends the block |
|---|---|---|
| **Suppose** $P.$ | It makes a supposition. | $\Rightarrow$ introduction: if the supposition holds, then what has been proved from it holds. |
| **Case** $P.$ | It supposes one of several alternatives. | $\curlyvee$ elimination: the same statement has been proved in every case, so it is true. |
| **Some** $Z$ such that $P(Z).$ | An earlier step says that there is such a $Z,$ or it has been supposed. The phrase makes a ***choice***: in the block, $Z$ is one particular thing for which this holds. | $\bigvee$ elimination: a statement in which $Z$ is not free (§1.1.1.2) has been proved, so it is true without the choice. |
| **Any** $X.$ | $X$ can be any number, sign or tuple, and nothing else is supposed about it. With **Any** number $k$ or **Any** tuple $L,$ only numbers or only tuples are meant. | $\bigwedge$ introduction: what has been proved for $X$ is true for every $X.$ |

**The end of a block.** The step directly after a block ends it, and says so in its bracket: *which ends* 2 means that it
ends the block that begins with step 2. This step uses the last step of the block, and does not cite it. If there are
several cases, their blocks follow each other, and the step directly after the last one ends all of them. So each block is
ended exactly once. If the claim of this step would be long, it can name the steps instead, as in: *if the supposition* 2 *is
true, then* 9 *is true*. After the end of a block, no other step cites a step of the block, and $Z$ no longer stands for the
thing that was chosen.

**An example.** We show that for every $X,$ if $\bigvee k\ X \doteq k\texttt{+1},$ then $X$ is a number:

> 1 **Any** $X.$
>
> > 2 **Suppose** $\bigvee k\ X \doteq k\texttt{+1}.$
> >
> > > 3 **Some** $k$ such that $X \doteq k\texttt{+1}.$
> > >
> > > 4 $k\texttt{+1}$ is a number [N1].
> > >
> > > 5 $X$ is a number [equality, from 4 and the choice in 3].
> >
> > 6 $X$ is a number [by $\bigvee$ elimination on the supposition 2, which ends 3. The letter $k$ is not free in this statement].
>
> 7 $\bigvee k\ X \doteq k\texttt{+1} \Rightarrow X \text{ is a number}$ [by $\Rightarrow$ introduction, which ends 2].

8 $\bigwedge X\ (\bigvee k\ X \doteq k\texttt{+1} \Rightarrow X \text{ is a number})$ [by $\bigwedge$ introduction, which ends 1].

Step 2 and step 3 are different steps, because they add two different statements: first
$\bigvee k\ X \doteq k\texttt{+1},$ and then $X \doteq k\texttt{+1}$ for the chosen $k.$ Step 6 discharges only the second
one. It still uses the first one, which is discharged in step 7.

**General and chosen letters.** **Any** and **Some** show what kind of letter is introduced. A letter after **Any** is
general, and what is proved for it leads to a statement with $\bigwedge.$ A letter after **Some** is chosen. It comes from
a statement with $\bigvee,$ but what is proved with it need not contain $\bigvee,$ as step 6 shows. To prove a statement
with $\bigvee,$ no new letter is needed: the rule $\bigvee$ introduction uses a thing that we already have. If this thing is
written with a letter, the result depends on this letter, and holds only in its scope (§1.1.1.2).

**What holds for the whole proof.** If a letter or a supposition is needed in the whole proof, it does not open a block.
It is introduced before step 1, in ordinary words: *Let* $X$ *be anything*, *Let* $k$ *be any number*, or *Suppose that*
$P.$ Its scope ends in one of the last steps, whose bracket says *which ends the scope of* $X$ or *which ends the
supposition of the proof*. In the example, $X$ and the supposition would be introduced in this way:

Let $X$ be anything. Suppose that $\bigvee k\ X \doteq k\texttt{+1}.$

> 1 **Some** $k$ such that $X \doteq k\texttt{+1}.$
>
> 2 $k\texttt{+1}$ is a number [N1].
>
> 3 $X$ is a number [equality, from 2 and the choice in 1].

4 $X$ is a number [by $\bigvee$ elimination on the supposition of the proof, which ends 1. The letter $k$ is not free in this statement].

5 $\bigvee k\ X \doteq k\texttt{+1} \Rightarrow X \text{ is a number}$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge X\ (\bigvee k\ X \doteq k\texttt{+1} \Rightarrow X \text{ is a number})$ [by $\bigwedge$ introduction, which ends the scope of $X$].

In a proof by induction, the supposition that something holds for $k,$ or for $X$ and $L,$ is called the
***induction hypothesis***.

#### 1.1.2.3 What a step depends on

If a step claims $P,$ then this claim stands for $S \Vdash P$ (§1.1.1.2). Here, $S$ contains the letters and the
suppositions on which the step can depend. They can be seen from the lines on its left:

- $S$ contains what the phrases have added, in all the blocks in which the step stands.
- $S$ also contains the letters and the suppositions that have been introduced before step 1, until the step that ends their scope.

There may be none. Then the claim stands for $\Vdash P.$ For example, this is so for the last step of every proof. If a
step makes several claims, all this holds for each of them, with the same $S.$

The phrases add the following to $S$:

- **Suppose** $P$ — adds $P.$
- **Case** $P$ — adds $P.$
- **Some** $Z$ **such that** $P(Z)$ — adds the letter $Z$ and the supposition $P(Z).$ Before it, $S \Vdash \bigvee Z\ P(Z)$ has been proved, or $\bigvee Z\ P(Z)$ is in $S.$
- **Any** $X$ — adds the letter $X.$
- **Any** number $k$ — adds the letter $k$ and the supposition that $k$ is a number. The step with $\bigwedge$ introduction that ends the block also discharges this supposition, by $\Rightarrow$ introduction. The same holds for tuples and signs.

A letter that is in $S$ already is not introduced again. The step that ends a block stands outside it. So what the phrase
has added is no longer in $S.$

**Conclusions without a supposition.** If $Q$ has been proved, then $P \Rightarrow Q$ may be concluded for any $P$
[by $\Rightarrow$ introduction], also if $P$ has not been supposed. The reason is Weakening: if $S \Vdash Q,$
then $S, P \Vdash Q.$ The step then discharges nothing, and the bracket does not say that it does. An
example:

1 $0 \text{ is a number}$ [N1].

2 $0 \text{ is a sign} \Rightarrow 0 \text{ is a number}$ [by $\Rightarrow$ introduction, from above].

**Negations.** $\sim\negthinspace P$ stands for $P \Rightarrow \sharp$ (§1.1.1.2). So the rules for $\Rightarrow$ are also used
for negations:

- If $\sim\negthinspace P$ and $P$ have been proved, then $\sharp$ [by $\Rightarrow$ elimination].
- If $\sharp$ has been proved from the supposition $P,$ then $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the block of this supposition].

An example:

> 1 **Suppose** $0 \text{ is a tuple}.$
>
> 2 $0 \text{ is a tuple} \Rightarrow \sim\negthinspace (0 \text{ is a number})$ [G1].
>
> 3 $\sim\negthinspace (0 \text{ is a number})$ [by $\Rightarrow$ elimination, from 2 and the supposition 1].
>
> 4 $0 \text{ is a number}$ [N1].
>
> 5 $\sharp$ [by $\Rightarrow$ elimination, from 3 and 4].

6 $\sim\negthinspace (0 \text{ is a tuple})$ [by $\Rightarrow$ introduction, which ends 1].

Step 3 stands for $0 \text{ is a number} \Rightarrow \sharp.$ This is the implication that step 5 uses. No $\Rightarrow$
introduction has led to it, because it comes from a *given*. Step 6 stands for $0 \text{ is a tuple} \Rightarrow \sharp.$

**Negations in words.** In $\sim\negthinspace P,$ the implication is easy to see. It is less easy to see behind the words
*is not* and *different*. If a proof uses these words, the bracket contains the word *definitional*. It says that a
statement with these words is meant as the implication for which it stands by definition:

- For $\Rightarrow$ elimination, the word stands after the step that contains *is not* or *different*. If step 3 of the example said that $0$ is not a number, then the bracket of step 5 would be: [by $\Rightarrow$ elimination, from 3 (definitional) and 4].
- For $\Rightarrow$ introduction, the word stands before the rule, because the conclusion contains *is not* or *different*. If step 6 said that $0$ is not a tuple, then its bracket would be: [by definitional $\Rightarrow$ introduction, which ends 1].

#### 1.1.2.4 What a bracket can name

A bracket names one of the following:

- one rule of logic (if it is used several times in a row, the bracket says how often, and for *is not* and *different*, it contains the word *definitional*, as described in §1.1.2.3);
- one or more *givens*, definitions or facts;
- one of the two simple steps [equality] and [equivalence], which are described below;
- steps that are repeated with other letters;
- a combination of these, but only in the four exceptions described in §1.1.2.5.

**Citing steps.** The bracket also cites the earlier steps that are used, by their numbers. *From above* cites the
step directly above, that is, the last step written before this one. A supposition, a case and a choice are cited as such:
*the supposition* 2, *the case* 4, *the choice in* 7. What has been supposed before step 1 is cited as *the supposition of
the proof*, or as *the first supposition of the proof* if there are several. If a step uses that a letter stands for a
number or a tuple, for example, and this letter has been introduced before step 1, the bracket cites *the introduction
of* $L.$ It also cites it if the thing used by $\bigvee$ introduction is written with such a letter, as in: [by $\bigvee$
introduction, with $X$ for $V,$ from above and the introduction of $X$]. Otherwise, it could be overlooked that the step
depends on $X,$ because its claim need not contain $X.$

**Citing conditions.** If a *given*, a definition or a fact has conditions, the bracket also cites a proof of each of
them.

**Citing facts.** If a fact has the form $P \Leftrightarrow Q,$ and only one direction is used, the bracket says which:
*from left to right* is $P \Rightarrow Q,$ and *from right to left* is $Q \Rightarrow P.$

**Citing definitions.** A definition says what a word or a notation means. If a bracket cites a definition, then the
word or notation has been replaced by its meaning, or the meaning by the word or notation. The bracket does not say
which of the two has been done, because this can be seen from the step.

**Simple steps.** The two simple steps have the following meanings:

- [equality]: Reflexivity or Substitutivity is used, once or several times. If $X \doteq Y$ has been proved, then we may put $Y$ for $X$ in a statement [Substitutivity]. We may also put $X$ for $Y,$ because $Y \doteq X$: let $P(Z)$ be $Z \doteq X.$ Then $P(X)$ [Reflexivity], so $P(Y)$ [Substitutivity].
- [equivalence]: if $P \Leftrightarrow Q$ has been proved, then one side is put in place of the other.

#### 1.1.2.5 Brackets that stand for two rules

There are only four exceptions, in which a bracket stands for two different rules. Each of them is shown with a
small example, whose steps are numbered as in a proof. Any other conclusion that needs several rules is divided into
several steps.

**Exception 1.** The bracket names $\curlywedge$ elimination and then one other rule. A step can use a part of a
conjunction that an earlier step has proved. The bracket cites the earlier step, and names $\curlywedge$ elimination
and then the rule that uses the part. In place of the other rule, there can also be [equality], a *given*, a
definition or a fact. The conjunction can also be a supposition, a case or a choice, and parts of several
conjunctions can be used. An example with a supposition:

Let $X$ and $Y$ be anything, and $L$ and $M$ any tuples.

> 1 **Suppose** $X \doteq Y \curlywedge L \doteq M.$
>
> 2 $X :: L \doteq Y :: L$ [by $\curlywedge$ elimination on the supposition 1, then equality].

3 $X \doteq Y \curlywedge L \doteq M \Rightarrow X :: L \doteq Y :: L$ [by $\Rightarrow$ introduction, which ends 1].

4 $\bigwedge X\ \bigwedge Y\ \bigwedge L\ \bigwedge M\ (X \doteq Y \curlywedge L \doteq M \Rightarrow X :: L \doteq Y :: L)$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $L$ and $M$].

The other three exceptions are about statements on every or some number, sign or tuple. Such a statement contains a
condition, namely that something is a number, a sign or a tuple (§1.1.1.2). The rule for this condition is used in
the same step, and is not named. The same holds for other conditions of this kind, as in *every component of* $L$ and
*some object of the kind* $K.$

**Exception 2.** The rule $\bigwedge$ elimination includes $\Rightarrow$ elimination. What is put in must be a
number, a sign or a tuple, as the statement requires. An example with numbers:

1 $\bigwedge k\ k\texttt{+1} \text{ is a number}$ [N1].

2 $2\texttt{+1} \text{ is a number}$ [by $\bigwedge$ elimination, with $2$ for $k,$ from above].

**Exception 3.** The rule $\bigwedge$ introduction includes $\Rightarrow$ introduction. An example with tuples:

> 1 **Any** tuple $L.$
>
> 2 $0 :: L \text{ is a tuple}$ [T1].

3 $\bigwedge L\ 0 :: L \text{ is a tuple}$ [by $\bigwedge$ introduction, which ends 1].

Step 2 proves the statement for $L,$ and step 1 says that $L$ can be any tuple. So the statement holds for every
tuple.

**Exception 4.** The rule $\bigvee$ introduction includes $\curlywedge$ introduction. An example with tuples:

1 $\varepsilon \doteq \varepsilon$ [equality].

2 $\bigvee L\ L \doteq \varepsilon$ [by $\bigvee$ introduction, with $\varepsilon$ for $L,$ from above].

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

1 *Base.*

2 $0 \doteq 0$ [equality], so $H(0)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** number $k.$
>
> > 5 **Suppose** $H(k)$ (the induction hypothesis, which is not needed).
> >
> > 6 $k\texttt{+1} \doteq k\texttt{+1}$ [equality], so $\bigvee l\ k\texttt{+1} \doteq l\texttt{+1}$ [by $\bigvee$ introduction, with $k$ for $l$], so $H(k\texttt{+1})$ [by $\curlyvee$ introduction].
>
> 7 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

8 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 4].

9 $\bigwedge k\ H(k)$ [N2, from 2 and 8]. ∎

---

**C2 (zero and the other numbers).** $k\texttt{+1} \mathrel{\sim\doteq} 0.$

*Proof.* Let $D$ be defined by N3: $D(0) \doteq 0,$ and $D(k\texttt{+1}) \doteq \varepsilon.$ Let $k$ be any number.
Suppose that $k\texttt{+1} \doteq 0.$

1 $D(k\texttt{+1}) \doteq D(0)$ [equality, from the supposition of the proof].

2 $D(k\texttt{+1}) \doteq \varepsilon$ [definition of $D$].

3 $D(0) \doteq 0$ [definition of $D$].

4 $\varepsilon \doteq 0$ [equality, from 1, 2 and 3].

5 $\varepsilon$ is a tuple [T1].

6 $\varepsilon \text{ is a tuple} \Rightarrow \sim\negthinspace (\varepsilon \text{ is a number})$ [G1].

7 $\sim\negthinspace (\varepsilon \text{ is a number})$ [by $\Rightarrow$ elimination, from 6 and 5].

8 $0$ is a number [N1].

9 $\varepsilon$ is a number [equality, from 4 and 8].

10 $\sharp$ [by $\Rightarrow$ elimination, from 7 and 9].

11 $k\texttt{+1} \mathrel{\sim\doteq} 0$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

12 $\bigwedge k\ k\texttt{+1} \mathrel{\sim\doteq} 0$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

---

**C3 (the number before).** $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k.$

*Proof.* Let $D$ be defined by N3: $D(0) \doteq 0,$ and $D(k\texttt{+1}) \doteq k.$ Let $j$ and $k$ be any numbers.
Suppose that $j\texttt{+1} \doteq k\texttt{+1}.$

1 $D(j\texttt{+1}) \doteq D(k\texttt{+1})$ [equality, from the supposition of the proof].

2 $D(j\texttt{+1}) \doteq j$ [definition of $D$].

3 $D(k\texttt{+1}) \doteq k$ [definition of $D$].

4 $j \doteq k$ [equality, from 1, 2 and 3].

5 $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge j\ \bigwedge k\ (j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

#### 1.1.3.2 The forms of tuples

**C4 (simple induction on tuples).**
$H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge L\ H(L).$

*Proof.* By T2, where $H(L)$ is the same statement as in C4. Suppose that
$H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)).$

1 *The empty tuple.*

2 $H(\varepsilon)$ [by $\curlywedge$ elimination, from the supposition of the proof].

3 *First components that are not tuples.*

> 4 **Any** $X$ and any tuple $L.$
>
> > 5 **Suppose** $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L).$
> >
> > 6 $H(L) \Rightarrow H(X :: L)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination].
> >
> > 7 $H(L)$ [by $\curlywedge$ elimination, from the supposition 5].
> >
> > 8 $H(X :: L)$ [by $\Rightarrow$ elimination, from 6 and 7].
>
> 9 $\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 5].

10 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X \text{ is a tuple}) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 4].

11 *First components that are tuples.*

> 12 **Any** tuples $M$ and $L.$
>
> > 13 **Suppose** $H(M) \curlywedge H(L).$
> >
> > 14 $H(L) \Rightarrow H(M :: L)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $M$ for $X$].
> >
> > 15 $H(L)$ [by $\curlywedge$ elimination, from the supposition 13].
> >
> > 16 $H(M :: L)$ [by $\Rightarrow$ elimination, from 14 and 15].
>
> 17 $H(M) \curlywedge H(L) \Rightarrow H(M :: L)$ [by $\Rightarrow$ introduction, which ends 13].

18 $\bigwedge M\ \bigwedge L\ (H(M) \curlywedge H(L) \Rightarrow H(M :: L))$ [by $\bigwedge$ introduction, which ends 12].

19 $\bigwedge L\ H(L)$ [T2, from 2, 10 and 18].

20 $H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge L\ H(L)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**C5 (the forms of tuples).** $M \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ M \doteq X :: L.$

*Proof.* By C4, where $H(M)$ is: $M \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ M \doteq X :: L.$

1 *Base.*

2 $\varepsilon \doteq \varepsilon$ [equality], so $H(\varepsilon)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** $Y$ and any tuple $M.$
>
> > 5 **Suppose** $H(M)$ (the induction hypothesis, which is not needed).
> >
> > 6 $Y :: M \doteq Y :: M$ [equality], so $\bigvee X\ \bigvee L\ Y :: M \doteq X :: L$ [by $\bigvee$ introduction, twice, with $Y$ for $X$ and $M$ for $L$], so $H(Y :: M)$ [by $\curlyvee$ introduction].
>
> 7 $H(M) \Rightarrow H(Y :: M)$ [by $\Rightarrow$ introduction, which ends 5].

8 $\bigwedge Y\ \bigwedge M\ (H(M) \Rightarrow H(Y :: M))$ [by $\bigwedge$ introduction, which ends 4].

9 $\bigwedge M\ H(M)$ [C4, from 2 and 8]. ∎

---

**C6 (empty and other tuples).** $X :: L \mathrel{\sim\doteq} \varepsilon.$

*Proof.* Let $D$ be defined by T3: $D(\varepsilon) \doteq 0,$ and $D(X :: L) \doteq 1.$ Let $X$ be anything and $L$
any tuple. Suppose that $X :: L \doteq \varepsilon.$

1 $D(X :: L) \doteq D(\varepsilon)$ [equality, from the supposition of the proof].

2 $D(X :: L) \doteq 1$ [definition of $D$].

3 $D(\varepsilon) \doteq 0$ [definition of $D$].

4 $1 \doteq 0$ [equality, from 1, 2 and 3].

5 $1 \mathrel{\sim\doteq} 0$ [C2, with $0$ for $k,$ because $1 \doteq 0\texttt{+1}$].

6 $\sharp$ [by $\Rightarrow$ elimination, from 5 and 4].

7 $X :: L \mathrel{\sim\doteq} \varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

8 $\bigwedge X\ \bigwedge L\ X :: L \mathrel{\sim\doteq} \varepsilon$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $L$]. ∎

---

**Remark (why nothing is *given* about difference).** That $k\texttt{+1} \mathrel{\sim\doteq} 0,$ and that
$X :: L \mathrel{\sim\doteq} \varepsilon,$ need not be *given*, because it has been proved [C2, C6]. Recursion alone
does not show that any two things are different. The proofs need two things that are known to be different. In the
proof of C2, these are $\varepsilon$ and $0.$ They are different by G1, because one is a tuple, and the other is a
number. In the proof of C6, they are $1$ and $0,$ which are different by C2.

C6 can also be proved without C2, by using $\varepsilon$ and $0$ again, with $D(X :: L) \doteq \varepsilon$ in place of
$D(X :: L) \doteq 1.$ Then the proof contains the steps 5 to 10 of the proof of C2, which lead from
$\varepsilon \doteq 0$ to $\sharp.$ With $1$ and $0,$ the citation of C2 takes the place of these steps, and the proof
is shorter. The proof of C2 cannot use $1$ and $0,$ because $1 \doteq 0\texttt{+1}.$ That $1$ and $0$ are different is
itself a case of C2.

#### 1.1.3.3 When two tuples are the same

**C7 (when two tuples are the same).**

1. $X :: L \doteq Y :: M \Leftrightarrow X \doteq Y \curlywedge L \doteq M.$
2. $(X, Y) \doteq (X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'.$
3. $(X, Y, Z) \doteq (X', Y', Z') \Rightarrow X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'.$

*Proof of part 1.* Let $D$ and $E$ be defined by T3: $D(\varepsilon) \doteq 0,$ $E(\varepsilon) \doteq 0,$
$D(X :: L) \doteq X,$ and $E(X :: L) \doteq L.$ Let $X$ and $Y$ be anything, and $L$ and $M$ any tuples.

1 *From left to right.*

> 2 **Suppose** $X :: L \doteq Y :: M.$
>
> 3 $D(X :: L) \doteq D(Y :: M)$ [equality, from the supposition 2].
>
> 4 $D(X :: L) \doteq X$ [definition of $D$].
>
> 5 $D(Y :: M) \doteq Y$ [definition of $D$].
>
> 6 $X \doteq Y$ [equality, from 3, 4 and 5].
>
> 7 $E(X :: L) \doteq E(Y :: M)$ [equality, from the supposition 2].
>
> 8 $E(X :: L) \doteq L$ [definition of $E$].
>
> 9 $E(Y :: M) \doteq M$ [definition of $E$].
>
> 10 $L \doteq M$ [equality, from 7, 8 and 9].
>
> 11 $X \doteq Y \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from 6 and 10].

12 $X :: L \doteq Y :: M \Rightarrow X \doteq Y \curlywedge L \doteq M$ [by $\Rightarrow$ introduction, which ends 2].

13 *From right to left.*

> 14 **Suppose** $X \doteq Y \curlywedge L \doteq M.$
>
> 15 $X :: L \doteq Y :: M$ [by $\curlywedge$ elimination on the supposition 14, then equality].

16 $X \doteq Y \curlywedge L \doteq M \Rightarrow X :: L \doteq Y :: M$ [by $\Rightarrow$ introduction, which ends 14].

17 $X :: L \doteq Y :: M \Leftrightarrow X \doteq Y \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from 12 and 16].

18 This holds for all $X,$ $Y,$ $L$ and $M$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $L$ and $M$]. ∎

*Proof of part 2.* Let $X,$ $Y,$ $X'$ and $Y'$ be anything. Suppose that $(X, Y) \doteq (X', Y').$

1 $X \doteq X' \curlywedge (Y) \doteq (Y')$ [part 1, from left to right, from the supposition of the proof, because $(X, Y) \doteq X :: (Y)$].

2 $Y \doteq Y' \curlywedge \varepsilon \doteq \varepsilon$ [by $\curlywedge$ elimination on 1, then part 1, from left to right, because $(Y) \doteq Y :: \varepsilon$].

3 $Y \doteq Y'$ [by $\curlywedge$ elimination, from above].

4 $X \doteq X' \curlywedge Y \doteq Y'$ [by $\curlywedge$ elimination on 1, then $\curlywedge$ introduction, from 3].

5 $(X, Y) \doteq (X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 This holds for all $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $X'$ and $Y'$]. ∎

*Proof of part 3.* Let $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ be anything. Suppose that $(X, Y, Z) \doteq (X', Y', Z').$

1 $X \doteq X' \curlywedge (Y, Z) \doteq (Y', Z')$ [part 1, from left to right, from the supposition of the proof, because $(X, Y, Z) \doteq X :: (Y, Z)$].

2 $Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\curlywedge$ elimination on 1, then part 2].

3 $X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\curlywedge$ elimination on 1 and on 2, then $\curlywedge$ introduction, twice].

4 $(X, Y, Z) \doteq (X', Y', Z') \Rightarrow X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 This holds for all $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$]. ∎

---

**Example.** $((0, \lambda), 0) \mathrel{\sim\doteq} (0, \lambda, 0).$

*Proof.* Suppose that $((0, \lambda), 0) \doteq (0, \lambda, 0).$

1 $(0, \lambda) \doteq 0 \curlywedge (0) \doteq (\lambda, 0)$ [C7, part 1, from left to right, from the supposition of the proof].

2 $(0, \lambda) \doteq 0$ [by $\curlywedge$ elimination, from above].

3 $(0, \lambda)$ is a tuple [T1].

4 $(0, \lambda) \text{ is a tuple} \Rightarrow \sim\negthinspace ((0, \lambda) \text{ is a number})$ [G1].

5 $\sim\negthinspace ((0, \lambda) \text{ is a number})$ [by $\Rightarrow$ elimination, from 4 and 3].

6 $0$ is a number [N1].

7 $(0, \lambda)$ is a number [equality, from 2 and 6].

8 $\sharp$ [by $\Rightarrow$ elimination, from 5 and 7].

9 $((0, \lambda), 0) \mathrel{\sim\doteq} (0, \lambda, 0)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**C8 (when two things are different).**

1. $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X.$
2. $P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y.$
3. $L \mathrel{\sim\doteq} 0.$

*Proof of part 1.* Let $X$ and $Y$ be anything. Suppose that $X \mathrel{\sim\doteq} Y.$ Suppose that $Y \doteq X.$

1 $X \doteq Y$ [equality, from the second supposition of the proof].

2 $\sharp$ [by $\Rightarrow$ elimination, from the first supposition of the proof and 1].

3 $Y \mathrel{\sim\doteq} X$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

4 $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

5 $\bigwedge X\ \bigwedge Y\ (X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X)$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $Y$]. ∎

*Proof of part 2.* Let $X$ and $Y$ be anything. Suppose that $P(X) \curlywedge \sim\negthinspace P(Y).$ Suppose that
$X \doteq Y.$

1 $P(Y)$ [by $\curlywedge$ elimination on the first supposition of the proof, then equality, from the second supposition of the proof].

2 $\sharp$ [by $\curlywedge$ elimination on the first supposition of the proof, then $\Rightarrow$ elimination, from 1].

3 $X \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

4 $P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

5 $\bigwedge X\ \bigwedge Y\ (P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y)$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $Y$]. ∎

*Proof of part 3.* Let $L$ be any tuple.

1 $0$ is a number [N1].

2 $0 \text{ is a number} \Rightarrow \sim\negthinspace (0 \text{ is a tuple})$ [G1].

3 $\sim\negthinspace (0 \text{ is a tuple})$ [by $\Rightarrow$ elimination, from 2 and 1].

4 $L \mathrel{\sim\doteq} 0$ [part 2, where $P(X)$ is: $X$ is a tuple, from the introduction of $L$ and 3].

5 $\bigwedge L\ L \mathrel{\sim\doteq} 0$ [by $\bigwedge$ introduction, which ends the scope of $L$]. ∎

---

**C9 (same or not the same).** $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y.$

The proof has four parts, where $H(X)$ is: $\bigwedge Y\ (X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y)$:

1. $\bigwedge j\ \bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$
2. $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X).$
3. $H(X) \curlywedge H(L) \Rightarrow H(X :: L).$
4. $\bigwedge X\ H(X).$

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

1 $X \text{ is a number} \curlyvee X \text{ is a sign} \curlyvee X \text{ is a tuple}$ [G1].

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

> 18 **Case** $X$ is a tuple.
>
> 19 $\sharp$ [by $\Rightarrow$ elimination, from the supposition of the proof and the case 18].
>
> 20 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\sharp$ elimination, from above].

21 $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, twice, which ends 2, 10 and 18].

22 $H(X)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

23 $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

24 $\bigwedge X\ (\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X))$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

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

*Proof of part 1.* Let $X$ be anything. Suppose that $X$ is a component of $\varepsilon.$

1 $X$ is not a component of $\varepsilon$ [definition of *component*].

2 $\sharp$ [by $\Rightarrow$ elimination, from 1 (definitional) and the supposition of the proof].

3 $P(X)$ [by $\sharp$ elimination, from above].

4 If $X$ is a component of $\varepsilon,$ then $P(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 $P(X)$ for every component $X$ of $\varepsilon$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 2.* Let $Y$ be anything and $L$ any tuple.

1 *From left to right.*

> 2 **Suppose** $P(X)$ for every component $X$ of $Y :: L.$
>
> 3 $Y$ is a component of $Y :: L$ [definition of *component*].
>
> 4 $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition 2 and 3].
>
> > 5 **Any** component $X$ of $L.$
> >
> > 6 $X$ is a component of $Y :: L$ [definition of *component*, from above].
> >
> > 7 $P(X)$ [by $\bigwedge$ elimination, from the supposition 2 and 6].
>
> 8 $P(X)$ for every component $X$ of $L$ [by $\bigwedge$ introduction, which ends 5].
>
> 9 $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 4 and 8].

10 If the supposition 2 is true, then 9 is true [by $\Rightarrow$ introduction, which ends 2].

11 *From right to left.*

> 12 **Suppose** $P(Y),$ and $P(X)$ for every component $X$ of $L.$
>
> > 13 **Any** component $X$ of $Y :: L.$
> >
> > 14 $X$ is $Y,$ or $X$ is a component of $L$ [definition of *component*, from above].
> >
> > > 15 **Case** $X$ is $Y.$
> > >
> > > 16 $P(X)$ [by $\curlywedge$ elimination on the supposition 12, then equality, from the case 15].
> >
> > > 17 **Case** $X$ is a component of $L.$
> > >
> > > 18 $P(X)$ [by $\curlywedge$ elimination on the supposition 12, then $\bigwedge$ elimination, from the case 17].
> >
> > 19 $P(X)$ [by $\curlyvee$ elimination on 14, which ends 15 and 17].
>
> 20 $P(X)$ for every component $X$ of $Y :: L$ [by $\bigwedge$ introduction, which ends 13].

21 If the supposition 12 is true, then 20 is true [by $\Rightarrow$ introduction, which ends 12].

22 $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 10 and 21].

23 This holds for every $Y$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $L$]. ∎

*Proof of part 3.* Suppose that $P(X)$ for some component $X$ of $\varepsilon.$

> 1 **Some** component $X$ of $\varepsilon$ such that $P(X).$
>
> 2 $X$ is not a component of $\varepsilon$ [definition of *component*].
>
> 3 $\sharp$ [by $\curlywedge$ elimination on the choice in 1, then $\Rightarrow$ elimination, from 2 (definitional)].

4 $\sharp$ [by $\bigvee$ elimination on the supposition of the proof, which ends 1. The letter $X$ is not free in this statement].

5 It is not true that $P(X)$ for some component $X$ of $\varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Proof of part 4.* Let $Y$ be anything and $L$ any tuple.

1 *From left to right.*

> 2 **Suppose** $P(X)$ for some component $X$ of $Y :: L.$
>
> > 3 **Some** component $X$ of $Y :: L$ such that $P(X).$
> >
> > 4 $X$ is $Y,$ or $X$ is a component of $L$ [by $\curlywedge$ elimination on the choice in 3, then definition of *component*].
> >
> > > 5 **Case** $X$ is $Y.$
> > >
> > > 6 $P(Y)$ [by $\curlywedge$ elimination on the choice in 3, then equality, from the case 5].
> > >
> > > 7 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ introduction, from above].
> >
> > > 8 **Case** $X$ is a component of $L.$
> > >
> > > 9 $P(X)$ for some component $X$ of $L$ [by $\curlywedge$ elimination on the choice in 3, then $\bigvee$ introduction, from the case 8].
> > >
> > > 10 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ introduction, from above].
> >
> > 11 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
>
> 12 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\bigvee$ elimination on the supposition 2, which ends 3. The letter $X$ is not free in this statement].

13 If the supposition 2 is true, then 12 is true [by $\Rightarrow$ introduction, which ends 2].

14 *From right to left.*

> 15 **Suppose** $P(Y),$ or $P(X)$ for some component $X$ of $L.$
>
> > 16 **Case** $P(Y).$
> >
> > 17 $Y$ is a component of $Y :: L$ [definition of *component*].
> >
> > 18 $P(X)$ for some component $X$ of $Y :: L$ [by $\bigvee$ introduction, with $Y$ for $X,$ from the case 16, 17 and the introduction of $Y$].
>
> > 19 **Case** $P(X)$ for some component $X$ of $L.$
> >
> > > 20 **Some** component $X$ of $L$ such that $P(X).$
> > >
> > > 21 $X$ is a component of $Y :: L$ [by $\curlywedge$ elimination on the choice in 20, then definition of *component*].
> > >
> > > 22 $P(X)$ for some component $X$ of $Y :: L$ [by $\curlywedge$ elimination on the choice in 20, then $\bigvee$ introduction, from 21].
> >
> > 23 $P(X)$ for some component $X$ of $Y :: L$ [by $\bigvee$ elimination on the case 19, which ends 20. The letter $X$ is not free in this statement].
>
> 24 $P(X)$ for some component $X$ of $Y :: L$ [by $\curlyvee$ elimination on the supposition 15, which ends 16 and 19].

25 If the supposition 15 is true, then 24 is true [by $\Rightarrow$ introduction, which ends 15].

26 $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlywedge$ introduction, from 13 and 25].

27 This holds for every $Y$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $L$]. ∎

*Proof of part 5.* Let $L$ be any tuple.

1 *From left to right.*

> 2 **Suppose** it is not true that $P(X)$ for some component $X$ of $L.$
>
> > 3 **Any** component $X$ of $L.$
> >
> > > 4 **Suppose** $P(X).$
> > >
> > > 5 $P(X)$ for some component $X$ of $L$ [by $\bigvee$ introduction, from 3 and the supposition 4].
> > >
> > > 6 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and 5].
> >
> > 7 $\sim\negthinspace P(X)$ [by $\Rightarrow$ introduction, which ends 4].
>
> 8 $\sim\negthinspace P(X)$ for every component $X$ of $L$ [by $\bigwedge$ introduction, which ends 3].

9 If the supposition 2 is true, then 8 is true [by $\Rightarrow$ introduction, which ends 2].

10 *From right to left.*

> 11 **Suppose** $\sim\negthinspace P(X)$ for every component $X$ of $L.$
>
> > 12 **Suppose** $P(X)$ for some component $X$ of $L.$
> >
> > > 13 **Some** component $X$ of $L$ such that $P(X).$
> > >
> > > 14 $\sim\negthinspace P(X)$ [by $\curlywedge$ elimination on the choice in 13, then $\bigwedge$ elimination, from the supposition 11].
> > >
> > > 15 $\sharp$ [by $\curlywedge$ elimination on the choice in 13, then $\Rightarrow$ elimination, from 14].
> >
> > 16 $\sharp$ [by $\bigvee$ elimination on the supposition 12, which ends 13. The letter $X$ is not free in this statement].
>
> 17 It is not true that $P(X)$ for some component $X$ of $L$ [by $\Rightarrow$ introduction, which ends 12].

18 If the supposition 11 is true, then 17 is true [by $\Rightarrow$ introduction, which ends 11].

19 It is not true that $P(X)$ for some component $X$ of $L$ if and only if $\sim\negthinspace P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 9 and 18].

20 This holds for every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $L$]. ∎

---

**C11 (induction on components).** Suppose that for every tuple $L,$ if $H(X)$ for every component $X$ of $L$
that is a tuple, then $H(L).$ Then $H(L)$ for every tuple $L.$

*Proof.* Let $H'(L)$ be: $H(X)$ for every component $X$ of $L$ that is a tuple. Suppose that for every tuple $L,$ if
$H'(L),$ then $H(L).$

1 *The empty tuple.*

> 2 **Any** tuple $Y.$
>
> > 3 **Suppose** $Y$ is a component of $\varepsilon.$
> >
> > 4 $Y$ is not a component of $\varepsilon$ [definition of *component*].
> >
> > 5 $\sharp$ [by $\Rightarrow$ elimination, from 4 (definitional) and the supposition 3].
> >
> > 6 $H(Y)$ [by $\sharp$ elimination, from above].
>
> 7 If $Y$ is a component of $\varepsilon,$ then $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].

8 $H'(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

9 *First components that are not tuples.*

> 10 **Any** $X$ and any tuple $L.$
>
> > 11 **Suppose** $X$ is not a tuple, and that $H'(L).$
> >
> > > 12 **Any** tuple $Y.$
> > >
> > > > 13 **Suppose** $Y$ is a component of $X :: L.$
> > > >
> > > > 14 $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 13].
> > > >
> > > > > 15 **Case** $Y$ is $X.$
> > > > >
> > > > > 16 $Y$ is not a tuple [by $\curlywedge$ elimination on the supposition 11, then equality, from the case 15].
> > > > >
> > > > > 17 $\sharp$ [by $\Rightarrow$ elimination, from 16 (definitional), because $Y$ is a tuple by 12].
> > > > >
> > > > > 18 $H(Y)$ [by $\sharp$ elimination, from above].
> > > >
> > > > > 19 **Case** $Y$ is a component of $L.$
> > > > >
> > > > > 20 $H(Y)$ [by $\curlywedge$ elimination on the supposition 11, then $\bigwedge$ elimination, from 12 and the case 19].
> > > >
> > > > 21 $H(Y)$ [by $\curlyvee$ elimination on 14, which ends 15 and 19].
> > >
> > > 22 If $Y$ is a component of $X :: L,$ then $H(Y)$ [by $\Rightarrow$ introduction, which ends 13].
> >
> > 23 $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 12].
>
> 24 If $X$ is not a tuple, and $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].

25 For every $X$ and every tuple $L,$ if $X$ is not a tuple, and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 10].

26 *First components that are tuples.*

> 27 **Any** tuples $X$ and $L.$
>
> > 28 **Suppose** $H'(X)$ and $H'(L).$
> >
> > 29 If $H'(X),$ then $H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from the supposition of the proof].
> >
> > 30 $H'(X)$ [by $\curlywedge$ elimination, from the supposition 28].
> >
> > 31 $H(X)$ [by $\Rightarrow$ elimination, from 29 and 30].
> >
> > > 32 **Any** tuple $Y.$
> > >
> > > > 33 **Suppose** $Y$ is a component of $X :: L.$
> > > >
> > > > 34 $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the supposition 33].
> > > >
> > > > > 35 **Case** $Y$ is $X.$
> > > > >
> > > > > 36 $H(Y)$ [equality, from 31 and the case 35].
> > > >
> > > > > 37 **Case** $Y$ is a component of $L.$
> > > > >
> > > > > 38 $H(Y)$ [by $\curlywedge$ elimination on the supposition 28, then $\bigwedge$ elimination, from 32 and the case 37].
> > > >
> > > > 39 $H(Y)$ [by $\curlyvee$ elimination on 34, which ends 35 and 37].
> > >
> > > 40 If $Y$ is a component of $X :: L,$ then $H(Y)$ [by $\Rightarrow$ introduction, which ends 33].
> >
> > 41 $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 32].
>
> 42 If $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 28].

43 For all tuples $X$ and $L,$ if $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 27].

44 $H'(L)$ for every tuple $L$ [T2, from 8, 25 and 43].

> 45 **Any** tuple $L.$
>
> 46 $H'(L)$ [by $\bigwedge$ elimination, from 44].
>
> 47 If $H'(L),$ then $H(L)$ [by $\bigwedge$ elimination, from the supposition of the proof].
>
> 48 $H(L)$ [by $\Rightarrow$ elimination, from 47 and 46].

49 $H(L)$ for every tuple $L$ [by $\bigwedge$ introduction, which ends 45].

50 If the supposition of the proof is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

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

1 $E(L)$ is $R(L, D(L))$ for every tuple $L$ [definition of $E$].

2 $D(\varepsilon)$ is $\varepsilon$ [definition of $D$].

3 $D(X :: L)$ is $0 :: D(L)$ for every $X$ that is not a tuple, and every tuple $L$ [definition of $D$].

> 4 **Any** tuples $X$ and $L.$
>
> 5 $D(X :: L)$ is $R(X, D(X)) :: D(L)$ [definition of $D$], so $D(X :: L)$ is $E(X) :: D(L)$ [definition of $E$].

6 $D(X :: L)$ is $E(X) :: D(L)$ for all tuples $X$ and $L$ [by $\bigwedge$ introduction, which ends 4]. ∎

---

**C13 (component by component).** Let $D(X)$ and $E(X)$ be defined for every $X.$ $\bar D(L)$ is the tuple with
$D(Z)$ in place of each component $Z$ of $L.$ It is defined by T3: $\bar D(\varepsilon)$ is $\varepsilon,$ and
$\bar D(X :: L)$ is $D(X) :: \bar D(L).$ The same holds for $\bar E.$

1. If $D(Z)$ is $E(Z)$ for every component $Z$ of $L,$ then $\bar D(L)$ is $\bar E(L).$
2. If $D(Z)$ is $Z$ for every component $Z$ of $L,$ then $\bar D(L)$ is $L.$
3. If $E(D(Z))$ is $Z$ for every component $Z$ of $L,$ then $\bar E(\bar D(L))$ is $L.$
4. If $Y$ is a component of $\bar D(L),$ then $Y$ is $D(Z)$ for some component $Z$ of $L.$

*Proof of part 1.* By C4, where $H(L)$ is the statement of part 1 for $L.$

1 *Base.*

2 $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].

3 $\bar E(\varepsilon)$ is $\varepsilon$ [definition of $\bar E$].

4 $\bar D(\varepsilon)$ is $\bar E(\varepsilon)$ [equality, from 2 and 3].

5 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

6 *Step.*

> 7 **Any** $X$ and any tuple $L.$
>
> > 8 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 9 **Suppose** $D(Z)$ is $E(Z)$ for every component $Z$ of $X :: L.$
> > >
> > > 10 $X$ is a component of $X :: L$ [definition of *component*].
> > >
> > > 11 $D(X)$ is $E(X)$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 9 and 10].
> > >
> > > > 12 **Any** component $Z$ of $L.$
> > > >
> > > > 13 $Z$ is a component of $X :: L$ [definition of *component*, from above].
> > > >
> > > > 14 $D(Z)$ is $E(Z)$ [by $\bigwedge$ elimination, from the supposition 9 and 13].
> > >
> > > 15 $D(Z)$ is $E(Z)$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 12].
> > >
> > > 16 $\bar D(L)$ is $\bar E(L)$ [by $\Rightarrow$ elimination, from the supposition 8 and 15].
> > >
> > > 17 $D(X) :: \bar D(L)$ is $E(X) :: \bar E(L)$ [equality, from 11 and 16].
> > >
> > > 18 $\bar D(X :: L)$ is $\bar E(X :: L)$ [definition of $\bar D$ and $\bar E,$ from above].
> >
> > 19 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 9].
>
> 20 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 8].

21 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 7].

22 $H(L)$ for every tuple $L$ [C4, from 5 and 21]. ∎

*Proof of part 2.* By C4, where $H(L)$ is the statement of part 2 for $L.$

1 *Base.*

2 $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].

3 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

4 *Step.*

> 5 **Any** $X$ and any tuple $L.$
>
> > 6 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 7 **Suppose** $D(Z)$ is $Z$ for every component $Z$ of $X :: L.$
> > >
> > > 8 $X$ is a component of $X :: L$ [definition of *component*].
> > >
> > > 9 $D(X)$ is $X$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 7 and 8].
> > >
> > > > 10 **Any** component $Z$ of $L.$
> > > >
> > > > 11 $Z$ is a component of $X :: L$ [definition of *component*, from above].
> > > >
> > > > 12 $D(Z)$ is $Z$ [by $\bigwedge$ elimination, from the supposition 7 and 11].
> > >
> > > 13 $D(Z)$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > >
> > > 14 $\bar D(L)$ is $L$ [by $\Rightarrow$ elimination, from the supposition 6 and 13].
> > >
> > > 15 $\bar D(X :: L)$ is $D(X) :: \bar D(L)$ [definition of $\bar D$].
> > >
> > > 16 $\bar D(X :: L)$ is $X :: L$ [equality, from 9, 14 and 15].
> >
> > 17 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].
>
> 18 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].

19 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 5].

20 $H(L)$ for every tuple $L$ [C4, from 3 and 19]. ∎

*Proof of part 3.* By C4, where $H(L)$ is the statement of part 3 for $L.$

1 *Base.*

2 $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].

3 $\bar E(\varepsilon)$ is $\varepsilon$ [definition of $\bar E$].

4 $\bar E(\bar D(\varepsilon))$ is $\varepsilon$ [equality, from 2 and 3].

5 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

6 *Step.*

> 7 **Any** $X$ and any tuple $L.$
>
> > 8 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 9 **Suppose** $E(D(Z))$ is $Z$ for every component $Z$ of $X :: L.$
> > >
> > > 10 $X$ is a component of $X :: L$ [definition of *component*].
> > >
> > > 11 $E(D(X))$ is $X$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 9 and 10].
> > >
> > > > 12 **Any** component $Z$ of $L.$
> > > >
> > > > 13 $Z$ is a component of $X :: L$ [definition of *component*, from above].
> > > >
> > > > 14 $E(D(Z))$ is $Z$ [by $\bigwedge$ elimination, from the supposition 9 and 13].
> > >
> > > 15 $E(D(Z))$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 12].
> > >
> > > 16 $\bar E(\bar D(L))$ is $L$ [by $\Rightarrow$ elimination, from the supposition 8 and 15].
> > >
> > > 17 $\bar D(X :: L)$ is $D(X) :: \bar D(L)$ [definition of $\bar D$].
> > >
> > > 18 $\bar E(D(X) :: \bar D(L))$ is $E(D(X)) :: \bar E(\bar D(L))$ [definition of $\bar E$].
> > >
> > > 19 $\bar E(\bar D(X :: L))$ is $X :: L$ [equality, from 11, 16, 17 and 18].
> >
> > 20 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 9].
>
> 21 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 8].

22 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 7].

23 $H(L)$ for every tuple $L$ [C4, from 5 and 22]. ∎

*Proof of part 4.* By C4, where $H(L)$ is: every component $Y$ of $\bar D(L)$ is $D(Z)$ for some component $Z$
of $L.$

1 *Base.*

> 2 **Any** $Y.$
>
> > 3 **Suppose** $Y$ is a component of $\bar D(\varepsilon).$
> >
> > 4 $Y$ is a component of $\varepsilon$ [definition of $\bar D,$ from the supposition 3].
> >
> > 5 $Y$ is not a component of $\varepsilon$ [definition of *component*].
> >
> > 6 $\sharp$ [by $\Rightarrow$ elimination, from 5 (definitional) and 4].
> >
> > 7 $Y$ is $D(Z)$ for some component $Z$ of $\varepsilon$ [by $\sharp$ elimination, from above].
>
> 8 If $Y$ is a component of $\bar D(\varepsilon),$ then $Y$ is $D(Z)$ for some component $Z$ of $\varepsilon$ [by $\Rightarrow$ introduction, which ends 3].

9 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

10 *Step.*

> 11 **Any** $X$ and any tuple $L.$
>
> > 12 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 13 **Any** $Y.$
> > >
> > > > 14 **Suppose** $Y$ is a component of $\bar D(X :: L).$
> > > >
> > > > 15 $Y$ is a component of $D(X) :: \bar D(L)$ [definition of $\bar D,$ from the supposition 14].
> > > >
> > > > 16 $Y$ is $D(X),$ or $Y$ is a component of $\bar D(L)$ [definition of *component*, from above].
> > > >
> > > > > 17 **Case** $Y$ is $D(X).$
> > > > >
> > > > > 18 $X$ is a component of $X :: L$ [definition of *component*].
> > > > >
> > > > > 19 $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ introduction, with $X$ for $Z,$ from the case 17 and 18].
> > > >
> > > > > 20 **Case** $Y$ is a component of $\bar D(L).$
> > > > >
> > > > > 21 $Y$ is $D(Z)$ for some component $Z$ of $L$ [by $\bigwedge$ elimination, from the supposition 12 and the case 20].
> > > > >
> > > > > > 22 **Some** component $Z$ of $L$ such that $Y$ is $D(Z).$
> > > > > >
> > > > > > 23 $Z$ is a component of $X :: L$ [by $\curlywedge$ elimination on the choice in 22, then definition of *component*].
> > > > > >
> > > > > > 24 $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\curlywedge$ elimination on the choice in 22, then $\bigvee$ introduction, from 23].
> > > > >
> > > > > 25 $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ elimination on 21, which ends 22. The letter $Z$ is not free in this statement].
> > > >
> > > > 26 $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\curlyvee$ elimination on 16, which ends 17 and 20].
> > >
> > > 27 If $Y$ is a component of $\bar D(X :: L),$ then $Y$ is $D(Z)$ for some component $Z$ of $X :: L$ [by $\Rightarrow$ introduction, which ends 14].
> >
> > 28 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 13].
>
> 29 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 12].

30 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 11].

31 $H(L)$ for every tuple $L$ [C4, from 9 and 30]. ∎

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

*Proof of part 1.* Let $M$ be any tuple. By C4, where $H(L)$ is: for every $Y,$ $Y$ is a component of $L \frown M$ if
and only if $Y$ is a component of $L$ or of $M.$

1 *Base.*

> 2 **Any** $Y.$
>
> > 3 **Suppose** $Y$ is a component of $\varepsilon \frown M.$
> >
> > 4 $Y$ is a component of $M$ [definition of $L \frown M,$ from the supposition 3].
> >
> > 5 $Y$ is a component of $\varepsilon$ or of $M$ [by $\curlyvee$ introduction, from above].
>
> 6 If $Y$ is a component of $\varepsilon \frown M,$ then $Y$ is a component of $\varepsilon$ or of $M$ [by $\Rightarrow$ introduction, which ends 3].
>
> > 7 **Suppose** $Y$ is a component of $\varepsilon$ or of $M.$
> >
> > > 8 **Case** $Y$ is a component of $\varepsilon.$
> > >
> > > 9 $Y$ is not a component of $\varepsilon$ [definition of *component*].
> > >
> > > 10 $\sharp$ [by $\Rightarrow$ elimination, from 9 (definitional) and the case 8].
> > >
> > > 11 $Y$ is a component of $\varepsilon \frown M$ [by $\sharp$ elimination, from above].
> >
> > > 12 **Case** $Y$ is a component of $M.$
> > >
> > > 13 $Y$ is a component of $\varepsilon \frown M$ [definition of $L \frown M,$ from the case 12].
> >
> > 14 $Y$ is a component of $\varepsilon \frown M$ [by $\curlyvee$ elimination on the supposition 7, which ends 8 and 12].
>
> 15 If $Y$ is a component of $\varepsilon$ or of $M,$ then $Y$ is a component of $\varepsilon \frown M$ [by $\Rightarrow$ introduction, which ends 7].
>
> 16 $Y$ is a component of $\varepsilon \frown M$ if and only if $Y$ is a component of $\varepsilon$ or of $M$ [by $\curlywedge$ introduction, from 6 and 15].

17 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

18 *Step.*

> 19 **Any** $X$ and any tuple $L.$
>
> > 20 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 21 **Any** $Y.$
> > >
> > > 22 $Y$ is a component of $L \frown M$ if and only if $Y$ is a component of $L$ or of $M$ [by $\bigwedge$ elimination, from the supposition 20].
> > >
> > > 23 *From left to right.*
> > >
> > > > 24 **Suppose** $Y$ is a component of $(X :: L) \frown M.$
> > > >
> > > > 25 $Y$ is a component of $X :: (L \frown M)$ [definition of $L \frown M,$ from the supposition 24].
> > > >
> > > > 26 $Y$ is $X,$ or $Y$ is a component of $L \frown M$ [definition of *component*, from above].
> > > >
> > > > > 27 **Case** $Y$ is $X.$
> > > > >
> > > > > 28 $Y$ is a component of $X :: L$ [definition of *component*, from the case 27].
> > > > >
> > > > > 29 $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 30 **Case** $Y$ is a component of $L \frown M.$
> > > > >
> > > > > 31 $Y$ is a component of $L$ or of $M$ [by $\curlywedge$ elimination on 22, then $\Rightarrow$ elimination, from the case 30].
> > > > >
> > > > > > 32 **Case** $Y$ is a component of $L.$
> > > > > >
> > > > > > 33 $Y$ is a component of $X :: L$ [definition of *component*, from the case 32].
> > > > > >
> > > > > > 34 $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > > 35 **Case** $Y$ is a component of $M.$
> > > > > >
> > > > > > 36 $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ introduction, from the case 35].
> > > > >
> > > > > 37 $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ elimination on 31, which ends 32 and 35].
> > > >
> > > > 38 $Y$ is a component of $X :: L$ or of $M$ [by $\curlyvee$ elimination on 26, which ends 27 and 30].
> > >
> > > 39 If $Y$ is a component of $(X :: L) \frown M,$ then $Y$ is a component of $X :: L$ or of $M$ [by $\Rightarrow$ introduction, which ends 24].
> > >
> > > 40 *From right to left.*
> > >
> > > > 41 **Suppose** $Y$ is a component of $X :: L$ or of $M.$
> > > >
> > > > > 42 **Case** $Y$ is a component of $X :: L.$
> > > > >
> > > > > 43 $Y$ is $X,$ or $Y$ is a component of $L$ [definition of *component*, from the case 42].
> > > > >
> > > > > > 44 **Case** $Y$ is $X.$
> > > > > >
> > > > > > 45 $Y$ is a component of $X :: (L \frown M)$ [definition of *component*, from the case 44].
> > > > >
> > > > > > 46 **Case** $Y$ is a component of $L.$
> > > > > >
> > > > > > 47 $Y$ is a component of $L$ or of $M$ [by $\curlyvee$ introduction, from the case 46].
> > > > > >
> > > > > > 48 $Y$ is a component of $L \frown M$ [by $\curlywedge$ elimination on 22, then $\Rightarrow$ elimination, from 47].
> > > > > >
> > > > > > 49 $Y$ is a component of $X :: (L \frown M)$ [definition of *component*, from above].
> > > > >
> > > > > 50 $Y$ is a component of $X :: (L \frown M)$ [by $\curlyvee$ elimination on 43, which ends 44 and 46].
> > > >
> > > > > 51 **Case** $Y$ is a component of $M.$
> > > > >
> > > > > 52 $Y$ is a component of $L$ or of $M$ [by $\curlyvee$ introduction, from the case 51].
> > > > >
> > > > > 53 $Y$ is a component of $L \frown M$ [by $\curlywedge$ elimination on 22, then $\Rightarrow$ elimination, from 52].
> > > > >
> > > > > 54 $Y$ is a component of $X :: (L \frown M)$ [definition of *component*, from above].
> > > >
> > > > 55 $Y$ is a component of $X :: (L \frown M)$ [by $\curlyvee$ elimination on the supposition 41, which ends 42 and 51].
> > > >
> > > > 56 $Y$ is a component of $(X :: L) \frown M$ [definition of $L \frown M,$ from above].
> > >
> > > 57 If $Y$ is a component of $X :: L$ or of $M,$ then $Y$ is a component of $(X :: L) \frown M$ [by $\Rightarrow$ introduction, which ends 41].
> > >
> > > 58 $Y$ is a component of $(X :: L) \frown M$ if and only if $Y$ is a component of $X :: L$ or of $M$ [by $\curlywedge$ introduction, from 39 and 57].
> >
> > 59 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 21].
>
> 60 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 20].

61 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 19].

62 $H(L)$ for every tuple $L$ [C4, from 17 and 61].

63 This holds for every tuple $M$ [by $\bigwedge$ introduction, which ends the scope of $M$]. ∎

*Proof of part 2.* Let $W$ be anything and $\sigma$ any tuple. Suppose that $W :: \sigma$ is a tuple of pairs.

1 Every component of $W :: \sigma$ is a pair [definition of *tuple of pairs*, from the supposition of the proof].

2 $W$ is a component of $W :: \sigma$ [definition of *component*].

3 $W$ is a pair [by $\bigwedge$ elimination, from 1 and 2].

> 4 **Any** component $Z$ of $\sigma.$
>
> 5 $Z$ is a component of $W :: \sigma$ [definition of *component*, from above].
>
> 6 $Z$ is a pair [by $\bigwedge$ elimination, from 1 and 5].

7 Every component of $\sigma$ is a pair [by $\bigwedge$ introduction, which ends 4].

8 $\sigma$ is a tuple of pairs [definition of *tuple of pairs*, from above].

9 $W$ is a pair, and $\sigma$ is a tuple of pairs [by $\curlywedge$ introduction, from 3 and 8].

10 If $W :: \sigma$ is a tuple of pairs, then $W$ is a pair, and $\sigma$ is a tuple of pairs [by $\Rightarrow$ introduction, which ends the supposition of the proof].

11 This holds for every $W$ and every tuple $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $W$ and $\sigma$]. ∎

*Proof of part 3.* Let $X$ be anything. "The assertion for $\sigma$" means: $\mathrm{lookup}(X, \sigma)$ is $0,$ or
for some $Y,$ $\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $\sigma.$ The proof is by C4,
where $H(\sigma)$ is: if $\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1 *Base.*

2 $\mathrm{lookup}(X, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].

3 The assertion for $\varepsilon$ [by $\curlyvee$ introduction, from above].

4 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

5 *Step.*

> 6 **Any** $W$ and any tuple $\sigma.$
>
> > 7 **Suppose** $H(\sigma)$ (the induction hypothesis).
> >
> > > 8 **Suppose** $W :: \sigma$ is a tuple of pairs.
> > >
> > > 9 $W$ is a pair, and $\sigma$ is a tuple of pairs [part 2, from the supposition 8].
> > >
> > > 10 $W$ is $(Z, Y)$ for some $Z$ and $Y$ [by $\curlywedge$ elimination on 9, then definition of *pair*].
> > >
> > > > 11 **Some** $Z$ and $Y$ such that $W$ is $(Z, Y).$
> > > >
> > > > 12 The first component of $W$ is $Z$ [definition of *first component*, from the choice in 11].
> > > >
> > > > 13 $Z$ is $X,$ or $Z$ is not $X$ [C9].
> > > >
> > > > > 14 **Case** $Z$ is $X.$
> > > > >
> > > > > 15 The first component of $W$ is $X$ [equality, from 12 and the case 14].
> > > > >
> > > > > 16 $\mathrm{lookup}(X, W :: \sigma)$ is $W$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 17 $W$ is $(X, Y)$ [equality, from the choice in 11 and the case 14].
> > > > >
> > > > > 18 $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y)$ [equality, from 16 and 17].
> > > > >
> > > > > 19 $W$ is a component of $W :: \sigma$ [definition of *component*].
> > > > >
> > > > > 20 $(X, Y)$ is a component of $W :: \sigma$ [equality, from 17 and 19].
> > > > >
> > > > > 21 $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $W :: \sigma$ [by $\curlywedge$ introduction, from 18 and 20].
> > > > >
> > > > > 22 For some $Y,$ $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $W :: \sigma$ [by $\bigvee$ introduction, from above].
> > > > >
> > > > > 23 The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 24 **Case** $Z$ is not $X.$
> > > > >
> > > > > 25 The first component of $W$ is not $X$ [equality, from 12 and the case 24].
> > > > >
> > > > > 26 $\mathrm{lookup}(X, W :: \sigma)$ is $\mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 27 The assertion for $\sigma$ [by $\curlywedge$ elimination on 9, then $\Rightarrow$ elimination, from the supposition 7].
> > > > >
> > > > > > 28 **Case** $\mathrm{lookup}(X, \sigma)$ is $0.$
> > > > > >
> > > > > > 29 $\mathrm{lookup}(X, W :: \sigma)$ is $0$ [equality, from 26 and the case 28].
> > > > > >
> > > > > > 30 The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > > 31 **Case** for some $Y',$ $\mathrm{lookup}(X, \sigma)$ is $(X, Y'),$ and $(X, Y')$ is a component of $\sigma.$
> > > > > >
> > > > > > > 32 **Some** $Y'$ such that $\mathrm{lookup}(X, \sigma)$ is $(X, Y'),$ and $(X, Y')$ is a component of $\sigma.$
> > > > > > >
> > > > > > > 33 $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y')$ [by $\curlywedge$ elimination on the choice in 32, then equality, from 26].
> > > > > > >
> > > > > > > 34 $(X, Y')$ is a component of $W :: \sigma$ [by $\curlywedge$ elimination on the choice in 32, then definition of *component*].
> > > > > > >
> > > > > > > 35 $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y'),$ and $(X, Y')$ is a component of $W :: \sigma$ [by $\curlywedge$ introduction, from 33 and 34].
> > > > > > >
> > > > > > > 36 For some $Y,$ $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y),$ and $(X, Y)$ is a component of $W :: \sigma$ [by $\bigvee$ introduction, with $Y'$ for $Y,$ from above].
> > > > > > >
> > > > > > > 37 The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
> > > > > >
> > > > > > 38 The assertion for $W :: \sigma$ [by $\bigvee$ elimination on the case 31, which ends 32. The letter $Y'$ is not free in this statement].
> > > > >
> > > > > 39 The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 27, which ends 28 and 31].
> > > >
> > > > 40 The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 13, which ends 14 and 24].
> > >
> > > 41 The assertion for $W :: \sigma$ [by $\bigvee$ elimination on 10, twice, which ends 11. The letters $Z$ and $Y$ are not free in this statement].
> >
> > 42 $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 8].
>
> 43 If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 7].

44 For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, which ends 6].

45 $H(\sigma)$ for every tuple $\sigma$ [C4, from 4 and 44].

46 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 4.* Let $X$ be anything and $\tau$ any tuple. "The assertion for $\sigma$" means: if
$\mathrm{lookup}(X, \sigma)$ is not $0,$ then $\mathrm{lookup}(X, \sigma \frown \tau)$ is
$\mathrm{lookup}(X, \sigma),$ and if $\mathrm{lookup}(X, \sigma)$ is $0,$ then
$\mathrm{lookup}(X, \sigma \frown \tau)$ is $\mathrm{lookup}(X, \tau).$ The proof is by C4, where $H(\sigma)$ is: if
$\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1 *Base.*

2 $\mathrm{lookup}(X, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].

> 3 **Suppose** $\mathrm{lookup}(X, \varepsilon)$ is not $0.$
>
> 4 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 3 (definitional) and 2].
>
> 5 $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \varepsilon)$ [by $\sharp$ elimination, from above].

6 If $\mathrm{lookup}(X, \varepsilon)$ is not $0,$ then $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \varepsilon)$ [by $\Rightarrow$ introduction, which ends 3].

7 $\varepsilon \frown \tau$ is $\tau$ [definition of $L \frown M$].

8 $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [equality, from above].

9 If $\mathrm{lookup}(X, \varepsilon)$ is $0,$ then $\mathrm{lookup}(X, \varepsilon \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [by $\Rightarrow$ introduction, from above].

10 The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 6 and 9].

11 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

12 *Step.*

> 13 **Any** $W$ and any tuple $\sigma.$
>
> > 14 **Suppose** $H(\sigma)$ (the induction hypothesis).
> >
> > > 15 **Suppose** $W :: \sigma$ is a tuple of pairs.
> > >
> > > 16 $W$ is a pair, and $\sigma$ is a tuple of pairs [part 2, from the supposition 15].
> > >
> > > 17 $(W :: \sigma) \frown \tau$ is $W :: (\sigma \frown \tau)$ [definition of $L \frown M$].
> > >
> > > 18 The first component of $W$ is $X,$ or the first component of $W$ is not $X$ [C9].
> > >
> > > > 19 **Case** the first component of $W$ is $X.$
> > > >
> > > > 20 $\mathrm{lookup}(X, W :: \sigma)$ is $W$ [definition of $\mathrm{lookup},$ from the case 19].
> > > >
> > > > 21 $\mathrm{lookup}(X, W :: (\sigma \frown \tau))$ is $W$ [definition of $\mathrm{lookup},$ from the case 19].
> > > >
> > > > 22 $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, W :: \sigma)$ [equality, from 17, 20 and 21].
> > > >
> > > > 23 If $\mathrm{lookup}(X, W :: \sigma)$ is not $0,$ then $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, W :: \sigma)$ [by $\Rightarrow$ introduction, from above].
> > > >
> > > > > 24 **Suppose** $\mathrm{lookup}(X, W :: \sigma)$ is $0.$
> > > > >
> > > > > 25 $W$ is $0$ [equality, from 20 and the supposition 24].
> > > > >
> > > > > 26 $W$ is a tuple [by $\curlywedge$ elimination on 16, then definition of *pair*].
> > > > >
> > > > > 27 $W$ is not $0$ [C8, part 3, from above].
> > > > >
> > > > > 28 $\sharp$ [by $\Rightarrow$ elimination, from 27 (definitional) and 25].
> > > > >
> > > > > 29 $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [by $\sharp$ elimination, from above].
> > > >
> > > > 30 If $\mathrm{lookup}(X, W :: \sigma)$ is $0,$ then $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, \tau)$ [by $\Rightarrow$ introduction, which ends 24].
> > > >
> > > > 31 The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 23 and 30].
> > >
> > > > 32 **Case** the first component of $W$ is not $X.$
> > > >
> > > > 33 $\mathrm{lookup}(X, W :: \sigma)$ is $\mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from the case 32].
> > > >
> > > > 34 $\mathrm{lookup}(X, W :: (\sigma \frown \tau))$ is $\mathrm{lookup}(X, \sigma \frown \tau)$ [definition of $\mathrm{lookup},$ from the case 32].
> > > >
> > > > 35 $\mathrm{lookup}(X, (W :: \sigma) \frown \tau)$ is $\mathrm{lookup}(X, \sigma \frown \tau)$ [equality, from 17 and 34].
> > > >
> > > > 36 The assertion for $\sigma$ [by $\curlywedge$ elimination on 16, then $\Rightarrow$ elimination, from the supposition 14].
> > > >
> > > > 37 The assertion for $W :: \sigma$ [equality, from 33, 35 and 36].
> > >
> > > 38 The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 18, which ends 19 and 32].
> >
> > 39 $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 15].
>
> 40 If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 14].

41 For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, which ends 13].

42 $H(\sigma)$ for every tuple $\sigma$ [C4, from 11 and 41].

43 This holds for every $X$ and every tuple $\tau$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $\tau$]. ∎

*Proof of part 5.* Let $\sigma$ be any tuple.

> 1 **Any** component $X$ of $\sigma^D.$
>
> 2 $X$ is $(Z, D(Y))$ for some $Z$ and $Y,$ which are the first and the second component of a component of $\sigma$ [definition of $\sigma^D,$ and C13, part 4, from above].
>
> > 3 **Some** $Z$ and $Y$ such that $X$ is $(Z, D(Y)),$ and $Z$ and $Y$ are the first and the second component of a component of $\sigma.$
> >
> > 4 $X$ is a pair [by $\curlywedge$ elimination on the choice in 3, then definition of *pair*].
>
> 5 $X$ is a pair [by $\bigvee$ elimination on 2, twice, which ends 3. The letters $Z$ and $Y$ are not free in this statement].

6 Every component of $\sigma^D$ is a pair [by $\bigwedge$ introduction, which ends 1].

7 $\sigma^D$ is a tuple of pairs [definition of *tuple of pairs*, from above].

8 This holds for every tuple $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$]. ∎

*Proof of part 6.* Let $X$ be anything. "The assertion for $\sigma$" means: for every $Y,$ if
$\mathrm{lookup}(X, \sigma)$ is $(X, Y),$ then $\mathrm{lookup}(X, \sigma^D)$ is $(X, D(Y)),$ and if
$\mathrm{lookup}(X, \sigma)$ is $0,$ then $\mathrm{lookup}(X, \sigma^D)$ is $0.$ The proof is by C4, where $H(\sigma)$
is: if $\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1 *Base.*

2 $\mathrm{lookup}(X, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].

> 3 **Any** $Y.$
>
> > 4 **Suppose** $\mathrm{lookup}(X, \varepsilon)$ is $(X, Y).$
> >
> > 5 $(X, Y)$ is $0$ [equality, from 2 and the supposition 4].
> >
> > 6 $(X, Y)$ is a tuple [T1], so $(X, Y)$ is not $0$ [C8, part 3].
> >
> > 7 $\sharp$ [by $\Rightarrow$ elimination, from 6 (definitional) and 5].
> >
> > 8 $\mathrm{lookup}(X, \varepsilon^D)$ is $(X, D(Y))$ [by $\sharp$ elimination, from above].
>
> 9 If $\mathrm{lookup}(X, \varepsilon)$ is $(X, Y),$ then $\mathrm{lookup}(X, \varepsilon^D)$ is $(X, D(Y))$ [by $\Rightarrow$ introduction, which ends 4].

10 This holds for every $Y$ [by $\bigwedge$ introduction, which ends 3].

11 $\varepsilon^D$ is $\varepsilon$ [definition of $\sigma^D$].

12 $\mathrm{lookup}(X, \varepsilon^D)$ is $0$ [equality, from 2 and 11].

13 If $\mathrm{lookup}(X, \varepsilon)$ is $0,$ then $\mathrm{lookup}(X, \varepsilon^D)$ is $0$ [by $\Rightarrow$ introduction, from above].

14 The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 10 and 13].

15 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

16 *Step.*

> 17 **Any** $W$ and any tuple $\sigma.$
>
> > 18 **Suppose** $H(\sigma)$ (the induction hypothesis).
> >
> > > 19 **Suppose** $W :: \sigma$ is a tuple of pairs.
> > >
> > > 20 $W$ is a pair, and $\sigma$ is a tuple of pairs [part 2, from the supposition 19].
> > >
> > > 21 $W$ is $(Z, Y)$ for some $Z$ and $Y$ [by $\curlywedge$ elimination on 20, then definition of *pair*].
> > >
> > > > 22 **Some** $Z$ and $Y$ such that $W$ is $(Z, Y).$
> > > >
> > > > 23 $(W :: \sigma)^D$ is $(Z, D(Y)) :: \sigma^D$ [definition of $\sigma^D,$ from the choice in 22].
> > > >
> > > > 24 The first component of $W$ is $Z$ [definition of *first component*, from the choice in 22].
> > > >
> > > > 25 The first component of $(Z, D(Y))$ is $Z$ [definition of *first component*].
> > > >
> > > > 26 $Z$ is $X,$ or $Z$ is not $X$ [C9].
> > > >
> > > > > 27 **Case** $Z$ is $X.$
> > > > >
> > > > > 28 The first component of $W$ is $X$ [equality, from 24 and the case 27].
> > > > >
> > > > > 29 $\mathrm{lookup}(X, W :: \sigma)$ is $W$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 30 The first component of $(Z, D(Y))$ is $X$ [equality, from 25 and the case 27].
> > > > >
> > > > > 31 $\mathrm{lookup}(X, (Z, D(Y)) :: \sigma^D)$ is $(Z, D(Y))$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 32 $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $(Z, D(Y))$ [equality, from 23 and 31].
> > > > >
> > > > > > 33 **Any** $Y'.$
> > > > > >
> > > > > > > 34 **Suppose** $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y').$
> > > > > > >
> > > > > > > 35 $(Z, Y)$ is $(X, Y')$ [equality, from the choice in 22, 29 and the supposition 34].
> > > > > > >
> > > > > > > 36 $Z$ is $X,$ and $Y$ is $Y'$ [C7, part 2, from above].
> > > > > > >
> > > > > > > 37 $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $(X, D(Y'))$ [by $\curlywedge$ elimination on 36, then equality, from 32].
> > > > > >
> > > > > > 38 If $\mathrm{lookup}(X, W :: \sigma)$ is $(X, Y'),$ then $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $(X, D(Y'))$ [by $\Rightarrow$ introduction, which ends 34].
> > > > >
> > > > > 39 This holds for every $Y'$ [by $\bigwedge$ introduction, which ends 33].
> > > > >
> > > > > > 40 **Suppose** $\mathrm{lookup}(X, W :: \sigma)$ is $0.$
> > > > > >
> > > > > > 41 $W$ is $0$ [equality, from 29 and the supposition 40].
> > > > > >
> > > > > > 42 $W$ is a tuple [by $\curlywedge$ elimination on 20, then definition of *pair*].
> > > > > >
> > > > > > 43 $W$ is not $0$ [C8, part 3, from above].
> > > > > >
> > > > > > 44 $\sharp$ [by $\Rightarrow$ elimination, from 43 (definitional) and 41].
> > > > > >
> > > > > > 45 $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $0$ [by $\sharp$ elimination, from above].
> > > > >
> > > > > 46 If $\mathrm{lookup}(X, W :: \sigma)$ is $0,$ then $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $0$ [by $\Rightarrow$ introduction, which ends 40].
> > > > >
> > > > > 47 The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 39 and 46].
> > > >
> > > > > 48 **Case** $Z$ is not $X.$
> > > > >
> > > > > 49 The first component of $W$ is not $X$ [equality, from 24 and the case 48].
> > > > >
> > > > > 50 $\mathrm{lookup}(X, W :: \sigma)$ is $\mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 51 The first component of $(Z, D(Y))$ is not $X$ [equality, from 25 and the case 48].
> > > > >
> > > > > 52 $\mathrm{lookup}(X, (Z, D(Y)) :: \sigma^D)$ is $\mathrm{lookup}(X, \sigma^D)$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 53 $\mathrm{lookup}(X, (W :: \sigma)^D)$ is $\mathrm{lookup}(X, \sigma^D)$ [equality, from 23 and 52].
> > > > >
> > > > > 54 The assertion for $\sigma$ [by $\curlywedge$ elimination on 20, then $\Rightarrow$ elimination, from the supposition 18].
> > > > >
> > > > > 55 The assertion for $W :: \sigma$ [equality, from 50, 53 and 54].
> > > >
> > > > 56 The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 26, which ends 27 and 48].
> > >
> > > 57 The assertion for $W :: \sigma$ [by $\bigvee$ elimination on 21, twice, which ends 22. The letters $Z$ and $Y$ are not free in this statement].
> >
> > 58 $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 19].
>
> 59 If $H(\sigma),$ then $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 18].

60 For every $W$ and every tuple $\sigma,$ if $H(\sigma),$ then $H(W :: \sigma)$ [by $\bigwedge$ introduction, which ends 17].

61 $H(\sigma)$ for every tuple $\sigma$ [C4, from 15 and 60].

62 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 7.* Let $M$ be any tuple. By C4, where $H(L)$ is: $\bar D(L \frown M)$ is $\bar D(L) \frown \bar D(M).$

1 *Base.*

2 $\bar D(\varepsilon \frown M)$ is $\bar D(M)$ [definition of $L \frown M$].

3 $\bar D(\varepsilon) \frown \bar D(M)$ is $\bar D(M)$ [definition of $\bar D$ and of $L \frown M$].

4 $H(\varepsilon)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** $X$ and any tuple $L.$
>
> > 7 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 8 $\bar D((X :: L) \frown M)$ is $D(X) :: \bar D(L \frown M)$ [definition of $L \frown M$ and of $\bar D$].
> >
> > 9 $\bar D(X :: L) \frown \bar D(M)$ is $D(X) :: (\bar D(L) \frown \bar D(M))$ [definition of $\bar D$ and of $L \frown M$].
> >
> > 10 $H(X :: L)$ [equality, from 8, 9 and the supposition 7].
>
> 11 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].

12 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 6].

13 $H(L)$ for every tuple $L$ [C4, from 4 and 12].

14 This holds for every tuple $M$ [by $\bigwedge$ introduction, which ends the scope of $M$]. ∎

*Proof of part 8.* Let $Y$ be anything and $M$ any tuple. By C4, where $H(L)$ is:
$\mathrm{split}(L, L \frown (Y :: M))$ is $(Y, L \frown M).$

1 *Base.*

2 $\varepsilon \frown (Y :: M)$ is $Y :: M,$ and $\varepsilon \frown M$ is $M$ [definition of $L \frown M$].

3 $\mathrm{split}(\varepsilon, Y :: M)$ is $(Y, M)$ [definition of $\mathrm{split}$].

4 $H(\varepsilon)$ [by $\curlywedge$ elimination on 2, then equality, from 3].

5 *Step.*

> 6 **Any** $X$ and any tuple $L.$
>
> > 7 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 8 $(X :: L) \frown (Y :: M)$ is $X :: (L \frown (Y :: M))$ [definition of $L \frown M$].
> >
> > 9 $\mathrm{split}(X :: L, X :: (L \frown (Y :: M)))$ is $(Y, X :: (L \frown M))$ [definition of $\mathrm{split},$ from the supposition 7].
> >
> > 10 $(X :: L) \frown M$ is $X :: (L \frown M)$ [definition of $L \frown M$].
> >
> > 11 $H(X :: L)$ [equality, from 8, 9 and 10].
>
> 12 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].

13 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 6].

14 $H(L)$ for every tuple $L$ [C4, from 4 and 13].

15 This holds for every $Y$ and every tuple $M$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $M$]. ∎

*Proof of part 9.* By C4, where $H(L)$ is: for all $M,$ $Y$ and $N,$ if $\mathrm{split}(L, M)$ is $(Y, N),$ then
$\mathrm{split}(L, \bar D(M))$ is $(D(Y), \bar D(N)).$

1 *Base.*

> 2 **Any** $Y$ and any tuples $M$ and $N.$
>
> > 3 **Suppose** $\mathrm{split}(\varepsilon, M)$ is $(Y, N).$
> >
> > 4 $M$ is $\varepsilon,$ or $M$ is $W :: M'$ for some $W$ and $M'$ [C5].
> >
> > > 5 **Case** $M$ is $\varepsilon.$
> > >
> > > 6 $\mathrm{split}(\varepsilon, M)$ is $0$ [definition of $\mathrm{split},$ from the case 5].
> > >
> > > 7 $(Y, N)$ is $0$ [equality, from the supposition 3 and 6].
> > >
> > > 8 $(Y, N)$ is not $0$ [C8, part 3].
> > >
> > > 9 $\sharp$ [by $\Rightarrow$ elimination, from 8 (definitional) and 7].
> > >
> > > 10 $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\sharp$ elimination, from above].
> >
> > > 11 **Case** $M$ is $W :: M'$ for some $W$ and $M'.$
> > >
> > > > 12 **Some** $W$ and $M'$ such that $M$ is $W :: M'.$
> > > >
> > > > 13 $\mathrm{split}(\varepsilon, M)$ is $(W, M')$ [definition of $\mathrm{split},$ from the choice in 12].
> > > >
> > > > 14 $(W, M')$ is $(Y, N)$ [equality, from the supposition 3 and 13].
> > > >
> > > > 15 $W$ is $Y,$ and $M'$ is $N$ [C7, part 2, from above].
> > > >
> > > > 16 $\bar D(M)$ is $D(W) :: \bar D(M')$ [definition of $\bar D,$ from the choice in 12].
> > > >
> > > > 17 $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(W), \bar D(M'))$ [definition of $\mathrm{split},$ from above].
> > > >
> > > > 18 $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlywedge$ elimination on 15, then equality, from 17].
> > >
> > > 19 $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $W$ and $M'$ are not free in this statement].
> >
> > 20 $\mathrm{split}(\varepsilon, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlyvee$ elimination on 4, which ends 5 and 11].
>
> 21 If the supposition 3 is true, then 20 is true [by $\Rightarrow$ introduction, which ends 3].

22 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

23 *Step.*

> 24 **Any** $X$ and any tuple $L.$
>
> > 25 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 26 **Any** $Y$ and any tuples $M$ and $N.$
> > >
> > > > 27 **Suppose** $\mathrm{split}(X :: L, M)$ is $(Y, N).$
> > > >
> > > > 28 $(Y, N)$ is not $0$ [C8, part 3].
> > > >
> > > > 29 $\mathrm{split}(X :: L, M)$ is $0,$ or for some $W,$ $M',$ $Y'$ and $N',$ $M$ is $W :: M',$ $\mathrm{split}(L, M')$ is $(Y', N'),$ and $\mathrm{split}(X :: L, M)$ is $(Y', W :: N')$ [definition of $\mathrm{split}$].
> > > >
> > > > > 30 **Case** $\mathrm{split}(X :: L, M)$ is $0.$
> > > > >
> > > > > 31 $(Y, N)$ is $0$ [equality, from the supposition 27 and the case 30].
> > > > >
> > > > > 32 $\sharp$ [by $\Rightarrow$ elimination, from 28 (definitional) and 31].
> > > > >
> > > > > 33 $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\sharp$ elimination, from above].
> > > >
> > > > > 34 **Case** for some $W,$ $M',$ $Y'$ and $N',$ $M$ is $W :: M',$ $\mathrm{split}(L, M')$ is $(Y', N'),$ and $\mathrm{split}(X :: L, M)$ is $(Y', W :: N').$
> > > > >
> > > > > > 35 **Some** $W,$ $M',$ $Y'$ and $N'$ such that $M$ is $W :: M',$ $\mathrm{split}(L, M')$ is $(Y', N'),$ and $\mathrm{split}(X :: L, M)$ is $(Y', W :: N').$
> > > > > >
> > > > > > 36 $(Y', W :: N')$ is $(Y, N)$ [by $\curlywedge$ elimination on the choice in 35, then equality, from the supposition 27].
> > > > > >
> > > > > > 37 $Y'$ is $Y,$ and $W :: N'$ is $N$ [C7, part 2, from above].
> > > > > >
> > > > > > 38 If $\mathrm{split}(L, M')$ is $(Y', N'),$ then $\mathrm{split}(L, \bar D(M'))$ is $(D(Y'), \bar D(N'))$ [by $\bigwedge$ elimination, three times, from the supposition 25].
> > > > > >
> > > > > > 39 $\mathrm{split}(L, \bar D(M'))$ is $(D(Y'), \bar D(N'))$ [by $\curlywedge$ elimination on the choice in 35, then $\Rightarrow$ elimination, from above].
> > > > > >
> > > > > > 40 $\bar D(M)$ is $D(W) :: \bar D(M')$ [by $\curlywedge$ elimination on the choice in 35, then definition of $\bar D$].
> > > > > >
> > > > > > 41 $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y'), D(W) :: \bar D(N'))$ [definition of $\mathrm{split},$ from 39 and 40].
> > > > > >
> > > > > > 42 $\bar D(W :: N')$ is $D(W) :: \bar D(N')$ [definition of $\bar D$].
> > > > > >
> > > > > > 43 $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlywedge$ elimination on 37, then equality, from 41 and 42].
> > > > >
> > > > > 44 $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\bigvee$ elimination on the case 34, four times, which ends 35. The letters $W,$ $M',$ $Y'$ and $N'$ are not free in this statement].
> > > >
> > > > 45 $\mathrm{split}(X :: L, \bar D(M))$ is $(D(Y), \bar D(N))$ [by $\curlyvee$ elimination on 29, which ends 30 and 34].
> > >
> > > 46 If the supposition 27 is true, then 45 is true [by $\Rightarrow$ introduction, which ends 27].
> >
> > 47 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 26].
>
> 48 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 25].

49 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 24].

50 $H(L)$ for every tuple $L$ [C4, from 22 and 49]. ∎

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

*Proof of part 1.* Suppose that $P \curlyvee \sim\negthinspace P,$ and $Q \curlyvee \sim\negthinspace Q.$

1 $P \curlyvee \sim\negthinspace P$ [by $\curlywedge$ elimination, from the supposition of the proof].

2 $Q \curlyvee \sim\negthinspace Q$ [by $\curlywedge$ elimination, from the supposition of the proof].

> 3 **Case** $P.$
>
> > 4 **Case** $Q.$
> >
> > 5 $P \curlywedge Q$ [by $\curlywedge$ introduction, from the case 3 and the case 4].
> >
> > 6 $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ introduction, from above].
>
> > 7 **Case** $\sim\negthinspace Q.$
> >
> > > 8 **Suppose** $P \curlywedge Q.$
> > >
> > > 9 $Q$ [by $\curlywedge$ elimination, from the supposition 8].
> > >
> > > 10 $\sharp$ [by $\Rightarrow$ elimination, from the case 7 and 9].
> >
> > 11 $\sim\negthinspace (P \curlywedge Q)$ [by $\Rightarrow$ introduction, which ends 8].
> >
> > 12 $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ introduction, from above].
>
> 13 $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ elimination on 2, which ends 4 and 7].

> 14 **Case** $\sim\negthinspace P.$
>
> > 15 **Suppose** $P \curlywedge Q.$
> >
> > 16 $P$ [by $\curlywedge$ elimination, from the supposition 15].
> >
> > 17 $\sharp$ [by $\Rightarrow$ elimination, from the case 14 and 16].
>
> 18 $\sim\negthinspace (P \curlywedge Q)$ [by $\Rightarrow$ introduction, which ends 15].
>
> 19 $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ introduction, from above].

20 $(P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\curlyvee$ elimination on 1, which ends 3 and 14].

21 If the supposition of the proof is true, then 20 is true [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Proof of part 2.* Suppose that $P \curlyvee \sim\negthinspace P,$ and $Q \curlyvee \sim\negthinspace Q.$

1 $P \curlyvee \sim\negthinspace P$ [by $\curlywedge$ elimination, from the supposition of the proof].

2 $Q \curlyvee \sim\negthinspace Q$ [by $\curlywedge$ elimination, from the supposition of the proof].

> 3 **Case** $P.$
>
> 4 $P \curlyvee Q$ [by $\curlyvee$ introduction, from the case 3].
>
> 5 $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ introduction, from above].

> 6 **Case** $\sim\negthinspace P.$
>
> > 7 **Case** $Q.$
> >
> > 8 $P \curlyvee Q$ [by $\curlyvee$ introduction, from the case 7].
> >
> > 9 $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ introduction, from above].
>
> > 10 **Case** $\sim\negthinspace Q.$
> >
> > > 11 **Suppose** $P \curlyvee Q.$
> > >
> > > > 12 **Case** $P.$
> > > >
> > > > 13 $\sharp$ [by $\Rightarrow$ elimination, from the case 6 and the case 12].
> > >
> > > > 14 **Case** $Q.$
> > > >
> > > > 15 $\sharp$ [by $\Rightarrow$ elimination, from the case 10 and the case 14].
> > >
> > > 16 $\sharp$ [by $\curlyvee$ elimination on the supposition 11, which ends 12 and 14].
> >
> > 17 $\sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, which ends 11].
> >
> > 18 $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ introduction, from above].
>
> 19 $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ elimination on 2, which ends 7 and 10].

20 $(P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\curlyvee$ elimination on 1, which ends 3 and 6].

21 If the supposition of the proof is true, then 20 is true [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Proof of part 3.* Suppose that $P \curlyvee \sim\negthinspace P,$ and $Q \curlyvee \sim\negthinspace Q.$

1 $P \curlyvee \sim\negthinspace P$ [by $\curlywedge$ elimination, from the supposition of the proof].

2 $Q \curlyvee \sim\negthinspace Q$ [by $\curlywedge$ elimination, from the supposition of the proof].

> 3 **Case** $Q.$
>
> 4 $P \Rightarrow Q$ [by $\Rightarrow$ introduction, from the case 3].
>
> 5 $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ introduction, from above].

> 6 **Case** $\sim\negthinspace Q.$
>
> > 7 **Case** $P.$
> >
> > > 8 **Suppose** $P \Rightarrow Q.$
> > >
> > > 9 $Q$ [by $\Rightarrow$ elimination, from the supposition 8 and the case 7].
> > >
> > > 10 $\sharp$ [by $\Rightarrow$ elimination, from the case 6 and 9].
> >
> > 11 $\sim\negthinspace (P \Rightarrow Q)$ [by $\Rightarrow$ introduction, which ends 8].
> >
> > 12 $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ introduction, from above].
>
> > 13 **Case** $\sim\negthinspace P.$
> >
> > > 14 **Suppose** $P.$
> > >
> > > 15 $\sharp$ [by $\Rightarrow$ elimination, from the case 13 and the supposition 14].
> > >
> > > 16 $Q$ [by $\sharp$ elimination, from above].
> >
> > 17 $P \Rightarrow Q$ [by $\Rightarrow$ introduction, which ends 14].
> >
> > 18 $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ introduction, from above].
>
> 19 $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ elimination on 1, which ends 7 and 13].

20 $(P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\curlyvee$ elimination on 2, which ends 3 and 6].

21 If the supposition of the proof is true, then 20 is true [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Proof of part 4.* Suppose that $P \curlyvee \sim\negthinspace P.$

> 1 **Case** $P.$
>
> > 2 **Suppose** $\sim\negthinspace P.$
> >
> > 3 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and the case 1].
>
> 4 $\sim\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends 2].
>
> 5 $\sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\curlyvee$ introduction, from above].

> 6 **Case** $\sim\negthinspace P.$
>
> 7 $\sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\curlyvee$ introduction, from the case 6].

8 $\sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\curlyvee$ elimination on the supposition of the proof, which ends 1 and 6].

9 If the supposition of the proof is true, then 8 is true [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Proof of part 5.* By C4, where $H(L)$ is: it can be determined whether $P(X)$ for every component $X$ of $L.$ Suppose
that for every $X,$ it can be determined whether $P(X).$

1 *Base.*

2 $P(X)$ for every component $X$ of $\varepsilon$ [C10, part 1].

3 $H(\varepsilon)$ [by $\curlyvee$ introduction, from above].

4 *Step.*

> 5 **Any** $Y$ and any tuple $L.$
>
> > 6 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 7 It can be determined whether $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition of the proof].
> >
> > 8 It can be determined whether this is true: $P(Y),$ and $P(X)$ for every component $X$ of $L$ [part 1, from 7 and the supposition 6].
> >
> > 9 $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L$ [C10, part 2].
> >
> > 10 $H(Y :: L)$ [equivalence, from 8 and 9].
>
> 11 If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 6].

12 For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, which ends 5].

13 $H(L)$ for every tuple $L$ [C4, from 3 and 12].

14 If the supposition of the proof is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Proof of part 6.* By C4, where $H(L)$ is: it can be determined whether $P(X)$ for some component $X$ of $L.$ Suppose
that for every $X,$ it can be determined whether $P(X).$

1 *Base.*

2 It is not true that $P(X)$ for some component $X$ of $\varepsilon$ [C10, part 3].

3 $H(\varepsilon)$ [by $\curlyvee$ introduction, from above].

4 *Step.*

> 5 **Any** $Y$ and any tuple $L.$
>
> > 6 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 7 It can be determined whether $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition of the proof].
> >
> > 8 It can be determined whether this is true: $P(Y),$ or $P(X)$ for some component $X$ of $L$ [part 2, from 7 and the supposition 6].
> >
> > 9 $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L$ [C10, part 4].
> >
> > 10 $H(Y :: L)$ [equivalence, from 8 and 9].
>
> 11 If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 6].

12 For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, which ends 5].

13 $H(L)$ for every tuple $L$ [C4, from 3 and 12].

14 If the supposition of the proof is true, then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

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

1 *From left to right.*

> 2 **Suppose** $\sim\negthinspace (P \curlyvee Q).$
>
> > 3 **Suppose** $P.$
> >
> > 4 $P \curlyvee Q$ [by $\curlyvee$ introduction, from the supposition 3].
> >
> > 5 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and 4].
>
> 6 $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends 3].
>
> > 7 **Suppose** $Q.$
> >
> > 8 $P \curlyvee Q$ [by $\curlyvee$ introduction, from the supposition 7].
> >
> > 9 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and 8].
>
> 10 $\sim\negthinspace Q$ [by $\Rightarrow$ introduction, which ends 7].
>
> 11 $\sim\negthinspace P,$ and $\sim\negthinspace Q$ [by $\curlywedge$ introduction, from 6 and 10].

12 If $\sim\negthinspace (P \curlyvee Q),$ then $\sim\negthinspace P,$ and $\sim\negthinspace Q$ [by $\Rightarrow$ introduction, which ends 2].

13 *From right to left.*

> 14 **Suppose** $\sim\negthinspace P,$ and $\sim\negthinspace Q.$
>
> > 15 **Suppose** $P \curlyvee Q.$
> >
> > > 16 **Case** $P.$
> > >
> > > 17 $\sharp$ [by $\curlywedge$ elimination on the supposition 14, then $\Rightarrow$ elimination, from the case 16].
> >
> > > 18 **Case** $Q.$
> > >
> > > 19 $\sharp$ [by $\curlywedge$ elimination on the supposition 14, then $\Rightarrow$ elimination, from the case 18].
> >
> > 20 $\sharp$ [by $\curlyvee$ elimination on the supposition 15, which ends 16 and 18].
>
> 21 $\sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, which ends 15].

22 If $\sim\negthinspace P,$ and $\sim\negthinspace Q,$ then $\sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, which ends 14].

23 $\sim\negthinspace (P \curlyvee Q)$ if and only if $\sim\negthinspace P,$ and $\sim\negthinspace Q$ [by $\curlywedge$ introduction, from 12 and 22]. ∎

*Proof of part 2.* Suppose that $P \Rightarrow Q,$ and $\sim\negthinspace Q.$ Suppose that $P.$

1 $Q$ [by $\curlywedge$ elimination on the first supposition of the proof, then $\Rightarrow$ elimination, from the second supposition of the proof].

2 $\sharp$ [by $\curlywedge$ elimination on the first supposition of the proof, then $\Rightarrow$ elimination, from 1].

3 $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

4 If $P \Rightarrow Q,$ and $\sim\negthinspace Q,$ then $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof]. ∎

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

*Proof of part 1.* Let $K$ be any kind.

1 Every component of $\varepsilon$ is of the kind $K$ [C10, part 1].

2 $\varepsilon$ is of the kind list of $K$ [definition of *of the kind*, from above].

3 This holds for every kind $K$ [by $\bigwedge$ introduction, which ends the scope of $K$]. ∎

*Proof of part 2.* Let $K$ be any kind, $X$ anything, and $L$ any tuple.

1 $X :: L$ is of the kind list of $K$ if and only if every component of $X :: L$ is of the kind $K$ [definition of *of the kind*].

2 Every component of $X :: L$ is of the kind $K$ if and only if $X$ is of the kind $K,$ and every component of $L$ is of the kind $K$ [C10, part 2].

3 $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and every component of $L$ is of the kind $K$ [equivalence, from 1 and 2].

4 $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and $L$ is of the kind list of $K$ [definition of *of the kind*, from above].

5 This holds for all $K,$ $X$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $K,$ $X$ and $L$]. ∎

---

In C18 to C20, $p$ stands for objects of the kind $K,$ and $s$ and $t$ for lists of $K.$

**C18 (the forms of lists).** Every list of $K$ is $\varepsilon,$ or it is $p :: s$ for some $p$ and $s.$

*Proof.* Let $K$ be any kind, and $t$ any list of $K.$

1 $t$ is $\varepsilon,$ or $t$ is $X :: L$ for some $X$ and $L$ [C5].

> 2 **Case** $t$ is $\varepsilon.$
>
> 3 $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ introduction, from the case 2].

> 4 **Case** $t$ is $X :: L$ for some $X$ and $L.$
>
> > 5 **Some** $X$ and $L$ such that $t$ is $X :: L.$
> >
> > 6 $X :: L$ is a list of $K$ [equality, from the introduction of $t$ and the choice in 5].
> >
> > 7 $X$ is of the kind $K,$ and $L$ is a list of $K$ [C17, part 2, from left to right, from above].
> >
> > 8 $t$ is $p :: s$ for some $p$ and $s$ [by $\curlywedge$ elimination on 7, then $\bigvee$ introduction, twice, with $X$ for $p$ and $L$ for $s,$ from the choice in 5].
> >
> > 9 $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ introduction, from above].
>
> 10 $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\bigvee$ elimination on the case 4, twice, which ends 5. The letters $X$ and $L$ are not free in this statement].

11 $t$ is $\varepsilon,$ or $t$ is $p :: s$ for some $p$ and $s$ [by $\curlyvee$ elimination on 1, which ends 2 and 4].

12 This holds for every kind $K$ and every list $t$ of $K$ [by $\bigwedge$ introduction, which ends the scope of $K$ and $t$]. ∎

---

**C19 (induction on lists).** Suppose that $H(\varepsilon),$ and that for every $p$ and $s,$ if $H(s),$ then
$H(p :: s).$ Then $H(s)$ for every list $s$ of $K.$

*Proof.* Let $K$ be any kind, and let $H'(L)$ be: if $L$ is a list of $K,$ then $H(L).$ Suppose that $H(\varepsilon),$
and that for every $p$ and $s,$ if $H(s),$ then $H(p :: s).$

1 *Base.*

2 $H(\varepsilon)$ [by $\curlywedge$ elimination on the supposition of the proof], so $H'(\varepsilon)$ [by $\Rightarrow$ introduction].

3 *Step.*

> 4 **Any** $X$ and any tuple $L.$
>
> > 5 **Suppose** $H'(L)$ (the induction hypothesis).
> >
> > > 6 **Suppose** $X :: L$ is a list of $K.$
> > >
> > > 7 $X$ is of the kind $K,$ and $L$ is a list of $K$ [C17, part 2, from left to right, from the supposition 6].
> > >
> > > 8 $H(L)$ [by $\curlywedge$ elimination on 7, then $\Rightarrow$ elimination, from the supposition 5].
> > >
> > > 9 If $H(L),$ then $H(X :: L)$ [by $\curlywedge$ elimination on the supposition of the proof and on 7, then $\bigwedge$ elimination, with $X$ for $p$ and $L$ for $s$].
> > >
> > > 10 $H(X :: L)$ [by $\Rightarrow$ elimination, from 9 and 8].
> >
> > 11 $H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].
>
> 12 If $H'(L),$ then $H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 5].

13 For every $X$ and every tuple $L,$ if $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 4].

14 $H'(L)$ for every tuple $L$ [C4, from 2 and 13].

> 15 **Any** list $s$ of $K.$
>
> 16 If $s$ is a list of $K,$ then $H(s)$ [by $\bigwedge$ elimination, from 14, because every list is a tuple].
>
> 17 $H(s)$ [by $\Rightarrow$ elimination, from 16 and 15].

18 $H(s)$ for every list $s$ of $K$ [by $\bigwedge$ introduction, which ends 15].

19 If the supposition of the proof is true, then $H(s)$ for every list $s$ of $K$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

20 This holds for every kind $K$ [by $\bigwedge$ introduction, which ends the scope of $K$]. ∎

---

**C20 (recursion on lists).** Suppose that $Z$ is a number, a sign or a tuple, and so is $R(X, L, Y)$ for all
$X,$ $Y$ and all tuples $L.$ Then $E(s)$ can be defined for every list $s$ of $K$ so that:

1. $E(\varepsilon)$ is $Z.$
2. $E(p :: s)$ is $R(p, s, E(s)).$

$E$ can also have a second argument, as in T3.

*Proof.* Let $K$ be any kind, and let $Z$ be anything. Let $E$ be defined by T3: $E(\varepsilon)$ is $Z.$ $E(X :: L)$ is $R(X, L, E(L))$ if
$X :: L$ is a list of $K,$ and $0$ if it is not.

1 $E(\varepsilon)$ is $Z$ [definition of $E$].

> 2 **Any** object $p$ of the kind $K$ and any list $s$ of $K.$
>
> 3 $p :: s$ is a list of $K$ [C17, part 2, from right to left].
>
> 4 $E(p :: s)$ is $R(p, s, E(s))$ [definition of $E,$ from above].

5 $E(p :: s)$ is $R(p, s, E(s))$ for every $p$ and $s$ [by $\bigwedge$ introduction, which ends 2].

6 What 1 and 5 say holds for every kind $K$ and every $Z$ [by $\bigwedge$ introduction, from 1 and 5, which ends the scope of $K$ and $Z$]. ∎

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

*Proof of part 1.* Let $(\varphi, n, K)$ be any letter for objects, $F$ any function symbol, and $L$ any tuple.
Suppose that $(\varphi, n, K)$ is $F :: L.$

1 $\varphi$ is $F,$ and $(n, K)$ is $L$ [C7, part 1, from left to right, from the supposition of the proof].

2 $\varphi$ is $F$ [by $\curlywedge$ elimination, from above].

3 $\varphi$ is a sign [definition of *letter for objects*].

4 $F$ is a tuple [definition of *function symbol*].

5 If $F$ is a tuple, then $F$ is not a sign [G1].

6 $F$ is not a sign [by $\Rightarrow$ elimination, from 5 and 4].

7 $\varphi$ is not $F$ [C8, part 2, where $P(X)$ is: $X$ is a sign, from 3 and 6].

8 $\sharp$ [by $\Rightarrow$ elimination, from 7 (definitional) and 2].

9 $(\varphi, n, K)$ is not $F :: L$ [by definitional $\Rightarrow$ introduction, which ends the supposition of the proof].

10 This holds for all $(\varphi, n, K),$ $F$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $(\varphi, n, K),$ $F$ and $L$]. ∎

*Proof of part 2.* Definition 1.1 gives each term a kind. It remains to show that there is only one. Let $X$ be any
term. Suppose that $X$ has the kinds $K$ and $K'.$

1 $X$ is $(\varphi, n, K)$ for some $\varphi$ and $n,$ or $X$ is $F :: L$ for some $F$ and $L,$ where $K$ is the codomain of $F$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.1].

2 $X$ is $(\varphi', n', K')$ for some $\varphi'$ and $n',$ or $X$ is $F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.1].

> 3 **Case** $X$ is $(\varphi, n, K)$ for some $\varphi$ and $n.$
>
> > 4 **Some** $\varphi$ and $n$ such that $X$ is $(\varphi, n, K).$
> >
> > > 5 **Case** $X$ is $(\varphi', n', K')$ for some $\varphi'$ and $n'.$
> > >
> > > > 6 **Some** $\varphi'$ and $n'$ such that $X$ is $(\varphi', n', K').$
> > > >
> > > > 7 $(\varphi, n, K)$ is $(\varphi', n', K')$ [equality, from the choice in 4 and the choice in 6].
> > > >
> > > > 8 $\varphi$ is $\varphi',$ $n$ is $n',$ and $K$ is $K'$ [C7, part 3, from above].
> > > >
> > > > 9 $K$ is $K'$ [by $\curlywedge$ elimination, from above].
> > >
> > > 10 $K$ is $K'$ [by $\bigvee$ elimination on the case 5, twice, which ends 6. The letters $\varphi'$ and $n'$ are not free in this statement].
> >
> > > 11 **Case** $X$ is $F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'.$
> > >
> > > > 12 **Some** $F'$ and $L'$ such that $X$ is $F' :: L',$ and $K'$ is the codomain of $F'.$
> > > >
> > > > 13 $(\varphi, n, K)$ is $F' :: L'$ [by $\curlywedge$ elimination on the choice in 12, then equality, from the choice in 4].
> > > >
> > > > 14 $(\varphi, n, K)$ is not $F' :: L'$ [part 1].
> > > >
> > > > 15 $\sharp$ [by $\Rightarrow$ elimination, from 14 (definitional) and 13].
> > > >
> > > > 16 $K$ is $K'$ [by $\sharp$ elimination, from above].
> > >
> > > 17 $K$ is $K'$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $F'$ and $L'$ are not free in this statement].
> >
> > 18 $K$ is $K'$ [by $\curlyvee$ elimination on 2, which ends 5 and 11].
>
> 19 $K$ is $K'$ [by $\bigvee$ elimination on the case 3, twice, which ends 4. The letters $\varphi$ and $n$ are not free in this statement].

> 20 **Case** $X$ is $F :: L$ for some $F$ and $L,$ where $K$ is the codomain of $F.$
>
> > 21 **Some** $F$ and $L$ such that $X$ is $F :: L,$ and $K$ is the codomain of $F.$
> >
> > > 22 **Case** $X$ is $(\varphi', n', K')$ for some $\varphi'$ and $n'.$
> > >
> > > > 23 **Some** $\varphi'$ and $n'$ such that $X$ is $(\varphi', n', K').$
> > > >
> > > > 24 $(\varphi', n', K')$ is $F :: L$ [by $\curlywedge$ elimination on the choice in 21, then equality, from the choice in 23].
> > > >
> > > > 25 $(\varphi', n', K')$ is not $F :: L$ [part 1].
> > > >
> > > > 26 $\sharp$ [by $\Rightarrow$ elimination, from 25 (definitional) and 24].
> > > >
> > > > 27 $K$ is $K'$ [by $\sharp$ elimination, from above].
> > >
> > > 28 $K$ is $K'$ [by $\bigvee$ elimination on the case 22, twice, which ends 23. The letters $\varphi'$ and $n'$ are not free in this statement].
> >
> > > 29 **Case** $X$ is $F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'.$
> > >
> > > > 30 **Some** $F'$ and $L'$ such that $X$ is $F' :: L',$ and $K'$ is the codomain of $F'.$
> > > >
> > > > 31 $F :: L$ is $F' :: L'$ [by $\curlywedge$ elimination on the choice in 21 and on the choice in 30, then equality].
> > > >
> > > > 32 $F$ is $F',$ and $L$ is $L'$ [C7, part 1, from left to right, from above].
> > > >
> > > > 33 The codomain of $F$ is the codomain of $F'$ [by $\curlywedge$ elimination on 32, then equality].
> > > >
> > > > 34 $K$ is $K'$ [by $\curlywedge$ elimination on the choice in 21 and on the choice in 30, then equality, from 33].
> > >
> > > 35 $K$ is $K'$ [by $\bigvee$ elimination on the case 29, twice, which ends 30. The letters $F'$ and $L'$ are not free in this statement].
> >
> > 36 $K$ is $K'$ [by $\curlyvee$ elimination on 2, which ends 22 and 29].
>
> 37 $K$ is $K'$ [by $\bigvee$ elimination on the case 20, twice, which ends 21. The letters $F$ and $L$ are not free in this statement].

38 $K$ is $K'$ [by $\curlyvee$ elimination on 1, which ends 3 and 20].

39 If $X$ has the kinds $K$ and $K',$ then $K$ is $K'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

40 This holds for every term $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Proof of part 3.* By C4. $D(Z)$ is the kind of $Z$ if $Z$ is a term, and $0$ if it is not. $\bar D(L)$ is defined from
$D$ as in C13. "The assertion for $L$ and $\Theta$" means: every component of $L$ is a term, and $\Theta$ is
$\bar D(L).$ $H(\Theta)$ is: for every tuple $L,$ if $L$ fits $\Theta,$ then the assertion for $L$ and $\Theta.$

1 *Base.*

> 2 **Any** tuple $L.$
>
> > 3 **Suppose** $L$ fits $\varepsilon.$
> >
> > 4 $L$ is $\varepsilon$ [definition of *fits*, from the supposition 3].
> >
> > 5 Every component of $\varepsilon$ is a term [C10, part 1].
> >
> > 6 $\bar D(\varepsilon)$ is $\varepsilon$ [definition of $\bar D$].
> >
> > 7 Every component of $L$ is a term [equality, from 4 and 5].
> >
> > 8 $\varepsilon$ is $\bar D(L)$ [equality, from 4 and 6].
> >
> > 9 The assertion for $L$ and $\varepsilon$ [by $\curlywedge$ introduction, from 7 and 8].
>
> 10 If $L$ fits $\varepsilon,$ then the assertion for $L$ and $\varepsilon$ [by $\Rightarrow$ introduction, which ends 3].

11 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

12 *Step.*

> 13 **Any** $K$ and any tuple $\Theta.$
>
> > 14 **Suppose** $H(\Theta)$ (the induction hypothesis).
> >
> > > 15 **Any** tuple $L.$
> > >
> > > > 16 **Suppose** $L$ fits $K :: \Theta.$
> > > >
> > > > 17 $L$ is $X :: L'$ for some term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ [definition of *fits*, from the supposition 16].
> > > >
> > > > > 18 **Some** term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ such that $L$ is $X :: L'.$
> > > > >
> > > > > 19 The assertion for $L'$ and $\Theta$ [by $\curlywedge$ elimination on the choice in 18, then $\bigwedge$ elimination, with $L'$ for $L,$ from the supposition 14].
> > > > >
> > > > > 20 $X$ is a term, and every component of $L'$ is a term [by $\curlywedge$ elimination on the choice in 18 and on 19, then $\curlywedge$ introduction].
> > > > >
> > > > > 21 Every component of $X :: L'$ is a term [C10, part 2, from right to left, from above].
> > > > >
> > > > > 22 Every component of $L$ is a term [by $\curlywedge$ elimination on the choice in 18, then equality, from 21].
> > > > >
> > > > > 23 $\bar D(X :: L')$ is $D(X) :: \bar D(L')$ [definition of $\bar D$].
> > > > >
> > > > > 24 $D(X)$ is $K$ [by $\curlywedge$ elimination on the choice in 18, then definition of $D$].
> > > > >
> > > > > 25 $K :: \Theta$ is $\bar D(L)$ [by $\curlywedge$ elimination on the choice in 18 and on 19, then equality, from 23 and 24].
> > > > >
> > > > > 26 The assertion for $L$ and $K :: \Theta$ [by $\curlywedge$ introduction, from 22 and 25].
> > > >
> > > > 27 The assertion for $L$ and $K :: \Theta$ [by $\bigvee$ elimination on 17, twice, which ends 18. The letters $X$ and $L'$ are not free in this statement].
> > >
> > > 28 If $L$ fits $K :: \Theta,$ then the assertion for $L$ and $K :: \Theta$ [by $\Rightarrow$ introduction, which ends 16].
> >
> > 29 $H(K :: \Theta)$ [by $\bigwedge$ introduction, which ends 15].
>
> 30 If $H(\Theta),$ then $H(K :: \Theta)$ [by $\Rightarrow$ introduction, which ends 14].

31 For every $K$ and every tuple $\Theta,$ if $H(\Theta),$ then $H(K :: \Theta)$ [by $\bigwedge$ introduction, which ends 13].

32 $H(\Theta)$ for every tuple $\Theta$ [C4, from 11 and 31].

> 33 **Any** function symbol $F$ and any tuple $L.$
>
> > 34 **Suppose** $F :: L$ is a term.
> >
> > 35 $F :: L$ is a letter for objects, or $F :: L$ is $F' :: L'$ for some $F'$ and $L',$ where $L'$ fits the domain of $F'$ [Definition 1.1, from the supposition 34].
> >
> > > 36 **Case** $F :: L$ is a letter for objects.
> > >
> > > 37 $F :: L$ is not a letter for objects [part 1].
> > >
> > > 38 $\sharp$ [by $\Rightarrow$ elimination, from 37 (definitional) and the case 36].
> > >
> > > 39 $L$ fits the domain of $F$ [by $\sharp$ elimination, from above].
> >
> > > 40 **Case** $F :: L$ is $F' :: L'$ for some $F'$ and $L',$ where $L'$ fits the domain of $F'.$
> > >
> > > > 41 **Some** $F'$ and $L'$ such that $F :: L$ is $F' :: L',$ and $L'$ fits the domain of $F'.$
> > > >
> > > > 42 $F$ is $F',$ and $L$ is $L'$ [by $\curlywedge$ elimination on the choice in 41, then C7, part 1, from left to right].
> > > >
> > > > 43 $L$ fits the domain of $F$ [by $\curlywedge$ elimination on 42 and on the choice in 41, then equality].
> > >
> > > 44 $L$ fits the domain of $F$ [by $\bigvee$ elimination on the case 40, twice, which ends 41. The letters $F'$ and $L'$ are not free in this statement].
> >
> > 45 $L$ fits the domain of $F$ [by $\curlyvee$ elimination on 35, which ends 36 and 40].
> >
> > 46 The assertion for $L$ and the domain of $F$ [by $\bigwedge$ elimination, twice, with the domain of $F$ for $\Theta,$ from 32 and 45].
> >
> > 47 $L$ fits the domain of $F,$ and the assertion for $L$ and the domain of $F$ [by $\curlywedge$ introduction, from 45 and 46].
>
> 48 If $F :: L$ is a term, then 47 is true [by $\Rightarrow$ introduction, which ends 34].

49 This holds for every function symbol $F$ and every tuple $L$ [by $\bigwedge$ introduction, which ends 33]. ∎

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

*Proof of part 1.* Let $\sigma$ be any replacement. By C4, where $H(\Theta)$ is: for every tuple $L,$ if $L$ fits
$\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits
$\Theta.$

1 *Base.*

> 2 **Any** tuple $L.$
>
> > 3 **Suppose** $L$ fits $\varepsilon,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L.$
> >
> > 4 $L$ is $\varepsilon$ [by $\curlywedge$ elimination on the supposition 3, then definition of *fits*].
> >
> > 5 $\varepsilon[\sigma]$ is $\varepsilon$ [definition of $L[\sigma]$].
> >
> > 6 $L[\sigma]$ is $\varepsilon$ [equality, from 4 and 5].
> >
> > 7 $L[\sigma]$ fits $\varepsilon$ [definition of *fits*, from above].
>
> 8 If the supposition 3 is true, then $L[\sigma]$ fits $\varepsilon$ [by $\Rightarrow$ introduction, which ends 3].

9 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

10 *Step.*

> 11 **Any** $K$ and any tuple $\Theta.$
>
> > 12 **Suppose** $H(\Theta)$ (the induction hypothesis).
> >
> > > 13 **Any** tuple $L.$
> > >
> > > > 14 **Suppose** $L$ fits $K :: \Theta,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L.$
> > > >
> > > > 15 $L$ is $X :: L'$ for some term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ [by $\curlywedge$ elimination on the supposition 14, then definition of *fits*].
> > > >
> > > > > 16 **Some** term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ such that $L$ is $X :: L'.$
> > > > >
> > > > > 17 $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $X :: L'$ [by $\curlywedge$ elimination on the supposition 14 and on the choice in 16, then equality].
> > > > >
> > > > > 18 $X[\sigma]$ is a term of the same kind as $X,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L'$ [C10, part 2, from left to right, from above].
> > > > >
> > > > > 19 $X[\sigma]$ is a term of the kind $K$ [by $\curlywedge$ elimination on 18 and on the choice in 16, then equality].
> > > > >
> > > > > 20 $L'$ fits $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L'$ [by $\curlywedge$ elimination on the choice in 16 and on 18, then $\curlywedge$ introduction].
> > > > >
> > > > > 21 If 20 is true, then $L'[\sigma]$ fits $\Theta$ [by $\bigwedge$ elimination, with $L'$ for $L,$ from the supposition 12].
> > > > >
> > > > > 22 $L'[\sigma]$ fits $\Theta$ [by $\Rightarrow$ elimination, from 21 and 20].
> > > > >
> > > > > 23 $(X :: L')[\sigma]$ is $X[\sigma] :: L'[\sigma]$ [definition of $L[\sigma]$].
> > > > >
> > > > > 24 $L[\sigma]$ is $X[\sigma] :: L'[\sigma]$ [by $\curlywedge$ elimination on the choice in 16, then equality, from 23].
> > > > >
> > > > > 25 $L[\sigma]$ fits $K :: \Theta$ [definition of *fits*, from 19, 22 and 24].
> > > >
> > > > 26 $L[\sigma]$ fits $K :: \Theta$ [by $\bigvee$ elimination on 15, twice, which ends 16. The letters $X$ and $L'$ are not free in this statement].
> > >
> > > 27 If the supposition 14 is true, then $L[\sigma]$ fits $K :: \Theta$ [by $\Rightarrow$ introduction, which ends 14].
> >
> > 28 $H(K :: \Theta)$ [by $\bigwedge$ introduction, which ends 13].
>
> 29 If $H(\Theta),$ then $H(K :: \Theta)$ [by $\Rightarrow$ introduction, which ends 12].

30 For every $K$ and every tuple $\Theta,$ if $H(\Theta),$ then $H(K :: \Theta)$ [by $\bigwedge$ introduction, which ends 11].

31 $H(\Theta)$ for every tuple $\Theta$ [C4, from 9 and 30].

32 This holds for every replacement $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$]. ∎

*Proof of part 2.* Let $\sigma$ be any replacement. The proof is by C11, where $H(Y)$ is the
statement of part 2 for $Y.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term.
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1, from the supposition 3].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \sigma)$ is $0,$ or for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma$ [definition of *replacement*, and C14, part 3].
> > > >
> > > > > 7 **Case** $\mathrm{lookup}(Y, \sigma)$ is $0.$
> > > > >
> > > > > 8 $Y[\sigma]$ is $Y$ [definition of $Y[\sigma],$ from the case 7].
> > > > >
> > > > > 9 $Y[\sigma]$ is a term of the same kind as $Y$ [equality, from 8 and the supposition 3].
> > > >
> > > > > 10 **Case** for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
> > > > >
> > > > > > 11 **Some** $X$ such that $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
> > > > > >
> > > > > > 12 $Y[\sigma]$ is $X$ [by $\curlywedge$ elimination on the choice in 11, then definition of $Y[\sigma]$].
> > > > > >
> > > > > > 13 $X$ is a term of the same kind as $Y$ [by $\curlywedge$ elimination on the choice in 11, then definition of *replacement*].
> > > > > >
> > > > > > 14 $Y[\sigma]$ is a term of the same kind as $Y$ [equality, from 12 and 13].
> > > > >
> > > > > 15 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\bigvee$ elimination on the case 10, which ends 11. The letter $X$ is not free in this statement].
> > > >
> > > > 16 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 6, which ends 7 and 10].
> > >
> > > > 17 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 18 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > 19 $L$ fits the domain of $F$ [C21, part 3, from the supposition 3 and the choice in 18].
> > > > >
> > > > > > 20 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 21 $Z$ is a term [C21, part 3, from the supposition 3, the choice in 18 and 20].
> > > > > >
> > > > > > 22 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 23 $Z$ is a component of $Y$ [definition of *component*, from the choice in 18 and 20].
> > > > > >
> > > > > > 24 If $Z$ is a term, then $Z[\sigma]$ is a term of the same kind as $Z$ [by $\bigwedge$ elimination, from the supposition 2, 22 and 23].
> > > > > >
> > > > > > 25 $Z[\sigma]$ is a term of the same kind as $Z$ [by $\Rightarrow$ elimination, from 24 and 21].
> > > > >
> > > > > 26 $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 20].
> > > > >
> > > > > 27 $L[\sigma]$ fits the domain of $F$ [part 1, from 19 and 26].
> > > > >
> > > > > 28 $F :: L[\sigma]$ is a term [Definition 1.1, from the choice in 18 and 27].
> > > > >
> > > > > 29 The kind of $F :: L[\sigma]$ is the codomain of $F$ [Definition 1.1, from above].
> > > > >
> > > > > 30 $Y[\sigma]$ is a term of the same kind as $Y$ [definition of $Y[\sigma],$ from the choice in 18, 28 and 29].
> > > >
> > > > 31 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\bigvee$ elimination on the case 17, twice, which ends 18. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 32 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 4, which ends 5 and 17].
> >
> > 33 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 34 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

35 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

36 $H(Y)$ for every tuple $Y$ [C11, from above].

37 This holds for every replacement $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$]. ∎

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

1 *Base.*

> 2 **Any** tuple $M.$
>
> 3 $[\varepsilon \mapsto M]$ is $\varepsilon$ [definition of $[L \mapsto M]$].
>
> 4 $\varepsilon$ is an assignment [definition of *assignment*, and C10, part 1].
>
> 5 $[\varepsilon \mapsto M]$ is an assignment [equality, from 3 and 4].

6 $[\varepsilon \mapsto M]$ is an assignment for every tuple $M$ [by $\bigwedge$ introduction, which ends 2].

7 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

8 *Step.*

> 9 **Any** $X$ and any tuple $L.$
>
> > 10 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 11 **Suppose** every component of $X :: L$ is a letter for objects.
> > >
> > > 12 $X$ is a letter for objects, and every component of $L$ is a letter for objects [C10, part 2, from left to right, from the supposition 11].
> > >
> > > 13 $[L \mapsto M]$ is an assignment for every tuple $M$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from the supposition 10].
> > >
> > > > 14 **Any** tuple $M.$
> > > >
> > > > 15 $M$ is $\varepsilon,$ or $M$ is $Y :: M'$ for some $Y$ and $M'$ [C5].
> > > >
> > > > > 16 **Case** $M$ is $\varepsilon.$
> > > > >
> > > > > 17 $[X :: L \mapsto M]$ is $\varepsilon$ [definition of $[L \mapsto M],$ from the case 16].
> > > > >
> > > > > 18 $\varepsilon$ is an assignment [definition of *assignment*, and C10, part 1].
> > > > >
> > > > > 19 $[X :: L \mapsto M]$ is an assignment [equality, from 17 and 18].
> > > >
> > > > > 20 **Case** $M$ is $Y :: M'$ for some $Y$ and $M'.$
> > > > >
> > > > > > 21 **Some** $Y$ and $M'$ such that $M$ is $Y :: M'.$
> > > > > >
> > > > > > 22 $[L \mapsto M']$ is an assignment [by $\bigwedge$ elimination, with $M'$ for $M,$ from 13].
> > > > > >
> > > > > > 23 $Y$ is an object of the kind of $X,$ or $Y$ is not an object of the kind of $X$ [C9, because *of the kind* is defined by recursion (§1.1.3.7)].
> > > > > >
> > > > > > > 24 **Case** $Y$ is an object of the kind of $X.$
> > > > > > >
> > > > > > > 25 $[X :: L \mapsto M]$ is $(X, Y) :: [L \mapsto M']$ [definition of $[L \mapsto M],$ from the choice in 21 and the case 24].
> > > > > > >
> > > > > > > 26 $X$ is a letter for objects, and $Y$ is an object of the kind of $X$ [by $\curlywedge$ elimination on 12, then $\curlywedge$ introduction, from the case 24].
> > > > > > >
> > > > > > > 27 $(X, Y) :: [L \mapsto M']$ is an assignment [definition of *assignment*, and C10, part 2, from right to left, from 26 and 22].
> > > > > > >
> > > > > > > 28 $[X :: L \mapsto M]$ is an assignment [equality, from 25 and 27].
> > > > > >
> > > > > > > 29 **Case** $Y$ is not an object of the kind of $X.$
> > > > > > >
> > > > > > > 30 $[X :: L \mapsto M]$ is $[L \mapsto M']$ [definition of $[L \mapsto M],$ from the choice in 21 and the case 29].
> > > > > > >
> > > > > > > 31 $[X :: L \mapsto M]$ is an assignment [equality, from 22 and 30].
> > > > > >
> > > > > > 32 $[X :: L \mapsto M]$ is an assignment [by $\curlyvee$ elimination on 23, which ends 24 and 29].
> > > > >
> > > > > 33 $[X :: L \mapsto M]$ is an assignment [by $\bigvee$ elimination on the case 20, twice, which ends 21. The letters $Y$ and $M'$ are not free in this statement].
> > > >
> > > > 34 $[X :: L \mapsto M]$ is an assignment [by $\curlyvee$ elimination on 15, which ends 16 and 20].
> > >
> > > 35 $[X :: L \mapsto M]$ is an assignment for every tuple $M$ [by $\bigwedge$ introduction, which ends 14].
> >
> > 36 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].
>
> 37 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 10].

38 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 9].

39 $H(L)$ for every tuple $L$ [C4, from 7 and 38]. ∎

*Proof of part 2.* Let $K$ be any kind and $\Theta$ any tuple. By C4, where $H(L)$ is: for every $M,$ if $M$ matches
$\bar D(L) \frown (K :: \Theta),$ then the assertion for $L$ and $M.$ This assertion means: for some object $q$ of the
kind $K$ and some tuple $N$ that matches $\bar D(L) \frown \Theta,$ $\mathrm{split}(L, M)$ is $(q, N).$

1 *Base.*

> 2 **Any** tuple $M$ that matches $\bar D(\varepsilon) \frown (K :: \Theta).$
>
> 3 $\bar D(\varepsilon) \frown (K :: \Theta)$ is $K :: \Theta,$ and $\bar D(\varepsilon) \frown \Theta$ is $\Theta$ [definition of $\bar D$ and of $L \frown M$].
>
> 4 $M$ matches $K :: \Theta$ [by $\curlywedge$ elimination on 3, then equality, from 2].
>
> 5 $M$ is $q :: N$ for some object $q$ of the kind $K$ and some tuple $N$ that matches $\Theta$ [definition of *matches*, from above].
>
> > 6 **Some** object $q$ of the kind $K$ and some tuple $N$ that matches $\Theta$ such that $M$ is $q :: N.$
> >
> > 7 $\mathrm{split}(\varepsilon, M)$ is $(q, N)$ [by $\curlywedge$ elimination on the choice in 6, then definition of $\mathrm{split}$].
> >
> > 8 $N$ matches $\bar D(\varepsilon) \frown \Theta$ [by $\curlywedge$ elimination on 3 and on the choice in 6, then equality].
> >
> > 9 The assertion for $\varepsilon$ and $M$ [by $\curlywedge$ elimination on the choice in 6, then $\bigvee$ introduction, twice, from 7 and 8].
>
> 10 The assertion for $\varepsilon$ and $M$ [by $\bigvee$ elimination on 5, twice, which ends 6. The letters $q$ and $N$ are not free in this statement].

11 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

12 *Step.*

> 13 **Any** $X$ and any tuple $L.$
>
> > 14 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 15 **Any** tuple $M$ that matches $\bar D(X :: L) \frown (K :: \Theta).$
> > >
> > > 16 $\bar D(X :: L) \frown (K :: \Theta)$ is $D(X) :: (\bar D(L) \frown (K :: \Theta))$ [definition of $\bar D$ and of $L \frown M$].
> > >
> > > 17 $M$ matches $D(X) :: (\bar D(L) \frown (K :: \Theta))$ [equality, from 15 and 16].
> > >
> > > 18 $M$ is $p :: M'$ for some object $p$ of the kind $D(X)$ and some tuple $M'$ that matches $\bar D(L) \frown (K :: \Theta)$ [definition of *matches*, from above].
> > >
> > > > 19 **Some** object $p$ of the kind $D(X)$ and some tuple $M'$ that matches $\bar D(L) \frown (K :: \Theta)$ such that $M$ is $p :: M'.$
> > > >
> > > > 20 The assertion for $L$ and $M'$ [by $\curlywedge$ elimination on the choice in 19, then $\bigwedge$ elimination, with $M'$ for $M,$ from the supposition 14].
> > > >
> > > > > 21 **Some** object $q$ of the kind $K$ and some tuple $N$ that matches $\bar D(L) \frown \Theta$ such that $\mathrm{split}(L, M')$ is $(q, N).$
> > > > >
> > > > > 22 $\mathrm{split}(X :: L, M)$ is $(q, p :: N)$ [by $\curlywedge$ elimination on the choice in 19 and on the choice in 21, then definition of $\mathrm{split}$].
> > > > >
> > > > > 23 $p :: N$ matches $D(X) :: (\bar D(L) \frown \Theta)$ [by $\curlywedge$ elimination on the choice in 19 and on the choice in 21, then definition of *matches*].
> > > > >
> > > > > 24 $\bar D(X :: L) \frown \Theta$ is $D(X) :: (\bar D(L) \frown \Theta)$ [definition of $\bar D$ and of $L \frown M$].
> > > > >
> > > > > 25 $p :: N$ matches $\bar D(X :: L) \frown \Theta$ [equality, from 23 and 24].
> > > > >
> > > > > 26 The assertion for $X :: L$ and $M$ [by $\curlywedge$ elimination on the choice in 21, then $\bigvee$ introduction, twice, with $p :: N$ for $N,$ from 22 and 25].
> > > >
> > > > 27 The assertion for $X :: L$ and $M$ [by $\bigvee$ elimination on 20, twice, which ends 21. The letters $q$ and $N$ are not free in this statement].
> > >
> > > 28 The assertion for $X :: L$ and $M$ [by $\bigvee$ elimination on 18, twice, which ends 19. The letters $p$ and $M'$ are not free in this statement].
> >
> > 29 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 15].
>
> 30 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 14].

31 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 13].

32 $H(L)$ for every tuple $L$ [C4, from 11 and 31].

33 This holds for every kind $K$ and every tuple $\Theta$ [by $\bigwedge$ introduction, which ends the scope of $K$ and $\Theta$]. ∎

*Proof of part 3.* Let $\alpha$ be any assignment. The proof is by C11, where $H(Y)$ is the statement of part 3 for
$Y.$ "The supposition of part 3" is its second sentence.

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that the supposition of part 3 is true for $Y.$
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \alpha)$ is $0,$ or for some $X,$ $\mathrm{lookup}(Y, \alpha)$ is $(Y, X),$ and $(Y, X)$ is a component of $\alpha$ [definition of *assignment*, and C14, part 3].
> > > >
> > > > > 7 **Case** $\mathrm{lookup}(Y, \alpha)$ is $0.$
> > > > >
> > > > > 8 $0$ is a number [N1].
> > > > >
> > > > > 9 $\lambda$ is a symbol [S2].
> > > > >
> > > > > 10 $\varepsilon$ is a list of every kind [C17, part 1].
> > > > >
> > > > > 11 $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from the case 7, 8, 9 and 10].
> > > >
> > > > > 12 **Case** for some $X,$ $\mathrm{lookup}(Y, \alpha)$ is $(Y, X),$ and $(Y, X)$ is a component of $\alpha.$
> > > > >
> > > > > > 13 **Some** $X$ such that $\mathrm{lookup}(Y, \alpha)$ is $(Y, X),$ and $(Y, X)$ is a component of $\alpha.$
> > > > > >
> > > > > > 14 $Y^\alpha$ is $X$ [by $\curlywedge$ elimination on the choice in 13, then definition of $Y^\alpha$].
> > > > > >
> > > > > > 15 $X$ is an object of the kind of $Y$ [by $\curlywedge$ elimination on the choice in 13, then definition of *assignment*].
> > > > > >
> > > > > > 16 $Y^\alpha$ is an object of the kind of $Y$ [equality, from 14 and 15].
> > > > >
> > > > > 17 $Y^\alpha$ is an object of the kind of $Y$ [by $\bigvee$ elimination on the case 12, which ends 13. The letter $X$ is not free in this statement].
> > > >
> > > > 18 $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 6, which ends 7 and 12].
> > >
> > > > 19 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 20 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > 21 $L$ fits the domain of $F$ [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 20].
> > > > >
> > > > > > 22 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 23 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 20 and 22].
> > > > > >
> > > > > > 24 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 25 Every term that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 20 and 22].
> > > > > >
> > > > > > > 26 **Any** term $F' :: L'$ that stands in $Z.$
> > > > > > >
> > > > > > > 27 $F' :: L'$ stands in $Y$ [by $\bigwedge$ elimination, from 25 and 26].
> > > > > > >
> > > > > > > 28 If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 27].
> > > > > >
> > > > > > 29 The supposition of part 3 is true for $Z$ [by $\bigwedge$ introduction, which ends 26].
> > > > > >
> > > > > > 30 $Z$ is a term, and the supposition of part 3 is true for $Z$ [by $\curlywedge$ introduction, from 23 and 29].
> > > > > >
> > > > > > 31 $Z$ is a component of $Y$ [definition of *component*, from the choice in 20 and 22].
> > > > > >
> > > > > > 32 If 30 is true, then $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, from the supposition 2, 24 and 31].
> > > > > >
> > > > > > 33 $Z^\alpha$ is an object of the kind of $Z$ [by $\Rightarrow$ elimination, from 32 and 30].
> > > > >
> > > > > 34 $Z^\alpha$ is an object of the kind of $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 22].
> > > > >
> > > > > 35 $L^\alpha$ matches the domain of $F$ [the steps of C22, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 21 and 34].
> > > > >
> > > > > 36 If $L^\alpha$ matches the domain of $F,$ then $\hat F(L^\alpha)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, because $Y$ stands in $Y$].
> > > > >
> > > > > 37 $\hat F(L^\alpha)$ is an object of the kind of the codomain of $F$ [by $\Rightarrow$ elimination, from 36 and 35].
> > > > >
> > > > > 38 $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from the choice in 20 and 37].
> > > >
> > > > 39 $Y^\alpha$ is an object of the kind of $Y$ [by $\bigvee$ elimination on the case 19, twice, which ends 20. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 40 $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 4, which ends 5 and 19].
> >
> > 41 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 42 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

43 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

44 $H(Y)$ for every tuple $Y$ [C11, from above].

45 This holds for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends the scope of $\alpha$]. ∎

*Proof of part 4.* The cases are the six rows of the table in §1.1.5.2. Let $F$ be any *given* function symbol, and
let $M$ be any tuple that matches the domain of $F.$

1 The function mark of $F$ is $0,$ or it is the mark for a symbol without a number, or it is $\varepsilon,$ or it is $\texttt{+1},$ or it is $\mathsf v,$ $\mathsf U,$ $\mathsf c$ or $\mathsf r,$ or it is $::$ [the table in §1.1.5.2].

> 2 **Case** it is $0.$
>
> 3 $\hat F(M)$ is $0,$ and the codomain of $F$ is number [the table in §1.1.5.2, from the case 2].
>
> 4 $0$ is a number [N1].
>
> 5 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 3, then equality, from 4].

> 6 **Case** it is the mark for a symbol without a number.
>
> 7 $\hat F(M)$ is this symbol, and the codomain of $F$ is symbol [the table in §1.1.5.2, from the case 6].
>
> 8 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 7, then S2].

> 9 **Case** it is $\varepsilon.$
>
> 10 $\hat F(M)$ is $\varepsilon,$ and the codomain of $F$ is list of $K$ for some kind $K$ [the table in §1.1.5.2, from the case 9].
>
> > 11 **Some** kind $K$ such that the codomain of $F$ is list of $K.$
> >
> > 12 $\varepsilon$ is a list of $K$ [C17, part 1].
> >
> > 13 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 11, then equality, from 12].
>
> 14 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 10, which ends 11. The letter $K$ is not free in this statement].

> 15 **Case** it is $\texttt{+1}.$
>
> 16 The domain of $F$ is $(\text{number}),$ and its codomain is number [the table in §1.1.5.2, from the case 15].
>
> 17 $M$ matches $(\text{number})$ [by $\curlywedge$ elimination on 16, then equality, from the introduction of $M$].
>
> 18 $M$ is $n :: M'$ for some number $n$ and some tuple $M'$ that matches $\varepsilon$ [definition of *matches*, from above].
>
> > 19 **Some** number $n$ and some tuple $M'$ that matches $\varepsilon$ such that $M$ is $n :: M'.$
> >
> > 20 $M'$ is $\varepsilon$ [by $\curlywedge$ elimination on the choice in 19, then definition of *matches*].
> >
> > 21 $M$ is $(n)$ [by $\curlywedge$ elimination on the choice in 19, then equality, from 20].
> >
> > 22 $\hat F(M)$ is $n\texttt{+1}$ [the table in §1.1.5.2, from the case 15 and 21].
> >
> > 23 $n\texttt{+1}$ is a number [by $\curlywedge$ elimination on the choice in 19, then N1].
> >
> > 24 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 16, then equality, from 22 and 23].
>
> 25 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 18, twice, which ends 19. The letters $n$ and $M'$ are not free in this statement].

> 26 **Case** it is $\mathsf v,$ $\mathsf U,$ $\mathsf c$ or $\mathsf r.$
>
> 27 $\hat F(M)$ is an object of the kind of the codomain of $F$ [the steps 16 to 25, with *symbol* for *number* as the codomain, with $\mathsf v_n,$ $\mathsf U_n,$ $\mathsf c_n$ or $\mathsf r_n$ for $n\texttt{+1},$ and with S2 for N1].

> 28 **Case** it is $::.$
>
> 29 For some kind $K,$ the domain of $F$ is $(K, \text{list of } K),$ and its codomain is list of $K$ [the table in §1.1.5.2, from the case 28].
>
> > 30 **Some** kind $K$ such that the domain of $F$ is $(K, \text{list of } K),$ and its codomain is list of $K.$
> >
> > 31 $M$ matches $(K, \text{list of } K)$ [by $\curlywedge$ elimination on the choice in 30, then equality, from the introduction of $M$].
> >
> > 32 $M$ is $p :: M'$ for some object $p$ of the kind $K$ and some tuple $M'$ that matches $(\text{list of } K)$ [definition of *matches*, from above].
> >
> > > 33 **Some** object $p$ of the kind $K$ and some tuple $M'$ that matches $(\text{list of } K)$ such that $M$ is $p :: M'.$
> > >
> > > 34 $M'$ is $s :: M''$ for some list $s$ of $K$ and some tuple $M''$ that matches $\varepsilon$ [by $\curlywedge$ elimination on the choice in 33, then definition of *matches*].
> > >
> > > > 35 **Some** list $s$ of $K$ and some tuple $M''$ that matches $\varepsilon$ such that $M'$ is $s :: M''.$
> > > >
> > > > 36 $M''$ is $\varepsilon$ [by $\curlywedge$ elimination on the choice in 35, then definition of *matches*].
> > > >
> > > > 37 $M$ is $(p, s)$ [by $\curlywedge$ elimination on the choice in 33 and on the choice in 35, then equality, from 36].
> > > >
> > > > 38 $\hat F(M)$ is $p :: s$ [the table in §1.1.5.2, from the case 28 and 37].
> > > >
> > > > 39 $p$ is of the kind $K,$ and $s$ is a list of $K$ [by $\curlywedge$ elimination on the choice in 33 and on the choice in 35, then $\curlywedge$ introduction].
> > > >
> > > > 40 $p :: s$ is a list of $K$ [C17, part 2, from right to left, from above].
> > > >
> > > > 41 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 30, then equality, from 38 and 40].
> > >
> > > 42 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 34, twice, which ends 35. The letters $s$ and $M''$ are not free in this statement].
> >
> > 43 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 32, twice, which ends 33. The letters $p$ and $M'$ are not free in this statement].
>
> 44 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 29, which ends 30. The letter $K$ is not free in this statement].

45 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlyvee$ elimination on 1, five times, which ends 2, 6, 9, 15, 26 and 28].

46 $V(F)$ for every *given* function symbol $F$ [by $\bigwedge$ introduction, twice, which ends the scope of $F$ and $M$]. ∎

*Proof of part 5.* Let $F$ be any function symbol that is introduced by a function definition. Suppose that $V(F')$
for every earlier function symbol $F'$ of $F.$

1 The definition is explicit, or it is by cases or by recursion [Definition 1.3].

> 2 **Case** the definition is explicit. $F :: L$ is the left side of its defining equation, and $X$ the right side.
>
> > 3 **Any** tuple $M$ that matches the domain of $F.$ Let $\alpha$ be $[L \mapsto M].$
> >
> > 4 $\alpha$ is an assignment [part 1].
> >
> > > 5 **Any** term $F' :: L'$ that stands in $X.$
> > >
> > > 6 $F'$ is earlier than $F$ [Definition 1.3, from above].
> > >
> > > 7 $V(F')$ [by $\bigwedge$ elimination, from the supposition of the proof and 6].
> > >
> > > 8 If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L'^\alpha$ for $M,$ from above].
> >
> > 9 This holds for every term $F' :: L'$ that stands in $X$ [by $\bigwedge$ introduction, which ends 5].
> >
> > 10 $X^\alpha$ is an object of the kind of $X$ [part 3, from 4 and 9].
> >
> > 11 $\hat F(M)$ is $X^\alpha$ [definition of the values of $F,$ from 3].
> >
> > 12 The kind of $X$ is the codomain of $F$ [Definition 1.3].
> >
> > 13 $\hat F(M)$ is an object of the kind of the codomain of $F$ [equality, from 10, 11 and 12].
>
> 14 $V(F)$ [by $\bigwedge$ introduction, which ends 3].

> 15 **Case** the definition is by cases or by recursion. That $F$ is *right for* $q$ means: for every tuple $N$ of objects of the kinds of the other arguments, $\hat F\langle q, N \rangle$ is an object of the kind of the codomain of $F.$ In each defining equation, the arguments on the left side are $L_1 \frown (Z :: L_2),$ as in §1.1.6.6, and $L$ is $L_1 \frown L_2.$
>
> 16 The kind of the case argument is number, or it is symbol, or it is list of $K$ for some kind $K$ [definition of *kind*].
>
> > 17 **Case** it is number.
> >
> > 18 $F$ is right for $0$ [the steps 3 to 14, with $N$ for $M,$ $\hat F\langle 0, N \rangle$ for $\hat F(M),$ $L_1 \frown L_2$ for $L,$ and the right side of the equation for $0$ for $X.$ This right side contains no recursive call].
> >
> > > 19 **Any** number $n.$
> > >
> > > > 20 **Suppose** $F$ is right for $n$ (the induction hypothesis).
> > > >
> > > > > 21 **Any** tuple $N$ of objects of the kinds of the other arguments. Let $X$ be the right side of the equation in which $Z$ is $k\texttt{+1},$ and let $L_1,$ $L_2$ and $L$ belong to this equation. Let $\alpha$ be $(k, n) :: [L \mapsto N].$
> > > > >
> > > > > 22 $\alpha$ is an assignment [definition of *assignment*, part 1, and C10, part 2, from right to left].
> > > > >
> > > > > > 23 **Any** term $F' :: L'$ that stands in $X.$
> > > > > >
> > > > > > > 24 **Suppose** $L'^\alpha$ matches the domain of $F'.$
> > > > > > >
> > > > > > > 25 $F'$ is earlier than $F,$ or $F'$ is $F$ [Definition 1.3, from above].
> > > > > > >
> > > > > > > > 26 **Case** $F'$ is earlier than $F.$
> > > > > > > >
> > > > > > > > 27 $V(F')$ [by $\bigwedge$ elimination, from the supposition of the proof and the case 26].
> > > > > > > >
> > > > > > > > 28 $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L'^\alpha$ for $M,$ from 27 and the supposition 24].
> > > > > > >
> > > > > > > > 29 **Case** $F'$ is $F.$
> > > > > > > >
> > > > > > > > 30 $\mathrm{split}(L_1, L')$ is $(k, L'')$ for some $L''$ [§1.1.6.4, condition 1, from the case 29].
> > > > > > > >
> > > > > > > > > 31 **Some** $L''$ such that $\mathrm{split}(L_1, L')$ is $(k, L'').$
> > > > > > > > >
> > > > > > > > > 32 $\mathrm{split}(L_1, L'^\alpha)$ is $(k^\alpha, L''^\alpha)$ [C14, part 9, from the choice in 31].
> > > > > > > > >
> > > > > > > > > 33 $k^\alpha$ is $n$ [definition of $Y^\alpha,$ from 21].
> > > > > > > > >
> > > > > > > > > 34 $\mathrm{split}(L_1, L'^\alpha)$ is $(q, N')$ for some $q$ and some tuple $N'$ of objects of the kinds of the other arguments [part 2, from the supposition 24 and the case 29].
> > > > > > > > >
> > > > > > > > > > 35 **Some** $q$ and some tuple $N'$ of objects of the kinds of the other arguments such that $\mathrm{split}(L_1, L'^\alpha)$ is $(q, N').$
> > > > > > > > > >
> > > > > > > > > > 36 $(k^\alpha, L''^\alpha)$ is $(q, N')$ [by $\curlywedge$ elimination on the choice in 35, then equality, from 32].
> > > > > > > > > >
> > > > > > > > > > 37 $k^\alpha$ is $q,$ and $L''^\alpha$ is $N'$ [C7, part 2, from above].
> > > > > > > > > >
> > > > > > > > > > 38 $\mathrm{split}(L_1, L'^\alpha)$ is $(n, N')$ [by $\curlywedge$ elimination on 37, then equality, from 32 and 33].
> > > > > > > > > >
> > > > > > > > > > 39 $\hat F'(L'^\alpha)$ is $\hat F\langle n, N' \rangle$ [definition of $\hat F\langle q, N \rangle,$ from the supposition 24, the case 29 and 38].
> > > > > > > > > >
> > > > > > > > > > 40 $\hat F\langle n, N' \rangle$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 35, then $\bigwedge$ elimination, with $N'$ for $N,$ from the supposition 20].
> > > > > > > > > >
> > > > > > > > > > 41 $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [equality, from 39, 40 and the case 29].
> > > > > > > > >
> > > > > > > > > 42 $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigvee$ elimination on 34, twice, which ends 35. The letters $q$ and $N'$ are not free in this statement].
> > > > > > > >
> > > > > > > > 43 $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigvee$ elimination on 30, which ends 31. The letter $L''$ is not free in this statement].
> > > > > > >
> > > > > > > 44 $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\curlyvee$ elimination on 25, which ends 26 and 29].
> > > > > >
> > > > > > 45 If $L'^\alpha$ matches the domain of $F',$ then $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\Rightarrow$ introduction, which ends 24].
> > > > >
> > > > > 46 This holds for every term $F' :: L'$ that stands in $X$ [by $\bigwedge$ introduction, which ends 23].
> > > > >
> > > > > 47 $X^\alpha$ is an object of the kind of $X$ [part 3, from 22 and 46].
> > > > >
> > > > > 48 $\hat F\langle n\texttt{+1}, N \rangle$ is $X^\alpha$ [definition of $\hat F\langle q, N \rangle,$ from 21].
> > > > >
> > > > > 49 The kind of $X$ is the codomain of $F$ [Definition 1.3].
> > > > >
> > > > > 50 $\hat F\langle n\texttt{+1}, N \rangle$ is an object of the kind of the codomain of $F$ [equality, from 47, 48 and 49].
> > > >
> > > > 51 $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, which ends 21].
> > >
> > > 52 If $F$ is right for $n,$ then $F$ is right for $n\texttt{+1}$ [by $\Rightarrow$ introduction, which ends 20].
> >
> > 53 For every number $n,$ if $F$ is right for $n,$ then $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, which ends 19].
> >
> > 54 $F$ is right for every number $q$ [N2, from 18 and 53].
> >
> > 55 $F$ is right for every $q$ of the kind of the case argument [equality, from the case 17 and 54].
>
> > 56 **Case** it is symbol.
> >
> > > 57 **Any** symbol $q.$
> > >
> > > 58 $q$ is $\hat G(\varepsilon)$ for some *given* function symbol $G,$ or $q$ is $\hat G((n))$ for some *given* function symbol $G$ and some number $n$ [S2, and the table in §1.1.5.2].
> > >
> > > > 59 **Case** $q$ is $\hat G(\varepsilon)$ for some *given* function symbol $G.$
> > > >
> > > > > 60 **Some** *given* function symbol $G$ such that $q$ is $\hat G(\varepsilon).$
> > > > >
> > > > > 61 $F$ is right for $q$ [the steps 3 to 14, with $N$ for $M,$ $\hat F\langle q, N \rangle$ for $\hat F(M),$ $L_1 \frown L_2$ for $L,$ and the right side of the equation in which $Z$ is $G :: \varepsilon$ for $X.$ This right side contains no recursive call].
> > > >
> > > > 62 $F$ is right for $q$ [by $\bigvee$ elimination on the case 59, which ends 60. The letter $G$ is not free in this statement].
> > >
> > > > 63 **Case** $q$ is $\hat G((n))$ for some *given* function symbol $G$ and some number $n.$
> > > >
> > > > > 64 **Some** *given* function symbol $G$ and some number $n$ such that $q$ is $\hat G((n)).$
> > > > >
> > > > > 65 $F$ is right for $q$ [the steps 3 to 14, with $N$ for $M,$ $\hat F\langle q, N \rangle$ for $\hat F(M),$ $L_1 \frown L_2$ for $L,$ the right side of the equation in which $Z$ is $G :: (k)$ for $X,$ and $(k, n) :: [L_1 \frown L_2 \mapsto N]$ for $\alpha,$ which is an assignment as in 22. This right side contains no recursive call].
> > > >
> > > > 66 $F$ is right for $q$ [by $\bigvee$ elimination on the case 63, twice, which ends 64. The letters $G$ and $n$ are not free in this statement].
> > >
> > > 67 $F$ is right for $q$ [by $\curlyvee$ elimination on 58, which ends 59 and 63].
> >
> > 68 $F$ is right for every symbol $q$ [by $\bigwedge$ introduction, which ends 57].
> >
> > 69 $F$ is right for every $q$ of the kind of the case argument [equality, from the case 56 and 68].
>
> > 70 **Case** it is list of $K$ for some kind $K.$
> >
> > > 71 **Some** kind $K$ such that the kind of the case argument is list of $K.$
> > >
> > > 72 $F$ is right for every list $q$ of $K$ [the steps 18 to 54, with $\varepsilon$ for $0,$ $p :: s$ for $k\texttt{+1},$ $s$ for $k,$ "**Any** object $p'$ of the kind $K$ and any list $s'$ of $K$" for 19, $p' :: s'$ for $n\texttt{+1},$ $s'$ for $n,$ $(p, p') :: ((s, s') :: [L \mapsto N])$ for $\alpha,$ and C19 for N2].
> > >
> > > 73 $F$ is right for every $q$ of the kind of the case argument [equality, from the choice in 71 and 72].
> >
> > 74 $F$ is right for every $q$ of the kind of the case argument [by $\bigvee$ elimination on the case 70, which ends 71. The letter $K$ is not free in this statement].
>
> 75 $F$ is right for every $q$ of the kind of the case argument [by $\curlyvee$ elimination on 16, twice, which ends 17, 56 and 70].
>
> > 76 **Any** tuple $M$ that matches the domain of $F.$
> >
> > 77 $\hat F(M)$ is $\hat F\langle q, N \rangle$ for some $q$ of the kind of the case argument and some tuple $N$ of objects of the kinds of the other arguments [part 2, and definition of $\hat F\langle q, N \rangle,$ from above].
> >
> > > 78 **Some** $q$ of the kind of the case argument and some tuple $N$ of objects of the kinds of the other arguments such that $\hat F(M)$ is $\hat F\langle q, N \rangle.$
> > >
> > > 79 $\hat F\langle q, N \rangle$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 78, then $\bigwedge$ elimination, twice, from 75].
> > >
> > > 80 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 78, then equality, from 79].
> >
> > 81 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 77, twice, which ends 78. The letters $q$ and $N$ are not free in this statement].
>
> 82 $V(F)$ [by $\bigwedge$ introduction, which ends 76].

83 $V(F)$ [by $\curlyvee$ elimination on 1, which ends 2 and 15].

84 If $V(F')$ for every earlier function symbol $F'$ of $F,$ then $V(F)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

85 This holds for every function symbol $F$ that is introduced by a function definition [by $\bigwedge$ introduction, which ends the scope of $F$]. ∎

*Proof of part 6.* By N2, where $H(n)$ is: $V(F)$ for every *given* function symbol $F,$ and for those of the first
$n$ function definitions. Definitions that differ only in the kinds (§1.1.6.5) count as one here.

1 *Base.*

2 $H(0)$ [part 4].

3 *Step.*

> 4 **Any** number $n.$
>
> > 5 **Suppose** $H(n)$ (the induction hypothesis).
> >
> > 6 $V(F)$ for the function symbols $F$ of the next function definition, if there is one [part 5, from the supposition 5].
> >
> > 7 $H(n\texttt{+1})$ [by $\curlywedge$ elimination on the supposition 5, then $\curlywedge$ introduction, from 6].
>
> 8 If $H(n),$ then $H(n\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

9 For every $n,$ if $H(n),$ then $H(n\texttt{+1})$ [by $\bigwedge$ introduction, which ends 4].

10 $H(n)$ for every number $n$ [N2, from 2 and 9].

> 11 **Any** function symbol $F.$
>
> 12 For some number $n,$ $F$ is *given* or belongs to the first $n$ function definitions [§1.1.6.1].
>
> > 13 **Some** number $n$ such that $F$ is *given* or belongs to the first $n$ function definitions.
> >
> > 14 $H(n)$ [by $\bigwedge$ elimination, from 10].
> >
> > 15 $V(F)$ [by $\bigwedge$ elimination, from 14 and the choice in 13].
>
> 16 $V(F)$ [by $\bigvee$ elimination on 12, which ends 13. The letter $n$ is not free in this statement].

17 $V(F)$ for every function symbol $F$ [by $\bigwedge$ introduction, which ends 11]. ∎

*Proof of part 7.*

> 1 **Any** term $Y$ and any assignment $\alpha.$
>
> > 2 **Any** term $F' :: L$ that stands in $Y.$
> >
> > 3 $V(F')$ [part 6].
> >
> > 4 If $L^\alpha$ matches the domain of $F',$ then $\hat F'(L^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L^\alpha$ for $M,$ from above].
>
> 5 This holds for every term $F' :: L$ that stands in $Y$ [by $\bigwedge$ introduction, which ends 2].
>
> 6 $Y^\alpha$ is an object of the kind of $Y$ [part 3, from above].

7 This holds for every term $Y$ and every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 1].

> 8 **Any** term $F :: L$ and any assignment $\alpha.$
>
> 9 $L$ fits the domain of $F,$ and every component of $L$ is a term [C21, part 3, from above].
>
> > 10 **Any** component $Z$ of $L.$
> >
> > 11 $Z$ is a term [by $\curlywedge$ elimination on 9, then $\bigwedge$ elimination, from 10].
> >
> > 12 $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, twice, from 7 and 11].
>
> 13 This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
>
> 14 $L^\alpha$ matches the domain of $F$ [the steps of C22, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 9 and 13].

15 This holds for every term $F :: L$ and every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 8].

16 For every assignment $\alpha,$ $Y^\alpha$ is an object of the kind of $Y$ for every term $Y,$ and $L^\alpha$ matches the domain of $F$ for every term $F :: L$ [by $\curlywedge$ introduction, from 7 and 15]. ∎

#### 1.1.6.8 True equations

**C24 (true equations).** Let $\alpha$ and $\beta$ be assignments, $Y$ a term, and $\sigma$ a replacement.

1. If $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha$ is $Y^\beta.$
2. If $k$ is a component of a tuple $L$ of letters for objects, then the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$
3. If $\beta$ is $\sigma^\alpha \frown \alpha,$ then $Y[\sigma]^\alpha$ is $Y^\beta.$ Here, $\sigma^\alpha$ is $\sigma$ with $(k, X^\alpha)$ in place of each pair $(k, X).$
4. Every defining equation is *true* (Definition 1.2).
5. Every instance of a true equation is true.

*Proof of part 1.* Let $\alpha$ and $\beta$ be any assignments. The proof is by C11, where $H(Y)$ is: if $Y$ is a
term, and $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha$ is $Y^\beta.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Y.$
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $Y$ stands in $Y$ [definition of *stands in*].
> > > >
> > > > 7 $Y^\alpha$ is $Y^\beta$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, with $Y$ for $k,$ from 6].
> > >
> > > > 8 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > > 10 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 11 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 9 and 10].
> > > > > >
> > > > > > 12 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 13 Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 9 and 10].
> > > > > >
> > > > > > > 14 **Any** letter $k$ that stands in $Z.$
> > > > > > >
> > > > > > > 15 $k$ stands in $Y$ [by $\bigwedge$ elimination, from 13 and 14].
> > > > > > >
> > > > > > > 16 $k^\alpha$ is $k^\beta$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 15].
> > > > > >
> > > > > > 17 $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, which ends 14].
> > > > > >
> > > > > > 18 $Z$ is a component of $Y$ [definition of *component*, from the choice in 9 and 10].
> > > > > >
> > > > > > 19 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 12 and 18].
> > > > > >
> > > > > > 20 $Z$ is a term, and $k^\alpha$ is $k^\beta$ for every letter $k$ that stands in $Z$ [by $\curlywedge$ introduction, from 11 and 17].
> > > > > >
> > > > > > 21 $Z^\alpha$ is $Z^\beta$ [by $\Rightarrow$ elimination, from 19 and 20].
> > > > >
> > > > > 22 $Z^\alpha$ is $Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > > > >
> > > > > 23 $L^\alpha$ is $L^\beta$ [C13, part 1, from above].
> > > > >
> > > > > 24 $Y^\alpha$ is $Y^\beta$ [definition of $Y^\alpha,$ from the choice in 9 and 23].
> > > >
> > > > 25 $Y^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 26 $Y^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 27 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 28 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

29 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

30 $H(Y)$ for every tuple $Y$ [C11, from above].

31 This holds for all assignments $\alpha$ and $\beta$ [by $\bigwedge$ introduction, which ends the scope of $\alpha$ and $\beta$]. ∎

*Proof of part 2.* Let $\alpha$ be any assignment. By C4, where $H(L)$ is: if every component of $L$ is a letter for
objects, then for every component $k$ of $L,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$

1 *Base.*

2 For every component $k$ of $\varepsilon,$ the value of $k$ under $[\varepsilon \mapsto \varepsilon^\alpha]$ is $k^\alpha$ [C10, part 1].

3 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

4 *Step.*

> 5 **Any** $X$ and any tuple $L.$
>
> > 6 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 7 **Suppose** every component of $X :: L$ is a letter for objects.
> > >
> > > 8 $X$ is a letter for objects, and every component of $L$ is a letter for objects [C10, part 2, from left to right, from the supposition 7].
> > >
> > > 9 For every component $k$ of $L,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [by $\curlywedge$ elimination on 8, then $\Rightarrow$ elimination, from the supposition 6].
> > >
> > > 10 $X^\alpha$ is an object of the kind of $X$ [by $\curlywedge$ elimination on 8, then C23, part 7].
> > >
> > > 11 $(X :: L)^\alpha$ is $X^\alpha :: L^\alpha$ [definition of $L^\alpha$].
> > >
> > > 12 $[X :: L \mapsto X^\alpha :: L^\alpha]$ is $(X, X^\alpha) :: [L \mapsto L^\alpha]$ [definition of $[L \mapsto M],$ from 10].
> > >
> > > 13 $[X :: L \mapsto (X :: L)^\alpha]$ is $(X, X^\alpha) :: [L \mapsto L^\alpha]$ [equality, from 11 and 12].
> > >
> > > > 14 **Any** component $k$ of $X :: L.$
> > > >
> > > > 15 $X$ is $k,$ or $X$ is not $k$ [C9].
> > > >
> > > > > 16 **Case** $X$ is $k.$
> > > > >
> > > > > 17 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $X^\alpha$ [definition of $Y^\alpha,$ from 13 and the case 16].
> > > > >
> > > > > 18 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [equality, from 17 and the case 16].
> > > >
> > > > > 19 **Case** $X$ is not $k.$
> > > > >
> > > > > 20 $k$ is $X,$ or $k$ is a component of $L$ [definition of *component*, from 14].
> > > > >
> > > > > > 21 **Case** $k$ is $X.$
> > > > > >
> > > > > > 22 $X$ is $k$ [equality, from the case 21].
> > > > > >
> > > > > > 23 $\sharp$ [by $\Rightarrow$ elimination, from the case 19 (definitional) and 22].
> > > > > >
> > > > > > 24 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\sharp$ elimination, from above].
> > > > >
> > > > > > 25 **Case** $k$ is a component of $L.$
> > > > > >
> > > > > > 26 The value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [by $\bigwedge$ elimination, from 9 and the case 25].
> > > > > >
> > > > > > 27 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is its value under $[L \mapsto L^\alpha]$ [definition of $Y^\alpha,$ from 13 and the case 19].
> > > > > >
> > > > > > 28 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [equality, from 26 and 27].
> > > > >
> > > > > 29 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\curlyvee$ elimination on 20, which ends 21 and 25].
> > > >
> > > > 30 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\curlyvee$ elimination on 15, which ends 16 and 19].
> > >
> > > 31 This holds for every component $k$ of $X :: L$ [by $\bigwedge$ introduction, which ends 14].
> >
> > 32 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].
>
> 33 If $H(L),$ then $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].

34 For every $X$ and every tuple $L,$ if $H(L),$ then $H(X :: L)$ [by $\bigwedge$ introduction, which ends 5].

35 $H(L)$ for every tuple $L$ [C4, from 3 and 34].

36 This holds for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends the scope of $\alpha$]. ∎

*Proof of part 3.* Let $\alpha$ and $\beta$ be any assignments and $\sigma$ any replacement, where $\beta$ is
$\sigma^\alpha \frown \alpha.$ The proof is by C11, where $H(Y)$ is: if $Y$ is a term, then $Y[\sigma]^\alpha$ is $Y^\beta.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term.
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1, from the supposition 3].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \sigma)$ is $0,$ or for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma$ [definition of *replacement*, and C14, part 3].
> > > >
> > > > > 7 **Case** $\mathrm{lookup}(Y, \sigma)$ is $0.$
> > > > >
> > > > > 8 $\mathrm{lookup}(Y, \sigma^\alpha)$ is $0$ [definition of *replacement*, and C14, part 6, from the case 7].
> > > > >
> > > > > 9 $\mathrm{lookup}(Y, \beta)$ is $\mathrm{lookup}(Y, \alpha)$ [C14, parts 4 and 5, from above].
> > > > >
> > > > > 10 $Y^\beta$ is $Y^\alpha$ [definition of $Y^\alpha,$ from above].
> > > > >
> > > > > 11 $Y[\sigma]$ is $Y$ [definition of $Y[\sigma],$ from the case 7].
> > > > >
> > > > > 12 $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 10 and 11].
> > > >
> > > > > 13 **Case** for some $X,$ $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
> > > > >
> > > > > > 14 **Some** $X$ such that $\mathrm{lookup}(Y, \sigma)$ is $(Y, X),$ and $(Y, X)$ is a component of $\sigma.$
> > > > > >
> > > > > > 15 $\mathrm{lookup}(Y, \sigma^\alpha)$ is $(Y, X^\alpha)$ [by $\curlywedge$ elimination on the choice in 14, then definition of *replacement*, and C14, part 6].
> > > > > >
> > > > > > 16 $(Y, X^\alpha)$ is a tuple [T1], so $(Y, X^\alpha)$ is not $0$ [C8, part 3].
> > > > > >
> > > > > > 17 $\mathrm{lookup}(Y, \sigma^\alpha)$ is not $0$ [equality, from 15 and 16].
> > > > > >
> > > > > > 18 $\mathrm{lookup}(Y, \beta)$ is $\mathrm{lookup}(Y, \sigma^\alpha)$ [C14, parts 4 and 5, from above].
> > > > > >
> > > > > > 19 $\mathrm{lookup}(Y, \beta)$ is $(Y, X^\alpha)$ [equality, from 15 and 18].
> > > > > >
> > > > > > 20 $Y^\beta$ is $X^\alpha$ [definition of $Y^\alpha,$ from above].
> > > > > >
> > > > > > 21 $Y[\sigma]$ is $X$ [by $\curlywedge$ elimination on the choice in 14, then definition of $Y[\sigma]$].
> > > > > >
> > > > > > 22 $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 20 and 21].
> > > > >
> > > > > 23 $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination on the case 13, which ends 14. The letter $X$ is not free in this statement].
> > > >
> > > > 24 $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 6, which ends 7 and 13].
> > >
> > > > 25 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 26 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > > 27 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 28 $Z$ is a term [C21, part 3, from the supposition 3, the choice in 26 and 27].
> > > > > >
> > > > > > 29 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 30 $Z$ is a component of $Y$ [definition of *component*, from the choice in 26 and 27].
> > > > > >
> > > > > > 31 If $Z$ is a term, then $Z[\sigma]^\alpha$ is $Z^\beta$ [by $\bigwedge$ elimination, from the supposition 2, 29 and 30].
> > > > > >
> > > > > > 32 $Z[\sigma]^\alpha$ is $Z^\beta$ [by $\Rightarrow$ elimination, from 31 and 28].
> > > > >
> > > > > 33 $Z[\sigma]^\alpha$ is $Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 27].
> > > > >
> > > > > 34 $L[\sigma]^\alpha$ is $L^\beta$ [the steps of C13, part 1, with $Z[\sigma]^\alpha$ and $Z^\beta$ for $D(Z)$ and $E(Z),$ and $L[\sigma]^\alpha$ and $L^\beta$ for $\bar D(L)$ and $\bar E(L),$ from above].
> > > > >
> > > > > 35 $Y[\sigma]^\alpha$ is $\hat F(L[\sigma]^\alpha)$ [definition of $Y[\sigma]$ and of $Y^\alpha,$ from the choice in 26].
> > > > >
> > > > > 36 $Y^\beta$ is $\hat F(L^\beta)$ [definition of $Y^\alpha,$ from the choice in 26].
> > > > >
> > > > > 37 $Y[\sigma]^\alpha$ is $Y^\beta$ [equality, from 34, 35 and 36].
> > > >
> > > > 38 $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\bigvee$ elimination on the case 25, twice, which ends 26. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 39 $Y[\sigma]^\alpha$ is $Y^\beta$ [by $\curlyvee$ elimination on 4, which ends 5 and 25].
> >
> > 40 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 41 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

42 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

43 $H(Y)$ for every tuple $Y$ [C11, from above].

44 This holds for all assignments $\alpha$ and $\beta$ and every replacement $\sigma$ for which $\beta$ is $\sigma^\alpha \frown \alpha$ [by $\bigwedge$ introduction, which ends the scope of $\alpha,$ $\beta$ and $\sigma$]. ∎

*Proof of part 4.* Let $Y = X$ be any defining equation of a function symbol $F,$ and $L$ the tuple of the letters
that are arguments in $Y.$

> 1 **Any** assignment $\alpha.$
>
> 2 The equation belongs to an explicit definition, or to a definition by cases or by recursion [Definition 1.3].
>
> > 3 **Case** it belongs to an explicit definition.
> >
> > 4 $L^\alpha$ matches the domain of $F$ [C23, part 7, because $Y$ is the term $F :: L$].
> >
> > 5 $Y^\alpha$ is $\hat F(L^\alpha)$ [definition of $Y^\alpha$].
> >
> > 6 $Y^\alpha$ is the value of $X$ under $[L \mapsto L^\alpha]$ [definition of the values of $F,$ from 4 and 5].
> >
> > 7 $[L \mapsto L^\alpha]$ is an assignment [C23, part 1].
> >
> > 8 Every letter that stands in $X$ is a component of $L$ [Definition 1.3].
> >
> > > 9 **Any** letter $k$ that stands in $X.$
> > >
> > > 10 $k$ is a component of $L$ [by $\bigwedge$ elimination, from 8 and 9].
> > >
> > > 11 The value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [part 2, from above].
> >
> > 12 This holds for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, which ends 9].
> >
> > 13 The value of $X$ under $[L \mapsto L^\alpha]$ is $X^\alpha$ [part 1, from 7 and 12].
> >
> > 14 $Y^\alpha$ is $X^\alpha$ [equality, from 6 and 13].
>
> > 15 **Case** it belongs to a definition by cases or by recursion. The arguments in $Y$ are $L_1 \frown (Z :: L_2),$ where $Z$ is the case argument or recursion argument, as in §1.1.6.6. So $L$ is $L_1 \frown L_2.$ Let $L'$ be the tuple of the letters in $Z,$ and let $M$ be $(L_1 \frown (Z :: L_2))^\alpha.$
> >
> > 16 $M$ matches the domain of $F$ [C23, part 7, because $Y$ is the term $F :: (L_1 \frown (Z :: L_2))$].
> >
> > 17 $\mathrm{split}(L_1, L_1 \frown (Z :: L_2))$ is $(Z, L)$ [C14, part 8].
> >
> > 18 $\mathrm{split}(L_1, M)$ is $(Z^\alpha, L^\alpha)$ [C14, part 9, from above].
> >
> > 19 $Y^\alpha$ is $\hat F(M)$ [definition of $Y^\alpha$].
> >
> > 20 $Y^\alpha$ is $\hat F\langle Z^\alpha, L^\alpha \rangle$ [definition of $\hat F\langle q, N \rangle,$ from 16, 18 and 19].
> >
> > 21 $Z$ is $G :: \varepsilon$ for some *given* function symbol $G,$ or $Z$ is $G :: (k)$ for some *given* function symbol $G$ and some letter $k,$ or $Z$ is $G :: (p, s)$ for some *given* function symbol $G$ and some letters $p$ and $s$ [Definition 1.3, and the tables in §1.1.6.3 and §1.1.5.2].
> >
> > > 22 **Case** $Z$ is $G :: \varepsilon$ for some *given* function symbol $G.$
> > >
> > > > 23 **Some** *given* function symbol $G$ such that $Z$ is $G :: \varepsilon.$
> > > >
> > > > 24 $L'$ is $\varepsilon$ [definition of $L',$ from the choice in 23].
> > > >
> > > > 25 $Z^\alpha$ is $\hat G(\varepsilon)$ [definition of $Y^\alpha,$ from the choice in 23].
> > > >
> > > > 26 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L \mapsto L^\alpha]$ [definition of $\hat F\langle q, N \rangle,$ with $L^\alpha$ for $N,$ from above. By the table in §1.1.6.6, $Y = X$ is the equation for $Z^\alpha$].
> > > >
> > > > 27 $L' \frown L$ is $L$ [definition of $\frown,$ from 24].
> > > >
> > > > 28 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 26 and 27].
> > >
> > > 29 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\bigvee$ elimination on the case 22, which ends 23. The letter $G$ is not free in this statement].
> >
> > > 30 **Case** $Z$ is $G :: (k)$ for some *given* function symbol $G$ and some letter $k.$
> > >
> > > > 31 **Some** *given* function symbol $G$ and some letter $k$ such that $Z$ is $G :: (k).$
> > > >
> > > > 32 $L'$ is $(k)$ [definition of $L',$ from the choice in 31].
> > > >
> > > > 33 $k^\alpha$ is an object of the kind of $k$ [C23, part 7].
> > > >
> > > > 34 $Z^\alpha$ is $\hat G((k^\alpha))$ [definition of $Y^\alpha,$ from the choice in 31].
> > > >
> > > > 35 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $(k, k^\alpha) :: [L \mapsto L^\alpha]$ [definition of $\hat F\langle q, N \rangle,$ with $k^\alpha$ for $n$ and $L^\alpha$ for $N,$ from above. By the table in §1.1.6.6, $Y = X$ is the equation for $Z^\alpha$].
> > > >
> > > > 36 $[(k) \frown L \mapsto ((k) \frown L)^\alpha]$ is $(k, k^\alpha) :: [L \mapsto L^\alpha]$ [definitions of $\frown,$ $L^\alpha$ and $[L \mapsto M],$ from 33].
> > > >
> > > > 37 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 32, 35 and 36].
> > >
> > > 38 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\bigvee$ elimination on the case 30, twice, which ends 31. The letters $G$ and $k$ are not free in this statement].
> >
> > > 39 **Case** $Z$ is $G :: (p, s)$ for some *given* function symbol $G$ and some letters $p$ and $s.$
> > >
> > > > 40 **Some** *given* function symbol $G$ and some letters $p$ and $s$ such that $Z$ is $G :: (p, s).$
> > > >
> > > > 41 $L'$ is $(p, s)$ [definition of $L',$ from the choice in 40].
> > > >
> > > > 42 $p^\alpha$ is an object of the kind of $p,$ and $s^\alpha$ is an object of the kind of $s$ [C23, part 7].
> > > >
> > > > 43 $Z^\alpha$ is $\hat G((p^\alpha, s^\alpha))$ [definition of $Y^\alpha,$ from the choice in 40].
> > > >
> > > > 44 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $(p, p^\alpha) :: ((s, s^\alpha) :: [L \mapsto L^\alpha])$ [definition of $\hat F\langle q, N \rangle,$ with $p^\alpha$ for $p',$ $s^\alpha$ for $s'$ and $L^\alpha$ for $N,$ from above. By the table in §1.1.6.6, $Y = X$ is the equation for $Z^\alpha$].
> > > >
> > > > 45 $[(p, s) \frown L \mapsto ((p, s) \frown L)^\alpha]$ is $(p, p^\alpha) :: ((s, s^\alpha) :: [L \mapsto L^\alpha])$ [definitions of $\frown,$ $L^\alpha$ and $[L \mapsto M],$ from 42].
> > > >
> > > > 46 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 41, 44 and 45].
> > >
> > > 47 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\bigvee$ elimination on the case 39, three times, which ends 40. The letters $G,$ $p$ and $s$ are not free in this statement].
> >
> > 48 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\curlyvee$ elimination on 21, twice, which ends 22, 30 and 39].
> >
> > 49 $Y^\alpha$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 20 and 48].
> >
> > 50 $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is an assignment [C23, part 1].
> >
> > 51 Every letter that stands in $X$ is a component of $L'$ or of $L$ [Definition 1.3].
> >
> > > 52 **Any** letter $k$ that stands in $X.$
> > >
> > > 53 $k$ is a component of $L'$ or of $L$ [by $\bigwedge$ elimination, from 51 and 52].
> > >
> > > 54 $k$ is a component of $L' \frown L$ [C14, part 1, from right to left, from above].
> > >
> > > 55 The value of $k$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $k^\alpha$ [part 2, from above].
> >
> > 56 This holds for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, which ends 52].
> >
> > 57 The value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $X^\alpha$ [part 1, from 50 and 56].
> >
> > 58 $Y^\alpha$ is $X^\alpha$ [equality, from 49 and 57].
>
> 59 $Y^\alpha$ is $X^\alpha$ [by $\curlyvee$ elimination on 2, which ends 3 and 15].

60 $Y^\alpha$ is $X^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 1].

61 $Y = X$ is true [Definition 1.2, from above].

62 This holds for every defining equation $Y = X$ of every function symbol $F$ [by $\bigwedge$ introduction, which ends the scope of $Y = X$ and $F$]. ∎

*Proof of part 5.* Let $X = Y$ be any equation, and $\sigma$ any replacement. Suppose that $X = Y$ is true.

> 1 **Any** assignment $\alpha.$ Let $\beta$ be $\sigma^\alpha \frown \alpha.$
>
> > 2 **Any** component $W$ of $\beta.$
> >
> > 3 $W$ is a component of $\sigma^\alpha$ or of $\alpha$ [C14, part 1, from left to right, from above].
> >
> > > 4 **Case** $W$ is a component of $\sigma^\alpha.$
> > >
> > > 5 $W$ is $(k, Z^\alpha)$ for some component $(k, Z)$ of $\sigma$ [definition of $\sigma^\alpha,$ and C13, part 4, from the case 4].
> > >
> > > > 6 **Some** component $(k, Z)$ of $\sigma$ such that $W$ is $(k, Z^\alpha).$
> > > >
> > > > 7 $k$ is a letter for objects, and $Z$ is a term of its kind [by $\curlywedge$ elimination on the choice in 6, then definition of *replacement*].
> > > >
> > > > 8 $Z^\alpha$ is an object of the kind of $Z$ [by $\curlywedge$ elimination on 7, then C23, part 7].
> > > >
> > > > 9 $Z^\alpha$ is an object of the kind of $k$ [by $\curlywedge$ elimination on 7, then equality, from 8].
> > > >
> > > > 10 $W$ is a pair of a letter for objects and an object of its kind [by $\curlywedge$ elimination on the choice in 6 and on 7, then $\bigvee$ introduction, twice, from 9].
> > >
> > > 11 $W$ is a pair of a letter for objects and an object of its kind [by $\bigvee$ elimination on 5, twice, which ends 6. The letters $k$ and $Z$ are not free in this statement].
> >
> > > 12 **Case** $W$ is a component of $\alpha.$
> > >
> > > 13 $W$ is a pair of a letter for objects and an object of its kind [definition of *assignment*, from the case 12].
> >
> > 14 $W$ is a pair of a letter for objects and an object of its kind [by $\curlyvee$ elimination on 3, which ends 4 and 12].
>
> 15 This holds for every component $W$ of $\beta$ [by $\bigwedge$ introduction, which ends 2].
>
> 16 $\beta$ is an assignment [definition of *assignment*, from above].
>
> 17 $X[\sigma]^\alpha$ is $X^\beta$ [part 3, from 1].
>
> 18 $Y[\sigma]^\alpha$ is $Y^\beta$ [part 3, from 1].
>
> 19 $X^\beta$ is $Y^\beta$ [Definition 1.2, from the supposition of the proof and 16].
>
> 20 $X[\sigma]^\alpha$ is $Y[\sigma]^\alpha$ [equality, from 17, 18 and 19].

21 $X[\sigma]^\alpha$ is $Y[\sigma]^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 1].

22 $X[\sigma] = Y[\sigma]$ is true [Definition 1.2, from above].

23 If $X = Y$ is true, then $X[\sigma] = Y[\sigma]$ is true [by $\Rightarrow$ introduction, which ends the supposition of the proof].

24 This holds for every equation $X = Y$ and every replacement $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $X = Y$ and $\sigma$]. ∎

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

*Proof of part 1.* In $(\sharp)$ and in step 1, $\sharp$ is the mark. In step 4, $\sharp$ is what this step says
(§1.1.1.2). Let $\varphi$ be any of the six marks, and let $X$ and $Y$ be anything. Suppose that $(\sharp)$ is
$(\varphi, X, Y).$

1 $\sharp$ is $\varphi,$ and $\varepsilon$ is $(X, Y)$ [C7, part 1, from left to right, from the supposition of the proof, because $(\sharp)$ is $\sharp :: \varepsilon,$ and $(\varphi, X, Y)$ is $\varphi :: (X, Y)$].

2 $\varepsilon$ is $(X, Y)$ [by $\curlywedge$ elimination, from above].

3 $(X, Y)$ is not $\varepsilon$ [C6], so $\varepsilon$ is not $(X, Y)$ [C8, part 1].

4 $\sharp$ [by $\Rightarrow$ elimination, from 3 (definitional) and 2].

5 $(\sharp)$ is not $(\varphi, X, Y)$ [by definitional $\Rightarrow$ introduction, which ends the supposition of the proof].

6 This holds for all $\varphi,$ $X$ and $Y$ [by $\bigwedge$ introduction, which ends the scope of $\varphi,$ $X$ and $Y$]. ∎

*Proof of part 2.* Let $\varphi$ and $\varphi'$ be any of the six marks, and let $X,$ $Y,$ $X'$ and $Y'$ be anything.
Suppose that $\varphi$ is not $\varphi'.$ Suppose that $(\varphi, X, Y)$ is $(\varphi', X', Y').$

1 $\varphi$ is $\varphi',$ $X$ is $X',$ and $Y$ is $Y'$ [C7, part 3, from the second supposition of the proof].

2 $\varphi$ is $\varphi'$ [by $\curlywedge$ elimination, from above].

3 $\sharp$ [by $\Rightarrow$ elimination, from the first supposition of the proof (definitional) and 2].

4 $(\varphi, X, Y)$ is not $(\varphi', X', Y')$ [by definitional $\Rightarrow$ introduction, which ends the second supposition of the proof].

5 If $\varphi$ is not $\varphi',$ then $(\varphi, X, Y)$ is not $(\varphi', X', Y')$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

6 This holds for all $\varphi,$ $\varphi',$ $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, which ends the scope of $\varphi,$ $\varphi',$ $X,$ $Y,$ $X'$ and $Y'$]. ∎

*Proof of part 3.* Let $\varphi$ be any of the six marks, and let $X,$ $Y,$ $X'$ and $Y'$ be anything. Suppose that
$(\varphi, X, Y)$ is $(\varphi, X', Y').$

1 $\varphi$ is $\varphi,$ $X$ is $X',$ and $Y$ is $Y'$ [C7, part 3, from the supposition of the proof].

2 $X$ is $X',$ and $Y$ is $Y'$ [by $\curlywedge$ elimination, from above].

3 If $(\varphi, X, Y)$ is $(\varphi, X', Y'),$ then $X$ is $X',$ and $Y$ is $Y'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

4 This holds for all $\varphi,$ $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, which ends the scope of $\varphi,$ $X,$ $Y,$ $X'$ and $Y'$]. ∎

---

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

1 *Base.*

2 $H(0)$ [definition of $\mathrm{sum}$].

3 *Step.*

> 4 **Any** number $k.$
>
> > 5 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > 6 $\mathrm{sum}(k\texttt{+1}, 0)$ is $\mathrm{sum}(k, 0)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 7 $H(k\texttt{+1})$ [equality, from the supposition 5 and 6].
>
> 8 If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

9 For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, which ends 4].

10 $H(k)$ for every number $k$ [N2, from 2 and 9]. ∎

*Proof of part 2.* Let $k$ be any number. By N2, where $H(j)$ is: $\mathrm{sum}(j, k\texttt{+1})$ is
$\mathrm{sum}(j, k)\texttt{+1}.$

1 *Base.*

2 $\mathrm{sum}(0, k\texttt{+1})$ is $k\texttt{+1}$ [definition of $\mathrm{sum}$].

3 $\mathrm{sum}(0, k)$ is $k$ [definition of $\mathrm{sum}$].

4 $H(0)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $j.$
>
> > 7 **Suppose** $H(j)$ (the induction hypothesis).
> >
> > 8 $\mathrm{sum}(j\texttt{+1}, k\texttt{+1})$ is $\mathrm{sum}(j, k\texttt{+1})\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 9 $\mathrm{sum}(j\texttt{+1}, k)$ is $\mathrm{sum}(j, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 10 $H(j\texttt{+1})$ [equality, from the supposition 7, 8 and 9].
>
> 11 If $H(j),$ then $H(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 7].

12 For every $j,$ if $H(j),$ then $H(j\texttt{+1})$ [by $\bigwedge$ introduction, which ends 6].

13 $H(j)$ for every number $j$ [N2, from 4 and 12].

14 This holds for every number $k$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Proof of part 3.* Let $k$ be any number. By N2, where $H(j)$ is: $\mathrm{sum}(j, k)$ is $\mathrm{sum}(k, j).$

1 *Base.*

2 $\mathrm{sum}(0, k)$ is $k$ [definition of $\mathrm{sum}$].

3 $\mathrm{sum}(k, 0)$ is $k$ [part 1].

4 $H(0)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $j.$
>
> > 7 **Suppose** $H(j)$ (the induction hypothesis).
> >
> > 8 $\mathrm{sum}(j\texttt{+1}, k)$ is $\mathrm{sum}(j, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 9 $\mathrm{sum}(k, j\texttt{+1})$ is $\mathrm{sum}(k, j)\texttt{+1}$ [part 2].
> >
> > 10 $H(j\texttt{+1})$ [equality, from the supposition 7, 8 and 9].
>
> 11 If $H(j),$ then $H(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 7].

12 For every $j,$ if $H(j),$ then $H(j\texttt{+1})$ [by $\bigwedge$ introduction, which ends 6].

13 $H(j)$ for every number $j$ [N2, from 4 and 12].

14 This holds for every number $k$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Proof of part 4.* By N2, where $H(n)$ is: $\mathrm{sum}(n, i\texttt{+1})$ is not $n,$ for every number $i.$

1 *Base.*

> 2 **Any** number $i.$
>
> 3 $\mathrm{sum}(0, i\texttt{+1})$ is $i\texttt{+1}$ [definition of $\mathrm{sum}$].
>
> 4 $i\texttt{+1}$ is not $0$ [C2].
>
> 5 $\mathrm{sum}(0, i\texttt{+1})$ is not $0$ [equality, from 3 and 4].

6 $H(0)$ [by $\bigwedge$ introduction, which ends 2].

7 *Step.*

> 8 **Any** number $n.$
>
> > 9 **Suppose** $H(n)$ (the induction hypothesis).
> >
> > > 10 **Any** number $i.$
> > >
> > > > 11 **Suppose** $\mathrm{sum}(n\texttt{+1}, i\texttt{+1})$ is $n\texttt{+1}.$
> > > >
> > > > 12 $\mathrm{sum}(n\texttt{+1}, i\texttt{+1})$ is $\mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ [definition of $\mathrm{sum}$].
> > > >
> > > > 13 $\mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ is $n\texttt{+1}$ [equality, from the supposition 11 and 12].
> > > >
> > > > 14 $\mathrm{sum}(n, i\texttt{+1})$ is $n$ [C3, from above].
> > > >
> > > > 15 $\mathrm{sum}(n, i\texttt{+1})$ is not $n$ [by $\bigwedge$ elimination, from the supposition 9].
> > > >
> > > > 16 $\sharp$ [by $\Rightarrow$ elimination, from 15 (definitional) and 14].
> > >
> > > 17 $\mathrm{sum}(n\texttt{+1}, i\texttt{+1})$ is not $n\texttt{+1}$ [by definitional $\Rightarrow$ introduction, which ends 11].
> >
> > 18 $H(n\texttt{+1})$ [by $\bigwedge$ introduction, which ends 10].
>
> 19 If $H(n),$ then $H(n\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 9].

20 For every $n,$ if $H(n),$ then $H(n\texttt{+1})$ [by $\bigwedge$ introduction, which ends 8].

21 $H(n)$ for every number $n$ [N2, from 6 and 20].

> 22 **Any** numbers $m$ and $n.$
>
> > 23 **Suppose** $m$ is greater than $n.$
> >
> > 24 $m$ is $\mathrm{sum}(n, i\texttt{+1})$ for some $i$ [definition of *greater than*, from the supposition 23].
> >
> > > 25 **Some** $i$ such that $m$ is $\mathrm{sum}(n, i\texttt{+1}).$
> > >
> > > 26 $\mathrm{sum}(n, i\texttt{+1})$ is not $n$ [by $\bigwedge$ elimination, twice, from 21].
> > >
> > > 27 $m$ is not $n$ [equality, from the choice in 25 and 26].
> >
> > 28 $m$ is not $n$ [by $\bigvee$ elimination on 24, which ends 25. The letter $i$ is not free in this statement].
>
> 29 If $m$ is greater than $n,$ then $m$ is not $n$ [by $\Rightarrow$ introduction, which ends 23].

30 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends 22]. ∎

*Proof of part 5.* Let $n$ be any number.

1 $\mathrm{sum}(n, 0\texttt{+1})$ is $\mathrm{sum}(n, 0)\texttt{+1}$ [part 2].

2 $\mathrm{sum}(n, 0)$ is $n$ [part 1].

3 $n\texttt{+1}$ is $\mathrm{sum}(n, 0\texttt{+1})$ [equality, from 1 and 2].

4 For some $i,$ $n\texttt{+1}$ is $\mathrm{sum}(n, i\texttt{+1})$ [by $\bigvee$ introduction, with $0$ for $i,$ from above].

5 $n\texttt{+1}$ is greater than $n$ [definition of *greater than*, from above].

6 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Proof of part 6.* Let $m$ and $n$ be any numbers. Suppose that $m$ is greater than $n.$

1 $m$ is $\mathrm{sum}(n, i\texttt{+1})$ for some $i$ [definition of *greater than*, from the supposition of the proof].

> 2 **Some** $i$ such that $m$ is $\mathrm{sum}(n, i\texttt{+1}).$
>
> 3 $\mathrm{sum}(n, i\texttt{+1}\texttt{+1})$ is $\mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ [part 2].
>
> 4 $m\texttt{+1}$ is $\mathrm{sum}(n, i\texttt{+1}\texttt{+1})$ [equality, from the choice in 2 and 3].
>
> 5 For some $l,$ $m\texttt{+1}$ is $\mathrm{sum}(n, l\texttt{+1})$ [by $\bigvee$ introduction, with $i\texttt{+1}$ for $l,$ from above].
>
> 6 $m\texttt{+1}$ is greater than $n$ [definition of *greater than*, from above].

7 $m\texttt{+1}$ is greater than $n$ [by $\bigvee$ elimination on 1, which ends 2. The letter $i$ is not free in this statement].

8 If $m$ is greater than $n,$ then $m\texttt{+1}$ is greater than $n$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends the scope of $m$ and $n$]. ∎

*Proof of part 7.* Let $m$ and $n$ be any numbers. By N2, where $H(k)$ is: $\mathrm{sum}(k, m)$ is greater than $n.$
Suppose that $m$ is greater than $n.$

1 *Base.*

2 $\mathrm{sum}(0, m)$ is $m$ [definition of $\mathrm{sum}$].

3 $H(0)$ [equality, from the supposition of the proof and 2].

4 *Step.*

> 5 **Any** number $k.$
>
> > 6 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > 7 $\mathrm{sum}(k, m)\texttt{+1}$ is greater than $n$ [part 6, from the supposition 6].
> >
> > 8 $\mathrm{sum}(k\texttt{+1}, m)$ is $\mathrm{sum}(k, m)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 9 $H(k\texttt{+1})$ [equality, from 7 and 8].
>
> 10 If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 6].

11 For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, which ends 5].

12 $H(k)$ for every number $k$ [N2, from 3 and 11].

13 If $m$ is greater than $n,$ then $H(k)$ for every number $k$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

14 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends the scope of $m$ and $n$]. ∎

*Proof of part 8.* Let $n$ and $k$ be any numbers.

1 $\mathrm{sum}(n\texttt{+1}, k)$ is $\mathrm{sum}(n, k)\texttt{+1}$ [definition of $\mathrm{sum}$].

2 $\mathrm{sum}(n, k\texttt{+1})$ is $\mathrm{sum}(n, k)\texttt{+1}$ [part 2].

3 $\mathrm{sum}(n\texttt{+1}, k)$ is $\mathrm{sum}(n, k\texttt{+1})$ [equality, from 1 and 2].

4 For some $i,$ $\mathrm{sum}(n\texttt{+1}, k)$ is $\mathrm{sum}(n, i\texttt{+1})$ [by $\bigvee$ introduction, with $k$ for $i,$ from above and the introduction of $k$].

5 $\mathrm{sum}(n\texttt{+1}, k)$ is greater than $n$ [definition of *greater than*, from above].

6 This holds for all numbers $n$ and $k$ [by $\bigwedge$ introduction, which ends the scope of $n$ and $k$]. ∎

---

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

*Proof of part 1.* Let $n$ be any number. Suppose that $P(n).$

1 $n$ is $0,$ or $n$ is $l\texttt{+1}$ for some $l$ [C1].

> 2 **Case** $n$ is $0.$
>
> 3 $\mathrm{least}(n)$ is $n$ [definition of $\mathrm{least},$ from the case 2].
>
> 4 $P(\mathrm{least}(n))$ [equality, from the supposition of the proof and 3].

> 5 **Case** $n$ is $l\texttt{+1}$ for some $l.$
>
> > 6 **Some** $l$ such that $n$ is $l\texttt{+1}.$
> >
> > 7 $P(\mathrm{least}(l)),$ or not $P(\mathrm{least}(l))$ [the condition of C27].
> >
> > > 8 **Case** $P(\mathrm{least}(l)).$
> > >
> > > 9 $\mathrm{least}(n)$ is $\mathrm{least}(l)$ [definition of $\mathrm{least},$ from the choice in 6 and the case 8].
> > >
> > > 10 $P(\mathrm{least}(n))$ [equality, from the case 8 and 9].
> >
> > > 11 **Case** not $P(\mathrm{least}(l)).$
> > >
> > > 12 $\mathrm{least}(n)$ is $n$ [definition of $\mathrm{least},$ from the choice in 6 and the case 11].
> > >
> > > 13 $P(\mathrm{least}(n))$ [equality, from the supposition of the proof and 12].
> >
> > 14 $P(\mathrm{least}(n))$ [by $\curlyvee$ elimination on 7, which ends 8 and 11].
>
> 15 $P(\mathrm{least}(n))$ [by $\bigvee$ elimination on the case 5, which ends 6. The letter $l$ is not free in this statement].

16 $P(\mathrm{least}(n))$ [by $\curlyvee$ elimination on 1, which ends 2 and 5].

17 If $P(n),$ then $P(\mathrm{least}(n))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

18 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Proof of part 2.* Let $n$ be any number. By N2, where $H(k)$ is: $\mathrm{least}(\mathrm{sum}(k, n))$ is
$\mathrm{least}(n).$ Suppose that $P(\mathrm{least}(n)).$

1 *Base.*

2 $\mathrm{sum}(0, n)$ is $n$ [definition of $\mathrm{sum}$].

3 $H(0)$ [equality, from above].

4 *Step.*

> 5 **Any** number $k.$
>
> > 6 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > 7 $P(\mathrm{least}(\mathrm{sum}(k, n)))$ [equality, from the supposition of the proof and the supposition 6].
> >
> > 8 $\mathrm{least}(\mathrm{sum}(k, n)\texttt{+1})$ is $\mathrm{least}(\mathrm{sum}(k, n))$ [definition of $\mathrm{least},$ from above].
> >
> > 9 $\mathrm{sum}(k\texttt{+1}, n)$ is $\mathrm{sum}(k, n)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 10 $H(k\texttt{+1})$ [equality, from the supposition 6, 8 and 9].
>
> 11 If $H(k),$ then $H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 6].

12 For every $k,$ if $H(k),$ then $H(k\texttt{+1})$ [by $\bigwedge$ introduction, which ends 5].

13 $H(k)$ for every number $k$ [N2, from 3 and 12].

14 If $P(\mathrm{least}(n)),$ then $H(k)$ for every number $k$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

15 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Proof of part 3.* Let $m$ and $n$ be any numbers. Suppose that $P(m)$ and $P(n).$

1 $P(\mathrm{least}(m))$ [by $\curlywedge$ elimination on the supposition of the proof, then part 1].

2 $P(\mathrm{least}(n))$ [by $\curlywedge$ elimination on the supposition of the proof, then part 1].

3 $\mathrm{least}(\mathrm{sum}(n, m))$ is $\mathrm{least}(m)$ [part 2, from 1].

4 $\mathrm{least}(\mathrm{sum}(m, n))$ is $\mathrm{least}(n)$ [part 2, from 2].

5 $\mathrm{sum}(m, n)$ is $\mathrm{sum}(n, m)$ [C26, part 3].

6 $\mathrm{least}(m)$ is $\mathrm{least}(n)$ [equality, from 3, 4 and 5].

7 If $P(m)$ and $P(n),$ then $\mathrm{least}(m)$ is $\mathrm{least}(n)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

8 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends the scope of $m$ and $n$]. ∎

*Proof of part 4.* By N2, where $H(m)$ is: $m$ is $\mathrm{least}(m),$ or $m$ is greater than $\mathrm{least}(m).$

1 *Base.*

2 $0$ is $\mathrm{least}(0)$ [definition of $\mathrm{least}$].

3 $H(0)$ [by $\curlyvee$ introduction, from above].

4 *Step.*

> 5 **Any** number $m.$
>
> > 6 **Suppose** $H(m)$ (the induction hypothesis).
> >
> > 7 $P(\mathrm{least}(m)),$ or not $P(\mathrm{least}(m))$ [the condition of C27].
> >
> > > 8 **Case** $P(\mathrm{least}(m)).$
> > >
> > > 9 $\mathrm{least}(m\texttt{+1})$ is $\mathrm{least}(m)$ [definition of $\mathrm{least},$ from the case 8].
> > >
> > > > 10 **Case** $m$ is $\mathrm{least}(m).$
> > > >
> > > > 11 $m\texttt{+1}$ is greater than $m$ [C26, part 5].
> > > >
> > > > 12 $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [equality, from the case 10 and 11].
> > >
> > > > 13 **Case** $m$ is greater than $\mathrm{least}(m).$
> > > >
> > > > 14 $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [C26, part 6, from the case 13].
> > >
> > > 15 $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [by $\curlyvee$ elimination on the supposition 6, which ends 10 and 13].
> > >
> > > 16 $m\texttt{+1}$ is greater than $\mathrm{least}(m\texttt{+1})$ [equality, from 9 and 15].
> > >
> > > 17 $H(m\texttt{+1})$ [by $\curlyvee$ introduction, from above].
> >
> > > 18 **Case** not $P(\mathrm{least}(m)).$
> > >
> > > 19 $m\texttt{+1}$ is $\mathrm{least}(m\texttt{+1})$ [definition of $\mathrm{least},$ from the case 18].
> > >
> > > 20 $H(m\texttt{+1})$ [by $\curlyvee$ introduction, from above].
> >
> > 21 $H(m\texttt{+1})$ [by $\curlyvee$ elimination on 7, which ends 8 and 18].
>
> 22 If $H(m),$ then $H(m\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 6].

23 For every $m,$ if $H(m),$ then $H(m\texttt{+1})$ [by $\bigwedge$ introduction, which ends 5].

24 $H(m)$ for every number $m$ [N2, from 3 and 23].

> 25 **Any** numbers $m$ and $n.$
>
> > 26 **Suppose** $P(m)$ and $P(n).$
> >
> > 27 $\mathrm{least}(m)$ is $\mathrm{least}(n)$ [part 3, from the supposition 26].
> >
> > 28 $m$ is $\mathrm{least}(m),$ or $m$ is greater than $\mathrm{least}(m)$ [by $\bigwedge$ elimination, from 24].
> >
> > 29 $m$ is $\mathrm{least}(n),$ or $m$ is greater than $\mathrm{least}(n)$ [equality, from 27 and 28].
>
> 30 If $P(m)$ and $P(n),$ then $m$ is $\mathrm{least}(n),$ or $m$ is greater than $\mathrm{least}(n)$ [by $\Rightarrow$ introduction, which ends 26].

31 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends 25]. ∎

---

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

*Proof of part 1.* Let $X$ and $Y$ be anything, and $L$ any tuple.

1 $Y$ is a tuple, or $Y$ is not a tuple [G1].

> 2 **Case** $Y$ is a tuple.
>
> 3 $\mathrm{inside}(Y :: L)$ is $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of $\mathrm{inside},$ from the case 2].
>
> 4 $Y$ is a component of $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of *component*].
>
> 5 $Y$ lies in $Y :: L$ [definition of *lies in*, from 3 and 4].
>
> > 6 **Suppose** $X$ lies in $L.$
> >
> > 7 $X$ is a component of $\mathrm{inside}(L)$ [definition of *lies in*, from the supposition 6].
> >
> > 8 $X$ is a component of $\mathrm{inside}(Y)$ or of $\mathrm{inside}(L)$ [by $\curlyvee$ introduction, from above].
> >
> > 9 $X$ is a component of $\mathrm{inside}(Y) \frown \mathrm{inside}(L)$ [C14, part 1, from right to left, from above].
> >
> > 10 $X$ is a component of $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of *component*, from above].
> >
> > 11 $X$ lies in $Y :: L$ [definition of *lies in*, from 3 and 10].
>
> 12 If $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\Rightarrow$ introduction, which ends 6].
>
> 13 $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 5 and 12].

> 14 **Case** $Y$ is not a tuple.
>
> 15 $\mathrm{inside}(Y :: L)$ is $Y :: \mathrm{inside}(L)$ [definition of $\mathrm{inside},$ from the case 14].
>
> 16 $Y$ is a component of $Y :: \mathrm{inside}(L)$ [definition of *component*].
>
> 17 $Y$ lies in $Y :: L$ [definition of *lies in*, from 15 and 16].
>
> > 18 **Suppose** $X$ lies in $L.$
> >
> > 19 $X$ is a component of $\mathrm{inside}(L)$ [definition of *lies in*, from the supposition 18].
> >
> > 20 $X$ is a component of $Y :: \mathrm{inside}(L)$ [definition of *component*, from above].
> >
> > 21 $X$ lies in $Y :: L$ [definition of *lies in*, from 15 and 20].
>
> 22 If $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\Rightarrow$ introduction, which ends 18].
>
> 23 $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 17 and 22].

24 $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlyvee$ elimination on 1, which ends 2 and 14].

25 This holds for all $X,$ $Y$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

*Proof of part 2.* Let $X$ be anything, and $Y$ and $L$ any tuples. Suppose that $X$ lies in $Y.$

1 $\mathrm{inside}(Y :: L)$ is $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of $\mathrm{inside},$ because $Y$ is a tuple].

2 $X$ is a component of $\mathrm{inside}(Y)$ [definition of *lies in*, from the supposition of the proof].

3 $X$ is a component of $\mathrm{inside}(Y)$ or of $\mathrm{inside}(L)$ [by $\curlyvee$ introduction, from above].

4 $X$ is a component of $\mathrm{inside}(Y) \frown \mathrm{inside}(L)$ [C14, part 1, from right to left, from above].

5 $X$ is a component of $Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of *component*, from above].

6 $X$ lies in $Y :: L$ [definition of *lies in*, from 1 and 5].

7 If $X$ lies in $Y,$ then $X$ lies in $Y :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

8 This holds for every $X$ and all tuples $Y$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

*Proof of part 3.* By C4, where $H(L)$ is: every component of $L$ lies in $L.$

1 *Base.*

2 $H(\varepsilon)$ [C10, part 1].

3 *Step.*

> 4 **Any** $Y$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 6 **Any** component $X$ of $L.$
> > >
> > > 7 $X$ lies in $L$ [by $\bigwedge$ elimination, from the supposition 5 and 6].
> > >
> > > 8 If $X$ lies in $L,$ then $X$ lies in $Y :: L$ [part 1].
> > >
> > > 9 $X$ lies in $Y :: L$ [by $\Rightarrow$ elimination, from 8 and 7].
> >
> > 10 Every component of $L$ lies in $Y :: L$ [by $\bigwedge$ introduction, which ends 6].
> >
> > 11 $Y$ lies in $Y :: L$ [part 1].
> >
> > 12 $Y$ lies in $Y :: L,$ and every component of $L$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 11 and 10].
> >
> > 13 $H(Y :: L)$ [C10, part 2, from right to left, from above].
>
> 14 If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 5].

15 For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, which ends 4].

16 $H(L)$ for every tuple $L$ [C4, from 2 and 15]. ∎

*Proof of part 4.* By C4, where $H(L)$ is: for every component $Y$ of $L$ that is a tuple, everything that lies in $Y$
lies in $L.$

1 *Base.*

2 $H(\varepsilon)$ [C10, part 1].

3 *Step.*

> 4 **Any** $W$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 6 **Any** component $Y$ of $W :: L$ that is a tuple, and any $X$ that lies in $Y.$
> > >
> > > 7 $Y$ is $W,$ or $Y$ is a component of $L$ [definition of *component*, from above].
> > >
> > > > 8 **Case** $Y$ is $W.$
> > > >
> > > > 9 $X$ lies in $Y :: L$ [part 2, from 6].
> > > >
> > > > 10 $X$ lies in $W :: L$ [equality, from the case 8 and 9].
> > >
> > > > 11 **Case** $Y$ is a component of $L.$
> > > >
> > > > 12 $X$ lies in $L$ [by $\bigwedge$ elimination, twice, from the supposition 5, the case 11 and 6].
> > > >
> > > > 13 If $X$ lies in $L,$ then $X$ lies in $W :: L$ [part 1].
> > > >
> > > > 14 $X$ lies in $W :: L$ [by $\Rightarrow$ elimination, from 13 and 12].
> > >
> > > 15 $X$ lies in $W :: L$ [by $\curlyvee$ elimination on 7, which ends 8 and 11].
> >
> > 16 $H(W :: L)$ [by $\bigwedge$ introduction, twice, which ends 6].
>
> 17 If $H(L),$ then $H(W :: L)$ [by $\Rightarrow$ introduction, which ends 5].

18 For every $W$ and every tuple $L,$ if $H(L),$ then $H(W :: L)$ [by $\bigwedge$ introduction, which ends 4].

19 $H(L)$ for every tuple $L$ [C4, from 2 and 18]. ∎

*Proof of part 5.* Let $k$ be any letter for objects. The proof is by C11, where $H(Y)$ is: if $Y$ is a term, and $k$
stands in $Y,$ then $k$ is $Y,$ or $k$ lies in $Y.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that $k$ stands in $Y.$
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $k$ is $Y$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the case 5].
> > > >
> > > > 7 $k$ is $Y,$ or $k$ lies in $Y$ [by $\curlyvee$ introduction, from above].
> > >
> > > > 8 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > 10 $k$ stands in $Z$ for some component $Z$ of $L$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 9].
> > > > >
> > > > > > 11 **Some** component $Z$ of $L$ such that $k$ stands in $Z.$
> > > > > >
> > > > > > 12 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3 and on the choice in 11, then C21, part 3, from the choice in 9].
> > > > > >
> > > > > > 13 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 14 $Z$ is a component of $Y$ [by $\curlywedge$ elimination on the choice in 11, then definition of *component*, from the choice in 9].
> > > > > >
> > > > > > 15 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 13 and 14].
> > > > > >
> > > > > > 16 $Z$ is a term, and $k$ stands in $Z$ [by $\curlywedge$ elimination on the choice in 11, then $\curlywedge$ introduction, from 12].
> > > > > >
> > > > > > 17 $k$ is $Z,$ or $k$ lies in $Z$ [by $\Rightarrow$ elimination, from 15 and 16].
> > > > > >
> > > > > > > 18 **Case** $k$ is $Z.$
> > > > > > >
> > > > > > > 19 $Z$ lies in $Y$ [part 3, from 14].
> > > > > > >
> > > > > > > 20 $k$ lies in $Y$ [equality, from the case 18 and 19].
> > > > > >
> > > > > > > 21 **Case** $k$ lies in $Z.$
> > > > > > >
> > > > > > > 22 $k$ lies in $Y$ [part 4, from 13, 14 and the case 21].
> > > > > >
> > > > > > 23 $k$ lies in $Y$ [by $\curlyvee$ elimination on 17, which ends 18 and 21].
> > > > > >
> > > > > > 24 $k$ is $Y,$ or $k$ lies in $Y$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > 25 $k$ is $Y,$ or $k$ lies in $Y$ [by $\bigvee$ elimination on 10, which ends 11. The letter $Z$ is not free in this statement].
> > > >
> > > > 26 $k$ is $Y,$ or $k$ lies in $Y$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 27 $k$ is $Y,$ or $k$ lies in $Y$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 28 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 29 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

30 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

31 $H(Y)$ for every tuple $Y$ [C11, from above].

32 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Proof of part 6.* Let $k$ be any letter for objects. The proof is by C11, where $H(P)$ is: if $P$ is a statement, and
$k$ is free in $P,$ then $k$ stands in $P.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $P$ is a statement, and that $k$ is free in $P.$
> > >
> > > 4 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.4].
> > >
> > > > 5 **Case** $P$ is an equation.
> > > >
> > > > 6 $k$ stands in $P$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the case 5].
> > >
> > > > 7 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 8 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 9 $k$ is free in $Q,$ or $k$ is free in $R$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the choice in 8].
> > > > >
> > > > > > 10 **Case** $k$ is free in $Q.$
> > > > > >
> > > > > > 11 $Q$ is a component of $P$ [definition of *component*, from the choice in 8].
> > > > > >
> > > > > > 12 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 8, then Definition 1.4].
> > > > > >
> > > > > > 13 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 11 and 12].
> > > > > >
> > > > > > 14 $Q$ is a statement, and $k$ is free in $Q$ [by $\curlywedge$ elimination on the choice in 8, then $\curlywedge$ introduction, from the case 10].
> > > > > >
> > > > > > 15 $k$ stands in $Q$ [by $\Rightarrow$ elimination, from 13 and 14].
> > > > > >
> > > > > > 16 $k$ stands in $P$ [definition of *stands in*, from the choice in 8 and 15].
> > > > >
> > > > > > 17 **Case** $k$ is free in $R.$
> > > > > >
> > > > > > 18 $k$ stands in $P$ [the steps 11 to 16, with $R$ for $Q$].
> > > > >
> > > > > 19 $k$ stands in $P$ [by $\curlyvee$ elimination on 9, which ends 10 and 17].
> > > >
> > > > 20 $k$ stands in $P$ [by $\bigvee$ elimination on the case 7, twice, which ends 8. The letters $Q$ and $R$ are not free in this statement].
> > >
> > > > 21 **Case** $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
> > > >
> > > > > 22 **Some** letter $j$ and some statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
> > > > >
> > > > > 23 $k$ is free in $Q$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the choice in 22].
> > > > >
> > > > > 24 $Q$ is a component of $P$ [definition of *component*, from the choice in 22].
> > > > >
> > > > > 25 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 22, then Definition 1.4].
> > > > >
> > > > > 26 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 24 and 25].
> > > > >
> > > > > 27 $Q$ is a statement, and $k$ is free in $Q$ [by $\curlywedge$ elimination on the choice in 22, then $\curlywedge$ introduction, from 23].
> > > > >
> > > > > 28 $k$ stands in $Q$ [by $\Rightarrow$ elimination, from 26 and 27].
> > > > >
> > > > > 29 $k$ stands in $P$ [definition of *stands in*, from the choice in 22 and 28].
> > > >
> > > > 30 $k$ stands in $P$ [by $\bigvee$ elimination on the case 21, twice, which ends 22. The letters $j$ and $Q$ are not free in this statement].
> > >
> > > > 31 **Case** $P$ is $\sharp.$
> > > >
> > > > 32 $k$ is not free in $P$ [definition of *free in*, from the case 31].
> > > >
> > > > 33 $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then $\Rightarrow$ elimination, from 32 (definitional)].
> > > >
> > > > 34 $k$ stands in $P$ [by $\sharp$ elimination, from above].
> > >
> > > 35 $k$ stands in $P$ [by $\curlyvee$ elimination on 4, three times, which ends 5, 7, 21 and 31].
> >
> > 36 $H(P)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 37 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

38 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

39 $H(P)$ for every tuple $P$ [C11, from above].

40 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Proof of part 7.* Let $k$ be any letter for objects. The proof is by C11, where $H(P)$ is: if $P$ is a statement, and
$k$ stands in $P,$ then $k$ lies in $P.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $P$ is a statement, and that $k$ stands in $P.$
> > >
> > > 4 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.4].
> > >
> > > > 5 **Case** $P$ is $X = Y$ for some terms $X$ and $Y.$
> > > >
> > > > > 6 **Some** terms $X$ and $Y$ such that $P$ is $X = Y.$
> > > > >
> > > > > 7 $k$ stands in $X,$ or $k$ stands in $Y$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 6].
> > > > >
> > > > > > 8 **Case** $k$ stands in $X.$
> > > > > >
> > > > > > 9 $X$ is a component of $P$ [definition of *component*, from the choice in 6].
> > > > > >
> > > > > > 10 $X$ is a tuple [by $\curlywedge$ elimination on the choice in 6, then Definition 1.1].
> > > > > >
> > > > > > 11 $k$ is $X,$ or $k$ lies in $X$ [by $\curlywedge$ elimination on the choice in 6, then part 5, from the case 8].
> > > > > >
> > > > > > > 12 **Case** $k$ is $X.$
> > > > > > >
> > > > > > > 13 $X$ lies in $P$ [part 3, from 9].
> > > > > > >
> > > > > > > 14 $k$ lies in $P$ [equality, from the case 12 and 13].
> > > > > >
> > > > > > > 15 **Case** $k$ lies in $X.$
> > > > > > >
> > > > > > > 16 $k$ lies in $P$ [part 4, from 9, 10 and the case 15].
> > > > > >
> > > > > > 17 $k$ lies in $P$ [by $\curlyvee$ elimination on 11, which ends 12 and 15].
> > > > >
> > > > > > 18 **Case** $k$ stands in $Y.$
> > > > > >
> > > > > > 19 $k$ lies in $P$ [the steps 9 to 17, with $Y$ for $X$].
> > > > >
> > > > > 20 $k$ lies in $P$ [by $\curlyvee$ elimination on 7, which ends 8 and 18].
> > > >
> > > > 21 $k$ lies in $P$ [by $\bigvee$ elimination on the case 5, twice, which ends 6. The letters $X$ and $Y$ are not free in this statement].
> > >
> > > > 22 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 23 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 24 $k$ stands in $Q,$ or $k$ stands in $R$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 23].
> > > > >
> > > > > > 25 **Case** $k$ stands in $Q.$
> > > > > >
> > > > > > 26 $Q$ is a component of $P$ [definition of *component*, from the choice in 23].
> > > > > >
> > > > > > 27 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 23, then Definition 1.4].
> > > > > >
> > > > > > 28 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 26 and 27].
> > > > > >
> > > > > > 29 $Q$ is a statement, and $k$ stands in $Q$ [by $\curlywedge$ elimination on the choice in 23, then $\curlywedge$ introduction, from the case 25].
> > > > > >
> > > > > > 30 $k$ lies in $Q$ [by $\Rightarrow$ elimination, from 28 and 29].
> > > > > >
> > > > > > 31 $k$ lies in $P$ [part 4, from 26, 27 and 30].
> > > > >
> > > > > > 32 **Case** $k$ stands in $R.$
> > > > > >
> > > > > > 33 $k$ lies in $P$ [the steps 26 to 31, with $R$ for $Q$].
> > > > >
> > > > > 34 $k$ lies in $P$ [by $\curlyvee$ elimination on 24, which ends 25 and 32].
> > > >
> > > > 35 $k$ lies in $P$ [by $\bigvee$ elimination on the case 22, twice, which ends 23. The letters $Q$ and $R$ are not free in this statement].
> > >
> > > > 36 **Case** $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
> > > >
> > > > > 37 **Some** letter $j$ and some statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
> > > > >
> > > > > 38 $k$ is $j,$ or $k$ stands in $Q$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 37].
> > > > >
> > > > > > 39 **Case** $k$ is $j.$
> > > > > >
> > > > > > 40 $j$ is a component of $P$ [definition of *component*, from the choice in 37].
> > > > > >
> > > > > > 41 $j$ lies in $P$ [part 3, from above].
> > > > > >
> > > > > > 42 $k$ lies in $P$ [equality, from the case 39 and 41].
> > > > >
> > > > > > 43 **Case** $k$ stands in $Q.$
> > > > > >
> > > > > > 44 $Q$ is a component of $P$ [definition of *component*, from the choice in 37].
> > > > > >
> > > > > > 45 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 37, then Definition 1.4].
> > > > > >
> > > > > > 46 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 44 and 45].
> > > > > >
> > > > > > 47 $Q$ is a statement, and $k$ stands in $Q$ [by $\curlywedge$ elimination on the choice in 37, then $\curlywedge$ introduction, from the case 43].
> > > > > >
> > > > > > 48 $k$ lies in $Q$ [by $\Rightarrow$ elimination, from 46 and 47].
> > > > > >
> > > > > > 49 $k$ lies in $P$ [part 4, from 44, 45 and 48].
> > > > >
> > > > > 50 $k$ lies in $P$ [by $\curlyvee$ elimination on 38, which ends 39 and 43].
> > > >
> > > > 51 $k$ lies in $P$ [by $\bigvee$ elimination on the case 36, twice, which ends 37. The letters $j$ and $Q$ are not free in this statement].
> > >
> > > > 52 **Case** $P$ is $\sharp.$
> > > >
> > > > 53 $k$ does not stand in $P$ [definition of *stands in*, from the case 52].
> > > >
> > > > 54 $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then $\Rightarrow$ elimination, from 53].
> > > >
> > > > 55 $k$ lies in $P$ [by $\sharp$ elimination, from above].
> > >
> > > 56 $k$ lies in $P$ [by $\curlyvee$ elimination on 4, three times, which ends 5, 22, 36 and 52].
> >
> > 57 $H(P)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 58 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

59 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

60 $H(P)$ for every tuple $P$ [C11, from above].

61 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

---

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

*Proof of part 1.* Let $i$ be any letter for objects. $P'(X)$ means: $X$ is a letter for objects that is free in $P,$
and $i$ stands in $X[\sigma].$

1 For every $X,$ it can be determined whether $P'(X)$ [C15, part 1, and C9, because the two parts of $P'(X)$ are defined by recursion (§1.1.3.7)].

2 It can be determined whether $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [C15, part 6, from above].

3 *From left to right.*

> 4 **Suppose** $P'(X)$ for some component $X$ of $\mathrm{inside}(P).$
>
> > 5 **Some** component $X$ of $\mathrm{inside}(P)$ such that $P'(X).$
> >
> > 6 $i$ stands in one of the terms [by $\curlywedge$ elimination on the choice in 5, then $\bigvee$ introduction, with $X$ for $k$].
>
> 7 $i$ stands in one of the terms [by $\bigvee$ elimination on the supposition 4, which ends 5. The letter $X$ is not free in this statement].

8 If the supposition 4 is true, then $i$ stands in one of the terms [by $\Rightarrow$ introduction, which ends 4].

9 *From right to left.*

> 10 **Suppose** $i$ stands in one of the terms, which means: in $k[\sigma]$ for some letter $k$ that is free in $P.$
>
> > 11 **Some** letter $k$ that is free in $P$ such that $i$ stands in $k[\sigma].$
> >
> > 12 $k$ stands in $P$ [by $\curlywedge$ elimination on the choice in 11, then C28, part 6].
> >
> > 13 $k$ lies in $P$ [C28, part 7, from above].
> >
> > 14 $k$ is a component of $\mathrm{inside}(P)$ [definition of *lies in*, from above].
> >
> > 15 $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\bigvee$ introduction, with $k$ for $X,$ from the choice in 11 and 14].
>
> 16 $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\bigvee$ elimination on the supposition 10, which ends 11. The letter $k$ is not free in this statement].

17 If the supposition 10 is true, then 16 is true [by $\Rightarrow$ introduction, which ends 10].

18 $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ if and only if $i$ stands in one of the terms [by $\curlywedge$ introduction, from 8 and 17].

19 It can be determined whether $i$ stands in one of the terms [equivalence, from 2 and 18].

20 This holds for every letter $i$ for objects [by $\bigwedge$ introduction, which ends the scope of $i$]. ∎

*Proof of part 2.* Let $n$ be any number, and let $i$ be the letter $(\varphi, n, K).$

1 It can be determined whether $i$ stands in $Q$ [C9, because *stands in* is defined by recursion (§1.1.3.7)].

2 It can be determined whether $i$ does not stand in $Q$ [C15, part 4, from above].

3 It can be determined whether $i$ stands in one of the terms [part 1].

4 It can be determined whether $i$ does not stand in one of the terms [C15, part 4, from above].

5 It can be determined whether $n$ is unused [definition of *unused*, and C15, part 1, from 2 and 4].

6 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Proof of part 3.* By C4, where $H(L)$ is the statement of part 3 for $L.$

1 *Base.*

2 $H(\varepsilon)$ [C10, part 1].

3 *Step.*

> 4 **Any** $Y$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 6 $\mathrm{above}(Y :: L)$ is $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ [definition of $\mathrm{above}$].
> >
> > 7 $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ is greater than $\mathrm{idx}(Y)$ [C26, part 8].
> >
> > 8 $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(Y)$ [equality, from 6 and 7].
> >
> > > 9 **Any** component $X$ of $L.$
> > >
> > > 10 $\mathrm{above}(L)$ is greater than $\mathrm{idx}(X)$ [by $\bigwedge$ elimination, from the supposition 5 and 9].
> > >
> > > 11 $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ is greater than $\mathrm{idx}(X)$ [C26, part 7, from above].
> > >
> > > 12 $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(X)$ [equality, from 6 and 11].
> >
> > 13 This holds for every component $X$ of $L$ [by $\bigwedge$ introduction, which ends 9].
> >
> > 14 $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(Y),$ and it is greater than $\mathrm{idx}(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 8 and 13].
> >
> > 15 $H(Y :: L)$ [C10, part 2, from right to left, from above].
>
> 16 If $H(L),$ then $H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 5].

17 For every $Y$ and every tuple $L,$ if $H(L),$ then $H(Y :: L)$ [by $\bigwedge$ introduction, which ends 4].

18 $H(L)$ for every tuple $L$ [C4, from 2 and 17]. ∎

*Proof of part 4.* $W$ is $\mathrm{inside}(P) \frown \mathrm{inside}(\sigma),$ $n$ is $\mathrm{above}(W),$ and $i$ is the letter
$(\varphi, n, K).$

1 *The letter* $i$ *is new.*

> 2 **Suppose** $i$ is a component of $W.$
>
> 3 $\mathrm{above}(W)$ is greater than $\mathrm{idx}(i)$ [part 3, from the supposition 2].
>
> 4 $\mathrm{idx}(i)$ is $n$ [definition of $\mathrm{idx}$].
>
> 5 $n$ is greater than $n$ [equality, from 3 and 4, because $n$ is $\mathrm{above}(W)$].
>
> 6 $n$ is not $n$ [C26, part 4, from above].
>
> 7 $n$ is $n$ [equality].
>
> 8 $\sharp$ [by $\Rightarrow$ elimination, from 6 (definitional) and 7].

9 $i$ is not a component of $W$ [by definitional $\Rightarrow$ introduction, which ends 2].

10 $i$ is a component of $W$ if and only if $i$ is a component of $\mathrm{inside}(P)$ or of $\mathrm{inside}(\sigma)$ [C14, part 1].

11 It is not true that $i$ is a component of $\mathrm{inside}(P)$ or of $\mathrm{inside}(\sigma)$ [equivalence, from 9 and 10].

12 $i$ does not lie in $P,$ and $i$ does not lie in $\sigma$ [definition of *lies in*, and C16, part 1, from left to right, from above].

13 *The statement* $Q.$

> 14 **Suppose** $i$ stands in $Q.$
>
> 15 $Q$ is a statement, a tuple and a component of $P$ [Definition 1.4, and definition of *component*].
>
> 16 $i$ lies in $Q$ [by $\curlywedge$ elimination on 15, then C28, part 7, from the supposition 14].
>
> 17 $i$ lies in $P$ [by $\curlywedge$ elimination on 15, then C28, part 4, from 16].
>
> 18 $\sharp$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from 17].

19 $i$ does not stand in $Q$ [by $\Rightarrow$ introduction, which ends 14].

20 *The terms.*

> 21 **Suppose** $i$ stands in one of the terms, which means: in $k[\sigma]$ for some letter $k$ that is free in $P.$
>
> > 22 **Some** letter $k$ that is free in $P$ such that $i$ stands in $k[\sigma].$
> >
> > 23 $\mathrm{lookup}(k, \sigma)$ is $0,$ or for some $X,$ $\mathrm{lookup}(k, \sigma)$ is $(k, X),$ and $(k, X)$ is a component of $\sigma$ [definition of *replacement*, and C14, part 3].
> >
> > > 24 **Case** $\mathrm{lookup}(k, \sigma)$ is $0.$
> > >
> > > 25 $k[\sigma]$ is $k$ [definition of $Y[\sigma],$ from the case 24].
> > >
> > > 26 $i$ stands in $k$ [by $\curlywedge$ elimination on the choice in 22, then equality, from 25].
> > >
> > > 27 $i$ is $k$ [definition of *stands in*, from above].
> > >
> > > 28 $k$ stands in $P$ [by $\curlywedge$ elimination on the choice in 22, then C28, part 6].
> > >
> > > 29 $k$ lies in $P$ [C28, part 7, from above].
> > >
> > > 30 $i$ lies in $P$ [equality, from 27 and 29].
> > >
> > > 31 $\sharp$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from 30].
> >
> > > 32 **Case** for some $X,$ $\mathrm{lookup}(k, \sigma)$ is $(k, X),$ and $(k, X)$ is a component of $\sigma.$
> > >
> > > > 33 **Some** $X$ such that $\mathrm{lookup}(k, \sigma)$ is $(k, X),$ and $(k, X)$ is a component of $\sigma.$
> > > >
> > > > 34 $k[\sigma]$ is $X$ [by $\curlywedge$ elimination on the choice in 33, then definition of $Y[\sigma]$].
> > > >
> > > > 35 $i$ stands in $X$ [by $\curlywedge$ elimination on the choice in 22, then equality, from 34].
> > > >
> > > > 36 $X$ is a term [by $\curlywedge$ elimination on the choice in 33, then definition of *replacement*].
> > > >
> > > > 37 $X$ is a tuple [Definition 1.1, from above].
> > > >
> > > > 38 $X$ is a component of $(k, X)$ [definition of *component*].
> > > >
> > > > 39 $i$ is $X,$ or $i$ lies in $X$ [C28, part 5, from 35 and 36].
> > > >
> > > > > 40 **Case** $i$ is $X.$
> > > > >
> > > > > 41 $X$ lies in $(k, X)$ [C28, part 3, from 38].
> > > > >
> > > > > 42 $i$ lies in $(k, X)$ [equality, from the case 40 and 41].
> > > >
> > > > > 43 **Case** $i$ lies in $X.$
> > > > >
> > > > > 44 $i$ lies in $(k, X)$ [C28, part 4, from 37, 38 and the case 43].
> > > >
> > > > 45 $i$ lies in $(k, X)$ [by $\curlyvee$ elimination on 39, which ends 40 and 43].
> > > >
> > > > 46 $i$ lies in $\sigma$ [by $\curlywedge$ elimination on the choice in 33, then C28, part 4, from 45].
> > > >
> > > > 47 $\sharp$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from 46].
> > >
> > > 48 $\sharp$ [by $\bigvee$ elimination on the case 32, which ends 33. The letter $X$ is not free in this statement].
> >
> > 49 $\sharp$ [by $\curlyvee$ elimination on 23, which ends 24 and 32].
>
> 50 $\sharp$ [by $\bigvee$ elimination on the supposition 21, which ends 22. The letter $k$ is not free in this statement].

51 $i$ does not stand in one of the terms [by $\Rightarrow$ introduction, which ends 21].

52 $n$ is unused [definition of *unused*, from 19 and 51].

53 There is an unused number [by $\bigvee$ introduction, from above]. ∎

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

Conjunctions, disjunctions and implications are treated together, by means of a letter $\varphi$ for their mark. If
$\varphi$ is $\curlywedge,$ $\curlyvee$ or $\Rightarrow,$ then $P \doteq (\varphi, Q, R)$ says that $P$ is the conjunction,
the disjunction or the implication of $Q$ and $R$ (Definition 1.4). Here, the parentheses form a tuple. In the same way, if
$\varphi$ is $\bigwedge$ or $\bigvee,$ then $P \doteq (\varphi, j, Q)$ says that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$

**C30 (substitution in a statement).**
$P \text{ is a statement} \curlywedge \sigma \text{ is a replacement} \Rightarrow P[\sigma] \text{ is a statement}.$

*Proof.* By C11, where $H(P)$ is: for every replacement $\sigma,$
$P \text{ is a statement} \Rightarrow P[\sigma] \text{ is a statement}.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Any** replacement $\sigma.$
> > >
> > > > 4 **Suppose** $P$ is a statement.
> > > >
> > > > 5 $\bigvee X\ \bigvee Y\ ((X \text{ and } Y \text{ are terms of the same kind}) \curlywedge P \doteq (X = Y)) \curlyvee \bigvee \varphi\ \bigvee Q\ \bigvee R\ ((\varphi \text{ is } \curlywedge, \curlyvee \text{ or } \Rightarrow) \curlywedge (Q \text{ and } R \text{ are statements}) \curlywedge P \doteq (\varphi, Q, R)) \curlyvee \bigvee \varphi\ \bigvee j\ \bigvee Q\ ((\varphi \text{ is } \bigwedge \text{ or } \bigvee) \curlywedge (j \text{ is a letter for objects}) \curlywedge (Q \text{ is a statement}) \curlywedge P \doteq (\varphi, j, Q)) \curlyvee P \doteq \sharp$ [Definition 1.4, from the supposition 4].
> > > >
> > > > > 6 **Case** $\bigvee X\ \bigvee Y\ ((X \text{ and } Y \text{ are terms of the same kind}) \curlywedge P \doteq (X = Y)).$
> > > > >
> > > > > > 7 **Some** $X$ and $Y$ such that $(X \text{ and } Y \text{ are terms of the same kind}) \curlywedge P \doteq (X = Y).$
> > > > > >
> > > > > > 8 $X[\sigma]$ is a term of the same kind as $X$ [by $\curlywedge$ elimination on the choice in 7, then C22, part 2].
> > > > > >
> > > > > > 9 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlywedge$ elimination on the choice in 7, then C22, part 2].
> > > > > >
> > > > > > 10 $X[\sigma]$ and $Y[\sigma]$ have the same kind [by $\curlywedge$ elimination on the choice in 7, then equality, from 8 and 9].
> > > > > >
> > > > > > 11 $X[\sigma] = Y[\sigma]$ is a statement [Definition 1.4, from 8, 9 and 10].
> > > > > >
> > > > > > 12 $P[\sigma] \doteq (X[\sigma] = Y[\sigma])$ [by $\curlywedge$ elimination on the choice in 7, then Definition 1.5].
> > > > > >
> > > > > > 13 $P[\sigma]$ is a statement [equality, from 11 and 12].
> > > > >
> > > > > 14 $P[\sigma]$ is a statement [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $X$ and $Y$ are not free in this statement].
> > > >
> > > > > 15 **Case** $\bigvee \varphi\ \bigvee Q\ \bigvee R\ ((\varphi \text{ is } \curlywedge, \curlyvee \text{ or } \Rightarrow) \curlywedge (Q \text{ and } R \text{ are statements}) \curlywedge P \doteq (\varphi, Q, R)).$
> > > > >
> > > > > > 16 **Some** $\varphi,$ $Q$ and $R$ such that $(\varphi \text{ is } \curlywedge, \curlyvee \text{ or } \Rightarrow) \curlywedge (Q \text{ and } R \text{ are statements}) \curlywedge P \doteq (\varphi, Q, R).$
> > > > > >
> > > > > > 17 $Q$ is a component of $P$ [by $\curlywedge$ elimination on the choice in 16, then definition of *component*].
> > > > > >
> > > > > > 18 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 16, then Definition 1.4].
> > > > > >
> > > > > > 19 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 17 and 18].
> > > > > >
> > > > > > 20 $Q \text{ is a statement} \Rightarrow Q[\sigma] \text{ is a statement}$ [by $\bigwedge$ elimination, from above].
> > > > > >
> > > > > > 21 $Q[\sigma]$ is a statement [by $\curlywedge$ elimination on the choice in 16, then $\Rightarrow$ elimination, from above].
> > > > > >
> > > > > > 22 $R[\sigma]$ is a statement [the steps 17 to 21, with $R$ for $Q$].
> > > > > >
> > > > > > 23 $(\varphi, Q[\sigma], R[\sigma])$ is a statement [by $\curlywedge$ elimination on the choice in 16, then Definition 1.4, from 21 and 22].
> > > > > >
> > > > > > 24 $P[\sigma] \doteq (\varphi, Q[\sigma], R[\sigma])$ [by $\curlywedge$ elimination on the choice in 16, then Definition 1.5].
> > > > > >
> > > > > > 25 $P[\sigma]$ is a statement [equality, from 23 and 24].
> > > > >
> > > > > 26 $P[\sigma]$ is a statement [by $\bigvee$ elimination on the case 15, three times, which ends 16. The letters $\varphi,$ $Q$ and $R$ are not free in this statement].
> > > >
> > > > > 27 **Case** $\bigvee \varphi\ \bigvee j\ \bigvee Q\ ((\varphi \text{ is } \bigwedge \text{ or } \bigvee) \curlywedge (j \text{ is a letter for objects}) \curlywedge (Q \text{ is a statement}) \curlywedge P \doteq (\varphi, j, Q)).$
> > > > >
> > > > > > 28 **Some** $\varphi,$ $j$ and $Q$ such that $(\varphi \text{ is } \bigwedge \text{ or } \bigvee) \curlywedge (j \text{ is a letter for objects}) \curlywedge (Q \text{ is a statement}) \curlywedge P \doteq (\varphi, j, Q).$
> > > > > >
> > > > > > 29 The letter $i$ of Definition 1.5 has the kind of $j$ [by $\curlywedge$ elimination on the choice in 28, then Definition 1.5].
> > > > > >
> > > > > > 30 $(j, i) :: \sigma$ is a replacement [definition of *replacement*, from above].
> > > > > >
> > > > > > 31 $Q$ is a component of $P$ [by $\curlywedge$ elimination on the choice in 28, then definition of *component*].
> > > > > >
> > > > > > 32 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 28, then Definition 1.4].
> > > > > >
> > > > > > 33 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 31 and 32].
> > > > > >
> > > > > > 34 $Q \text{ is a statement} \Rightarrow Q[(j, i) :: \sigma] \text{ is a statement}$ [by $\bigwedge$ elimination, with $(j, i) :: \sigma$ for $\sigma,$ from 33 and 30].
> > > > > >
> > > > > > 35 $Q[(j, i) :: \sigma]$ is a statement [by $\curlywedge$ elimination on the choice in 28, then $\Rightarrow$ elimination, from above].
> > > > > >
> > > > > > 36 $(\varphi, i, Q[(j, i) :: \sigma])$ is a statement [by $\curlywedge$ elimination on the choice in 28, then Definition 1.4, from 29 and 35].
> > > > > >
> > > > > > 37 $P[\sigma] \doteq (\varphi, i, Q[(j, i) :: \sigma])$ [by $\curlywedge$ elimination on the choice in 28, then Definition 1.5].
> > > > > >
> > > > > > 38 $P[\sigma]$ is a statement [equality, from 36 and 37].
> > > > >
> > > > > 39 $P[\sigma]$ is a statement [by $\bigvee$ elimination on the case 27, three times, which ends 28. The letters $\varphi,$ $j$ and $Q$ are not free in this statement].
> > > >
> > > > > 40 **Case** $P \doteq \sharp.$
> > > > >
> > > > > 41 $P[\sigma] \doteq \sharp$ [Definition 1.5, from the case 40].
> > > > >
> > > > > 42 $P[\sigma]$ is a statement [equality, from above, because $\sharp$ is a statement by Definition 1.4].
> > > >
> > > > 43 $P[\sigma]$ is a statement [by $\curlyvee$ elimination on 5, three times, which ends 6, 15, 27 and 40].
> > >
> > > 44 $P \text{ is a statement} \Rightarrow P[\sigma] \text{ is a statement}$ [by $\Rightarrow$ introduction, which ends 4].
> >
> > 45 $H(P)$ [by $\bigwedge$ introduction, which ends 3].
>
> 46 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

47 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

48 $H(P)$ for every tuple $P$ [C11, from above]. ∎

#### 1.1.7.7 Facts about substitution

**C31 (only the free letters matter).** Let $\sigma$ and $\tau$ be replacements, $Y$ a term, and $P$ a
statement.

1. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma]$ is $Y[\tau].$
2. If $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma]$ is $P[\tau].$
3. $Y[\varepsilon]$ is $Y,$ and $P[\varepsilon]$ is $P.$
4. If $k$ is not free in $P,$ then $P[X/k]$ is $P.$

*Proof of part 1.* Let $\sigma$ and $\tau$ be any replacements. The proof is by C11, where $H(Y)$ is: if $Y$ is a
term, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma]$ is $Y[\tau].$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Y.$
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $Y$ stands in $Y$ [definition of *stands in*].
> > > >
> > > > 7 $Y[\sigma]$ is $Y[\tau]$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, with $Y$ for $k,$ from 6].
> > >
> > > > 8 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > > 10 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 11 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C21, part 3, from the choice in 9 and 10].
> > > > > >
> > > > > > 12 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 13 Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 9 and 10].
> > > > > >
> > > > > > > 14 **Any** letter $k$ that stands in $Z.$
> > > > > > >
> > > > > > > 15 $k$ stands in $Y$ [by $\bigwedge$ elimination, from 13 and 14].
> > > > > > >
> > > > > > > 16 $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 15].
> > > > > >
> > > > > > 17 $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, which ends 14].
> > > > > >
> > > > > > 18 $Z$ is a component of $Y$ [definition of *component*, from the choice in 9 and 10].
> > > > > >
> > > > > > 19 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 12 and 18].
> > > > > >
> > > > > > 20 $Z$ is a term, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $Z$ [by $\curlywedge$ introduction, from 11 and 17].
> > > > > >
> > > > > > 21 $Z[\sigma]$ is $Z[\tau]$ [by $\Rightarrow$ elimination, from 19 and 20].
> > > > >
> > > > > 22 $Z[\sigma]$ is $Z[\tau]$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > > > >
> > > > > 23 $L[\sigma]$ is $L[\tau]$ [C13, part 1, from above].
> > > > >
> > > > > 24 $Y[\sigma]$ is $Y[\tau]$ [definition of $Y[\sigma],$ from the choice in 9 and 23].
> > > >
> > > > 25 $Y[\sigma]$ is $Y[\tau]$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 26 $Y[\sigma]$ is $Y[\tau]$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 27 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 28 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

29 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

30 $H(Y)$ for every tuple $Y$ [C11, from above].

31 This holds for all replacements $\sigma$ and $\tau$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$ and $\tau$]. ∎

*Proof of part 2.* By C11, where $H(P)$ is: for all replacements $\sigma$ and $\tau,$ if $P$ is a statement, and
$k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma]$ is $P[\tau].$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Any** replacements $\sigma$ and $\tau.$
> > >
> > > > 4 **Suppose** $P$ is a statement, and that $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $P.$
> > > >
> > > > 5 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.4].
> > > >
> > > > > 6 **Case** $P$ is $X = Y$ for some terms $X$ and $Y.$
> > > > >
> > > > > > 7 **Some** terms $X$ and $Y$ such that $P$ is $X = Y.$
> > > > > >
> > > > > > 8 Every letter that stands in $X$ is free in $P$ [definition of *free in*, from the choice in 7].
> > > > > >
> > > > > > > 9 **Any** letter $k$ that stands in $X.$
> > > > > > >
> > > > > > > 10 $k$ is free in $P$ [by $\bigwedge$ elimination, from 8 and 9].
> > > > > > >
> > > > > > > 11 $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 10].
> > > > > >
> > > > > > 12 $k[\sigma]$ is $k[\tau]$ for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, which ends 9].
> > > > > >
> > > > > > 13 $X[\sigma]$ is $X[\tau]$ [part 1, from above].
> > > > > >
> > > > > > 14 $Y[\sigma]$ is $Y[\tau]$ [the steps 8 to 13, with $Y$ for $X$].
> > > > > >
> > > > > > 15 $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from the choice in 7, 13 and 14].
> > > > >
> > > > > 16 $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $X$ and $Y$ are not free in this statement].
> > > >
> > > > > 17 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > > >
> > > > > > 18 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > > >
> > > > > > 19 Every letter that is free in $Q$ is free in $P$ [definition of *free in*, from the choice in 18].
> > > > > >
> > > > > > > 20 **Any** letter $k$ that is free in $Q.$
> > > > > > >
> > > > > > > 21 $k$ is free in $P$ [by $\bigwedge$ elimination, from 19 and 20].
> > > > > > >
> > > > > > > 22 $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 21].
> > > > > >
> > > > > > 23 $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, which ends 20].
> > > > > >
> > > > > > 24 $Q$ is a component of $P$ [definition of *component*, from the choice in 18].
> > > > > >
> > > > > > 25 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 18, then Definition 1.4].
> > > > > >
> > > > > > 26 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 24 and 25].
> > > > > >
> > > > > > 27 If $Q$ is a statement, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q,$ then $Q[\sigma]$ is $Q[\tau]$ [by $\bigwedge$ elimination, twice, from above].
> > > > > >
> > > > > > 28 $Q$ is a statement, and $k[\sigma]$ is $k[\tau]$ for every letter $k$ that is free in $Q$ [by $\curlywedge$ elimination on the choice in 18, then $\curlywedge$ introduction, from 23].
> > > > > >
> > > > > > 29 $Q[\sigma]$ is $Q[\tau]$ [by $\Rightarrow$ elimination, from 27 and 28].
> > > > > >
> > > > > > 30 $R[\sigma]$ is $R[\tau]$ [the steps 19 to 29, with $R$ for $Q$].
> > > > > >
> > > > > > 31 $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from the choice in 18, 29 and 30].
> > > > >
> > > > > 32 $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination on the case 17, twice, which ends 18. The letters $Q$ and $R$ are not free in this statement].
> > > >
> > > > > 33 **Case** $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
> > > > >
> > > > > > 34 **Some** letter $j$ and some statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
> > > > > >
> > > > > > 35 The letter $i$ is the same for $\sigma$ and for $\tau$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.5, from the choice in 34].
> > > > > >
> > > > > > > 36 **Any** letter $k$ that is free in $Q.$
> > > > > > >
> > > > > > > 37 $k$ is $j,$ or $k$ is not $j$ [C9].
> > > > > > >
> > > > > > > > 38 **Case** $k$ is $j.$
> > > > > > > >
> > > > > > > > 39 $k[(j, i) :: \sigma]$ is $i$ [definition of $Y[\sigma],$ from the case 38].
> > > > > > > >
> > > > > > > > 40 $k[(j, i) :: \tau]$ is $i$ [definition of $Y[\sigma],$ from the case 38].
> > > > > > > >
> > > > > > > > 41 $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [equality, from 39 and 40].
> > > > > > >
> > > > > > > > 42 **Case** $k$ is not $j.$
> > > > > > > >
> > > > > > > > 43 $k$ is free in $P$ [definition of *free in*, from the choice in 34, 36 and the case 42].
> > > > > > > >
> > > > > > > > 44 $k[\sigma]$ is $k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 43].
> > > > > > > >
> > > > > > > > 45 $k[(j, i) :: \sigma]$ is $k[\sigma]$ [definition of $Y[\sigma],$ from the case 42].
> > > > > > > >
> > > > > > > > 46 $k[(j, i) :: \tau]$ is $k[\tau]$ [definition of $Y[\sigma],$ from the case 42].
> > > > > > > >
> > > > > > > > 47 $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [equality, from 44, 45 and 46].
> > > > > > >
> > > > > > > 48 $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ [by $\curlyvee$ elimination on 37, which ends 38 and 42].
> > > > > >
> > > > > > 49 This holds for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, which ends 36].
> > > > > >
> > > > > > 50 $Q$ is a component of $P$ [definition of *component*, from the choice in 34].
> > > > > >
> > > > > > 51 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 34, then Definition 1.4].
> > > > > >
> > > > > > 52 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 50 and 51].
> > > > > >
> > > > > > 53 If $Q$ is a statement, and $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q,$ then $Q[(j, i) :: \sigma]$ is $Q[(j, i) :: \tau]$ [by $\bigwedge$ elimination, twice, with $(j, i) :: \sigma$ for $\sigma$ and $(j, i) :: \tau$ for $\tau,$ from above, because $i$ has the kind of $j$ by Definition 1.5 and the choice in 34].
> > > > > >
> > > > > > 54 $Q$ is a statement, and $k[(j, i) :: \sigma]$ is $k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q$ [by $\curlywedge$ elimination on the choice in 34, then $\curlywedge$ introduction, from 49].
> > > > > >
> > > > > > 55 $Q[(j, i) :: \sigma]$ is $Q[(j, i) :: \tau]$ [by $\Rightarrow$ elimination, from 53 and 54].
> > > > > >
> > > > > > 56 $P[\sigma]$ is $P[\tau]$ [Definition 1.5, from the choice in 34, 35 and 55].
> > > > >
> > > > > 57 $P[\sigma]$ is $P[\tau]$ [by $\bigvee$ elimination on the case 33, twice, which ends 34. The letters $j$ and $Q$ are not free in this statement].
> > > >
> > > > > 58 **Case** $P$ is $\sharp.$
> > > > >
> > > > > 59 $P[\sigma]$ is $\sharp$ [Definition 1.5, from the case 58].
> > > > >
> > > > > 60 $P[\tau]$ is $\sharp$ [Definition 1.5, from the case 58].
> > > > >
> > > > > 61 $P[\sigma]$ is $P[\tau]$ [equality, from 59 and 60].
> > > >
> > > > 62 $P[\sigma]$ is $P[\tau]$ [by $\curlyvee$ elimination on 5, three times, which ends 6, 17, 33 and 58].
> > >
> > > 63 If the supposition 4 is true, then $P[\sigma]$ is $P[\tau]$ [by $\Rightarrow$ introduction, which ends 4].
> >
> > 64 $H(P)$ [by $\bigwedge$ introduction, which ends 3].
>
> 65 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

66 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

67 $H(P)$ for every tuple $P$ [C11, from above]. ∎

*Proof of part 3, for terms.* By C11, where $H(Y)$ is: if $Y$ is a term, then $Y[\varepsilon]$ is $Y.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term.
> > >
> > > 4 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [Definition 1.1, from the supposition 3].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \varepsilon)$ is $0$ [definition of $\mathrm{lookup}$].
> > > >
> > > > 7 $Y[\varepsilon]$ is $Y$ [definition of $Y[\sigma],$ from 6 and the case 5].
> > >
> > > > 8 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > > 10 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 11 $Z$ is a term [C21, part 3, from the supposition 3, the choice in 9 and 10].
> > > > > >
> > > > > > 12 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 13 $Z$ is a component of $Y$ [definition of *component*, from the choice in 9 and 10].
> > > > > >
> > > > > > 14 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 12 and 13].
> > > > > >
> > > > > > 15 $Z[\varepsilon]$ is $Z$ [by $\Rightarrow$ elimination, from 14 and 11].
> > > > >
> > > > > 16 $Z[\varepsilon]$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > > > >
> > > > > 17 $L[\varepsilon]$ is $L$ [C13, part 2, from above].
> > > > >
> > > > > 18 $Y[\varepsilon]$ is $Y$ [definition of $Y[\sigma],$ from the choice in 9 and 17].
> > > >
> > > > 19 $Y[\varepsilon]$ is $Y$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 20 $Y[\varepsilon]$ is $Y$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 21 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 22 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

23 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

24 $H(Y)$ for every tuple $Y$ [C11, from above]. ∎

*Proof of part 3, for statements.* By C11, where $H(P)$ is: if $P$ is a statement, then $P[\varepsilon]$ is $P.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $P$ is a statement.
> > >
> > > 4 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P$ is $\sharp$ [Definition 1.4, from the supposition 3].
> > >
> > > > 5 **Case** $P$ is $X = Y$ for some terms $X$ and $Y.$
> > > >
> > > > > 6 **Some** terms $X$ and $Y$ such that $P$ is $X = Y.$
> > > > >
> > > > > 7 $X[\varepsilon]$ is $X$ [part 3, for terms].
> > > > >
> > > > > 8 $Y[\varepsilon]$ is $Y$ [part 3, for terms].
> > > > >
> > > > > 9 $P[\varepsilon]$ is $P$ [Definition 1.5, from the choice in 6, 7 and 8].
> > > >
> > > > 10 $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination on the case 5, twice, which ends 6. The letters $X$ and $Y$ are not free in this statement].
> > >
> > > > 11 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 12 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 13 $Q$ is a component of $P$ [definition of *component*, from the choice in 12].
> > > > >
> > > > > 14 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 12, then Definition 1.4].
> > > > >
> > > > > 15 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 13 and 14].
> > > > >
> > > > > 16 $Q[\varepsilon]$ is $Q$ [by $\curlywedge$ elimination on the choice in 12, then $\Rightarrow$ elimination, from 15].
> > > > >
> > > > > 17 $R[\varepsilon]$ is $R$ [the steps 13 to 16, with $R$ for $Q$].
> > > > >
> > > > > 18 $P[\varepsilon]$ is $P$ [Definition 1.5, from the choice in 12, 16 and 17].
> > > >
> > > > 19 $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $Q$ and $R$ are not free in this statement].
> > >
> > > > 20 **Case** $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
> > > >
> > > > > 21 **Some** letter $j$ and some statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
> > > > >
> > > > > 22 $j$ is not free in $P$ [definition of *free in*, from the choice in 21].
> > > > >
> > > > > > 23 **Any** letter $k$ that is free in $P.$
> > > > > >
> > > > > > 24 $k$ is not $j$ [C8, part 2, for the statement that $X$ is free in $P,$ from 23 and 22].
> > > > > >
> > > > > > 25 $j$ is not $k$ [C8, part 1, from above].
> > > > > >
> > > > > > 26 $j$ does not stand in $k$ [definition of *stands in*, from above].
> > > > > >
> > > > > > 27 $k[\varepsilon]$ is $k$ [part 3, for terms].
> > > > > >
> > > > > > 28 $j$ does not stand in $k[\varepsilon]$ [equality, from 26 and 27].
> > > > >
> > > > > 29 This holds for every letter $k$ that is free in $P$ [by $\bigwedge$ introduction, which ends 23].
> > > > >
> > > > > 30 The letter $i$ is $j$ [Definition 1.5, from the choice in 21 and 29].
> > > > >
> > > > > > 31 **Any** letter $k$ for objects.
> > > > > >
> > > > > > 32 $j$ is $k,$ or $j$ is not $k$ [C9].
> > > > > >
> > > > > > > 33 **Case** $j$ is $k.$
> > > > > > >
> > > > > > > 34 $k[(j, j) :: \varepsilon]$ is $j$ [definition of $Y[\sigma],$ from the case 33].
> > > > > > >
> > > > > > > 35 $k[\varepsilon]$ is $k$ [part 3, for terms].
> > > > > > >
> > > > > > > 36 $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ [equality, from 34, 35 and the case 33].
> > > > > >
> > > > > > > 37 **Case** $j$ is not $k.$
> > > > > > >
> > > > > > > 38 $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ [definition of $Y[\sigma],$ from the case 37].
> > > > > >
> > > > > > 39 $k[(j, j) :: \varepsilon]$ is $k[\varepsilon]$ [by $\curlyvee$ elimination on 32, which ends 33 and 37].
> > > > >
> > > > > 40 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends 31].
> > > > >
> > > > > 41 $Q[(j, j) :: \varepsilon]$ is $Q[\varepsilon]$ [by $\curlywedge$ elimination on the choice in 21, then part 2, from 40].
> > > > >
> > > > > 42 $Q$ is a component of $P$ [definition of *component*, from the choice in 21].
> > > > >
> > > > > 43 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 21, then Definition 1.4].
> > > > >
> > > > > 44 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 42 and 43].
> > > > >
> > > > > 45 $Q[\varepsilon]$ is $Q$ [by $\curlywedge$ elimination on the choice in 21, then $\Rightarrow$ elimination, from 44].
> > > > >
> > > > > 46 $P[\varepsilon]$ is $P$ [Definition 1.5, from the choice in 21, 30, 41 and 45].
> > > >
> > > > 47 $P[\varepsilon]$ is $P$ [by $\bigvee$ elimination on the case 20, twice, which ends 21. The letters $j$ and $Q$ are not free in this statement].
> > >
> > > > 48 **Case** $P$ is $\sharp.$
> > > >
> > > > 49 $P[\varepsilon]$ is $\sharp$ [Definition 1.5, from the case 48].
> > > >
> > > > 50 $P[\varepsilon]$ is $P$ [equality, from 49 and the case 48].
> > >
> > > 51 $P[\varepsilon]$ is $P$ [by $\curlyvee$ elimination on 4, three times, which ends 5, 11, 20 and 48].
> >
> > 52 $H(P)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 53 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

54 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

55 $H(P)$ for every tuple $P$ [C11, from above]. ∎

*Proof of part 4.* Let $P$ be any statement, $k$ any letter for objects, and $X$ any term of the kind of $k.$ Suppose
that $k$ is not free in $P.$

> 1 **Any** letter $j$ that is free in $P.$
>
> 2 $j$ is not $k$ [C8, part 2, for the statement that $X$ is free in $P,$ from 1 and the supposition of the proof].
>
> 3 $j[X/k]$ is $j[\varepsilon]$ [definition of $Y[\sigma],$ and C8, part 1, from above].

4 $j[X/k]$ is $j[\varepsilon]$ for every letter $j$ that is free in $P$ [by $\bigwedge$ introduction, which ends 1].

5 $P[X/k]$ is $P[\varepsilon]$ [part 2, from above].

6 $P[\varepsilon]$ is $P$ [part 3, for statements].

7 $P[X/k]$ is $P$ [equality, from 5 and 6].

8 If $k$ is not free in $P,$ then $P[X/k]$ is $P$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 This holds for all $P,$ $k$ and $X$ [by $\bigwedge$ introduction, which ends the scope of $P,$ $k$ and $X$]. ∎

---

**C32 (exchanging a letter and back).** Let $j$ and $k$ be different letters for objects of the same kind.

1. If $j$ does not stand in the term $Y,$ then $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y.$
2. If $j$ does not stand in the statement $P,$ then $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j]$ is $P.$

*Proof of part 1.* Let $j$ and $k$ be any letters for objects of the same kind. "The assertion" means: $k$ does not
stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y.$ The proof is by C11, where $H(Y)$ is: if $Y$ is a term, and $j$ does not
stand in $Y,$ then the assertion. Suppose that $j$ is not $k.$

1 $k$ is not $j$ [C8, part 1, from the supposition of the proof].

> 2 **Any** tuple $Y.$
>
> > 3 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 4 **Suppose** $Y$ is a term, and that $j$ does not stand in $Y.$
> > >
> > > 5 $Y$ is a letter for objects, or $Y$ is $F :: L$ for some $F$ and $L$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.1].
> > >
> > > > 6 **Case** $Y$ is a letter for objects.
> > > >
> > > > 7 $Y$ is $k,$ or $Y$ is not $k$ [C9].
> > > >
> > > > > 8 **Case** $Y$ is $k.$
> > > > >
> > > > > 9 $Y[j/k]$ is $j$ [definition of $Y[\sigma],$ from the case 8].
> > > > >
> > > > > 10 $j[k/j]$ is $k$ [definition of $Y[\sigma]$].
> > > > >
> > > > > 11 $k$ does not stand in $j$ [definition of *stands in*, from 1].
> > > > >
> > > > > 12 $k$ does not stand in $Y[j/k]$ [equality, from 9 and 11].
> > > > >
> > > > > 13 $Y[j/k][k/j]$ is $Y$ [equality, from 9, 10 and the case 8].
> > > > >
> > > > > 14 The assertion [by $\curlywedge$ introduction, from 12 and 13].
> > > >
> > > > > 15 **Case** $Y$ is not $k.$
> > > > >
> > > > > 16 $j$ is not $Y$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, from the case 6].
> > > > >
> > > > > 17 $k$ is not $Y$ [C8, part 1, from the case 15].
> > > > >
> > > > > 18 $Y[j/k]$ is $Y$ [definition of $Y[\sigma],$ from 17].
> > > > >
> > > > > 19 $Y[k/j]$ is $Y$ [definition of $Y[\sigma],$ from 16].
> > > > >
> > > > > 20 $k$ does not stand in $Y$ [definition of *stands in*, from 17].
> > > > >
> > > > > 21 $k$ does not stand in $Y[j/k]$ [equality, from 18 and 20].
> > > > >
> > > > > 22 $Y[j/k][k/j]$ is $Y$ [equality, from 18 and 19].
> > > > >
> > > > > 23 The assertion [by $\curlywedge$ introduction, from 21 and 22].
> > > >
> > > > 24 The assertion [by $\curlyvee$ elimination on 7, which ends 8 and 15].
> > >
> > > > 25 **Case** $Y$ is $F :: L$ for some $F$ and $L.$
> > > >
> > > > > 26 **Some** $F$ and $L$ such that $Y$ is $F :: L.$
> > > > >
> > > > > 27 For every component $Z$ of $L,$ $j$ does not stand in $Z$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C10, part 5, from left to right, from the choice in 26].
> > > > >
> > > > > > 28 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 29 $Z$ is a term [by $\curlywedge$ elimination on the supposition 4, then C21, part 3, from the choice in 26 and 28].
> > > > > >
> > > > > > 30 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 31 $Z$ is a component of $Y$ [definition of *component*, from the choice in 26 and 28].
> > > > > >
> > > > > > 32 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 3, 30 and 31].
> > > > > >
> > > > > > 33 $j$ does not stand in $Z$ [by $\bigwedge$ elimination, from 27 and 28].
> > > > > >
> > > > > > 34 $Z$ is a term, and $j$ does not stand in $Z$ [by $\curlywedge$ introduction, from 29 and 33].
> > > > > >
> > > > > > 35 $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\Rightarrow$ elimination, from 32 and 34].
> > > > >
> > > > > 36 This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 28].
> > > > >
> > > > > > 37 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 38 $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\bigwedge$ elimination, from 36 and 37].
> > > > > >
> > > > > > 39 $Z[j/k][k/j]$ is $Z$ [by $\curlywedge$ elimination, from above].
> > > > >
> > > > > 40 $Z[j/k][k/j]$ is $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 37].
> > > > >
> > > > > 41 $L[j/k][k/j]$ is $L$ [C13, part 3, from above].
> > > > >
> > > > > > 42 **Any** component $W$ of $L[j/k].$
> > > > > >
> > > > > > 43 $W$ is $Z[j/k]$ for some component $Z$ of $L$ [C13, part 4, from above].
> > > > > >
> > > > > > > 44 **Some** component $Z$ of $L$ such that $W$ is $Z[j/k].$
> > > > > > >
> > > > > > > 45 $k$ does not stand in $Z[j/k],$ and $Z[j/k][k/j]$ is $Z$ [by $\curlywedge$ elimination on the choice in 44, then $\bigwedge$ elimination, from 36].
> > > > > > >
> > > > > > > 46 $k$ does not stand in $W$ [by $\curlywedge$ elimination on the choice in 44 and on 45, then equality].
> > > > > >
> > > > > > 47 $k$ does not stand in $W$ [by $\bigvee$ elimination on 43, which ends 44. The letter $Z$ is not free in this statement].
> > > > >
> > > > > 48 For every component $W$ of $L[j/k],$ $k$ does not stand in $W$ [by $\bigwedge$ introduction, which ends 42].
> > > > >
> > > > > 49 $k$ does not stand in $Y[j/k]$ [definition of $Y[\sigma]$ and of *stands in*, and C10, part 5, from right to left, from the choice in 26 and 48].
> > > > >
> > > > > 50 $Y[j/k][k/j]$ is $Y$ [definition of $Y[\sigma],$ from the choice in 26 and 41].
> > > > >
> > > > > 51 The assertion [by $\curlywedge$ introduction, from 49 and 50].
> > > >
> > > > 52 The assertion [by $\bigvee$ elimination on the case 25, twice, which ends 26. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 53 The assertion [by $\curlyvee$ elimination on 5, which ends 6 and 25].
> >
> > 54 $H(Y)$ [by $\Rightarrow$ introduction, which ends 4].
>
> 55 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].

56 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 2].

57 $H(Y)$ for every tuple $Y$ [C11, from above].

58 If $j$ is not $k,$ then $H(Y)$ for every tuple $Y$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

59 This holds for all letters $j$ and $k$ for objects of the same kind [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Proof of part 2.* Let $j$ and $k$ be any letters for objects of the same kind. "The assertion" means: $j$ is not free
in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j]$ is $P.$ The proof is by C11, where $H(P)$ is: if $P$ is a
statement, and $j$ does not stand in $P,$ then the assertion. Suppose that $j$ is not $k.$

1 $k$ is not $j$ [C8, part 1, from the supposition of the proof].

> 2 **Any** tuple $P.$
>
> > 3 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 4 **Suppose** $P$ is a statement, and that $j$ does not stand in $P.$
> > >
> > > 5 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q,$ or $P$ is $\sharp$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.4].
> > >
> > > > 6 **Case** $P$ is $X = Y$ for some terms $X$ and $Y.$
> > > >
> > > > > 7 **Some** terms $X$ and $Y$ such that $P$ is $X = Y.$
> > > > >
> > > > > 8 $j$ does not stand in $X,$ and $j$ does not stand in $Y$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C16, part 1, from left to right, from the choice in 7].
> > > > >
> > > > > 9 $k$ does not stand in $X[j/k],$ and $X[j/k][k/j]$ is $X$ [by $\curlywedge$ elimination on 8, then part 1].
> > > > >
> > > > > 10 $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j]$ is $Y$ [by $\curlywedge$ elimination on 8, then part 1].
> > > > >
> > > > > 11 $j$ is not free in $P$ [definition of *free in*, and C16, part 1, from right to left, from the choice in 7 and 8].
> > > > >
> > > > > 12 $k$ does not stand in $X[j/k],$ and $k$ does not stand in $Y[j/k]$ [by $\curlywedge$ elimination on 9 and on 10, then $\curlywedge$ introduction].
> > > > >
> > > > > 13 $k$ is not free in $P[j/k]$ [Definition 1.5, definition of *free in*, and C16, part 1, from right to left, from the choice in 7 and 12].
> > > > >
> > > > > 14 $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 9 and on 10, then Definition 1.5, twice, from the choice in 7].
> > > > >
> > > > > 15 The assertion [by $\curlywedge$ introduction, twice, from 11, 13 and 14].
> > > >
> > > > 16 The assertion [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $X$ and $Y$ are not free in this statement].
> > >
> > > > 17 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 18 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 19 $j$ does not stand in $Q,$ and $j$ does not stand in $R$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C16, part 1, from left to right, from the choice in 18].
> > > > >
> > > > > 20 $Q$ is a component of $P$ [definition of *component*, from the choice in 18].
> > > > >
> > > > > 21 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 18, then Definition 1.4].
> > > > >
> > > > > 22 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 3, 20 and 21].
> > > > >
> > > > > 23 $Q$ is a statement, and $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the choice in 18 and on 19, then $\curlywedge$ introduction].
> > > > >
> > > > > 24 $j$ is not free in $Q,$ $k$ is not free in $Q[j/k],$ and $Q[j/k][k/j]$ is $Q$ [by $\Rightarrow$ elimination, from 22 and 23].
> > > > >
> > > > > 25 $j$ is not free in $R,$ $k$ is not free in $R[j/k],$ and $R[j/k][k/j]$ is $R$ [the steps 20 to 24, with $R$ for $Q$].
> > > > >
> > > > > 26 $j$ is not free in $Q,$ and $j$ is not free in $R$ [by $\curlywedge$ elimination on 24 and on 25, then $\curlywedge$ introduction].
> > > > >
> > > > > 27 $j$ is not free in $P$ [definition of *free in*, and C16, part 1, from right to left, from the choice in 18 and 26].
> > > > >
> > > > > 28 $k$ is not free in $Q[j/k],$ and $k$ is not free in $R[j/k]$ [by $\curlywedge$ elimination on 24 and on 25, then $\curlywedge$ introduction].
> > > > >
> > > > > 29 $k$ is not free in $P[j/k]$ [Definition 1.5, definition of *free in*, and C16, part 1, from right to left, from the choice in 18 and 28].
> > > > >
> > > > > 30 $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 24 and on 25, then Definition 1.5, twice, from the choice in 18].
> > > > >
> > > > > 31 The assertion [by $\curlywedge$ introduction, twice, from 27, 29 and 30].
> > > >
> > > > 32 The assertion [by $\bigvee$ elimination on the case 17, twice, which ends 18. The letters $Q$ and $R$ are not free in this statement].
> > >
> > > > 33 **Case** $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q$ for some letter $i$ and some statement $Q.$ The steps are written for $\bigwedge.$ For $\bigvee,$ put $\bigvee$ for $\bigwedge.$
> > > >
> > > > > 34 **Some** letter $i$ and some statement $Q$ such that $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q.$
> > > > >
> > > > > 35 $j$ is not $i,$ and $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C16, part 1, from left to right, from the choice in 34].
> > > > >
> > > > > 36 $j$ is not $i$ [by $\curlywedge$ elimination, from above].
> > > > >
> > > > > 37 $i$ is not $j$ [C8, part 1, from above].
> > > > >
> > > > > 38 $Q$ is a component of $P$ [definition of *component*, from the choice in 34].
> > > > >
> > > > > 39 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 34, then Definition 1.4].
> > > > >
> > > > > 40 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 3, 38 and 39].
> > > > >
> > > > > 41 $Q$ is a statement, and $j$ does not stand in $Q$ [by $\curlywedge$ elimination on the choice in 34 and on 35, then $\curlywedge$ introduction].
> > > > >
> > > > > 42 $j$ is not free in $Q,$ $k$ is not free in $Q[j/k],$ and $Q[j/k][k/j]$ is $Q$ [by $\Rightarrow$ elimination, from 40 and 41].
> > > > >
> > > > > 43 If $j$ is free in $P,$ then $j$ is free in $Q$ [definition of *free in*, from the choice in 34].
> > > > >
> > > > > 44 $j$ is not free in $P$ [by $\curlywedge$ elimination on 42, then C16, part 2, from 43].
> > > > >
> > > > > 45 $i$ is $k,$ or $i$ is not $k$ [C9].
> > > > >
> > > > > > 46 **Case** $i$ is $k.$
> > > > > >
> > > > > > 47 $k$ is not free in $P$ [definition of *free in*, from the choice in 34 and the case 46].
> > > > > >
> > > > > > 48 $P[j/k]$ is $P$ [C31, part 4, from above].
> > > > > >
> > > > > > 49 $P[k/j]$ is $P$ [C31, part 4, from 44].
> > > > > >
> > > > > > 50 $k$ is not free in $P[j/k]$ [equality, from 47 and 48].
> > > > > >
> > > > > > 51 $P[j/k][k/j]$ is $P$ [equality, from 48 and 49].
> > > > > >
> > > > > > 52 The assertion [by $\curlywedge$ introduction, twice, from 44, 50 and 51].
> > > > >
> > > > > > 53 **Case** $i$ is not $k.$
> > > > > >
> > > > > > 54 $i$ is not free in $P$ [definition of *free in*, from the choice in 34].
> > > > > >
> > > > > > > 55 **Any** letter $l$ that is free in $P.$
> > > > > > >
> > > > > > > 56 $l$ is not $i$ [C8, part 2, for the statement that $X$ is free in $P,$ from 55 and 54].
> > > > > > >
> > > > > > > 57 $i$ is not $l$ [C8, part 1, from above].
> > > > > > >
> > > > > > > 58 $k$ is $l,$ or $k$ is not $l$ [C9].
> > > > > > >
> > > > > > > > 59 **Case** $k$ is $l.$
> > > > > > > >
> > > > > > > > 60 $l[j/k]$ is $j$ [definition of $Y[\sigma],$ from the case 59].
> > > > > > > >
> > > > > > > > 61 $i$ does not stand in $j$ [definition of *stands in*, from 37].
> > > > > > > >
> > > > > > > > 62 $i$ does not stand in $l[j/k]$ [equality, from 60 and 61].
> > > > > > >
> > > > > > > > 63 **Case** $k$ is not $l.$
> > > > > > > >
> > > > > > > > 64 $l[j/k]$ is $l$ [definition of $Y[\sigma],$ from the case 63].
> > > > > > > >
> > > > > > > > 65 $i$ does not stand in $l$ [definition of *stands in*, from 57].
> > > > > > > >
> > > > > > > > 66 $i$ does not stand in $l[j/k]$ [equality, from 64 and 65].
> > > > > > >
> > > > > > > 67 $i$ does not stand in $l[j/k]$ [by $\curlyvee$ elimination on 58, which ends 59 and 63].
> > > > > >
> > > > > > 68 This holds for every letter $l$ that is free in $P$ [by $\bigwedge$ introduction, which ends 55].
> > > > > >
> > > > > > 69 $P[j/k]$ is $\bigwedge i\ Q[i/i, j/k]$ [Definition 1.5, from the choice in 34 and 68].
> > > > > >
> > > > > > > 70 **Any** letter $l$ for objects.
> > > > > > >
> > > > > > > 71 $i$ is $l,$ or $i$ is not $l$ [C9].
> > > > > > >
> > > > > > > > 72 **Case** $i$ is $l.$
> > > > > > > >
> > > > > > > > 73 $l[i/i, j/k]$ is $i$ [definition of $Y[\sigma],$ from the case 72].
> > > > > > > >
> > > > > > > > 74 $i[j/k]$ is $i$ [definition of $Y[\sigma],$ and C8, part 1, from the case 53].
> > > > > > > >
> > > > > > > > 75 $l[i/i, j/k]$ is $l[j/k]$ [equality, from 73, 74 and the case 72].
> > > > > > >
> > > > > > > > 76 **Case** $i$ is not $l.$
> > > > > > > >
> > > > > > > > 77 $l[i/i, j/k]$ is $l[j/k]$ [definition of $Y[\sigma],$ from the case 76].
> > > > > > >
> > > > > > > 78 $l[i/i, j/k]$ is $l[j/k]$ [by $\curlyvee$ elimination on 71, which ends 72 and 76].
> > > > > >
> > > > > > 79 This holds for every letter $l$ for objects [by $\bigwedge$ introduction, which ends 70].
> > > > > >
> > > > > > 80 $Q[i/i, j/k]$ is $Q[j/k]$ [by $\curlywedge$ elimination on the choice in 34, then C31, part 2, from 79].
> > > > > >
> > > > > > 81 $P[j/k]$ is $\bigwedge i\ Q[j/k]$ [equality, from 69 and 80].
> > > > > >
> > > > > > 82 If $k$ is free in $P[j/k],$ then $k$ is free in $Q[j/k]$ [definition of *free in*, from above].
> > > > > >
> > > > > > 83 $k$ is not free in $P[j/k]$ [by $\curlywedge$ elimination on 42, then C16, part 2, from 82].
> > > > > >
> > > > > > 84 $i$ is not free in $P[j/k]$ [definition of *free in*, from 81].
> > > > > >
> > > > > > 85 For every letter $l$ that is free in $P[j/k],$ $i$ does not stand in $l[k/j]$ [the steps 55 to 68, with $P[j/k]$ for $P,$ and with $j$ and $k$ exchanged. 84 takes the place of 54, and the case 53 that of 37].
> > > > > >
> > > > > > 86 $P[j/k][k/j]$ is $\bigwedge i\ Q[j/k][i/i, k/j]$ [Definition 1.5, from 81 and 85].
> > > > > >
> > > > > > 87 $l[i/i, k/j]$ is $l[k/j]$ for every letter $l$ for objects [the steps 70 to 79, with $j$ and $k$ exchanged. 37 takes the place of the case 53].
> > > > > >
> > > > > > 88 $Q[j/k]$ is a statement [by $\curlywedge$ elimination on the choice in 34, then C30].
> > > > > >
> > > > > > 89 $Q[j/k][i/i, k/j]$ is $Q[j/k][k/j]$ [C31, part 2, from 87 and 88].
> > > > > >
> > > > > > 90 $P[j/k][k/j]$ is $P$ [by $\curlywedge$ elimination on 42, then equality, from the choice in 34, 86 and 89].
> > > > > >
> > > > > > 91 The assertion [by $\curlywedge$ introduction, twice, from 44, 83 and 90].
> > > > >
> > > > > 92 The assertion [by $\curlyvee$ elimination on 45, which ends 46 and 53].
> > > >
> > > > 93 The assertion [by $\bigvee$ elimination on the case 33, twice, which ends 34. The letters $i$ and $Q$ are not free in this statement].
> > >
> > > > 94 **Case** $P$ is $\sharp.$
> > > >
> > > > 95 $P[j/k]$ is $P$ [Definition 1.5, from the case 94].
> > > >
> > > > 96 $P[k/j]$ is $P$ [Definition 1.5, from the case 94].
> > > >
> > > > 97 $j$ is not free in $P$ [definition of *free in*, from the case 94].
> > > >
> > > > 98 $k$ is not free in $P$ [definition of *free in*, from the case 94].
> > > >
> > > > 99 $k$ is not free in $P[j/k]$ [equality, from 95 and 98].
> > > >
> > > > 100 $P[j/k][k/j]$ is $P$ [equality, from 95 and 96].
> > > >
> > > > 101 The assertion [by $\curlywedge$ introduction, twice, from 97, 99 and 100].
> > >
> > > 102 The assertion [by $\curlyvee$ elimination on 5, three times, which ends 6, 17, 33 and 94].
> >
> > 103 $H(P)$ [by $\Rightarrow$ introduction, which ends 4].
>
> 104 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 3].

105 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 2].

106 $H(P)$ for every tuple $P$ [C11, from above].

107 If $j$ is not $k,$ then $H(P)$ for every tuple $P$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

108 This holds for all letters $j$ and $k$ for objects of the same kind [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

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

**Plain symbols.** A symbol $p$ is called ***plain*** if it is one of the twelve symbols without a number.
$\mathrm{Plain}(p),$ which is used in the table, says this. It stands for:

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

**The rules in exact form.** The following table contains the rules of §1.1.1.2, under the same names. There,
they are rules for English statements about any numbers, signs and tuples, and $S$ also contains the letters that have
been introduced. Here, they are rules for the statements of Definition 1.4, which speak about objects, and $S$ contains only
statements. Letters for objects need not be introduced, because every assignment gives each of them a value, which is an
object of its kind (§1.1.5.5). For this, every kind needs an object, and there is one: $0$ is a number, $\lambda$ is a symbol, and
$\varepsilon$ is a list of every kind. So it can be stated exactly when a rule may be used.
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

---

**2. Transitivity.** If $X = Y$ and $Y = Z$ are proved from $S,$ then so is $X = Z.$

*Proof.* Let $P(j)$ be $X = j.$

1. $S \Vdash Y = Z$ [the second condition].
2. $S \Vdash X = Y$ [the first condition]. This is $S \Vdash P(Y).$
3. $S \Vdash X = Z$ [Substitutivity, with $Y$ for $X$ and $Z$ for $Y,$ from 1 and 2]. This is $S \Vdash P(Z).$ ∎

---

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

---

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

---

**5. Order.** $\bigwedge j \bigwedge k\ P$ and $\bigwedge k \bigwedge j\ P$ can be proved from each other.

*Proof.* Let $Q$ be $\bigwedge j \bigwedge k\ P.$ $l[j/j]$ is $l[\varepsilon]$ for every letter $l,$ and so
$P[j/j]$ is $P$ [C31, parts 2 and 3]. In the same way, $P[k/k]$ is $P.$

1. $Q \Vdash \bigwedge j \bigwedge k\ P$ [Supposition].
2. $Q \Vdash \bigwedge k\ P$ [by $\bigwedge$ elimination, with $j$ for $X,$ from 1].
3. $Q \Vdash P$ [by $\bigwedge$ elimination, with $k$ for $X,$ from 2].
4. $Q \Vdash \bigwedge j\ P$ [by $\bigwedge$ introduction, from 3. The letter $j$ is not free in $Q$].
5. $Q \Vdash \bigwedge k \bigwedge j\ P$ [by $\bigwedge$ introduction, from 4. The letter $k$ is not free in $Q$].

The other direction is proved by the same steps, with $j$ and $k$ exchanged. ∎

---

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

---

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
- **Blocks.** In all proofs of chapters 1, 2 and 4, suppositions, cases, choices and general letters begin blocks, which are ended as described in §1.1.2.2. The steps are numbered 1, 2, 3 and so on.
- **Brackets in proofs.** In chapters 1, 2 and 4, the bracket [conjunctions] is no longer used. The brackets follow §1.1.2.4 and §1.1.2.5: they name one rule, apart from the four exceptions, and other conclusions are divided into several steps. If $\Rightarrow$ introduction or $\Rightarrow$ elimination is used for *is not* or *different*, the bracket contains the word *definitional* (§1.1.2.3). A cited equivalence gets its direction. §1.2.3 no longer describes *conjunctions* as a routine step.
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
