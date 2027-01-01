# Chapter 1. Numbers, signs and lists

This chapter says exactly what the Description takes as *given* (§0.5.3), and proves
from it what the later chapters need. It has five sections:

- *What is taken as given* (§1.1);
- *How proofs are written* (§1.2);
- *Numbers* (§1.3);
- *Lists* (§1.4);
- *Inductive definitions* (§1.5).

## 1.1 What is taken as given

This section has ten parts: *The primitive concepts* (§1.1.1), *How proofs are written* (§1.1.2), *First
consequences* (§1.1.3), *Mappings and recursion* (§1.1.4), *Components and joined tuples* (§1.1.5), *Kinds, objects and
lists* (§1.1.6), *Terms and equations* (§1.1.7), *Function definitions* (§1.1.8), *Statements* (§1.1.9), and *Logic and
induction* (§1.1.10).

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
- **Signs.** A sign is what is written as one unit in a language. There are two sorts of signs:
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
*terms* (§1.1.7.3). For example, the equation $\mathrm{pred}(1) = 0$ is true, because both sides stand for the same
number (§1.1.8.3). But its two sides are different tuples. So it is not true that $\mathrm{pred}(1) \doteq 0,$ if we
speak about these terms.

That *it can be determined whether* something is true means here: it is true, or it is not true. This has to be
stated where it holds, because our logic does not say it for every statement (§1.1.1.2).

- **All three concepts**
  - **G1 (numbers, signs and tuples are different things).** Nothing is more than one of these: a number, a sign, a tuple. This means: if $X$ is a number, then $X$ is not a sign, and not a tuple; if $X$ is a sign, then $X$ is not a number, and not a tuple; and if $X$ is a tuple, then $X$ is not a number, and not a sign. It can always be determined which of them it is: it is a number, a sign or a tuple, and for each of the three, it can be determined whether it is one.
- **Numbers**
  - **N1** ($0$ **and** $k\texttt{+1}$ **are numbers**).
    - $0$ is a number.
    - For any number $k,$ $k\texttt{+1}$ is a number.
  - **N2 (*induction*: what holds for** $0,$ **and passes from** $k$ **to** $k\texttt{+1},$ **holds for every number).** Let $H(k)$ be any statement about $k.$ To show that $H(k)$ for every number $k,$ we show two things:
    1. $H(0).$
    2. For every number $k,$ if $H(k),$ then $H(k\texttt{+1}).$
  - **N3** ($k\texttt{+1}$ **is never** $0$). $k\texttt{+1} \mathrel{\sim\doteq} 0.$
  - **N4** ($k\texttt{+1}$ **determines** $k$). $j\texttt{+1} \doteq k\texttt{+1} \Rightarrow j \doteq k.$
- **Signs**
  - **S1 (every sign is a mark or a symbol).**
    - Every sign is either a mark or a symbol, and not both. It can always be determined which of the two it is.
    - For any two signs, it can be determined whether they are the same.
    - Marks that are introduced as different marks are different. For example, $=$ is not $\curlywedge.$
  - **S2 (these are the symbols, and no others).**
    - For every number $k,$ there are the four symbols $\mathsf v_k,$ $\mathsf U_k,$ $\mathsf c_k$ and $\mathsf r_k.$ Each of them, with its number, is a single symbol.
    - There are twelve symbols without a number: $\lambda,$ $\Pi,$ the opening and the closing parenthesis, the colon, the dot, $\vdash,$ $\equiv,$ $\mathsf{ctx},$ $\mu,$ the bar $\mid,$ and $\mathsf{end}.$
    - There are no other symbols.
  - **S3 (symbols that are written differently are different).**
    - The twelve symbols without a number are different from each other, and from all symbols with a number.
    - Two symbols with a number are the same only if they have the same letter and the same number.
- **Tuples**
  - **T1** ($\varepsilon$ **and** $X :: L$ **are tuples**).
    - $\varepsilon$ is a tuple.
    - For any $X$ and any tuple $L,$ $X :: L$ is a tuple.
  - **T2 (*induction*: what holds for** $\varepsilon,$ **and passes from the parts to** $X :: L,$ **holds for every tuple).** Let $H(L)$ be any statement about $L.$ To show that $H(L)$ for every tuple $L,$ we show two things:
    1. $H(\varepsilon).$
    2. Both of the following are true:
       - For every $X$ that is not a tuple and every tuple $L,$ if $H(L),$ then $H(X :: L).$
       - For every tuple $X$ and every tuple $L,$ if $H(X)$ and $H(L),$ then $H(X :: L).$
  - **T3** ($X :: L$ **is never empty**). $X :: L \mathrel{\sim\doteq} \varepsilon.$
  - **T4 (a tuple determines its first component and its rest).** $X :: L \doteq Y :: M \Rightarrow X \doteq Y \curlywedge L \doteq M.$
  - **T5 (in a tuple are its first component and what is in its rest).** We write $Y \in L$ for: $Y$ is a ***component*** of $L.$
    1. $\sim\negthinspace (Y \in \varepsilon).$
    2. $Y \in X :: L \Leftrightarrow Y \doteq X \curlyvee Y \in L.$

The marks $\mathrel{\sim\doteq},$ $\Rightarrow,$ $\curlywedge,$ $\curlyvee,$ $\sim$ and $\Leftrightarrow$ are explained in
§1.1.1.2. There is no *given* about ***recursion***, by which a thing $D(k)$ is defined from $k$ and $D(k'),$ where $k'$ is the
number before $k.$ That such definitions are possible is proved in §1.1.4. Why T5 is needed for this is explained in
§1.1.10.8.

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

Statements of the first three forms are called *conjunctions*, *disjunctions* and *implications* (Definition 1.4), and the
statement $\sim\negthinspace P$ (see below) is the *negation* of $P$ (§1.1.9.2).

The mark $\sharp$ stands for ***absurdity***, by which we mean a statement of which nothing else is said than that
it is never true. So $\sharp$ stands for untruth in general, and not for a particular untrue statement, such as the
statement $0 \doteq 1.$

Parentheses show which parts of a statement belong together, as in $(P \curlywedge Q) \Rightarrow R.$ They may be
omitted if the following order, from the strongest to the weakest, shows where they belong:

1. $\doteq$ and $\mathrel{\sim\doteq}$ (see below), $\in,$ and words such as *is a number*;
2. $\bigwedge X,$ $\bigvee X$ and $\sim;$
3. $\curlywedge;$
4. $\curlyvee;$
5. $\Rightarrow$ and $\Leftrightarrow.$

For example, $X \doteq Y \curlywedge P \Rightarrow Q$ stands for $((X \doteq Y) \curlywedge P) \Rightarrow Q.$ If
$\curlywedge$ or $\curlyvee$ is used several times in a row, the parts are joined from left to right:
$P \curlywedge Q \curlywedge R$ stands for $(P \curlywedge Q) \curlywedge R,$ and $P \curlyvee Q \curlyvee R$ for
$(P \curlyvee Q) \curlyvee R.$ The same order is used in *our formal language* (§1.1.7), in which exact statements are written later. More examples are given there (§1.1.9.3).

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
That some things are different comes only from what is *given*: G1, S1, S3, N3 and T3 say so for numbers, signs and
tuples. Every other difference is proved from these, as in C5 (§1.1.3.3).

**Intuitionistic logic.** The logic of the Description is ***intuitionistic logic***. This means that its rules
do not contain the ***law of excluded middle***, which says $P \curlyvee \sim\negthinspace P$ for every statement
$P.$ If this law is added to the rules, the result is ***classical logic***. That the law is not among our
rules has two consequences for proofs:

- *Alternatives.* A proof may use $P \curlyvee \sim\negthinspace P$ only for a statement $P$ for which this is *given* or has been proved, as in G1 and C6. These are the statements for which *it can be determined whether* they are true (§1.1.1.1). For example, we may not use without a proof that Goldbach's conjecture is true or not true.
- *Proofs by contradiction.* If $\sharp$ is proved from the supposition $\sim\negthinspace P,$ we may conclude $\sim\sim\negthinspace P,$ but this alone does not allow us to conclude $P.$ When we may conclude $P$ is said in §1.1.10.7.

**Natural deduction.** Our rules are those of ***natural deduction***. In such a system, the rules for a mark
are of two sorts:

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
- $X$ is *not free in* $R$ if $R$ says nothing about $X.$ The exact meaning of *free in* follows in §1.1.9.4.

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
to write down the rules, and prove nothing about them. In §1.1.10.3, $S$ becomes a tuple of statements.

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

In §1.1.10.4, the rules are stated once more in exact form, for the statements of Definition 1.4. There, $S$ contains no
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
| $p, q, r$ | *objects* (§1.1.6.1) |
| $s, t, u, w$ | *lists* (§1.1.6.2) |
| $K$ | *kinds* (§1.1.6.1) |
| $F, G, H$ | *function symbols* (§1.1.7.2), and *functions* (Definition 1.3) |
| $W, X, Y, Z$ | terms (§1.1.7.3) |
| $\Theta$ | *domains* (§1.1.7.2) |
| $L$ | tuples of terms (Definition 1.1) |
| $\sigma, \tau$ | *replacements* (§1.1.7.6) |
| $\varphi$ | marks |
| $P, Q, R$ | *statements* (Definition 1.4), and *properties* (Definition 1.6) |
| $S$ | letters and suppositions (§1.1.1.2), and tuples of statements (§1.1.10.3) |
| $x, y, z$ | variables of $\mathbf T$ (§2.2) |
| $a, b, c, d, e, f, g, h$ and $A, B, C, D, E, M, V$ | expressions (§2.3) |
| $\Gamma, \Delta$ | contexts (§3.1) |
| $J$ | what comes after $\vdash$ in a judgment (§3.2) |

A schematic letter with a subscript or with primes, such as $k_1,$ $k'$ or $k'',$ ranges over the same
things as the letter itself.

**Other uses.** In some places, a letter is used only for some of the things in its row, or for other
things:

- In §1.1.1 and §1.1.3 to §1.1.5, the letters are used as in the table below.
- In §1.1.7 and §1.1.8, $\alpha$ and $\beta$ stand for *assignments* (§1.1.7.5), $M$ and $N$ for tuples of objects, and $H$ and $V$ for what is proved.
- In chapters 2 and 3, $s,$ $t$ and $u$ stand for strings of symbols, and $p$ and $q$ for symbols, if nothing else is said.
- In chapter 4, $s,$ $t,$ $u$ and $w$ stand for lists of expressions.

The following table contains the letters of §1.1.1 and §1.1.3 to §1.1.5. They can also have subscripts and primes:

| Schematic letters | Range over |
|---|---|
| $i, j, k, l, m, n$ | numbers |
| $L, M, N, \rho, \sigma, \tau$ | tuples |
| $U, V, W, X, Y, Z$ | numbers, signs and tuples |
| $P, H$ | statements about one or more numbers, signs and tuples. $H$ stands for what is proved by induction. |
| $A, B, C, D, E, G, J, R$ and $b, c, d$ | *mappings* (§1.1.4.1) |

$Q$ stands for statements, and in §1.1.5.5 and §1.1.5.6 also for a mapping. $M_\tau$ (§1.1.5.6) is a mapping, although $M$
stands for tuples.

**Several objects.** Where this is said, $r$ stands for several objects. The exact meaning is
explained in §1.1.9.8.

**One kind at a time.** Within one definition, lemma or example, each of the letters $p,$ $q$ and $r$ stands for
objects of one *kind* (§1.1.6.1) only, and each of the letters $s,$ $t,$ $u$ and $w$ for lists of one kind only.

**Same or different.** Different letters may stand for the same thing. For example, $j$ and $k$ may
be the same number. Where two letters must stand for different things, this is said.

**Telling letters, symbols and words apart.** The way in which something is printed shows what it is:

- *Schematic letters* are printed in italic, such as $k,$ $s$ and $P,$ or are the Greek letters $\Gamma,$ $\Delta,$ $\Theta,$ $\sigma,$ $\tau,$ $\varphi,$ $\alpha$ and $\beta.$
- *Symbols* that are made of letters are printed in sans-serif type, such as $\mathsf v_0$ and $\mathsf{ctx}.$ For example, the $\mathsf c$ of $\mathsf c_0$ is part of a symbol, while $c$ is a schematic letter. Later, names of particular expressions are printed in this way too (§2.5). The Greek letters $\lambda,$ $\Pi$ and $\mu$ are symbols of $\mathbf T.$
- $\mathbf T,$ in bold type, is the name of the theory. The letter $T$ is not used as a schematic letter.
- *Typewriter type* is used only for the notation $\texttt{+1}$ (§1.1.1).
- *Words that the Description introduces* are printed in upright type, such as $\mathrm{pred}$ (§1.1.8.3) and $\mathrm{Occurs}$ (Definition 1.17).

#### 1.1.1.4 Omitting universal quantifiers

$\bigwedge X,$ or in words *for every* $X,$ is called a ***universal quantifier***.

**Convention.** Universal quantifiers at the very left of a *given* or a fact may be omitted.

For example, C5, part 1, says: $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X.$ Written in full, it is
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
description is used until §1.1.10. There, it is replaced by an exact one: when the kinds of objects (§1.1.6) and the
statements about them (§1.1.9) have been defined, a *proof* is defined too (Definition 1.8). §1.2 describes how
such proofs are written.

As in §1.1.1, $k$ stands for numbers, $L$ and $M$ for tuples, and $X,$ $Y$ and $Z$ for anything that is a number, a
sign or a tuple. $P$ and $Q$ stand for statements.

#### 1.1.2.1 Steps and their justifications

Every proof is a sequence of steps, which are numbered 1, 2, 3 and so on. Most steps make one claim, and give its
justification in brackets: the rules of logic, *givens*, definitions and facts that are used, and the earlier steps. The
rules of logic (§1.1.1.2) are cited by their marks. Only the proofs of §1.1.10 have another form, which is described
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
ended exactly once. After the end of a block, no other step cites a step of the block, and $Z$ no longer stands for the thing
that was chosen.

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

**The notation** $X \mathrel{\sim\doteq} Y.$ It stands for $\sim\negthinspace (X \doteq Y),$ and so for
$X \doteq Y \Rightarrow \sharp.$ So the two rules are used for it in the same way. This also holds for negations in words, such as
$j$ *does not stand in* $Y.$

#### 1.1.2.4 What a bracket can name

A bracket names one of the following:

- one rule of logic (if it is used several times in a row, the bracket says how often);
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
several steps. From §1.3 on, there are also *routine steps* (§1.2.3).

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
*some pair in* $\sigma.$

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

This subsection has three parts: *The forms of numbers* (§1.1.3.1), *The forms of tuples* (§1.1.3.2), and *When two things
are the same* (§1.1.3.3).

**Facts.** From here to §1.1.9, facts are proved from what is *given*. They have the labels C1 to C47, and are cited by them.
The words in parentheses after the label of a *given* or a fact are its *headline*: they say briefly what is claimed. Before
each proof, a paragraph with the label *Approach* says how the proof works. Neither of them is a part of the statement or
of the proof. So they are not cited, and no step relies on them.

In §1.1.3 to §1.1.5, the letters are used as in the second table of §1.1.1.3. So $\bigwedge L$ means *for every tuple* $L,$
and $\bigwedge k$ means *for every number* $k$ (§1.1.1.2). Universal quantifiers are often omitted (§1.1.1.4). For example,
C1 is meant for every number $k.$ In some facts, $H(X)$ and $P(X)$ can be any statements about $X,$ for example in C2 and C5.
In the other facts, $H(X)$ is one particular statement, and the proof says at the beginning which one. If C5 is cited, the
bracket says what $P(X)$ is.

#### 1.1.3.1 The forms of numbers

**C1 (the forms of numbers).** $k \doteq 0 \curlyvee \bigvee l\ k \doteq l\texttt{+1}.$

*Approach.* Induction on numbers, in which the induction hypothesis is not needed: $k\texttt{+1}$ has the second form,
with $k$ for $l.$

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

#### 1.1.3.2 The forms of tuples

**C2 (simple induction on tuples).**
$H(\varepsilon) \curlywedge \bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge L\ H(L).$

*Approach.* T2 gives the same conclusion, but its step has the supposition $H(X) \curlywedge H(L).$ A step that needs
only $H(L)$ can be used there.

*Proof.* By T2, where $H(L)$ is the same statement as in C2. Suppose that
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

**C3 (the forms of tuples).** $M \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ M \doteq X :: L.$

*Approach.* As for C1, with C2 in place of N2.

*Proof.* By C2, where $H(M)$ is: $M \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ M \doteq X :: L.$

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

9 $\bigwedge M\ H(M)$ [C2, from 2 and 8]. ∎

#### 1.1.3.3 When two things are the same

**C4 (when two tuples are the same).**

1. $X :: L \doteq Y :: M \Leftrightarrow X \doteq Y \curlywedge L \doteq M.$
2. $(X, Y) \doteq (X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'.$
3. $(X, Y, Z) \doteq (X', Y', Z') \Rightarrow X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'.$

*Approach.* From left to right, this is T4. From right to left, it is equality.

*Proof of part 1.* Let $X$ and $Y$ be anything, and $L$ and $M$ any tuples.

1 $X :: L \doteq Y :: M \Rightarrow X \doteq Y \curlywedge L \doteq M$ [T4].

> 2 **Suppose** $X \doteq Y \curlywedge L \doteq M.$
>
> 3 $X :: L \doteq Y :: M$ [by $\curlywedge$ elimination on the supposition 2, then equality].

4 $X \doteq Y \curlywedge L \doteq M \Rightarrow X :: L \doteq Y :: M$ [by $\Rightarrow$ introduction, which ends 2].

5 $X :: L \doteq Y :: M \Leftrightarrow X \doteq Y \curlywedge L \doteq M$ [by $\curlywedge$ introduction, from 1 and 4].

6 This holds for all $X,$ $Y,$ $L$ and $M$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $L$ and $M$]. ∎

*Approach.* A pair is $X :: (Y),$ and $(Y)$ is $Y :: \varepsilon.$ So part 1 is used twice.

*Proof of part 2.* Let $X,$ $Y,$ $X'$ and $Y'$ be anything. Suppose that $(X, Y) \doteq (X', Y').$

1 $X \doteq X' \curlywedge (Y) \doteq (Y')$ [part 1, from left to right, from the supposition of the proof, because $(X, Y) \doteq X :: (Y)$].

2 $Y \doteq Y' \curlywedge \varepsilon \doteq \varepsilon$ [by $\curlywedge$ elimination on 1, then part 1, from left to right, because $(Y) \doteq Y :: \varepsilon$].

3 $Y \doteq Y'$ [by $\curlywedge$ elimination, from above].

4 $X \doteq X' \curlywedge Y \doteq Y'$ [by $\curlywedge$ elimination on 1, then $\curlywedge$ introduction, from 3].

5 $(X, Y) \doteq (X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 This holds for all $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $X'$ and $Y'$]. ∎

*Approach.* $(X, Y, Z)$ is $X :: (Y, Z).$ So part 1 is used first, and then part 2.

*Proof of part 3.* Let $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ be anything. Suppose that $(X, Y, Z) \doteq (X', Y', Z').$

1 $X \doteq X' \curlywedge (Y, Z) \doteq (Y', Z')$ [part 1, from left to right, from the supposition of the proof, because $(X, Y, Z) \doteq X :: (Y, Z)$].

2 $Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\curlywedge$ elimination on 1, then part 2].

3 $X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\curlywedge$ elimination on 1 and on 2, then $\curlywedge$ introduction, twice].

4 $(X, Y, Z) \doteq (X', Y', Z') \Rightarrow X \doteq X' \curlywedge Y \doteq Y' \curlywedge Z \doteq Z'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 This holds for all $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y,$ $Z,$ $X',$ $Y'$ and $Z'$]. ∎

---

**Example.** $((0, \lambda), 0) \mathrel{\sim\doteq} (0, \lambda, 0).$

*Approach.* The first components would be the same. So a tuple would be the number $0,$ which G1 excludes.

*Proof.* Suppose that $((0, \lambda), 0) \doteq (0, \lambda, 0).$

1 $(0, \lambda) \doteq 0 \curlywedge (0) \doteq (\lambda, 0)$ [C4, part 1, from left to right, from the supposition of the proof].

2 $(0, \lambda) \doteq 0$ [by $\curlywedge$ elimination, from above].

3 $(0, \lambda)$ is a tuple [T1].

4 $(0, \lambda) \text{ is a tuple} \Rightarrow \sim\negthinspace ((0, \lambda) \text{ is a number})$ [G1].

5 $\sim\negthinspace ((0, \lambda) \text{ is a number})$ [by $\Rightarrow$ elimination, from 4 and 3].

6 $0$ is a number [N1].

7 $(0, \lambda)$ is a number [equality, from 2 and 6].

8 $\sharp$ [by $\Rightarrow$ elimination, from 5 and 7].

9 $((0, \lambda), 0) \mathrel{\sim\doteq} (0, \lambda, 0)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**C5 (when two things are different).**

1. $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X.$
2. $P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y.$
3. $L \mathrel{\sim\doteq} 0.$

*Approach.* Equality can be read in both directions.

*Proof of part 1.* Let $X$ and $Y$ be anything. Suppose that $X \mathrel{\sim\doteq} Y.$ Suppose that $Y \doteq X.$

1 $X \doteq Y$ [equality, from the second supposition of the proof].

2 $\sharp$ [by $\Rightarrow$ elimination, from the first supposition of the proof and 1].

3 $Y \mathrel{\sim\doteq} X$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

4 $X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

5 $\bigwedge X\ \bigwedge Y\ (X \mathrel{\sim\doteq} Y \Rightarrow Y \mathrel{\sim\doteq} X)$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $Y$]. ∎

*Approach.* If $X$ and $Y$ were the same, then $P(Y)$ would follow from $P(X).$

*Proof of part 2.* Let $X$ and $Y$ be anything. Suppose that $P(X) \curlywedge \sim\negthinspace P(Y).$ Suppose that
$X \doteq Y.$

1 $P(Y)$ [by $\curlywedge$ elimination on the first supposition of the proof, then equality, from the second supposition of the proof].

2 $\sharp$ [by $\curlywedge$ elimination on the first supposition of the proof, then $\Rightarrow$ elimination, from 1].

3 $X \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

4 $P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

5 $\bigwedge X\ \bigwedge Y\ (P(X) \curlywedge \sim\negthinspace P(Y) \Rightarrow X \mathrel{\sim\doteq} Y)$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $Y$]. ∎

*Approach.* By part 2, because $L$ is a tuple, and $0$ is not.

*Proof of part 3.* Let $L$ be any tuple.

1 $0$ is a number [N1].

2 $0 \text{ is a number} \Rightarrow \sim\negthinspace (0 \text{ is a tuple})$ [G1].

3 $\sim\negthinspace (0 \text{ is a tuple})$ [by $\Rightarrow$ elimination, from 2 and 1].

4 $L \mathrel{\sim\doteq} 0$ [part 2, where $P(X)$ is: $X$ is a tuple, from the introduction of $L$ and 3].

5 $\bigwedge L\ L \mathrel{\sim\doteq} 0$ [by $\bigwedge$ introduction, which ends the scope of $L$]. ∎

---

**C6 (same or not the same).** $X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y.$

The proof has four parts, where $H(X)$ is: $\bigwedge Y\ (X \doteq Y \curlyvee X \mathrel{\sim\doteq} Y)$:

1. $\bigwedge j\ \bigwedge k\ (j \doteq k \curlyvee j \mathrel{\sim\doteq} k).$
2. $\sim\negthinspace (X \text{ is a tuple}) \Rightarrow H(X).$
3. $H(X) \curlywedge H(L) \Rightarrow H(X :: L).$
4. $\bigwedge X\ H(X).$

*Approach.* Induction on $j,$ for all $k$ at once. For each of the two numbers, C1 says whether it is $0$ or comes
from another number. Two numbers of the form $i\texttt{+1}$ and $l\texttt{+1}$ are compared by means of $i$ and $l$
(N4).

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
> > > 8 $l\texttt{+1} \mathrel{\sim\doteq} 0$ [N3], so $k \mathrel{\sim\doteq} 0$ [equality, with the choice in 7], so $0 \mathrel{\sim\doteq} k$ [C5, part 1], so $0 \doteq k \curlyvee 0 \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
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
> > > > 18 $j\texttt{+1} \mathrel{\sim\doteq} 0$ [N3], so $j\texttt{+1} \mathrel{\sim\doteq} k$ [equality, with the case 17], so $j\texttt{+1} \doteq k \curlyvee j\texttt{+1} \mathrel{\sim\doteq} k$ [by $\curlyvee$ introduction].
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
> > > > > > > 27 $j \doteq l$ [N4, from above].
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

*Approach.* The cases are: number, sign or tuple. Two numbers are compared by part 1, and two signs by S1. If $X$ and
$Y$ are not of the same sort, they are different by G1 and C5.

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
> > 7 $X \mathrel{\sim\doteq} Y$ [C5, part 2, where $P(X)$ is: $X$ is a number, from the case 2 and the case 6].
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
> > 15 $X \mathrel{\sim\doteq} Y$ [C5, part 2, where $P(X)$ is: $X$ is a sign, from the case 10 and the case 14].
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

*Approach.* By C3, $Y$ is $\varepsilon,$ or it has a first component $Z$ and a rest $M.$ In the second case, $X$ is
compared with $Z,$ and $L$ with $M,$ by the two suppositions, and T4 gives the answer.

*Proof of part 3.* Let $X$ be anything and $L$ any tuple. Suppose that $H(X) \curlywedge H(L).$ Let $Y$ be anything.

1 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].

> 2 **Case** $Y$ is a tuple.
>
> 3 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C3, from the case 2].
>
> > 4 **Case** $Y \doteq \varepsilon.$
> >
> > 5 $X :: L \mathrel{\sim\doteq} \varepsilon$ [T3], so $X :: L \mathrel{\sim\doteq} Y$ [equality, with the case 4], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
>
> > 6 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
> >
> > > 7 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$
> > >
> > > 8 $X :: L \doteq Z :: M \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [C4, part 1], so $X :: L \doteq Y \Leftrightarrow X \doteq Z \curlywedge L \doteq M$ [equality, with the choice in 7].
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
> 35 $X :: L$ is a tuple [T1], so $X :: L \mathrel{\sim\doteq} Y$ [C5, part 2, where $P(X)$ is: $X$ is a tuple, with the case 34], so $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].

36 $X :: L \doteq Y \curlyvee X :: L \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 1, which ends 2 and 34].

37 $H(X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $Y$].

38 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

39 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $L$]. ∎

*Approach.* The parts 2 and 3 contain the conditions of C14, except for $\varepsilon.$ This case is proved with C3.

*Proof of part 4.*

1 *The empty tuple.*

> 2 **Any** $Y.$
>
> 3 $Y \text{ is a tuple} \curlyvee \sim\negthinspace (Y \text{ is a tuple})$ [G1].
>
> > 4 **Case** $Y$ is a tuple.
> >
> > 5 $Y \doteq \varepsilon \curlyvee \bigvee Z\ \bigvee M\ Y \doteq Z :: M$ [C3, from the case 4].
> >
> > > 6 **Case** $Y \doteq \varepsilon.$
> > >
> > > 7 $\varepsilon \doteq Y$ [equality, from the case 6], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
> >
> > > 8 **Case** $\bigvee Z\ \bigvee M\ Y \doteq Z :: M.$
> > >
> > > > 9 **Some** $Z$ and $M$ such that $Y \doteq Z :: M.$
> > > >
> > > > 10 $Z :: M \mathrel{\sim\doteq} \varepsilon$ [T3], so $Y \mathrel{\sim\doteq} \varepsilon$ [equality, with the choice in 9], so $\varepsilon \mathrel{\sim\doteq} Y$ [C5, part 1], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
> > >
> > > 11 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $Z$ and $M$ are not free in this statement].
> >
> > 12 $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ elimination on 5, which ends 6 and 8].
>
> > 13 **Case** $\sim\negthinspace (Y \text{ is a tuple}).$
> >
> > 14 $\varepsilon$ is a tuple [T1], so $\varepsilon \mathrel{\sim\doteq} Y$ [C5, part 2, where $P(X)$ is: $X$ is a tuple, with the case 13], so $\varepsilon \doteq Y \curlyvee \varepsilon \mathrel{\sim\doteq} Y$ [by $\curlyvee$ introduction].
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

### 1.1.4 Mappings and recursion

This subsection has thirteen parts: *Functional statements and mappings* (§1.1.4.1), *Definition by cases* (§1.1.4.2),
*Recursion on numbers* (§1.1.4.3), *Records for numbers* (§1.1.4.4), *Facts about records for numbers* (§1.1.4.5),
*Exactly one value for numbers* (§1.1.4.6), *The result for numbers* (§1.1.4.7), *Recursion on tuples* (§1.1.4.8),
*Simple things* (§1.1.4.9), *Records for tuples* (§1.1.4.10), *Facts about records for tuples* (§1.1.4.11), *Exactly
one value for tuples* (§1.1.4.12), and *The result for tuples* (§1.1.4.13).

- §1.1.4.1 and §1.1.4.2 say what a mapping is, and how one is defined by cases.
- §1.1.4.3 to §1.1.4.7 prove that mappings can be defined by *recursion* on numbers.
- §1.1.4.8 to §1.1.4.13 prove the same for tuples.

A reader who accepts recursion can go from §1.1.4.3 directly to §1.1.4.7, and from §1.1.4.8 directly to §1.1.4.13.

#### 1.1.4.1 Functional statements and mappings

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
$X.$ $D$ is called the ***mapping*** of $P,$ and $D(X)$ its *value* for $X.$ This means that the following two statements may be
used. Both are cited as *definition of* $D$:

1. $P(X, D(X)).$
2. $P(X, V) \Rightarrow V \doteq D(X).$

If $D$ is the mapping of the statement $P$ in the example, then $D(0) \doteq 0,$ and $D(3) \doteq 2.$ The mapping of a statement
$P(X, Y, V)$ has two *arguments*, and its values are written $D(X, Y).$ The same holds for more arguments.

**Mappings that are defined by an expression.** If we say that $D(X)$ is $(X, X),$ for example, then $D$ is the mapping of the
statement $V \doteq (X, X).$ Every statement of this form is *functional* [equality].

**What a mapping is not.** A mapping is not a number, a sign or a tuple. So $D$ alone does not stand for anything, and only
$D(X)$ does. There are no statements that say something about every mapping or about some mapping, because in $\bigwedge X$ and
$\bigvee X,$ the letter $X$ ranges only over numbers, signs and tuples. If a fact begins with "Let $D$ be a mapping", this means:
let $P$ be any *functional* statement, and $D$ its mapping. The fact is meant for each such $P$ separately.

**$P$ and $D$ are schematic letters.** $P$ stands for any statement about $X$ and $V,$ and $D$ for any mapping. So what is said above
about mappings is a *schema* (Definition 1.7): it holds for each *functional* statement $P.$ If a mapping is used in more than one
place, it gets a mark of its own, such as $\mathrm{lookup}$ (§1.1.5.3).

We do not call $D$ a *function*, because this word is needed for the functions of our formal language (Definition 1.3).
They are introduced by function symbols, which are tuples.

**Recursion.** In a definition by recursion, the value $D(k\texttt{+1})$ is given with the help of $D(k).$ This is not yet a
*functional* statement. C12 and C20 prove that there is one.

**C7** (**a statement about** $D(X)$ **can be written without** $D$). Let $P$ be *functional*, let $D$ be its mapping, and let $Q(V)$ be any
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

#### 1.1.4.2 Definition by cases

**C8 (a definition by cases gives exactly one value).** Suppose that $Q \curlyvee \sim\negthinspace Q.$ Then there is exactly one $V$ for which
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

#### 1.1.4.3 Recursion on numbers

We want to define a mapping $D$ with two arguments, a number $k$ and any $Y,$ by recursion on $k.$ $Y$ is called the second
argument.

**Notation for §1.1.4.3 to §1.1.4.7.** $A_0,$ $b$ and $B$ stand for mappings that have already been defined. They stay the same in
all five parts, and the notations of §1.1.4.4 depend on them. Only in the example below and at the end of §1.1.4.7, particular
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

#### 1.1.4.4 Records for numbers

The mark $\mathrm N$ in the following notations stands for *numbers*. In §1.1.4.10, there are similar notations for tuples, with
$\mathrm T.$

**The mappings are fixed.** The following notations depend on the mappings $A_0,$ $b$ and $B$ of §1.1.4.3, although these are not
written in them. With other mappings, other tuples are records. C9 to C12 hold for any mappings $A_0,$ $b$ and $B,$ but within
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

**How** $D$ **is obtained from this.** For every triple in a record, the value is obtained as the equations of §1.1.4.3 require,
from $A_0$ or from another triple in the record. So $\mathrm{Val_N}(k, Y, V)$ says that the calculation for $k$ and $Y,$ with the fixed
$A_0,$ $b$ and $B,$ can lead to $V.$ This statement does not contain $D.$ So it can be used to define $D$: we want $D$ to be the mapping of
$\mathrm{Val_N}$ (§1.1.4.1), which assigns to $k$ and $Y$ the $V$ with $\mathrm{Val_N}(k, Y, V).$ Two things have to be proved for this:

1. For the fixed $A_0,$ $b$ and $B,$ $\mathrm{Val_N}(k, Y, V)$ is *functional*: for every number $k$ and every $Y,$ there is exactly one $V$ with $\mathrm{Val_N}(k, Y, V).$ This is proved in §1.1.4.6. It is needed because only a *functional* statement has a mapping.
2. The mapping of $\mathrm{Val_N}$ fulfills the equations of §1.1.4.3, which contain the same $A_0,$ $b$ and $B.$ This is proved in §1.1.4.7.

In the first point, it matters that $A_0,$ $b$ and $B$ are fixed. Otherwise, there would be more than one $V$: for any $V,$ there is
a mapping $A_0$ with $A_0(Y) \doteq V,$ and with this $A_0,$ we have $\mathrm{Val_N}(0, Y, V),$ for $\tau \doteq ((0, Y, V)).$

#### 1.1.4.5 Facts about records for numbers

C9 says that a step remains possible if the tuple gets more components. C10 says how records are obtained, and that $\mathrm{Val_N}$ can
be described by steps.

**C9 (for numbers, a step remains possible in a larger tuple).**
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

**C10 (how records for numbers are obtained).**

1. *The empty tuple is a record:* $\mathrm{Rec_N}(\varepsilon).$
2. *A record can be extended by a possible step:* $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec_N}((W, Y, V) :: \sigma).$
3. *A value is what a step from a record gives:* $\mathrm{Val_N}(W, Y, V) \Leftrightarrow \bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V)).$

*Approach.* The definition of a record speaks only about components, and $\varepsilon$ has none.

*Proof of part 1.*

> 1 **Any** $W,$ $Y$ and $V.$
>
> > 2 **Suppose** $(W, Y, V) \in \varepsilon.$
> >
> > 3 $\sim\negthinspace ((W, Y, V) \in \varepsilon)$ [T5, part 1].
> >
> > 4 $\sharp$ [by $\Rightarrow$ elimination, from 3 and the supposition 2].
> >
> > 5 $\mathrm{Step_N}(\varepsilon; W, Y, V)$ [by $\sharp$ elimination, from above].
>
> 6 $(W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step_N}(\varepsilon; W, Y, V)$ [by $\Rightarrow$ introduction, which ends 2].

7 $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \varepsilon \Rightarrow \mathrm{Step_N}(\varepsilon; W, Y, V))$ [by $\bigwedge$ introduction, which ends 1].

8 $\mathrm{Rec_N}(\varepsilon)$ [definition of $\mathrm{Rec_N},$ from above]. ∎

*Approach.* A triple in the longer tuple is either the new one, whose step is supposed, or one from $\sigma,$ whose step is
possible because $\sigma$ is a record. C9 carries both steps over to the longer tuple.

*Proof of part 2.* Let $W,$ $Y$ and $V$ be anything, and $\sigma$ any tuple. Let $\tau$ be $(W, Y, V) :: \sigma.$
Suppose that $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; W, Y, V).$

1 $\bigwedge W'\ \bigwedge Y'\ \bigwedge V'\ ((W', Y', V') \in \sigma \Rightarrow \mathrm{Step_N}(\sigma; W', Y', V'))$ [by $\curlywedge$ elimination on the supposition of the proof, then definition of $\mathrm{Rec_N}$].

> 2 **Any** $U.$
>
> > 3 **Suppose** $U \in \sigma.$
> >
> > 4 $U \doteq (W, Y, V) \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from above].
> >
> > 5 $U \in \tau$ [T5, part 2, from right to left, from above].
>
> 6 $U \in \sigma \Rightarrow U \in \tau$ [by $\Rightarrow$ introduction, which ends 3].

7 $\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau)$ [by $\bigwedge$ introduction, which ends 2].

> 8 **Any** $W',$ $Y'$ and $V'.$
>
> > 9 **Suppose** $(W', Y', V') \in \tau.$
> >
> > 10 $(W', Y', V') \doteq (W, Y, V) \curlyvee (W', Y', V') \in \sigma$ [T5, part 2, from left to right, from above].
> >
> > > 11 **Case** $(W', Y', V') \doteq (W, Y, V).$
> > >
> > > 12 $W' \doteq W \curlywedge Y' \doteq Y \curlywedge V' \doteq V$ [C4, part 3, from the case 11].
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
> > 18 $\mathrm{Step_N}(\sigma; W', Y', V') \Rightarrow \mathrm{Step_N}(\tau; W', Y', V')$ [C9, from 7].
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
> > 15 $\mathrm{Rec_N}((W, Y, V) :: \sigma)$ [C10, part 2, from the choice in 14].
> >
> > 16 $(W, Y, V) \doteq (W, Y, V)$ [equality].
> >
> > 17 $(W, Y, V) \doteq (W, Y, V) \curlyvee (W, Y, V) \in \sigma$ [by $\curlyvee$ introduction, from above].
> >
> > 18 $(W, Y, V) \in (W, Y, V) :: \sigma$ [T5, part 2, from right to left, from above].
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

#### 1.1.4.6 Exactly one value for numbers

C11 says that $\mathrm{Val_N}$ fulfills the equations of §1.1.4.3, written as statements about $V.$ C12 says that with the fixed $A_0,$ $b$ and $B,$
for every number $k$ and every $Y,$ there is exactly one $V$ with $\mathrm{Val_N}(k, Y, V).$ So $\mathrm{Val_N}$ is *functional*, as needed for the
definition of $D.$

**C11** ($\mathrm{Val_N}$ **fulfills the equations of recursion**).

1. $\mathrm{Val_N}(0, Y, V) \Leftrightarrow V \doteq A_0(Y).$
2. $\mathrm{Val_N}(k\texttt{+1}, Y, V) \Leftrightarrow \bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$

*Approach.* By C10, part 3, a value is what a step from a record gives. For $0,$ only the first form of a step is possible (N3),
and it gives $A_0(Y).$ It needs no triple, so the record $\varepsilon$ is enough for the other direction.

*Proof of part 1.* Let $Y$ and $V$ be anything.

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_N}(0, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; 0, Y, V))$ [C10, part 3, from left to right, from above].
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
> > > > 12 $k\texttt{+1} \mathrel{\sim\doteq} 0$ [N3].
> > > >
> > > > 13 $0 \mathrel{\sim\doteq} k\texttt{+1}$ [C5, part 1, from above].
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
> 27 $\mathrm{Rec_N}(\varepsilon)$ [C10, part 1].
>
> 28 $\mathrm{Rec_N}(\varepsilon) \curlywedge \mathrm{Step_N}(\varepsilon; 0, Y, V)$ [by $\curlywedge$ introduction, from 27 and 26].
>
> 29 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; 0, Y, V))$ [by $\bigvee$ introduction, with $\varepsilon$ for $\sigma,$ from above].
>
> 30 $\mathrm{Val_N}(0, Y, V)$ [C10, part 3, from right to left, from above].

31 $V \doteq A_0(Y) \Rightarrow \mathrm{Val_N}(0, Y, V)$ [by $\Rightarrow$ introduction, which ends 21].

32 $\mathrm{Val_N}(0, Y, V) \Leftrightarrow V \doteq A_0(Y)$ [by $\curlywedge$ introduction, from 19 and 31].

33 This holds for all $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $V$]. ∎

*Approach.* By C10, part 3, a value is what a step from a record gives. For $k\texttt{+1},$ only the second form of a step is
possible (N3), and the number before $k\texttt{+1}$ is $k$ (N4). So the step uses a triple for $k$ and $b(k, Y)$ in the record,
and such a triple contains a value. For the other direction, the same record is used.

*Proof of part 2.* Let $k$ be any number, and let $Y$ and $V$ be anything. Let $Q(V)$ be the right side:
$\bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge V \doteq B(k, Y, V_1)).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_N}(k\texttt{+1}, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V))$ [C10, part 3, from left to right, from above].
>
> > 4 **Some** $\sigma$ such that $\mathrm{Rec_N}(\sigma) \curlywedge \mathrm{Step_N}(\sigma; k\texttt{+1}, Y, V).$
> >
> > 5 $\mathrm{Step^1_N}(\sigma; k\texttt{+1}, Y, V) \curlyvee \mathrm{Step^2_N}(\sigma; k\texttt{+1}, Y, V)$ [by $\curlywedge$ elimination on the choice in 4, then definition of $\mathrm{Step_N}$].
> >
> > > 6 **Case** $\mathrm{Step^1_N}(\sigma; k\texttt{+1}, Y, V).$
> > >
> > > 7 $k\texttt{+1} \doteq 0 \curlywedge V \doteq A_0(Y)$ [definition of $\mathrm{Step^1_N},$ from the case 6].
> > >
> > > 8 $k\texttt{+1} \mathrel{\sim\doteq} 0$ [N3].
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
> > > > 14 $k \doteq j$ [by $\curlywedge$ elimination on the choice in 13, then N4].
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
> > > 39 $\mathrm{Val_N}(k\texttt{+1}, Y, V)$ [C10, part 3, from right to left, from above].
> >
> > 40 $\mathrm{Val_N}(k\texttt{+1}, Y, V)$ [by $\bigvee$ elimination on 29, which ends 30. The letter $\sigma$ is not free in this statement].
>
> 41 $\mathrm{Val_N}(k\texttt{+1}, Y, V)$ [by $\bigvee$ elimination on the supposition 27, which ends 28. The letter $V_1$ is not free in this statement].

42 $Q(V) \Rightarrow \mathrm{Val_N}(k\texttt{+1}, Y, V)$ [by $\Rightarrow$ introduction, which ends 27].

43 $\mathrm{Val_N}(k\texttt{+1}, Y, V) \Leftrightarrow Q(V)$ [by $\curlywedge$ introduction, from 25 and 42].

44 This holds for every number $k,$ and for all $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $k,$ $Y$ and $V$]. ∎

---

**C12** (**for all** $k$ **and** $Y,$ **there is exactly one value**). $\bigvee V\ (\mathrm{Val_N}(k, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k, Y, V') \Rightarrow V' \doteq V)).$

*Approach.* Induction on $k,$ for all $Y$ at once. By the induction hypothesis, there is exactly one value for $k$ and
$b(k, Y).$ C11, part 2, makes a value for $k\texttt{+1}$ and $Y$ from it, and shows that there is no other.

*Proof.* By N2, where $H(k)$ is: $\bigwedge Y\ \bigvee V\ (\mathrm{Val_N}(k, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_N}(k, Y, V') \Rightarrow V' \doteq V)).$

1 *Base.*

> 2 **Any** $Y.$
>
> 3 $\mathrm{Val_N}(0, Y, A_0(Y)) \Leftrightarrow A_0(Y) \doteq A_0(Y)$ [C11, part 1, with $A_0(Y)$ for $V$].
>
> 4 $A_0(Y) \doteq A_0(Y)$ [equality].
>
> 5 $\mathrm{Val_N}(0, Y, A_0(Y))$ [by $\curlywedge$ elimination on 3, then $\Rightarrow$ elimination, from 4].
>
> > 6 **Any** $V'.$
> >
> > 7 $\mathrm{Val_N}(0, Y, V') \Leftrightarrow V' \doteq A_0(Y)$ [C11, part 1, with $V'$ for $V$].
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
> > > > 23 $\mathrm{Val_N}(k\texttt{+1}, Y, B(k, Y, V_1))$ [C11, part 2, from right to left, from above].
> > > >
> > > > 24 *No other value.*
> > > >
> > > > > 25 **Any** $V'.$
> > > > >
> > > > > > 26 **Suppose** $\mathrm{Val_N}(k\texttt{+1}, Y, V').$
> > > > > >
> > > > > > 27 $\bigvee V_2\ (\mathrm{Val_N}(k, b(k, Y), V_2) \curlywedge V' \doteq B(k, Y, V_2))$ [C11, part 2, from left to right, from above].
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

#### 1.1.4.7 The result for numbers

**C13 (recursion on numbers: there is a mapping that fulfills the equations).** Let $A_0,$ $B$ and $b$ be mappings, with the values $A_0(Y),$ $B(k, Y, V)$ and $b(k, Y).$ Then
$D(k, Y)$ can be defined for every number $k$ and every $Y$ so that:

1. $D(0, Y) \doteq A_0(Y).$
2. $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y))).$

By C12, $\mathrm{Val_N}(k, Y, V)$ is *functional*. $D$ is the mapping of $\mathrm{Val_N}.$ So the following two statements are cited as
*definition of* $D$: $\mathrm{Val_N}(k, Y, D(k, Y)),$ and $\mathrm{Val_N}(k, Y, V) \Rightarrow V \doteq D(k, Y).$

*Approach.* $D(0, Y)$ is a value for $0$ and $Y,$ and C11, part 1, says which one.

*Proof of part 1.* Let $Y$ be anything.

1 $\mathrm{Val_N}(0, Y, D(0, Y))$ [definition of $D$].

2 $D(0, Y) \doteq A_0(Y)$ [C11, part 1, from left to right, from above].

3 $\bigwedge Y\ D(0, Y) \doteq A_0(Y)$ [by $\bigwedge$ introduction, which ends the scope of $Y$]. ∎

*Approach.* By C11, part 2, the right side is a value for $k\texttt{+1}$ and $Y.$ By the definition of $D,$ it is $D(k\texttt{+1}, Y).$

*Proof of part 2.* Let $k$ be any number and $Y$ anything. Let $Z$ be $B(k, Y, D(k, b(k, Y))).$

1 $\mathrm{Val_N}(k, b(k, Y), D(k, b(k, Y)))$ [definition of $D$].

2 $Z \doteq B(k, Y, D(k, b(k, Y)))$ [definition of $Z$].

3 $\mathrm{Val_N}(k, b(k, Y), D(k, b(k, Y))) \curlywedge Z \doteq B(k, Y, D(k, b(k, Y)))$ [by $\curlywedge$ introduction, from 1 and 2].

4 $\bigvee V_1\ (\mathrm{Val_N}(k, b(k, Y), V_1) \curlywedge Z \doteq B(k, Y, V_1))$ [by $\bigvee$ introduction, with $D(k, b(k, Y))$ for $V_1,$ from above and the introduction of $k$ and $Y$].

5 $\mathrm{Val_N}(k\texttt{+1}, Y, Z)$ [C11, part 2, from right to left, from above].

6 $\mathrm{Val_N}(k\texttt{+1}, Y, Z) \Rightarrow Z \doteq D(k\texttt{+1}, Y)$ [definition of $D$].

7 $Z \doteq D(k\texttt{+1}, Y)$ [by $\Rightarrow$ elimination, from 6 and 5].

8 $D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [equality, from 7 and 2].

9 $\bigwedge k\ \bigwedge Y\ D(k\texttt{+1}, Y) \doteq B(k, Y, D(k, b(k, Y)))$ [by $\bigwedge$ introduction, which ends the scope of $k$ and $Y$]. ∎

---

**How a definition by recursion on numbers is written.** It says only what $D(0, Y)$ and $D(k\texttt{+1}, Y)$ are. The
mappings $A_0,$ $b$ and $B$ can be seen from this. For $k\texttt{+1},$ one value $D(k, Z)$ may be used, where $Z$ is $b(k, Y).$ $Z$
can be any number, sign or tuple, and need not be $Y.$ For example, let $D(0, j) \doteq j,$ and let
$D(k\texttt{+1}, j) \doteq D(k, j\texttt{+1}).$ Here, $Y$ is $j,$ and $Z$ is $j\texttt{+1}.$ So
$D(2, 5) \doteq D(1, 6) \doteq D(0, 7) \doteq 7.$ If a definition says only what is to hold for numbers $j,$ all other values are
$0,$ which is not mentioned each time. Such definitions cite C13. Several values $D(k, Z)$ are treated in §1.1.5.6 [C29].

**Without a second argument.** Let $E$ be a mapping. We want to define $G(k)$ for every number $k$ so that
$G(0) \doteq X$ and $G(k\texttt{+1}) \doteq E(k, G(k)).$ Let $A_0(Y)$ be $X,$ let $B(k, Y, V)$ be $E(k, V),$ and let $b(k, Y)$ be $0.$
Let $D$ be the mapping that C13 gives for them, and let $G(k)$ be $D(k, 0).$ Then:

- $G(0)$ is $D(0, 0),$ and $D(0, 0) \doteq X$ [C13, part 1].
- $G(k\texttt{+1})$ is $D(k\texttt{+1}, 0),$ and $D(k\texttt{+1}, 0) \doteq E(k, D(k, 0))$ [C13, part 2]. The right side is $E(k, G(k)).$

#### 1.1.4.8 Recursion on tuples

We now want to define a mapping $D$ with two arguments $W$ and $Y,$ by recursion on $W.$ For $X :: L,$ it may use one value for
$X$ and one for $L.$ $X$ can be any number, sign or tuple. So $D(W, Y)$ is defined for everything, and not only for tuples
$W.$ There are two cases: $W$ is $X :: L,$ or it is *simple*.

**Simple things.** $W$ is called ***simple*** if $W\text{ is a number} \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon.$
$\mathrm{Simple}(W)$ stands for this statement.

**Notation for §1.1.4.8 to §1.1.4.13.** $A,$ $c,$ $d$ and $C$ stand for mappings that have already been defined. They stay the
same in all six parts, and the notations of §1.1.4.10 depend on them. Only in the example below and at the end of §1.1.4.13, particular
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
triple for $X,$ and one with a triple for $L$ (C16).

#### 1.1.4.9 Simple things

C14 is induction for all numbers, signs and tuples together. C15 says that the two cases exclude each other.

**C14 (induction on numbers, signs and tuples together).**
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

42 $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W)) \curlywedge \bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L)) \Rightarrow \bigwedge X\ H(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**C15** (**nothing simple has the form** $X :: L$). $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L.$

*Approach.* A *simple* $W$ is a number, a sign or $\varepsilon.$ The tuple $X :: L$ is not a number and not a sign (G1), and it is not
$\varepsilon$ (T3).

*Proof.* Let $W$ and $X$ be anything and $L$ any tuple. Suppose that $\mathrm{Simple}(W).$

1 $X :: L$ is a tuple [T1].

2 $W\text{ is a number} \curlyvee W\text{ is a sign} \curlyvee W \doteq \varepsilon$ [definition of $\mathrm{Simple},$ from the supposition of the proof].

> 3 **Case** $W$ is a number.
>
> 4 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a number})$ [G1].
>
> 5 $\sim\negthinspace (X :: L\text{ is a number})$ [by $\Rightarrow$ elimination, from 4 and 1].
>
> 6 $W \mathrel{\sim\doteq} X :: L$ [C5, part 2, where $P(X)$ is: $X$ is a number, from the case 3 and 5].

> 7 **Case** $W$ is a sign.
>
> 8 $X :: L\text{ is a tuple} \Rightarrow \sim\negthinspace (X :: L\text{ is a sign})$ [G1].
>
> 9 $\sim\negthinspace (X :: L\text{ is a sign})$ [by $\Rightarrow$ elimination, from 8 and 1].
>
> 10 $W \mathrel{\sim\doteq} X :: L$ [C5, part 2, where $P(X)$ is: $X$ is a sign, from the case 7 and 9].

> 11 **Case** $W \doteq \varepsilon.$
>
> 12 $X :: L \mathrel{\sim\doteq} \varepsilon$ [T3], so $\varepsilon \mathrel{\sim\doteq} X :: L$ [C5, part 1].
>
> 13 $W \mathrel{\sim\doteq} X :: L$ [equality, from above and the case 11].

14 $W \mathrel{\sim\doteq} X :: L$ [by $\curlyvee$ elimination on 2, twice, which ends 3, 7 and 11].

15 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

16 $\bigwedge W\ \bigwedge X\ \bigwedge L\ (\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $X$ and $L$]. ∎

#### 1.1.4.10 Records for tuples

The definitions are those of §1.1.4.4, with the two cases for tuples. They depend on the fixed mappings $A,$ $c,$ $d$ and $C$ of §1.1.4.8,
as those of §1.1.4.4 depend on $A_0,$ $b$ and $B$:

- **Steps**
  - $\mathrm{Step^1_T}(\tau; W, Y, V)$ stands for: $\mathrm{Simple}(W) \curlywedge V \doteq A(W, Y).$
  - $\mathrm{Step^2_T}(\tau; W, Y, V)$ stands for: $\bigvee X\ \bigvee L\ \bigvee V_1\ \bigvee V_2\ (W \doteq X :: L \curlywedge (X, c(X, L, Y), V_1) \in \tau \curlywedge (L, d(X, L, Y), V_2) \in \tau \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$
  - $\mathrm{Step_T}(\tau; W, Y, V)$ stands for: $\mathrm{Step^1_T}(\tau; W, Y, V) \curlyvee \mathrm{Step^2_T}(\tau; W, Y, V).$
- **Records.** A tuple $\tau$ is called a ***record for tuples*** if $\bigwedge W\ \bigwedge Y\ \bigwedge V\ ((W, Y, V) \in \tau \Rightarrow \mathrm{Step_T}(\tau; W, Y, V)).$ $\mathrm{Rec_T}(\tau)$ stands for this statement.
- **Values.** $\mathrm{Val_T}(W, Y, V)$ stands for: $\bigvee\tau\ (\mathrm{Rec_T}(\tau) \curlywedge (W, Y, V) \in \tau).$

#### 1.1.4.11 Facts about records for tuples

C16 puts two tuples into one. Joined tuples (§1.1.5.3) cannot be used for this, because they are defined by recursion. C17
and C18 correspond to C9 and C10. New is C18, part 4, which puts two records together.

**C16 (some tuple has exactly the components of two given tuples).** $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

*Approach.* Induction on $\sigma$ with C2, where $\tau$ stays the same. For $\varepsilon,$ $\tau$ itself is the tuple that is needed.
For $X :: \sigma,$ $X$ is put in front of the tuple that the induction hypothesis gives for $\sigma.$

*Proof.* Let $\tau$ be any tuple. By C2, where $H(\sigma)$ is: $\bigvee \rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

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
> > > 8 $\sim\negthinspace (U \in \varepsilon)$ [T5, part 1].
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
> > > > > 26 $U \doteq X \curlyvee U \in \rho$ [T5, part 2, from left to right, from above].
> > > > >
> > > > > > 27 **Case** $U \doteq X.$
> > > > > >
> > > > > > 28 $U \doteq X \curlyvee U \in \sigma$ [by $\curlyvee$ introduction, from the case 27].
> > > > > >
> > > > > > 29 $U \in X :: \sigma$ [T5, part 2, from right to left, from above].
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
> > > > > > > 35 $U \in X :: \sigma$ [T5, part 2, from right to left, from above].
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
> > > > > > 45 $U \doteq X \curlyvee U \in \sigma$ [T5, part 2, from left to right, from the case 44].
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
> > > > > 58 $U \in X :: \rho$ [T5, part 2, from right to left, from above].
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

66 $\bigwedge \sigma\ H(\sigma)$ [C2, from 17 and 65].

67 $\bigwedge \tau\ \bigwedge \sigma\ H(\sigma)$ [by $\bigwedge$ introduction, which ends the scope of $\tau$]. ∎

---

**C17 (for tuples, a step remains possible in a larger tuple).**
$\bigwedge U\ (U \in \sigma \Rightarrow U \in \tau) \Rightarrow (\mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_T}(\tau; W, Y, V)).$

*Approach.* As for C9. A step now uses at most two triples of $\sigma,$ and both are also in $\tau.$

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

**C18 (how records for tuples are obtained).**

1. *The empty tuple is a record:* $\mathrm{Rec_T}(\varepsilon).$
2. *A record can be extended by a possible step:* $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Rec_T}((W, Y, V) :: \sigma).$
3. *A value is what a step from a record gives:* $\mathrm{Val_T}(W, Y, V) \Leftrightarrow \bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V)).$
4. *Two records together are a record:* $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau) \Rightarrow \mathrm{Rec_T}(\rho).$

*Approach.* As for C10.

*Proof of parts 1 to 3.* The steps are those of C10, parts 1 to 3, with $\mathrm{Step_T},$ $\mathrm{Rec_T}$ and $\mathrm{Val_T}$ in place of $\mathrm{Step_N},$ $\mathrm{Rec_N}$ and
$\mathrm{Val_N},$ with C17 in place of C9, and C18, part 2, in place of C10, part 2. This is possible because the proof of C10 does not
use what $\mathrm{Step_N}$ stands for. Besides T5 and C4, it uses only C9 and the definitions of $\mathrm{Rec_N}$ and $\mathrm{Val_N},$ and those of $\mathrm{Rec_T}$ and $\mathrm{Val_T}$ have the
same form. ∎

*Approach.* A triple in $\rho$ is in $\sigma$ or in $\tau,$ so its step is possible in one of these two records. C17 carries the step
over to $\rho,$ because $\rho$ contains all components of both.

*Proof of part 4.* Let $\sigma,$ $\tau$ and $\rho$ be any tuples. Suppose that
$\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$

1 $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination, from the supposition of the proof].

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
> > > 24 $\mathrm{Step_T}(\sigma; W, Y, V) \Rightarrow \mathrm{Step_T}(\rho; W, Y, V)$ [C17, from 8].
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
> > > 30 $\mathrm{Step_T}(\tau; W, Y, V) \Rightarrow \mathrm{Step_T}(\rho; W, Y, V)$ [C17, from 15].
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

#### 1.1.4.12 Exactly one value for tuples

C19 and C20 correspond to C11 and C12.

**C19** ($\mathrm{Val_T}$ **fulfills the equations of recursion**).

1. $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, V) \Leftrightarrow V \doteq A(W, Y)).$
2. $\mathrm{Val_T}(X :: L, Y, V) \Leftrightarrow \bigvee V_1\ \bigvee V_2\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

*Approach.* As for C11, part 1. Here, C15 excludes the second form of a step.

*Proof of part 1.* Let $W,$ $Y$ and $V$ be anything. Suppose that $\mathrm{Simple}(W).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_T}(W, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V))$ [C18, part 3, from left to right, from above].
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
> > > > 12 $\mathrm{Simple}(W) \Rightarrow W \mathrel{\sim\doteq} X :: L$ [C15].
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
> 26 $\mathrm{Rec_T}(\varepsilon)$ [C18, part 1].
>
> 27 $\mathrm{Rec_T}(\varepsilon) \curlywedge \mathrm{Step_T}(\varepsilon; W, Y, V)$ [by $\curlywedge$ introduction, from 26 and 25].
>
> 28 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; W, Y, V))$ [by $\bigvee$ introduction, with $\varepsilon$ for $\sigma,$ from above].
>
> 29 $\mathrm{Val_T}(W, Y, V)$ [C18, part 3, from right to left, from above].

30 $V \doteq A(W, Y) \Rightarrow \mathrm{Val_T}(W, Y, V)$ [by $\Rightarrow$ introduction, which ends 21].

31 $\mathrm{Val_T}(W, Y, V) \Leftrightarrow V \doteq A(W, Y)$ [by $\curlywedge$ introduction, from 19 and 30].

32 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, V) \Leftrightarrow V \doteq A(W, Y))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

33 This holds for all $W,$ $Y$ and $V$ [by $\bigwedge$ introduction, which ends the scope of $W,$ $Y$ and $V$]. ∎

*Approach.* As for C11, part 2, with C15 in place of N3, and T4 in place of N4. New is that from right to left, there are two
records, one with a triple for $X,$ and one with a triple for $L.$ C16 and C18, part 4, put them together into one.

*Proof of part 2.* Let $X,$ $Y$ and $V$ be anything, and $L$ any tuple. Let $Q(V)$ be the right side:
$\bigvee V_1\ \bigvee V_2\ (\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge V \doteq C(X, L, Y, V_1, V_2)).$

1 *From left to right.*

> 2 **Suppose** $\mathrm{Val_T}(X :: L, Y, V).$
>
> 3 $\bigvee\sigma\ (\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Step_T}(\sigma; X :: L, Y, V))$ [C18, part 3, from left to right, from above].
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
> > > 9 $\mathrm{Simple}(X :: L) \Rightarrow X :: L \mathrel{\sim\doteq} X :: L$ [C15, with $X :: L$ for $W$].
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
> > > > 17 $X \doteq Z \curlywedge L \doteq M$ [by $\curlywedge$ elimination on the choice in 16, then T4].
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
> > > > 40 $\bigvee\rho\ \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [C16].
> > > >
> > > > > 41 **Some** $\rho$ such that $\bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau).$
> > > > >
> > > > > 42 $\mathrm{Rec_T}(\sigma) \curlywedge \mathrm{Rec_T}(\tau) \curlywedge \bigwedge U\ (U \in \rho \Leftrightarrow U \in \sigma \curlyvee U \in \tau)$ [by $\curlywedge$ elimination on the choice in 37 and on the choice in 39, then $\curlywedge$ introduction, twice, from the choice in 41].
> > > > >
> > > > > 43 $\mathrm{Rec_T}(\rho)$ [C18, part 4, from above].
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
> > > > > 58 $\mathrm{Val_T}(X :: L, Y, V)$ [C18, part 3, from right to left, from above].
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

**C20** (**for all** $X$ **and** $Y,$ **there is exactly one value**). $\bigvee V\ (\mathrm{Val_T}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X, Y, V') \Rightarrow V' \doteq V)).$

*Approach.* As for C12, but by C14. The induction hypothesis says that there is exactly one value for $X$ and $c(X, L, Y),$ and
exactly one for $L$ and $d(X, L, Y).$ C19, part 2, makes the only value for $X :: L$ and $Y$ from them.

*Proof.* By C14, where $H(X)$ is: $\bigwedge Y\ \bigvee V\ (\mathrm{Val_T}(X, Y, V) \curlywedge \bigwedge V'\ (\mathrm{Val_T}(X, Y, V') \Rightarrow V' \doteq V)).$

1 *Simple.*

> 2 **Any** $W.$
>
> > 3 **Suppose** $\mathrm{Simple}(W).$
> >
> > > 4 **Any** $Y.$
> > >
> > > 5 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, A(W, Y)) \Leftrightarrow A(W, Y) \doteq A(W, Y))$ [C19, part 1, with $A(W, Y)$ for $V$].
> > >
> > > 6 $\mathrm{Val_T}(W, Y, A(W, Y)) \Leftrightarrow A(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 5 and the supposition 3].
> > >
> > > 7 $A(W, Y) \doteq A(W, Y)$ [equality].
> > >
> > > 8 $\mathrm{Val_T}(W, Y, A(W, Y))$ [by $\curlywedge$ elimination on 6, then $\Rightarrow$ elimination, from 7].
> > >
> > > > 9 **Any** $V'.$
> > > >
> > > > 10 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, V') \Leftrightarrow V' \doteq A(W, Y))$ [C19, part 1, with $V'$ for $V$].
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
> > > > > 31 $\mathrm{Val_T}(X :: L, Y, Z)$ [C19, part 2, from right to left, from above].
> > > > >
> > > > > 32 *No other value.*
> > > > >
> > > > > > 33 **Any** $V'.$
> > > > > >
> > > > > > > 34 **Suppose** $\mathrm{Val_T}(X :: L, Y, V').$
> > > > > > >
> > > > > > > 35 $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val_T}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), U_2) \curlywedge V' \doteq C(X, L, Y, U_1, U_2))$ [C19, part 2, from left to right, from above].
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

52 $\bigwedge X\ H(X)$ [C14, from 18 and 51]. ∎

#### 1.1.4.13 The result for tuples

**C21 (recursion on tuples: there is a mapping that fulfills the equations).** Let $A,$ $C,$ $c$ and $d$ be mappings, with the values $A(W, Y),$ $C(X, L, Y, V_1, V_2),$
$c(X, L, Y)$ and $d(X, L, Y).$ Then $D(W, Y)$ can be defined for all $W$ and $Y$ so that:

1. $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y).$
2. $D(X :: L, Y) \doteq C(X, L, Y, D(X, c(X, L, Y)), D(L, d(X, L, Y))).$

By C20, $\mathrm{Val_T}(X, Y, V)$ is *functional*. $D$ is the mapping of $\mathrm{Val_T}.$ So the following two statements are cited as
*definition of* $D$: $\mathrm{Val_T}(X, Y, D(X, Y)),$ and $\mathrm{Val_T}(X, Y, V) \Rightarrow V \doteq D(X, Y).$

*Approach.* $D(W, Y)$ is a value for $W$ and $Y,$ and C19, part 1, says which one.

*Proof of part 1.* Let $W$ and $Y$ be anything. Suppose that $\mathrm{Simple}(W).$

1 $\mathrm{Val_T}(W, Y, D(W, Y))$ [definition of $D$].

2 $\mathrm{Simple}(W) \Rightarrow (\mathrm{Val_T}(W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y))$ [C19, part 1, with $D(W, Y)$ for $V$].

3 $\mathrm{Val_T}(W, Y, D(W, Y)) \Leftrightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ elimination, from 2 and the supposition of the proof].

4 $D(W, Y) \doteq A(W, Y)$ [by $\curlywedge$ elimination on 3, then $\Rightarrow$ elimination, from 1].

5 $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 $\bigwedge W\ \bigwedge Y\ (\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends the scope of $W$ and $Y$]. ∎

*Approach.* By C19, part 2, the right side is a value for $X :: L$ and $Y.$ By the definition of $D,$ it is $D(X :: L, Y).$

*Proof of part 2.* Let $X$ and $Y$ be anything, and $L$ any tuple. Let $V_1$ be $D(X, c(X, L, Y)),$ let $V_2$ be
$D(L, d(X, L, Y)),$ and let $Z$ be $C(X, L, Y, V_1, V_2).$

1 $\mathrm{Val_T}(X, c(X, L, Y), V_1)$ [definition of $D$].

2 $\mathrm{Val_T}(L, d(X, L, Y), V_2)$ [definition of $D$].

3 $Z \doteq C(X, L, Y, V_1, V_2)$ [definition of $Z$].

4 $\mathrm{Val_T}(X, c(X, L, Y), V_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), V_2) \curlywedge Z \doteq C(X, L, Y, V_1, V_2)$ [by $\curlywedge$ introduction, twice, from 1, 2 and 3].

5 $\bigvee U_1\ \bigvee U_2\ (\mathrm{Val_T}(X, c(X, L, Y), U_1) \curlywedge \mathrm{Val_T}(L, d(X, L, Y), U_2) \curlywedge Z \doteq C(X, L, Y, U_1, U_2))$ [by $\bigvee$ introduction, twice, with $V_1$ for $U_1$ and $V_2$ for $U_2,$ from above and the introduction of $X,$ $Y$ and $L$].

6 $\mathrm{Val_T}(X :: L, Y, Z)$ [C19, part 2, from right to left, from above].

7 $\mathrm{Val_T}(X :: L, Y, Z) \Rightarrow Z \doteq D(X :: L, Y)$ [definition of $D$].

8 $Z \doteq D(X :: L, Y)$ [by $\Rightarrow$ elimination, from 7 and 6].

9 $D(X :: L, Y) \doteq C(X, L, Y, V_1, V_2)$ [equality, from 8 and 3].

10 This holds for all $X$ and $Y,$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

---

**How a definition by recursion on tuples is written.** It says what $D(\varepsilon, Y)$ and $D(X :: L, Y)$ are. The mappings
$A,$ $c,$ $d$ and $C$ can be seen from this:

- *The empty tuple.* $D(\varepsilon, Y)$ is $A(\varepsilon, Y),$ because $\varepsilon$ is *simple*. For numbers and signs $W,$ $D(W, Y)$ is $0$ if nothing else is said.
- *First components that are not tuples.* For $D(X :: L, Y),$ where $X$ is not a tuple, usually only a value $D(L, Z)$ is used.
- *First components that are tuples.* For $D(X :: L, Y),$ where $X$ is a tuple, a value $D(X, Z)$ and a value $D(L, Z')$ may be used.

The last two cases are often treated together. If they are not, then $C$ is defined by cases [C8], where $Q$ is: $X$ is a
tuple. This is possible because $X\text{ is a tuple} \curlyvee \sim\negthinspace (X\text{ is a tuple})$ by G1. $Z$ and $Z'$ can be any
numbers, signs or tuples, and need not be $Y.$ For example, let $D(\varepsilon, M) \doteq M,$ and let
$D(X :: L, M) \doteq D(L, X :: M).$ Here, $Y$ is $M,$ and $Z$ is $X :: M.$ So
$D((1, 2), \varepsilon) \doteq D((2), (1)) \doteq D(\varepsilon, (2, 1)) \doteq (2, 1).$ As with numbers, a $D$ without a second
argument is obtained if $0$ is always taken for $Y.$ Such definitions cite C21. Several values $D(L, Z)$ are treated in
§1.1.5.6 [C29].

### 1.1.5 Components and joined tuples

This subsection has eight parts: *Defining conditions* (§1.1.5.1), *Components* (§1.1.5.2), *Joined tuples and tuples of
pairs* (§1.1.5.3), *Where several recursive calls are needed* (§1.1.5.4), *Tables and questions* (§1.1.5.5), *Recursion with
several calls* (§1.1.5.6), *What can be determined* (§1.1.5.7), and *Negations* (§1.1.5.8).

#### 1.1.5.1 Defining conditions

The values of a mapping are numbers, signs and tuples. That a number is even, for example, is none of these, but a
condition. A condition is defined by means of a mapping, whose value is $1$ if the condition holds, and $0$ if it does not.

**Example.** Let $D$ be defined by recursion on numbers [C13]: $D(0) \doteq 1.$ $D(k\texttt{+1})$ is $0$ if $D(k) \doteq 1,$ and it
is $1$ if $D(k) \mathrel{\sim\doteq} 1.$ It can be determined which of these is the case [C6]. That $k$ is even means that
$D(k) \doteq 1.$ So $0$ is even, $1$ is not even, and $2$ is even.

When a condition is defined by recursion, this is what is meant, also where $1$ and $0$ are not mentioned. The
definition then says when the condition holds in each case of the recursion. It must be possible to determine
whether this is so. Otherwise, it would not be fixed whether the number is $1$ or $0.$ Which conditions can be
determined is shown in §1.1.5.7.

#### 1.1.5.2 Components

What a *component* is, is *given* [T5]. T4 and T5 say exactly when two tuples are the same: they must have the same
components in the same order.

**C22** (**the components of** $X :: L,$ **and whether something is a component**).

1. *The first component:* $X \in X :: L.$
2. *The other components:* $Y \in L \Rightarrow Y \in X :: L.$
3. *It can be determined whether something is a component:* $Y \in L \curlyvee \sim\negthinspace (Y \in L).$

*Approach.* Directly from T5, part 2.

*Proof of part 1.* Let $X$ be anything and $L$ any tuple.

1 $X \doteq X$ [equality].

2 $X \doteq X \curlyvee X \in L$ [by $\curlyvee$ introduction, from above].

3 $X \in X :: L$ [T5, part 2, from right to left, from above].

4 $\bigwedge X\ \bigwedge L\ X \in X :: L$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $L$]. ∎

*Approach.* Directly from T5, part 2.

*Proof of part 2.* Let $X$ and $Y$ be anything and $L$ any tuple. Suppose that $Y \in L.$

1 $Y \doteq X \curlyvee Y \in L$ [by $\curlyvee$ introduction, from the supposition of the proof].

2 $Y \in X :: L$ [T5, part 2, from right to left, from above].

3 $Y \in L \Rightarrow Y \in X :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

4 $\bigwedge X\ \bigwedge Y\ \bigwedge L\ (Y \in L \Rightarrow Y \in X :: L)$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

*Approach.* Induction on $L$ with C2. Whether $Y \in X :: L$ depends on whether $Y \doteq X$ (C6) and on whether $Y \in L.$

*Proof of part 3.* Let $Y$ be anything. By C2, where $H(L)$ is: $Y \in L \curlyvee \sim\negthinspace (Y \in L).$

1 *Base.*

2 $\sim\negthinspace (Y \in \varepsilon)$ [T5, part 1], so $H(\varepsilon)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** $X$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 6 $Y \doteq X \curlyvee Y \mathrel{\sim\doteq} X$ [C6].
> >
> > > 7 **Case** $Y \doteq X.$
> > >
> > > 8 $Y \doteq X \curlyvee Y \in L$ [by $\curlyvee$ introduction, from the case 7].
> > >
> > > 9 $Y \in X :: L$ [T5, part 2, from right to left, from above].
> > >
> > > 10 $H(X :: L)$ [by $\curlyvee$ introduction, from above].
> >
> > > 11 **Case** $Y \mathrel{\sim\doteq} X.$
> > >
> > > > 12 **Case** $Y \in L.$
> > > >
> > > > 13 $Y \in X :: L$ [part 2, from the case 12].
> > > >
> > > > 14 $H(X :: L)$ [by $\curlyvee$ introduction, from above].
> > >
> > > > 15 **Case** $\sim\negthinspace (Y \in L).$
> > > >
> > > > > 16 **Suppose** $Y \in X :: L.$
> > > > >
> > > > > 17 $Y \doteq X \curlyvee Y \in L$ [T5, part 2, from left to right, from above].
> > > > >
> > > > > > 18 **Case** $Y \doteq X.$
> > > > > >
> > > > > > 19 $\sharp$ [by $\Rightarrow$ elimination, from the case 11 and the case 18].
> > > > >
> > > > > > 20 **Case** $Y \in L.$
> > > > > >
> > > > > > 21 $\sharp$ [by $\Rightarrow$ elimination, from the case 15 and the case 20].
> > > > >
> > > > > 22 $\sharp$ [by $\curlyvee$ elimination on 17, which ends 18 and 20].
> > > >
> > > > 23 $\sim\negthinspace (Y \in X :: L)$ [by $\Rightarrow$ introduction, which ends 16].
> > > >
> > > > 24 $H(X :: L)$ [by $\curlyvee$ introduction, from above].
> > >
> > > 25 $H(X :: L)$ [by $\curlyvee$ elimination on the supposition 5, which ends 12 and 15].
> >
> > 26 $H(X :: L)$ [by $\curlyvee$ elimination on 6, which ends 7 and 11].
>
> 27 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 5].

28 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 4].

29 $\bigwedge L\ H(L)$ [C2, from 2 and 28].

30 $\bigwedge Y\ \bigwedge L\ H(L)$ [by $\bigwedge$ introduction, which ends the scope of $Y$]. ∎

---

**C23** (**every component and some component of** $\varepsilon$ **and of** $X :: L$).

1. $\varepsilon$ *fulfills every condition:* $P(X)$ for every component $X$ of $\varepsilon.$
2. *Every component means the first one and every other one:* $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L.$
3. $\varepsilon$ *has no component with a property:* It is not true that $P(X)$ for some component $X$ of $\varepsilon.$
4. *Some component means the first one or another one:* $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L.$
5. *No component has a property if every component lacks it, and conversely:* It is not true that $P(X)$ for some component $X$ of $L$ if and only if $\sim\negthinspace P(X)$ for every component $X$ of $L.$

*Approach.* By T5, part 1, $\varepsilon$ has no components. So nothing has to be shown for any.

*Proof of part 1.* Let $X$ be anything. Suppose that $X \in \varepsilon.$

1 $\sim\negthinspace (X \in \varepsilon)$ [T5, part 1].

2 $\sharp$ [by $\Rightarrow$ elimination, from 1 and the supposition of the proof].

3 $P(X)$ [by $\sharp$ elimination, from above].

4 $X \in \varepsilon \Rightarrow P(X)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 $P(X)$ for every component $X$ of $\varepsilon$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Approach.* By C22, a component of $Y :: L$ is $Y$ or a component of $L.$ So each direction treats these two cases.

*Proof of part 2.* Let $Y$ be anything and $L$ any tuple.

1 *From left to right.*

> 2 **Suppose** $P(X)$ for every component $X$ of $Y :: L.$
>
> 3 $Y \in Y :: L$ [C22, part 1].
>
> 4 $P(Y)$ [by $\bigwedge$ elimination, with $Y$ for $X,$ from the supposition 2 and 3].
>
> > 5 **Any** component $X$ of $L.$
> >
> > 6 $X \in Y :: L$ [C22, part 2, from above].
> >
> > 7 $P(X)$ [by $\bigwedge$ elimination, from the supposition 2 and 6].
>
> 8 $P(X)$ for every component $X$ of $L$ [by $\bigwedge$ introduction, which ends 5].
>
> 9 $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 4 and 8].

10 If $P(X)$ for every component $X$ of $Y :: L,$ then $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\Rightarrow$ introduction, which ends 2].

11 *From right to left.*

> 12 **Suppose** $P(Y),$ and $P(X)$ for every component $X$ of $L.$
>
> > 13 **Any** component $X$ of $Y :: L.$
> >
> > 14 $X \doteq Y \curlyvee X \in L$ [T5, part 2, from left to right, from above].
> >
> > > 15 **Case** $X \doteq Y.$
> > >
> > > 16 $P(X)$ [by $\curlywedge$ elimination on the supposition 12, then equality, from the case 15].
> >
> > > 17 **Case** $X \in L.$
> > >
> > > 18 $P(X)$ [by $\curlywedge$ elimination on the supposition 12, then $\bigwedge$ elimination, from the case 17].
> >
> > 19 $P(X)$ [by $\curlyvee$ elimination on 14, which ends 15 and 17].
>
> 20 $P(X)$ for every component $X$ of $Y :: L$ [by $\bigwedge$ introduction, which ends 13].

21 If $P(Y),$ and $P(X)$ for every component $X$ of $L,$ then $P(X)$ for every component $X$ of $Y :: L$ [by $\Rightarrow$ introduction, which ends 12].

22 $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 10 and 21].

23 This holds for every $Y$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $L$]. ∎

*Approach.* As for part 1: a component of $\varepsilon$ would contradict T5, part 1.

*Proof of part 3.* Suppose that $P(X)$ for some component $X$ of $\varepsilon.$

> 1 **Some** component $X$ of $\varepsilon$ such that $P(X).$
>
> 2 $\sim\negthinspace (X \in \varepsilon)$ [T5, part 1].
>
> 3 $\sharp$ [by $\curlywedge$ elimination on the choice in 1, then $\Rightarrow$ elimination, from 2].

4 $\sharp$ [by $\bigvee$ elimination on the supposition of the proof, which ends 1. The letter $X$ is not free in this statement].

5 It is not true that $P(X)$ for some component $X$ of $\varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* As for part 2, with one component in place of all.

*Proof of part 4.* Let $Y$ be anything and $L$ any tuple.

1 *From left to right.*

> 2 **Suppose** $P(X)$ for some component $X$ of $Y :: L.$
>
> > 3 **Some** component $X$ of $Y :: L$ such that $P(X).$
> >
> > 4 $X \doteq Y \curlyvee X \in L$ [by $\curlywedge$ elimination on the choice in 3, then T5, part 2, from left to right].
> >
> > > 5 **Case** $X \doteq Y.$
> > >
> > > 6 $P(Y)$ [by $\curlywedge$ elimination on the choice in 3, then equality, from the case 5].
> > >
> > > 7 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ introduction, from above].
> >
> > > 8 **Case** $X \in L.$
> > >
> > > 9 $P(X)$ for some component $X$ of $L$ [by $\curlywedge$ elimination on the choice in 3, then $\bigvee$ introduction, from the case 8].
> > >
> > > 10 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ introduction, from above].
> >
> > 11 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
>
> 12 $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\bigvee$ elimination on the supposition 2, which ends 3. The letter $X$ is not free in this statement].

13 If $P(X)$ for some component $X$ of $Y :: L,$ then $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\Rightarrow$ introduction, which ends 2].

14 *From right to left.*

> 15 **Suppose** $P(Y),$ or $P(X)$ for some component $X$ of $L.$
>
> > 16 **Case** $P(Y).$
> >
> > 17 $Y \in Y :: L$ [C22, part 1].
> >
> > 18 $P(X)$ for some component $X$ of $Y :: L$ [by $\bigvee$ introduction, with $Y$ for $X,$ from the case 16, 17 and the introduction of $Y$].
>
> > 19 **Case** $P(X)$ for some component $X$ of $L.$
> >
> > > 20 **Some** component $X$ of $L$ such that $P(X).$
> > >
> > > 21 $X \in Y :: L$ [by $\curlywedge$ elimination on the choice in 20, then C22, part 2].
> > >
> > > 22 $P(X)$ for some component $X$ of $Y :: L$ [by $\curlywedge$ elimination on the choice in 20, then $\bigvee$ introduction, from 21].
> >
> > 23 $P(X)$ for some component $X$ of $Y :: L$ [by $\bigvee$ elimination on the case 19, which ends 20. The letter $X$ is not free in this statement].
>
> 24 $P(X)$ for some component $X$ of $Y :: L$ [by $\curlyvee$ elimination on the supposition 15, which ends 16 and 19].

25 If $P(Y),$ or $P(X)$ for some component $X$ of $L,$ then $P(X)$ for some component $X$ of $Y :: L$ [by $\Rightarrow$ introduction, which ends 15].

26 $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L$ [by $\curlywedge$ introduction, from 13 and 25].

27 This holds for every $Y$ and every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $L$]. ∎

*Approach.* Directly from the rules for *some* and *every*: a component with the property would contradict the other
side.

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

9 If it is not true that $P(X)$ for some component $X$ of $L,$ then $\sim\negthinspace P(X)$ for every component $X$ of $L$ [by $\Rightarrow$ introduction, which ends 2].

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

18 If $\sim\negthinspace P(X)$ for every component $X$ of $L,$ then it is not true that $P(X)$ for some component $X$ of $L$ [by $\Rightarrow$ introduction, which ends 11].

19 It is not true that $P(X)$ for some component $X$ of $L$ if and only if $\sim\negthinspace P(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 9 and 18].

20 This holds for every tuple $L$ [by $\bigwedge$ introduction, which ends the scope of $L$]. ∎

---

**C24 (induction on components: each tuple may use its components).** Suppose that for every tuple $L,$ if $H(X)$ for
every component $X$ of $L$ that is a tuple, then $H(L).$ Then $\bigwedge L\ H(L).$

*Approach.* Let $H'(L)$ be: $H(X)$ for every component $X$ of $L$ that is a tuple. This is proved for every $L$ by T2,
and the supposition then gives $H(L).$

*Proof.* Let $H'(L)$ be: $H(X)$ for every component $X$ of $L$ that is a tuple. Suppose that $\bigwedge L\ (H'(L) \Rightarrow H(L)).$

1 *The empty tuple.*

> 2 **Any** tuple $Y.$
>
> > 3 **Suppose** $Y \in \varepsilon.$
> >
> > 4 $\sim\negthinspace (Y \in \varepsilon)$ [T5, part 1].
> >
> > 5 $\sharp$ [by $\Rightarrow$ elimination, from 4 and the supposition 3].
> >
> > 6 $H(Y)$ [by $\sharp$ elimination, from above].
>
> 7 $Y \in \varepsilon \Rightarrow H(Y)$ [by $\Rightarrow$ introduction, which ends 3].

8 $H'(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

9 *First components that are not tuples.*

> 10 **Any** $X$ and any tuple $L.$
>
> > 11 **Suppose** $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H'(L).$
> >
> > > 12 **Any** tuple $Y.$
> > >
> > > > 13 **Suppose** $Y \in X :: L.$
> > > >
> > > > 14 $Y \doteq X \curlyvee Y \in L$ [T5, part 2, from left to right, from the supposition 13].
> > > >
> > > > > 15 **Case** $Y \doteq X.$
> > > > >
> > > > > 16 $\sim\negthinspace (Y\text{ is a tuple})$ [by $\curlywedge$ elimination on the supposition 11, then equality, from the case 15].
> > > > >
> > > > > 17 $\sharp$ [by $\Rightarrow$ elimination, from 16, because $Y$ is a tuple by 12].
> > > > >
> > > > > 18 $H(Y)$ [by $\sharp$ elimination, from above].
> > > >
> > > > > 19 **Case** $Y \in L.$
> > > > >
> > > > > 20 $H(Y)$ [by $\curlywedge$ elimination on the supposition 11, then $\bigwedge$ elimination, from 12 and the case 19].
> > > >
> > > > 21 $H(Y)$ [by $\curlyvee$ elimination on 14, which ends 15 and 19].
> > >
> > > 22 $Y \in X :: L \Rightarrow H(Y)$ [by $\Rightarrow$ introduction, which ends 13].
> >
> > 23 $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 12].
>
> 24 $\sim\negthinspace (X\text{ is a tuple}) \curlywedge H'(L) \Rightarrow H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].

25 $\bigwedge X\ \bigwedge L\ (\sim\negthinspace (X\text{ is a tuple}) \curlywedge H'(L) \Rightarrow H'(X :: L))$ [by $\bigwedge$ introduction, which ends 10].

26 *First components that are tuples.*

> 27 **Any** tuples $X$ and $L.$
>
> > 28 **Suppose** $H'(X) \curlywedge H'(L).$
> >
> > 29 $H'(X) \Rightarrow H(X)$ [by $\bigwedge$ elimination, with $X$ for $L,$ from the supposition of the proof].
> >
> > 30 $H'(X)$ [by $\curlywedge$ elimination, from the supposition 28].
> >
> > 31 $H(X)$ [by $\Rightarrow$ elimination, from 29 and 30].
> >
> > > 32 **Any** tuple $Y.$
> > >
> > > > 33 **Suppose** $Y \in X :: L.$
> > > >
> > > > 34 $Y \doteq X \curlyvee Y \in L$ [T5, part 2, from left to right, from the supposition 33].
> > > >
> > > > > 35 **Case** $Y \doteq X.$
> > > > >
> > > > > 36 $H(Y)$ [equality, from 31 and the case 35].
> > > >
> > > > > 37 **Case** $Y \in L.$
> > > > >
> > > > > 38 $H(Y)$ [by $\curlywedge$ elimination on the supposition 28, then $\bigwedge$ elimination, from 32 and the case 37].
> > > >
> > > > 39 $H(Y)$ [by $\curlyvee$ elimination on 34, which ends 35 and 37].
> > >
> > > 40 $Y \in X :: L \Rightarrow H(Y)$ [by $\Rightarrow$ introduction, which ends 33].
> >
> > 41 $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 32].
>
> 42 $H'(X) \curlywedge H'(L) \Rightarrow H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 28].

43 For all tuples $X$ and $L,$ if $H'(X)$ and $H'(L),$ then $H'(X :: L)$ [by $\bigwedge$ introduction, which ends 27].

44 $\bigwedge L\ H'(L)$ [T2, from 8, 25 and 43].

> 45 **Any** tuple $L.$
>
> 46 $H'(L)$ [by $\bigwedge$ elimination, from 44].
>
> 47 $H'(L) \Rightarrow H(L)$ [by $\bigwedge$ elimination, from the supposition of the proof].
>
> 48 $H(L)$ [by $\Rightarrow$ elimination, from 47 and 46].

49 $\bigwedge L\ H(L)$ [by $\bigwedge$ introduction, which ends 45].

50 If $\bigwedge L\ (H'(L) \Rightarrow H(L)),$ then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**C25 (recursion on components).** Let $R$ and $b$ be mappings, with the values $R(L, Y, M)$ and $b(L, Y).$ Then
$E(L, Y)$ and $D(L, Y)$ can be defined for every tuple $L$ and every $Y$ so that:

1. $E(L, Y) \doteq R(L, Y, D(L, b(L, Y))).$
2. $D(\varepsilon, Y) \doteq \varepsilon.$
3. $\sim\negthinspace (X\text{ is a tuple}) \Rightarrow D(X :: L, Y) \doteq 0 :: D(L, Y).$
4. $X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq E(X, Y) :: D(L, Y).$

So for each component $X$ of $L,$ $D(L, Y)$ has the component $E(X, Y)$ if $X$ is a tuple, and $0$ if it is not. $E(L, Y)$ is
defined from $L,$ $Y$ and $D(L, Z),$ where $Z$ is $b(L, Y).$ This means that the values $E(X, Z)$ for the components $X$ of $L$
may be used. We then say that $E$ is defined by ***recursion on components***. In most definitions, $Z$ is $Y.$ A mapping
$E(L)$ without a second argument is obtained if $0$ is always taken for $Y.$

Often, $E$ is needed only for certain tuples, for example for terms. For everything else, also for numbers and
signs, $E$ is then $0,$ which is not mentioned each time.

*Approach.* $D$ is defined by recursion on tuples, and $E$ by means of $D.$ For a first component $X$ that is a tuple, $D$ needs
the value $E(X, Y),$ and for this, the value $D(X, b(X, Y)),$ which C21 allows.

*Proof.* Let $D$ be defined by C21: $D(\varepsilon, Y) \doteq \varepsilon.$ $D(X :: L, Y)$ is $0 :: D(L, Y)$ if $X$ is not a tuple, and
$R(X, Y, D(X, b(X, Y))) :: D(L, Y)$ if $X$ is a tuple. Let $E(L, Y)$ be $R(L, Y, D(L, b(L, Y))).$

1 $\bigwedge L\ \bigwedge Y\ E(L, Y) \doteq R(L, Y, D(L, b(L, Y)))$ [definition of $E$].

2 $\bigwedge Y\ D(\varepsilon, Y) \doteq \varepsilon$ [definition of $D$].

3 $\bigwedge X\ \bigwedge L\ \bigwedge Y\ (\sim\negthinspace (X\text{ is a tuple}) \Rightarrow D(X :: L, Y) \doteq 0 :: D(L, Y))$ [definition of $D$].

> 4 **Any** $X,$ any tuple $L$ and any $Y.$
>
> > 5 **Suppose** $X$ is a tuple.
> >
> > 6 $D(X :: L, Y) \doteq R(X, Y, D(X, b(X, Y))) :: D(L, Y)$ [definition of $D,$ from the supposition 5].
> >
> > 7 $D(X :: L, Y) \doteq E(X, Y) :: D(L, Y)$ [definition of $E,$ from above].
>
> 8 $X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq E(X, Y) :: D(L, Y)$ [by $\Rightarrow$ introduction, which ends 5].

9 $\bigwedge X\ \bigwedge L\ \bigwedge Y\ (X\text{ is a tuple} \Rightarrow D(X :: L, Y) \doteq E(X, Y) :: D(L, Y))$ [by $\bigwedge$ introduction, which ends 4]. ∎

---

**C26 (a mapping can be applied component by component).** Let $D$ and $E$ be mappings, with the values $D(X)$ and
$E(X).$ $\bar D(L)$ is the tuple with $D(Z)$ in place of each component $Z$ of $L.$ It is defined by C21:
$\bar D(\varepsilon) \doteq \varepsilon,$ and $\bar D(X :: L) \doteq D(X) :: \bar D(L).$ The same holds for $\bar E.$

1. *Mappings that agree on the components give the same tuple:* If $D(Z) \doteq E(Z)$ for every component $Z$ of $L,$ then $\bar D(L) \doteq \bar E(L).$
2. *A mapping that changes no component does not change the tuple:* If $D(Z) \doteq Z$ for every component $Z$ of $L,$ then $\bar D(L) \doteq L.$
3. *What is undone for every component is undone for the tuple:* If $E(D(Z)) \doteq Z$ for every component $Z$ of $L,$ then $\bar E(\bar D(L)) \doteq L.$
4. *Every component of* $\bar D(L)$ *is the value for a component of* $L$: If $Y \in \bar D(L),$ then $Y \doteq D(Z)$ for some component $Z$ of $L.$

*Approach.* Induction on $L$ with C2. By C23, part 2, the condition holds for the first component and for the rest.

*Proof of part 1.* By C2, where $H(L)$ is the statement of part 1 for $L.$

1 *Base.*

2 $\bar D(\varepsilon) \doteq \varepsilon$ [definition of $\bar D$].

3 $\bar E(\varepsilon) \doteq \varepsilon$ [definition of $\bar E$].

4 $\bar D(\varepsilon) \doteq \bar E(\varepsilon)$ [equality, from 2 and 3].

5 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

6 *Step.*

> 7 **Any** $X$ and any tuple $L.$
>
> > 8 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 9 **Suppose** $D(Z) \doteq E(Z)$ for every component $Z$ of $X :: L.$
> > >
> > > 10 $X \in X :: L$ [C22, part 1].
> > >
> > > 11 $D(X) \doteq E(X)$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 9 and 10].
> > >
> > > > 12 **Any** component $Z$ of $L.$
> > > >
> > > > 13 $Z \in X :: L$ [C22, part 2, from above].
> > > >
> > > > 14 $D(Z) \doteq E(Z)$ [by $\bigwedge$ elimination, from the supposition 9 and 13].
> > >
> > > 15 $D(Z) \doteq E(Z)$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 12].
> > >
> > > 16 $\bar D(L) \doteq \bar E(L)$ [by $\Rightarrow$ elimination, from the supposition 8 and 15].
> > >
> > > 17 $D(X) :: \bar D(L) \doteq E(X) :: \bar E(L)$ [equality, from 11 and 16].
> > >
> > > 18 $\bar D(X :: L) \doteq \bar E(X :: L)$ [definition of $\bar D$ and $\bar E,$ from above].
> >
> > 19 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 9].
>
> 20 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 8].

21 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 7].

22 $\bigwedge L\ H(L)$ [C2, from 5 and 21]. ∎

*Approach.* As for part 1.

*Proof of part 2.* By C2, where $H(L)$ is the statement of part 2 for $L.$

1 *Base.*

2 $\bar D(\varepsilon) \doteq \varepsilon$ [definition of $\bar D$].

3 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

4 *Step.*

> 5 **Any** $X$ and any tuple $L.$
>
> > 6 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 7 **Suppose** $D(Z) \doteq Z$ for every component $Z$ of $X :: L.$
> > >
> > > 8 $X \in X :: L$ [C22, part 1].
> > >
> > > 9 $D(X) \doteq X$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 7 and 8].
> > >
> > > > 10 **Any** component $Z$ of $L.$
> > > >
> > > > 11 $Z \in X :: L$ [C22, part 2, from above].
> > > >
> > > > 12 $D(Z) \doteq Z$ [by $\bigwedge$ elimination, from the supposition 7 and 11].
> > >
> > > 13 $D(Z) \doteq Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > >
> > > 14 $\bar D(L) \doteq L$ [by $\Rightarrow$ elimination, from the supposition 6 and 13].
> > >
> > > 15 $\bar D(X :: L) \doteq D(X) :: \bar D(L)$ [definition of $\bar D$].
> > >
> > > 16 $\bar D(X :: L) \doteq X :: L$ [equality, from 9, 14 and 15].
> >
> > 17 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].
>
> 18 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].

19 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 5].

20 $\bigwedge L\ H(L)$ [C2, from 3 and 19]. ∎

*Approach.* As for part 1. Both mappings are carried out for the first component and for the rest.

*Proof of part 3.* By C2, where $H(L)$ is the statement of part 3 for $L.$

1 *Base.*

2 $\bar D(\varepsilon) \doteq \varepsilon$ [definition of $\bar D$].

3 $\bar E(\varepsilon) \doteq \varepsilon$ [definition of $\bar E$].

4 $\bar E(\bar D(\varepsilon)) \doteq \varepsilon$ [equality, from 2 and 3].

5 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

6 *Step.*

> 7 **Any** $X$ and any tuple $L.$
>
> > 8 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 9 **Suppose** $E(D(Z)) \doteq Z$ for every component $Z$ of $X :: L.$
> > >
> > > 10 $X \in X :: L$ [C22, part 1].
> > >
> > > 11 $E(D(X)) \doteq X$ [by $\bigwedge$ elimination, with $X$ for $Z,$ from the supposition 9 and 10].
> > >
> > > > 12 **Any** component $Z$ of $L.$
> > > >
> > > > 13 $Z \in X :: L$ [C22, part 2, from above].
> > > >
> > > > 14 $E(D(Z)) \doteq Z$ [by $\bigwedge$ elimination, from the supposition 9 and 13].
> > >
> > > 15 $E(D(Z)) \doteq Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 12].
> > >
> > > 16 $\bar E(\bar D(L)) \doteq L$ [by $\Rightarrow$ elimination, from the supposition 8 and 15].
> > >
> > > 17 $\bar D(X :: L) \doteq D(X) :: \bar D(L)$ [definition of $\bar D$].
> > >
> > > 18 $\bar E(D(X) :: \bar D(L)) \doteq E(D(X)) :: \bar E(\bar D(L))$ [definition of $\bar E$].
> > >
> > > 19 $\bar E(\bar D(X :: L)) \doteq X :: L$ [equality, from 11, 16, 17 and 18].
> >
> > 20 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 9].
>
> 21 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 8].

22 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 7].

23 $\bigwedge L\ H(L)$ [C2, from 5 and 22]. ∎

*Approach.* Induction on $L$ with C2. A component of $\bar D(X :: L)$ is $D(X),$ or it is a component of $\bar D(L).$

*Proof of part 4.* By C2, where $H(L)$ is: every component $Y$ of $\bar D(L)$ is $D(Z)$ for some component $Z$
of $L.$

1 *Base.*

> 2 **Any** $Y.$
>
> > 3 **Suppose** $Y \in \bar D(\varepsilon).$
> >
> > 4 $Y \in \varepsilon$ [definition of $\bar D,$ from the supposition 3].
> >
> > 5 $\sim\negthinspace (Y \in \varepsilon)$ [T5, part 1].
> >
> > 6 $\sharp$ [by $\Rightarrow$ elimination, from 5 and 4].
> >
> > 7 $Y \doteq D(Z)$ for some component $Z$ of $\varepsilon$ [by $\sharp$ elimination, from above].
>
> 8 If $Y \in \bar D(\varepsilon),$ then $Y \doteq D(Z)$ for some component $Z$ of $\varepsilon$ [by $\Rightarrow$ introduction, which ends 3].

9 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

10 *Step.*

> 11 **Any** $X$ and any tuple $L.$
>
> > 12 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 13 **Any** $Y.$
> > >
> > > > 14 **Suppose** $Y \in \bar D(X :: L).$
> > > >
> > > > 15 $Y \in D(X) :: \bar D(L)$ [definition of $\bar D,$ from the supposition 14].
> > > >
> > > > 16 $Y \doteq D(X) \curlyvee Y \in \bar D(L)$ [T5, part 2, from left to right, from above].
> > > >
> > > > > 17 **Case** $Y \doteq D(X).$
> > > > >
> > > > > 18 $X \in X :: L$ [C22, part 1].
> > > > >
> > > > > 19 $Y \doteq D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ introduction, with $X$ for $Z,$ from the case 17 and 18].
> > > >
> > > > > 20 **Case** $Y \in \bar D(L).$
> > > > >
> > > > > 21 $Y \doteq D(Z)$ for some component $Z$ of $L$ [by $\bigwedge$ elimination, from the supposition 12 and the case 20].
> > > > >
> > > > > > 22 **Some** component $Z$ of $L$ such that $Y \doteq D(Z).$
> > > > > >
> > > > > > 23 $Z \in X :: L$ [by $\curlywedge$ elimination on the choice in 22, then C22, part 2].
> > > > > >
> > > > > > 24 $Y \doteq D(Z)$ for some component $Z$ of $X :: L$ [by $\curlywedge$ elimination on the choice in 22, then $\bigvee$ introduction, from 23].
> > > > >
> > > > > 25 $Y \doteq D(Z)$ for some component $Z$ of $X :: L$ [by $\bigvee$ elimination on 21, which ends 22. The letter $Z$ is not free in this statement].
> > > >
> > > > 26 $Y \doteq D(Z)$ for some component $Z$ of $X :: L$ [by $\curlyvee$ elimination on 16, which ends 17 and 20].
> > >
> > > 27 If $Y \in \bar D(X :: L),$ then $Y \doteq D(Z)$ for some component $Z$ of $X :: L$ [by $\Rightarrow$ introduction, which ends 14].
> >
> > 28 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 13].
>
> 29 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 12].

30 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 11].

31 $\bigwedge L\ H(L)$ [C2, from 9 and 30]. ∎

#### 1.1.5.3 Joined tuples and tuples of pairs

**Joining tuples.** $L \frown M$ is the tuple with the components of $L,$ followed by those of $M.$ It is
defined by C21, with $M$ as the second argument: $\varepsilon \frown M \doteq M,$ and $(X :: L) \frown M \doteq X :: (L \frown M).$

**Tuples of pairs.** A ***tuple of pairs*** is a tuple of which every component is a pair.

**First and second components.** The first component of $Z :: L$ is $Z$ (§1.1.1). The ***second component*** of
$Z :: L$ is the first component of $L.$ So the first and the second component of a pair $(Z, Y)$ are $Z$ and $Y.$ Both
are mappings, which are defined by C21, and a mapping has a value for everything. So we let the first component of
$\varepsilon$ and of everything that is not a tuple be $0,$ and likewise the second component. These values are never used.

**The first pair for** $X.$ Let $\sigma$ be a tuple of pairs. We define $\mathrm{lookup}(X, \sigma).$ It is the first of
the pairs in $\sigma$ whose first component is $X,$ or $0$ if there is no such pair. The definition uses C21, and has
a value for every tuple $\sigma$:

- $\mathrm{lookup}(X, \varepsilon) \doteq 0.$
- $\mathrm{lookup}(X, W :: \sigma) \doteq W$ if the first component of $W$ is $X.$ Otherwise, it is $\mathrm{lookup}(X, \sigma).$ It can be determined which of these is the case [C6].

If $\mathrm{lookup}(X, \sigma) \doteq (X, Y),$ then $(X, Y)$ is called the ***first pair for*** $X$ in $\sigma.$ That there
is no first pair for $X$ in $\sigma$ means that $\mathrm{lookup}(X, \sigma) \doteq 0.$ The number $0$ is not a pair
[C5, part 3].

**Example.** Let $\sigma$ be $((1, 5), (2, 6), (1, 7)).$ Then $\mathrm{lookup}(1, \sigma) \doteq (1, 5),$
$\mathrm{lookup}(2, \sigma) \doteq (2, 6),$ and $\mathrm{lookup}(3, \sigma) \doteq 0.$

**Changing the second components.** Let $D$ be a mapping, with the values $D(X).$ $\sigma^D$ is the tuple with
$(Z, D(Y))$ in place of each pair $(Z, Y)$ in $\sigma.$ It is defined as in C26: in place of each component $W$ of
$\sigma,$ it has the pair $(Z, D(Y)),$ where $Z$ and $Y$ are the first and the second component of $W.$ So
$\varepsilon^D \doteq \varepsilon,$ and $((Z, Y) :: \sigma)^D \doteq (Z, D(Y)) :: \sigma^D.$

**Taking out a component.** $\mathrm{split}(L, M)$ is the pair of a component of $M$ and the tuple of the others. The
component is the one that stands in $M$ after as many components as $L$ has. If there is none, $\mathrm{split}(L, M)$
is $0.$ The definition uses C21, with $M$ as the second argument:

- $\mathrm{split}(\varepsilon, Y :: M) \doteq (Y, M),$ and $\mathrm{split}(\varepsilon, \varepsilon) \doteq 0.$
- $\mathrm{split}(X :: L, W :: M) \doteq (Y, W :: N)$ if $\mathrm{split}(L, M) \doteq (Y, N).$ If $\mathrm{split}(L, M) \doteq 0,$ then so is $\mathrm{split}(X :: L, W :: M),$ and $\mathrm{split}(X :: L, \varepsilon) \doteq 0.$

For example, $\mathrm{split}((1), (5, 6, 7)) \doteq (6, (5, 7)).$

**C27 (how joined tuples and tuples of pairs behave).**

1. *A joined tuple has exactly the components of both tuples:* $Y \in L \frown M \Leftrightarrow Y \in L \curlyvee Y \in M.$
2. *Without its first component, a tuple of pairs is still one:* If $W :: \sigma$ is a tuple of pairs, then $W$ is a pair, and $\sigma$ is a tuple of pairs.
3. *A lookup gives* $0$ *or a pair that is in the tuple:* If $\sigma$ is a tuple of pairs, then $\mathrm{lookup}(X, \sigma) \doteq 0 \curlyvee \bigvee Y\ (\mathrm{lookup}(X, \sigma) \doteq (X, Y) \curlywedge (X, Y) \in \sigma).$
4. *In a joined tuple, the lookup takes the first tuple first:* Let $\sigma$ be a tuple of pairs, and $\tau$ any tuple. Then $\mathrm{lookup}(X, \sigma) \mathrel{\sim\doteq} 0 \Rightarrow \mathrm{lookup}(X, \sigma \frown \tau) \doteq \mathrm{lookup}(X, \sigma),$ and $\mathrm{lookup}(X, \sigma) \doteq 0 \Rightarrow \mathrm{lookup}(X, \sigma \frown \tau) \doteq \mathrm{lookup}(X, \tau).$
5. *A mapping of the second components gives a tuple of pairs:* $\sigma^D$ is a tuple of pairs, for every tuple $\sigma.$
6. *A lookup after this mapping gives the value of the mapping:* Let $\sigma$ be a tuple of pairs. Then $\mathrm{lookup}(X, \sigma) \doteq (X, Y) \Rightarrow \mathrm{lookup}(X, \sigma^D) \doteq (X, D(Y)),$ and $\mathrm{lookup}(X, \sigma) \doteq 0 \Rightarrow \mathrm{lookup}(X, \sigma^D) \doteq 0.$
7. *A mapping can be applied before or after joining:* $\bar D(L \frown M) \doteq \bar D(L) \frown \bar D(M)$ (C26).
8. *A split takes out the component after* $L$: $\mathrm{split}(L, L \frown (Y :: M)) \doteq (Y, L \frown M).$
9. *A mapping can be applied before or after a split:* $\mathrm{split}(L, M) \doteq (Y, N) \Rightarrow \mathrm{split}(L, \bar D(M)) \doteq (D(Y), \bar D(N)).$

*Approach.* Induction on $L$ with C2, where $M$ stays the same. Both sides treat the first component of $L$ in the
same way.

*Proof of part 1.* Let $M$ be any tuple. By C2, where $H(L)$ is: $\bigwedge Y\ (Y \in L \frown M \Leftrightarrow Y \in L \curlyvee Y \in M).$

1 *Base.*

> 2 **Any** $Y.$
>
> > 3 **Suppose** $Y \in \varepsilon \frown M.$
> >
> > 4 $Y \in M$ [definition of $L \frown M,$ from the supposition 3].
> >
> > 5 $Y \in \varepsilon \curlyvee Y \in M$ [by $\curlyvee$ introduction, from above].
>
> 6 $Y \in \varepsilon \frown M \Rightarrow Y \in \varepsilon \curlyvee Y \in M$ [by $\Rightarrow$ introduction, which ends 3].
>
> > 7 **Suppose** $Y \in \varepsilon \curlyvee Y \in M.$
> >
> > > 8 **Case** $Y \in \varepsilon.$
> > >
> > > 9 $\sim\negthinspace (Y \in \varepsilon)$ [T5, part 1].
> > >
> > > 10 $\sharp$ [by $\Rightarrow$ elimination, from 9 and the case 8].
> > >
> > > 11 $Y \in \varepsilon \frown M$ [by $\sharp$ elimination, from above].
> >
> > > 12 **Case** $Y \in M.$
> > >
> > > 13 $Y \in \varepsilon \frown M$ [definition of $L \frown M,$ from the case 12].
> >
> > 14 $Y \in \varepsilon \frown M$ [by $\curlyvee$ elimination on the supposition 7, which ends 8 and 12].
>
> 15 $Y \in \varepsilon \curlyvee Y \in M \Rightarrow Y \in \varepsilon \frown M$ [by $\Rightarrow$ introduction, which ends 7].
>
> 16 $Y \in \varepsilon \frown M \Leftrightarrow Y \in \varepsilon \curlyvee Y \in M$ [by $\curlywedge$ introduction, from 6 and 15].

17 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

18 *Step.*

> 19 **Any** $X$ and any tuple $L.$
>
> > 20 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 21 **Any** $Y.$
> > >
> > > 22 $Y \in L \frown M \Leftrightarrow Y \in L \curlyvee Y \in M$ [by $\bigwedge$ elimination, from the supposition 20].
> > >
> > > 23 *From left to right.*
> > >
> > > > 24 **Suppose** $Y \in (X :: L) \frown M.$
> > > >
> > > > 25 $Y \in X :: (L \frown M)$ [definition of $L \frown M,$ from the supposition 24].
> > > >
> > > > 26 $Y \doteq X \curlyvee Y \in L \frown M$ [T5, part 2, from left to right, from above].
> > > >
> > > > > 27 **Case** $Y \doteq X.$
> > > > >
> > > > > 28 $X \in X :: L$ [C22, part 1], so $Y \in X :: L$ [equality, from the case 27].
> > > > >
> > > > > 29 $Y \in X :: L \curlyvee Y \in M$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 30 **Case** $Y \in L \frown M.$
> > > > >
> > > > > 31 $Y \in L \curlyvee Y \in M$ [by $\curlywedge$ elimination on 22, then $\Rightarrow$ elimination, from the case 30].
> > > > >
> > > > > > 32 **Case** $Y \in L.$
> > > > > >
> > > > > > 33 $Y \in X :: L$ [C22, part 2, from the case 32].
> > > > > >
> > > > > > 34 $Y \in X :: L \curlyvee Y \in M$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > > 35 **Case** $Y \in M.$
> > > > > >
> > > > > > 36 $Y \in X :: L \curlyvee Y \in M$ [by $\curlyvee$ introduction, from the case 35].
> > > > >
> > > > > 37 $Y \in X :: L \curlyvee Y \in M$ [by $\curlyvee$ elimination on 31, which ends 32 and 35].
> > > >
> > > > 38 $Y \in X :: L \curlyvee Y \in M$ [by $\curlyvee$ elimination on 26, which ends 27 and 30].
> > >
> > > 39 $Y \in (X :: L) \frown M \Rightarrow Y \in X :: L \curlyvee Y \in M$ [by $\Rightarrow$ introduction, which ends 24].
> > >
> > > 40 *From right to left.*
> > >
> > > > 41 **Suppose** $Y \in X :: L \curlyvee Y \in M.$
> > > >
> > > > > 42 **Case** $Y \in X :: L.$
> > > > >
> > > > > 43 $Y \doteq X \curlyvee Y \in L$ [T5, part 2, from left to right, from the case 42].
> > > > >
> > > > > > 44 **Case** $Y \doteq X.$
> > > > > >
> > > > > > 45 $X \in X :: (L \frown M)$ [C22, part 1], so $Y \in X :: (L \frown M)$ [equality, from the case 44].
> > > > >
> > > > > > 46 **Case** $Y \in L.$
> > > > > >
> > > > > > 47 $Y \in L \curlyvee Y \in M$ [by $\curlyvee$ introduction, from the case 46].
> > > > > >
> > > > > > 48 $Y \in L \frown M$ [by $\curlywedge$ elimination on 22, then $\Rightarrow$ elimination, from 47].
> > > > > >
> > > > > > 49 $Y \in X :: (L \frown M)$ [C22, part 2, from above].
> > > > >
> > > > > 50 $Y \in X :: (L \frown M)$ [by $\curlyvee$ elimination on 43, which ends 44 and 46].
> > > >
> > > > > 51 **Case** $Y \in M.$
> > > > >
> > > > > 52 $Y \in L \curlyvee Y \in M$ [by $\curlyvee$ introduction, from the case 51].
> > > > >
> > > > > 53 $Y \in L \frown M$ [by $\curlywedge$ elimination on 22, then $\Rightarrow$ elimination, from 52].
> > > > >
> > > > > 54 $Y \in X :: (L \frown M)$ [C22, part 2, from above].
> > > >
> > > > 55 $Y \in X :: (L \frown M)$ [by $\curlyvee$ elimination on the supposition 41, which ends 42 and 51].
> > > >
> > > > 56 $Y \in (X :: L) \frown M$ [definition of $L \frown M,$ from above].
> > >
> > > 57 $Y \in X :: L \curlyvee Y \in M \Rightarrow Y \in (X :: L) \frown M$ [by $\Rightarrow$ introduction, which ends 41].
> > >
> > > 58 $Y \in (X :: L) \frown M \Leftrightarrow Y \in X :: L \curlyvee Y \in M$ [by $\curlywedge$ introduction, from 39 and 57].
> >
> > 59 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 21].
>
> 60 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 20].

61 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 19].

62 $\bigwedge L\ H(L)$ [C2, from 17 and 61].

63 This holds for every tuple $M$ [by $\bigwedge$ introduction, which ends the scope of $M$]. ∎

*Approach.* Directly from C23, part 2, because *tuple of pairs* is a statement about every component.

*Proof of part 2.* Let $W$ be anything and $\sigma$ any tuple. Suppose that $W :: \sigma$ is a tuple of pairs.

1 Every component of $W :: \sigma$ is a pair [definition of *tuple of pairs*, from the supposition of the proof].

2 $W \in W :: \sigma$ [C22, part 1].

3 $W$ is a pair [by $\bigwedge$ elimination, from 1 and 2].

> 4 **Any** component $Z$ of $\sigma.$
>
> 5 $Z \in W :: \sigma$ [C22, part 2, from above].
>
> 6 $Z$ is a pair [by $\bigwedge$ elimination, from 1 and 5].

7 Every component of $\sigma$ is a pair [by $\bigwedge$ introduction, which ends 4].

8 $\sigma$ is a tuple of pairs [definition of *tuple of pairs*, from above].

9 $W\text{ is a pair} \curlywedge \sigma\text{ is a tuple of pairs}$ [by $\curlywedge$ introduction, from 3 and 8].

10 $W :: \sigma\text{ is a tuple of pairs} \Rightarrow W\text{ is a pair} \curlywedge \sigma\text{ is a tuple of pairs}$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

11 This holds for every $W$ and every tuple $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $W$ and $\sigma$]. ∎

*Approach.* Induction on $\sigma$ with C2. The lookup takes the first pair if it begins with $X,$ and otherwise goes
on to the rest.

*Proof of part 3.* Let $X$ be anything. "The assertion for $\sigma$" means: $\mathrm{lookup}(X, \sigma) \doteq 0,$ or
for some $Y,$ $\mathrm{lookup}(X, \sigma) \doteq (X, Y),$ and $(X, Y)$ is a component of $\sigma.$ The proof is by C2,
where $H(\sigma)$ is: if $\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1 *Base.*

2 $\mathrm{lookup}(X, \varepsilon) \doteq 0$ [definition of $\mathrm{lookup}$].

3 The assertion for $\varepsilon$ [by $\curlyvee$ introduction, from above].

4 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

5 *Step.*

> 6 **Any** $W$ and any tuple $\sigma.$
>
> > 7 **Suppose** $H(\sigma)$ (the induction hypothesis).
> >
> > > 8 **Suppose** $W :: \sigma$ is a tuple of pairs.
> > >
> > > 9 $W\text{ is a pair} \curlywedge \sigma\text{ is a tuple of pairs}$ [part 2, from the supposition 8].
> > >
> > > 10 $\bigvee Z\ \bigvee Y\ W \doteq (Z, Y)$ [by $\curlywedge$ elimination on 9, then definition of *pair*].
> > >
> > > > 11 **Some** $Z$ and $Y$ such that $W \doteq (Z, Y).$
> > > >
> > > > 12 The first component of $W$ is $Z$ [definition of *first component*, from the choice in 11].
> > > >
> > > > 13 $Z \doteq X \curlyvee Z \mathrel{\sim\doteq} X$ [C6].
> > > >
> > > > > 14 **Case** $Z \doteq X.$
> > > > >
> > > > > 15 The first component of $W$ is $X$ [equality, from 12 and the case 14].
> > > > >
> > > > > 16 $\mathrm{lookup}(X, W :: \sigma) \doteq W$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 17 $W \doteq (X, Y)$ [equality, from the choice in 11 and the case 14].
> > > > >
> > > > > 18 $\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y)$ [equality, from 16 and 17].
> > > > >
> > > > > 19 $W \in W :: \sigma$ [C22, part 1].
> > > > >
> > > > > 20 $(X, Y) \in W :: \sigma$ [equality, from 17 and 19].
> > > > >
> > > > > 21 $\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y) \curlywedge (X, Y) \in W :: \sigma$ [by $\curlywedge$ introduction, from 18 and 20].
> > > > >
> > > > > 22 $\bigvee Y\ (\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y) \curlywedge (X, Y) \in W :: \sigma)$ [by $\bigvee$ introduction, from above].
> > > > >
> > > > > 23 The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
> > > >
> > > > > 24 **Case** $Z \mathrel{\sim\doteq} X.$
> > > > >
> > > > > 25 The first component of $W$ is not $X$ [equality, from 12 and the case 24].
> > > > >
> > > > > 26 $\mathrm{lookup}(X, W :: \sigma) \doteq \mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 27 The assertion for $\sigma$ [by $\curlywedge$ elimination on 9, then $\Rightarrow$ elimination, from the supposition 7].
> > > > >
> > > > > > 28 **Case** $\mathrm{lookup}(X, \sigma) \doteq 0.$
> > > > > >
> > > > > > 29 $\mathrm{lookup}(X, W :: \sigma) \doteq 0$ [equality, from 26 and the case 28].
> > > > > >
> > > > > > 30 The assertion for $W :: \sigma$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > > 31 **Case** $\bigvee Y'\ (\mathrm{lookup}(X, \sigma) \doteq (X, Y') \curlywedge (X, Y') \in \sigma).$
> > > > > >
> > > > > > > 32 **Some** $Y'$ such that $\mathrm{lookup}(X, \sigma) \doteq (X, Y') \curlywedge (X, Y') \in \sigma.$
> > > > > > >
> > > > > > > 33 $\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y')$ [by $\curlywedge$ elimination on the choice in 32, then equality, from 26].
> > > > > > >
> > > > > > > 34 $(X, Y') \in W :: \sigma$ [by $\curlywedge$ elimination on the choice in 32, then C22, part 2].
> > > > > > >
> > > > > > > 35 $\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y') \curlywedge (X, Y') \in W :: \sigma$ [by $\curlywedge$ introduction, from 33 and 34].
> > > > > > >
> > > > > > > 36 $\bigvee Y\ (\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y) \curlywedge (X, Y) \in W :: \sigma)$ [by $\bigvee$ introduction, with $Y'$ for $Y,$ from above].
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
> 43 $H(\sigma) \Rightarrow H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 7].

44 $\bigwedge W\ \bigwedge \sigma\ (H(\sigma) \Rightarrow H(W :: \sigma))$ [by $\bigwedge$ introduction, which ends 6].

45 $\bigwedge \sigma\ H(\sigma)$ [C2, from 4 and 44].

46 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Approach.* As for part 3.

*Proof of part 4.* Let $X$ be anything and $\tau$ any tuple. "The assertion for $\sigma$" means: if
$\mathrm{lookup}(X, \sigma) \mathrel{\sim\doteq} 0,$ then
$\mathrm{lookup}(X, \sigma \frown \tau) \doteq \mathrm{lookup}(X, \sigma),$
and if $\mathrm{lookup}(X, \sigma) \doteq 0,$ then
$\mathrm{lookup}(X, \sigma \frown \tau) \doteq \mathrm{lookup}(X, \tau).$ The proof is by C2, where $H(\sigma)$ is: if
$\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1 *Base.*

2 $\mathrm{lookup}(X, \varepsilon) \doteq 0$ [definition of $\mathrm{lookup}$].

> 3 **Suppose** $\mathrm{lookup}(X, \varepsilon) \mathrel{\sim\doteq} 0.$
>
> 4 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 3 and 2].
>
> 5 $\mathrm{lookup}(X, \varepsilon \frown \tau) \doteq \mathrm{lookup}(X, \varepsilon)$ [by $\sharp$ elimination, from above].

6 $\mathrm{lookup}(X, \varepsilon) \mathrel{\sim\doteq} 0 \Rightarrow \mathrm{lookup}(X, \varepsilon \frown \tau) \doteq \mathrm{lookup}(X, \varepsilon)$ [by $\Rightarrow$ introduction, which ends 3].

7 $\varepsilon \frown \tau \doteq \tau$ [definition of $L \frown M$].

8 $\mathrm{lookup}(X, \varepsilon \frown \tau) \doteq \mathrm{lookup}(X, \tau)$ [equality, from above].

9 $\mathrm{lookup}(X, \varepsilon) \doteq 0 \Rightarrow \mathrm{lookup}(X, \varepsilon \frown \tau) \doteq \mathrm{lookup}(X, \tau)$ [by $\Rightarrow$ introduction, from above].

10 The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 6 and 9].

11 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

12 *Step.*

> 13 **Any** $W$ and any tuple $\sigma.$
>
> > 14 **Suppose** $H(\sigma)$ (the induction hypothesis).
> >
> > > 15 **Suppose** $W :: \sigma$ is a tuple of pairs.
> > >
> > > 16 $W\text{ is a pair} \curlywedge \sigma\text{ is a tuple of pairs}$ [part 2, from the supposition 15].
> > >
> > > 17 $(W :: \sigma) \frown \tau \doteq W :: (\sigma \frown \tau)$ [definition of $L \frown M$].
> > >
> > > 18 The first component of $W$ is $X,$ or the first component of $W$ is not $X$ [C6].
> > >
> > > > 19 **Case** the first component of $W$ is $X.$
> > > >
> > > > 20 $\mathrm{lookup}(X, W :: \sigma) \doteq W$ [definition of $\mathrm{lookup},$ from the case 19].
> > > >
> > > > 21 $\mathrm{lookup}(X, W :: (\sigma \frown \tau)) \doteq W$ [definition of $\mathrm{lookup},$ from the case 19].
> > > >
> > > > 22 $\mathrm{lookup}(X, (W :: \sigma) \frown \tau) \doteq \mathrm{lookup}(X, W :: \sigma)$ [equality, from 17, 20 and 21].
> > > >
> > > > 23 $\mathrm{lookup}(X, W :: \sigma) \mathrel{\sim\doteq} 0 \Rightarrow \mathrm{lookup}(X, (W :: \sigma) \frown \tau) \doteq \mathrm{lookup}(X, W :: \sigma)$ [by $\Rightarrow$ introduction, from above].
> > > >
> > > > > 24 **Suppose** $\mathrm{lookup}(X, W :: \sigma) \doteq 0.$
> > > > >
> > > > > 25 $W \doteq 0$ [equality, from 20 and the supposition 24].
> > > > >
> > > > > 26 $W$ is a tuple [by $\curlywedge$ elimination on 16, then definition of *pair*].
> > > > >
> > > > > 27 $W \mathrel{\sim\doteq} 0$ [C5, part 3, from above].
> > > > >
> > > > > 28 $\sharp$ [by $\Rightarrow$ elimination, from 27 and 25].
> > > > >
> > > > > 29 $\mathrm{lookup}(X, (W :: \sigma) \frown \tau) \doteq \mathrm{lookup}(X, \tau)$ [by $\sharp$ elimination, from above].
> > > >
> > > > 30 $\mathrm{lookup}(X, W :: \sigma) \doteq 0 \Rightarrow \mathrm{lookup}(X, (W :: \sigma) \frown \tau) \doteq \mathrm{lookup}(X, \tau)$ [by $\Rightarrow$ introduction, which ends 24].
> > > >
> > > > 31 The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 23 and 30].
> > >
> > > > 32 **Case** the first component of $W$ is not $X.$
> > > >
> > > > 33 $\mathrm{lookup}(X, W :: \sigma) \doteq \mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from the case 32].
> > > >
> > > > 34 $\mathrm{lookup}(X, W :: (\sigma \frown \tau)) \doteq \mathrm{lookup}(X, \sigma \frown \tau)$ [definition of $\mathrm{lookup},$ from the case 32].
> > > >
> > > > 35 $\mathrm{lookup}(X, (W :: \sigma) \frown \tau) \doteq \mathrm{lookup}(X, \sigma \frown \tau)$ [equality, from 17 and 34].
> > > >
> > > > 36 The assertion for $\sigma$ [by $\curlywedge$ elimination on 16, then $\Rightarrow$ elimination, from the supposition 14].
> > > >
> > > > 37 The assertion for $W :: \sigma$ [equality, from 33, 35 and 36].
> > >
> > > 38 The assertion for $W :: \sigma$ [by $\curlyvee$ elimination on 18, which ends 19 and 32].
> >
> > 39 $H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 15].
>
> 40 $H(\sigma) \Rightarrow H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 14].

41 $\bigwedge W\ \bigwedge \sigma\ (H(\sigma) \Rightarrow H(W :: \sigma))$ [by $\bigwedge$ introduction, which ends 13].

42 $\bigwedge \sigma\ H(\sigma)$ [C2, from 11 and 41].

43 This holds for every $X$ and every tuple $\tau$ [by $\bigwedge$ introduction, which ends the scope of $X$ and $\tau$]. ∎

*Approach.* By C26, part 4, every component of $\sigma^D$ is a value of the mapping, and this value is a pair.

*Proof of part 5.* Let $\sigma$ be any tuple.

> 1 **Any** component $X$ of $\sigma^D.$
>
> 2 $X \doteq (Z, D(Y))$ for some $Z$ and $Y,$ which are the first and the second component of a component of $\sigma$ [definition of $\sigma^D,$ and C26, part 4, from above].
>
> > 3 **Some** $Z$ and $Y$ such that $X \doteq (Z, D(Y)),$ and $Z$ and $Y$ are the first and the second component of a component of $\sigma.$
> >
> > 4 $X$ is a pair [by $\curlywedge$ elimination on the choice in 3, then definition of *pair*].
>
> 5 $X$ is a pair [by $\bigvee$ elimination on 2, twice, which ends 3. The letters $Z$ and $Y$ are not free in this statement].

6 Every component of $\sigma^D$ is a pair [by $\bigwedge$ introduction, which ends 1].

7 $\sigma^D$ is a tuple of pairs [definition of *tuple of pairs*, from above].

8 This holds for every tuple $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$]. ∎

*Approach.* As for part 3. The mapping does not change the first component of a pair, so both lookups stop at the same
place.

*Proof of part 6.* Let $X$ be anything. "The assertion for $\sigma$" means: for every $Y,$ if
$\mathrm{lookup}(X, \sigma) \doteq (X, Y),$ then $\mathrm{lookup}(X, \sigma^D) \doteq (X, D(Y)),$ and if
$\mathrm{lookup}(X, \sigma) \doteq 0,$ then $\mathrm{lookup}(X, \sigma^D) \doteq 0.$ The proof is by C2, where $H(\sigma)$
is: if $\sigma$ is a tuple of pairs, then the assertion for $\sigma.$

1 *Base.*

2 $\mathrm{lookup}(X, \varepsilon) \doteq 0$ [definition of $\mathrm{lookup}$].

> 3 **Any** $Y.$
>
> > 4 **Suppose** $\mathrm{lookup}(X, \varepsilon) \doteq (X, Y).$
> >
> > 5 $(X, Y) \doteq 0$ [equality, from 2 and the supposition 4].
> >
> > 6 $(X, Y)$ is a tuple [T1], so $(X, Y) \mathrel{\sim\doteq} 0$ [C5, part 3].
> >
> > 7 $\sharp$ [by $\Rightarrow$ elimination, from 6 and 5].
> >
> > 8 $\mathrm{lookup}(X, \varepsilon^D) \doteq (X, D(Y))$ [by $\sharp$ elimination, from above].
>
> 9 $\mathrm{lookup}(X, \varepsilon) \doteq (X, Y) \Rightarrow \mathrm{lookup}(X, \varepsilon^D) \doteq (X, D(Y))$ [by $\Rightarrow$ introduction, which ends 4].

10 This holds for every $Y$ [by $\bigwedge$ introduction, which ends 3].

11 $\varepsilon^D \doteq \varepsilon$ [definition of $\sigma^D$].

12 $\mathrm{lookup}(X, \varepsilon^D) \doteq 0$ [equality, from 2 and 11].

13 $\mathrm{lookup}(X, \varepsilon) \doteq 0 \Rightarrow \mathrm{lookup}(X, \varepsilon^D) \doteq 0$ [by $\Rightarrow$ introduction, from above].

14 The assertion for $\varepsilon$ [by $\curlywedge$ introduction, from 10 and 13].

15 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

16 *Step.*

> 17 **Any** $W$ and any tuple $\sigma.$
>
> > 18 **Suppose** $H(\sigma)$ (the induction hypothesis).
> >
> > > 19 **Suppose** $W :: \sigma$ is a tuple of pairs.
> > >
> > > 20 $W\text{ is a pair} \curlywedge \sigma\text{ is a tuple of pairs}$ [part 2, from the supposition 19].
> > >
> > > 21 $\bigvee Z\ \bigvee Y\ W \doteq (Z, Y)$ [by $\curlywedge$ elimination on 20, then definition of *pair*].
> > >
> > > > 22 **Some** $Z$ and $Y$ such that $W \doteq (Z, Y).$
> > > >
> > > > 23 $(W :: \sigma)^D \doteq (Z, D(Y)) :: \sigma^D$ [definition of $\sigma^D,$ from the choice in 22].
> > > >
> > > > 24 The first component of $W$ is $Z$ [definition of *first component*, from the choice in 22].
> > > >
> > > > 25 The first component of $(Z, D(Y))$ is $Z$ [definition of *first component*].
> > > >
> > > > 26 $Z \doteq X \curlyvee Z \mathrel{\sim\doteq} X$ [C6].
> > > >
> > > > > 27 **Case** $Z \doteq X.$
> > > > >
> > > > > 28 The first component of $W$ is $X$ [equality, from 24 and the case 27].
> > > > >
> > > > > 29 $\mathrm{lookup}(X, W :: \sigma) \doteq W$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 30 The first component of $(Z, D(Y))$ is $X$ [equality, from 25 and the case 27].
> > > > >
> > > > > 31 $\mathrm{lookup}(X, (Z, D(Y)) :: \sigma^D) \doteq (Z, D(Y))$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 32 $\mathrm{lookup}(X, (W :: \sigma)^D) \doteq (Z, D(Y))$ [equality, from 23 and 31].
> > > > >
> > > > > > 33 **Any** $Y'.$
> > > > > >
> > > > > > > 34 **Suppose** $\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y').$
> > > > > > >
> > > > > > > 35 $(Z, Y) \doteq (X, Y')$ [equality, from the choice in 22, 29 and the supposition 34].
> > > > > > >
> > > > > > > 36 $Z \doteq X \curlywedge Y \doteq Y'$ [C4, part 2, from above].
> > > > > > >
> > > > > > > 37 $\mathrm{lookup}(X, (W :: \sigma)^D) \doteq (X, D(Y'))$ [by $\curlywedge$ elimination on 36, then equality, from 32].
> > > > > >
> > > > > > 38 $\mathrm{lookup}(X, W :: \sigma) \doteq (X, Y') \Rightarrow \mathrm{lookup}(X, (W :: \sigma)^D) \doteq (X, D(Y'))$ [by $\Rightarrow$ introduction, which ends 34].
> > > > >
> > > > > 39 This holds for every $Y'$ [by $\bigwedge$ introduction, which ends 33].
> > > > >
> > > > > > 40 **Suppose** $\mathrm{lookup}(X, W :: \sigma) \doteq 0.$
> > > > > >
> > > > > > 41 $W \doteq 0$ [equality, from 29 and the supposition 40].
> > > > > >
> > > > > > 42 $W$ is a tuple [by $\curlywedge$ elimination on 20, then definition of *pair*].
> > > > > >
> > > > > > 43 $W \mathrel{\sim\doteq} 0$ [C5, part 3, from above].
> > > > > >
> > > > > > 44 $\sharp$ [by $\Rightarrow$ elimination, from 43 and 41].
> > > > > >
> > > > > > 45 $\mathrm{lookup}(X, (W :: \sigma)^D) \doteq 0$ [by $\sharp$ elimination, from above].
> > > > >
> > > > > 46 $\mathrm{lookup}(X, W :: \sigma) \doteq 0 \Rightarrow \mathrm{lookup}(X, (W :: \sigma)^D) \doteq 0$ [by $\Rightarrow$ introduction, which ends 40].
> > > > >
> > > > > 47 The assertion for $W :: \sigma$ [by $\curlywedge$ introduction, from 39 and 46].
> > > >
> > > > > 48 **Case** $Z \mathrel{\sim\doteq} X.$
> > > > >
> > > > > 49 The first component of $W$ is not $X$ [equality, from 24 and the case 48].
> > > > >
> > > > > 50 $\mathrm{lookup}(X, W :: \sigma) \doteq \mathrm{lookup}(X, \sigma)$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 51 The first component of $(Z, D(Y))$ is not $X$ [equality, from 25 and the case 48].
> > > > >
> > > > > 52 $\mathrm{lookup}(X, (Z, D(Y)) :: \sigma^D) \doteq \mathrm{lookup}(X, \sigma^D)$ [definition of $\mathrm{lookup},$ from above].
> > > > >
> > > > > 53 $\mathrm{lookup}(X, (W :: \sigma)^D) \doteq \mathrm{lookup}(X, \sigma^D)$ [equality, from 23 and 52].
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
> 59 $H(\sigma) \Rightarrow H(W :: \sigma)$ [by $\Rightarrow$ introduction, which ends 18].

60 $\bigwedge W\ \bigwedge \sigma\ (H(\sigma) \Rightarrow H(W :: \sigma))$ [by $\bigwedge$ introduction, which ends 17].

61 $\bigwedge \sigma\ H(\sigma)$ [C2, from 15 and 60].

62 This holds for every $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Approach.* Induction on $L$ with C2. Both sides begin with $D(X)$ and go on with the same tuple.

*Proof of part 7.* Let $M$ be any tuple. By C2, where $H(L)$ is: $\bar D(L \frown M) \doteq \bar D(L) \frown \bar D(M).$

1 *Base.*

2 $\bar D(\varepsilon \frown M) \doteq \bar D(M)$ [definition of $L \frown M$].

3 $\bar D(\varepsilon) \frown \bar D(M) \doteq \bar D(M)$ [definition of $\bar D$ and of $L \frown M$].

4 $H(\varepsilon)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** $X$ and any tuple $L.$
>
> > 7 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 8 $\bar D((X :: L) \frown M) \doteq D(X) :: \bar D(L \frown M)$ [definition of $L \frown M$ and of $\bar D$].
> >
> > 9 $\bar D(X :: L) \frown \bar D(M) \doteq D(X) :: (\bar D(L) \frown \bar D(M))$ [definition of $\bar D$ and of $L \frown M$].
> >
> > 10 $H(X :: L)$ [equality, from 8, 9 and the supposition 7].
>
> 11 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].

12 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 6].

13 $\bigwedge L\ H(L)$ [C2, from 4 and 12].

14 This holds for every tuple $M$ [by $\bigwedge$ introduction, which ends the scope of $M$]. ∎

*Approach.* Induction on $L$ with C2. The split goes past the components of $L$ one by one.

*Proof of part 8.* Let $Y$ be anything and $M$ any tuple. By C2, where $H(L)$ is: $\mathrm{split}(L, L \frown (Y :: M)) \doteq (Y, L \frown M).$

1 *Base.*

2 $\varepsilon \frown (Y :: M) \doteq Y :: M \curlywedge \varepsilon \frown M \doteq M$ [definition of $L \frown M$].

3 $\mathrm{split}(\varepsilon, Y :: M) \doteq (Y, M)$ [definition of $\mathrm{split}$].

4 $H(\varepsilon)$ [by $\curlywedge$ elimination on 2, then equality, from 3].

5 *Step.*

> 6 **Any** $X$ and any tuple $L.$
>
> > 7 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 8 $(X :: L) \frown (Y :: M) \doteq X :: (L \frown (Y :: M))$ [definition of $L \frown M$].
> >
> > 9 $\mathrm{split}(X :: L, X :: (L \frown (Y :: M))) \doteq (Y, X :: (L \frown M))$ [definition of $\mathrm{split},$ from the supposition 7].
> >
> > 10 $(X :: L) \frown M \doteq X :: (L \frown M)$ [definition of $L \frown M$].
> >
> > 11 $H(X :: L)$ [equality, from 8, 9 and 10].
>
> 12 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 7].

13 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 6].

14 $\bigwedge L\ H(L)$ [C2, from 4 and 13].

15 This holds for every $Y$ and every tuple $M$ [by $\bigwedge$ introduction, which ends the scope of $Y$ and $M$]. ∎

*Approach.* As for part 8, but for all $M,$ $Y$ and $N$ at once, because the split goes on with other tuples.

*Proof of part 9.* By C2, where $H(L)$ is: $\bigwedge M\ \bigwedge Y\ \bigwedge N\ (\mathrm{split}(L, M) \doteq (Y, N) \Rightarrow \mathrm{split}(L, \bar D(M)) \doteq (D(Y), \bar D(N))).$

1 *Base.*

> 2 **Any** $Y$ and any tuples $M$ and $N.$
>
> > 3 **Suppose** $\mathrm{split}(\varepsilon, M) \doteq (Y, N).$
> >
> > 4 $M \doteq \varepsilon \curlyvee \bigvee W\ \bigvee M'\ M \doteq W :: M'$ [C3].
> >
> > > 5 **Case** $M \doteq \varepsilon.$
> > >
> > > 6 $\mathrm{split}(\varepsilon, M) \doteq 0$ [definition of $\mathrm{split},$ from the case 5].
> > >
> > > 7 $(Y, N) \doteq 0$ [equality, from the supposition 3 and 6].
> > >
> > > 8 $(Y, N) \mathrel{\sim\doteq} 0$ [C5, part 3].
> > >
> > > 9 $\sharp$ [by $\Rightarrow$ elimination, from 8 and 7].
> > >
> > > 10 $\mathrm{split}(\varepsilon, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\sharp$ elimination, from above].
> >
> > > 11 **Case** $\bigvee W\ \bigvee M'\ M \doteq W :: M'.$
> > >
> > > > 12 **Some** $W$ and $M'$ such that $M \doteq W :: M'.$
> > > >
> > > > 13 $\mathrm{split}(\varepsilon, M) \doteq (W, M')$ [definition of $\mathrm{split},$ from the choice in 12].
> > > >
> > > > 14 $(W, M') \doteq (Y, N)$ [equality, from the supposition 3 and 13].
> > > >
> > > > 15 $W \doteq Y \curlywedge M' \doteq N$ [C4, part 2, from above].
> > > >
> > > > 16 $\bar D(M) \doteq D(W) :: \bar D(M')$ [definition of $\bar D,$ from the choice in 12].
> > > >
> > > > 17 $\mathrm{split}(\varepsilon, \bar D(M)) \doteq (D(W), \bar D(M'))$ [definition of $\mathrm{split},$ from above].
> > > >
> > > > 18 $\mathrm{split}(\varepsilon, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\curlywedge$ elimination on 15, then equality, from 17].
> > >
> > > 19 $\mathrm{split}(\varepsilon, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $W$ and $M'$ are not free in this statement].
> >
> > 20 $\mathrm{split}(\varepsilon, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\curlyvee$ elimination on 4, which ends 5 and 11].
>
> 21 $\mathrm{split}(\varepsilon, M) \doteq (Y, N) \Rightarrow \mathrm{split}(\varepsilon, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\Rightarrow$ introduction, which ends 3].

22 $H(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

23 *Step.*

> 24 **Any** $X$ and any tuple $L.$
>
> > 25 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 26 **Any** $Y$ and any tuples $M$ and $N.$
> > >
> > > > 27 **Suppose** $\mathrm{split}(X :: L, M) \doteq (Y, N).$
> > > >
> > > > 28 $(Y, N) \mathrel{\sim\doteq} 0$ [C5, part 3].
> > > >
> > > > 29 $\mathrm{split}(X :: L, M) \doteq 0 \curlyvee \bigvee W\ (M' \curlywedge Y' \curlywedge N' \curlywedge M \doteq W :: M' \curlywedge \mathrm{split}(L, M') \doteq (Y', N') \curlywedge \mathrm{split}(X :: L, M) \doteq (Y', W :: N'))$ [definition of $\mathrm{split}$].
> > > >
> > > > > 30 **Case** $\mathrm{split}(X :: L, M) \doteq 0.$
> > > > >
> > > > > 31 $(Y, N) \doteq 0$ [equality, from the supposition 27 and the case 30].
> > > > >
> > > > > 32 $\sharp$ [by $\Rightarrow$ elimination, from 28 and 31].
> > > > >
> > > > > 33 $\mathrm{split}(X :: L, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\sharp$ elimination, from above].
> > > >
> > > > > 34 **Case** $\bigvee W\ (M' \curlywedge Y' \curlywedge N' \curlywedge M \doteq W :: M' \curlywedge \mathrm{split}(L, M') \doteq (Y', N') \curlywedge \mathrm{split}(X :: L, M) \doteq (Y', W :: N')).$
> > > > >
> > > > > > 35 **Some** $W,$ $M',$ $Y'$ and $N'$ such that $M \doteq W :: M' \curlywedge \mathrm{split}(L, M') \doteq (Y', N') \curlywedge \mathrm{split}(X :: L, M) \doteq (Y', W :: N').$
> > > > > >
> > > > > > 36 $(Y', W :: N') \doteq (Y, N)$ [by $\curlywedge$ elimination on the choice in 35, then equality, from the supposition 27].
> > > > > >
> > > > > > 37 $Y' \doteq Y \curlywedge W :: N' \doteq N$ [C4, part 2, from above].
> > > > > >
> > > > > > 38 $\mathrm{split}(L, M') \doteq (Y', N') \Rightarrow \mathrm{split}(L, \bar D(M')) \doteq (D(Y'), \bar D(N'))$ [by $\bigwedge$ elimination, three times, from the supposition 25].
> > > > > >
> > > > > > 39 $\mathrm{split}(L, \bar D(M')) \doteq (D(Y'), \bar D(N'))$ [by $\curlywedge$ elimination on the choice in 35, then $\Rightarrow$ elimination, from above].
> > > > > >
> > > > > > 40 $\bar D(M) \doteq D(W) :: \bar D(M')$ [by $\curlywedge$ elimination on the choice in 35, then definition of $\bar D$].
> > > > > >
> > > > > > 41 $\mathrm{split}(X :: L, \bar D(M)) \doteq (D(Y'), D(W) :: \bar D(N'))$ [definition of $\mathrm{split},$ from 39 and 40].
> > > > > >
> > > > > > 42 $\bar D(W :: N') \doteq D(W) :: \bar D(N')$ [definition of $\bar D$].
> > > > > >
> > > > > > 43 $\mathrm{split}(X :: L, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\curlywedge$ elimination on 37, then equality, from 41 and 42].
> > > > >
> > > > > 44 $\mathrm{split}(X :: L, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\bigvee$ elimination on the case 34, four times, which ends 35. The letters $W,$ $M',$ $Y'$ and $N'$ are not free in this statement].
> > > >
> > > > 45 $\mathrm{split}(X :: L, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\curlyvee$ elimination on 29, which ends 30 and 34].
> > >
> > > 46 $\mathrm{split}(X :: L, M) \doteq (Y, N) \Rightarrow \mathrm{split}(X :: L, \bar D(M)) \doteq (D(Y), \bar D(N))$ [by $\Rightarrow$ introduction, which ends 27].
> >
> > 47 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 26].
>
> 48 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 25].

49 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 24].

50 $\bigwedge L\ H(L)$ [C2, from 22 and 49]. ∎

#### 1.1.5.4 Where several recursive calls are needed

C13 allows only one value $D(k, Z),$ and C21 only one value $D(X, Z)$ and one value $D(L, Z').$ This is enough for most
definitions by recursion in this section. There are two exceptions:

- *Of the kind* $K$ (§1.1.6.1). A list of $K$ is a tuple whose components are all of the kind $K.$ So to find out whether a tuple is a list of $K,$ it is asked for *each* of its components whether it is of the kind $K.$
- *The value of a function* (§1.1.8.6). One of its *defining equations* (Definition 1.3) can contain any number of *recursive calls* (§1.1.8.4), as in the following example:

$$F(0, j) = j \qquad\qquad F(k\texttt{+1}, j) = \mathrm{sum}(F(k, j), F(k, j\texttt{+1}))$$

In both cases, the second arguments of all the values that are needed are known before any of these values is known. For a
function, this is so because a recursive call cannot stand inside another one (§1.1.8.4, condition 2). We call these
second arguments the ***questions***. For the example, with $j$ for $Y,$ they are $j$ and $j\texttt{+1}.$

**Idea.** The questions form a tuple. Instead of $D(k, Y)$ for one $Y,$ we define a table for a whole tuple $L$ of second
arguments. It contains the pair $(Y, D(k, Y))$ for each component $Y$ of $L.$ The table for $k\texttt{+1}$ and $L$ needs only
*one* table for $k,$ namely the one for the questions of all components of $L,$ joined into one tuple. So C13 is enough
to define the tables. For tuples, C21 is enough in the same way.

For everything that is not a tuple, the mappings defined for this have the value $0,$ which is never used.

#### 1.1.5.5 Tables and questions

**Notation for §1.1.5.5.** $D$ stands for any mapping, and $E(Z)$ for the pair $(Z, D(Z)).$

**Tables.** $\bar E(L)$ (C26) is the tuple of the pairs $E(Z)$ for the components $Z$ of $L.$ It is called the ***table*** of
$D$ for $L.$

**C28 (tables and questions).**

1. *Every value can be looked up in the table:* $Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z)).$
2. *The joined tuple contains the questions of every component.* Let $Q$ be a mapping, and let $Q(Y)$ be a tuple for every $Y.$ Let $Q^+(L)$ be defined by C21: $Q^+(\varepsilon) \doteq \varepsilon,$ and $Q^+(Y :: L) \doteq Q(Y) \frown Q^+(L).$ Then $Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L).$

*Approach.* Induction on $L$ with C2. The table for $X :: L$ begins with the pair for $X.$ If $Z$ is $X,$ then $\mathrm{lookup}$
gives this pair. If not, then $Z \in L,$ and $\mathrm{lookup}$ goes on with the table for $L.$

*Proof of part 1.* By C2, where $H(L)$ is: $\bigwedge Z\ (Z \in L \Rightarrow \mathrm{lookup}(Z, \bar E(L)) \doteq (Z, D(Z))).$

1 *Base.*

> 2 **Any** $Z.$
>
> > 3 **Suppose** $Z \in \varepsilon.$
> >
> > 4 $\sim\negthinspace (Z \in \varepsilon)$ [T5, part 1].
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
> > > > 15 $X \doteq Z \curlyvee X \mathrel{\sim\doteq} Z$ [C6].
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
> > > > > 21 $Z \doteq X \curlyvee Z \in L$ [T5, part 2, from left to right, from the supposition 13].
> > > > >
> > > > > > 22 **Case** $Z \doteq X.$
> > > > > >
> > > > > > 23 $Z \mathrel{\sim\doteq} X$ [C5, part 1, from the case 19].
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

37 $\bigwedge L\ H(L)$ [C2, from 8 and 36]. ∎

*Approach.* Induction on $L$ with C2. $Q^+(X :: L)$ is $Q(X)$ and $Q^+(L),$ joined. If $Y$ is $X,$ then $Z$ is in the first of these
tuples. If $Y \in L,$ then $Z$ is in the second one, by the induction hypothesis.

*Proof of part 2.* By C2, where $H(L)$ is: $\bigwedge Y\ \bigwedge Z\ (Y \in L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(L)).$

1 *Base.*

> 2 **Any** $Y$ and $Z.$
>
> > 3 **Suppose** $Y \in \varepsilon \curlywedge Z \in Q(Y).$
> >
> > 4 $\sim\negthinspace (Y \in \varepsilon)$ [T5, part 1].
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
> > > > 14 $Y \doteq X \curlyvee Y \in L$ [by $\curlywedge$ elimination on the supposition 13, then T5, part 2, from left to right].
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
> > > > 24 $Z \in Q(X) \frown Q^+(L)$ [C27, part 1, from right to left, from above].
> > > >
> > > > 25 $Z \in Q^+(X :: L)$ [definition of $Q^+,$ from above].
> > >
> > > 26 $Y \in X :: L \curlywedge Z \in Q(Y) \Rightarrow Z \in Q^+(X :: L)$ [by $\Rightarrow$ introduction, which ends 13].
> >
> > 27 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 12].
>
> 28 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].

29 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 10].

30 $\bigwedge L\ H(L)$ [C2, from 8 and 29]. ∎

#### 1.1.5.6 Recursion with several calls

**C29 (recursion with several calls: all values that are asked for may be used).**

1. *Numbers.* Let $A_0,$ $R$ and $Q$ be mappings, with the values $A_0(Y),$ $R(k, Y, \tau)$ and $Q(k, Y),$ and let $Q(k, Y)$ be a tuple for all $k$ and $Y.$ Then $D(k, Y)$ can be defined for every number $k$ and every $Y$ so that $D(0, Y) \doteq A_0(Y),$ and $D(k\texttt{+1}, Y) \doteq R(k, Y, \bar E_k(Q(k, Y))).$ Here, $E_k(Z)$ is the pair $(Z, D(k, Z)).$
2. *Numbers, signs and tuples.* Let $A,$ $R,$ $Q_1$ and $Q_2$ be mappings, with the values $A(W, Y),$ $R(X, L, Y, \sigma, \tau),$ $Q_1(X, L, Y)$ and $Q_2(X, L, Y),$ and let $Q_1(X, L, Y)$ and $Q_2(X, L, Y)$ be tuples for all $X,$ $L$ and $Y.$ Then $D(W, Y)$ can be defined for all $W$ and $Y$ so that $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y),$ and $D(X :: L, Y) \doteq R(X, L, Y, \bar E_X(Q_1(X, L, Y)), \bar E_L(Q_2(X, L, Y))).$ Here, $E_W(Z)$ is the pair $(Z, D(W, Z)).$

So for $k\texttt{+1}$ and $Y,$ the table of the values $D(k, Z)$ for all questions $Z$ may be used. For $X :: L$ and $Y,$ there are
two tables: one contains the values $D(X, Z)$ for the questions $Z$ in $Q_1(X, L, Y),$ and the other one the values $D(L, Z)$ for
those in $Q_2(X, L, Y).$ By C28, part 1, each of these values can be looked up.

*Definitions for part 1.* $L$ stands for the tuples of second arguments. The tables $J(k, L)$ are defined by C13,
with $L$ as the second argument:

- $A'(Y) \doteq (Y, A_0(Y)).$ $J(0, L) \doteq \bar A'(L).$
- $Q^+(k, L)$ is defined as in C28, part 2, with $Q(k, Y)$ for $Q(Y).$
- For every tuple $\tau,$ $M_\tau(Z) \doteq \mathrm{lookup}(Z, \tau),$ and $G_{k, \tau}(Y) \doteq (Y, R(k, Y, \bar M_\tau(Q(k, Y)))).$
- $J(k\texttt{+1}, L) \doteq \bar G_{k, \tau}(L),$ where $\tau$ is $J(k, Q^+(k, L)).$

For the only component $Y$ of the tuple $(Y),$ the table $J(k, (Y))$ has one pair. $D(k, Y)$ is the second component of this
pair, that is, of the first component of $J(k, (Y)).$ Finally, $G_k(Y) \doteq (Y, R(k, Y, \bar E_k(Q(k, Y)))).$ So the
equation that has to be proved for $k\texttt{+1}$ says that $E_{k\texttt{+1}}(Y) \doteq G_k(Y).$

*Approach.* Induction on $k$ with N2. We prove that $J(k, L)$ is the table of the values $D(k, Y)$ for all components $Y$ of
$L.$ For $k\texttt{+1},$ the table $\tau$ contains the values for $k$ and all questions (C28), so the pairs of $J(k\texttt{+1}, L)$ are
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
> 14 $\bar A'(L) \doteq \bar E_0(L)$ [C26, part 1, from above].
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
> > > > > 27 $Z \in Q^+(k, L)$ [C28, part 2, from above].
> > > > >
> > > > > 28 $\mathrm{lookup}(Z, \bar E_k(Q^+(k, L))) \doteq (Z, D(k, Z))$ [C28, part 1, from above].
> > > > >
> > > > > 29 $\mathrm{lookup}(Z, \tau) \doteq (Z, D(k, Z))$ [equality, from 28 and 23].
> > > > >
> > > > > 30 $M_\tau(Z) \doteq E_k(Z)$ [definition of $M_\tau$ and of $E_k,$ from above].
> > > >
> > > > 31 $M_\tau(Z) \doteq E_k(Z)$ for every component $Z$ of $Q(k, Y)$ [by $\bigwedge$ introduction, which ends 25].
> > > >
> > > > 32 $\bar M_\tau(Q(k, Y)) \doteq \bar E_k(Q(k, Y))$ [C26, part 1, from above].
> > > >
> > > > 33 $(Y, R(k, Y, \bar M_\tau(Q(k, Y)))) \doteq (Y, R(k, Y, \bar E_k(Q(k, Y))))$ [equality, from above].
> > > >
> > > > 34 $G_{k, \tau}(Y) \doteq G_k(Y)$ [definition of $G_{k, \tau}$ and of $G_k,$ from above].
> > >
> > > 35 $G_{k, \tau}(Y) \doteq G_k(Y)$ for every component $Y$ of $L$ [by $\bigwedge$ introduction, which ends 24].
> > >
> > > 36 $\bar G_{k, \tau}(L) \doteq \bar G_k(L)$ [C26, part 1, from above].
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
> > > 53 $\bar G_k(L) \doteq \bar E_{k\texttt{+1}}(L)$ [C26, part 1, from above].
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

*Definitions for part 2.* $N$ stands for the tuples of second arguments. The tables $J(W, N)$ are defined by C21, with $N$
as the second argument:

- $B_W(Y) \doteq (Y, A(W, Y)).$ If $W$ is *simple*, then $J(W, N) \doteq \bar B_W(N).$
- $Q_1^+(X, L, N)$ and $Q_2^+(X, L, N)$ are defined as in C28, part 2, with $Q_1(X, L, Y)$ and $Q_2(X, L, Y)$ for $Q(Y).$
- For all tuples $\sigma$ and $\tau,$ $M_\sigma$ and $M_\tau$ are as in part 1, and $G_{\sigma, \tau}(Y) \doteq (Y, R(X, L, Y, \bar M_\sigma(Q_1(X, L, Y)), \bar M_\tau(Q_2(X, L, Y)))).$ It also depends on $X$ and $L.$
- $J(X :: L, N) \doteq \bar G_{\sigma, \tau}(N),$ where $\sigma$ is $J(X, Q_1^+(X, L, N)),$ and $\tau \doteq J(L, Q_2^+(X, L, N)).$

$D(W, Y)$ is the second component of the first component of $J(W, (Y)).$ Finally, $V_Y$ stands for
$R(X, L, Y, \bar E_X(Q_1(X, L, Y)), \bar E_L(Q_2(X, L, Y))),$ and $G(Y) \doteq (Y, V_Y).$ Both also depend on $X$ and $L.$

*Approach.* As for part 1, by induction on $W$ with C14. New is that the table for $X :: L$ uses two tables, $\sigma$ with values
for $X,$ and $\tau$ with values for $L.$

*Proof of part 2.* $H(W)$ stands for: $\bigwedge N\ J(W, N) \doteq \bar E_W(N).$

1 *Simple things.*

> 2 **Any** $W.$
>
> > 3 **Suppose** $\mathrm{Simple}(W).$
> >
> > > 4 **Any** $Y.$
> > >
> > > 5 $J(W, (Y)) \doteq \bar B_W((Y))$ [definition of $J,$ from the supposition 3].
> > >
> > > 6 $\bar B_W((Y)) \doteq ((Y, A(W, Y)))$ [definition of $\bar B_W$ and of $B_W$].
> > >
> > > 7 $J(W, (Y)) \doteq ((Y, A(W, Y)))$ [equality, from 5 and 6].
> > >
> > > 8 $D(W, Y) \doteq A(W, Y)$ [definition of $D,$ from above].
> >
> > 9 $\bigwedge Y\ D(W, Y) \doteq A(W, Y)$ [by $\bigwedge$ introduction, which ends 4].
> >
> > > 10 **Any** tuple $N.$
> > >
> > > > 11 **Any** component $Y$ of $N.$
> > > >
> > > > 12 $D(W, Y) \doteq A(W, Y)$ [by $\bigwedge$ elimination, from 9].
> > > >
> > > > 13 $B_W(Y) \doteq E_W(Y)$ [definition of $B_W$ and of $E_W,$ from above].
> > >
> > > 14 $B_W(Y) \doteq E_W(Y)$ for every component $Y$ of $N$ [by $\bigwedge$ introduction, which ends 11].
> > >
> > > 15 $\bar B_W(N) \doteq \bar E_W(N)$ [C26, part 1, from above].
> > >
> > > 16 $J(W, N) \doteq \bar B_W(N)$ [definition of $J,$ from the supposition 3].
> > >
> > > 17 $J(W, N) \doteq \bar E_W(N)$ [equality, from 16 and 15].
> >
> > 18 $H(W)$ [by $\bigwedge$ introduction, which ends 10].
> >
> > 19 $\bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W)$ [by $\curlywedge$ introduction, from 9 and 18].
>
> 20 $\mathrm{Simple}(W) \Rightarrow \bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W)$ [by $\Rightarrow$ introduction, which ends 3].

21 $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow \bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W))$ [by $\bigwedge$ introduction, which ends 2].

22 *From* $X$ *and* $L$ *to* $X :: L.$

> 23 **Any** $X$ and any tuple $L.$
>
> > 24 **Suppose** $H(X) \curlywedge H(L).$
> >
> > 25 *The tables for* $X :: L.$
> >
> > > 26 **Any** tuple $N.$ $\sigma$ stands for $J(X, Q_1^+(X, L, N)),$ and $\tau$ for $J(L, Q_2^+(X, L, N)).$
> > >
> > > 27 $\sigma \doteq \bar E_X(Q_1^+(X, L, N))$ [by $\curlywedge$ elimination on the supposition 24, then $\bigwedge$ elimination, with $Q_1^+(X, L, N)$ for $N$].
> > >
> > > 28 $\tau \doteq \bar E_L(Q_2^+(X, L, N))$ [by $\curlywedge$ elimination on the supposition 24, then $\bigwedge$ elimination, with $Q_2^+(X, L, N)$ for $N$].
> > >
> > > > 29 **Any** component $Y$ of $N.$
> > > >
> > > > > 30 **Any** component $Z$ of $Q_1(X, L, Y).$
> > > > >
> > > > > 31 $Y \in N \curlywedge Z \in Q_1(X, L, Y)$ [by $\curlywedge$ introduction, from 29 and 30].
> > > > >
> > > > > 32 $Z \in Q_1^+(X, L, N)$ [C28, part 2, from above].
> > > > >
> > > > > 33 $\mathrm{lookup}(Z, \bar E_X(Q_1^+(X, L, N))) \doteq (Z, D(X, Z))$ [C28, part 1, from above].
> > > > >
> > > > > 34 $\mathrm{lookup}(Z, \sigma) \doteq (Z, D(X, Z))$ [equality, from 33 and 27].
> > > > >
> > > > > 35 $M_\sigma(Z) \doteq E_X(Z)$ [definition of $M_\sigma$ and of $E_X,$ from above].
> > > >
> > > > 36 $M_\sigma(Z) \doteq E_X(Z)$ for every component $Z$ of $Q_1(X, L, Y)$ [by $\bigwedge$ introduction, which ends 30].
> > > >
> > > > 37 $\bar M_\sigma(Q_1(X, L, Y)) \doteq \bar E_X(Q_1(X, L, Y))$ [C26, part 1, from above].
> > > >
> > > > > 38 **Any** component $Z$ of $Q_2(X, L, Y).$
> > > > >
> > > > > 39 $Y \in N \curlywedge Z \in Q_2(X, L, Y)$ [by $\curlywedge$ introduction, from 29 and 38].
> > > > >
> > > > > 40 $Z \in Q_2^+(X, L, N)$ [C28, part 2, from above].
> > > > >
> > > > > 41 $\mathrm{lookup}(Z, \bar E_L(Q_2^+(X, L, N))) \doteq (Z, D(L, Z))$ [C28, part 1, from above].
> > > > >
> > > > > 42 $\mathrm{lookup}(Z, \tau) \doteq (Z, D(L, Z))$ [equality, from 41 and 28].
> > > > >
> > > > > 43 $M_\tau(Z) \doteq E_L(Z)$ [definition of $M_\tau$ and of $E_L,$ from above].
> > > >
> > > > 44 $M_\tau(Z) \doteq E_L(Z)$ for every component $Z$ of $Q_2(X, L, Y)$ [by $\bigwedge$ introduction, which ends 38].
> > > >
> > > > 45 $\bar M_\tau(Q_2(X, L, Y)) \doteq \bar E_L(Q_2(X, L, Y))$ [C26, part 1, from above].
> > > >
> > > > 46 $(Y, R(X, L, Y, \bar M_\sigma(Q_1(X, L, Y)), \bar M_\tau(Q_2(X, L, Y)))) \doteq (Y, V_Y)$ [equality, from 37 and 45].
> > > >
> > > > 47 $G_{\sigma, \tau}(Y) \doteq G(Y)$ [definition of $G_{\sigma, \tau}$ and of $G,$ from above].
> > >
> > > 48 $G_{\sigma, \tau}(Y) \doteq G(Y)$ for every component $Y$ of $N$ [by $\bigwedge$ introduction, which ends 29].
> > >
> > > 49 $\bar G_{\sigma, \tau}(N) \doteq \bar G(N)$ [C26, part 1, from above].
> > >
> > > 50 $J(X :: L, N) \doteq \bar G_{\sigma, \tau}(N)$ [definition of $J$].
> > >
> > > 51 $J(X :: L, N) \doteq \bar G(N)$ [equality, from 50 and 49].
> >
> > 52 $\bigwedge N\ J(X :: L, N) \doteq \bar G(N)$ [by $\bigwedge$ introduction, which ends 26].
> >
> > 53 *The equation for* $X :: L.$
> >
> > > 54 **Any** $Y.$
> > >
> > > 55 $J(X :: L, (Y)) \doteq \bar G((Y))$ [by $\bigwedge$ elimination, with $(Y)$ for $N,$ from 52].
> > >
> > > 56 $\bar G((Y)) \doteq ((Y, V_Y))$ [definition of $\bar G$ and of $G$].
> > >
> > > 57 $J(X :: L, (Y)) \doteq ((Y, V_Y))$ [equality, from 55 and 56].
> > >
> > > 58 $D(X :: L, Y) \doteq V_Y$ [definition of $D,$ from above].
> >
> > 59 $\bigwedge Y\ D(X :: L, Y) \doteq V_Y$ [by $\bigwedge$ introduction, which ends 54].
> >
> > 60 *The statement* $H(X :: L).$
> >
> > > 61 **Any** tuple $N.$
> > >
> > > > 62 **Any** component $Y$ of $N.$
> > > >
> > > > 63 $D(X :: L, Y) \doteq V_Y$ [by $\bigwedge$ elimination, from 59].
> > > >
> > > > 64 $G(Y) \doteq E_{X :: L}(Y)$ [definition of $G$ and of $E_{X :: L},$ from above].
> > >
> > > 65 $G(Y) \doteq E_{X :: L}(Y)$ for every component $Y$ of $N$ [by $\bigwedge$ introduction, which ends 62].
> > >
> > > 66 $\bar G(N) \doteq \bar E_{X :: L}(N)$ [C26, part 1, from above].
> > >
> > > 67 $J(X :: L, N) \doteq \bar G(N)$ [by $\bigwedge$ elimination, from 52].
> > >
> > > 68 $J(X :: L, N) \doteq \bar E_{X :: L}(N)$ [equality, from 67 and 66].
> >
> > 69 $H(X :: L)$ [by $\bigwedge$ introduction, which ends 61].
> >
> > 70 $\bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L)$ [by $\curlywedge$ introduction, from 59 and 69].
>
> 71 $H(X) \curlywedge H(L) \Rightarrow \bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L)$ [by $\Rightarrow$ introduction, which ends 24].

72 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow \bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L))$ [by $\bigwedge$ introduction, which ends 23].

73 *The induction.*

> 74 **Any** $W.$
>
> > 75 **Suppose** $\mathrm{Simple}(W).$
> >
> > 76 $\mathrm{Simple}(W) \Rightarrow \bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W)$ [by $\bigwedge$ elimination, from 21].
> >
> > 77 $\bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W)$ [by $\Rightarrow$ elimination, from 76 and the supposition 75].
> >
> > 78 $H(W)$ [by $\curlywedge$ elimination, from above].
>
> 79 $\mathrm{Simple}(W) \Rightarrow H(W)$ [by $\Rightarrow$ introduction, which ends 75].

80 $\bigwedge W\ (\mathrm{Simple}(W) \Rightarrow H(W))$ [by $\bigwedge$ introduction, which ends 74].

> 81 **Any** $X$ and any tuple $L.$
>
> > 82 **Suppose** $H(X) \curlywedge H(L).$
> >
> > 83 $H(X) \curlywedge H(L) \Rightarrow \bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L)$ [by $\bigwedge$ elimination, from 72].
> >
> > 84 $\bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L)$ [by $\Rightarrow$ elimination, from 83 and the supposition 82].
> >
> > 85 $H(X :: L)$ [by $\curlywedge$ elimination, from above].
>
> 86 $H(X) \curlywedge H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 82].

87 $\bigwedge X\ \bigwedge L\ (H(X) \curlywedge H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 81].

88 $\bigwedge W\ H(W)$ [C14, from 80 and 87].

89 *The two equations.*

> 90 **Any** $W$ and $Y.$
>
> > 91 **Suppose** $\mathrm{Simple}(W).$
> >
> > 92 $\mathrm{Simple}(W) \Rightarrow \bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W)$ [by $\bigwedge$ elimination, from 21].
> >
> > 93 $\bigwedge Y\ D(W, Y) \doteq A(W, Y) \curlywedge H(W)$ [by $\Rightarrow$ elimination, from 92 and the supposition 91].
> >
> > 94 $D(W, Y) \doteq A(W, Y)$ [by $\curlywedge$ elimination on 93, then $\bigwedge$ elimination].
>
> 95 $\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y)$ [by $\Rightarrow$ introduction, which ends 91].

96 $\bigwedge W\ \bigwedge Y\ (\mathrm{Simple}(W) \Rightarrow D(W, Y) \doteq A(W, Y))$ [by $\bigwedge$ introduction, which ends 90].

> 97 **Any** $X,$ any tuple $L$ and any $Y.$
>
> 98 $H(X)$ [by $\bigwedge$ elimination, from 88].
>
> 99 $H(L)$ [by $\bigwedge$ elimination, from 88].
>
> 100 $H(X) \curlywedge H(L)$ [by $\curlywedge$ introduction, from 98 and 99].
>
> 101 $H(X) \curlywedge H(L) \Rightarrow \bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L)$ [by $\bigwedge$ elimination, from 72].
>
> 102 $\bigwedge Y\ D(X :: L, Y) \doteq V_Y \curlywedge H(X :: L)$ [by $\Rightarrow$ elimination, from 101 and 100].
>
> 103 $D(X :: L, Y) \doteq V_Y$ [by $\curlywedge$ elimination on 102, then $\bigwedge$ elimination].

104 $\bigwedge X\ \bigwedge L\ \bigwedge Y\ D(X :: L, Y) \doteq V_Y$ [by $\bigwedge$ introduction, which ends 97]. ∎

#### 1.1.5.7 What can be determined

Only a condition for which it can be determined whether it holds can be defined by recursion (§1.1.5.1). Many
conditions are built from simpler ones. The following fact shows that it is enough if this can be determined for the
simpler ones.

**C30 (what is built from determined statements can be determined).** In parts 1 to 4, suppose that it can be
determined whether $P$ is true, and whether $Q$ is true, as far as they occur. In parts 5 and 6, suppose that for
every $X,$ it can be determined whether $P(X)$ is true. Then it can be determined whether each of the following is
true:

1. $P \curlywedge Q.$
2. $P \curlyvee Q.$
3. $P \Rightarrow Q.$
4. $\sim\negthinspace P.$
5. $P(X)$ for every component $X$ of $L.$
6. $P(X)$ for some component $X$ of $L.$

*Approach.* The four cases are gone through: $P$ or $\sim\negthinspace P,$ and $Q$ or $\sim\negthinspace Q.$

*Proof of part 1.* Suppose that $(P \curlyvee \sim\negthinspace P) \curlywedge (Q \curlyvee \sim\negthinspace Q).$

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

21 $(P \curlyvee \sim\negthinspace P) \curlywedge (Q \curlyvee \sim\negthinspace Q) \Rightarrow (P \curlywedge Q) \curlyvee \sim\negthinspace (P \curlywedge Q)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* As for part 1.

*Proof of part 2.* Suppose that $(P \curlyvee \sim\negthinspace P) \curlywedge (Q \curlyvee \sim\negthinspace Q).$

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

21 $(P \curlyvee \sim\negthinspace P) \curlywedge (Q \curlyvee \sim\negthinspace Q) \Rightarrow (P \curlyvee Q) \curlyvee \sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* As for part 1.

*Proof of part 3.* Suppose that $(P \curlyvee \sim\negthinspace P) \curlywedge (Q \curlyvee \sim\negthinspace Q).$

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

21 $(P \curlyvee \sim\negthinspace P) \curlywedge (Q \curlyvee \sim\negthinspace Q) \Rightarrow (P \Rightarrow Q) \curlyvee \sim\negthinspace (P \Rightarrow Q)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* In both of the cases $P$ and $\sim\negthinspace P,$ one of the two statements follows.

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

9 $P \curlyvee \sim\negthinspace P \Rightarrow \sim\negthinspace P \curlyvee \sim\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* Induction on $L$ with C2. C23, part 2, reduces the question for $Y :: L$ to those for $Y$ and for $L,$ and
part 1 puts them together.

*Proof of part 5.* By C2, where $H(L)$ is: it can be determined whether $P(X)$ for every component $X$ of $L.$ Suppose
that for every $X,$ it can be determined whether $P(X).$

1 *Base.*

2 $P(X)$ for every component $X$ of $\varepsilon$ [C23, part 1].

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
> > 9 $P(X)$ for every component $X$ of $Y :: L$ if and only if $P(Y),$ and $P(X)$ for every component $X$ of $L$ [C23, part 2].
> >
> > 10 $H(Y :: L)$ [equivalence, from 8 and 9].
>
> 11 $H(L) \Rightarrow H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 6].

12 $\bigwedge Y\ \bigwedge L\ (H(L) \Rightarrow H(Y :: L))$ [by $\bigwedge$ introduction, which ends 5].

13 $\bigwedge L\ H(L)$ [C2, from 3 and 12].

14 If for every $X,$ it can be determined whether $P(X),$ then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

*Approach.* As for part 5, with C23, part 4, and part 2.

*Proof of part 6.* By C2, where $H(L)$ is: it can be determined whether $P(X)$ for some component $X$ of $L.$ Suppose
that for every $X,$ it can be determined whether $P(X).$

1 *Base.*

2 It is not true that $P(X)$ for some component $X$ of $\varepsilon$ [C23, part 3].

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
> > 9 $P(X)$ for some component $X$ of $Y :: L$ if and only if $P(Y),$ or $P(X)$ for some component $X$ of $L$ [C23, part 4].
> >
> > 10 $H(Y :: L)$ [equivalence, from 8 and 9].
>
> 11 $H(L) \Rightarrow H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 6].

12 $\bigwedge Y\ \bigwedge L\ (H(L) \Rightarrow H(Y :: L))$ [by $\bigwedge$ introduction, which ends 5].

13 $\bigwedge L\ H(L)$ [C2, from 3 and 12].

14 If for every $X,$ it can be determined whether $P(X),$ then $H(L)$ for every tuple $L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

---

**The conditions that are used below.** All conditions that are defined by recursion below are built from the
following ones, in the ways of C30:

- $X$ is $Y$ [C6]; $X$ is a number, a sign, a mark, a symbol or a tuple [G1, S1].
- $M \doteq Y :: L$ for some $Y$ and $L$ for which a further condition holds. This means that $M \mathrel{\sim\doteq} \varepsilon,$ and that the condition holds for the first component of $M$ and for the rest of $M$ [C3, C4]. The first component and the rest are defined by C21: for $Y :: L,$ they are $Y$ and $L,$ and for $\varepsilon,$ they are $0.$ The forms $(Y, Z)$ and $(Y, Z, Z')$ are treated in the same way, one component after the other.
- $X$ is a function symbol that is *given* or has already been introduced. The marks that have been introduced so far can be gone through one by one.
- A condition that has already been defined by recursion. It means that a certain number is $1$ (§1.1.5.1), and whether this is so can be determined [C6].

#### 1.1.5.8 Negations

**C31 (negating a disjunction, and concluding backwards).**

1. *Not one of two means neither:* $NOT(P \curlyvee Q) \Leftrightarrow \sim\negthinspace P \curlywedge \sim\negthinspace Q.$
2. *If the conclusion is false, so is the condition:* $(P \Rightarrow Q) \curlywedge \sim\negthinspace Q \Rightarrow \sim\negthinspace P.$

*Approach.* From left to right, each of $P$ and $Q$ would give the disjunction. From right to left, each of the two
cases of the disjunction is excluded.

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
> 11 $\sim\negthinspace P \curlywedge \sim\negthinspace Q$ [by $\curlywedge$ introduction, from 6 and 10].

12 $\sim\negthinspace (P \curlyvee Q) \Rightarrow \sim\negthinspace P \curlywedge \sim\negthinspace Q$ [by $\Rightarrow$ introduction, which ends 2].

13 *From right to left.*

> 14 **Suppose** $\sim\negthinspace P \curlywedge \sim\negthinspace Q.$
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

22 $\sim\negthinspace P \curlywedge \sim\negthinspace Q \Rightarrow \sim\negthinspace (P \curlyvee Q)$ [by $\Rightarrow$ introduction, which ends 14].

23 $\sim\negthinspace (P \curlyvee Q) \Leftrightarrow \sim\negthinspace P \curlywedge \sim\negthinspace Q$ [by $\curlywedge$ introduction, from 12 and 22]. ∎

*Approach.* $P$ would give $Q,$ which is excluded.

*Proof of part 2.* Suppose that $(P \Rightarrow Q) \curlywedge \sim\negthinspace Q.$ Suppose that $P.$

1 $Q$ [by $\curlywedge$ elimination on the first supposition of the proof, then $\Rightarrow$ elimination, from the second supposition of the proof].

2 $\sharp$ [by $\curlywedge$ elimination on the first supposition of the proof, then $\Rightarrow$ elimination, from 1].

3 $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

4 $(P \Rightarrow Q) \curlywedge \sim\negthinspace Q \Rightarrow \sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof]. ∎

### 1.1.6 Kinds, objects and lists

This subsection has three parts: *Kinds and objects* (§1.1.6.1), *Lists* (§1.1.6.2), and *Facts about lists*
(§1.1.6.3).

#### 1.1.6.1 Kinds and objects

**Kinds.** The ***kinds*** are formed as follows, and there are no others:

1. The marks *number* and *symbol* are kinds.
2. If $K$ is a kind, then the pair $(\text{list}, K)$ is a kind. Its first component is the mark *list*. It is read "list of $K$".

**Of the kind** $K.$ What it means that something is ***of the kind*** $K$ is defined by recursion on $K$:

| Kind | Of this kind are |
|---|---|
| number | the numbers |
| symbol | the symbols |
| list of $K$ | the tuples whose components are all of the kind $K$ |

In the last row, it is asked for each component of a tuple whether it is of the kind $K.$ So this definition uses C29,
part 2. It is a condition (§1.1.5.1): that $X$ is of the kind $K$ means that $G(K, X) \doteq 1,$ where $G$ is defined as follows.
Which of the cases applies can be determined [C6, C30, G1, S1]:

- If $W$ is *simple*, then $G(W, X) \doteq 1$ if $W$ is the mark *number* and $X$ is a number, or if $W$ is the mark *symbol* and $X$ is a symbol. Otherwise, it is $0.$
- $G(\text{list} :: L, X) \doteq 1$ if $X$ is a tuple, and $G(L, Z) \doteq 1$ for every component $Z$ of $X.$ Otherwise, it is $0.$
- $G(Y :: L, X) \doteq G(Y, X)$ if $Y$ is not the mark *list*.

For the kind $(\text{list}, K),$ which is $\text{list} :: (K),$ the second item uses the values $G((K), Z).$ By the third item,
$G((K), Z) \doteq G(K, Z),$ because the kind $K$ is not the mark *list*. So this is what the last row of the table says.

An ***object*** is anything that is of some kind. So numbers, symbols, and certain tuples are objects.
Marks are not.

#### 1.1.6.2 Lists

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

#### 1.1.6.3 Facts about lists

**C32 (a tuple is a list if its first component has the kind and the rest is a list).** For every kind $K$:

1. $\varepsilon$ is of the kind list of $K.$
2. $X :: L\text{ is of the kind list of }K \Leftrightarrow X\text{ is of the kind }K \curlywedge L\text{ is of the kind list of }K.$

*Approach.* Directly from the definition of *list*, because $\varepsilon$ has no components.

*Proof of part 1.* Let $K$ be any kind.

1 Every component of $\varepsilon$ is of the kind $K$ [C23, part 1].

2 $\varepsilon$ is of the kind list of $K$ [definition of *of the kind*, from above].

3 This holds for every kind $K$ [by $\bigwedge$ introduction, which ends the scope of $K$]. ∎

*Approach.* By the definition of *list*, this is C23, part 2.

*Proof of part 2.* Let $K$ be any kind, $X$ anything, and $L$ any tuple.

1 $X :: L$ is of the kind list of $K$ if and only if every component of $X :: L$ is of the kind $K$ [definition of *of the kind*].

2 Every component of $X :: L$ is of the kind $K$ if and only if $X$ is of the kind $K,$ and every component of $L$ is of the kind $K$ [C23, part 2].

3 $X :: L$ is of the kind list of $K$ if and only if $X$ is of the kind $K,$ and every component of $L$ is of the kind $K$ [equivalence, from 1 and 2].

4 $X :: L\text{ is of the kind list of }K \Leftrightarrow X\text{ is of the kind }K \curlywedge L\text{ is of the kind list of }K$ [definition of *of the kind*, from above].

5 This holds for all $K,$ $X$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $K,$ $X$ and $L$]. ∎

---

In C33 to C35, $p$ stands for objects of the kind $K,$ and $s$ and $t$ for lists of $K.$

**C33 (every list is empty or has a first element).** For every list $t$ of $K,$
$t \doteq \varepsilon \curlyvee \bigvee p\ \bigvee s\ t \doteq p :: s.$

*Approach.* C3 gives the two forms. In the second one, C32 says that the two parts have the right kinds.

*Proof.* Let $K$ be any kind, and $t$ any list of $K.$

1 $t \doteq \varepsilon \curlyvee \bigvee X\ \bigvee L\ t \doteq X :: L$ [C3].

> 2 **Case** $t \doteq \varepsilon.$
>
> 3 $t \doteq \varepsilon \curlyvee \bigvee p\ \bigvee s\ t \doteq p :: s$ [by $\curlyvee$ introduction, from the case 2].

> 4 **Case** $\bigvee X\ \bigvee L\ t \doteq X :: L.$
>
> > 5 **Some** $X$ and $L$ such that $t \doteq X :: L.$
> >
> > 6 $X :: L$ is a list of $K$ [equality, from the introduction of $t$ and the choice in 5].
> >
> > 7 $X\text{ is of the kind }K \curlywedge L\text{ is a list of }K$ [C32, part 2, from left to right, from above].
> >
> > 8 $\bigvee p\ \bigvee s\ t \doteq p :: s$ [by $\curlywedge$ elimination on 7, then $\bigvee$ introduction, twice, with $X$ for $p$ and $L$ for $s,$ from the choice in 5].
> >
> > 9 $t \doteq \varepsilon \curlyvee \bigvee p\ \bigvee s\ t \doteq p :: s$ [by $\curlyvee$ introduction, from above].
>
> 10 $t \doteq \varepsilon \curlyvee \bigvee p\ \bigvee s\ t \doteq p :: s$ [by $\bigvee$ elimination on the case 4, twice, which ends 5. The letters $X$ and $L$ are not free in this statement].

11 $t \doteq \varepsilon \curlyvee \bigvee p\ \bigvee s\ t \doteq p :: s$ [by $\curlyvee$ elimination on 1, which ends 2 and 4].

12 This holds for every kind $K$ and every list $t$ of $K$ [by $\bigwedge$ introduction, which ends the scope of $K$ and $t$]. ∎

---

**C34 (induction on lists).** Suppose that $H(\varepsilon),$ and that
$\bigwedge p\ \bigwedge s\ (H(s) \Rightarrow H(p :: s)).$ Then $H(s)$ for every list $s$ of $K.$

*Approach.* C2, for the statement that $H(L)$ holds if $L$ is a list. C32 says that $L$ is a list if $X :: L$ is one.

*Proof.* Let $K$ be any kind, and let $H'(L)$ be: if $L$ is a list of $K,$ then $H(L).$ Suppose that $H(\varepsilon),$
and that for every $p$ and $s,$ if $H(s),$ then $H(p :: s).$

1 *Base.*

2 $H(\varepsilon)$ [by $\curlywedge$ elimination, from the supposition of the proof], so $H'(\varepsilon)$ [by $\Rightarrow$ introduction].

3 *Step.*

> 4 **Any** $X$ and any tuple $L.$
>
> > 5 **Suppose** $H'(L)$ (the induction hypothesis).
> >
> > > 6 **Suppose** $X :: L$ is a list of $K.$
> > >
> > > 7 $X\text{ is of the kind }K \curlywedge L\text{ is a list of }K$ [C32, part 2, from left to right, from the supposition 6].
> > >
> > > 8 $H(L)$ [by $\curlywedge$ elimination on 7, then $\Rightarrow$ elimination, from the supposition 5].
> > >
> > > 9 $H(L) \Rightarrow H(X :: L)$ [by $\curlywedge$ elimination on the supposition of the proof and on 7, then $\bigwedge$ elimination, with $X$ for $p$ and $L$ for $s$].
> > >
> > > 10 $H(X :: L)$ [by $\Rightarrow$ elimination, from 9 and 8].
> >
> > 11 $H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].
>
> 12 $H'(L) \Rightarrow H'(X :: L)$ [by $\Rightarrow$ introduction, which ends 5].

13 $\bigwedge X\ \bigwedge L\ (H'(L) \Rightarrow H'(X :: L))$ [by $\bigwedge$ introduction, which ends 4].

14 $\bigwedge L\ H'(L)$ [C2, from 2 and 13].

> 15 **Any** list $s$ of $K.$
>
> 16 $s\text{ is a list of }K \Rightarrow H(s)$ [by $\bigwedge$ elimination, from 14, because every list is a tuple].
>
> 17 $H(s)$ [by $\Rightarrow$ elimination, from 16 and 15].

18 $H(s)$ for every list $s$ of $K$ [by $\bigwedge$ introduction, which ends 15].

19 If $H(\varepsilon),$ and $\bigwedge p\ \bigwedge s\ (H(s) \Rightarrow H(p :: s)),$ then $H(s)$ for every list $s$ of $K$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

20 This holds for every kind $K$ [by $\bigwedge$ introduction, which ends the scope of $K$]. ∎

---

**C35** (**recursion on lists: the value for** $s$ **may be used for** $p :: s$). Suppose that $Z$ is a number, a sign
or a tuple, and so is $R(X, L, Y)$ for all $X,$ $Y$ and all tuples $L.$ Then $E(s)$ can be defined for every list $s$
of $K$ so that:

1. $E(\varepsilon) \doteq Z.$
2. $E(p :: s) \doteq R(p, s, E(s)).$

$E$ can also have a second argument, as in C21.

*Approach.* C21 gives a mapping for all tuples, which is $0$ for those that are not lists. For lists, it fulfills the
two equations.

*Proof.* Let $K$ be any kind, and let $Z$ be anything. Let $E$ be defined by C21: $E(\varepsilon) \doteq Z.$ $E(X :: L) \doteq R(X, L, E(L))$ if
$X :: L$ is a list of $K,$ and $0$ if it is not.

1 $E(\varepsilon) \doteq Z$ [definition of $E$].

> 2 **Any** object $p$ of the kind $K$ and any list $s$ of $K.$
>
> 3 $p :: s$ is a list of $K$ [C32, part 2, from right to left].
>
> 4 $E(p :: s) \doteq R(p, s, E(s))$ [definition of $E,$ from above].

5 $\bigwedge p\ \bigwedge s\ E(p :: s) \doteq R(p, s, E(s))$ [by $\bigwedge$ introduction, which ends 2].

6 What 1 and 5 say holds for every kind $K$ and every $Z$ [by $\bigwedge$ introduction, from 1 and 5, which ends the scope of $K$ and $Z$]. ∎

### 1.1.7 Terms and equations

This subsection has seven parts: *Letters for objects* (§1.1.7.1), *Function symbols* (§1.1.7.2), *Terms*
(§1.1.7.3), *How terms are written* (§1.1.7.4), *The value of a term* (§1.1.7.5), *Replacing letters*
(§1.1.7.6), and *Equations* (§1.1.7.7).

From here to §1.1.9, we define the language in which we make exact statements about objects. Like the language
of $\mathbf T,$ it has exact rules, but it belongs to the Description. We call it ***our formal language***. It
consists of marks and of tuples. So what is *given* about tuples also applies to it, and its definition relies on
facts such as C4 and C25. This is why these facts are proved in English, before the language is defined. Our
formal language speaks only about objects, and not about all signs and tuples. The reasons are explained in
§1.1.10.9.

#### 1.1.7.1 Letters for objects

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
be an index, there is always a letter that has not been used yet. This is proved in §1.1.9.5 [C44, part 4].

#### 1.1.7.2 Function symbols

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

#### 1.1.7.3 Terms

**Definition 1.1 (term).** The ***terms*** are the following tuples, and no others. Each has a kind:

| Term | Its kind | Condition |
|---|---|---|
| a letter for objects $(\varphi, n, K)$ | $K$ | |
| $F :: L$ | the codomain of $F$ | $F$ is a *given* or already introduced function symbol, and $L$ *fits* its domain, as defined below |

A tuple $L$ ***fits*** a domain $\Theta$ in exactly the following two cases:

1. $L$ and $\Theta$ are both $\varepsilon.$
2. $L$ is $X :: L',$ $\Theta$ is $K :: \Theta',$ $X$ is a term of the kind $K,$ and $L'$ fits $\Theta'.$

Whether a tuple is a term depends only on itself and on which of its components are terms. So this is a
definition by recursion on components [C25].

The components of $L$ are called the ***arguments*** of $F$ in the term $F :: L.$ There is one for each component of
the domain, and it has exactly the kind that the domain requires.

**C36 (a term can be read in only one way).**

1. *No term is both a letter and built with a function symbol:* If $(\varphi, n, K)$ is a letter for objects, and $F$ is a function symbol, then $(\varphi, n, K) \mathrel{\sim\doteq} F :: L.$
2. *Each term has exactly one kind.*
3. *The arguments fit the domain:* If $F :: L$ is a term, where $F$ is a function symbol, then $L$ fits the domain of $F,$ every component of $L$ is a term, and the domain of $F$ is the tuple of the kinds of the components of $L.$

By C4, the parts of a term are determined too: $\varphi,$ $n$ and $K$ in $(\varphi, n, K),$ and $F$ and $L$ in
$F :: L.$

*Approach.* Both are tuples. If they were the same, their first components would be the same, but $\varphi$ is a sign
and $F$ is a tuple.

*Proof of part 1.* Let $(\varphi, n, K)$ be any letter for objects, $F$ any function symbol, and $L$ any tuple. Suppose that $(\varphi, n, K) \doteq F :: L.$

1 $\varphi \doteq F \curlywedge (n, K) \doteq L$ [C4, part 1, from left to right, from the supposition of the proof].

2 $\varphi \doteq F$ [by $\curlywedge$ elimination, from above].

3 $\varphi$ is a sign [definition of *letter for objects*].

4 $F$ is a tuple [definition of *function symbol*].

5 $F\text{ is a tuple} \Rightarrow \sim\negthinspace (F\text{ is a sign})$ [G1].

6 $\sim\negthinspace (F\text{ is a sign})$ [by $\Rightarrow$ elimination, from 5 and 4].

7 $\varphi \mathrel{\sim\doteq} F$ [C5, part 2, where $P(X)$ is: $X$ is a sign, from 3 and 6].

8 $\sharp$ [by $\Rightarrow$ elimination, from 7 and 2].

9 $(\varphi, n, K) \mathrel{\sim\doteq} F :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

10 This holds for all $(\varphi, n, K),$ $F$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $(\varphi, n, K),$ $F$ and $L$]. ∎

*Approach.* By part 1, a term has only one of the two forms. In both of them, the kind can be read off.

*Proof of part 2.* Definition 1.1 gives each term a kind. It remains to show that there is only one. Let $X$ be any
term. Suppose that $X$ has the kinds $K$ and $K'.$

1 $X \doteq (\varphi, n, K)$ for some $\varphi$ and $n,$ or $X \doteq F :: L$ for some $F$ and $L,$ where $K$ is the codomain of $F$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.1].

2 $X \doteq (\varphi', n', K')$ for some $\varphi'$ and $n',$ or $X \doteq F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.1].

> 3 **Case** $\bigvee \varphi\ \bigvee n\ X \doteq (\varphi, n, K).$
>
> > 4 **Some** $\varphi$ and $n$ such that $X \doteq (\varphi, n, K).$
> >
> > > 5 **Case** $\bigvee \varphi'\ \bigvee n'\ X \doteq (\varphi', n', K').$
> > >
> > > > 6 **Some** $\varphi'$ and $n'$ such that $X \doteq (\varphi', n', K').$
> > > >
> > > > 7 $(\varphi, n, K) \doteq (\varphi', n', K')$ [equality, from the choice in 4 and the choice in 6].
> > > >
> > > > 8 $\varphi \doteq \varphi' \curlywedge n \doteq n' \curlywedge K \doteq K'$ [C4, part 3, from above].
> > > >
> > > > 9 $K \doteq K'$ [by $\curlywedge$ elimination, from above].
> > >
> > > 10 $K \doteq K'$ [by $\bigvee$ elimination on the case 5, twice, which ends 6. The letters $\varphi'$ and $n'$ are not free in this statement].
> >
> > > 11 **Case** $X \doteq F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'.$
> > >
> > > > 12 **Some** $F'$ and $L'$ such that $X \doteq F' :: L',$ and $K'$ is the codomain of $F'.$
> > > >
> > > > 13 $(\varphi, n, K) \doteq F' :: L'$ [by $\curlywedge$ elimination on the choice in 12, then equality, from the choice in 4].
> > > >
> > > > 14 $(\varphi, n, K) \mathrel{\sim\doteq} F' :: L'$ [part 1].
> > > >
> > > > 15 $\sharp$ [by $\Rightarrow$ elimination, from 14 and 13].
> > > >
> > > > 16 $K \doteq K'$ [by $\sharp$ elimination, from above].
> > >
> > > 17 $K \doteq K'$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $F'$ and $L'$ are not free in this statement].
> >
> > 18 $K \doteq K'$ [by $\curlyvee$ elimination on 2, which ends 5 and 11].
>
> 19 $K \doteq K'$ [by $\bigvee$ elimination on the case 3, twice, which ends 4. The letters $\varphi$ and $n$ are not free in this statement].

> 20 **Case** $X \doteq F :: L$ for some $F$ and $L,$ where $K$ is the codomain of $F.$
>
> > 21 **Some** $F$ and $L$ such that $X \doteq F :: L,$ and $K$ is the codomain of $F.$
> >
> > > 22 **Case** $\bigvee \varphi'\ \bigvee n'\ X \doteq (\varphi', n', K').$
> > >
> > > > 23 **Some** $\varphi'$ and $n'$ such that $X \doteq (\varphi', n', K').$
> > > >
> > > > 24 $(\varphi', n', K') \doteq F :: L$ [by $\curlywedge$ elimination on the choice in 21, then equality, from the choice in 23].
> > > >
> > > > 25 $(\varphi', n', K') \mathrel{\sim\doteq} F :: L$ [part 1].
> > > >
> > > > 26 $\sharp$ [by $\Rightarrow$ elimination, from 25 and 24].
> > > >
> > > > 27 $K \doteq K'$ [by $\sharp$ elimination, from above].
> > >
> > > 28 $K \doteq K'$ [by $\bigvee$ elimination on the case 22, twice, which ends 23. The letters $\varphi'$ and $n'$ are not free in this statement].
> >
> > > 29 **Case** $X \doteq F' :: L'$ for some $F'$ and $L',$ where $K'$ is the codomain of $F'.$
> > >
> > > > 30 **Some** $F'$ and $L'$ such that $X \doteq F' :: L',$ and $K'$ is the codomain of $F'.$
> > > >
> > > > 31 $F :: L \doteq F' :: L'$ [by $\curlywedge$ elimination on the choice in 21 and on the choice in 30, then equality].
> > > >
> > > > 32 $F \doteq F' \curlywedge L \doteq L'$ [C4, part 1, from left to right, from above].
> > > >
> > > > 33 The codomain of $F$ is the codomain of $F'$ [by $\curlywedge$ elimination on 32, then equality].
> > > >
> > > > 34 $K \doteq K'$ [by $\curlywedge$ elimination on the choice in 21 and on the choice in 30, then equality, from 33].
> > >
> > > 35 $K \doteq K'$ [by $\bigvee$ elimination on the case 29, twice, which ends 30. The letters $F'$ and $L'$ are not free in this statement].
> >
> > 36 $K \doteq K'$ [by $\curlyvee$ elimination on 2, which ends 22 and 29].
>
> 37 $K \doteq K'$ [by $\bigvee$ elimination on the case 20, twice, which ends 21. The letters $F$ and $L$ are not free in this statement].

38 $K \doteq K'$ [by $\curlyvee$ elimination on 1, which ends 3 and 20].

39 If $X$ has the kinds $K$ and $K',$ then $K \doteq K'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

40 This holds for every term $X$ [by $\bigwedge$ introduction, which ends the scope of $X$]. ∎

*Approach.* First, for any tuples, *fits* is shown to mean that the domain is the tuple of the kinds of the
components, by C2. Then, by part 1, a term $F :: L$ can only have been formed by the second rule of Definition 1.1.

*Proof of part 3.* By C2. $D(Z)$ is the kind of $Z$ if $Z$ is a term, and $0$ if it is not. $\bar D(L)$ is defined from
$D$ as in C26. "The assertion for $L$ and $\Theta$" means: every component of $L$ is a term, and $\Theta$ is
$\bar D(L).$ $H(\Theta)$ is: for every tuple $L,$ if $L$ fits $\Theta,$ then the assertion for $L$ and $\Theta.$

1 *Base.*

> 2 **Any** tuple $L.$
>
> > 3 **Suppose** $L$ fits $\varepsilon.$
> >
> > 4 $L \doteq \varepsilon$ [definition of *fits*, from the supposition 3].
> >
> > 5 Every component of $\varepsilon$ is a term [C23, part 1].
> >
> > 6 $\bar D(\varepsilon) \doteq \varepsilon$ [definition of $\bar D$].
> >
> > 7 Every component of $L$ is a term [equality, from 4 and 5].
> >
> > 8 $\varepsilon \doteq \bar D(L)$ [equality, from 4 and 6].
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
> > > > 17 $L \doteq X :: L'$ for some term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ [definition of *fits*, from the supposition 16].
> > > >
> > > > > 18 **Some** term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ such that $L \doteq X :: L'.$
> > > > >
> > > > > 19 The assertion for $L'$ and $\Theta$ [by $\curlywedge$ elimination on the choice in 18, then $\bigwedge$ elimination, with $L'$ for $L,$ from the supposition 14].
> > > > >
> > > > > 20 $X$ is a term, and every component of $L'$ is a term [by $\curlywedge$ elimination on the choice in 18 and on 19, then $\curlywedge$ introduction].
> > > > >
> > > > > 21 Every component of $X :: L'$ is a term [C23, part 2, from right to left, from above].
> > > > >
> > > > > 22 Every component of $L$ is a term [by $\curlywedge$ elimination on the choice in 18, then equality, from 21].
> > > > >
> > > > > 23 $\bar D(X :: L') \doteq D(X) :: \bar D(L')$ [definition of $\bar D$].
> > > > >
> > > > > 24 $D(X) \doteq K$ [by $\curlywedge$ elimination on the choice in 18, then definition of $D$].
> > > > >
> > > > > 25 $K :: \Theta \doteq \bar D(L)$ [by $\curlywedge$ elimination on the choice in 18 and on 19, then equality, from 23 and 24].
> > > > >
> > > > > 26 The assertion for $L$ and $K :: \Theta$ [by $\curlywedge$ introduction, from 22 and 25].
> > > >
> > > > 27 The assertion for $L$ and $K :: \Theta$ [by $\bigvee$ elimination on 17, twice, which ends 18. The letters $X$ and $L'$ are not free in this statement].
> > >
> > > 28 If $L$ fits $K :: \Theta,$ then the assertion for $L$ and $K :: \Theta$ [by $\Rightarrow$ introduction, which ends 16].
> >
> > 29 $H(K :: \Theta)$ [by $\bigwedge$ introduction, which ends 15].
>
> 30 $H(\Theta) \Rightarrow H(K :: \Theta)$ [by $\Rightarrow$ introduction, which ends 14].

31 $\bigwedge K\ \bigwedge \Theta\ (H(\Theta) \Rightarrow H(K :: \Theta))$ [by $\bigwedge$ introduction, which ends 13].

32 $\bigwedge \Theta\ H(\Theta)$ [C2, from 11 and 31].

> 33 **Any** function symbol $F$ and any tuple $L.$
>
> > 34 **Suppose** $F :: L$ is a term.
> >
> > 35 $F :: L$ is a letter for objects, or $F :: L \doteq F' :: L'$ for some $F'$ and $L',$ where $L'$ fits the domain of $F'$ [Definition 1.1, from the supposition 34].
> >
> > > 36 **Case** $F :: L$ is a letter for objects.
> > >
> > > 37 $\sim\negthinspace (F :: L\text{ is a letter for objects})$ [part 1].
> > >
> > > 38 $\sharp$ [by $\Rightarrow$ elimination, from 37 and the case 36].
> > >
> > > 39 $L$ fits the domain of $F$ [by $\sharp$ elimination, from above].
> >
> > > 40 **Case** $F :: L \doteq F' :: L'$ for some $F'$ and $L',$ where $L'$ fits the domain of $F'.$
> > >
> > > > 41 **Some** $F'$ and $L'$ such that $F :: L \doteq F' :: L' \curlywedge L'\text{ fits the domain of }F'.$
> > > >
> > > > 42 $F \doteq F' \curlywedge L \doteq L'$ [by $\curlywedge$ elimination on the choice in 41, then C4, part 1, from left to right].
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

#### 1.1.7.4 How terms are written

The following table shows how the terms are written:

| Term | Written |
|---|---|
| a letter for objects | as described in §1.1.7.1 |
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

#### 1.1.7.5 The value of a term

A term stands for an object as soon as it is fixed for which objects its letters
stand. This is made exact as follows.

An ***assignment*** $\alpha$ is a tuple of pairs $(k, p)$ of a letter for objects and an
object of its kind. The ***value*** $Y^\alpha$ of a term $Y$ under $\alpha$ is defined by recursion on
components [C25]:

- If $Y$ is a letter, and $(Y, p)$ is the *first pair for* $Y$ in $\alpha$ (§1.1.5.3), then $Y^\alpha \doteq p.$ If there is none, then $Y^\alpha$ is $0,$ $\lambda$ or $\varepsilon,$ depending on whether the kind of $Y$ is number, symbol, or a kind of lists.
- If $Y \doteq F :: L,$ then $Y^\alpha \doteq \hat F(L^\alpha).$ Here, $L^\alpha$ is the tuple with $Z^\alpha$ in place of each component $Z$ of $L$ [C26], and $\hat F(L^\alpha)$ is the value of $F$ for this tuple.

The *value* $\hat F(M)$ of a function symbol $F$ for a tuple $M$ of objects is found with the table in §1.1.7.2,
or with the definition of $F$ (§1.1.8.6), for every $M$ that *matches* the domain of $F.$ For any other $M,$
$\hat F(M) \doteq 0.$ This is never needed [C38, part 7]. A tuple $M$ ***matches*** a domain $\Theta$ in exactly the
following two cases:

1. $M$ and $\Theta$ are both $\varepsilon.$
2. $M$ is $p :: M',$ $\Theta$ is $K :: \Theta',$ $p$ is an object of the kind $K,$ and $M'$ matches $\Theta'.$

That $Y^\alpha$ is always defined, and is an object of the kind of $Y,$ is proved in §1.1.8.7 [C38].

**Example.** Let $\alpha$ be $((k, 2)).$ The value of $k\texttt{+1}$ under $\alpha$ is $3,$ and the value of
$k\texttt{+1} :: \varepsilon$ is the list $(3).$

#### 1.1.7.6 Replacing letters

**Letters in a term.** That a letter for objects $k$ ***stands in*** a term $Y$ is defined by recursion on
components [C25]:

- If $Y$ is a letter, then $k$ stands in $Y$ if $k$ is $Y.$
- If $Y \doteq F :: L,$ then $k$ stands in $Y$ if it stands in a component of $L.$

**Replacing letters.** A ***replacement*** $\sigma$ is a tuple of pairs $(k, X)$ of a letter
for objects and a term of the same kind. The result $Y[\sigma]$ of carrying it out in a term $Y$ is defined by
recursion on components [C25]:

- If $Y$ is a letter, and $(Y, X)$ is the *first pair for* $Y$ in $\sigma$ (§1.1.5.3), then $Y[\sigma] \doteq X.$ If there is none, then $Y[\sigma] \doteq Y.$
- If $Y \doteq F :: L,$ then $Y[\sigma] \doteq F :: L[\sigma].$ Here, $L[\sigma]$ is the tuple with $Z[\sigma]$ in place of each component $Z$ of $L$ [C26].

If $\sigma \doteq ((k, X)),$ we write $Y[X/k].$ If $\sigma \doteq ((j, X), (k, Z)),$ we write $Y[X/j, Z/k],$ and
likewise for more pairs. All letters are replaced at the same time.

**C37 (replacing letters in a term gives a term of the same kind).** Let $\sigma$ be a replacement.

1. *For arguments:* If $L$ fits a domain $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits $\Theta.$
2. *For terms:* If $Y$ is a term, then $Y[\sigma]$ is a term of the same kind as $Y.$

*Approach.* Induction on $\Theta$ with C2, for all $L$ at once. The first component and the rest are treated
separately.

*Proof of part 1.* Let $\sigma$ be any replacement. By C2, where $H(\Theta)$ is: for every tuple $L,$ if $L$ fits
$\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits
$\Theta.$

1 *Base.*

> 2 **Any** tuple $L.$
>
> > 3 **Suppose** $L$ fits $\varepsilon,$ and that $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L.$
> >
> > 4 $L \doteq \varepsilon$ [by $\curlywedge$ elimination on the supposition 3, then definition of *fits*].
> >
> > 5 $\varepsilon[\sigma] \doteq \varepsilon$ [definition of $L[\sigma]$].
> >
> > 6 $L[\sigma] \doteq \varepsilon$ [equality, from 4 and 5].
> >
> > 7 $L[\sigma]$ fits $\varepsilon$ [definition of *fits*, from above].
>
> 8 If $L$ fits $\varepsilon,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits $\varepsilon$ [by $\Rightarrow$ introduction, which ends 3].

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
> > > > 15 $L \doteq X :: L'$ for some term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ [by $\curlywedge$ elimination on the supposition 14, then definition of *fits*].
> > > >
> > > > > 16 **Some** term $X$ of the kind $K$ and some tuple $L'$ that fits $\Theta$ such that $L \doteq X :: L'.$
> > > > >
> > > > > 17 $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $X :: L'$ [by $\curlywedge$ elimination on the supposition 14 and on the choice in 16, then equality].
> > > > >
> > > > > 18 $X[\sigma]$ is a term of the same kind as $X,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L'$ [C23, part 2, from left to right, from above].
> > > > >
> > > > > 19 $X[\sigma]$ is a term of the kind $K$ [by $\curlywedge$ elimination on 18 and on the choice in 16, then equality].
> > > > >
> > > > > 20 $L'$ fits $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L'$ [by $\curlywedge$ elimination on the choice in 16 and on 18, then $\curlywedge$ introduction].
> > > > >
> > > > > 21 If $L'$ fits $\Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L',$ then $L'[\sigma]$ fits $\Theta$ [by $\bigwedge$ elimination, with $L'$ for $L,$ from the supposition 12].
> > > > >
> > > > > 22 $L'[\sigma]$ fits $\Theta$ [by $\Rightarrow$ elimination, from 21 and 20].
> > > > >
> > > > > 23 $(X :: L')[\sigma] \doteq X[\sigma] :: L'[\sigma]$ [definition of $L[\sigma]$].
> > > > >
> > > > > 24 $L[\sigma] \doteq X[\sigma] :: L'[\sigma]$ [by $\curlywedge$ elimination on the choice in 16, then equality, from 23].
> > > > >
> > > > > 25 $L[\sigma]$ fits $K :: \Theta$ [definition of *fits*, from 19, 22 and 24].
> > > >
> > > > 26 $L[\sigma]$ fits $K :: \Theta$ [by $\bigvee$ elimination on 15, twice, which ends 16. The letters $X$ and $L'$ are not free in this statement].
> > >
> > > 27 If $L$ fits $K :: \Theta,$ and $Z[\sigma]$ is a term of the same kind as $Z$ for every component $Z$ of $L,$ then $L[\sigma]$ fits $K :: \Theta$ [by $\Rightarrow$ introduction, which ends 14].
> >
> > 28 $H(K :: \Theta)$ [by $\bigwedge$ introduction, which ends 13].
>
> 29 $H(\Theta) \Rightarrow H(K :: \Theta)$ [by $\Rightarrow$ introduction, which ends 12].

30 $\bigwedge K\ \bigwedge \Theta\ (H(\Theta) \Rightarrow H(K :: \Theta))$ [by $\bigwedge$ introduction, which ends 11].

31 $\bigwedge \Theta\ H(\Theta)$ [C2, from 9 and 30].

32 This holds for every replacement $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$]. ∎

*Approach.* Induction on components (C24). A letter is replaced by a term of its kind. For $F :: L,$ part 1 is used
with the induction hypothesis.

*Proof of part 2.* Let $\sigma$ be any replacement. The proof is by C24, where $H(Y)$ is the
statement of part 2 for $Y.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term.
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [Definition 1.1, from the supposition 3].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \sigma) \doteq 0 \curlyvee \bigvee X\ (\mathrm{lookup}(Y, \sigma) \doteq (Y, X) \curlywedge (Y, X) \in \sigma)$ [definition of *replacement*, and C27, part 3].
> > > >
> > > > > 7 **Case** $\mathrm{lookup}(Y, \sigma) \doteq 0.$
> > > > >
> > > > > 8 $Y[\sigma] \doteq Y$ [definition of $Y[\sigma],$ from the case 7].
> > > > >
> > > > > 9 $Y[\sigma]$ is a term of the same kind as $Y$ [equality, from 8 and the supposition 3].
> > > >
> > > > > 10 **Case** $\bigvee X\ (\mathrm{lookup}(Y, \sigma) \doteq (Y, X) \curlywedge (Y, X) \in \sigma).$
> > > > >
> > > > > > 11 **Some** $X$ such that $\mathrm{lookup}(Y, \sigma) \doteq (Y, X) \curlywedge (Y, X) \in \sigma.$
> > > > > >
> > > > > > 12 $Y[\sigma] \doteq X$ [by $\curlywedge$ elimination on the choice in 11, then definition of $Y[\sigma]$].
> > > > > >
> > > > > > 13 $X$ is a term of the same kind as $Y$ [by $\curlywedge$ elimination on the choice in 11, then definition of *replacement*].
> > > > > >
> > > > > > 14 $Y[\sigma]$ is a term of the same kind as $Y$ [equality, from 12 and 13].
> > > > >
> > > > > 15 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\bigvee$ elimination on the case 10, which ends 11. The letter $X$ is not free in this statement].
> > > >
> > > > 16 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlyvee$ elimination on 6, which ends 7 and 10].
> > >
> > > > 17 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 18 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > 19 $L$ fits the domain of $F$ [C36, part 3, from the supposition 3 and the choice in 18].
> > > > >
> > > > > > 20 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 21 $Z$ is a term [C36, part 3, from the supposition 3, the choice in 18 and 20].
> > > > > >
> > > > > > 22 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 23 $Z \in F :: L$ [C22, part 2, from 20], so $Z \in Y$ [equality, from the choice in 18].
> > > > > >
> > > > > > 24 $Z\text{ is a term} \Rightarrow Z[\sigma]\text{ is a term of the same kind as }Z$ [by $\bigwedge$ elimination, from the supposition 2, 22 and 23].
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

36 $H(Y)$ for every tuple $Y$ [C24, from above].

37 This holds for every replacement $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$]. ∎

#### 1.1.7.7 Equations

**Definition 1.2 (equation, instance).**

1. An ***equation*** is written $X = Y,$ where $X$ and $Y$ are terms of the same kind. $X$ is its ***left side***, and $Y$ its ***right side***. The equation says that $X$ and $Y$ stand for the same object. It is ***true*** if $X^\alpha$ is $Y^\alpha$ (§1.1.7.5) for every assignment $\alpha.$
2. An ***instance*** of an equation $X = Y$ is an equation $X[\sigma] = Y[\sigma],$ where $\sigma$ is a replacement (§1.1.7.6). So a letter that stands at several places is replaced by the same term at each of them.

**Example.** $k\texttt{+1} = 0$ is an equation. Its sides have different values under every assignment [N3].
$\mathsf v_k = k$ is not an equation, because its sides have different kinds.

**Example.** Let $F$ have one argument, a number, and let its value be a number. Then
$F(k\texttt{+1}) = F(k)\texttt{+1}$ is an equation. If we replace $k$ by $j\texttt{+1},$ we get the
instance $F(j\texttt{+1}\texttt{+1}) = F(j\texttt{+1})\texttt{+1}.$

### 1.1.8 Function definitions

This subsection has eight parts: *What a function definition is* (§1.1.8.1), *Explicit definition* (§1.1.8.2),
*Definition by cases* (§1.1.8.3), *Definition by recursion* (§1.1.8.4), *How function definitions are written*
(§1.1.8.5), *The value of a function* (§1.1.8.6), *Values have the right kind* (§1.1.8.7), and *True equations*
(§1.1.8.8).

#### 1.1.8.1 What a function definition is

Function symbols are introduced one after the other. For each function symbol, the function symbols that have
been introduced before it are called its ***earlier function symbols***. The *given* function symbols (§1.1.7.2)
are earlier than all others.

**Definition 1.3 (function definition, function).** A ***function definition*** introduces one new function
symbol $F$ (§1.1.7.2). The definition consists of one or more equations, called the ***defining equations*** of
$F.$ The definition has one of the three forms that are described in §1.1.8.2, §1.1.8.3 and §1.1.8.4, and each
defining equation fulfills the following conditions:

1. The left side is a term $F :: L$ (Definition 1.1), and $L$ is not $\varepsilon.$ Which arguments are allowed in it is said for each of the three forms. No letter occurs twice in the left side.
2. The right side is a term whose kind is the codomain of $F.$ Every letter in the right side is also in the left side.
3. The right side contains only earlier function symbols. Only the form of §1.1.8.4 allows $F$ itself on the right side, under the conditions stated there.

A ***function*** is a function symbol together with its defining equations. We write the function in
the same way as its function symbol, and speak of the function $F.$

**The defining equations are true.** That is, every instance of a defining equation is true. This is proved in
§1.1.8.8 [C39, parts 4 and 5].

A function is not an object. In particular, it cannot be an argument of a function, and there are no
lists of functions.

#### 1.1.8.2 Explicit definition

An ***explicit definition*** has one defining equation. On the left side, every argument is a
letter.

**Example.** The value of $\mathrm{pair}$ is the list of its two arguments. Both arguments have the
kind $K,$ and the value has the kind list of $K$:

$$\mathrm{pair}(p, q) = p :: (q :: \varepsilon)$$

For example, $\mathrm{pair}(1, 2) = 1 :: (2 :: \varepsilon)$ is an instance of this equation, with
$1$ for $p$ and $2$ for $q.$

#### 1.1.8.3 Definition by cases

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

For example, $\mathrm{pred}(2) \doteq 1.$ This is the second equation with $1$ for $k,$ because $2$ is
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

For example, $\mathrm{index}(\mathsf v_3) \doteq 3,$ and $\mathrm{index}(\lambda) \doteq 0.$

#### 1.1.8.4 Definition by recursion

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

#### 1.1.8.5 How function definitions are written

- The signature is not always stated. It can be seen from the terms on both sides of the equations.
- If the kinds are not fixed by the equations, there is one definition for each possible kind. For
  example, there is one function symbol $\mathrm{pair}$ for each kind $K,$ namely
  $(\mathrm{pair}, (K, K), \text{list of } K).$ All of them have the same mark, and the arguments show
  which one is meant. If nothing shows the kind, then what is said holds for every kind, as
  for $\varepsilon$ (§1.1.7.4).
- A definition can introduce another way to write a function symbol with its arguments, for example
  with a mark between two arguments.

#### 1.1.8.6 The value of a function

**Pairing letters with objects.** Let $L$ be a tuple of letters for objects, and $M$ any tuple. $[L \mapsto M]$ is
the assignment that gives the components of $M$ to the letters in $L,$ in the same order. It is defined by C21, with
$M$ as the second argument, and has a value for all $L$ and $M$:

- $[\varepsilon \mapsto M] \doteq \varepsilon.$
- $[X :: L \mapsto \varepsilon] \doteq \varepsilon.$
- $[X :: L \mapsto Y :: M] \doteq (X, Y) :: [L \mapsto M]$ if $Y$ is an object of the kind of $X.$ If it is not, it is $[L \mapsto M].$

The second case and the last half of the third case are never needed. They make sure that the value is always an
assignment [C38, part 1].

**The values of** $F.$ Let $F$ be introduced by a function definition. The values of all earlier function
symbols have already been defined. For each defining equation, $X$ is its right side. The following says what
$\hat F(M)$ is for every tuple $M$ that matches the domain of $F.$

*Explicit definition.* Let $F :: L$ be the left side. $\hat F(M) \doteq X^\alpha,$ where $\alpha$ is
$[L \mapsto M].$

*Definition by cases or by recursion.* The arguments on each left side are $L_1 \frown (Z :: L_2),$ where $Z$ is
the case argument or recursion argument, and $L_1$ and $L_2$ are tuples of letters. $L \doteq L_1 \frown L_2.$ Let $K$
be the kind of $Z,$ and let $\Theta_1$ and $\Theta_2$ be the tuples of the kinds of the letters in $L_1$ and $L_2.$
The domain of $F$ is $\Theta_1 \frown (K :: \Theta_2)$ [C36, part 3, and C27, part 7]. That $N$ is *a tuple of objects
of the kinds of the other arguments* means that it matches $\Theta_1 \frown \Theta_2.$

If $M$ matches the domain of $F,$ then $\mathrm{split}(L_1, M)$ (§1.1.5.3) is $(q, N)$ for some object $q$ of the kind
$K$ and some tuple $N$ of objects of the kinds of the other arguments [C38, part 2]. $\hat F(M)$ is written
$\hat F\langle q, N \rangle.$ It is $X^\alpha,$ where $X$ and $\alpha$ depend on the form of $q.$

In the following table, $n,$ $p'$ and $s'$ are the objects of which $q$ is built:

| $q$ | Equation for | $\alpha$ | Defined by |
|---|---|---|---|
| the number $0$ | $0$ | $[L \mapsto N]$ | C29, part 1 |
| the number $n\texttt{+1}$ | $k\texttt{+1}$ | $(k, n) :: [L \mapsto N]$ | C29, part 1 |
| a symbol without a number | this symbol | $[L \mapsto N]$ | S2, S3 |
| the symbol $\mathsf v_n$ | $\mathsf v_k$ | $(k, n) :: [L \mapsto N]$ | S2, S3; likewise for $\mathsf U,$ $\mathsf c$ and $\mathsf r$ |
| the list $\varepsilon$ | $\varepsilon$ | $[L \mapsto N]$ | C29, part 2 |
| the list $p' :: s'$ | $p :: s$ | $(p, p') :: ((s, s') :: [L \mapsto N])$ | C29, part 2 |

*Recursive calls.* $X$ is the right side of the equation for $k\texttt{+1}$ or for $p :: s.$ Let $F :: L'$ be a recursive call
that stands in $X.$ Then $\mathrm{split}(L_1, L')$ is $(k, L'')$ or $(s, L''),$ where $L''$ is the tuple of its other arguments
(§1.1.8.4, condition 1). $L''$ does not contain $F$ (condition 2). So $(L'')^\alpha$ depends only on $\alpha$ and on the values of
earlier function symbols, which have already been defined. The value of the recursive call is $\hat F\langle n, (L'')^\alpha \rangle$ for
a number, and $\hat F\langle s', (L'')^\alpha \rangle$ for a list [C27, part 9].

*Why this is a definition.* $\hat F\langle q, N \rangle$ is $D(q, N)$ in the sense of C29, with $N$ as the second argument. The
*questions* for $n\texttt{+1}$ and $N,$ and for $p' :: s'$ and $N,$ are the tuples $(L'')^\alpha,$ one for each recursive call in
$X.$ There are finitely many of them, and they form the tuple $Q(n, N),$ or $Q_2(p', s', N).$ For lists, no value
$D(p', N')$ is needed, so $Q_1(p', s', N) \doteq \varepsilon.$ $R$ is the value $X^\alpha.$ It is calculated by the clauses that define $Y^\alpha$
(§1.1.7.5), and the value of each recursive call is looked up in the table of the values for the questions. If $q$ or $N$
does not have the form that is required here, then $D(q, N) \doteq 0.$

#### 1.1.8.7 Values have the right kind

**Terms in a term.** That a term $Z$ *stands in* a term $Y$ is defined as for letters: $Z \doteq Y,$ or $Y$ is
$F :: L,$ and $Z$ stands in a component of $L.$

**C38 (the value of a term is an object of the kind of the term).** $V(F)$ means: if $M$ matches the domain of $F,$
then $\hat F(M)$ is an object of the kind of the codomain of $F.$

1. *Giving objects to letters gives an assignment:* If $L$ is a tuple of letters for objects, then $[L \mapsto M]$ is an assignment for every tuple $M.$
2. *A split takes out the case argument:* Let $D(Z)$ be the kind of $Z$ for every term $Z,$ and $\bar D$ as in C26. If $M$ matches $\bar D(L) \frown (K :: \Theta),$ then $\mathrm{split}(L, M) \doteq (q, N)$ for some object $q$ of the kind $K$ and some tuple $N$ that matches $\bar D(L) \frown \Theta.$
3. *A term has a value of its kind if its function symbols have:* Let $Y$ be a term, and $\alpha$ an assignment. Suppose that for every term $F' :: L$ that stands in $Y,$ if $L^\alpha$ matches the domain of $F',$ then $\hat F'(L^\alpha)$ is an object of the kind of the codomain of $F'.$ Then $Y^\alpha$ is an object of the kind of $Y.$
4. *Given function symbols:* $V(F)$ for every *given* function symbol $F.$
5. *Introduced function symbols:* If $F$ is introduced by a function definition, and $V(F')$ for every earlier function symbol $F',$ then $V(F).$
6. *All function symbols:* $V(F)$ for every function symbol $F.$
7. *All terms:* For every assignment $\alpha,$ $Y^\alpha$ is an object of the kind of $Y$ for every term $Y,$ and $L^\alpha$ matches the domain of $F$ for every term $F :: L.$

*Approach.* Induction on $L$ with C2, for all $M$ at once. Each step adds at most one pair of a letter and an object of its
kind.

*Proof of part 1.* By C2, where $H(L)$ is: if every component of $L$ is a letter for objects, then $[L \mapsto M]$ is an
assignment for every tuple $M.$

1 *Base.*

> 2 **Any** tuple $M.$
>
> 3 $[\varepsilon \mapsto M] \doteq \varepsilon$ [definition of $[L \mapsto M]$].
>
> 4 $\varepsilon$ is an assignment [definition of *assignment*, and C23, part 1].
>
> 5 $[\varepsilon \mapsto M]$ is an assignment [equality, from 3 and 4].

6 $\bigwedge M\ [\varepsilon \mapsto M]\text{ is an assignment}$ [by $\bigwedge$ introduction, which ends 2].

7 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

8 *Step.*

> 9 **Any** $X$ and any tuple $L.$
>
> > 10 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 11 **Suppose** every component of $X :: L$ is a letter for objects.
> > >
> > > 12 $X$ is a letter for objects, and every component of $L$ is a letter for objects [C23, part 2, from left to right, from the supposition 11].
> > >
> > > 13 $\bigwedge M\ [L \mapsto M]\text{ is an assignment}$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from the supposition 10].
> > >
> > > > 14 **Any** tuple $M.$
> > > >
> > > > 15 $M \doteq \varepsilon \curlyvee \bigvee Y\ \bigvee M'\ M \doteq Y :: M'$ [C3].
> > > >
> > > > > 16 **Case** $M \doteq \varepsilon.$
> > > > >
> > > > > 17 $[X :: L \mapsto M] \doteq \varepsilon$ [definition of $[L \mapsto M],$ from the case 16].
> > > > >
> > > > > 18 $\varepsilon$ is an assignment [definition of *assignment*, and C23, part 1].
> > > > >
> > > > > 19 $[X :: L \mapsto M]$ is an assignment [equality, from 17 and 18].
> > > >
> > > > > 20 **Case** $\bigvee Y\ \bigvee M'\ M \doteq Y :: M'.$
> > > > >
> > > > > > 21 **Some** $Y$ and $M'$ such that $M \doteq Y :: M'.$
> > > > > >
> > > > > > 22 $[L \mapsto M']$ is an assignment [by $\bigwedge$ elimination, with $M'$ for $M,$ from 13].
> > > > > >
> > > > > > 23 $Y\text{ is an object of the kind of }X \curlyvee \sim\negthinspace (Y\text{ is an object of the kind of }X)$ [C6, because *of the kind* is defined by recursion (§1.1.5.7)].
> > > > > >
> > > > > > > 24 **Case** $Y$ is an object of the kind of $X.$
> > > > > > >
> > > > > > > 25 $[X :: L \mapsto M] \doteq (X, Y) :: [L \mapsto M']$ [definition of $[L \mapsto M],$ from the choice in 21 and the case 24].
> > > > > > >
> > > > > > > 26 $X\text{ is a letter for objects} \curlywedge Y\text{ is an object of the kind of }X$ [by $\curlywedge$ elimination on 12, then $\curlywedge$ introduction, from the case 24].
> > > > > > >
> > > > > > > 27 $(X, Y) :: [L \mapsto M']$ is an assignment [definition of *assignment*, and C23, part 2, from right to left, from 26 and 22].
> > > > > > >
> > > > > > > 28 $[X :: L \mapsto M]$ is an assignment [equality, from 25 and 27].
> > > > > >
> > > > > > > 29 **Case** $\sim\negthinspace (Y\text{ is an object of the kind of }X).$
> > > > > > >
> > > > > > > 30 $[X :: L \mapsto M] \doteq [L \mapsto M']$ [definition of $[L \mapsto M],$ from the choice in 21 and the case 29].
> > > > > > >
> > > > > > > 31 $[X :: L \mapsto M]$ is an assignment [equality, from 22 and 30].
> > > > > >
> > > > > > 32 $[X :: L \mapsto M]$ is an assignment [by $\curlyvee$ elimination on 23, which ends 24 and 29].
> > > > >
> > > > > 33 $[X :: L \mapsto M]$ is an assignment [by $\bigvee$ elimination on the case 20, twice, which ends 21. The letters $Y$ and $M'$ are not free in this statement].
> > > >
> > > > 34 $[X :: L \mapsto M]$ is an assignment [by $\curlyvee$ elimination on 15, which ends 16 and 20].
> > >
> > > 35 $\bigwedge M\ [X :: L \mapsto M]\text{ is an assignment}$ [by $\bigwedge$ introduction, which ends 14].
> >
> > 36 $H(X :: L)$ [by $\Rightarrow$ introduction, which ends 11].
>
> 37 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 10].

38 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 9].

39 $\bigwedge L\ H(L)$ [C2, from 7 and 38]. ∎

*Approach.* Induction on $L$ with C2, for all $M$ at once. The split goes past one component of $M$ for each component
of $L.$

*Proof of part 2.* Let $K$ be any kind and $\Theta$ any tuple. By C2, where $H(L)$ is: for every $M,$ if $M$ matches
$\bar D(L) \frown (K :: \Theta),$ then the assertion for $L$ and $M.$ This assertion means: for some object $q$ of the
kind $K$ and some tuple $N$ that matches $\bar D(L) \frown \Theta,$ $\mathrm{split}(L, M) \doteq (q, N).$

1 *Base.*

> 2 **Any** tuple $M$ that matches $\bar D(\varepsilon) \frown (K :: \Theta).$
>
> 3 $\bar D(\varepsilon) \frown (K :: \Theta) \doteq K :: \Theta \curlywedge \bar D(\varepsilon) \frown \Theta \doteq \Theta$ [definition of $\bar D$ and of $L \frown M$].
>
> 4 $M$ matches $K :: \Theta$ [by $\curlywedge$ elimination on 3, then equality, from 2].
>
> 5 $M \doteq q :: N$ for some object $q$ of the kind $K$ and some tuple $N$ that matches $\Theta$ [definition of *matches*, from above].
>
> > 6 **Some** object $q$ of the kind $K$ and some tuple $N$ that matches $\Theta$ such that $M \doteq q :: N.$
> >
> > 7 $\mathrm{split}(\varepsilon, M) \doteq (q, N)$ [by $\curlywedge$ elimination on the choice in 6, then definition of $\mathrm{split}$].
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
> > > 16 $\bar D(X :: L) \frown (K :: \Theta) \doteq D(X) :: (\bar D(L) \frown (K :: \Theta))$ [definition of $\bar D$ and of $L \frown M$].
> > >
> > > 17 $M$ matches $D(X) :: (\bar D(L) \frown (K :: \Theta))$ [equality, from 15 and 16].
> > >
> > > 18 $M \doteq p :: M'$ for some object $p$ of the kind $D(X)$ and some tuple $M'$ that matches $\bar D(L) \frown (K :: \Theta)$ [definition of *matches*, from above].
> > >
> > > > 19 **Some** object $p$ of the kind $D(X)$ and some tuple $M'$ that matches $\bar D(L) \frown (K :: \Theta)$ such that $M \doteq p :: M'.$
> > > >
> > > > 20 The assertion for $L$ and $M'$ [by $\curlywedge$ elimination on the choice in 19, then $\bigwedge$ elimination, with $M'$ for $M,$ from the supposition 14].
> > > >
> > > > > 21 **Some** object $q$ of the kind $K$ and some tuple $N$ that matches $\bar D(L) \frown \Theta$ such that $\mathrm{split}(L, M') \doteq (q, N).$
> > > > >
> > > > > 22 $\mathrm{split}(X :: L, M) \doteq (q, p :: N)$ [by $\curlywedge$ elimination on the choice in 19 and on the choice in 21, then definition of $\mathrm{split}$].
> > > > >
> > > > > 23 $p :: N$ matches $D(X) :: (\bar D(L) \frown \Theta)$ [by $\curlywedge$ elimination on the choice in 19 and on the choice in 21, then definition of *matches*].
> > > > >
> > > > > 24 $\bar D(X :: L) \frown \Theta \doteq D(X) :: (\bar D(L) \frown \Theta)$ [definition of $\bar D$ and of $L \frown M$].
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
> 30 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 14].

31 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 13].

32 $\bigwedge L\ H(L)$ [C2, from 11 and 31].

33 This holds for every kind $K$ and every tuple $\Theta$ [by $\bigwedge$ introduction, which ends the scope of $K$ and $\Theta$]. ∎

*Approach.* Induction on components (C24). The supposition is used for the term itself, and it holds for the terms
that stand in it.

*Proof of part 3.* Let $\alpha$ be any assignment. The proof is by C24, where $H(Y)$ is the statement of part 3 for
$Y.$ "The supposition of part 3" is its second sentence.

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that the supposition of part 3 is true for $Y.$
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \alpha) \doteq 0 \curlyvee \bigvee X\ (\mathrm{lookup}(Y, \alpha) \doteq (Y, X) \curlywedge (Y, X) \in \alpha)$ [definition of *assignment*, and C27, part 3].
> > > >
> > > > > 7 **Case** $\mathrm{lookup}(Y, \alpha) \doteq 0.$
> > > > >
> > > > > 8 $0$ is a number [N1].
> > > > >
> > > > > 9 $\lambda$ is a symbol [S2].
> > > > >
> > > > > 10 $\varepsilon$ is a list of every kind [C32, part 1].
> > > > >
> > > > > 11 $Y^\alpha$ is an object of the kind of $Y$ [definition of $Y^\alpha,$ from the case 7, 8, 9 and 10].
> > > >
> > > > > 12 **Case** $\bigvee X\ (\mathrm{lookup}(Y, \alpha) \doteq (Y, X) \curlywedge (Y, X) \in \alpha).$
> > > > >
> > > > > > 13 **Some** $X$ such that $\mathrm{lookup}(Y, \alpha) \doteq (Y, X) \curlywedge (Y, X) \in \alpha.$
> > > > > >
> > > > > > 14 $Y^\alpha \doteq X$ [by $\curlywedge$ elimination on the choice in 13, then definition of $Y^\alpha$].
> > > > > >
> > > > > > 15 $X$ is an object of the kind of $Y$ [by $\curlywedge$ elimination on the choice in 13, then definition of *assignment*].
> > > > > >
> > > > > > 16 $Y^\alpha$ is an object of the kind of $Y$ [equality, from 14 and 15].
> > > > >
> > > > > 17 $Y^\alpha$ is an object of the kind of $Y$ [by $\bigvee$ elimination on the case 12, which ends 13. The letter $X$ is not free in this statement].
> > > >
> > > > 18 $Y^\alpha$ is an object of the kind of $Y$ [by $\curlyvee$ elimination on 6, which ends 7 and 12].
> > >
> > > > 19 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 20 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > 21 $L$ fits the domain of $F$ [by $\curlywedge$ elimination on the supposition 3, then C36, part 3, from the choice in 20].
> > > > >
> > > > > > 22 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 23 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C36, part 3, from the choice in 20 and 22].
> > > > > >
> > > > > > 24 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 25 Every term that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 20 and 22].
> > > > > >
> > > > > > > 26 **Any** term $F' :: L'$ that stands in $Z.$
> > > > > > >
> > > > > > > 27 $F' :: L'$ stands in $Y$ [by $\bigwedge$ elimination, from 25 and 26].
> > > > > > >
> > > > > > > 28 $L'^\alpha\text{ matches the domain of }F' \Rightarrow \hat F'(L'^\alpha)\text{ is an object of the kind of the codomain of }F'$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 27].
> > > > > >
> > > > > > 29 The supposition of part 3 is true for $Z$ [by $\bigwedge$ introduction, which ends 26].
> > > > > >
> > > > > > 30 $Z$ is a term, and the supposition of part 3 is true for $Z$ [by $\curlywedge$ introduction, from 23 and 29].
> > > > > >
> > > > > > 31 $Z \in F :: L$ [C22, part 2, from 22], so $Z \in Y$ [equality, from the choice in 20].
> > > > > >
> > > > > > 32 If $Z$ is a term, and the supposition of part 3 is true for $Z,$ then $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, from the supposition 2, 24 and 31].
> > > > > >
> > > > > > 33 $Z^\alpha$ is an object of the kind of $Z$ [by $\Rightarrow$ elimination, from 32 and 30].
> > > > >
> > > > > 34 $Z^\alpha$ is an object of the kind of $Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 22].
> > > > >
> > > > > 35 $L^\alpha$ matches the domain of $F$ [the steps of C37, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 21 and 34].
> > > > >
> > > > > 36 $L^\alpha\text{ matches the domain of }F \Rightarrow \hat F(L^\alpha)\text{ is an object of the kind of the codomain of }F$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, because $Y$ stands in $Y$].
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

44 $H(Y)$ for every tuple $Y$ [C24, from above].

45 This holds for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends the scope of $\alpha$]. ∎

*Approach.* Each row of the table is gone through. The value is known in each of them.

*Proof of part 4.* The cases are the six rows of the table in §1.1.7.2. Let $F$ be any *given* function symbol, and
let $M$ be any tuple that matches the domain of $F.$

1 The function mark of $F$ is $0,$ or it is the mark for a symbol without a number, or it is $\varepsilon,$ or it is $\texttt{+1},$ or it is $\mathsf v,$ $\mathsf U,$ $\mathsf c$ or $\mathsf r,$ or it is $::$ [the table in §1.1.7.2].

> 2 **Case** it is $0.$
>
> 3 $\hat F(M) \doteq 0,$ and the codomain of $F$ is number [the table in §1.1.7.2, from the case 2].
>
> 4 $0$ is a number [N1].
>
> 5 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 3, then equality, from 4].

> 6 **Case** it is the mark for a symbol without a number.
>
> 7 $\hat F(M)$ is this symbol, and the codomain of $F$ is symbol [the table in §1.1.7.2, from the case 6].
>
> 8 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on 7, then S2].

> 9 **Case** it is $\varepsilon.$
>
> 10 $\hat F(M) \doteq \varepsilon,$ and the codomain of $F$ is list of $K$ for some kind $K$ [the table in §1.1.7.2, from the case 9].
>
> > 11 **Some** kind $K$ such that the codomain of $F$ is list of $K.$
> >
> > 12 $\varepsilon$ is a list of $K$ [C32, part 1].
> >
> > 13 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\curlywedge$ elimination on the choice in 11, then equality, from 12].
>
> 14 $\hat F(M)$ is an object of the kind of the codomain of $F$ [by $\bigvee$ elimination on 10, which ends 11. The letter $K$ is not free in this statement].

> 15 **Case** it is $\texttt{+1}.$
>
> 16 The domain of $F$ is $(\text{number}),$ and its codomain is number [the table in §1.1.7.2, from the case 15].
>
> 17 $M$ matches $(\text{number})$ [by $\curlywedge$ elimination on 16, then equality, from the introduction of $M$].
>
> 18 $M \doteq n :: M'$ for some number $n$ and some tuple $M'$ that matches $\varepsilon$ [definition of *matches*, from above].
>
> > 19 **Some** number $n$ and some tuple $M'$ that matches $\varepsilon$ such that $M \doteq n :: M'.$
> >
> > 20 $M' \doteq \varepsilon$ [by $\curlywedge$ elimination on the choice in 19, then definition of *matches*].
> >
> > 21 $M \doteq (n)$ [by $\curlywedge$ elimination on the choice in 19, then equality, from 20].
> >
> > 22 $\hat F(M) \doteq n\texttt{+1}$ [the table in §1.1.7.2, from the case 15 and 21].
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
> 29 For some kind $K,$ the domain of $F$ is $(K, \text{list of } K),$ and its codomain is list of $K$ [the table in §1.1.7.2, from the case 28].
>
> > 30 **Some** kind $K$ such that the domain of $F$ is $(K, \text{list of } K),$ and its codomain is list of $K.$
> >
> > 31 $M$ matches $(K, \text{list of } K)$ [by $\curlywedge$ elimination on the choice in 30, then equality, from the introduction of $M$].
> >
> > 32 $M \doteq p :: M'$ for some object $p$ of the kind $K$ and some tuple $M'$ that matches $(\text{list of } K)$ [definition of *matches*, from above].
> >
> > > 33 **Some** object $p$ of the kind $K$ and some tuple $M'$ that matches $(\text{list of } K)$ such that $M \doteq p :: M'.$
> > >
> > > 34 $M' \doteq s :: M''$ for some list $s$ of $K$ and some tuple $M''$ that matches $\varepsilon$ [by $\curlywedge$ elimination on the choice in 33, then definition of *matches*].
> > >
> > > > 35 **Some** list $s$ of $K$ and some tuple $M''$ that matches $\varepsilon$ such that $M' \doteq s :: M''.$
> > > >
> > > > 36 $M'' \doteq \varepsilon$ [by $\curlywedge$ elimination on the choice in 35, then definition of *matches*].
> > > >
> > > > 37 $M \doteq (p, s)$ [by $\curlywedge$ elimination on the choice in 33 and on the choice in 35, then equality, from 36].
> > > >
> > > > 38 $\hat F(M) \doteq p :: s$ [the table in §1.1.7.2, from the case 28 and 37].
> > > >
> > > > 39 $p\text{ is of the kind }K \curlywedge s\text{ is a list of }K$ [by $\curlywedge$ elimination on the choice in 33 and on the choice in 35, then $\curlywedge$ introduction].
> > > >
> > > > 40 $p :: s$ is a list of $K$ [C32, part 2, from right to left, from above].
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

*Approach.* The right side of each defining equation contains only earlier function symbols and, in a recursion,
smaller values of $F.$ So part 3 gives the kind of its value: directly for an explicit definition, and by induction on
the case argument for a definition by cases or by recursion.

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
> > > 8 $L'^\alpha\text{ matches the domain of }F' \Rightarrow \hat F'(L'^\alpha)\text{ is an object of the kind of the codomain of }F'$ [by $\bigwedge$ elimination, with $L'^\alpha$ for $M,$ from above].
> >
> > 9 This holds for every term $F' :: L'$ that stands in $X$ [by $\bigwedge$ introduction, which ends 5].
> >
> > 10 $X^\alpha$ is an object of the kind of $X$ [part 3, from 4 and 9].
> >
> > 11 $\hat F(M) \doteq X^\alpha$ [definition of the values of $F,$ from 3].
> >
> > 12 The kind of $X$ is the codomain of $F$ [Definition 1.3].
> >
> > 13 $\hat F(M)$ is an object of the kind of the codomain of $F$ [equality, from 10, 11 and 12].
>
> 14 $V(F)$ [by $\bigwedge$ introduction, which ends 3].

> 15 **Case** the definition is by cases or by recursion. That $F$ is *right for* $q$ means: for every tuple $N$ of objects of the kinds of the other arguments, $\hat F\langle q, N \rangle$ is an object of the kind of the codomain of $F.$ In each defining equation, the arguments on the left side are $L_1 \frown (Z :: L_2),$ as in §1.1.8.6, and $L$ is $L_1 \frown L_2.$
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
> > > > > 22 $\alpha$ is an assignment [definition of *assignment*, part 1, and C23, part 2, from right to left].
> > > > >
> > > > > > 23 **Any** term $F' :: L'$ that stands in $X.$
> > > > > >
> > > > > > > 24 **Suppose** $L'^\alpha$ matches the domain of $F'.$
> > > > > > >
> > > > > > > 25 $F'$ is earlier than $F,$ or $F' \doteq F$ [Definition 1.3, from above].
> > > > > > >
> > > > > > > > 26 **Case** $F'$ is earlier than $F.$
> > > > > > > >
> > > > > > > > 27 $V(F')$ [by $\bigwedge$ elimination, from the supposition of the proof and the case 26].
> > > > > > > >
> > > > > > > > 28 $\hat F'(L'^\alpha)$ is an object of the kind of the codomain of $F'$ [by $\bigwedge$ elimination, with $L'^\alpha$ for $M,$ from 27 and the supposition 24].
> > > > > > >
> > > > > > > > 29 **Case** $F' \doteq F.$
> > > > > > > >
> > > > > > > > 30 $\bigvee L''\ \mathrm{split}(L_1, L') \doteq (k, L'')$ [§1.1.8.4, condition 1, from the case 29].
> > > > > > > >
> > > > > > > > > 31 **Some** $L''$ such that $\mathrm{split}(L_1, L') \doteq (k, L'').$
> > > > > > > > >
> > > > > > > > > 32 $\mathrm{split}(L_1, L'^\alpha) \doteq (k^\alpha, L''^\alpha)$ [C27, part 9, from the choice in 31].
> > > > > > > > >
> > > > > > > > > 33 $k^\alpha \doteq n$ [definition of $Y^\alpha,$ from 21].
> > > > > > > > >
> > > > > > > > > 34 $\mathrm{split}(L_1, L'^\alpha) \doteq (q, N')$ for some $q$ and some tuple $N'$ of objects of the kinds of the other arguments [part 2, from the supposition 24 and the case 29].
> > > > > > > > >
> > > > > > > > > > 35 **Some** $q$ and some tuple $N'$ of objects of the kinds of the other arguments such that $\mathrm{split}(L_1, L'^\alpha) \doteq (q, N').$
> > > > > > > > > >
> > > > > > > > > > 36 $(k^\alpha, L''^\alpha) \doteq (q, N')$ [by $\curlywedge$ elimination on the choice in 35, then equality, from 32].
> > > > > > > > > >
> > > > > > > > > > 37 $k^\alpha \doteq q \curlywedge L''^\alpha \doteq N'$ [C4, part 2, from above].
> > > > > > > > > >
> > > > > > > > > > 38 $\mathrm{split}(L_1, L'^\alpha) \doteq (n, N')$ [by $\curlywedge$ elimination on 37, then equality, from 32 and 33].
> > > > > > > > > >
> > > > > > > > > > 39 $\hat F'(L'^\alpha) \doteq \hat F\langle n, N' \rangle$ [definition of $\hat F\langle q, N \rangle,$ from the supposition 24, the case 29 and 38].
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
> > > > > > 45 $L'^\alpha\text{ matches the domain of }F' \Rightarrow \hat F'(L'^\alpha)\text{ is an object of the kind of the codomain of }F'$ [by $\Rightarrow$ introduction, which ends 24].
> > > > >
> > > > > 46 This holds for every term $F' :: L'$ that stands in $X$ [by $\bigwedge$ introduction, which ends 23].
> > > > >
> > > > > 47 $X^\alpha$ is an object of the kind of $X$ [part 3, from 22 and 46].
> > > > >
> > > > > 48 $\hat F\langle n\texttt{+1}, N \rangle \doteq X^\alpha$ [definition of $\hat F\langle q, N \rangle,$ from 21].
> > > > >
> > > > > 49 The kind of $X$ is the codomain of $F$ [Definition 1.3].
> > > > >
> > > > > 50 $\hat F\langle n\texttt{+1}, N \rangle$ is an object of the kind of the codomain of $F$ [equality, from 47, 48 and 49].
> > > >
> > > > 51 $F$ is right for $n\texttt{+1}$ [by $\bigwedge$ introduction, which ends 21].
> > >
> > > 52 $F\text{ is right for }n \Rightarrow F\text{ is right for }n\texttt{+1}$ [by $\Rightarrow$ introduction, which ends 20].
> >
> > 53 $\bigwedge n\ (F\text{ is right for }n \Rightarrow F\text{ is right for }n\texttt{+1})$ [by $\bigwedge$ introduction, which ends 19].
> >
> > 54 $F$ is right for every number $q$ [N2, from 18 and 53].
> >
> > 55 $F$ is right for every $q$ of the kind of the case argument [equality, from the case 17 and 54].
>
> > 56 **Case** it is symbol.
> >
> > > 57 **Any** symbol $q.$
> > >
> > > 58 $q \doteq \hat G(\varepsilon)$ for some *given* function symbol $G,$ or $q \doteq \hat G((n))$ for some *given* function symbol $G$ and some number $n$ [S2, and the table in §1.1.7.2].
> > >
> > > > 59 **Case** $q \doteq \hat G(\varepsilon)$ for some *given* function symbol $G.$
> > > >
> > > > > 60 **Some** *given* function symbol $G$ such that $q \doteq \hat G(\varepsilon).$
> > > > >
> > > > > 61 $F$ is right for $q$ [the steps 3 to 14, with $N$ for $M,$ $\hat F\langle q, N \rangle$ for $\hat F(M),$ $L_1 \frown L_2$ for $L,$ and the right side of the equation in which $Z$ is $G :: \varepsilon$ for $X.$ This right side contains no recursive call].
> > > >
> > > > 62 $F$ is right for $q$ [by $\bigvee$ elimination on the case 59, which ends 60. The letter $G$ is not free in this statement].
> > >
> > > > 63 **Case** $q \doteq \hat G((n))$ for some *given* function symbol $G$ and some number $n.$
> > > >
> > > > > 64 **Some** *given* function symbol $G$ and some number $n$ such that $q \doteq \hat G((n)).$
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
> > > 72 $F$ is right for every list $q$ of $K$ [the steps 18 to 54, with $\varepsilon$ for $0,$ $p :: s$ for $k\texttt{+1},$ $s$ for $k,$ "**Any** object $p'$ of the kind $K$ and any list $s'$ of $K$" for 19, $p' :: s'$ for $n\texttt{+1},$ $s'$ for $n,$ $(p, p') :: ((s, s') :: [L \mapsto N])$ for $\alpha,$ and C34 for N2].
> > >
> > > 73 $F$ is right for every $q$ of the kind of the case argument [equality, from the choice in 71 and 72].
> >
> > 74 $F$ is right for every $q$ of the kind of the case argument [by $\bigvee$ elimination on the case 70, which ends 71. The letter $K$ is not free in this statement].
>
> 75 $F$ is right for every $q$ of the kind of the case argument [by $\curlyvee$ elimination on 16, twice, which ends 17, 56 and 70].
>
> > 76 **Any** tuple $M$ that matches the domain of $F.$
> >
> > 77 $\hat F(M) \doteq \hat F\langle q, N \rangle$ for some $q$ of the kind of the case argument and some tuple $N$ of objects of the kinds of the other arguments [part 2, and definition of $\hat F\langle q, N \rangle,$ from above].
> >
> > > 78 **Some** $q$ of the kind of the case argument and some tuple $N$ of objects of the kinds of the other arguments such that $\hat F(M) \doteq \hat F\langle q, N \rangle.$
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

*Approach.* Induction on the number of function definitions, with part 4 at the beginning and part 5 in each step.

*Proof of part 6.* By N2, where $H(n)$ is: $V(F)$ for every *given* function symbol $F,$ and for those of the first
$n$ function definitions. Definitions that differ only in the kinds (§1.1.8.5) count as one here.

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
> 8 $H(n) \Rightarrow H(n\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

9 $\bigwedge n\ (H(n) \Rightarrow H(n\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 4].

10 $\bigwedge n\ H(n)$ [N2, from 2 and 9].

> 11 **Any** function symbol $F.$
>
> 12 For some number $n,$ $F$ is *given* or belongs to the first $n$ function definitions [§1.1.8.1].
>
> > 13 **Some** number $n$ such that $F$ is *given* or belongs to the first $n$ function definitions.
> >
> > 14 $H(n)$ [by $\bigwedge$ elimination, from 10].
> >
> > 15 $V(F)$ [by $\bigwedge$ elimination, from 14 and the choice in 13].
>
> 16 $V(F)$ [by $\bigvee$ elimination on 12, which ends 13. The letter $n$ is not free in this statement].

17 $V(F)$ for every function symbol $F$ [by $\bigwedge$ introduction, which ends 11]. ∎

*Approach.* By part 6, the supposition of part 3 is true for every term.

*Proof of part 7.*

> 1 **Any** term $Y$ and any assignment $\alpha.$
>
> > 2 **Any** term $F' :: L$ that stands in $Y.$
> >
> > 3 $V(F')$ [part 6].
> >
> > 4 $L^\alpha\text{ matches the domain of }F' \Rightarrow \hat F'(L^\alpha)\text{ is an object of the kind of the codomain of }F'$ [by $\bigwedge$ elimination, with $L^\alpha$ for $M,$ from above].
>
> 5 This holds for every term $F' :: L$ that stands in $Y$ [by $\bigwedge$ introduction, which ends 2].
>
> 6 $Y^\alpha$ is an object of the kind of $Y$ [part 3, from above].

7 This holds for every term $Y$ and every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 1].

> 8 **Any** term $F :: L$ and any assignment $\alpha.$
>
> 9 $L$ fits the domain of $F,$ and every component of $L$ is a term [C36, part 3, from above].
>
> > 10 **Any** component $Z$ of $L.$
> >
> > 11 $Z$ is a term [by $\curlywedge$ elimination on 9, then $\bigwedge$ elimination, from 10].
> >
> > 12 $Z^\alpha$ is an object of the kind of $Z$ [by $\bigwedge$ elimination, twice, from 7 and 11].
>
> 13 This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
>
> 14 $L^\alpha$ matches the domain of $F$ [the steps of C37, part 1, with $L^\alpha$ for $L[\sigma],$ *object* for *term*, and *matches* for *fits* in what is said about $L^\alpha,$ from 9 and 13].

15 This holds for every term $F :: L$ and every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 8].

16 For every assignment $\alpha,$ $Y^\alpha$ is an object of the kind of $Y$ for every term $Y,$ and $L^\alpha$ matches the domain of $F$ for every term $F :: L$ [by $\curlywedge$ introduction, from 7 and 15]. ∎

#### 1.1.8.8 True equations

**C39 (defining equations and their instances are true).** Let $\alpha$ and $\beta$ be assignments, $Y$ a term, and
$\sigma$ a replacement.

1. *Only the letters in a term matter for its value:* If $k^\alpha \doteq k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha \doteq Y^\beta.$
2. *Giving letters their own values changes nothing:* If $k$ is a component of a tuple $L$ of letters for objects, then the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$
3. *Replacing first and then taking the value is taking the value under another assignment:* If $\beta \doteq \sigma^\alpha \frown \alpha,$ then $Y[\sigma]^\alpha \doteq Y^\beta.$ Here, $\sigma^\alpha$ is $\sigma$ with $(k, X^\alpha)$ in place of each pair $(k, X).$
4. *Every defining equation is* true (Definition 1.2).
5. *Every instance of a true equation is true.*

*Approach.* Induction on components (C24). The value of $F :: L$ depends only on the values of the components of $L.$

*Proof of part 1.* Let $\alpha$ and $\beta$ be any assignments. The proof is by C24, where $H(Y)$ is: if $Y$ is a term, and $k^\alpha \doteq k^\beta$ for every letter $k$ that stands in $Y,$ then $Y^\alpha \doteq Y^\beta.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that $k^\alpha \doteq k^\beta$ for every letter $k$ that stands in $Y.$
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $Y$ stands in $Y$ [definition of *stands in*].
> > > >
> > > > 7 $Y^\alpha \doteq Y^\beta$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, with $Y$ for $k,$ from 6].
> > >
> > > > 8 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > > 10 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 11 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C36, part 3, from the choice in 9 and 10].
> > > > > >
> > > > > > 12 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 13 Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 9 and 10].
> > > > > >
> > > > > > > 14 **Any** letter $k$ that stands in $Z.$
> > > > > > >
> > > > > > > 15 $k$ stands in $Y$ [by $\bigwedge$ elimination, from 13 and 14].
> > > > > > >
> > > > > > > 16 $k^\alpha \doteq k^\beta$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 15].
> > > > > >
> > > > > > 17 $k^\alpha \doteq k^\beta$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, which ends 14].
> > > > > >
> > > > > > 18 $Z \in F :: L$ [C22, part 2, from 10], so $Z \in Y$ [equality, from the choice in 9].
> > > > > >
> > > > > > 19 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 12 and 18].
> > > > > >
> > > > > > 20 $Z$ is a term, and $k^\alpha \doteq k^\beta$ for every letter $k$ that stands in $Z$ [by $\curlywedge$ introduction, from 11 and 17].
> > > > > >
> > > > > > 21 $Z^\alpha \doteq Z^\beta$ [by $\Rightarrow$ elimination, from 19 and 20].
> > > > >
> > > > > 22 $Z^\alpha \doteq Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > > > >
> > > > > 23 $L^\alpha \doteq L^\beta$ [C26, part 1, from above].
> > > > >
> > > > > 24 $Y^\alpha \doteq Y^\beta$ [definition of $Y^\alpha,$ from the choice in 9 and 23].
> > > >
> > > > 25 $Y^\alpha \doteq Y^\beta$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 26 $Y^\alpha \doteq Y^\beta$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 27 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 28 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

29 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

30 $H(Y)$ for every tuple $Y$ [C24, from above].

31 This holds for all assignments $\alpha$ and $\beta$ [by $\bigwedge$ introduction, which ends the scope of $\alpha$ and $\beta$]. ∎

*Approach.* Induction on $L$ with C2. The lookup finds the pair for $k,$ and its second component is $k^\alpha.$

*Proof of part 2.* Let $\alpha$ be any assignment. By C2, where $H(L)$ is: if every component of $L$ is a letter for
objects, then for every component $k$ of $L,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha.$

1 *Base.*

2 For every component $k$ of $\varepsilon,$ the value of $k$ under $[\varepsilon \mapsto \varepsilon^\alpha]$ is $k^\alpha$ [C23, part 1].

3 $H(\varepsilon)$ [by $\Rightarrow$ introduction, from above].

4 *Step.*

> 5 **Any** $X$ and any tuple $L.$
>
> > 6 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 7 **Suppose** every component of $X :: L$ is a letter for objects.
> > >
> > > 8 $X$ is a letter for objects, and every component of $L$ is a letter for objects [C23, part 2, from left to right, from the supposition 7].
> > >
> > > 9 For every component $k$ of $L,$ the value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [by $\curlywedge$ elimination on 8, then $\Rightarrow$ elimination, from the supposition 6].
> > >
> > > 10 $X^\alpha$ is an object of the kind of $X$ [by $\curlywedge$ elimination on 8, then C38, part 7].
> > >
> > > 11 $(X :: L)^\alpha \doteq X^\alpha :: L^\alpha$ [definition of $L^\alpha$].
> > >
> > > 12 $[X :: L \mapsto X^\alpha :: L^\alpha] \doteq (X, X^\alpha) :: [L \mapsto L^\alpha]$ [definition of $[L \mapsto M],$ from 10].
> > >
> > > 13 $[X :: L \mapsto (X :: L)^\alpha] \doteq (X, X^\alpha) :: [L \mapsto L^\alpha]$ [equality, from 11 and 12].
> > >
> > > > 14 **Any** component $k$ of $X :: L.$
> > > >
> > > > 15 $X \doteq k \curlyvee X \mathrel{\sim\doteq} k$ [C6].
> > > >
> > > > > 16 **Case** $X \doteq k.$
> > > > >
> > > > > 17 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $X^\alpha$ [definition of $Y^\alpha,$ from 13 and the case 16].
> > > > >
> > > > > 18 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [equality, from 17 and the case 16].
> > > >
> > > > > 19 **Case** $X \mathrel{\sim\doteq} k.$
> > > > >
> > > > > 20 $k \doteq X \curlyvee k \in L$ [T5, part 2, from left to right, from 14].
> > > > >
> > > > > > 21 **Case** $k \doteq X.$
> > > > > >
> > > > > > 22 $X \doteq k$ [equality, from the case 21].
> > > > > >
> > > > > > 23 $\sharp$ [by $\Rightarrow$ elimination, from the case 19 and 22].
> > > > > >
> > > > > > 24 The value of $k$ under $[X :: L \mapsto (X :: L)^\alpha]$ is $k^\alpha$ [by $\sharp$ elimination, from above].
> > > > >
> > > > > > 25 **Case** $k \in L.$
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
> 33 $H(L) \Rightarrow H(X :: L)$ [by $\Rightarrow$ introduction, which ends 6].

34 $\bigwedge X\ \bigwedge L\ (H(L) \Rightarrow H(X :: L))$ [by $\bigwedge$ introduction, which ends 5].

35 $\bigwedge L\ H(L)$ [C2, from 3 and 34].

36 This holds for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends the scope of $\alpha$]. ∎

*Approach.* Induction on components (C24). For a letter, both sides are found by the same lookup (C27). For $F :: L,$
the components are treated first.

*Proof of part 3.* Let $\alpha$ and $\beta$ be any assignments and $\sigma$ any replacement, where $\beta$ is $\sigma^\alpha \frown \alpha.$ The proof is by C24, where $H(Y)$ is: $Y\text{ is a term} \Rightarrow Y[\sigma]^\alpha \doteq Y^\beta.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term.
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [Definition 1.1, from the supposition 3].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \sigma) \doteq 0 \curlyvee \bigvee X\ (\mathrm{lookup}(Y, \sigma) \doteq (Y, X) \curlywedge (Y, X) \in \sigma)$ [definition of *replacement*, and C27, part 3].
> > > >
> > > > > 7 **Case** $\mathrm{lookup}(Y, \sigma) \doteq 0.$
> > > > >
> > > > > 8 $\mathrm{lookup}(Y, \sigma^\alpha) \doteq 0$ [definition of *replacement*, and C27, part 6, from the case 7].
> > > > >
> > > > > 9 $\mathrm{lookup}(Y, \beta) \doteq \mathrm{lookup}(Y, \alpha)$ [C27, parts 4 and 5, from above].
> > > > >
> > > > > 10 $Y^\beta \doteq Y^\alpha$ [definition of $Y^\alpha,$ from above].
> > > > >
> > > > > 11 $Y[\sigma] \doteq Y$ [definition of $Y[\sigma],$ from the case 7].
> > > > >
> > > > > 12 $Y[\sigma]^\alpha \doteq Y^\beta$ [equality, from 10 and 11].
> > > >
> > > > > 13 **Case** $\bigvee X\ (\mathrm{lookup}(Y, \sigma) \doteq (Y, X) \curlywedge (Y, X) \in \sigma).$
> > > > >
> > > > > > 14 **Some** $X$ such that $\mathrm{lookup}(Y, \sigma) \doteq (Y, X) \curlywedge (Y, X) \in \sigma.$
> > > > > >
> > > > > > 15 $\mathrm{lookup}(Y, \sigma^\alpha) \doteq (Y, X^\alpha)$ [by $\curlywedge$ elimination on the choice in 14, then definition of *replacement*, and C27, part 6].
> > > > > >
> > > > > > 16 $(Y, X^\alpha)$ is a tuple [T1], so $(Y, X^\alpha) \mathrel{\sim\doteq} 0$ [C5, part 3].
> > > > > >
> > > > > > 17 $\mathrm{lookup}(Y, \sigma^\alpha) \mathrel{\sim\doteq} 0$ [equality, from 15 and 16].
> > > > > >
> > > > > > 18 $\mathrm{lookup}(Y, \beta) \doteq \mathrm{lookup}(Y, \sigma^\alpha)$ [C27, parts 4 and 5, from above].
> > > > > >
> > > > > > 19 $\mathrm{lookup}(Y, \beta) \doteq (Y, X^\alpha)$ [equality, from 15 and 18].
> > > > > >
> > > > > > 20 $Y^\beta \doteq X^\alpha$ [definition of $Y^\alpha,$ from above].
> > > > > >
> > > > > > 21 $Y[\sigma] \doteq X$ [by $\curlywedge$ elimination on the choice in 14, then definition of $Y[\sigma]$].
> > > > > >
> > > > > > 22 $Y[\sigma]^\alpha \doteq Y^\beta$ [equality, from 20 and 21].
> > > > >
> > > > > 23 $Y[\sigma]^\alpha \doteq Y^\beta$ [by $\bigvee$ elimination on the case 13, which ends 14. The letter $X$ is not free in this statement].
> > > >
> > > > 24 $Y[\sigma]^\alpha \doteq Y^\beta$ [by $\curlyvee$ elimination on 6, which ends 7 and 13].
> > >
> > > > 25 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 26 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > > 27 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 28 $Z$ is a term [C36, part 3, from the supposition 3, the choice in 26 and 27].
> > > > > >
> > > > > > 29 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 30 $Z \in F :: L$ [C22, part 2, from 27], so $Z \in Y$ [equality, from the choice in 26].
> > > > > >
> > > > > > 31 $Z\text{ is a term} \Rightarrow Z[\sigma]^\alpha \doteq Z^\beta$ [by $\bigwedge$ elimination, from the supposition 2, 29 and 30].
> > > > > >
> > > > > > 32 $Z[\sigma]^\alpha \doteq Z^\beta$ [by $\Rightarrow$ elimination, from 31 and 28].
> > > > >
> > > > > 33 $Z[\sigma]^\alpha \doteq Z^\beta$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 27].
> > > > >
> > > > > 34 $L[\sigma]^\alpha \doteq L^\beta$ [the steps of C26, part 1, with $Z[\sigma]^\alpha$ and $Z^\beta$ for $D(Z)$ and $E(Z),$ and $L[\sigma]^\alpha$ and $L^\beta$ for $\bar D(L)$ and $\bar E(L),$ from above].
> > > > >
> > > > > 35 $Y[\sigma]^\alpha \doteq \hat F(L[\sigma]^\alpha)$ [definition of $Y[\sigma]$ and of $Y^\alpha,$ from the choice in 26].
> > > > >
> > > > > 36 $Y^\beta \doteq \hat F(L^\beta)$ [definition of $Y^\alpha,$ from the choice in 26].
> > > > >
> > > > > 37 $Y[\sigma]^\alpha \doteq Y^\beta$ [equality, from 34, 35 and 36].
> > > >
> > > > 38 $Y[\sigma]^\alpha \doteq Y^\beta$ [by $\bigvee$ elimination on the case 25, twice, which ends 26. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 39 $Y[\sigma]^\alpha \doteq Y^\beta$ [by $\curlyvee$ elimination on 4, which ends 5 and 25].
> >
> > 40 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 41 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

42 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

43 $H(Y)$ for every tuple $Y$ [C24, from above].

44 This holds for all assignments $\alpha$ and $\beta$ and every replacement $\sigma$ for which $\beta$ is $\sigma^\alpha \frown \alpha$ [by $\bigwedge$ introduction, which ends the scope of $\alpha,$ $\beta$ and $\sigma$]. ∎

*Approach.* The value of the left side is defined by the value of the right side under $[L \mapsto L^\alpha].$ By
parts 1 and 2, this is the value under $\alpha.$ For a definition by cases or by recursion, the case argument is
treated separately.

*Proof of part 4.* Let $Y = X$ be any defining equation of a function symbol $F,$ and $L$ the tuple of the letters
that are arguments in $Y.$

> 1 **Any** assignment $\alpha.$
>
> 2 The equation belongs to an explicit definition, or to a definition by cases or by recursion [Definition 1.3].
>
> > 3 **Case** it belongs to an explicit definition.
> >
> > 4 $L^\alpha$ matches the domain of $F$ [C38, part 7, because $Y$ is the term $F :: L$].
> >
> > 5 $Y^\alpha \doteq \hat F(L^\alpha)$ [definition of $Y^\alpha$].
> >
> > 6 $Y^\alpha$ is the value of $X$ under $[L \mapsto L^\alpha]$ [definition of the values of $F,$ from 4 and 5].
> >
> > 7 $[L \mapsto L^\alpha]$ is an assignment [C38, part 1].
> >
> > 8 Every letter that stands in $X$ is a component of $L$ [Definition 1.3].
> >
> > > 9 **Any** letter $k$ that stands in $X.$
> > >
> > > 10 $k \in L$ [by $\bigwedge$ elimination, from 8 and 9].
> > >
> > > 11 The value of $k$ under $[L \mapsto L^\alpha]$ is $k^\alpha$ [part 2, from above].
> >
> > 12 This holds for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, which ends 9].
> >
> > 13 The value of $X$ under $[L \mapsto L^\alpha]$ is $X^\alpha$ [part 1, from 7 and 12].
> >
> > 14 $Y^\alpha \doteq X^\alpha$ [equality, from 6 and 13].
>
> > 15 **Case** it belongs to a definition by cases or by recursion. The arguments in $Y$ are $L_1 \frown (Z :: L_2),$ where $Z$ is the case argument or recursion argument, as in §1.1.8.6. So $L$ is $L_1 \frown L_2.$ Let $L'$ be the tuple of the letters in $Z,$ and let $M$ be $(L_1 \frown (Z :: L_2))^\alpha.$
> >
> > 16 $M$ matches the domain of $F$ [C38, part 7, because $Y$ is the term $F :: (L_1 \frown (Z :: L_2))$].
> >
> > 17 $\mathrm{split}(L_1, L_1 \frown (Z :: L_2)) \doteq (Z, L)$ [C27, part 8].
> >
> > 18 $\mathrm{split}(L_1, M) \doteq (Z^\alpha, L^\alpha)$ [C27, part 9, from above].
> >
> > 19 $Y^\alpha \doteq \hat F(M)$ [definition of $Y^\alpha$].
> >
> > 20 $Y^\alpha \doteq \hat F\langle Z^\alpha, L^\alpha \rangle$ [definition of $\hat F\langle q, N \rangle,$ from 16, 18 and 19].
> >
> > 21 $Z \doteq G :: \varepsilon$ for some *given* function symbol $G,$ or $Z \doteq G :: (k)$ for some *given* function symbol $G$ and some letter $k,$ or $Z \doteq G :: (p, s)$ for some *given* function symbol $G$ and some letters $p$ and $s$ [Definition 1.3, and the tables in §1.1.8.3 and §1.1.7.2].
> >
> > > 22 **Case** $Z \doteq G :: \varepsilon$ for some *given* function symbol $G.$
> > >
> > > > 23 **Some** *given* function symbol $G$ such that $Z \doteq G :: \varepsilon.$
> > > >
> > > > 24 $L' \doteq \varepsilon$ [definition of $L',$ from the choice in 23].
> > > >
> > > > 25 $Z^\alpha \doteq \hat G(\varepsilon)$ [definition of $Y^\alpha,$ from the choice in 23].
> > > >
> > > > 26 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L \mapsto L^\alpha]$ [definition of $\hat F\langle q, N \rangle,$ with $L^\alpha$ for $N,$ from above. By the table in §1.1.8.6, $Y = X$ is the equation for $Z^\alpha$].
> > > >
> > > > 27 $L' \frown L \doteq L$ [definition of $\frown,$ from 24].
> > > >
> > > > 28 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 26 and 27].
> > >
> > > 29 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\bigvee$ elimination on the case 22, which ends 23. The letter $G$ is not free in this statement].
> >
> > > 30 **Case** $Z \doteq G :: (k)$ for some *given* function symbol $G$ and some letter $k.$
> > >
> > > > 31 **Some** *given* function symbol $G$ and some letter $k$ such that $Z \doteq G :: (k).$
> > > >
> > > > 32 $L' \doteq (k)$ [definition of $L',$ from the choice in 31].
> > > >
> > > > 33 $k^\alpha$ is an object of the kind of $k$ [C38, part 7].
> > > >
> > > > 34 $Z^\alpha \doteq \hat G((k^\alpha))$ [definition of $Y^\alpha,$ from the choice in 31].
> > > >
> > > > 35 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $(k, k^\alpha) :: [L \mapsto L^\alpha]$ [definition of $\hat F\langle q, N \rangle,$ with $k^\alpha$ for $n$ and $L^\alpha$ for $N,$ from above. By the table in §1.1.8.6, $Y = X$ is the equation for $Z^\alpha$].
> > > >
> > > > 36 $[(k) \frown L \mapsto ((k) \frown L)^\alpha] \doteq (k, k^\alpha) :: [L \mapsto L^\alpha]$ [definitions of $\frown,$ $L^\alpha$ and $[L \mapsto M],$ from 33].
> > > >
> > > > 37 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 32, 35 and 36].
> > >
> > > 38 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\bigvee$ elimination on the case 30, twice, which ends 31. The letters $G$ and $k$ are not free in this statement].
> >
> > > 39 **Case** $Z \doteq G :: (p, s)$ for some *given* function symbol $G$ and some letters $p$ and $s.$
> > >
> > > > 40 **Some** *given* function symbol $G$ and some letters $p$ and $s$ such that $Z \doteq G :: (p, s).$
> > > >
> > > > 41 $L' \doteq (p, s)$ [definition of $L',$ from the choice in 40].
> > > >
> > > > 42 $p^\alpha\text{ is an object of the kind of }p \curlywedge s^\alpha\text{ is an object of the kind of }s$ [C38, part 7].
> > > >
> > > > 43 $Z^\alpha \doteq \hat G((p^\alpha, s^\alpha))$ [definition of $Y^\alpha,$ from the choice in 40].
> > > >
> > > > 44 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $(p, p^\alpha) :: ((s, s^\alpha) :: [L \mapsto L^\alpha])$ [definition of $\hat F\langle q, N \rangle,$ with $p^\alpha$ for $p',$ $s^\alpha$ for $s'$ and $L^\alpha$ for $N,$ from above. By the table in §1.1.8.6, $Y = X$ is the equation for $Z^\alpha$].
> > > >
> > > > 45 $[(p, s) \frown L \mapsto ((p, s) \frown L)^\alpha] \doteq (p, p^\alpha) :: ((s, s^\alpha) :: [L \mapsto L^\alpha])$ [definitions of $\frown,$ $L^\alpha$ and $[L \mapsto M],$ from 42].
> > > >
> > > > 46 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 41, 44 and 45].
> > >
> > > 47 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\bigvee$ elimination on the case 39, three times, which ends 40. The letters $G,$ $p$ and $s$ are not free in this statement].
> >
> > 48 $\hat F\langle Z^\alpha, L^\alpha \rangle$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [by $\curlyvee$ elimination on 21, twice, which ends 22, 30 and 39].
> >
> > 49 $Y^\alpha$ is the value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ [equality, from 20 and 48].
> >
> > 50 $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is an assignment [C38, part 1].
> >
> > 51 Every letter that stands in $X$ is a component of $L'$ or of $L$ [Definition 1.3].
> >
> > > 52 **Any** letter $k$ that stands in $X.$
> > >
> > > 53 $k \in L' \curlyvee k \in L$ [by $\bigwedge$ elimination, from 51 and 52].
> > >
> > > 54 $k \in L' \frown L$ [C27, part 1, from right to left, from above].
> > >
> > > 55 The value of $k$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $k^\alpha$ [part 2, from above].
> >
> > 56 This holds for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, which ends 52].
> >
> > 57 The value of $X$ under $[L' \frown L \mapsto (L' \frown L)^\alpha]$ is $X^\alpha$ [part 1, from 50 and 56].
> >
> > 58 $Y^\alpha \doteq X^\alpha$ [equality, from 49 and 57].
>
> 59 $Y^\alpha \doteq X^\alpha$ [by $\curlyvee$ elimination on 2, which ends 3 and 15].

60 $Y^\alpha \doteq X^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 1].

61 $Y = X$ is true [Definition 1.2, from above].

62 This holds for every defining equation $Y = X$ of every function symbol $F$ [by $\bigwedge$ introduction, which ends the scope of $Y = X$ and $F$]. ∎

*Approach.* By part 3, the values of the instance under $\alpha$ are the values of the equation under
$\sigma^\alpha \frown \alpha,$ which is also an assignment.

*Proof of part 5.* Let $X = Y$ be any equation, and $\sigma$ any replacement. Suppose that $X = Y$ is true.

> 1 **Any** assignment $\alpha.$ Let $\beta$ be $\sigma^\alpha \frown \alpha.$
>
> > 2 **Any** component $W$ of $\beta.$
> >
> > 3 $W \in \sigma^\alpha \curlyvee W \in \alpha$ [C27, part 1, from left to right, from above].
> >
> > > 4 **Case** $W \in \sigma^\alpha.$
> > >
> > > 5 $W \doteq (k, Z^\alpha)$ for some component $(k, Z)$ of $\sigma$ [definition of $\sigma^\alpha,$ and C26, part 4, from the case 4].
> > >
> > > > 6 **Some** component $(k, Z)$ of $\sigma$ such that $W \doteq (k, Z^\alpha).$
> > > >
> > > > 7 $k$ is a letter for objects, and $Z$ is a term of its kind [by $\curlywedge$ elimination on the choice in 6, then definition of *replacement*].
> > > >
> > > > 8 $Z^\alpha$ is an object of the kind of $Z$ [by $\curlywedge$ elimination on 7, then C38, part 7].
> > > >
> > > > 9 $Z^\alpha$ is an object of the kind of $k$ [by $\curlywedge$ elimination on 7, then equality, from 8].
> > > >
> > > > 10 $W$ is a pair of a letter for objects and an object of its kind [by $\curlywedge$ elimination on the choice in 6 and on 7, then $\bigvee$ introduction, twice, from 9].
> > >
> > > 11 $W$ is a pair of a letter for objects and an object of its kind [by $\bigvee$ elimination on 5, twice, which ends 6. The letters $k$ and $Z$ are not free in this statement].
> >
> > > 12 **Case** $W \in \alpha.$
> > >
> > > 13 $W$ is a pair of a letter for objects and an object of its kind [definition of *assignment*, from the case 12].
> >
> > 14 $W$ is a pair of a letter for objects and an object of its kind [by $\curlyvee$ elimination on 3, which ends 4 and 12].
>
> 15 This holds for every component $W$ of $\beta$ [by $\bigwedge$ introduction, which ends 2].
>
> 16 $\beta$ is an assignment [definition of *assignment*, from above].
>
> 17 $X[\sigma]^\alpha \doteq X^\beta$ [part 3, from 1].
>
> 18 $Y[\sigma]^\alpha \doteq Y^\beta$ [part 3, from 1].
>
> 19 $X^\beta \doteq Y^\beta$ [Definition 1.2, from the supposition of the proof and 16].
>
> 20 $X[\sigma]^\alpha \doteq Y[\sigma]^\alpha$ [equality, from 17, 18 and 19].

21 $X[\sigma]^\alpha \doteq Y[\sigma]^\alpha$ for every assignment $\alpha$ [by $\bigwedge$ introduction, which ends 1].

22 $X[\sigma] = Y[\sigma]$ is true [Definition 1.2, from above].

23 If $X = Y$ is true, then $X[\sigma] = Y[\sigma]$ is true [by $\Rightarrow$ introduction, which ends the supposition of the proof].

24 This holds for every equation $X = Y$ and every replacement $\sigma$ [by $\bigwedge$ introduction, which ends the scope of $X = Y$ and $\sigma$]. ∎

### 1.1.9 Statements

This subsection has nine parts: *The forms of statements* (§1.1.9.1), *Abbreviations* (§1.1.9.2), *Omitting
parentheses* (§1.1.9.3), *Free letters* (§1.1.9.4), *An unused index* (§1.1.9.5), *Substitution* (§1.1.9.6), *Facts
about substitution* (§1.1.9.7), *Properties* (§1.1.9.8), and *Schemas* (§1.1.9.9).

#### 1.1.9.1 The forms of statements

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

This is a definition by recursion on components [C25]. The mark $\sharp$ is the only component of the last tuple. We
write $\sharp$ for the mark and for the statement. The other six forms have two *parts*, which are the second and
the third component of the tuple.

**C40 (a statement can be read in only one way).** Let $\varphi$ and $\varphi'$ be any of the marks $=,$
$\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee.$

1. $\sharp$ *has no other form:* $(\sharp) \mathrel{\sim\doteq} (\varphi, X, Y).$
2. *The mark is determined:* $\varphi \mathrel{\sim\doteq} \varphi' \Rightarrow (\varphi, X, Y) \mathrel{\sim\doteq} (\varphi', X', Y').$
3. *The parts are determined:* $(\varphi, X, Y) \doteq (\varphi, X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'.$

The six marks are different from each other [S1]. So by parts 1 and 2, each statement has only one of the seven forms.
By part 3, the two parts of a statement that is not $\sharp$ are determined.

*Approach.* If the tuples were the same, then $\varepsilon$ would be $(X, Y),$ which T3 excludes.

*Proof of part 1.* In $(\sharp)$ and in step 1, $\sharp$ is the mark. In step 4, $\sharp$ is what this step says (§1.1.1.2). Let $\varphi$ be any of the six marks, and let $X$ and $Y$ be anything. Suppose that $(\sharp) \doteq (\varphi, X, Y).$

1 $\sharp \doteq \varphi \curlywedge \varepsilon \doteq (X, Y)$ [C4, part 1, from left to right, from the supposition of the proof, because $(\sharp)$ is $\sharp :: \varepsilon,$ and $(\varphi, X, Y)$ is $\varphi :: (X, Y)$].

2 $\varepsilon \doteq (X, Y)$ [by $\curlywedge$ elimination, from above].

3 $(X, Y) \mathrel{\sim\doteq} \varepsilon$ [T3], so $\varepsilon \mathrel{\sim\doteq} (X, Y)$ [C5, part 1].

4 $\sharp$ [by $\Rightarrow$ elimination, from 3 and 2].

5 $(\sharp) \mathrel{\sim\doteq} (\varphi, X, Y)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

6 This holds for all $\varphi,$ $X$ and $Y$ [by $\bigwedge$ introduction, which ends the scope of $\varphi,$ $X$ and $Y$]. ∎

*Approach.* If the tuples were the same, their first components would be the same (C4, part 3).

*Proof of part 2.* Let $\varphi$ and $\varphi'$ be any of the six marks, and let $X,$ $Y,$ $X'$ and $Y'$ be anything. Suppose that $\varphi \mathrel{\sim\doteq} \varphi'.$ Suppose that $(\varphi, X, Y) \doteq (\varphi', X', Y').$

1 $\varphi \doteq \varphi' \curlywedge X \doteq X' \curlywedge Y \doteq Y'$ [C4, part 3, from the second supposition of the proof].

2 $\varphi \doteq \varphi'$ [by $\curlywedge$ elimination, from above].

3 $\sharp$ [by $\Rightarrow$ elimination, from the first supposition of the proof and 2].

4 $(\varphi, X, Y) \mathrel{\sim\doteq} (\varphi', X', Y')$ [by $\Rightarrow$ introduction, which ends the second supposition of the proof].

5 $\varphi \mathrel{\sim\doteq} \varphi' \Rightarrow (\varphi, X, Y) \mathrel{\sim\doteq} (\varphi', X', Y')$ [by $\Rightarrow$ introduction, which ends the first supposition of the proof].

6 This holds for all $\varphi,$ $\varphi',$ $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, which ends the scope of $\varphi,$ $\varphi',$ $X,$ $Y,$ $X'$ and $Y'$]. ∎

*Approach.* By C4, part 3.

*Proof of part 3.* Let $\varphi$ be any of the six marks, and let $X,$ $Y,$ $X'$ and $Y'$ be anything. Suppose that $(\varphi, X, Y) \doteq (\varphi, X', Y').$

1 $\varphi \doteq \varphi \curlywedge X \doteq X' \curlywedge Y \doteq Y'$ [C4, part 3, from the supposition of the proof].

2 $X \doteq X' \curlywedge Y \doteq Y'$ [by $\curlywedge$ elimination, from above].

3 $(\varphi, X, Y) \doteq (\varphi, X', Y') \Rightarrow X \doteq X' \curlywedge Y \doteq Y'$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

4 This holds for all $\varphi,$ $X,$ $Y,$ $X'$ and $Y'$ [by $\bigwedge$ introduction, which ends the scope of $\varphi,$ $X,$ $Y,$ $X'$ and $Y'$]. ∎

---

**Letters in statements.** Of the letters in the table of §1.1.1.3, only those in the first three rows are also
parts of terms and statements, namely as the first components of letters for objects (§1.1.7.1). For example,
$\bigwedge k\ k\texttt{+1} \ne 0$ contains $(k, 0, \text{number}),$ and so it contains the mark $k.$ The other
letters of the table are used in two ways:

- Letters such as $F,$ $X$ and $P$ stand for parts of our language, namely function symbols, terms and statements. A statement contains what such a letter stands for, and not the letter itself.
- Letters such as $x,$ $a$ and $\Gamma$ stand for particular symbols and lists. A statement that is written with such a letter is an abbreviation for one without it. For variables and expressions, this is explained in §2.3.

#### 1.1.9.2 Abbreviations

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

#### 1.1.9.3 Omitting parentheses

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

#### 1.1.9.4 Free letters

That a letter for objects is ***free in*** a statement or ***bound*** in it is defined by recursion on
components [C25]:

- Every letter in an equation is free in this equation.
- A letter is free in a conjunction, a disjunction or an implication if it is free in one of the two
  statements of which it is built.
- The free letters of $\bigwedge k\ P$ and of $\bigvee k\ P$ are those of $P,$ except $k.$ We say
  that $\bigwedge$ and $\bigvee$ bind the letter $k$ in $P.$
- No letter is free in $\sharp.$

That a letter *stands in* a statement is defined in the same way, but $k$ also stands in $\bigwedge k\ P$ and in
$\bigvee k\ P$:

- A letter stands in an equation if it stands in one of its two sides (§1.1.7.6).
- It stands in a conjunction, a disjunction or an implication if it stands in one of the two statements.
- It stands in $\bigwedge k\ P$ and in $\bigvee k\ P$ if it is $k,$ or if it stands in $P.$
- No letter stands in $\sharp.$

**Example.** In the statement $\bigvee j\ k = j\texttt{+1},$ the letter $k$ is free, and $j$ is
bound. The statement says something about $k,$ but not about $j.$

#### 1.1.9.5 An unused index

When a term is put into $\bigwedge j\ Q,$ the letter $j$ must sometimes be replaced by one that has not been used
(§1.1.9.6). This part proves that there is always such a letter. As in §1.1.3, $W,$ $X$ and $Y$ stand here for any
numbers, signs and tuples, and $L$ and $M$ for any tuples, if nothing else is said.

**Sums.** $\mathrm{sum}(j, k)$ is defined by C13, with $k$ as the second argument: $\mathrm{sum}(0, k) \doteq k,$ and
$\mathrm{sum}(j\texttt{+1}, k) \doteq \mathrm{sum}(j, k)\texttt{+1}.$ That $m$ is ***greater than*** $n$ means: for some
$i,$ $m \doteq \mathrm{sum}(n, i\texttt{+1}).$

Definitions 1.9 and 1.10 introduce sums and the order of the numbers in our formal language. They cannot be used here,
because that language is not completely defined before §1.1.9.6.

**C41 (how sums behave, and when a number is greater).**

1. *Adding* $0$ *changes nothing:* $\mathrm{sum}(k, 0) \doteq k.$
2. $\texttt{+1}$ *can be taken out of a sum:* $\mathrm{sum}(j, k\texttt{+1}) \doteq \mathrm{sum}(j, k)\texttt{+1}.$
3. *The order does not matter:* $\mathrm{sum}(j, k) \doteq \mathrm{sum}(k, j).$
4. *A greater number is different:* $m\text{ is greater than }n \Rightarrow m \mathrel{\sim\doteq} n.$
5. $n\texttt{+1}$ *is greater than* $n.$
6. $\texttt{+1}$ *keeps a number greater:* $m\text{ is greater than }n \Rightarrow m\texttt{+1}\text{ is greater than }n.$
7. *Adding keeps a number greater:* $m\text{ is greater than }n \Rightarrow \mathrm{sum}(k, m)\text{ is greater than }n.$
8. *A sum is greater than what is less than one of its parts:* $\mathrm{sum}(n\texttt{+1}, k)$ is greater than $n.$

*Approach.* Induction on $k.$

*Proof of part 1.* By N2, where $H(k)$ is: $\mathrm{sum}(k, 0) \doteq k.$

1 *Base.*

2 $H(0)$ [definition of $\mathrm{sum}$].

3 *Step.*

> 4 **Any** number $k.$
>
> > 5 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > 6 $\mathrm{sum}(k\texttt{+1}, 0) \doteq \mathrm{sum}(k, 0)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 7 $H(k\texttt{+1})$ [equality, from the supposition 5 and 6].
>
> 8 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

9 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 4].

10 $\bigwedge k\ H(k)$ [N2, from 2 and 9]. ∎

*Approach.* Induction on $j.$

*Proof of part 2.* Let $k$ be any number. By N2, where $H(j)$ is: $\mathrm{sum}(j, k\texttt{+1}) \doteq \mathrm{sum}(j, k)\texttt{+1}.$

1 *Base.*

2 $\mathrm{sum}(0, k\texttt{+1}) \doteq k\texttt{+1}$ [definition of $\mathrm{sum}$].

3 $\mathrm{sum}(0, k) \doteq k$ [definition of $\mathrm{sum}$].

4 $H(0)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $j.$
>
> > 7 **Suppose** $H(j)$ (the induction hypothesis).
> >
> > 8 $\mathrm{sum}(j\texttt{+1}, k\texttt{+1}) \doteq \mathrm{sum}(j, k\texttt{+1})\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 9 $\mathrm{sum}(j\texttt{+1}, k) \doteq \mathrm{sum}(j, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 10 $H(j\texttt{+1})$ [equality, from the supposition 7, 8 and 9].
>
> 11 $H(j) \Rightarrow H(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 7].

12 $\bigwedge j\ (H(j) \Rightarrow H(j\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 6].

13 $\bigwedge j\ H(j)$ [N2, from 4 and 12].

14 This holds for every number $k$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Approach.* Induction on $j,$ with part 1 at the beginning and part 2 in the step.

*Proof of part 3.* Let $k$ be any number. By N2, where $H(j)$ is: $\mathrm{sum}(j, k) \doteq \mathrm{sum}(k, j).$

1 *Base.*

2 $\mathrm{sum}(0, k) \doteq k$ [definition of $\mathrm{sum}$].

3 $\mathrm{sum}(k, 0) \doteq k$ [part 1].

4 $H(0)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $j.$
>
> > 7 **Suppose** $H(j)$ (the induction hypothesis).
> >
> > 8 $\mathrm{sum}(j\texttt{+1}, k) \doteq \mathrm{sum}(j, k)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 9 $\mathrm{sum}(k, j\texttt{+1}) \doteq \mathrm{sum}(k, j)\texttt{+1}$ [part 2].
> >
> > 10 $H(j\texttt{+1})$ [equality, from the supposition 7, 8 and 9].
>
> 11 $H(j) \Rightarrow H(j\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 7].

12 $\bigwedge j\ (H(j) \Rightarrow H(j\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 6].

13 $\bigwedge j\ H(j)$ [N2, from 4 and 12].

14 This holds for every number $k$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Approach.* If $m$ were $n,$ then $n$ would be a sum of $n$ and a number $i\texttt{+1}.$ Induction on $n$ shows that
this is impossible.

*Proof of part 4.* By N2, where $H(n)$ is: $\mathrm{sum}(n, i\texttt{+1}) \mathrel{\sim\doteq} n,$ for every number $i.$

1 *Base.*

> 2 **Any** number $i.$
>
> 3 $\mathrm{sum}(0, i\texttt{+1}) \doteq i\texttt{+1}$ [definition of $\mathrm{sum}$].
>
> 4 $i\texttt{+1} \mathrel{\sim\doteq} 0$ [N3].
>
> 5 $\mathrm{sum}(0, i\texttt{+1}) \mathrel{\sim\doteq} 0$ [equality, from 3 and 4].

6 $H(0)$ [by $\bigwedge$ introduction, which ends 2].

7 *Step.*

> 8 **Any** number $n.$
>
> > 9 **Suppose** $H(n)$ (the induction hypothesis).
> >
> > > 10 **Any** number $i.$
> > >
> > > > 11 **Suppose** $\mathrm{sum}(n\texttt{+1}, i\texttt{+1}) \doteq n\texttt{+1}.$
> > > >
> > > > 12 $\mathrm{sum}(n\texttt{+1}, i\texttt{+1}) \doteq \mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ [definition of $\mathrm{sum}$].
> > > >
> > > > 13 $\mathrm{sum}(n, i\texttt{+1})\texttt{+1} \doteq n\texttt{+1}$ [equality, from the supposition 11 and 12].
> > > >
> > > > 14 $\mathrm{sum}(n, i\texttt{+1}) \doteq n$ [N4, from above].
> > > >
> > > > 15 $\mathrm{sum}(n, i\texttt{+1}) \mathrel{\sim\doteq} n$ [by $\bigwedge$ elimination, from the supposition 9].
> > > >
> > > > 16 $\sharp$ [by $\Rightarrow$ elimination, from 15 and 14].
> > >
> > > 17 $\mathrm{sum}(n\texttt{+1}, i\texttt{+1}) \mathrel{\sim\doteq} n\texttt{+1}$ [by $\Rightarrow$ introduction, which ends 11].
> >
> > 18 $H(n\texttt{+1})$ [by $\bigwedge$ introduction, which ends 10].
>
> 19 $H(n) \Rightarrow H(n\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 9].

20 $\bigwedge n\ (H(n) \Rightarrow H(n\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 8].

21 $\bigwedge n\ H(n)$ [N2, from 6 and 20].

> 22 **Any** numbers $m$ and $n.$
>
> > 23 **Suppose** $m$ is greater than $n.$
> >
> > 24 $\bigvee i\ m \doteq \mathrm{sum}(n, i\texttt{+1})$ [definition of *greater than*, from the supposition 23].
> >
> > > 25 **Some** $i$ such that $m \doteq \mathrm{sum}(n, i\texttt{+1}).$
> > >
> > > 26 $\mathrm{sum}(n, i\texttt{+1}) \mathrel{\sim\doteq} n$ [by $\bigwedge$ elimination, twice, from 21].
> > >
> > > 27 $m \mathrel{\sim\doteq} n$ [equality, from the choice in 25 and 26].
> >
> > 28 $m \mathrel{\sim\doteq} n$ [by $\bigvee$ elimination on 24, which ends 25. The letter $i$ is not free in this statement].
>
> 29 $m\text{ is greater than }n \Rightarrow m \mathrel{\sim\doteq} n$ [by $\Rightarrow$ introduction, which ends 23].

30 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends 22]. ∎

*Approach.* $n\texttt{+1}$ is the sum of $n$ and $0\texttt{+1}.$

*Proof of part 5.* Let $n$ be any number.

1 $\mathrm{sum}(n, 0\texttt{+1}) \doteq \mathrm{sum}(n, 0)\texttt{+1}$ [part 2].

2 $\mathrm{sum}(n, 0) \doteq n$ [part 1].

3 $n\texttt{+1} \doteq \mathrm{sum}(n, 0\texttt{+1})$ [equality, from 1 and 2].

4 $\bigvee i\ n\texttt{+1} \doteq \mathrm{sum}(n, i\texttt{+1})$ [by $\bigvee$ introduction, with $0$ for $i,$ from above].

5 $n\texttt{+1}$ is greater than $n$ [definition of *greater than*, from above].

6 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Approach.* If $m$ is the sum of $n$ and $i\texttt{+1},$ then $m\texttt{+1}$ is the sum of $n$ and
$i\texttt{+1}\texttt{+1}.$

*Proof of part 6.* Let $m$ and $n$ be any numbers. Suppose that $m$ is greater than $n.$

1 $\bigvee i\ m \doteq \mathrm{sum}(n, i\texttt{+1})$ [definition of *greater than*, from the supposition of the proof].

> 2 **Some** $i$ such that $m \doteq \mathrm{sum}(n, i\texttt{+1}).$
>
> 3 $\mathrm{sum}(n, i\texttt{+1}\texttt{+1}) \doteq \mathrm{sum}(n, i\texttt{+1})\texttt{+1}$ [part 2].
>
> 4 $m\texttt{+1} \doteq \mathrm{sum}(n, i\texttt{+1}\texttt{+1})$ [equality, from the choice in 2 and 3].
>
> 5 $\bigvee l\ m\texttt{+1} \doteq \mathrm{sum}(n, l\texttt{+1})$ [by $\bigvee$ introduction, with $i\texttt{+1}$ for $l,$ from above].
>
> 6 $m\texttt{+1}$ is greater than $n$ [definition of *greater than*, from above].

7 $m\texttt{+1}$ is greater than $n$ [by $\bigvee$ elimination on 1, which ends 2. The letter $i$ is not free in this statement].

8 $m\text{ is greater than }n \Rightarrow m\texttt{+1}\text{ is greater than }n$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends the scope of $m$ and $n$]. ∎

*Approach.* Induction on $k,$ with part 6 in the step.

*Proof of part 7.* Let $m$ and $n$ be any numbers. By N2, where $H(k)$ is: $\mathrm{sum}(k, m)$ is greater than $n.$
Suppose that $m$ is greater than $n.$

1 *Base.*

2 $\mathrm{sum}(0, m) \doteq m$ [definition of $\mathrm{sum}$].

3 $H(0)$ [equality, from the supposition of the proof and 2].

4 *Step.*

> 5 **Any** number $k.$
>
> > 6 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > 7 $\mathrm{sum}(k, m)\texttt{+1}$ is greater than $n$ [part 6, from the supposition 6].
> >
> > 8 $\mathrm{sum}(k\texttt{+1}, m) \doteq \mathrm{sum}(k, m)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 9 $H(k\texttt{+1})$ [equality, from 7 and 8].
>
> 10 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 6].

11 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 5].

12 $\bigwedge k\ H(k)$ [N2, from 3 and 11].

13 $m\text{ is greater than }n \Rightarrow \bigwedge k\ H(k)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

14 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends the scope of $m$ and $n$]. ∎

*Approach.* By part 2, the sum of $n$ and $k\texttt{+1}$ is the same number.

*Proof of part 8.* Let $n$ and $k$ be any numbers.

1 $\mathrm{sum}(n\texttt{+1}, k) \doteq \mathrm{sum}(n, k)\texttt{+1}$ [definition of $\mathrm{sum}$].

2 $\mathrm{sum}(n, k\texttt{+1}) \doteq \mathrm{sum}(n, k)\texttt{+1}$ [part 2].

3 $\mathrm{sum}(n\texttt{+1}, k) \doteq \mathrm{sum}(n, k\texttt{+1})$ [equality, from 1 and 2].

4 $\bigvee i\ \mathrm{sum}(n\texttt{+1}, k) \doteq \mathrm{sum}(n, i\texttt{+1})$ [by $\bigvee$ introduction, with $k$ for $i,$ from above and the introduction of $k$].

5 $\mathrm{sum}(n\texttt{+1}, k)$ is greater than $n$ [definition of *greater than*, from above].

6 This holds for all numbers $n$ and $k$ [by $\bigwedge$ introduction, which ends the scope of $n$ and $k$]. ∎

---

**The smallest number with a property.** Suppose that for every number $n,$ it can be determined whether $P(n).$ Then
$\mathrm{least}(n)$ is defined by C13. It is found by trying $0,$ $1,$ $2,$ and so on, up to $n$:

- $\mathrm{least}(0) \doteq 0.$
- $\mathrm{least}(n\texttt{+1}) \doteq \mathrm{least}(n)$ if $P(\mathrm{least}(n)).$ Otherwise, it is $n\texttt{+1}.$

If $P(n)$ for some $n,$ then $\mathrm{least}(n)$ is called the ***smallest number*** with $P.$ The following fact shows
that $P$ is true for it, that every such $n$ gives the same number, and that no number for which $P$ is true is
smaller.

**C42** ($\mathrm{least}$ **finds the smallest number with a property**). Suppose that for every number $n,$ it can be
determined whether $P(n).$

1. *The number found has the property:* $P(n) \Rightarrow P(\mathrm{least}(n)).$
2. *A search that has succeeded does not change any more:* $P(\mathrm{least}(n)) \Rightarrow \mathrm{least}(\mathrm{sum}(k, n)) \doteq \mathrm{least}(n).$
3. *It does not matter where the search ends:* $P(m) \curlywedge P(n) \Rightarrow \mathrm{least}(m) \doteq \mathrm{least}(n).$
4. *No smaller number has the property:* $P(m) \curlywedge P(n) \Rightarrow m \doteq \mathrm{least}(n) \curlyvee m\text{ is greater than }\mathrm{least}(n).$

*Approach.* $n$ is $0$ or comes from some $l$ (C1). If the search was already successful at $l,$ its result has the
property. If not, the result is $n$ itself.

*Proof of part 1.* Let $n$ be any number. Suppose that $P(n).$

1 $n \doteq 0 \curlyvee \bigvee l\ n \doteq l\texttt{+1}$ [C1].

> 2 **Case** $n \doteq 0.$
>
> 3 $\mathrm{least}(n) \doteq n$ [definition of $\mathrm{least},$ from the case 2].
>
> 4 $P(\mathrm{least}(n))$ [equality, from the supposition of the proof and 3].

> 5 **Case** $\bigvee l\ n \doteq l\texttt{+1}.$
>
> > 6 **Some** $l$ such that $n \doteq l\texttt{+1}.$
> >
> > 7 $P(\mathrm{least}(l)) \curlyvee \sim\negthinspace P(\mathrm{least}(l))$ [the condition of C42].
> >
> > > 8 **Case** $P(\mathrm{least}(l)).$
> > >
> > > 9 $\mathrm{least}(n) \doteq \mathrm{least}(l)$ [definition of $\mathrm{least},$ from the choice in 6 and the case 8].
> > >
> > > 10 $P(\mathrm{least}(n))$ [equality, from the case 8 and 9].
> >
> > > 11 **Case** $\sim\negthinspace P(\mathrm{least}(l)).$
> > >
> > > 12 $\mathrm{least}(n) \doteq n$ [definition of $\mathrm{least},$ from the choice in 6 and the case 11].
> > >
> > > 13 $P(\mathrm{least}(n))$ [equality, from the supposition of the proof and 12].
> >
> > 14 $P(\mathrm{least}(n))$ [by $\curlyvee$ elimination on 7, which ends 8 and 11].
>
> 15 $P(\mathrm{least}(n))$ [by $\bigvee$ elimination on the case 5, which ends 6. The letter $l$ is not free in this statement].

16 $P(\mathrm{least}(n))$ [by $\curlyvee$ elimination on 1, which ends 2 and 5].

17 $P(n) \Rightarrow P(\mathrm{least}(n))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

18 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Approach.* Induction on $k.$ Once $P(\mathrm{least}(n))$ holds, no further step changes the result.

*Proof of part 2.* Let $n$ be any number. By N2, where $H(k)$ is: $\mathrm{least}(\mathrm{sum}(k, n)) \doteq \mathrm{least}(n).$ Suppose that $P(\mathrm{least}(n)).$

1 *Base.*

2 $\mathrm{sum}(0, n) \doteq n$ [definition of $\mathrm{sum}$].

3 $H(0)$ [equality, from above].

4 *Step.*

> 5 **Any** number $k.$
>
> > 6 **Suppose** $H(k)$ (the induction hypothesis).
> >
> > 7 $P(\mathrm{least}(\mathrm{sum}(k, n)))$ [equality, from the supposition of the proof and the supposition 6].
> >
> > 8 $\mathrm{least}(\mathrm{sum}(k, n)\texttt{+1}) \doteq \mathrm{least}(\mathrm{sum}(k, n))$ [definition of $\mathrm{least},$ from above].
> >
> > 9 $\mathrm{sum}(k\texttt{+1}, n) \doteq \mathrm{sum}(k, n)\texttt{+1}$ [definition of $\mathrm{sum}$].
> >
> > 10 $H(k\texttt{+1})$ [equality, from the supposition 6, 8 and 9].
>
> 11 $H(k) \Rightarrow H(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 6].

12 $\bigwedge k\ (H(k) \Rightarrow H(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 5].

13 $\bigwedge k\ H(k)$ [N2, from 3 and 12].

14 $P(\mathrm{least}(n)) \Rightarrow \bigwedge k\ H(k)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

15 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Approach.* By part 2, both are the result of the search up to the sum of $m$ and $n.$

*Proof of part 3.* Let $m$ and $n$ be any numbers. Suppose that $P(m) \curlywedge P(n).$

1 $P(\mathrm{least}(m))$ [by $\curlywedge$ elimination on the supposition of the proof, then part 1].

2 $P(\mathrm{least}(n))$ [by $\curlywedge$ elimination on the supposition of the proof, then part 1].

3 $\mathrm{least}(\mathrm{sum}(n, m)) \doteq \mathrm{least}(m)$ [part 2, from 1].

4 $\mathrm{least}(\mathrm{sum}(m, n)) \doteq \mathrm{least}(n)$ [part 2, from 2].

5 $\mathrm{sum}(m, n) \doteq \mathrm{sum}(n, m)$ [C41, part 3].

6 $\mathrm{least}(m) \doteq \mathrm{least}(n)$ [equality, from 3, 4 and 5].

7 $P(m) \curlywedge P(n) \Rightarrow \mathrm{least}(m) \doteq \mathrm{least}(n)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

8 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends the scope of $m$ and $n$]. ∎

*Approach.* First, $m$ is $\mathrm{least}(m)$ or greater, by induction on $m.$ Then, by part 3, $\mathrm{least}(m)$ is
$\mathrm{least}(n).$

*Proof of part 4.* By N2, where $H(m)$ is: $m \doteq \mathrm{least}(m) \curlyvee m\text{ is greater than }\mathrm{least}(m).$

1 *Base.*

2 $0 \doteq \mathrm{least}(0)$ [definition of $\mathrm{least}$].

3 $H(0)$ [by $\curlyvee$ introduction, from above].

4 *Step.*

> 5 **Any** number $m.$
>
> > 6 **Suppose** $H(m)$ (the induction hypothesis).
> >
> > 7 $P(\mathrm{least}(m)) \curlyvee \sim\negthinspace P(\mathrm{least}(m))$ [the condition of C42].
> >
> > > 8 **Case** $P(\mathrm{least}(m)).$
> > >
> > > 9 $\mathrm{least}(m\texttt{+1}) \doteq \mathrm{least}(m)$ [definition of $\mathrm{least},$ from the case 8].
> > >
> > > > 10 **Case** $m \doteq \mathrm{least}(m).$
> > > >
> > > > 11 $m\texttt{+1}$ is greater than $m$ [C41, part 5].
> > > >
> > > > 12 $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [equality, from the case 10 and 11].
> > >
> > > > 13 **Case** $m$ is greater than $\mathrm{least}(m).$
> > > >
> > > > 14 $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [C41, part 6, from the case 13].
> > >
> > > 15 $m\texttt{+1}$ is greater than $\mathrm{least}(m)$ [by $\curlyvee$ elimination on the supposition 6, which ends 10 and 13].
> > >
> > > 16 $m\texttt{+1}$ is greater than $\mathrm{least}(m\texttt{+1})$ [equality, from 9 and 15].
> > >
> > > 17 $H(m\texttt{+1})$ [by $\curlyvee$ introduction, from above].
> >
> > > 18 **Case** $\sim\negthinspace P(\mathrm{least}(m)).$
> > >
> > > 19 $m\texttt{+1} \doteq \mathrm{least}(m\texttt{+1})$ [definition of $\mathrm{least},$ from the case 18].
> > >
> > > 20 $H(m\texttt{+1})$ [by $\curlyvee$ introduction, from above].
> >
> > 21 $H(m\texttt{+1})$ [by $\curlyvee$ elimination on 7, which ends 8 and 18].
>
> 22 $H(m) \Rightarrow H(m\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 6].

23 $\bigwedge m\ (H(m) \Rightarrow H(m\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 5].

24 $\bigwedge m\ H(m)$ [N2, from 3 and 23].

> 25 **Any** numbers $m$ and $n.$
>
> > 26 **Suppose** $P(m) \curlywedge P(n).$
> >
> > 27 $\mathrm{least}(m) \doteq \mathrm{least}(n)$ [part 3, from the supposition 26].
> >
> > 28 $m \doteq \mathrm{least}(m) \curlyvee m\text{ is greater than }\mathrm{least}(m)$ [by $\bigwedge$ elimination, from 24].
> >
> > 29 $m \doteq \mathrm{least}(n) \curlyvee m\text{ is greater than }\mathrm{least}(n)$ [equality, from 27 and 28].
>
> 30 $P(m) \curlywedge P(n) \Rightarrow m \doteq \mathrm{least}(n) \curlyvee m\text{ is greater than }\mathrm{least}(n)$ [by $\Rightarrow$ introduction, which ends 26].

31 This holds for all numbers $m$ and $n$ [by $\bigwedge$ introduction, which ends 25]. ∎

---

**What lies in a tuple.** $\mathrm{inside}(L)$ is the tuple of the components of $L,$ of the components of these
components, and so on. It is defined by C21:

- $\mathrm{inside}(\varepsilon) \doteq \varepsilon.$
- $\mathrm{inside}(Y :: L) \doteq Y :: \mathrm{inside}(L)$ if $Y$ is not a tuple.
- $\mathrm{inside}(Y :: L) \doteq Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ if $Y$ is a tuple.

That $X$ ***lies in*** $L$ means that $X$ is a component of $\mathrm{inside}(L).$ For example, $1,$ $(2, 3),$ $2$ and
$3$ lie in $(1, (2, 3)).$

**C43 (what lies in a tuple, a term and a statement).**

1. $Y$ *and everything in* $L$ *lie in* $Y :: L$: $Y$ lies in $Y :: L.$ $X\text{ lies in }L \Rightarrow X\text{ lies in }Y :: L.$
2. *Everything in the first component lies in the tuple:* If $Y$ is a tuple, then $X\text{ lies in }Y \Rightarrow X\text{ lies in }Y :: L.$
3. *Every component of* $L$ *lies in* $L.$
4. *Everything in a component lies in the tuple:* If $Y$ is a tuple and $Y \in L,$ then $X\text{ lies in }Y \Rightarrow X\text{ lies in }L.$
5. *Letters in a term:* If $Y$ is a term, and the letter $k$ stands in $Y,$ then $k \doteq Y \curlyvee k\text{ lies in }Y.$
6. *A free letter stands in the statement:* If $P$ is a statement, and the letter $k$ is free in $P,$ then $k$ stands in $P.$
7. *A letter that stands in a statement lies in it:* If $P$ is a statement, and the letter $k$ stands in $P,$ then $k$ lies in $P.$

*Approach.* Directly from the definition of $\mathrm{inside},$ with C22 and C27, part 1.

*Proof of part 1.* Let $X$ and $Y$ be anything, and $L$ any tuple.

1 $Y\text{ is a tuple} \curlyvee \sim\negthinspace (Y\text{ is a tuple})$ [G1].

> 2 **Case** $Y$ is a tuple.
>
> 3 $\mathrm{inside}(Y :: L) \doteq Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of $\mathrm{inside},$ from the case 2].
>
> 4 $Y \in Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [C22, part 1].
>
> 5 $Y$ lies in $Y :: L$ [definition of *lies in*, from 3 and 4].
>
> > 6 **Suppose** $X$ lies in $L.$
> >
> > 7 $X \in \mathrm{inside}(L)$ [definition of *lies in*, from the supposition 6].
> >
> > 8 $X \in \mathrm{inside}(Y) \curlyvee X \in \mathrm{inside}(L)$ [by $\curlyvee$ introduction, from above].
> >
> > 9 $X \in \mathrm{inside}(Y) \frown \mathrm{inside}(L)$ [C27, part 1, from right to left, from above].
> >
> > 10 $X \in Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [C22, part 2, from above].
> >
> > 11 $X$ lies in $Y :: L$ [definition of *lies in*, from 3 and 10].
>
> 12 $X\text{ lies in }L \Rightarrow X\text{ lies in }Y :: L$ [by $\Rightarrow$ introduction, which ends 6].
>
> 13 $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 5 and 12].

> 14 **Case** $\sim\negthinspace (Y\text{ is a tuple}).$
>
> 15 $\mathrm{inside}(Y :: L) \doteq Y :: \mathrm{inside}(L)$ [definition of $\mathrm{inside},$ from the case 14].
>
> 16 $Y \in Y :: \mathrm{inside}(L)$ [C22, part 1].
>
> 17 $Y$ lies in $Y :: L$ [definition of *lies in*, from 15 and 16].
>
> > 18 **Suppose** $X$ lies in $L.$
> >
> > 19 $X \in \mathrm{inside}(L)$ [definition of *lies in*, from the supposition 18].
> >
> > 20 $X \in Y :: \mathrm{inside}(L)$ [C22, part 2, from above].
> >
> > 21 $X$ lies in $Y :: L$ [definition of *lies in*, from 15 and 20].
>
> 22 $X\text{ lies in }L \Rightarrow X\text{ lies in }Y :: L$ [by $\Rightarrow$ introduction, which ends 18].
>
> 23 $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 17 and 22].

24 $Y$ lies in $Y :: L,$ and if $X$ lies in $L,$ then $X$ lies in $Y :: L$ [by $\curlyvee$ elimination on 1, which ends 2 and 14].

25 This holds for all $X,$ $Y$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

*Approach.* As for part 1.

*Proof of part 2.* Let $X$ be anything, and $Y$ and $L$ any tuples. Suppose that $X$ lies in $Y.$

1 $\mathrm{inside}(Y :: L) \doteq Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [definition of $\mathrm{inside},$ because $Y$ is a tuple].

2 $X \in \mathrm{inside}(Y)$ [definition of *lies in*, from the supposition of the proof].

3 $X \in \mathrm{inside}(Y) \curlyvee X \in \mathrm{inside}(L)$ [by $\curlyvee$ introduction, from above].

4 $X \in \mathrm{inside}(Y) \frown \mathrm{inside}(L)$ [C27, part 1, from right to left, from above].

5 $X \in Y :: (\mathrm{inside}(Y) \frown \mathrm{inside}(L))$ [C22, part 2, from above].

6 $X$ lies in $Y :: L$ [definition of *lies in*, from 1 and 5].

7 $X\text{ lies in }Y \Rightarrow X\text{ lies in }Y :: L$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

8 This holds for every $X$ and all tuples $Y$ and $L$ [by $\bigwedge$ introduction, which ends the scope of $X,$ $Y$ and $L$]. ∎

*Approach.* Induction on $L$ with C2 and part 1.

*Proof of part 3.* By C2, where $H(L)$ is: every component of $L$ lies in $L.$

1 *Base.*

2 $H(\varepsilon)$ [C23, part 1].

3 *Step.*

> 4 **Any** $Y$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 6 **Any** component $X$ of $L.$
> > >
> > > 7 $X$ lies in $L$ [by $\bigwedge$ elimination, from the supposition 5 and 6].
> > >
> > > 8 $X\text{ lies in }L \Rightarrow X\text{ lies in }Y :: L$ [part 1].
> > >
> > > 9 $X$ lies in $Y :: L$ [by $\Rightarrow$ elimination, from 8 and 7].
> >
> > 10 Every component of $L$ lies in $Y :: L$ [by $\bigwedge$ introduction, which ends 6].
> >
> > 11 $Y$ lies in $Y :: L$ [part 1].
> >
> > 12 $Y$ lies in $Y :: L,$ and every component of $L$ lies in $Y :: L$ [by $\curlywedge$ introduction, from 11 and 10].
> >
> > 13 $H(Y :: L)$ [C23, part 2, from right to left, from above].
>
> 14 $H(L) \Rightarrow H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 5].

15 $\bigwedge Y\ \bigwedge L\ (H(L) \Rightarrow H(Y :: L))$ [by $\bigwedge$ introduction, which ends 4].

16 $\bigwedge L\ H(L)$ [C2, from 2 and 15]. ∎

*Approach.* Induction on $L$ with C2. For the first component, this is part 2, and for the others, part 1.

*Proof of part 4.* By C2, where $H(L)$ is: for every component $Y$ of $L$ that is a tuple, everything that lies in $Y$
lies in $L.$

1 *Base.*

2 $H(\varepsilon)$ [C23, part 1].

3 *Step.*

> 4 **Any** $W$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > > 6 **Any** component $Y$ of $W :: L$ that is a tuple, and any $X$ that lies in $Y.$
> > >
> > > 7 $Y \doteq W \curlyvee Y \in L$ [T5, part 2, from left to right, from above].
> > >
> > > > 8 **Case** $Y \doteq W.$
> > > >
> > > > 9 $X$ lies in $Y :: L$ [part 2, from 6].
> > > >
> > > > 10 $X$ lies in $W :: L$ [equality, from the case 8 and 9].
> > >
> > > > 11 **Case** $Y \in L.$
> > > >
> > > > 12 $X$ lies in $L$ [by $\bigwedge$ elimination, twice, from the supposition 5, the case 11 and 6].
> > > >
> > > > 13 $X\text{ lies in }L \Rightarrow X\text{ lies in }W :: L$ [part 1].
> > > >
> > > > 14 $X$ lies in $W :: L$ [by $\Rightarrow$ elimination, from 13 and 12].
> > >
> > > 15 $X$ lies in $W :: L$ [by $\curlyvee$ elimination on 7, which ends 8 and 11].
> >
> > 16 $H(W :: L)$ [by $\bigwedge$ introduction, twice, which ends 6].
>
> 17 $H(L) \Rightarrow H(W :: L)$ [by $\Rightarrow$ introduction, which ends 5].

18 $\bigwedge W\ \bigwedge L\ (H(L) \Rightarrow H(W :: L))$ [by $\bigwedge$ introduction, which ends 4].

19 $\bigwedge L\ H(L)$ [C2, from 2 and 18]. ∎

*Approach.* Induction on components (C24). A letter that stands in $F :: L$ stands in a component of $L.$

*Proof of part 5.* Let $k$ be any letter for objects. The proof is by C24, where $H(Y)$ is: $Y\text{ is a term} \curlywedge k\text{ stands in }Y \Rightarrow k \doteq Y \curlyvee k\text{ lies in }Y.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y\text{ is a term} \curlywedge k\text{ stands in }Y.$
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $k \doteq Y$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the case 5].
> > > >
> > > > 7 $k \doteq Y \curlyvee k\text{ lies in }Y$ [by $\curlyvee$ introduction, from above].
> > >
> > > > 8 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > 10 $k$ stands in $Z$ for some component $Z$ of $L$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 9].
> > > > >
> > > > > > 11 **Some** component $Z$ of $L$ such that $k$ stands in $Z.$
> > > > > >
> > > > > > 12 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3 and on the choice in 11, then C36, part 3, from the choice in 9].
> > > > > >
> > > > > > 13 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 14 $Z \in F :: L$ [by $\curlywedge$ elimination on the choice in 11, then C22, part 2], so $Z \in Y$ [equality, from the choice in 9].
> > > > > >
> > > > > > 15 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 13 and 14].
> > > > > >
> > > > > > 16 $Z\text{ is a term} \curlywedge k\text{ stands in }Z$ [by $\curlywedge$ elimination on the choice in 11, then $\curlywedge$ introduction, from 12].
> > > > > >
> > > > > > 17 $k \doteq Z \curlyvee k\text{ lies in }Z$ [by $\Rightarrow$ elimination, from 15 and 16].
> > > > > >
> > > > > > > 18 **Case** $k \doteq Z.$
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
> > > > > > 24 $k \doteq Y \curlyvee k\text{ lies in }Y$ [by $\curlyvee$ introduction, from above].
> > > > >
> > > > > 25 $k \doteq Y \curlyvee k\text{ lies in }Y$ [by $\bigvee$ elimination on 10, which ends 11. The letter $Z$ is not free in this statement].
> > > >
> > > > 26 $k \doteq Y \curlyvee k\text{ lies in }Y$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 27 $k \doteq Y \curlyvee k\text{ lies in }Y$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 28 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 29 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

30 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

31 $H(Y)$ for every tuple $Y$ [C24, from above].

32 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Approach.* Induction on components (C24), for each form of a statement.

*Proof of part 6.* Let $k$ be any letter for objects. The proof is by C24, where $H(P)$ is: $P\text{ is a statement} \curlywedge k\text{ is free in }P \Rightarrow k\text{ stands in }P.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $P\text{ is a statement} \curlywedge k\text{ is free in }P.$
> > >
> > > 4 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P \doteq \sharp$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.4].
> > >
> > > > 5 **Case** $P$ is an equation.
> > > >
> > > > 6 $k$ stands in $P$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the case 5].
> > >
> > > > 7 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 8 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 9 $k\text{ is free in }Q \curlyvee k\text{ is free in }R$ [by $\curlywedge$ elimination on the supposition 3, then definition of *free in*, from the choice in 8].
> > > > >
> > > > > > 10 **Case** $k$ is free in $Q.$
> > > > > >
> > > > > > 11 $Q \in P$ [C22, parts 1 and 2, from the choice in 8].
> > > > > >
> > > > > > 12 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 8, then Definition 1.4].
> > > > > >
> > > > > > 13 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 11 and 12].
> > > > > >
> > > > > > 14 $Q\text{ is a statement} \curlywedge k\text{ is free in }Q$ [by $\curlywedge$ elimination on the choice in 8, then $\curlywedge$ introduction, from the case 10].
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
> > > > > 24 $Q \in P$ [C22, parts 1 and 2, from the choice in 22].
> > > > >
> > > > > 25 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 22, then Definition 1.4].
> > > > >
> > > > > 26 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 24 and 25].
> > > > >
> > > > > 27 $Q\text{ is a statement} \curlywedge k\text{ is free in }Q$ [by $\curlywedge$ elimination on the choice in 22, then $\curlywedge$ introduction, from 23].
> > > > >
> > > > > 28 $k$ stands in $Q$ [by $\Rightarrow$ elimination, from 26 and 27].
> > > > >
> > > > > 29 $k$ stands in $P$ [definition of *stands in*, from the choice in 22 and 28].
> > > >
> > > > 30 $k$ stands in $P$ [by $\bigvee$ elimination on the case 21, twice, which ends 22. The letters $j$ and $Q$ are not free in this statement].
> > >
> > > > 31 **Case** $P \doteq \sharp.$
> > > >
> > > > 32 $\sim\negthinspace (k\text{ is free in }P)$ [definition of *free in*, from the case 31].
> > > >
> > > > 33 $\sharp$ [by $\curlywedge$ elimination on the supposition 3, then $\Rightarrow$ elimination, from 32].
> > > >
> > > > 34 $k$ stands in $P$ [by $\sharp$ elimination, from above].
> > >
> > > 35 $k$ stands in $P$ [by $\curlyvee$ elimination on 4, three times, which ends 5, 7, 21 and 31].
> >
> > 36 $H(P)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 37 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

38 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

39 $H(P)$ for every tuple $P$ [C24, from above].

40 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Approach.* As for part 6. For an equation, part 5 is used.

*Proof of part 7.* Let $k$ be any letter for objects. The proof is by C24, where $H(P)$ is: $P\text{ is a statement} \curlywedge k\text{ stands in }P \Rightarrow k\text{ lies in }P.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $P\text{ is a statement} \curlywedge k\text{ stands in }P.$
> > >
> > > 4 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P \doteq \sharp$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.4].
> > >
> > > > 5 **Case** $P \doteq (X = Y)$ for some terms $X$ and $Y.$
> > > >
> > > > > 6 **Some** terms $X$ and $Y$ such that $P \doteq (X = Y).$
> > > > >
> > > > > 7 $k\text{ stands in }X \curlyvee k\text{ stands in }Y$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 6].
> > > > >
> > > > > > 8 **Case** $k$ stands in $X.$
> > > > > >
> > > > > > 9 $X \in P$ [C22, parts 1 and 2, from the choice in 6].
> > > > > >
> > > > > > 10 $X$ is a tuple [by $\curlywedge$ elimination on the choice in 6, then Definition 1.1].
> > > > > >
> > > > > > 11 $k \doteq X \curlyvee k\text{ lies in }X$ [by $\curlywedge$ elimination on the choice in 6, then part 5, from the case 8].
> > > > > >
> > > > > > > 12 **Case** $k \doteq X.$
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
> > > > > 24 $k\text{ stands in }Q \curlyvee k\text{ stands in }R$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 23].
> > > > >
> > > > > > 25 **Case** $k$ stands in $Q.$
> > > > > >
> > > > > > 26 $Q \in P$ [C22, parts 1 and 2, from the choice in 23].
> > > > > >
> > > > > > 27 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 23, then Definition 1.4].
> > > > > >
> > > > > > 28 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 26 and 27].
> > > > > >
> > > > > > 29 $Q\text{ is a statement} \curlywedge k\text{ stands in }Q$ [by $\curlywedge$ elimination on the choice in 23, then $\curlywedge$ introduction, from the case 25].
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
> > > > > 38 $k \doteq j \curlyvee k\text{ stands in }Q$ [by $\curlywedge$ elimination on the supposition 3, then definition of *stands in*, from the choice in 37].
> > > > >
> > > > > > 39 **Case** $k \doteq j.$
> > > > > >
> > > > > > 40 $j \in P$ [C22, parts 1 and 2, from the choice in 37].
> > > > > >
> > > > > > 41 $j$ lies in $P$ [part 3, from above].
> > > > > >
> > > > > > 42 $k$ lies in $P$ [equality, from the case 39 and 41].
> > > > >
> > > > > > 43 **Case** $k$ stands in $Q.$
> > > > > >
> > > > > > 44 $Q \in P$ [C22, parts 1 and 2, from the choice in 37].
> > > > > >
> > > > > > 45 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 37, then Definition 1.4].
> > > > > >
> > > > > > 46 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 44 and 45].
> > > > > >
> > > > > > 47 $Q\text{ is a statement} \curlywedge k\text{ stands in }Q$ [by $\curlywedge$ elimination on the choice in 37, then $\curlywedge$ introduction, from the case 43].
> > > > > >
> > > > > > 48 $k$ lies in $Q$ [by $\Rightarrow$ elimination, from 46 and 47].
> > > > > >
> > > > > > 49 $k$ lies in $P$ [part 4, from 44, 45 and 48].
> > > > >
> > > > > 50 $k$ lies in $P$ [by $\curlyvee$ elimination on 38, which ends 39 and 43].
> > > >
> > > > 51 $k$ lies in $P$ [by $\bigvee$ elimination on the case 36, twice, which ends 37. The letters $j$ and $Q$ are not free in this statement].
> > >
> > > > 52 **Case** $P \doteq \sharp.$
> > > >
> > > > 53 $\sim\negthinspace (k\text{ stands in }P)$ [definition of *stands in*, from the case 52].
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

60 $H(P)$ for every tuple $P$ [C24, from above].

61 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

---

**A number that is greater than every index.** $\mathrm{idx}(X)$ is the second component of $X$ (§1.1.5.3) if this is a
number, and $0$ otherwise. So $\mathrm{idx}((\varphi, n, K)) \doteq n.$ $\mathrm{above}(L)$ is defined by C21:
$\mathrm{above}(\varepsilon) \doteq 0,$ and
$\mathrm{above}(X :: L) \doteq \mathrm{sum}(\mathrm{idx}(X)\texttt{+1}, \mathrm{above}(L)).$

**Unused.** In C44, let $P$ be a statement $\bigwedge j\ Q$ or $\bigvee j\ Q,$ where $j$ is the letter
$(\varphi, m, K),$ and let $\sigma$ be a replacement. "The terms" are the terms $k[\sigma]$ for the letters $k$ that
are free in $P.$ A number $n$ is ***unused*** if the letter $(\varphi, n, K)$ stands neither in $Q$ nor in one of the
terms.

**C44 (there is always an unused index, and it can be found).**

1. For every letter $i$ for objects, it can be determined whether $i$ stands in one of the terms.
2. For every number $n,$ it can be determined whether $n$ is unused.
3. $\mathrm{above}(L)$ *is greater than every index in* $L$: $\mathrm{above}(L)$ is greater than $\mathrm{idx}(X)$ for every component $X$ of $L.$
4. *There is an unused number.*

*Approach.* Only letters that are free in $P$ matter, and they all lie in $P.$ So only the components of
$\mathrm{inside}(P)$ have to be examined (C30, part 6).

*Proof of part 1.* Let $i$ be any letter for objects. $P'(X)$ means: $X$ is a letter for objects that is free in $P,$
and $i$ stands in $X[\sigma].$

1 For every $X,$ it can be determined whether $P'(X)$ [C30, part 1, and C6, because the two parts of $P'(X)$ are defined by recursion (§1.1.5.7)].

2 It can be determined whether $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [C30, part 6, from above].

3 *From left to right.*

> 4 **Suppose** $P'(X)$ for some component $X$ of $\mathrm{inside}(P).$
>
> > 5 **Some** component $X$ of $\mathrm{inside}(P)$ such that $P'(X).$
> >
> > 6 $i$ stands in one of the terms [by $\curlywedge$ elimination on the choice in 5, then $\bigvee$ introduction, with $X$ for $k$].
>
> 7 $i$ stands in one of the terms [by $\bigvee$ elimination on the supposition 4, which ends 5. The letter $X$ is not free in this statement].

8 If $P'(X)$ for some component $X$ of $\mathrm{inside}(P),$ then $i$ stands in one of the terms [by $\Rightarrow$ introduction, which ends 4].

9 *From right to left.*

> 10 **Suppose** $i$ stands in one of the terms, which means: in $k[\sigma]$ for some letter $k$ that is free in $P.$
>
> > 11 **Some** letter $k$ that is free in $P$ such that $i$ stands in $k[\sigma].$
> >
> > 12 $k$ stands in $P$ [by $\curlywedge$ elimination on the choice in 11, then C43, part 6].
> >
> > 13 $k$ lies in $P$ [C43, part 7, from above].
> >
> > 14 $k \in \mathrm{inside}(P)$ [definition of *lies in*, from above].
> >
> > 15 $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\bigvee$ introduction, with $k$ for $X,$ from the choice in 11 and 14].
>
> 16 $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\bigvee$ elimination on the supposition 10, which ends 11. The letter $k$ is not free in this statement].

17 If $i$ stands in one of the terms, then $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ [by $\Rightarrow$ introduction, which ends 10].

18 $P'(X)$ for some component $X$ of $\mathrm{inside}(P)$ if and only if $i$ stands in one of the terms [by $\curlywedge$ introduction, from 8 and 17].

19 It can be determined whether $i$ stands in one of the terms [equivalence, from 2 and 18].

20 This holds for every letter $i$ for objects [by $\bigwedge$ introduction, which ends the scope of $i$]. ∎

*Approach.* *Unused* is built from statements that can be determined (C30).

*Proof of part 2.* Let $n$ be any number, and let $i$ be the letter $(\varphi, n, K).$

1 It can be determined whether $i$ stands in $Q$ [C6, because *stands in* is defined by recursion (§1.1.5.7)].

2 It can be determined whether $i$ does not stand in $Q$ [C30, part 4, from above].

3 It can be determined whether $i$ stands in one of the terms [part 1].

4 It can be determined whether $i$ does not stand in one of the terms [C30, part 4, from above].

5 It can be determined whether $n$ is unused [definition of *unused*, and C30, part 1, from 2 and 4].

6 This holds for every number $n$ [by $\bigwedge$ introduction, which ends the scope of $n$]. ∎

*Approach.* Induction on $L$ with C2. $\mathrm{above}(Y :: L)$ is a sum that is greater than the index of $Y$ and than
everything that $\mathrm{above}(L)$ is greater than (C41).

*Proof of part 3.* By C2, where $H(L)$ is the statement of part 3 for $L.$

1 *Base.*

2 $H(\varepsilon)$ [C23, part 1].

3 *Step.*

> 4 **Any** $Y$ and any tuple $L.$
>
> > 5 **Suppose** $H(L)$ (the induction hypothesis).
> >
> > 6 $\mathrm{above}(Y :: L) \doteq \mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ [definition of $\mathrm{above}$].
> >
> > 7 $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ is greater than $\mathrm{idx}(Y)$ [C41, part 8].
> >
> > 8 $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(Y)$ [equality, from 6 and 7].
> >
> > > 9 **Any** component $X$ of $L.$
> > >
> > > 10 $\mathrm{above}(L)$ is greater than $\mathrm{idx}(X)$ [by $\bigwedge$ elimination, from the supposition 5 and 9].
> > >
> > > 11 $\mathrm{sum}(\mathrm{idx}(Y)\texttt{+1}, \mathrm{above}(L))$ is greater than $\mathrm{idx}(X)$ [C41, part 7, from above].
> > >
> > > 12 $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(X)$ [equality, from 6 and 11].
> >
> > 13 This holds for every component $X$ of $L$ [by $\bigwedge$ introduction, which ends 9].
> >
> > 14 $\mathrm{above}(Y :: L)$ is greater than $\mathrm{idx}(Y),$ and it is greater than $\mathrm{idx}(X)$ for every component $X$ of $L$ [by $\curlywedge$ introduction, from 8 and 13].
> >
> > 15 $H(Y :: L)$ [C23, part 2, from right to left, from above].
>
> 16 $H(L) \Rightarrow H(Y :: L)$ [by $\Rightarrow$ introduction, which ends 5].

17 $\bigwedge Y\ \bigwedge L\ (H(L) \Rightarrow H(Y :: L))$ [by $\bigwedge$ introduction, which ends 4].

18 $\bigwedge L\ H(L)$ [C2, from 2 and 17]. ∎

*Approach.* The number above all indices in $P$ and $\sigma$ is unused: a letter that stands in $Q$ or in one of the
terms lies in $P$ or in $\sigma,$ and so its index is smaller.

*Proof of part 4.* $W \doteq \mathrm{inside}(P) \frown \mathrm{inside}(\sigma),$ $n \doteq \mathrm{above}(W),$ and $i$ is the letter
$(\varphi, n, K).$

1 *The letter* $i$ *is new.*

> 2 **Suppose** $i \in W.$
>
> 3 $\mathrm{above}(W)$ is greater than $\mathrm{idx}(i)$ [part 3, from the supposition 2].
>
> 4 $\mathrm{idx}(i) \doteq n$ [definition of $\mathrm{idx}$].
>
> 5 $n$ is greater than $n$ [equality, from 3 and 4, because $n$ is $\mathrm{above}(W)$].
>
> 6 $n \mathrel{\sim\doteq} n$ [C41, part 4, from above].
>
> 7 $n \doteq n$ [equality].
>
> 8 $\sharp$ [by $\Rightarrow$ elimination, from 6 and 7].

9 $\sim\negthinspace (i \in W)$ [by $\Rightarrow$ introduction, which ends 2].

10 $i \in W \Leftrightarrow i \in \mathrm{inside}(P) \curlyvee i \in \mathrm{inside}(\sigma)$ [C27, part 1].

11 It is not true that $i$ is a component of $\mathrm{inside}(P)$ or of $\mathrm{inside}(\sigma)$ [equivalence, from 9 and 10].

12 $\sim\negthinspace (i\text{ lies in }P) \curlywedge \sim\negthinspace (i\text{ lies in }\sigma)$ [definition of *lies in*, and C31, part 1, from left to right, from above].

13 *The statement* $Q.$

> 14 **Suppose** $i$ stands in $Q.$
>
> 15 $Q$ is a statement, a tuple and a component of $P$ [Definition 1.4, and C22, parts 1 and 2].
>
> 16 $i$ lies in $Q$ [by $\curlywedge$ elimination on 15, then C43, part 7, from the supposition 14].
>
> 17 $i$ lies in $P$ [by $\curlywedge$ elimination on 15, then C43, part 4, from 16].
>
> 18 $\sharp$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from 17].

19 $\sim\negthinspace (i\text{ stands in }Q)$ [by $\Rightarrow$ introduction, which ends 14].

20 *The terms.*

> 21 **Suppose** $i$ stands in one of the terms, which means: in $k[\sigma]$ for some letter $k$ that is free in $P.$
>
> > 22 **Some** letter $k$ that is free in $P$ such that $i$ stands in $k[\sigma].$
> >
> > 23 $\mathrm{lookup}(k, \sigma) \doteq 0 \curlyvee \bigvee X\ (\mathrm{lookup}(k, \sigma) \doteq (k, X) \curlywedge (k, X) \in \sigma)$ [definition of *replacement*, and C27, part 3].
> >
> > > 24 **Case** $\mathrm{lookup}(k, \sigma) \doteq 0.$
> > >
> > > 25 $k[\sigma] \doteq k$ [definition of $Y[\sigma],$ from the case 24].
> > >
> > > 26 $i$ stands in $k$ [by $\curlywedge$ elimination on the choice in 22, then equality, from 25].
> > >
> > > 27 $i \doteq k$ [definition of *stands in*, from above].
> > >
> > > 28 $k$ stands in $P$ [by $\curlywedge$ elimination on the choice in 22, then C43, part 6].
> > >
> > > 29 $k$ lies in $P$ [C43, part 7, from above].
> > >
> > > 30 $i$ lies in $P$ [equality, from 27 and 29].
> > >
> > > 31 $\sharp$ [by $\curlywedge$ elimination on 12, then $\Rightarrow$ elimination, from 30].
> >
> > > 32 **Case** $\bigvee X\ (\mathrm{lookup}(k, \sigma) \doteq (k, X) \curlywedge (k, X) \in \sigma).$
> > >
> > > > 33 **Some** $X$ such that $\mathrm{lookup}(k, \sigma) \doteq (k, X) \curlywedge (k, X) \in \sigma.$
> > > >
> > > > 34 $k[\sigma] \doteq X$ [by $\curlywedge$ elimination on the choice in 33, then definition of $Y[\sigma]$].
> > > >
> > > > 35 $i$ stands in $X$ [by $\curlywedge$ elimination on the choice in 22, then equality, from 34].
> > > >
> > > > 36 $X$ is a term [by $\curlywedge$ elimination on the choice in 33, then definition of *replacement*].
> > > >
> > > > 37 $X$ is a tuple [Definition 1.1, from above].
> > > >
> > > > 38 $X \in (k, X)$ [C22, parts 1 and 2].
> > > >
> > > > 39 $i \doteq X \curlyvee i\text{ lies in }X$ [C43, part 5, from 35 and 36].
> > > >
> > > > > 40 **Case** $i \doteq X.$
> > > > >
> > > > > 41 $X$ lies in $(k, X)$ [C43, part 3, from 38].
> > > > >
> > > > > 42 $i$ lies in $(k, X)$ [equality, from the case 40 and 41].
> > > >
> > > > > 43 **Case** $i$ lies in $X.$
> > > > >
> > > > > 44 $i$ lies in $(k, X)$ [C43, part 4, from 37, 38 and the case 43].
> > > >
> > > > 45 $i$ lies in $(k, X)$ [by $\curlyvee$ elimination on 39, which ends 40 and 43].
> > > >
> > > > 46 $i$ lies in $\sigma$ [by $\curlywedge$ elimination on the choice in 33, then C43, part 4, from 45].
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

#### 1.1.9.6 Substitution

**Definition 1.5 (substitution).** Let $\sigma$ be a replacement (§1.1.7.6). The statement $P[\sigma]$ is
defined by recursion on components [C25], with $\sigma$ as the second argument. It depends on the form of $P$:

- *An equation* $X = Y.$ $P[\sigma]$ is $X[\sigma] = Y[\sigma].$
- *A conjunction, a disjunction or an implication.* $\sigma$ is carried out in both of the statements of which $P$ is built.
- $\bigwedge j\ Q.$ $P[\sigma]$ is $\bigwedge i\ Q[(j, i) :: \sigma].$ The pair $(j, i)$ stands first. So $j$ is replaced by $i$ in $Q,$ even if $\sigma$ has a pair for $j$ too. The letter $i$ is chosen so that no letter in a term that is put in becomes bound. These terms are $k[\sigma]$ for the letters $k$ that are free in $P$:
  - If $j$ stands in none of these terms, then $i$ is $j.$ Whether this is so can be determined [C44, part 1].
  - Otherwise, $i$ is $j$ with another index. It is the smallest index for which $i$ stands neither in $Q$ nor in any of these terms. There is such an index [C44, part 4], and the smallest one is found by trying $0,$ $1,$ $2,$ and so on [C42, and C44, part 2].
- $\bigvee j\ Q.$ The same holds with $\bigvee$ for $\bigwedge.$
- $\sharp.$ $P[\sigma]$ is $\sharp.$

For $\bigwedge j\ Q$ and $\bigvee j\ Q,$ the value for $Q$ is used with the second argument $(j, i) :: \sigma.$ So in C25, $b(P, \sigma)$ is
$(j, i) :: \sigma$ for these two forms, and $\sigma$ for the others.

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

**C45 (substitution in a statement gives a statement).**
$P \text{ is a statement} \curlywedge \sigma \text{ is a replacement} \Rightarrow P[\sigma] \text{ is a statement}.$

*Approach.* Induction on components (C24), for all $\sigma$ at once, because $\sigma$ changes under $\bigwedge$ and $\bigvee.$ Each form
of a statement is treated separately.

*Proof.* By C24, where $H(P)$ is: for every replacement $\sigma,$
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
> > > > > > 8 $X[\sigma]$ is a term of the same kind as $X$ [by $\curlywedge$ elimination on the choice in 7, then C37, part 2].
> > > > > >
> > > > > > 9 $Y[\sigma]$ is a term of the same kind as $Y$ [by $\curlywedge$ elimination on the choice in 7, then C37, part 2].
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
> > > > > > 17 $Q \in P$ [by $\curlywedge$ elimination on the choice in 16, then C22, parts 1 and 2].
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
> > > > > > 31 $Q \in P$ [by $\curlywedge$ elimination on the choice in 28, then C22, parts 1 and 2].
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

48 $H(P)$ for every tuple $P$ [C24, from above]. ∎

#### 1.1.9.7 Facts about substitution

**C46 (only the letters that occur matter for a replacement).** Let $\sigma$ and $\tau$ be replacements, $Y$ a term,
and $P$ a statement.

1. *Terms:* If $k[\sigma] \doteq k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma] \doteq Y[\tau].$
2. *Statements:* If $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma] \doteq P[\tau].$
3. *The empty replacement changes nothing:* $Y[\varepsilon] \doteq Y,$ and $P[\varepsilon] \doteq P.$
4. *Replacing a letter that is not free changes nothing:* If $k$ is not free in $P,$ then $P[X/k] \doteq P.$

*Approach.* Induction on components (C24). A letter is treated by the supposition, and $F :: L$ by its components.

*Proof of part 1.* Let $\sigma$ and $\tau$ be any replacements. The proof is by C24, where $H(Y)$ is: if $Y$ is a term, and $k[\sigma] \doteq k[\tau]$ for every letter $k$ that stands in $Y,$ then $Y[\sigma] \doteq Y[\tau].$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term, and that $k[\sigma] \doteq k[\tau]$ for every letter $k$ that stands in $Y.$
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [by $\curlywedge$ elimination on the supposition 3, then Definition 1.1].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $Y$ stands in $Y$ [definition of *stands in*].
> > > >
> > > > 7 $Y[\sigma] \doteq Y[\tau]$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, with $Y$ for $k,$ from 6].
> > >
> > > > 8 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > > 10 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 11 $Z$ is a term [by $\curlywedge$ elimination on the supposition 3, then C36, part 3, from the choice in 9 and 10].
> > > > > >
> > > > > > 12 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 13 Every letter that stands in $Z$ stands in $Y$ [definition of *stands in*, from the choice in 9 and 10].
> > > > > >
> > > > > > > 14 **Any** letter $k$ that stands in $Z.$
> > > > > > >
> > > > > > > 15 $k$ stands in $Y$ [by $\bigwedge$ elimination, from 13 and 14].
> > > > > > >
> > > > > > > 16 $k[\sigma] \doteq k[\tau]$ [by $\curlywedge$ elimination on the supposition 3, then $\bigwedge$ elimination, from 15].
> > > > > >
> > > > > > 17 $k[\sigma] \doteq k[\tau]$ for every letter $k$ that stands in $Z$ [by $\bigwedge$ introduction, which ends 14].
> > > > > >
> > > > > > 18 $Z \in F :: L$ [C22, part 2, from 10], so $Z \in Y$ [equality, from the choice in 9].
> > > > > >
> > > > > > 19 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 12 and 18].
> > > > > >
> > > > > > 20 $Z$ is a term, and $k[\sigma] \doteq k[\tau]$ for every letter $k$ that stands in $Z$ [by $\curlywedge$ introduction, from 11 and 17].
> > > > > >
> > > > > > 21 $Z[\sigma] \doteq Z[\tau]$ [by $\Rightarrow$ elimination, from 19 and 20].
> > > > >
> > > > > 22 $Z[\sigma] \doteq Z[\tau]$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > > > >
> > > > > 23 $L[\sigma] \doteq L[\tau]$ [C26, part 1, from above].
> > > > >
> > > > > 24 $Y[\sigma] \doteq Y[\tau]$ [definition of $Y[\sigma],$ from the choice in 9 and 23].
> > > >
> > > > 25 $Y[\sigma] \doteq Y[\tau]$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 26 $Y[\sigma] \doteq Y[\tau]$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 27 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 28 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

29 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

30 $H(Y)$ for every tuple $Y$ [C24, from above].

31 This holds for all replacements $\sigma$ and $\tau$ [by $\bigwedge$ introduction, which ends the scope of $\sigma$ and $\tau$]. ∎

*Approach.* Induction on components (C24), for all $\sigma$ and $\tau$ at once, because they change under $\bigwedge$
and $\bigvee.$ There, the new letter $i$ is the same for both, and the pair $(j, i)$ stands first in both.

*Proof of part 2.* By C24, where $H(P)$ is: for all replacements $\sigma$ and $\tau,$ if $P$ is a statement, and $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma] \doteq P[\tau].$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Any** replacements $\sigma$ and $\tau.$
> > >
> > > > 4 **Suppose** $P$ is a statement, and that $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $P.$
> > > >
> > > > 5 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P \doteq \sharp$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.4].
> > > >
> > > > > 6 **Case** $P \doteq (X = Y)$ for some terms $X$ and $Y.$
> > > > >
> > > > > > 7 **Some** terms $X$ and $Y$ such that $P \doteq (X = Y).$
> > > > > >
> > > > > > 8 Every letter that stands in $X$ is free in $P$ [definition of *free in*, from the choice in 7].
> > > > > >
> > > > > > > 9 **Any** letter $k$ that stands in $X.$
> > > > > > >
> > > > > > > 10 $k$ is free in $P$ [by $\bigwedge$ elimination, from 8 and 9].
> > > > > > >
> > > > > > > 11 $k[\sigma] \doteq k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 10].
> > > > > >
> > > > > > 12 $k[\sigma] \doteq k[\tau]$ for every letter $k$ that stands in $X$ [by $\bigwedge$ introduction, which ends 9].
> > > > > >
> > > > > > 13 $X[\sigma] \doteq X[\tau]$ [part 1, from above].
> > > > > >
> > > > > > 14 $Y[\sigma] \doteq Y[\tau]$ [the steps 8 to 13, with $Y$ for $X$].
> > > > > >
> > > > > > 15 $P[\sigma] \doteq P[\tau]$ [Definition 1.5, from the choice in 7, 13 and 14].
> > > > >
> > > > > 16 $P[\sigma] \doteq P[\tau]$ [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $X$ and $Y$ are not free in this statement].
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
> > > > > > > 22 $k[\sigma] \doteq k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 21].
> > > > > >
> > > > > > 23 $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, which ends 20].
> > > > > >
> > > > > > 24 $Q \in P$ [C22, parts 1 and 2, from the choice in 18].
> > > > > >
> > > > > > 25 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 18, then Definition 1.4].
> > > > > >
> > > > > > 26 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 24 and 25].
> > > > > >
> > > > > > 27 If $Q$ is a statement, and $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $Q,$ then $Q[\sigma] \doteq Q[\tau]$ [by $\bigwedge$ elimination, twice, from above].
> > > > > >
> > > > > > 28 $Q$ is a statement, and $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $Q$ [by $\curlywedge$ elimination on the choice in 18, then $\curlywedge$ introduction, from 23].
> > > > > >
> > > > > > 29 $Q[\sigma] \doteq Q[\tau]$ [by $\Rightarrow$ elimination, from 27 and 28].
> > > > > >
> > > > > > 30 $R[\sigma] \doteq R[\tau]$ [the steps 19 to 29, with $R$ for $Q$].
> > > > > >
> > > > > > 31 $P[\sigma] \doteq P[\tau]$ [Definition 1.5, from the choice in 18, 29 and 30].
> > > > >
> > > > > 32 $P[\sigma] \doteq P[\tau]$ [by $\bigvee$ elimination on the case 17, twice, which ends 18. The letters $Q$ and $R$ are not free in this statement].
> > > >
> > > > > 33 **Case** $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
> > > > >
> > > > > > 34 **Some** letter $j$ and some statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
> > > > > >
> > > > > > 35 The letter $i$ is the same for $\sigma$ and for $\tau$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.5, from the choice in 34].
> > > > > >
> > > > > > > 36 **Any** letter $k$ that is free in $Q.$
> > > > > > >
> > > > > > > 37 $k \doteq j \curlyvee k \mathrel{\sim\doteq} j$ [C6].
> > > > > > >
> > > > > > > > 38 **Case** $k \doteq j.$
> > > > > > > >
> > > > > > > > 39 $k[(j, i) :: \sigma] \doteq i$ [definition of $Y[\sigma],$ from the case 38].
> > > > > > > >
> > > > > > > > 40 $k[(j, i) :: \tau] \doteq i$ [definition of $Y[\sigma],$ from the case 38].
> > > > > > > >
> > > > > > > > 41 $k[(j, i) :: \sigma] \doteq k[(j, i) :: \tau]$ [equality, from 39 and 40].
> > > > > > >
> > > > > > > > 42 **Case** $k \mathrel{\sim\doteq} j.$
> > > > > > > >
> > > > > > > > 43 $k$ is free in $P$ [definition of *free in*, from the choice in 34, 36 and the case 42].
> > > > > > > >
> > > > > > > > 44 $k[\sigma] \doteq k[\tau]$ [by $\curlywedge$ elimination on the supposition 4, then $\bigwedge$ elimination, from 43].
> > > > > > > >
> > > > > > > > 45 $k[(j, i) :: \sigma] \doteq k[\sigma]$ [definition of $Y[\sigma],$ from the case 42].
> > > > > > > >
> > > > > > > > 46 $k[(j, i) :: \tau] \doteq k[\tau]$ [definition of $Y[\sigma],$ from the case 42].
> > > > > > > >
> > > > > > > > 47 $k[(j, i) :: \sigma] \doteq k[(j, i) :: \tau]$ [equality, from 44, 45 and 46].
> > > > > > >
> > > > > > > 48 $k[(j, i) :: \sigma] \doteq k[(j, i) :: \tau]$ [by $\curlyvee$ elimination on 37, which ends 38 and 42].
> > > > > >
> > > > > > 49 This holds for every letter $k$ that is free in $Q$ [by $\bigwedge$ introduction, which ends 36].
> > > > > >
> > > > > > 50 $Q \in P$ [C22, parts 1 and 2, from the choice in 34].
> > > > > >
> > > > > > 51 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 34, then Definition 1.4].
> > > > > >
> > > > > > 52 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 50 and 51].
> > > > > >
> > > > > > 53 If $Q$ is a statement, and $k[(j, i) :: \sigma] \doteq k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q,$ then $Q[(j, i) :: \sigma] \doteq Q[(j, i) :: \tau]$ [by $\bigwedge$ elimination, twice, with $(j, i) :: \sigma$ for $\sigma$ and $(j, i) :: \tau$ for $\tau,$ from above, because $i$ has the kind of $j$ by Definition 1.5 and the choice in 34].
> > > > > >
> > > > > > 54 $Q$ is a statement, and $k[(j, i) :: \sigma] \doteq k[(j, i) :: \tau]$ for every letter $k$ that is free in $Q$ [by $\curlywedge$ elimination on the choice in 34, then $\curlywedge$ introduction, from 49].
> > > > > >
> > > > > > 55 $Q[(j, i) :: \sigma] \doteq Q[(j, i) :: \tau]$ [by $\Rightarrow$ elimination, from 53 and 54].
> > > > > >
> > > > > > 56 $P[\sigma] \doteq P[\tau]$ [Definition 1.5, from the choice in 34, 35 and 55].
> > > > >
> > > > > 57 $P[\sigma] \doteq P[\tau]$ [by $\bigvee$ elimination on the case 33, twice, which ends 34. The letters $j$ and $Q$ are not free in this statement].
> > > >
> > > > > 58 **Case** $P \doteq \sharp.$
> > > > >
> > > > > 59 $P[\sigma] \doteq \sharp$ [Definition 1.5, from the case 58].
> > > > >
> > > > > 60 $P[\tau] \doteq \sharp$ [Definition 1.5, from the case 58].
> > > > >
> > > > > 61 $P[\sigma] \doteq P[\tau]$ [equality, from 59 and 60].
> > > >
> > > > 62 $P[\sigma] \doteq P[\tau]$ [by $\curlyvee$ elimination on 5, three times, which ends 6, 17, 33 and 58].
> > >
> > > 63 If $P$ is a statement, and $k[\sigma] \doteq k[\tau]$ for every letter $k$ that is free in $P,$ then $P[\sigma] \doteq P[\tau]$ [by $\Rightarrow$ introduction, which ends 4].
> >
> > 64 $H(P)$ [by $\bigwedge$ introduction, which ends 3].
>
> 65 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

66 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

67 $H(P)$ for every tuple $P$ [C24, from above]. ∎

*Approach.* Induction on components (C24). The lookup in $\varepsilon$ gives $0,$ so a letter stays as it is.

*Proof of part 3, for terms.* By C24, where $H(Y)$ is: $Y\text{ is a term} \Rightarrow Y[\varepsilon] \doteq Y.$

> 1 **Any** tuple $Y.$
>
> > 2 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $Y$ is a term.
> > >
> > > 4 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [Definition 1.1, from the supposition 3].
> > >
> > > > 5 **Case** $Y$ is a letter for objects.
> > > >
> > > > 6 $\mathrm{lookup}(Y, \varepsilon) \doteq 0$ [definition of $\mathrm{lookup}$].
> > > >
> > > > 7 $Y[\varepsilon] \doteq Y$ [definition of $Y[\sigma],$ from 6 and the case 5].
> > >
> > > > 8 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 9 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > > 10 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 11 $Z$ is a term [C36, part 3, from the supposition 3, the choice in 9 and 10].
> > > > > >
> > > > > > 12 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 13 $Z \in F :: L$ [C22, part 2, from 10], so $Z \in Y$ [equality, from the choice in 9].
> > > > > >
> > > > > > 14 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 2, 12 and 13].
> > > > > >
> > > > > > 15 $Z[\varepsilon] \doteq Z$ [by $\Rightarrow$ elimination, from 14 and 11].
> > > > >
> > > > > 16 $Z[\varepsilon] \doteq Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 10].
> > > > >
> > > > > 17 $L[\varepsilon] \doteq L$ [C26, part 2, from above].
> > > > >
> > > > > 18 $Y[\varepsilon] \doteq Y$ [definition of $Y[\sigma],$ from the choice in 9 and 17].
> > > >
> > > > 19 $Y[\varepsilon] \doteq Y$ [by $\bigvee$ elimination on the case 8, twice, which ends 9. The letters $F$ and $L$ are not free in this statement].
> > >
> > > 20 $Y[\varepsilon] \doteq Y$ [by $\curlyvee$ elimination on 4, which ends 5 and 8].
> >
> > 21 $H(Y)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 22 If $H(Z)$ for every component $Z$ of $Y$ that is a tuple, then $H(Y)$ [by $\Rightarrow$ introduction, which ends 2].

23 This holds for every tuple $Y$ [by $\bigwedge$ introduction, which ends 1].

24 $H(Y)$ for every tuple $Y$ [C24, from above]. ∎

*Approach.* Induction on components (C24). Under $\bigwedge$ and $\bigvee,$ $i$ is $j,$ and by part 2, the replacement
$(j, j)$ acts like $\varepsilon.$

*Proof of part 3, for statements.* By C24, where $H(P)$ is: $P\text{ is a statement} \Rightarrow P[\varepsilon] \doteq P.$

> 1 **Any** tuple $P.$
>
> > 2 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 3 **Suppose** $P$ is a statement.
> > >
> > > 4 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some $j$ and $Q,$ or $P \doteq \sharp$ [Definition 1.4, from the supposition 3].
> > >
> > > > 5 **Case** $P \doteq (X = Y)$ for some terms $X$ and $Y.$
> > > >
> > > > > 6 **Some** terms $X$ and $Y$ such that $P \doteq (X = Y).$
> > > > >
> > > > > 7 $X[\varepsilon] \doteq X$ [part 3, for terms].
> > > > >
> > > > > 8 $Y[\varepsilon] \doteq Y$ [part 3, for terms].
> > > > >
> > > > > 9 $P[\varepsilon] \doteq P$ [Definition 1.5, from the choice in 6, 7 and 8].
> > > >
> > > > 10 $P[\varepsilon] \doteq P$ [by $\bigvee$ elimination on the case 5, twice, which ends 6. The letters $X$ and $Y$ are not free in this statement].
> > >
> > > > 11 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 12 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 13 $Q \in P$ [C22, parts 1 and 2, from the choice in 12].
> > > > >
> > > > > 14 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 12, then Definition 1.4].
> > > > >
> > > > > 15 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 13 and 14].
> > > > >
> > > > > 16 $Q[\varepsilon] \doteq Q$ [by $\curlywedge$ elimination on the choice in 12, then $\Rightarrow$ elimination, from 15].
> > > > >
> > > > > 17 $R[\varepsilon] \doteq R$ [the steps 13 to 16, with $R$ for $Q$].
> > > > >
> > > > > 18 $P[\varepsilon] \doteq P$ [Definition 1.5, from the choice in 12, 16 and 17].
> > > >
> > > > 19 $P[\varepsilon] \doteq P$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $Q$ and $R$ are not free in this statement].
> > >
> > > > 20 **Case** $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q$ for some letter $j$ and some statement $Q.$
> > > >
> > > > > 21 **Some** letter $j$ and some statement $Q$ such that $P$ is $\bigwedge j\ Q$ or $\bigvee j\ Q.$
> > > > >
> > > > > 22 $\sim\negthinspace (j\text{ is free in }P)$ [definition of *free in*, from the choice in 21].
> > > > >
> > > > > > 23 **Any** letter $k$ that is free in $P.$
> > > > > >
> > > > > > 24 $k \mathrel{\sim\doteq} j$ [C5, part 2, for the statement that $X$ is free in $P,$ from 23 and 22].
> > > > > >
> > > > > > 25 $j \mathrel{\sim\doteq} k$ [C5, part 1, from above].
> > > > > >
> > > > > > 26 $\sim\negthinspace (j\text{ stands in }k)$ [definition of *stands in*, from above].
> > > > > >
> > > > > > 27 $k[\varepsilon] \doteq k$ [part 3, for terms].
> > > > > >
> > > > > > 28 $\sim\negthinspace (j\text{ stands in }k[\varepsilon])$ [equality, from 26 and 27].
> > > > >
> > > > > 29 This holds for every letter $k$ that is free in $P$ [by $\bigwedge$ introduction, which ends 23].
> > > > >
> > > > > 30 The letter $i$ is $j$ [Definition 1.5, from the choice in 21 and 29].
> > > > >
> > > > > > 31 **Any** letter $k$ for objects.
> > > > > >
> > > > > > 32 $j \doteq k \curlyvee j \mathrel{\sim\doteq} k$ [C6].
> > > > > >
> > > > > > > 33 **Case** $j \doteq k.$
> > > > > > >
> > > > > > > 34 $k[(j, j) :: \varepsilon] \doteq j$ [definition of $Y[\sigma],$ from the case 33].
> > > > > > >
> > > > > > > 35 $k[\varepsilon] \doteq k$ [part 3, for terms].
> > > > > > >
> > > > > > > 36 $k[(j, j) :: \varepsilon] \doteq k[\varepsilon]$ [equality, from 34, 35 and the case 33].
> > > > > >
> > > > > > > 37 **Case** $j \mathrel{\sim\doteq} k.$
> > > > > > >
> > > > > > > 38 $k[(j, j) :: \varepsilon] \doteq k[\varepsilon]$ [definition of $Y[\sigma],$ from the case 37].
> > > > > >
> > > > > > 39 $k[(j, j) :: \varepsilon] \doteq k[\varepsilon]$ [by $\curlyvee$ elimination on 32, which ends 33 and 37].
> > > > >
> > > > > 40 This holds for every letter $k$ for objects [by $\bigwedge$ introduction, which ends 31].
> > > > >
> > > > > 41 $Q[(j, j) :: \varepsilon] \doteq Q[\varepsilon]$ [by $\curlywedge$ elimination on the choice in 21, then part 2, from 40].
> > > > >
> > > > > 42 $Q \in P$ [C22, parts 1 and 2, from the choice in 21].
> > > > >
> > > > > 43 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 21, then Definition 1.4].
> > > > >
> > > > > 44 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 2, 42 and 43].
> > > > >
> > > > > 45 $Q[\varepsilon] \doteq Q$ [by $\curlywedge$ elimination on the choice in 21, then $\Rightarrow$ elimination, from 44].
> > > > >
> > > > > 46 $P[\varepsilon] \doteq P$ [Definition 1.5, from the choice in 21, 30, 41 and 45].
> > > >
> > > > 47 $P[\varepsilon] \doteq P$ [by $\bigvee$ elimination on the case 20, twice, which ends 21. The letters $j$ and $Q$ are not free in this statement].
> > >
> > > > 48 **Case** $P \doteq \sharp.$
> > > >
> > > > 49 $P[\varepsilon] \doteq \sharp$ [Definition 1.5, from the case 48].
> > > >
> > > > 50 $P[\varepsilon] \doteq P$ [equality, from 49 and the case 48].
> > >
> > > 51 $P[\varepsilon] \doteq P$ [by $\curlyvee$ elimination on 4, three times, which ends 5, 11, 20 and 48].
> >
> > 52 $H(P)$ [by $\Rightarrow$ introduction, which ends 3].
>
> 53 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 2].

54 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 1].

55 $H(P)$ for every tuple $P$ [C24, from above]. ∎

*Approach.* By part 2, $[X/k]$ acts on $P$ like the empty replacement, and by part 3, this one changes nothing.

*Proof of part 4.* Let $P$ be any statement, $k$ any letter for objects, and $X$ any term of the kind of $k.$ Suppose that $\sim\negthinspace (k\text{ is free in }P).$

> 1 **Any** letter $j$ that is free in $P.$
>
> 2 $j \mathrel{\sim\doteq} k$ [C5, part 2, for the statement that $X$ is free in $P,$ from 1 and the supposition of the proof].
>
> 3 $j[X/k] \doteq j[\varepsilon]$ [definition of $Y[\sigma],$ and C5, part 1, from above].

4 $j[X/k] \doteq j[\varepsilon]$ for every letter $j$ that is free in $P$ [by $\bigwedge$ introduction, which ends 1].

5 $P[X/k] \doteq P[\varepsilon]$ [part 2, from above].

6 $P[\varepsilon] \doteq P$ [part 3, for statements].

7 $P[X/k] \doteq P$ [equality, from 5 and 6].

8 $\sim\negthinspace (k\text{ is free in }P) \Rightarrow P[X/k] \doteq P$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 This holds for all $P,$ $k$ and $X$ [by $\bigwedge$ introduction, which ends the scope of $P,$ $k$ and $X$]. ∎

---

**C47 (exchanging a letter and back changes nothing if the new letter does not occur).** Let $j$ and $k$ be different
letters for objects of the same kind.

1. *Terms:* If $j$ does not stand in the term $Y,$ then $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j] \doteq Y.$
2. *Statements:* If $j$ does not stand in the statement $P,$ then $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j] \doteq P.$

*Approach.* Induction on components (C24). For the letter $k,$ the result of the first replacement is $j,$ and the
second one gives $k$ again. Any other letter stays as it is.

*Proof of part 1.* Let $j$ and $k$ be any letters for objects of the same kind. "The assertion" means: $k$ does not stand in $Y[j/k],$ and $Y[j/k][k/j] \doteq Y.$ The proof is by C24, where $H(Y)$ is: if $Y$ is a term, and $j$ does not stand in $Y,$ then the assertion. Suppose that $j \mathrel{\sim\doteq} k.$

1 $k \mathrel{\sim\doteq} j$ [C5, part 1, from the supposition of the proof].

> 2 **Any** tuple $Y.$
>
> > 3 **Suppose** $H(Z)$ for every component $Z$ of $Y$ that is a tuple (the induction hypothesis).
> >
> > > 4 **Suppose** $Y\text{ is a term} \curlywedge \sim\negthinspace (j\text{ stands in }Y).$
> > >
> > > 5 $Y\text{ is a letter for objects} \curlyvee \bigvee F\ \bigvee L\ Y \doteq F :: L$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.1].
> > >
> > > > 6 **Case** $Y$ is a letter for objects.
> > > >
> > > > 7 $Y \doteq k \curlyvee Y \mathrel{\sim\doteq} k$ [C6].
> > > >
> > > > > 8 **Case** $Y \doteq k.$
> > > > >
> > > > > 9 $Y[j/k] \doteq j$ [definition of $Y[\sigma],$ from the case 8].
> > > > >
> > > > > 10 $j[k/j] \doteq k$ [definition of $Y[\sigma]$].
> > > > >
> > > > > 11 $\sim\negthinspace (k\text{ stands in }j)$ [definition of *stands in*, from 1].
> > > > >
> > > > > 12 $\sim\negthinspace (k\text{ stands in }Y[j/k])$ [equality, from 9 and 11].
> > > > >
> > > > > 13 $Y[j/k][k/j] \doteq Y$ [equality, from 9, 10 and the case 8].
> > > > >
> > > > > 14 The assertion [by $\curlywedge$ introduction, from 12 and 13].
> > > >
> > > > > 15 **Case** $Y \mathrel{\sim\doteq} k.$
> > > > >
> > > > > 16 $j \mathrel{\sim\doteq} Y$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, from the case 6].
> > > > >
> > > > > 17 $k \mathrel{\sim\doteq} Y$ [C5, part 1, from the case 15].
> > > > >
> > > > > 18 $Y[j/k] \doteq Y$ [definition of $Y[\sigma],$ from 17].
> > > > >
> > > > > 19 $Y[k/j] \doteq Y$ [definition of $Y[\sigma],$ from 16].
> > > > >
> > > > > 20 $\sim\negthinspace (k\text{ stands in }Y)$ [definition of *stands in*, from 17].
> > > > >
> > > > > 21 $\sim\negthinspace (k\text{ stands in }Y[j/k])$ [equality, from 18 and 20].
> > > > >
> > > > > 22 $Y[j/k][k/j] \doteq Y$ [equality, from 18 and 19].
> > > > >
> > > > > 23 The assertion [by $\curlywedge$ introduction, from 21 and 22].
> > > >
> > > > 24 The assertion [by $\curlyvee$ elimination on 7, which ends 8 and 15].
> > >
> > > > 25 **Case** $\bigvee F\ \bigvee L\ Y \doteq F :: L.$
> > > >
> > > > > 26 **Some** $F$ and $L$ such that $Y \doteq F :: L.$
> > > > >
> > > > > 27 For every component $Z$ of $L,$ $j$ does not stand in $Z$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C23, part 5, from left to right, from the choice in 26].
> > > > >
> > > > > > 28 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 29 $Z$ is a term [by $\curlywedge$ elimination on the supposition 4, then C36, part 3, from the choice in 26 and 28].
> > > > > >
> > > > > > 30 $Z$ is a tuple [Definition 1.1, from above].
> > > > > >
> > > > > > 31 $Z \in F :: L$ [C22, part 2, from 28], so $Z \in Y$ [equality, from the choice in 26].
> > > > > >
> > > > > > 32 $H(Z)$ [by $\bigwedge$ elimination, from the supposition 3, 30 and 31].
> > > > > >
> > > > > > 33 $\sim\negthinspace (j\text{ stands in }Z)$ [by $\bigwedge$ elimination, from 27 and 28].
> > > > > >
> > > > > > 34 $Z\text{ is a term} \curlywedge \sim\negthinspace (j\text{ stands in }Z)$ [by $\curlywedge$ introduction, from 29 and 33].
> > > > > >
> > > > > > 35 $\sim\negthinspace (k\text{ stands in }Z[j/k]) \curlywedge Z[j/k][k/j] \doteq Z$ [by $\Rightarrow$ elimination, from 32 and 34].
> > > > >
> > > > > 36 This holds for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 28].
> > > > >
> > > > > > 37 **Any** component $Z$ of $L.$
> > > > > >
> > > > > > 38 $\sim\negthinspace (k\text{ stands in }Z[j/k]) \curlywedge Z[j/k][k/j] \doteq Z$ [by $\bigwedge$ elimination, from 36 and 37].
> > > > > >
> > > > > > 39 $Z[j/k][k/j] \doteq Z$ [by $\curlywedge$ elimination, from above].
> > > > >
> > > > > 40 $Z[j/k][k/j] \doteq Z$ for every component $Z$ of $L$ [by $\bigwedge$ introduction, which ends 37].
> > > > >
> > > > > 41 $L[j/k][k/j] \doteq L$ [C26, part 3, from above].
> > > > >
> > > > > > 42 **Any** component $W$ of $L[j/k].$
> > > > > >
> > > > > > 43 $W \doteq Z[j/k]$ for some component $Z$ of $L$ [C26, part 4, from above].
> > > > > >
> > > > > > > 44 **Some** component $Z$ of $L$ such that $W \doteq Z[j/k].$
> > > > > > >
> > > > > > > 45 $\sim\negthinspace (k\text{ stands in }Z[j/k]) \curlywedge Z[j/k][k/j] \doteq Z$ [by $\curlywedge$ elimination on the choice in 44, then $\bigwedge$ elimination, from 36].
> > > > > > >
> > > > > > > 46 $\sim\negthinspace (k\text{ stands in }W)$ [by $\curlywedge$ elimination on the choice in 44 and on 45, then equality].
> > > > > >
> > > > > > 47 $\sim\negthinspace (k\text{ stands in }W)$ [by $\bigvee$ elimination on 43, which ends 44. The letter $Z$ is not free in this statement].
> > > > >
> > > > > 48 For every component $W$ of $L[j/k],$ $k$ does not stand in $W$ [by $\bigwedge$ introduction, which ends 42].
> > > > >
> > > > > 49 $\sim\negthinspace (k\text{ stands in }Y[j/k])$ [definition of $Y[\sigma]$ and of *stands in*, and C23, part 5, from right to left, from the choice in 26 and 48].
> > > > >
> > > > > 50 $Y[j/k][k/j] \doteq Y$ [definition of $Y[\sigma],$ from the choice in 26 and 41].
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

57 $H(Y)$ for every tuple $Y$ [C24, from above].

58 If $j \mathrel{\sim\doteq} k,$ then $H(Y)$ for every tuple $Y$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

59 This holds for all letters $j$ and $k$ for objects of the same kind [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Approach.* Induction on components (C24). For an equation, part 1 is used. Under $\bigwedge$ and $\bigvee,$ the bound
letter stays as it is if it is not $k,$ and C46 reduces the other replacements to those of the induction hypothesis.

*Proof of part 2.* Let $j$ and $k$ be any letters for objects of the same kind. "The assertion" means: $j$ is not free in $P,$ $k$ is not free in $P[j/k],$ and $P[j/k][k/j] \doteq P.$ The proof is by C24, where $H(P)$ is: if $P$ is a statement, and $j$ does not stand in $P,$ then the assertion. Suppose that $j \mathrel{\sim\doteq} k.$

1 $k \mathrel{\sim\doteq} j$ [C5, part 1, from the supposition of the proof].

> 2 **Any** tuple $P.$
>
> > 3 **Suppose** $H(Q)$ for every component $Q$ of $P$ that is a tuple (the induction hypothesis).
> >
> > > 4 **Suppose** $P\text{ is a statement} \curlywedge \sim\negthinspace (j\text{ stands in }P).$
> > >
> > > 5 $P$ is an equation, or $P$ is a conjunction, a disjunction or an implication, or $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q,$ or $P \doteq \sharp$ [by $\curlywedge$ elimination on the supposition 4, then Definition 1.4].
> > >
> > > > 6 **Case** $P \doteq (X = Y)$ for some terms $X$ and $Y.$
> > > >
> > > > > 7 **Some** terms $X$ and $Y$ such that $P \doteq (X = Y).$
> > > > >
> > > > > 8 $\sim\negthinspace (j\text{ stands in }X) \curlywedge \sim\negthinspace (j\text{ stands in }Y)$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C31, part 1, from left to right, from the choice in 7].
> > > > >
> > > > > 9 $\sim\negthinspace (k\text{ stands in }X[j/k]) \curlywedge X[j/k][k/j] \doteq X$ [by $\curlywedge$ elimination on 8, then part 1].
> > > > >
> > > > > 10 $\sim\negthinspace (k\text{ stands in }Y[j/k]) \curlywedge Y[j/k][k/j] \doteq Y$ [by $\curlywedge$ elimination on 8, then part 1].
> > > > >
> > > > > 11 $\sim\negthinspace (j\text{ is free in }P)$ [definition of *free in*, and C31, part 1, from right to left, from the choice in 7 and 8].
> > > > >
> > > > > 12 $\sim\negthinspace (k\text{ stands in }X[j/k]) \curlywedge \sim\negthinspace (k\text{ stands in }Y[j/k])$ [by $\curlywedge$ elimination on 9 and on 10, then $\curlywedge$ introduction].
> > > > >
> > > > > 13 $\sim\negthinspace (k\text{ is free in }P[j/k])$ [Definition 1.5, definition of *free in*, and C31, part 1, from right to left, from the choice in 7 and 12].
> > > > >
> > > > > 14 $P[j/k][k/j] \doteq P$ [by $\curlywedge$ elimination on 9 and on 10, then Definition 1.5, twice, from the choice in 7].
> > > > >
> > > > > 15 The assertion [by $\curlywedge$ introduction, twice, from 11, 13 and 14].
> > > >
> > > > 16 The assertion [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $X$ and $Y$ are not free in this statement].
> > >
> > > > 17 **Case** $P$ is a conjunction, a disjunction or an implication of some statements $Q$ and $R.$
> > > >
> > > > > 18 **Some** statements $Q$ and $R$ such that $P$ is a conjunction, a disjunction or an implication of $Q$ and $R.$
> > > > >
> > > > > 19 $\sim\negthinspace (j\text{ stands in }Q) \curlywedge \sim\negthinspace (j\text{ stands in }R)$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C31, part 1, from left to right, from the choice in 18].
> > > > >
> > > > > 20 $Q \in P$ [C22, parts 1 and 2, from the choice in 18].
> > > > >
> > > > > 21 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 18, then Definition 1.4].
> > > > >
> > > > > 22 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 3, 20 and 21].
> > > > >
> > > > > 23 $Q\text{ is a statement} \curlywedge \sim\negthinspace (j\text{ stands in }Q)$ [by $\curlywedge$ elimination on the choice in 18 and on 19, then $\curlywedge$ introduction].
> > > > >
> > > > > 24 $\sim\negthinspace (j\text{ is free in }Q) \curlywedge \sim\negthinspace (k\text{ is free in }Q[j/k]) \curlywedge Q[j/k][k/j] \doteq Q$ [by $\Rightarrow$ elimination, from 22 and 23].
> > > > >
> > > > > 25 $\sim\negthinspace (j\text{ is free in }R) \curlywedge \sim\negthinspace (k\text{ is free in }R[j/k]) \curlywedge R[j/k][k/j] \doteq R$ [the steps 20 to 24, with $R$ for $Q$].
> > > > >
> > > > > 26 $\sim\negthinspace (j\text{ is free in }Q) \curlywedge \sim\negthinspace (j\text{ is free in }R)$ [by $\curlywedge$ elimination on 24 and on 25, then $\curlywedge$ introduction].
> > > > >
> > > > > 27 $\sim\negthinspace (j\text{ is free in }P)$ [definition of *free in*, and C31, part 1, from right to left, from the choice in 18 and 26].
> > > > >
> > > > > 28 $\sim\negthinspace (k\text{ is free in }Q[j/k]) \curlywedge \sim\negthinspace (k\text{ is free in }R[j/k])$ [by $\curlywedge$ elimination on 24 and on 25, then $\curlywedge$ introduction].
> > > > >
> > > > > 29 $\sim\negthinspace (k\text{ is free in }P[j/k])$ [Definition 1.5, definition of *free in*, and C31, part 1, from right to left, from the choice in 18 and 28].
> > > > >
> > > > > 30 $P[j/k][k/j] \doteq P$ [by $\curlywedge$ elimination on 24 and on 25, then Definition 1.5, twice, from the choice in 18].
> > > > >
> > > > > 31 The assertion [by $\curlywedge$ introduction, twice, from 27, 29 and 30].
> > > >
> > > > 32 The assertion [by $\bigvee$ elimination on the case 17, twice, which ends 18. The letters $Q$ and $R$ are not free in this statement].
> > >
> > > > 33 **Case** $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q$ for some letter $i$ and some statement $Q.$ The steps are written for $\bigwedge.$ For $\bigvee,$ put $\bigvee$ for $\bigwedge.$
> > > >
> > > > > 34 **Some** letter $i$ and some statement $Q$ such that $P$ is $\bigwedge i\ Q$ or $\bigvee i\ Q.$
> > > > >
> > > > > 35 $j \mathrel{\sim\doteq} i \curlywedge \sim\negthinspace (j\text{ stands in }Q)$ [by $\curlywedge$ elimination on the supposition 4, then definition of *stands in*, and C31, part 1, from left to right, from the choice in 34].
> > > > >
> > > > > 36 $j \mathrel{\sim\doteq} i$ [by $\curlywedge$ elimination, from above].
> > > > >
> > > > > 37 $i \mathrel{\sim\doteq} j$ [C5, part 1, from above].
> > > > >
> > > > > 38 $Q \in P$ [C22, parts 1 and 2, from the choice in 34].
> > > > >
> > > > > 39 $Q$ is a tuple [by $\curlywedge$ elimination on the choice in 34, then Definition 1.4].
> > > > >
> > > > > 40 $H(Q)$ [by $\bigwedge$ elimination, with $Q$ for $P,$ from the supposition 3, 38 and 39].
> > > > >
> > > > > 41 $Q\text{ is a statement} \curlywedge \sim\negthinspace (j\text{ stands in }Q)$ [by $\curlywedge$ elimination on the choice in 34 and on 35, then $\curlywedge$ introduction].
> > > > >
> > > > > 42 $\sim\negthinspace (j\text{ is free in }Q) \curlywedge \sim\negthinspace (k\text{ is free in }Q[j/k]) \curlywedge Q[j/k][k/j] \doteq Q$ [by $\Rightarrow$ elimination, from 40 and 41].
> > > > >
> > > > > 43 $j\text{ is free in }P \Rightarrow j\text{ is free in }Q$ [definition of *free in*, from the choice in 34].
> > > > >
> > > > > 44 $\sim\negthinspace (j\text{ is free in }P)$ [by $\curlywedge$ elimination on 42, then C31, part 2, from 43].
> > > > >
> > > > > 45 $i \doteq k \curlyvee i \mathrel{\sim\doteq} k$ [C6].
> > > > >
> > > > > > 46 **Case** $i \doteq k.$
> > > > > >
> > > > > > 47 $\sim\negthinspace (k\text{ is free in }P)$ [definition of *free in*, from the choice in 34 and the case 46].
> > > > > >
> > > > > > 48 $P[j/k] \doteq P$ [C46, part 4, from above].
> > > > > >
> > > > > > 49 $P[k/j] \doteq P$ [C46, part 4, from 44].
> > > > > >
> > > > > > 50 $\sim\negthinspace (k\text{ is free in }P[j/k])$ [equality, from 47 and 48].
> > > > > >
> > > > > > 51 $P[j/k][k/j] \doteq P$ [equality, from 48 and 49].
> > > > > >
> > > > > > 52 The assertion [by $\curlywedge$ introduction, twice, from 44, 50 and 51].
> > > > >
> > > > > > 53 **Case** $i \mathrel{\sim\doteq} k.$
> > > > > >
> > > > > > 54 $\sim\negthinspace (i\text{ is free in }P)$ [definition of *free in*, from the choice in 34].
> > > > > >
> > > > > > > 55 **Any** letter $l$ that is free in $P.$
> > > > > > >
> > > > > > > 56 $l \mathrel{\sim\doteq} i$ [C5, part 2, for the statement that $X$ is free in $P,$ from 55 and 54].
> > > > > > >
> > > > > > > 57 $i \mathrel{\sim\doteq} l$ [C5, part 1, from above].
> > > > > > >
> > > > > > > 58 $k \doteq l \curlyvee k \mathrel{\sim\doteq} l$ [C6].
> > > > > > >
> > > > > > > > 59 **Case** $k \doteq l.$
> > > > > > > >
> > > > > > > > 60 $l[j/k] \doteq j$ [definition of $Y[\sigma],$ from the case 59].
> > > > > > > >
> > > > > > > > 61 $\sim\negthinspace (i\text{ stands in }j)$ [definition of *stands in*, from 37].
> > > > > > > >
> > > > > > > > 62 $\sim\negthinspace (i\text{ stands in }l[j/k])$ [equality, from 60 and 61].
> > > > > > >
> > > > > > > > 63 **Case** $k \mathrel{\sim\doteq} l.$
> > > > > > > >
> > > > > > > > 64 $l[j/k] \doteq l$ [definition of $Y[\sigma],$ from the case 63].
> > > > > > > >
> > > > > > > > 65 $\sim\negthinspace (i\text{ stands in }l)$ [definition of *stands in*, from 57].
> > > > > > > >
> > > > > > > > 66 $\sim\negthinspace (i\text{ stands in }l[j/k])$ [equality, from 64 and 65].
> > > > > > >
> > > > > > > 67 $\sim\negthinspace (i\text{ stands in }l[j/k])$ [by $\curlyvee$ elimination on 58, which ends 59 and 63].
> > > > > >
> > > > > > 68 This holds for every letter $l$ that is free in $P$ [by $\bigwedge$ introduction, which ends 55].
> > > > > >
> > > > > > 69 $P[j/k]$ is $\bigwedge i\ Q[i/i, j/k]$ [Definition 1.5, from the choice in 34 and 68].
> > > > > >
> > > > > > > 70 **Any** letter $l$ for objects.
> > > > > > >
> > > > > > > 71 $i \doteq l \curlyvee i \mathrel{\sim\doteq} l$ [C6].
> > > > > > >
> > > > > > > > 72 **Case** $i \doteq l.$
> > > > > > > >
> > > > > > > > 73 $l[i/i, j/k] \doteq i$ [definition of $Y[\sigma],$ from the case 72].
> > > > > > > >
> > > > > > > > 74 $i[j/k] \doteq i$ [definition of $Y[\sigma],$ and C5, part 1, from the case 53].
> > > > > > > >
> > > > > > > > 75 $l[i/i, j/k] \doteq l[j/k]$ [equality, from 73, 74 and the case 72].
> > > > > > >
> > > > > > > > 76 **Case** $i \mathrel{\sim\doteq} l.$
> > > > > > > >
> > > > > > > > 77 $l[i/i, j/k] \doteq l[j/k]$ [definition of $Y[\sigma],$ from the case 76].
> > > > > > >
> > > > > > > 78 $l[i/i, j/k] \doteq l[j/k]$ [by $\curlyvee$ elimination on 71, which ends 72 and 76].
> > > > > >
> > > > > > 79 This holds for every letter $l$ for objects [by $\bigwedge$ introduction, which ends 70].
> > > > > >
> > > > > > 80 $Q[i/i, j/k] \doteq Q[j/k]$ [by $\curlywedge$ elimination on the choice in 34, then C46, part 2, from 79].
> > > > > >
> > > > > > 81 $P[j/k]$ is $\bigwedge i\ Q[j/k]$ [equality, from 69 and 80].
> > > > > >
> > > > > > 82 $k\text{ is free in }P[j/k] \Rightarrow k\text{ is free in }Q[j/k]$ [definition of *free in*, from above].
> > > > > >
> > > > > > 83 $\sim\negthinspace (k\text{ is free in }P[j/k])$ [by $\curlywedge$ elimination on 42, then C31, part 2, from 82].
> > > > > >
> > > > > > 84 $\sim\negthinspace (i\text{ is free in }P[j/k])$ [definition of *free in*, from 81].
> > > > > >
> > > > > > 85 For every letter $l$ that is free in $P[j/k],$ $i$ does not stand in $l[k/j]$ [the steps 55 to 68, with $P[j/k]$ for $P,$ and with $j$ and $k$ exchanged. 84 takes the place of 54, and the case 53 that of 37].
> > > > > >
> > > > > > 86 $P[j/k][k/j]$ is $\bigwedge i\ Q[j/k][i/i, k/j]$ [Definition 1.5, from 81 and 85].
> > > > > >
> > > > > > 87 $l[i/i, k/j] \doteq l[k/j]$ for every letter $l$ for objects [the steps 70 to 79, with $j$ and $k$ exchanged. 37 takes the place of the case 53].
> > > > > >
> > > > > > 88 $Q[j/k]$ is a statement [by $\curlywedge$ elimination on the choice in 34, then C45].
> > > > > >
> > > > > > 89 $Q[j/k][i/i, k/j] \doteq Q[j/k][k/j]$ [C46, part 2, from 87 and 88].
> > > > > >
> > > > > > 90 $P[j/k][k/j] \doteq P$ [by $\curlywedge$ elimination on 42, then equality, from the choice in 34, 86 and 89].
> > > > > >
> > > > > > 91 The assertion [by $\curlywedge$ introduction, twice, from 44, 83 and 90].
> > > > >
> > > > > 92 The assertion [by $\curlyvee$ elimination on 45, which ends 46 and 53].
> > > >
> > > > 93 The assertion [by $\bigvee$ elimination on the case 33, twice, which ends 34. The letters $i$ and $Q$ are not free in this statement].
> > >
> > > > 94 **Case** $P \doteq \sharp.$
> > > >
> > > > 95 $P[j/k] \doteq P$ [Definition 1.5, from the case 94].
> > > >
> > > > 96 $P[k/j] \doteq P$ [Definition 1.5, from the case 94].
> > > >
> > > > 97 $\sim\negthinspace (j\text{ is free in }P)$ [definition of *free in*, from the case 94].
> > > >
> > > > 98 $\sim\negthinspace (k\text{ is free in }P)$ [definition of *free in*, from the case 94].
> > > >
> > > > 99 $\sim\negthinspace (k\text{ is free in }P[j/k])$ [equality, from 95 and 98].
> > > >
> > > > 100 $P[j/k][k/j] \doteq P$ [equality, from 95 and 96].
> > > >
> > > > 101 The assertion [by $\curlywedge$ introduction, twice, from 97, 99 and 100].
> > >
> > > 102 The assertion [by $\curlyvee$ elimination on 5, three times, which ends 6, 17, 33 and 94].
> >
> > 103 $H(P)$ [by $\Rightarrow$ introduction, which ends 4].
>
> 104 If $H(Q)$ for every component $Q$ of $P$ that is a tuple, then $H(P)$ [by $\Rightarrow$ introduction, which ends 3].

105 This holds for every tuple $P$ [by $\bigwedge$ introduction, which ends 2].

106 $H(P)$ for every tuple $P$ [C24, from above].

107 If $j \mathrel{\sim\doteq} k,$ then $H(P)$ for every tuple $P$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

108 This holds for all letters $j$ and $k$ for objects of the same kind [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

#### 1.1.9.8 Properties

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
- $\bigwedge r\ P$ is defined by recursion [C21]: it is $P$ if $r \doteq \varepsilon,$ and $\bigwedge j \bigwedge r'\ P$ if $r \doteq j :: r'.$ The same holds for $\bigvee.$

For example, if $r \doteq (j, p),$ then $F(k, r) \doteq F(k, j, p),$ and $\bigwedge r\ P(r)$ is
$\bigwedge j \bigwedge p\ P(j, p).$

**Example.** If $P(k)$ is the statement $\mathrm{pred}(k\texttt{+1}) = k,$ then $P(k\texttt{+1})$ is
the statement $\mathrm{pred}(k\texttt{+1}\texttt{+1}) = k\texttt{+1}.$

**Example.** If $P(j, k)$ is the statement $j = k\texttt{+1},$ then $P(k, j)$ is the statement
$k = j\texttt{+1}.$ If we first put $k$ for $j,$ and then $j$ for $k,$ we get $j = j\texttt{+1}$
instead.

**Only one.** That there is only one $k$ with $P(k)$ means
$\bigwedge j \bigwedge k\ (P(j) \curlywedge P(k) \Rightarrow j = k).$

#### 1.1.9.9 Schemas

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

### 1.1.10 Logic and induction

This subsection has nine parts: *When a statement is true* (§1.1.10.1), *The given statements* (§1.1.10.2),
*Sequents and proofs* (§1.1.10.3), *The exact form of the rules* (§1.1.10.4), *Derived rules for equality*
(§1.1.10.5), *Derived rules for bound letters* (§1.1.10.6), *The law of excluded middle* (§1.1.10.7), *Could less
be given?* (§1.1.10.8), and *Why our formal language speaks only about objects* (§1.1.10.9).

#### 1.1.10.1 When a statement is true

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

#### 1.1.10.2 The given statements

The ***given statements*** are those in the table below. Proofs begin with them. They are *given*, like the rules of
logic. The last column says which *given* of §1.1.1.1, or which fact, each of them expresses as a statement in the
sense of Definition 1.4. That the defining equations are true has been proved [C39]. In the two rows on
induction, "it holds for $k$" means that the statement $P(k)$ is true, and likewise for $s.$

Each statement is meant for all objects for which its free letters can stand. So, written in full, it begins
with $\bigwedge$ for each of these letters. For example, the first one is $\bigwedge k\ k\texttt{+1} \ne 0.$

| Cited as | Statement | For | Expresses |
|---|---|---|---|
| Numbers | $k\texttt{+1} \ne 0$ | | N3 |
| Symbols | $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ | symbols $p$ | S2 |
| Symbols | $X \ne Y$ | any two different symbols $X$ and $Y$ without a number | S3 |
| Symbols | $X \ne \mathsf v_k \curlywedge X \ne \mathsf U_k \curlywedge X \ne \mathsf c_k \curlywedge X \ne \mathsf r_k$ | each symbol $X$ without a number | S3 |
| Symbols | $\mathsf v_j \ne \mathsf U_k \curlywedge \mathsf v_j \ne \mathsf c_k \curlywedge \mathsf v_j \ne \mathsf r_k$ | | S3 |
| Symbols | $\mathsf U_j \ne \mathsf c_k \curlywedge \mathsf U_j \ne \mathsf r_k \curlywedge \mathsf c_j \ne \mathsf r_k$ | | S3 |
| Symbols | $(\mathsf v_j = \mathsf v_k \Rightarrow j = k) \curlywedge (\mathsf U_j = \mathsf U_k \Rightarrow j = k)$ | | S3 |
| Symbols | $(\mathsf c_j = \mathsf c_k \Rightarrow j = k) \curlywedge (\mathsf r_j = \mathsf r_k \Rightarrow j = k)$ | | S3 |
| the definition of the function | the defining equations | every function definition | C39 |
| Induction on numbers | $P(0) \curlywedge \bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1})) \Rightarrow \bigwedge k\ P(k)$ | every property $P(k)$ of numbers | N2 |
| Induction on lists | $P(\varepsilon) \curlywedge \bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s)) \Rightarrow \bigwedge s\ P(s)$ | every kind $K,$ and every property $P(s)$ of lists of $K$ | C34 |

Formation (N1, T1) is not in the table, because it is contained in the definition of terms. C1 and N4, and T3
and C4 for lists, are not in the table either, because they can be proved from it (Lemmas 1.1 and 1.8).

**Plain symbols.** A symbol $p$ is called ***plain*** if it is one of the twelve symbols without a number.
$\mathrm{Plain}(p),$ which is used in the table, says this. It stands for:

$$p = \lambda \curlyvee p = \Pi \curlyvee p = \ulcorner \curlyvee p = \urcorner \curlyvee p = {:} \curlyvee p = {.} \curlyvee p = {\vdash} \curlyvee p = {\equiv} \curlyvee p = \mathsf{ctx} \curlyvee p = \mu \curlyvee p = {\mid} \curlyvee p = \mathsf{end}$$

#### 1.1.10.3 Sequents and proofs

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
§1.1.10.4. So $L$ is the tuple of the sequents before $Z.$ $P$ is ***proved from*** $S$ if there is a proof
whose last component is $S \Vdash P.$ $P$ is ***proved*** if it is proved from $\varepsilon.$

**The rules are *given*.** They are chosen so that they lead from what is true to what is true. This is not proved
here. We accept the rules, as we accept the *givens* of §1.1.1.1.

#### 1.1.10.4 The exact form of the rules

**The rules in exact form.** The following table contains the rules of §1.1.1.2, under the same names. There,
they are rules for English statements about any numbers, signs and tuples, and $S$ also contains the letters that have
been introduced. Here, they are rules for the statements of Definition 1.4, which speak about objects, and $S$ contains only
statements. Letters for objects need not be introduced, because every assignment gives each of them a value, which is an
object of its kind (§1.1.7.5). For this, every kind needs an object, and there is one: $0$ is a number, $\lambda$ is a symbol, and
$\varepsilon$ is a list of every kind. So it can be stated exactly when a rule may be used.
The rule *Given* now says that the *given* statements of §1.1.10.2 may be used.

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
| Given | $P$ is a *given* statement (§1.1.10.2) | $S \Vdash P$ |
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

#### 1.1.10.5 Derived rules for equality

A ***derived rule*** says that a sequent is proved if certain other sequents are proved. These other sequents
are called its *conditions*. Its proof is a tuple of sequents, in which each one is added by a rule of the table
or by a derived rule that has already been proved. After that, it can be used like a rule of the table. In the
first three derived rules, $j$ is a letter that does not stand in $X,$ $Y$ or $Z.$

**1. Symmetry.** If $X = Y$ is proved from $S,$ then so is $Y = X.$

*Approach.* In $X = X,$ the first $X$ is replaced by $Y$ [Substitutivity].

*Proof.* Let $P(j)$ be $j = X.$

1. $S \Vdash X = Y$ [the condition].
2. $S \Vdash X = X$ [Reflexivity]. This is $S \Vdash P(X).$
3. $S \Vdash Y = X$ [Substitutivity, from 1 and 2]. This is $S \Vdash P(Y).$ ∎

---

**2. Transitivity.** If $X = Y$ and $Y = Z$ are proved from $S,$ then so is $X = Z.$

*Approach.* In $X = Y,$ $Y$ is replaced by $Z$ [Substitutivity].

*Proof.* Let $P(j)$ be $X = j.$

1. $S \Vdash Y = Z$ [the second condition].
2. $S \Vdash X = Y$ [the first condition]. This is $S \Vdash P(Y).$
3. $S \Vdash X = Z$ [Substitutivity, with $Y$ for $X$ and $Z$ for $Y,$ from 1 and 2]. This is $S \Vdash P(Z).$ ∎

---

**3. Symmetry for** $\ne.$ If $X \ne Y$ is proved from $S,$ then so is $Y \ne X.$

*Approach.* If $Y = X$ is supposed, then Symmetry gives $X = Y,$ which contradicts $X \ne Y.$

*Proof.* $X \ne Y$ stands for $X = Y \Rightarrow \sharp,$ and $Y \ne X$ for $Y = X \Rightarrow \sharp.$

1. $S \Vdash X \ne Y$ [the condition].
2. $S, Y = X \Vdash X \ne Y$ [Weakening, from 1].
3. $S, Y = X \Vdash Y = X$ [Supposition].
4. $S, Y = X \Vdash X = Y$ [Symmetry, from 3].
5. $S, Y = X \Vdash \sharp$ [by $\Rightarrow$ elimination, from 2 and 4].
6. $S \Vdash Y \ne X$ [by $\Rightarrow$ introduction, from 5]. ∎

#### 1.1.10.6 Derived rules for bound letters

Two statements $P$ and $Q$ ***can be proved from each other*** if $Q$ is proved from $P,$ and $P$ from $Q.$ In
that case, if one of them is proved from $S,$ then so is the other.

*Approach.* The condition gives $P \Rightarrow Q,$ and this is used for $P.$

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

By C47, part 2, $j$ is not free in $P(k),$ $k$ is not free in $P(j),$ and $P(j)[k/j]$ is $P(k).$ By definition,
$P(k)[j/k]$ is $P(j).$ The following proofs use nothing else about $j$ and $k.$ These statements remain true when
$P(k)$ and $j$ are exchanged with $P(j)$ and $k.$ So the other direction is proved in the same way.

*Approach.* $\bigwedge k$ is eliminated with the new letter $j,$ and $\bigwedge j$ is introduced.

*Proof of part 1.*

1. $\bigwedge k\ P(k) \Vdash \bigwedge k\ P(k)$ [Supposition].
2. $\bigwedge k\ P(k) \Vdash P(j)$ [by $\bigwedge$ elimination, with $j$ for $X,$ from 1].
3. $\bigwedge k\ P(k) \Vdash \bigwedge j\ P(j)$ [by $\bigwedge$ introduction, from 2. The letter $j$ is not free in $\bigwedge k\ P(k)$].

The other direction is proved by the same steps, with $j$ and $k$ exchanged. ∎

*Approach.* The $k$ for which $P(k)$ is supposed is named in $\bigvee j\ P(j)$ [by $\bigvee$ introduction].

*Proof of part 2.*

1. $\bigvee k\ P(k) \Vdash \bigvee k\ P(k)$ [Supposition].
2. $\bigvee k\ P(k), P(k) \Vdash P(k)$ [Supposition]. This is $\bigvee k\ P(k), P(k) \Vdash P(j)[k/j].$
3. $\bigvee k\ P(k), P(k) \Vdash \bigvee j\ P(j)$ [by $\bigvee$ introduction, with $k$ for $X,$ from 2].
4. $\bigvee k\ P(k) \Vdash \bigvee j\ P(j)$ [by $\bigvee$ elimination, from 1 and 3. The letter $k$ is not free in $\bigvee j\ P(j)$ and in $\bigvee k\ P(k)$].

The other direction is proved by the same steps, with $j$ and $k$ exchanged. ∎

---

**5. Order.** $\bigwedge j \bigwedge k\ P$ and $\bigwedge k \bigwedge j\ P$ can be proved from each other.

*Approach.* Both $\bigwedge$ are eliminated with their own letters, and introduced again in the other order.

*Proof.* Let $Q$ be $\bigwedge j \bigwedge k\ P.$ $l[j/j]$ is $l[\varepsilon]$ for every letter $l,$ and so
$P[j/j]$ is $P$ [C46, parts 2 and 3]. In the same way, $P[k/k]$ is $P.$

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

*Approach.* In all six rows, the mark that joins the parts is eliminated, $P$ is exchanged for $Q,$ and the mark is introduced again.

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

#### 1.1.10.7 The law of excluded middle

The rules of §1.1.10.4 are those of intuitionistic logic (§1.1.1.2). They do not contain the law of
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

#### 1.1.10.8 Could less be given?

- *Explicit definitions* (§1.1.8.2) give nothing that definitions by cases do not give. For example, instead of $F(k) = k\texttt{+1}\texttt{+1},$ we can take the equations $F(0) = 0\texttt{+1}\texttt{+1}$ and $F(k\texttt{+1}) = k\texttt{+1}\texttt{+1}\texttt{+1}.$ Since every number is $0$ or $k\texttt{+1}$ for some $k$ (Lemma 1.1), the explicit equation can be proved from them. For lists, the same is possible with Lemma 1.8, and for symbols with the first statement about them in the table of §1.1.10.2.
- *The form* $\sharp$ of statements could be left out. $\sharp$ could be an abbreviation for $0 = 1,$ because these two statements can be proved from each other: $0 = 1$ from $\sharp$ [by $\sharp$ elimination], and $\sharp$ from $0 = 1$ [by $\Rightarrow$ elimination, because $0 \ne 1$ by Numbers and Symmetry for $\ne$]. But $\sharp$ stands for untruth in general, and not for a particular untrue statement. So it has a form of its own.
- *The statement cited as Numbers,* $k\texttt{+1} \ne 0,$ could be proved from Symbols, with a function that has the value $\lambda$ for $0$ and $\Pi$ for $k\texttt{+1}.$ It is *given*, so that the facts about numbers do not depend on symbols. It expresses N3, which is *given* too.
- *S3* could be reduced to fewer statements. It is stated in full, so that it shows which symbols are different.
- *N3, N4, T3, T4 and T5* could be proved if recursion were *given*. For example, let $D(0) \doteq 0$ and $D(k\texttt{+1}) \doteq \varepsilon.$ If $k\texttt{+1} \doteq 0,$ then $\varepsilon \doteq 0,$ which is not true by G1. But these *givens* are more elementary than recursion, and can be seen from what numbers and tuples are. That recursion defines something is a claim that needs a reason, and §1.1.4 gives it.
- *T5* cannot be left out if recursion is to be proved. The other *givens* speak only of what is written with $0,$ $\texttt{+1},$ $\varepsilon$ and $::.$ For languages of this kind, there is a procedure that finds out for each statement whether it is true. This goes back to Mal'cev; see [Coming to Terms with Quantified Reasoning](https://arxiv.org/abs/1611.02908). With recursion, sums and products can be defined. So if recursion could be obtained from these *givens* alone, every statement of arithmetic could be written in this language, and the procedure would find out whether it is true. But there is no such procedure for arithmetic (Church, 1936). So recursion cannot be obtained without T5 or something similar.

#### 1.1.10.9 Why our formal language speaks only about objects

Numbers, symbols and lists are objects, but marks are not, and neither are tuples such as $(2, \lambda).$ So the
facts about all tuples, such as C3 and C4, are proved in English and are not statements in the sense of
Definition 1.4. This is a choice. Our formal language could be extended to all numbers, signs and tuples. Here
is what this would mean, and why it is not done.

**The alternative.** There would be two more kinds: *anything*, for all numbers, signs and tuples, and *tuple*,
for all tuples. There would be a function symbol with the mark $::,$ the domain (anything, tuple) and the
codomain tuple. T2 would become a *given* statement, like Induction on numbers.

**What it would cost**

1. *Conversions.* Each term has exactly one kind [C36]. So $2,$ which has the kind number, could not be used where the kind anything is required. We would need function symbols that lead from the other kinds to this one, for example $\mathrm{num}$ for numbers, $\mathrm{sym}$ for symbols and $\mathrm{tup}$ for tuples. Then the tuple $(2, \lambda)$ would be written $\mathrm{num}(2) :: (\mathrm{sym}(\lambda) :: \varepsilon),$ and the tuple $((2))$ would be written $\mathrm{tup}(\mathrm{num}(2) :: \varepsilon) :: \varepsilon.$ If a term could have several kinds instead, C36 would no longer hold, and the kind of a term would not be determined by the term.
2. *Two versions of each list.* A term of the kind list of $K$ would not have the kind tuple. So lists would need a conversion too, and facts about tuples could be used for lists only by means of it.
3. *More forms of function definitions.* A definition by cases on anything would have to cover numbers, marks, symbols and tuples. A recursion on tuples would use the values for $X$ and for $L,$ as in C21. The definitions and proofs of §1.1.8 would have to cover these forms.
4. *More given statements.* G1 would have to be expressed by statements about the conversions. The marks would need function symbols of their own, and statements that say which of them are different.

**What it would bring**

1. *Formal versions of the facts about tuples.* Facts such as C3 and C4 could be written as statements, and proved with the rules of §1.1.10.4.
2. *But no better foundation.* Our formal language is defined with the help of these facts: C4 shows that terms can be read in only one way, C6 and C30 show that conditions can be determined, and C25 allows the definitions by recursion on components. So they must be proved before there are formal statements. If they were proved only with the formal rules, the argument would be circular. A second proof, with these rules, would come too late to justify the definitions.
3. *And no use in the chapters that follow.* After this section, the statements of chapters 1 to 4 speak only about numbers, symbols and lists.

**Conclusion.** The extension would make the language and all definitions about it longer, but chapters 1 to 4
do not need it, and nothing in them would be better justified by it. So our formal language is limited to
objects. The proofs in English are no less strict: they follow the same rules (§1.1.1.2), and every step names
its justification.

## 1.2 How proofs are written

This section has six parts: *The layout of a proof* (§1.2.1), *Phrases and rules* (§1.2.2), *Brackets
and routine steps* (§1.2.3), *Chains* (§1.2.4), *Example* (§1.2.5), and *Schemas* (§1.2.6).

From here on, each proof stands for a proof in the sense of Definition 1.8, which is called its
***formal proof***. The proofs have the same layout as those of §1.1, which is described in §1.1.2.
This section says what is added to it, and how the formal proof is obtained.

### 1.2.1 The layout of a proof

As in §1.1, a proof is a sequence of numbered steps, and its phrases begin blocks (§1.1.2.2). The
words in parentheses after the label of a lemma or a theorem are its headline, and the paragraph *Approach* before a
proof says how the proof works. Neither of them is a part of the statement or of the proof. The following is
added:

- **Parts.** If a lemma has several parts, each part has its own proof, which begins with a label such as *Proof of part 2.*
- **The opening.** The paragraph before step 1 introduces the letters and the suppositions that are needed in the whole proof. It also says what is abbreviated, and which kind of induction is used.
- **Several claims.** If a step claims several statements, as in $P(0)$ *and* $Q(0),$ it stands for one step for each of them, all with the same justification.
- **Announcements.** A step *We show that* $P$ says what the next steps prove. It claims nothing itself. The last of these steps claims $P,$ and later steps cite this last step.

**Given statements.** The *given* statements are cited as the first column of the table in §1.1.10.2 says. For example,
[Numbers (§1.1)] means that the step uses the statement in the row Numbers. There are several rows
with the first cell Symbols. [Symbols (§1.1)] means that the step uses one or more of them. The defining
equations of a function are cited by the definition of the function.

**Letters in lemmas.** A lemma that contains free letters is meant for all objects for which these
letters stand. For example, a lemma with the text $\mathrm{pred}(k\texttt{+1}) = k$ would say
$\bigwedge k\ \mathrm{pred}(k\texttt{+1}) = k.$ So its proof begins with "Let $k$ be any number",
and ends with the rule $\bigwedge$ introduction. If a lemma is used with other terms than its letters, the bracket says
which terms. The only exception is Lemma 1.8 (§1.4.1).

### 1.2.2 Phrases and rules

At each point of a proof, certain statements are ***in force***. They are the suppositions that have
been made, and have not been discharged yet. A step with the statement $P$ stands for the sequent
$S \Vdash P$ (§1.1.10.3), where $S$ is the tuple of the statements in force. The following table shows what each phrase
adds to this tuple:

| Phrase | What is in force in its block | The rule that ends the block |
|---|---|---|
| **Suppose** $P.$ | $P$ | $\Rightarrow$ introduction |
| **Case** $P.$ | $P,$ which is one of the statements joined by $\curlyvee$ | $\curlyvee$ elimination |
| **Some** $k$ such that $P(k).$ | $P(k),$ which is called the *choice* of $k$ | $\bigvee$ elimination |
| **Any** number $k.$ | nothing is added | $\bigwedge$ introduction |

In §1.1, **Any** number $k$ also adds the supposition that $k$ is a number (§1.1.2.3). Here, this is not needed, because
each letter belongs to a kind (§1.1.6), and can only stand for objects of this kind.

The rules have conditions, which the steps must fulfill:

- **$\curlyvee$ elimination.** Each case ends with the statement that is to be proved. If there are
  three or more alternatives, the rule is applied more than once.
- **$\bigvee$ elimination.** The letter of the choice must not be
  free in the statement that is proved, or in the other statements in force. If one phrase chooses several letters, the
  rule is applied once for each of them.
- **$\bigwedge$ introduction.** The letter
  must not be free in the statements that are still in force. If one phrase introduces several letters, the
  rule is applied once for each of them.

If $r$ stands for several objects (§1.1.9.8), a step about $r$ stands for one step for each of the
letters. For example, let $r$ stand for $j, p.$ Then "Let $r$ be any object" stands for "Let $j$ be
any number, and $p$ any object". $\bigwedge$ introduction for $r$ stands for $\bigwedge$
introduction for $p,$ and then for $j.$

**Contradiction.** If $P$ and $\sim\negthinspace P$ have both been proved, then $\sharp$ [by
$\Rightarrow$ elimination], because $\sim\negthinspace P$ stands for $P \Rightarrow \sharp.$ From
$\sharp,$ every statement can be proved [by $\sharp$ elimination]. To prove $\sim\negthinspace P,$
we suppose $P$ and prove $\sharp.$

**Conclusions without a supposition.** If a supposition is not needed for the proof of $Q,$ the step $P \Rightarrow Q$ [by
$\Rightarrow$ introduction] follows directly from $Q.$

**Induction.** A proof by Induction on $k,$ where $k$ is a letter for numbers, uses Induction on
numbers (§1.1.10.2). It says which property $P(k)$ is used. The part *Base* proves $P(0).$ The part
*Step* supposes $P(k),$ which is called the *induction hypothesis*, and proves
$P(k\texttt{+1}).$ The last step names Induction on numbers. A proof by Induction on lists says
which property $P(s)$ is used. Its part *Base* proves $P(\varepsilon),$ and its part *Step* supposes
$P(s),$ the induction hypothesis, and proves $P(p :: s).$

### 1.2.3 Brackets and routine steps

**One rule in each bracket.** From §1.3 on, the brackets follow the same rules as in §1.1 (§1.1.2.4). A bracket names two
different rules only in the four exceptions of §1.1.2.5. Any other conclusion that needs several rules is divided into
several steps.

**Routine steps.** Some kinds of steps of the formal proof are so common that they are not written as steps of their
own. They are called ***routine steps***. The first two kinds are not named in the bracket:

- *Suppositions.* A statement in force may be used without naming the rule Supposition. What has been
  proved may still be used when further statements are in force, by Weakening.
- *Using a statement with* $\bigwedge$ *or* $\Rightarrow.$ The statement may be something that is
  *given*, a definition or a lemma. The bracket names the statement
  that is used. The step stands for $\bigwedge$ elimination, with the terms that the bracket names,
  and for $\Rightarrow$ elimination, if there are conditions. The bracket names the steps in which
  the conditions have been proved. The equations of a function definition are used in the same way.
  If a definition introduces an abbreviation, the step replaces the abbreviation by the statement
  for which it stands, or the reverse. If this statement begins with $\bigvee,$ the step also
  contains $\bigvee$ introduction. The bracket then names the term, as in [Definition 1.10, with $i'$
  for $i$], or the step from which it can be seen. If the statement is an earlier step or a statement in force, the bracket names the
  rule: [by $\bigwedge$ elimination, from 4]. This step can include $\Rightarrow$ elimination.

The next three kinds have names, which stand in the bracket:

- *Equality* [equality]. The name stands for Reflexivity, Symmetry, Transitivity, Symmetry for $\ne,$
  and Substitutivity (§1.1.10.4 and §1.1.10.5).
- *Renaming* [renaming]. The name stands for the derived rules 4 to 6 of §1.1.10.6, by which bound
  letters are renamed, and the order of several $\bigwedge$ is changed. It is not written if the
  bracket names a lemma with another letter for one of its bound letters. For example,
  $k = 0 \curlyvee \bigvee k'\ k = k'\texttt{+1}$ [Lemma 1.1, part 1, with $k$ for $n$ and $k'$ for
  $k$] contains a renaming of the bound letter $k$ to $k'.$ The same holds for what is *given*.
- *Equivalence* [equivalence]. Let $P \Leftrightarrow Q$ be proved. Then $P$ may be replaced by $Q$ in
  a statement that is built from $P$ and other statements with $\curlywedge,$ $\curlyvee,$
  $\Rightarrow$ and $\sim.$ Also, the order and the grouping of statements joined by $\curlywedge$ or by $\curlyvee$ may
  be changed. And if $\sim\negthinspace Q$ has been proved, the statement $P \curlyvee Q$ may be
  replaced by $P.$ In the formal proof, such a replacement uses only the rules for $\curlywedge,$
  $\curlyvee$ and $\Rightarrow,$ and $\sharp$ elimination.

Two more kinds are introduced together with the lemmas on which they rest: one after Lemma 1.2, and
one after Lemma 1.9.

### 1.2.4 Chains

Several claims may share one numbered step, as a ***chain***: $P$ [justification], so $Q$
[justification], so $R$ [justification]. Each claim of a chain still has its own bracket. A chain is
allowed under these conditions:

- each claim, after the first, uses the claim just before it;
- apart from that, a claim uses only what is *given*, definitions, lemmas, and the statements in force,
  and never another numbered step;
- no claim of the chain begins or ends a block.

A chain only saves space. To write its steps out, start a new numbered step at each "so", and cite
the step that it uses by its number. For example, let $P(k)$ be
$k = 0 \curlyvee k \ne 0.$ Then the chain

1 $0 = 0$ [equality], so $P(0)$ [by $\curlyvee$ introduction].

stands for these two steps:

1 $0 = 0$ [equality].

2 $P(0)$ [by $\curlyvee$ introduction, from 1].

### 1.2.5 Example

**Example.** $k = 0 \curlyvee k \ne 0.$

*Approach.* Induction on numbers. The induction hypothesis is not needed, because $k\texttt{+1}$ is never $0.$

*Proof.* By Induction on $k,$ where $P(k)$ is: $k = 0 \curlyvee k \ne 0.$

1 *Base.*

2 $0 = 0$ [equality], so $P(0)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** number $k.$
>
> > 5 **Suppose** $P(k)$ (the induction hypothesis, which is not needed).
> >
> > 6 $k\texttt{+1} \ne 0$ [Numbers (§1.1)], so $P(k\texttt{+1})$ [by $\curlyvee$ introduction].
>
> 7 $P(k) \Rightarrow P(k\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

8 $\bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 4].

9 $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 2 and 8]. ∎

The following table shows the formal proof for which the steps 4 to 8 stand. $S$ is the tuple $(P(k))$:

| Sequent | Rule | Step |
|---|---|---|
| $S \Vdash \bigwedge k\ k\texttt{+1} \ne 0$ | Given, for Numbers | 6 |
| $S \Vdash k\texttt{+1} \ne 0$ | $\bigwedge$ elimination | 6 |
| $S \Vdash P(k\texttt{+1})$ | $\curlyvee$ introduction | 6 |
| $\Vdash P(k) \Rightarrow P(k\texttt{+1})$ | $\Rightarrow$ introduction | 7 |
| $\Vdash \bigwedge k\ (P(k) \Rightarrow P(k\texttt{+1}))$ | $\bigwedge$ introduction | 8 |

### 1.2.6 Schemas

What is stated as a lemma is often a schema (Definition 1.7). After $\bigwedge,$ there cannot be a
letter for properties, statements, functions or kinds, because these are not objects. So a lemma
about any property $P,$ any function $F$ or any kind $K$ is not a single statement. For each
particular property, function or kind, there is one lemma, which is an instance of the schema.

**Presentation.** A lemma that is a schema is presented in this order:

1. a line *Letters* that says what its letters stand for. They keep to the table of §1.1.1.3;
2. a line *Instance* with one small instance, unless an example before the lemma already shows one;
3. a line *Statement* with the general statement;
4. the proof.

**Lemmas about any kind.** In many lemmas about lists, $p$ and $q$ stand for objects of any kind
$K,$ and $s$ and $t$ for lists of $K.$ Such a lemma is a schema with the letter $K,$ even if $K$ is
not written in it. For example, $p :: s \ne \varepsilon$ is one statement if $p$ stands for numbers,
and another one if $p$ stands for symbols. The functions in such a lemma are those for the kind $K$
(§1.1.8.5). If a lemma is a schema only in this way, the lines *Letters*, *Instance* and *Statement*
are omitted.

**The proof of a schema.** The proof is written with the same letters. Whatever they stand for, it
becomes the proof of the instance if the letters are filled in. So a schema is proved once, and not
instance by instance. For each step, we check that it follows by its rule whatever the letters stand
for. This is possible because the rules apply by the form of the statements (§1.1.10.4). For example,
$\Rightarrow$ elimination leads from $P \Rightarrow Q$ and $P$ to $Q,$ whatever statements $P$ and
$Q$ are.

**Two kinds of "if".** They must be kept apart:

- *A condition on the letters* concerns what the letters of the schema stand for. An example is "if
  $F$ does not occur in $Z$". It is not a statement in the sense of Definition 1.4, and it is not
  proved. It is settled before the proof is written out.
- *A case of the proof*, such as "**Case** $j \le k$", concerns objects. It is a part of the proof, and
  needs a statement with $\curlyvee$ that has been proved (§1.2.2).

**Steps in words.** The statement of a step can depend on the particular property or function. If no
single statement that is written with marks fits all properties or functions, the statement of the step is described
in words.

**Exchanging letters.** If two proofs or two cases differ only in certain marks and letters, the
steps are written only for the first one. For the second one, the text says which marks and letters
are to be exchanged.

**Example.** Three negations can be reduced to one.

*Letters:* $P,$ a statement.

*Instance:* $\sim\sim\sim\negthinspace k = 0 \Rightarrow \sim\negthinspace k = 0.$

*Statement:* $\sim\sim\sim\negthinspace P \Rightarrow \sim\negthinspace P.$

*Approach.* From $P,$ we obtain $\sim\sim\negthinspace P,$ which contradicts $\sim\sim\sim\negthinspace P.$

*Proof.* Suppose that $\sim\sim\sim\negthinspace P.$

> 1 **Suppose** $P.$
>
> > 2 **Suppose** $\sim\negthinspace P.$
> >
> > 3 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and the supposition 1].
>
> 4 $\sim\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends 2].
>
> 5 $\sharp$ [by $\Rightarrow$ elimination, from the supposition of the proof and 4].

6 $\sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends 1].

7 $\sim\sim\sim\negthinspace P \Rightarrow \sim\negthinspace P$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

## 1.3 Numbers

This section has three parts: *The forms of numbers* (§1.3.1), *Sums and order* (§1.3.2), and
*Decidable properties* (§1.3.3).

### 1.3.1 The forms of numbers

**Lemma 1.1 (the forms of numbers).**

1. *Every number is* $0$ *or the next number after some number:* $n = 0 \curlyvee \bigvee k\ n = k\texttt{+1}.$
2. *The next number determines the number:* $j\texttt{+1} = k\texttt{+1} \Rightarrow j = k.$

*Approach.* Induction on $n,$ in which the induction hypothesis is not needed: $n\texttt{+1}$ has the second form,
with $n$ for $k.$

*Proof of part 1.* By Induction on $n,$ where $P(n)$ is: $n = 0 \curlyvee \bigvee k\ n = k\texttt{+1}.$

1 *Base.*

2 $0 = 0$ [equality], so $P(0)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** number $n.$
>
> > 5 **Suppose** $P(n)$ (the induction hypothesis, which is not needed).
> >
> > 6 $n\texttt{+1} = n\texttt{+1}$ [equality], so $\bigvee k\ n\texttt{+1} = k\texttt{+1}$ [by $\bigvee$ introduction, with $n$ for $k$], so $P(n\texttt{+1})$ [by $\curlyvee$ introduction].
>
> 7 $P(n) \Rightarrow P(n\texttt{+1})$ [by $\Rightarrow$ introduction, which ends 5].

8 $\bigwedge n\ (P(n) \Rightarrow P(n\texttt{+1}))$ [by $\bigwedge$ introduction, which ends 4].

9 $\bigwedge n\ P(n)$ [Induction on numbers (§1.1), from 2 and 8]. ∎

*Approach.* The function $\mathrm{pred}$ is applied to both sides.

*Proof of part 2.* Let $j$ and $k$ be any numbers. Suppose that $j\texttt{+1} = k\texttt{+1}.$

1 $\mathrm{pred}(j\texttt{+1}) = \mathrm{pred}(k\texttt{+1})$ [equality, from the supposition of the proof].

2 $\mathrm{pred}(j\texttt{+1}) = j$ and $\mathrm{pred}(k\texttt{+1}) = k$ [definition of $\mathrm{pred}$ (§1.1.8.3), twice].

3 $j = k$ [equality, from 1 and 2].

4 $j\texttt{+1} = k\texttt{+1} \Rightarrow j = k$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

5 $\bigwedge j \bigwedge k\ (j\texttt{+1} = k\texttt{+1} \Rightarrow j = k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

**Different numbers.** It can now be proved that two different ones of the numbers $0,$ $1,$ $2$ and
so on are different. For example, suppose that $3 = 1.$ This is $2\texttt{+1} = 0\texttt{+1}.$ So
$2 = 0$ [part 2]. But $2$ is $1\texttt{+1},$ and $1\texttt{+1} \ne 0$ [Numbers (§1.1)]. So
$3 \ne 1.$ For any other two of these numbers, part 2 is used until one of the two numbers is $0.$

### 1.3.2 Sums and order

**Definition 1.9 (sum).** The ***sum*** $j + k$ is defined by recursion on $k$:

$$j + 0 = j \qquad\qquad j + k\texttt{+1} = (j + k)\texttt{+1}$$

On the left side of the second equation, $\texttt{+1}$ belongs only to $k$ (§1.1.7.4).

**Example.** The following table shows how $2 + 2$ is calculated:

| Step | Result | Reason |
|---|---|---|
| 1 | $2 + 0 = 2$ | first equation |
| 2 | $2 + 1 = 2\texttt{+1} = 3$ | second equation with $0$ for $k,$ and step 1 |
| 3 | $2 + 2 = 3\texttt{+1} = 4$ | second equation with $1$ for $k,$ and step 2 |

**The sum of a number and $1.$** For every number $j,$ $j + 1 = j\texttt{+1}.$ The reason is that
$1$ stands for $0\texttt{+1}.$ So $j + 1$ is $(j + 0)\texttt{+1}$ [second equation, with $0$ for
$k$], and $j + 0$ is $j$ [first equation].

**How the next number is written.** From here on, we write $k + 1$ for $k\texttt{+1},$ also with any
other term of the kind number in place of $k.$ So $k + 1$ is still the form that is used in
definitions by cases and by recursion (§1.1.8.3), and in Induction on numbers. What was stated with
$\texttt{+1}$ is cited in the new form too. For example, the second equation of Definition 1.9 is
now written $j + (k + 1) = (j + k) + 1.$

**Lemma 1.2 (how sums behave).**

1. *Adding to* $0$ *changes nothing:* $0 + k = k.$
2. *The next number may be taken on the left:* $(j + 1) + k = (j + k) + 1.$
3. *The order does not matter:* $j + k = k + j.$
4. *The grouping does not matter:* $(j + k) + l = j + (k + l).$
5. *The same summand on both sides can be left out:* $j + l = k + l \Rightarrow j = k.$

*Approach.* Induction on $k,$ the second summand, because addition is defined by recursion on it.

*Proof of part 1.* By Induction on $k,$ where $P(k)$ is: $0 + k = k.$

1 *Base.*

2 $0 + 0 = 0$ [Definition 1.9].

3 *Step.*

> 4 **Any** number $k.$
>
> > 5 **Suppose** $0 + k = k$ (the induction hypothesis).
> >
> > 6 $0 + (k + 1) = (0 + k) + 1$ [Definition 1.9].
> >
> > 7 $0 + (k + 1) = k + 1$ [equality, from 6 and the supposition 5].
>
> 8 $P(k) \Rightarrow P(k + 1)$ [by $\Rightarrow$ introduction, which ends 5].

9 $\bigwedge k\ (P(k) \Rightarrow P(k + 1))$ [by $\bigwedge$ introduction, which ends 4].

10 $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 2 and 9]. ∎

*Approach.* As for part 1, induction on $k.$

*Proof of part 2.* Let $j$ be any number. The proof is by Induction on $k,$ where $P(k)$ is:
$(j + 1) + k = (j + k) + 1.$

1 *Base.*

2 $(j + 1) + 0 = j + 1$ [Definition 1.9].

3 $j + 0 = j$ [Definition 1.9].

4 $(j + 1) + 0 = (j + 0) + 1$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $k.$
>
> > 7 **Suppose** $(j + 1) + k = (j + k) + 1$ (the induction hypothesis).
> >
> > 8 $(j + 1) + (k + 1) = ((j + 1) + k) + 1$ [Definition 1.9].
> >
> > 9 $(j + 1) + (k + 1) = ((j + k) + 1) + 1$ [equality, from 8 and the supposition 7].
> >
> > 10 $j + (k + 1) = (j + k) + 1$ [Definition 1.9].
> >
> > 11 $(j + 1) + (k + 1) = (j + (k + 1)) + 1$ [equality, from 9 and 10].
>
> 12 $P(k) \Rightarrow P(k + 1)$ [by $\Rightarrow$ introduction, which ends 7].

13 $\bigwedge k\ (P(k) \Rightarrow P(k + 1))$ [by $\bigwedge$ introduction, which ends 6].

14 $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 4 and 13].

15 $\bigwedge j \bigwedge k\ (j + 1) + k = (j + k) + 1$ [by $\bigwedge$ introduction, which ends the scope of $j$]. ∎

*Approach.* Induction on $k.$ Part 1 gives the base, and part 2 moves the added $1$ in the step.

*Proof of part 3.* Let $j$ be any number. The proof is by Induction on $k,$ where $P(k)$ is: $j + k = k + j.$

1 *Base.*

2 $j + 0 = j$ [Definition 1.9].

3 $0 + j = j$ [part 1, with $j$ for $k$].

4 $j + 0 = 0 + j$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $k.$
>
> > 7 **Suppose** $j + k = k + j$ (the induction hypothesis).
> >
> > 8 $j + (k + 1) = (j + k) + 1$ [Definition 1.9].
> >
> > 9 $(k + 1) + j = (k + j) + 1$ [part 2, with $k$ for $j$ and $j$ for $k$].
> >
> > 10 $j + (k + 1) = (k + 1) + j$ [equality, from 8, 9 and the supposition 7].
>
> 11 $P(k) \Rightarrow P(k + 1)$ [by $\Rightarrow$ introduction, which ends 7].

12 $\bigwedge k\ (P(k) \Rightarrow P(k + 1))$ [by $\bigwedge$ introduction, which ends 6].

13 $\bigwedge k\ P(k)$ [Induction on numbers (§1.1), from 4 and 12].

14 $\bigwedge j \bigwedge k\ j + k = k + j$ [by $\bigwedge$ introduction, which ends the scope of $j$]. ∎

*Approach.* Induction on the last summand $l.$ In the step, Definition 1.9 is used for each of the sums.

*Proof of part 4.* Let $j$ and $k$ be any numbers. The proof is by Induction on $l,$ where $P(l)$ is:
$(j + k) + l = j + (k + l).$

1 *Base.*

2 $(j + k) + 0 = j + k$ [Definition 1.9].

3 $k + 0 = k$ [Definition 1.9].

4 $(j + k) + 0 = j + (k + 0)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** number $l.$
>
> > 7 **Suppose** $(j + k) + l = j + (k + l)$ (the induction hypothesis).
> >
> > 8 $(j + k) + (l + 1) = ((j + k) + l) + 1$ [Definition 1.9].
> >
> > 9 $(j + k) + (l + 1) = (j + (k + l)) + 1$ [equality, from 8 and the supposition 7].
> >
> > 10 $j + ((k + l) + 1) = (j + (k + l)) + 1$ [Definition 1.9].
> >
> > 11 $k + (l + 1) = (k + l) + 1$ [Definition 1.9].
> >
> > 12 $(j + k) + (l + 1) = j + (k + (l + 1))$ [equality, from 9, 10 and 11].
>
> 13 $P(l) \Rightarrow P(l + 1)$ [by $\Rightarrow$ introduction, which ends 7].

14 $\bigwedge l\ (P(l) \Rightarrow P(l + 1))$ [by $\bigwedge$ introduction, which ends 6].

15 $\bigwedge l\ P(l)$ [Induction on numbers (§1.1), from 4 and 14].

16 $\bigwedge j \bigwedge k \bigwedge l\ (j + k) + l = j + (k + l)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Approach.* Induction on $l.$ In the step, the added $1$ is removed from both sides by Lemma 1.1, part 2.

*Proof of part 5.* Let $j$ and $k$ be any numbers. The proof is by Induction on $l,$ where $P(l)$ is:
$j + l = k + l \Rightarrow j = k.$

1 *Base.*

> 2 **Suppose** $j + 0 = k + 0.$
>
> 3 $j + 0 = j$ and $k + 0 = k$ [Definition 1.9, twice].
>
> 4 $j = k$ [equality, from 3 and the supposition 2].

5 $P(0)$ [by $\Rightarrow$ introduction, which ends 2].

6 *Step.*

> 7 **Any** number $l.$
>
> > 8 **Suppose** $P(l)$ (the induction hypothesis).
> >
> > > 9 **Suppose** $j + (l + 1) = k + (l + 1).$
> > >
> > > 10 $j + (l + 1) = (j + l) + 1$ and $k + (l + 1) = (k + l) + 1$ [Definition 1.9, twice].
> > >
> > > 11 $(j + l) + 1 = (k + l) + 1$ [equality, from 10 and the supposition 9].
> > >
> > > 12 $j + l = k + l$ [Lemma 1.1, part 2, with $j + l$ and $k + l$ for $j$ and $k,$ from 11].
> > >
> > > 13 $j = k$ [by $\Rightarrow$ elimination, from the supposition 8 and 12].
> >
> > 14 $P(l + 1)$ [by $\Rightarrow$ introduction, which ends 9].
>
> 15 $P(l) \Rightarrow P(l + 1)$ [by $\Rightarrow$ introduction, which ends 8].

16 $\bigwedge l\ (P(l) \Rightarrow P(l + 1))$ [by $\bigwedge$ introduction, which ends 7].

17 $\bigwedge l\ P(l)$ [Induction on numbers (§1.1), from 5 and 16].

18 $\bigwedge j \bigwedge k \bigwedge l\ (j + l = k + l \Rightarrow j = k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

By parts 3 and 4, the order and the grouping in a sum do not matter. From here on, we write sums
without parentheses. A change of the order or the grouping in a sum, by parts 1 to 4, is a routine
step (§1.2.3). Its name in brackets is [sums]. In such a step, $k + 1$ may also be read as the sum
of $k$ and $1,$ because this is the same number.

**Definition 1.10 (order).** $j$ is ***at most*** $k,$ written $j \le k,$ if
$\bigvee i\ k = j + i.$ $j$ is ***smaller*** than $k,$ written $j < k,$ if $j + 1 \le k.$

**Lemma 1.3 (how numbers are ordered).**

1. $0$ *is at most every number, and every number is at most itself and smaller than the next one:* $0 \le k,$ $k \le k,$ $k \le k + 1$ and $k < k + 1.$
2. *Comparisons can be chained:* $j \le k \curlywedge k \le l \Rightarrow j \le l.$
3. *The next numbers are ordered like the numbers:* $j + 1 \le k + 1 \Leftrightarrow j \le k.$
4. *Two numbers can always be compared:* $j \le k \curlyvee k < j.$
5. *Not both comparisons are true:* $\sim\negthinspace (j \le k \curlywedge k < j).$
6. *A number that is at most another one is smaller or the same:* $j \le k \Rightarrow j < k \curlyvee j = k.$
7. *No number is smaller than* $0$ *or smaller than itself:* $\sim\negthinspace (k < 0)$ and $\sim\negthinspace (k < k).$
8. *Smaller than the next number means at most the number:* $j < k + 1 \Leftrightarrow j \le k.$

*Approach.* For each comparison, a suitable $i$ is named in Definition 1.10.

*Proof of part 1.* Let $k$ be any number.

1 $k = 0 + k$ [sums], so $0 \le k$ [Definition 1.10, with $k$ for $i$].

2 $k = k + 0$ [Definition 1.9], so $k \le k$ [Definition 1.10, with $0$ for $i$].

3 $k + 1 = k + 1$ [equality], so $k \le k + 1$ [Definition 1.10, with $1$ for $i$].

4 $k + 1 = (k + 1) + 0$ [Definition 1.9], so $k + 1 \le k + 1$ [Definition 1.10, with $0$ for $i$], so $k < k + 1$ [Definition 1.10].

5 $\bigwedge k\ 0 \le k,$ $\bigwedge k\ k \le k,$ $\bigwedge k\ k \le k + 1$ and $\bigwedge k\ k < k + 1$ [by $\bigwedge$ introduction, which ends the scope of $k,$ from 1, 2, 3 and 4]. ∎

*Approach.* The two numbers that are added to $j$ and to $k$ are added to each other.

*Proof of part 2.* Let $j,$ $k$ and $l$ be any numbers. Suppose that $j \le k \curlywedge k \le l.$

1 $\bigvee i\ k = j + i$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.10].

> 2 **Some** $i$ such that $k = j + i.$
>
> 3 $\bigvee i'\ l = k + i'$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.10].
>
> > 4 **Some** $i'$ such that $l = k + i'.$
> >
> > 5 $l = (j + i) + i'$ [equality, from the choice in 2 and the choice in 4].
> >
> > 6 $l = j + (i + i')$ [sums, from 5].
> >
> > 7 $j \le l$ [Definition 1.10, with $i + i'$ for $i,$ from 6].
>
> 8 $j \le l$ [by $\bigvee$ elimination on 3, which ends 4. The letters $i$ and $i'$ are not free in this statement].

9 $j \le l$ [by $\bigvee$ elimination on 1, which ends 2. The letters $i$ and $i'$ are not free in this statement].

10 $j \le k \curlywedge k \le l \Rightarrow j \le l$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

11 $\bigwedge j \bigwedge k \bigwedge l\ (j \le k \curlywedge k \le l \Rightarrow j \le l)$ [by $\bigwedge$ introduction, which ends the scope of $j,$ $k$ and $l$]. ∎

*Approach.* In both directions, the same number $i$ is used. The $1$ on both sides is removed or added.

*Proof of part 3.* Let $j$ and $k$ be any numbers.

1 *From left to right.*

> 2 **Suppose** $j + 1 \le k + 1.$
>
> 3 $\bigvee i\ k + 1 = (j + 1) + i$ [Definition 1.10, from the supposition 2].
>
> > 4 **Some** $i$ such that $k + 1 = (j + 1) + i.$
> >
> > 5 $k + 1 = (j + i) + 1$ [sums, from the choice in 4].
> >
> > 6 $k = j + i$ [Lemma 1.1, part 2, with $k$ and $j + i$ for $j$ and $k,$ from 5].
> >
> > 7 $j \le k$ [Definition 1.10, from 6].
>
> 8 $j \le k$ [by $\bigvee$ elimination on 3, which ends 4. The letter $i$ is not free in this statement].

9 $j + 1 \le k + 1 \Rightarrow j \le k$ [by $\Rightarrow$ introduction, which ends 2].

10 *From right to left.*

> 11 **Suppose** $j \le k.$
>
> 12 $\bigvee i\ k = j + i$ [Definition 1.10, from the supposition 11].
>
> > 13 **Some** $i$ such that $k = j + i.$
> >
> > 14 $k + 1 = (j + i) + 1$ [equality, from the choice in 13].
> >
> > 15 $k + 1 = (j + 1) + i$ [sums, from 14].
> >
> > 16 $j + 1 \le k + 1$ [Definition 1.10, from 15].
>
> 17 $j + 1 \le k + 1$ [by $\bigvee$ elimination on 12, which ends 13. The letter $i$ is not free in this statement].

18 $j \le k \Rightarrow j + 1 \le k + 1$ [by $\Rightarrow$ introduction, which ends 11].

19 $j + 1 \le k + 1 \Leftrightarrow j \le k$ [by $\curlywedge$ introduction, from 9 and 18].

20 $\bigwedge j \bigwedge k\ (j + 1 \le k + 1 \Leftrightarrow j \le k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Approach.* Induction on $j.$ If $j \le k$ with $i = 0,$ then $k < j + 1,$ and otherwise $j + 1 \le k.$
If $k < j,$ then $k < j + 1.$

*Proof of part 4.* Let $k$ be any number. The proof is by Induction on $j,$ where $P(j)$ is:
$j \le k \curlyvee k < j.$

1 *Base.*

2 $0 \le k$ [part 1], so $P(0)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** number $j.$
>
> > 5 **Suppose** $P(j)$ (the induction hypothesis).
> >
> > > 6 **Case** $j \le k.$
> > >
> > > 7 $\bigvee i\ k = j + i$ [Definition 1.10, from the case 6].
> > >
> > > > 8 **Some** $i$ such that $k = j + i.$
> > > >
> > > > 9 $i = 0 \curlyvee \bigvee i'\ i = i' + 1$ [Lemma 1.1, part 1, with $i$ for $n$ and $i'$ for $k$].
> > > >
> > > > > 10 **Case** $i = 0.$
> > > > >
> > > > > 11 $k = j + 0$ [equality, from the choice in 8 and the case 10].
> > > > >
> > > > > 12 $j + 0 = j$ [Definition 1.9].
> > > > >
> > > > > 13 $j < j + 1$ [part 1, with $j$ for $k$].
> > > > >
> > > > > 14 $k < j + 1$ [equality, from 11, 12 and 13].
> > > > >
> > > > > 15 $P(j + 1)$ [by $\curlyvee$ introduction, from 14].
> > > >
> > > > > 16 **Case** $\bigvee i'\ i = i' + 1.$
> > > > >
> > > > > > 17 **Some** $i'$ such that $i = i' + 1.$
> > > > > >
> > > > > > 18 $k = j + (i' + 1)$ [equality, from the choice in 8 and the choice in 17].
> > > > > >
> > > > > > 19 $k = (j + 1) + i'$ [sums, from 18].
> > > > > >
> > > > > > 20 $j + 1 \le k$ [Definition 1.10, with $i'$ for $i,$ from 19].
> > > > > >
> > > > > > 21 $P(j + 1)$ [by $\curlyvee$ introduction, from 20].
> > > > >
> > > > > 22 $P(j + 1)$ [by $\bigvee$ elimination on the case 16, which ends 17. The letter $i'$ is not free in this statement].
> > > >
> > > > 23 $P(j + 1)$ [by $\curlyvee$ elimination on 9, which ends 10 and 16].
> > >
> > > 24 $P(j + 1)$ [by $\bigvee$ elimination on 7, which ends 8. The letter $i$ is not free in this statement].
> >
> > > 25 **Case** $k < j.$
> > >
> > > 26 $k + 1 \le j$ [Definition 1.10, from the case 25].
> > >
> > > 27 $j \le j + 1$ [part 1, with $j$ for $k$].
> > >
> > > 28 $k + 1 \le j + 1$ [part 2, with $k + 1,$ $j$ and $j + 1$ for $j,$ $k$ and $l,$ from 26 and 27].
> > >
> > > 29 $k < j + 1$ [Definition 1.10, from 28].
> > >
> > > 30 $P(j + 1)$ [by $\curlyvee$ introduction, from 29].
> >
> > 31 $P(j + 1)$ [by $\curlyvee$ elimination on the supposition 5, which ends 6 and 25].
>
> 32 $P(j) \Rightarrow P(j + 1)$ [by $\Rightarrow$ introduction, which ends 5].

33 $\bigwedge j\ (P(j) \Rightarrow P(j + 1))$ [by $\bigwedge$ introduction, which ends 4].

34 $\bigwedge j\ P(j)$ [Induction on numbers (§1.1), from 2 and 33].

35 $\bigwedge k \bigwedge j\ (j \le k \curlyvee k < j)$ [by $\bigwedge$ introduction, which ends the scope of $k$]. ∎

*Approach.* From both comparisons together, $0$ would be the next number after some number.

*Proof of part 5.* Let $j$ and $k$ be any numbers. Suppose that $j \le k \curlywedge k < j.$

1 $\bigvee i\ k = j + i$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.10].

> 2 **Some** $i$ such that $k = j + i.$
>
> 3 $k + 1 \le j$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.10].
>
> 4 $\bigvee i'\ j = (k + 1) + i'$ [Definition 1.10, from 3].
>
> > 5 **Some** $i'$ such that $j = (k + 1) + i'.$
> >
> > 6 $k = ((k + 1) + i') + i$ [equality, from the choice in 2 and the choice in 5].
> >
> > 7 $0 + k = ((i' + i) + 1) + k$ [sums, from 6].
> >
> > 8 $0 = (i' + i) + 1$ [Lemma 1.2, part 5, with $0,$ $(i' + i) + 1$ and $k$ for $j,$ $k$ and $l,$ from 7].
> >
> > 9 $(i' + i) + 1 \ne 0$ [Numbers (§1.1)].
> >
> > 10 $(i' + i) + 1 = 0$ [equality, from 8].
> >
> > 11 $\sharp$ [by $\Rightarrow$ elimination, from 9 and 10].
>
> 12 $\sharp$ [by $\bigvee$ elimination on 4, which ends 5. The letters $i$ and $i'$ are not free in this statement].

13 $\sharp$ [by $\bigvee$ elimination on 1, which ends 2. The letters $i$ and $i'$ are not free in this statement].

14 $\sim\negthinspace (j \le k \curlywedge k < j)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

15 $\bigwedge j \bigwedge k\ \sim\negthinspace (j \le k \curlywedge k < j)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Approach.* Let $k = j + i.$ If $i$ is $0,$ the numbers are the same. Otherwise, one unit of $i$ is taken over to $j.$

*Proof of part 6.* Let $j$ and $k$ be any numbers. Suppose that $j \le k.$

1 $\bigvee i\ k = j + i$ [Definition 1.10, from the supposition of the proof].

> 2 **Some** $i$ such that $k = j + i.$
>
> 3 $i = 0 \curlyvee \bigvee i'\ i = i' + 1$ [Lemma 1.1, part 1, with $i$ for $n$ and $i'$ for $k$].
>
> > 4 **Case** $i = 0.$
> >
> > 5 $k = j + 0$ [equality, from the choice in 2 and the case 4].
> >
> > 6 $j + 0 = j$ [Definition 1.9].
> >
> > 7 $j = k$ [equality, from 5 and 6].
> >
> > 8 $j < k \curlyvee j = k$ [by $\curlyvee$ introduction, from 7].
>
> > 9 **Case** $\bigvee i'\ i = i' + 1.$
> >
> > > 10 **Some** $i'$ such that $i = i' + 1.$
> > >
> > > 11 $k = j + (i' + 1)$ [equality, from the choice in 2 and the choice in 10].
> > >
> > > 12 $k = (j + 1) + i'$ [sums, from 11].
> > >
> > > 13 $j + 1 \le k$ [Definition 1.10, with $i'$ for $i,$ from 12].
> > >
> > > 14 $j < k$ [Definition 1.10, from 13].
> > >
> > > 15 $j < k \curlyvee j = k$ [by $\curlyvee$ introduction, from 14].
> >
> > 16 $j < k \curlyvee j = k$ [by $\bigvee$ elimination on the case 9, which ends 10. The letter $i'$ is not free in this statement].
>
> 17 $j < k \curlyvee j = k$ [by $\curlyvee$ elimination on 3, which ends 4 and 9].

18 $j < k \curlyvee j = k$ [by $\bigvee$ elimination on 1, which ends 2. The letter $i$ is not free in this statement].

19 $j \le k \Rightarrow j < k \curlyvee j = k$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

20 $\bigwedge j \bigwedge k\ (j \le k \Rightarrow j < k \curlyvee j = k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Approach.* Both follow from part 5, because $0 \le k$ and $k \le k.$

*Proof of part 7.* Let $k$ be any number.

1 $0 \le k$ and $k \le k$ [part 1].

2 We show that $\sim\negthinspace (k < 0).$

> 3 **Suppose** $k < 0.$
>
> 4 $\sharp$ [part 5, with $0$ for $j,$ from 1 and the supposition 3].

5 $\sim\negthinspace (k < 0)$ [by $\Rightarrow$ introduction, which ends 3].

6 We show that $\sim\negthinspace (k < k).$

> 7 **Suppose** $k < k.$
>
> 8 $\sharp$ [part 5, with $k$ for $j,$ from 1 and the supposition 7].

9 $\sim\negthinspace (k < k)$ [by $\Rightarrow$ introduction, which ends 7].

10 $\bigwedge k\ \sim\negthinspace (k < 0)$ and $\bigwedge k\ \sim\negthinspace (k < k)$ [by $\bigwedge$ introduction, which ends the scope of $k,$ from 5 and 9]. ∎

*Approach.* By Definition 1.10, this is part 3.

*Proof of part 8.* Let $j$ and $k$ be any numbers.

1 $j + 1 \le k + 1 \Leftrightarrow j \le k$ [part 3].

2 $j < k + 1 \Leftrightarrow j \le k$ [Definition 1.10, from 1].

3 $\bigwedge j \bigwedge k\ (j < k + 1 \Leftrightarrow j \le k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

### 1.3.3 Decidable properties

**Definition 1.11 (decidable).** Let $P(r)$ be a property, and let $F$ be a function whose value is a
number.

1. $F$ is a ***test*** for $P(r)$ if this statement has been proved: $\bigwedge r\ (F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)).$
2. A property is ***decidable*** if there is a test for it.

In this definition and in Lemmas 1.4 and 1.5, $r$ can stand for several objects (§1.1.9.8). For
example, a test for a property $P(j, k)$ is a function $F$ with two arguments, for which
$\bigwedge j \bigwedge k\ (F(j, k) = 1 \curlywedge P(j, k) \curlyvee F(j, k) = 0 \curlywedge \sim\negthinspace P(j, k))$
has been proved.

**Definition 1.12 (alternative values).** The value of $\mathrm{cond}$ is one of its last two
arguments, which have the same kind. It is defined by cases for its first argument, a number:

$$\mathrm{cond}(0, p, q) = q \qquad\qquad \mathrm{cond}(k + 1, p, q) = p$$

**Example.** $\mathrm{cond}(1, 5, 7)$ is $5,$ because $1$ is $0 + 1.$ $\mathrm{cond}(0, 5, 7)$ is
$7.$

**Lemma 1.4 (a property with a test is true or false, and the test selects a value).**

*Letters:* $P(r),$ a property; $F,$ a test for it.

*Instance:* let $P(k)$ be $k = 0,$ and let $F$ be the function with $F(k) = \mathrm{cond}(k, 0, 1).$
$F$ is a test for $k = 0,$ because $F(0) = 1,$ $F(k + 1) = 0$ and $k + 1 \ne 0.$ So part 1 says that
$k = 0 \curlyvee k \ne 0.$

*Statement:*

1. *Every object has the property or not:* $P(r) \curlyvee \sim\negthinspace P(r).$
2. *If the property is true, the test selects the first value:* $P(r) \Rightarrow F(r) = 1$ and $P(r) \Rightarrow \mathrm{cond}(F(r), p, q) = p.$
3. *If it is false, the test selects the second value:* $\sim\negthinspace P(r) \Rightarrow F(r) = 0$ and $\sim\negthinspace P(r) \Rightarrow \mathrm{cond}(F(r), p, q) = q.$

*Approach.* The two alternatives of Definition 1.11 are considered.

*Proof of part 1.* Let $r$ be any object.

1 $F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)$ [Definition 1.11].

> 2 **Case** $F(r) = 1 \curlywedge P(r).$
>
> 3 $P(r) \curlyvee \sim\negthinspace P(r)$ [by $\curlywedge$ elimination on the case 2, then $\curlyvee$ introduction].

> 4 **Case** $F(r) = 0 \curlywedge \sim\negthinspace P(r).$
>
> 5 $P(r) \curlyvee \sim\negthinspace P(r)$ [by $\curlywedge$ elimination on the case 4, then $\curlyvee$ introduction].

6 $P(r) \curlyvee \sim\negthinspace P(r)$ [by $\curlyvee$ elimination on 1, which ends 2 and 4].

7 $\bigwedge r\ (P(r) \curlyvee \sim\negthinspace P(r))$ [by $\bigwedge$ introduction, which ends the scope of $r$]. ∎

*Approach.* The alternative in which the property is false contradicts the supposition. So $F(r) = 1,$ and
$\mathrm{cond}$ gives its second argument.

*Proof of part 2.* Let $r,$ $p$ and $q$ be any objects. Suppose that $P(r).$

1 $F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)$ [Definition 1.11].

> 2 **Case** $F(r) = 1 \curlywedge P(r).$
>
> 3 $F(r) = 1$ [by $\curlywedge$ elimination, from the case 2].

> 4 **Case** $F(r) = 0 \curlywedge \sim\negthinspace P(r).$
>
> 5 $\sharp$ [by $\curlywedge$ elimination on the case 4, then $\Rightarrow$ elimination, from the supposition of the proof].
>
> 6 $F(r) = 1$ [by $\sharp$ elimination, from 5].

7 $F(r) = 1$ [by $\curlyvee$ elimination on 1, which ends 2 and 4].

8 $\mathrm{cond}(1, p, q) = p$ [Definition 1.12, with $0$ for $k$].

9 $\mathrm{cond}(F(r), p, q) = p$ [equality, from 7 and 8].

10 $P(r) \Rightarrow F(r) = 1$ and $P(r) \Rightarrow \mathrm{cond}(F(r), p, q) = p$ [by $\Rightarrow$ introduction, which ends the supposition of the proof, from 7 and 9].

11 $\bigwedge r \bigwedge p \bigwedge q\ (P(r) \Rightarrow F(r) = 1)$ and $\bigwedge r \bigwedge p \bigwedge q\ (P(r) \Rightarrow \mathrm{cond}(F(r), p, q) = p)$ [by $\bigwedge$ introduction, which ends the scope of $r,$ $p$ and $q$]. ∎

*Approach.* As for part 2, with the other alternative.

*Proof of part 3.* Let $r,$ $p$ and $q$ be any objects. Suppose that $\sim\negthinspace P(r).$

1 $F(r) = 1 \curlywedge P(r) \curlyvee F(r) = 0 \curlywedge \sim\negthinspace P(r)$ [Definition 1.11].

> 2 **Case** $F(r) = 1 \curlywedge P(r).$
>
> 3 $\sharp$ [by $\curlywedge$ elimination on the case 2, then $\Rightarrow$ elimination, from the supposition of the proof].
>
> 4 $F(r) = 0$ [by $\sharp$ elimination, from 3].

> 5 **Case** $F(r) = 0 \curlywedge \sim\negthinspace P(r).$
>
> 6 $F(r) = 0$ [by $\curlywedge$ elimination, from the case 5].

7 $F(r) = 0$ [by $\curlyvee$ elimination on 1, which ends 2 and 5].

8 $\mathrm{cond}(0, p, q) = q$ [Definition 1.12].

9 $\mathrm{cond}(F(r), p, q) = q$ [equality, from 7 and 8].

10 $\sim\negthinspace P(r) \Rightarrow F(r) = 0$ and $\sim\negthinspace P(r) \Rightarrow \mathrm{cond}(F(r), p, q) = q$ [by $\Rightarrow$ introduction, which ends the supposition of the proof, from 7 and 9].

11 $\bigwedge r \bigwedge p \bigwedge q\ (\sim\negthinspace P(r) \Rightarrow F(r) = 0)$ and $\bigwedge r \bigwedge p \bigwedge q\ (\sim\negthinspace P(r) \Rightarrow \mathrm{cond}(F(r), p, q) = q)$ [by $\bigwedge$ introduction, which ends the scope of $r,$ $p$ and $q$]. ∎

By part 1, a proof may be based on the alternatives $P(r)$ and $\sim\negthinspace P(r)$ if $P(r)$ is
decidable.

**How alternative values are written.** In a function definition, we write the term
$\mathrm{cond}(F(r), X, Y)$ as: $X$ if $P(r),$ and $Y$ otherwise. We do the same with any tuple in
place of $r.$ By parts 2 and 3, the value of this term is $X$ if $P(r),$ and $Y$ if
$\sim\negthinspace P(r).$ A step that uses part 2 or part 3 in this way cites the definition of the
function, and Lemma 1.4.

**Lemma 1.5 (tests can be combined).**

*Letters:* $P(r)$ and $Q(r),$ properties; $F$ and $G,$ tests for them.

*Instance:* let $P(k)$ and $F$ be as in the instance of Lemma 1.4. Then part 1 says that the
function $H_1$ with $H_1(k) = \mathrm{cond}(F(k), 0, 1)$ is a test for $k \ne 0.$

*Statement:* The functions in the following table are tests for the properties in the first column.

| Property | Test |
|---|---|
| 1. $\sim\negthinspace P(r)$ | $H_1(r) = \mathrm{cond}(F(r), 0, 1)$ |
| 2. $P(r) \curlywedge Q(r)$ | $H_2(r) = \mathrm{cond}(F(r), G(r), 0)$ |
| 3. $P(r) \curlyvee Q(r)$ | $H_3(r) = \mathrm{cond}(F(r), 1, G(r))$ |

*Approach.* Both cases, $P(r)$ and $\sim\negthinspace P(r),$ are considered, and the value of $H_1$ is calculated in
each of them by Lemma 1.4.

*Proof of part 1.* $R(r)$ is
$H_1(r) = 1 \curlywedge \sim\negthinspace P(r) \curlyvee H_1(r) = 0 \curlywedge \sim\negthinspace (\sim\negthinspace P(r)).$
Let $r$ be any object.

1 $P(r) \curlyvee \sim\negthinspace P(r)$ [Lemma 1.4, part 1].

> 2 **Case** $P(r).$
>
> 3 $H_1(r) = 0$ [definition of $H_1$ and Lemma 1.4, part 2, from the case 2].
>
> > 4 **Suppose** $\sim\negthinspace P(r).$
> >
> > 5 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 4 and the case 2].
>
> 6 $\sim\negthinspace (\sim\negthinspace P(r))$ [by $\Rightarrow$ introduction, which ends 4].
>
> 7 $H_1(r) = 0 \curlywedge \sim\negthinspace (\sim\negthinspace P(r))$ [by $\curlywedge$ introduction, from 3 and 6].
>
> 8 $R(r)$ [by $\curlyvee$ introduction, from 7].

> 9 **Case** $\sim\negthinspace P(r).$
>
> 10 $H_1(r) = 1$ [definition of $H_1$ and Lemma 1.4, part 3, from the case 9].
>
> 11 $H_1(r) = 1 \curlywedge \sim\negthinspace P(r)$ [by $\curlywedge$ introduction, from 10 and the case 9].
>
> 12 $R(r)$ [by $\curlyvee$ introduction, from 11].

13 $R(r)$ [by $\curlyvee$ elimination on 1, which ends 2 and 9].

14 $\bigwedge r\ R(r)$ [by $\bigwedge$ introduction, which ends the scope of $r$]. ∎

*Approach.* As for part 1. If $P(r)$ is true, the value of $H_2$ is that of $G,$ so the two alternatives for $Q(r)$
are considered too.

*Proof of part 2.* $R(r)$ is
$H_2(r) = 1 \curlywedge (P(r) \curlywedge Q(r)) \curlyvee H_2(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlywedge Q(r)).$
Let $r$ be any object.

1 $P(r) \curlyvee \sim\negthinspace P(r)$ [Lemma 1.4, part 1].

> 2 **Case** $P(r).$
>
> 3 $H_2(r) = G(r)$ [definition of $H_2$ and Lemma 1.4, part 2, from the case 2].
>
> 4 $G(r) = 1 \curlywedge Q(r) \curlyvee G(r) = 0 \curlywedge \sim\negthinspace Q(r)$ [Definition 1.11].
>
> > 5 **Case** $G(r) = 1 \curlywedge Q(r).$
> >
> > 6 $H_2(r) = 1$ [by $\curlywedge$ elimination on the case 5, then equality, from 3].
> >
> > 7 $H_2(r) = 1 \curlywedge (P(r) \curlywedge Q(r))$ [by $\curlywedge$ elimination on the case 5, then $\curlywedge$ introduction, twice, from 6 and the case 2].
> >
> > 8 $R(r)$ [by $\curlyvee$ introduction, from 7].
>
> > 9 **Case** $G(r) = 0 \curlywedge \sim\negthinspace Q(r).$
> >
> > 10 $H_2(r) = 0$ [by $\curlywedge$ elimination on the case 9, then equality, from 3].
> >
> > > 11 **Suppose** $P(r) \curlywedge Q(r).$
> > >
> > > 12 $\sharp$ [by $\curlywedge$ elimination on the case 9 and the supposition 11, then $\Rightarrow$ elimination].
> >
> > 13 $\sim\negthinspace (P(r) \curlywedge Q(r))$ [by $\Rightarrow$ introduction, which ends 11].
> >
> > 14 $H_2(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlywedge Q(r))$ [by $\curlywedge$ introduction, from 10 and 13].
> >
> > 15 $R(r)$ [by $\curlyvee$ introduction, from 14].
>
> 16 $R(r)$ [by $\curlyvee$ elimination on 4, which ends 5 and 9].

> 17 **Case** $\sim\negthinspace P(r).$
>
> 18 $H_2(r) = 0$ [definition of $H_2$ and Lemma 1.4, part 3, from the case 17].
>
> > 19 **Suppose** $P(r) \curlywedge Q(r).$
> >
> > 20 $\sharp$ [by $\curlywedge$ elimination on the supposition 19, then $\Rightarrow$ elimination, from the case 17].
>
> 21 $\sim\negthinspace (P(r) \curlywedge Q(r))$ [by $\Rightarrow$ introduction, which ends 19].
>
> 22 $H_2(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlywedge Q(r))$ [by $\curlywedge$ introduction, from 18 and 21].
>
> 23 $R(r)$ [by $\curlyvee$ introduction, from 22].

24 $R(r)$ [by $\curlyvee$ elimination on 1, which ends 2 and 17].

25 $\bigwedge r\ R(r)$ [by $\bigwedge$ introduction, which ends the scope of $r$]. ∎

*Approach.* As for part 2. Here, the value of $H_3$ is that of $G$ if $P(r)$ is false.

*Proof of part 3.* $R(r)$ is
$H_3(r) = 1 \curlywedge (P(r) \curlyvee Q(r)) \curlyvee H_3(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlyvee Q(r)).$
Let $r$ be any object.

1 $P(r) \curlyvee \sim\negthinspace P(r)$ [Lemma 1.4, part 1].

> 2 **Case** $P(r).$
>
> 3 $H_3(r) = 1$ [definition of $H_3$ and Lemma 1.4, part 2, from the case 2].
>
> 4 $P(r) \curlyvee Q(r)$ [by $\curlyvee$ introduction, from the case 2].
>
> 5 $H_3(r) = 1 \curlywedge (P(r) \curlyvee Q(r))$ [by $\curlywedge$ introduction, from 3 and 4].
>
> 6 $R(r)$ [by $\curlyvee$ introduction, from 5].

> 7 **Case** $\sim\negthinspace P(r).$
>
> 8 $H_3(r) = G(r)$ [definition of $H_3$ and Lemma 1.4, part 3, from the case 7].
>
> 9 $G(r) = 1 \curlywedge Q(r) \curlyvee G(r) = 0 \curlywedge \sim\negthinspace Q(r)$ [Definition 1.11].
>
> > 10 **Case** $G(r) = 1 \curlywedge Q(r).$
> >
> > 11 $H_3(r) = 1$ [by $\curlywedge$ elimination on the case 10, then equality, from 8].
> >
> > 12 $P(r) \curlyvee Q(r)$ [by $\curlywedge$ elimination on the case 10, then $\curlyvee$ introduction].
> >
> > 13 $H_3(r) = 1 \curlywedge (P(r) \curlyvee Q(r))$ [by $\curlywedge$ introduction, from 11 and 12].
> >
> > 14 $R(r)$ [by $\curlyvee$ introduction, from 13].
>
> > 15 **Case** $G(r) = 0 \curlywedge \sim\negthinspace Q(r).$
> >
> > 16 $H_3(r) = 0$ [by $\curlywedge$ elimination on the case 15, then equality, from 8].
> >
> > > 17 **Suppose** $P(r) \curlyvee Q(r).$
> > >
> > > > 18 **Case** $P(r).$
> > > >
> > > > 19 $\sharp$ [by $\Rightarrow$ elimination, from the case 7 and the case 18].
> > >
> > > > 20 **Case** $Q(r).$
> > > >
> > > > 21 $\sharp$ [by $\curlywedge$ elimination on the case 15, then $\Rightarrow$ elimination, from the case 20].
> > >
> > > 22 $\sharp$ [by $\curlyvee$ elimination on the supposition 17, which ends 18 and 20].
> >
> > 23 $\sim\negthinspace (P(r) \curlyvee Q(r))$ [by $\Rightarrow$ introduction, which ends 17].
> >
> > 24 $H_3(r) = 0 \curlywedge \sim\negthinspace (P(r) \curlyvee Q(r))$ [by $\curlywedge$ introduction, from 16 and 23].
> >
> > 25 $R(r)$ [by $\curlyvee$ introduction, from 24].
>
> 26 $R(r)$ [by $\curlyvee$ elimination on 9, which ends 10 and 15].

27 $R(r)$ [by $\curlyvee$ elimination on 1, which ends 2 and 7].

28 $\bigwedge r\ R(r)$ [by $\bigwedge$ introduction, which ends the scope of $r$]. ∎

**The functions for comparing numbers.** The value of $\mathrm{le}(j, k)$ is $1$ if $j \le k,$ and
$0$ otherwise. Lemma 1.6 proves that the function has these values. It is defined by recursion on
its first argument:

$$\mathrm{le}(0, k) = 1 \qquad\qquad \mathrm{le}(j + 1, k) = \mathrm{cond}(k, \mathrm{le}(j, \mathrm{pred}(k)), 0)$$

The function $\mathrm{lt}$ is given by the explicit definition
$\mathrm{lt}(j, k) = \mathrm{le}(j + 1, k).$

**Example.** $\mathrm{le}(1, 2)$ is $\mathrm{cond}(2, \mathrm{le}(0, \mathrm{pred}(2)), 0).$ This is
$\mathrm{le}(0, 1),$ which is $1.$

**The functions for comparing symbols.** The function $\mathrm{class}$ is defined by cases. The following table
gives its values, and those of $\mathrm{index}$ (§1.1.8.3):

| $p$ | $\lambda$ | $\Pi$ | $\ulcorner$ | $\urcorner$ | $:$ | $.$ | $\vdash$ | $\equiv$ | $\mathsf{ctx}$ | $\mathsf v_k$ | $\mathsf U_k$ | $\mu$ | $\mid$ | $\mathsf{end}$ | $\mathsf c_k$ | $\mathsf r_k$ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| $\mathrm{class}(p)$ | $0$ | $1$ | $2$ | $3$ | $4$ | $5$ | $6$ | $7$ | $8$ | $9$ | $10$ | $11$ | $12$ | $13$ | $14$ | $15$ |
| $\mathrm{index}(p)$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $0$ | $k$ | $k$ | $0$ | $0$ | $0$ | $k$ | $k$ |

**Lemma 1.6 (numbers and symbols can be compared).**

1. $\mathrm{le}$ is a test for $j \le k.$
2. $\mathrm{lt}$ is a test for $j < k.$
3. $j = k$ is decidable, for numbers $j$ and $k.$
4. $p = q \Leftrightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q),$ for symbols $p$ and $q.$
5. $p = q$ is decidable, for symbols $p$ and $q.$

*Approach.* Induction on $j,$ for all $k$ at once. In the step, $k$ is $0,$ or $k'\texttt{+1}$ for some $k'.$ In the
second case, the function goes on with $j$ and $k',$ and the induction hypothesis is used for $k'.$

*Proof of part 1.* $R(j, k)$ is
$\mathrm{le}(j, k) = 1 \curlywedge j \le k \curlyvee \mathrm{le}(j, k) = 0 \curlywedge \sim\negthinspace (j \le k).$
By Induction on $j,$ where $P(j)$ is: $\bigwedge k\ R(j, k).$

1 *Base.*

> 2 **Any** number $k.$
>
> 3 $\mathrm{le}(0, k) = 1$ [definition of $\mathrm{le}$].
>
> 4 $0 \le k$ [Lemma 1.3, part 1].
>
> 5 $\mathrm{le}(0, k) = 1 \curlywedge 0 \le k$ [by $\curlywedge$ introduction, from 3 and 4].
>
> 6 $R(0, k)$ [by $\curlyvee$ introduction, from 5].

7 $P(0)$ [by $\bigwedge$ introduction, which ends 2].

8 *Step.*

> 9 **Any** number $j.$
>
> > 10 **Suppose** $P(j)$ (the induction hypothesis).
> >
> > > 11 **Any** number $k.$
> > >
> > > 12 $k = 0 \curlyvee \bigvee k'\ k = k' + 1$ [Lemma 1.1, part 1, with $k$ for $n$ and $k'$ for $k$].
> > >
> > > > 13 **Case** $k = 0.$
> > > >
> > > > 14 $\mathrm{le}(j + 1, 0) = \mathrm{cond}(0, \mathrm{le}(j, \mathrm{pred}(0)), 0)$ [definition of $\mathrm{le}$].
> > > >
> > > > 15 $\mathrm{cond}(0, \mathrm{le}(j, \mathrm{pred}(0)), 0) = 0$ [Definition 1.12].
> > > >
> > > > 16 $\mathrm{le}(j + 1, 0) = 0$ [equality, from 14 and 15].
> > > >
> > > > 17 $\sim\negthinspace (j < 0)$ [Lemma 1.3, part 7, with $j$ for $k$], so $\sim\negthinspace (j + 1 \le 0)$ [Definition 1.10].
> > > >
> > > > 18 $\mathrm{le}(j + 1, 0) = 0 \curlywedge \sim\negthinspace (j + 1 \le 0)$ [by $\curlywedge$ introduction, from 16 and 17].
> > > >
> > > > 19 $R(j + 1, 0)$ [by $\curlyvee$ introduction, from 18].
> > > >
> > > > 20 $R(j + 1, k)$ [equality, from 19 and the case 13].
> > >
> > > > 21 **Case** $\bigvee k'\ k = k' + 1.$
> > > >
> > > > > 22 **Some** $k'$ such that $k = k' + 1.$
> > > > >
> > > > > 23 $\mathrm{le}(j + 1, k' + 1) = \mathrm{cond}(k' + 1, \mathrm{le}(j, \mathrm{pred}(k' + 1)), 0)$ [definition of $\mathrm{le}$].
> > > > >
> > > > > 24 $\mathrm{cond}(k' + 1, \mathrm{le}(j, \mathrm{pred}(k' + 1)), 0) = \mathrm{le}(j, \mathrm{pred}(k' + 1))$ [Definition 1.12].
> > > > >
> > > > > 25 $\mathrm{le}(j + 1, k' + 1) = \mathrm{le}(j, \mathrm{pred}(k' + 1))$ [equality, from 23 and 24].
> > > > >
> > > > > 26 $\mathrm{pred}(k' + 1) = k'$ [definition of $\mathrm{pred}$ (§1.1.8.3)].
> > > > >
> > > > > 27 $\mathrm{le}(j + 1, k' + 1) = \mathrm{le}(j, k')$ [equality, from 25 and 26].
> > > > >
> > > > > 28 $j + 1 \le k' + 1 \Leftrightarrow j \le k'$ [Lemma 1.3, part 3, with $k'$ for $k$].
> > > > >
> > > > > 29 $R(j, k')$ [by $\bigwedge$ elimination, with $k'$ for $k,$ from the supposition 10].
> > > > >
> > > > > 30 $\mathrm{le}(j + 1, k' + 1) = 1 \curlywedge j \le k' \curlyvee \mathrm{le}(j + 1, k' + 1) = 0 \curlywedge \sim\negthinspace (j \le k')$ [equality, from 27 and 29].
> > > > >
> > > > > 31 $R(j + 1, k' + 1)$ [equivalence, from 28 and 30].
> > > > >
> > > > > 32 $R(j + 1, k)$ [equality, from 31 and the choice in 22].
> > > >
> > > > 33 $R(j + 1, k)$ [by $\bigvee$ elimination on the case 21, which ends 22. The letter $k'$ is not free in this statement].
> > >
> > > 34 $R(j + 1, k)$ [by $\curlyvee$ elimination on 12, which ends 13 and 21].
> >
> > 35 $P(j + 1)$ [by $\bigwedge$ introduction, which ends 11].
>
> 36 $P(j) \Rightarrow P(j + 1)$ [by $\Rightarrow$ introduction, which ends 10].

37 $\bigwedge j\ (P(j) \Rightarrow P(j + 1))$ [by $\bigwedge$ introduction, which ends 9].

38 $\bigwedge j\ P(j)$ [Induction on numbers (§1.1), from 7 and 37]. ∎

*Approach.* This is part 1 for $j + 1,$ because $j < k$ stands for $j + 1 \le k.$

*Proof of part 2.* Let $j$ and $k$ be any numbers.

1 $\mathrm{le}(j + 1, k) = 1 \curlywedge j + 1 \le k \curlyvee \mathrm{le}(j + 1, k) = 0 \curlywedge \sim\negthinspace (j + 1 \le k)$ [part 1, with $j + 1$ for $j$].

2 $\mathrm{lt}(j, k) = \mathrm{le}(j + 1, k)$ [definition of $\mathrm{lt}$].

3 $\mathrm{lt}(j, k) = 1 \curlywedge j + 1 \le k \curlyvee \mathrm{lt}(j, k) = 0 \curlywedge \sim\negthinspace (j + 1 \le k)$ [equality, from 1 and 2].

4 $\mathrm{lt}(j, k) = 1 \curlywedge j < k \curlyvee \mathrm{lt}(j, k) = 0 \curlywedge \sim\negthinspace (j < k)$ [Definition 1.10, from 3].

5 $\bigwedge j \bigwedge k\ (\mathrm{lt}(j, k) = 1 \curlywedge j < k \curlyvee \mathrm{lt}(j, k) = 0 \curlywedge \sim\negthinspace (j < k))$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

*Approach.* $j = k$ is equivalent to $j \le k \curlywedge \sim\negthinspace (j < k).$ For this property, Lemma 1.5
gives a test.

*Proof of part 3.* $H$ is the test for $j \le k \curlywedge \sim\negthinspace (j < k)$ that Lemma 1.5, parts 1 and 2,
gives with the tests $\mathrm{le}$ and $\mathrm{lt}.$ Let $j$ and $k$ be any numbers.

1 *From left to right.*

> 2 **Suppose** $j = k.$
>
> 3 $k \le k$ and $\sim\negthinspace (k < k)$ [Lemma 1.3, parts 1 and 7].
>
> 4 $k \le k \curlywedge \sim\negthinspace (k < k)$ [by $\curlywedge$ introduction, from 3].
>
> 5 $j \le k \curlywedge \sim\negthinspace (j < k)$ [equality, from 4 and the supposition 2].

6 $j = k \Rightarrow j \le k \curlywedge \sim\negthinspace (j < k)$ [by $\Rightarrow$ introduction, which ends 2].

7 *From right to left.*

> 8 **Suppose** $j \le k \curlywedge \sim\negthinspace (j < k).$
>
> 9 $j < k \curlyvee j = k$ [by $\curlywedge$ elimination on the supposition 8, then Lemma 1.3, part 6].
>
> 10 $j = k$ [by $\curlywedge$ elimination on the supposition 8, then equivalence, from 9].

11 $j \le k \curlywedge \sim\negthinspace (j < k) \Rightarrow j = k$ [by $\Rightarrow$ introduction, which ends 8].

12 $j \le k \curlywedge \sim\negthinspace (j < k) \Leftrightarrow j = k$ [by $\curlywedge$ introduction, from 6 and 11].

13 $H(j, k) = 1 \curlywedge (j \le k \curlywedge \sim\negthinspace (j < k)) \curlyvee H(j, k) = 0 \curlywedge \sim\negthinspace (j \le k \curlywedge \sim\negthinspace (j < k))$ [Lemma 1.5, parts 1 and 2, with parts 1 and 2 of this lemma].

14 $H(j, k) = 1 \curlywedge j = k \curlyvee H(j, k) = 0 \curlywedge j \ne k$ [equivalence, from 12 and 13].

15 $\bigwedge j \bigwedge k\ (H(j, k) = 1 \curlywedge j = k \curlyvee H(j, k) = 0 \curlywedge j \ne k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

We call the test $H$ of part 3 $\mathrm{eq}.$

*Approach.* We define a function that finds the symbol again from its two numbers. So two symbols with the same
numbers are the same.

*Proof of part 4.* The function $\mathrm{sgn}$ finds a symbol $p$ from the two numbers $\mathrm{class}(p)$ and
$\mathrm{index}(p).$ $\mathrm{sgn}(n, k)$ is $\lambda$ if $n$ is $0;$ otherwise $\Pi$ if $n$ is $1;$ otherwise
$\ulcorner$ if $n$ is $2;$ and so on, in the order of the table above. For example, the value is $\mathsf v_k$ if $n$
is $9,$ and $\mathsf U_k$ if $n$ is $10.$ It is $\mathsf r_k$ if $n$ is none of the numbers from $0$ to $14.$ The
conditions are decidable [part 3].

1 We show that $\bigwedge p\ \mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p.$

> 2 **Any** symbol $p.$
>
> 3 $\mathrm{Plain}(p) \curlyvee \bigvee k\ p = \mathsf v_k \curlyvee \bigvee k\ p = \mathsf U_k \curlyvee \bigvee k\ p = \mathsf c_k \curlyvee \bigvee k\ p = \mathsf r_k$ [Symbols (§1.1)].
>
> > 4 **Case** $\mathrm{Plain}(p).$
> >
> > 5 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [definitions of $\mathrm{class},$ $\mathrm{index}$ and $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2. There are twelve cases, one for each of these symbols. In each of them, $\mathrm{class}(p)$ is the number under $p$ in the table, and $\mathrm{sgn}$ gives the symbol above this number].
>
> > 6 **Case** $\bigvee k\ p = \mathsf v_k.$
> >
> > > 7 **Some** $k$ such that $p = \mathsf v_k.$
> > >
> > > 8 $\mathrm{class}(p) = 9$ and $\mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the choice in 7].
> > >
> > > 9 $\mathrm{sgn}(9, k) = \mathsf v_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
> > >
> > > 10 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 8, 9 and the choice in 7].
> >
> > 11 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination on the case 6, which ends 7. The letter $k$ is not free in this statement].
>
> > 12 **Case** $\bigvee k\ p = \mathsf U_k.$
> >
> > > 13 **Some** $k$ such that $p = \mathsf U_k.$
> > >
> > > 14 $\mathrm{class}(p) = 10$ and $\mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the choice in 13].
> > >
> > > 15 $\mathrm{sgn}(10, k) = \mathsf U_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
> > >
> > > 16 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 14, 15 and the choice in 13].
> >
> > 17 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination on the case 12, which ends 13. The letter $k$ is not free in this statement].
>
> > 18 **Case** $\bigvee k\ p = \mathsf c_k.$
> >
> > > 19 **Some** $k$ such that $p = \mathsf c_k.$
> > >
> > > 20 $\mathrm{class}(p) = 14$ and $\mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the choice in 19].
> > >
> > > 21 $\mathrm{sgn}(14, k) = \mathsf c_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
> > >
> > > 22 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 20, 21 and the choice in 19].
> >
> > 23 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination on the case 18, which ends 19. The letter $k$ is not free in this statement].
>
> > 24 **Case** $\bigvee k\ p = \mathsf r_k.$
> >
> > > 25 **Some** $k$ such that $p = \mathsf r_k.$
> > >
> > > 26 $\mathrm{class}(p) = 15$ and $\mathrm{index}(p) = k$ [definitions of $\mathrm{class}$ and $\mathrm{index},$ from the choice in 25].
> > >
> > > 27 $\mathrm{sgn}(15, k) = \mathsf r_k$ [definition of $\mathrm{sgn},$ Lemma 1.4, Numbers (§1.1) and Lemma 1.1, part 2].
> > >
> > > 28 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [equality, from 26, 27 and the choice in 25].
> >
> > 29 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigvee$ elimination on the case 24, which ends 25. The letter $k$ is not free in this statement].
>
> 30 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\curlyvee$ elimination on 3, four times, which ends 4, 6, 12, 18 and 24].

31 $\bigwedge p\ \mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ [by $\bigwedge$ introduction, which ends 2].

> 32 **Any** symbols $p$ and $q.$
>
> 33 *From left to right.*
>
> > 34 **Suppose** $p = q.$
> >
> > 35 $\mathrm{class}(p) = \mathrm{class}(q)$ and $\mathrm{index}(p) = \mathrm{index}(q)$ [equality, from the supposition 34].
> >
> > 36 $\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ [by $\curlywedge$ introduction, from 35].
>
> 37 $p = q \Rightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ [by $\Rightarrow$ introduction, which ends 34].
>
> 38 *From right to left.*
>
> > 39 **Suppose** $\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q).$
> >
> > 40 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = \mathrm{sgn}(\mathrm{class}(q), \mathrm{index}(q))$ [by $\curlywedge$ elimination on the supposition 39, then equality].
> >
> > 41 $\mathrm{sgn}(\mathrm{class}(p), \mathrm{index}(p)) = p$ and $\mathrm{sgn}(\mathrm{class}(q), \mathrm{index}(q)) = q$ [by $\bigwedge$ elimination, twice, from 31].
> >
> > 42 $p = q$ [equality, from 40 and 41].
>
> 43 $\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q) \Rightarrow p = q$ [by $\Rightarrow$ introduction, which ends 39].
>
> 44 $p = q \Leftrightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ [by $\curlywedge$ introduction, from 37 and 43].

45 $\bigwedge p \bigwedge q\ (p = q \Leftrightarrow \mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q))$ [by $\bigwedge$ introduction, which ends 32]. ∎

*Approach.* By part 4, it is enough to compare the two numbers of the symbols, and for this we have tests.

*Proof of part 5.* $H$ is the test for
$\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)$ that Lemma 1.5, part 2,
gives with the tests $\mathrm{eq}(\mathrm{class}(p), \mathrm{class}(q))$ and
$\mathrm{eq}(\mathrm{index}(p), \mathrm{index}(q)).$ Let $p$ and $q$ be any symbols.

1 $H(p, q) = 1 \curlywedge (\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q)) \curlyvee H(p, q) = 0 \curlywedge \sim\negthinspace (\mathrm{class}(p) = \mathrm{class}(q) \curlywedge \mathrm{index}(p) = \mathrm{index}(q))$ [Lemma 1.5, part 2, with part 3 of this lemma].

2 $H(p, q) = 1 \curlywedge p = q \curlyvee H(p, q) = 0 \curlywedge p \ne q$ [equivalence, from 1 and part 4].

3 $\bigwedge p \bigwedge q\ (H(p, q) = 1 \curlywedge p = q \curlyvee H(p, q) = 0 \curlywedge p \ne q)$ [by $\bigwedge$ introduction, which ends the scope of $p$ and $q$]. ∎

**Definition 1.13 (larger number).** The ***larger*** of two numbers is given by the function
$\mathrm{max}$: $\mathrm{max}(j, k)$ is $k$ if $j \le k,$ and $j$ otherwise.

**Example.** $\mathrm{max}(3, 5)$ is $5,$ because $3 \le 5.$ $\mathrm{max}(5, 3)$ is $5,$ because
$5 \le 3$ is false.

**Lemma 1.7 (the larger number is at least both numbers).** $j \le \mathrm{max}(j, k)$ and $k \le \mathrm{max}(j, k).$

*Approach.* The two cases of Definition 1.13 are considered. In the second one, $k < j$ by Lemma 1.3, part 4.

*Proof.* Let $j$ and $k$ be any numbers.

1 $j \le k \curlyvee \sim\negthinspace (j \le k)$ [Lemma 1.4, part 1, and Lemma 1.6, part 1].

> 2 **Case** $j \le k.$
>
> 3 $\mathrm{max}(j, k) = k$ [Definition 1.13 and Lemma 1.4, part 2, from the case 2].
>
> 4 $k \le k$ [Lemma 1.3, part 1].
>
> 5 $j \le \mathrm{max}(j, k)$ and $k \le \mathrm{max}(j, k)$ [equality, from 3, 4 and the case 2].

> 6 **Case** $\sim\negthinspace (j \le k).$
>
> 7 $\mathrm{max}(j, k) = j$ [Definition 1.13 and Lemma 1.4, part 3, from the case 6].
>
> 8 $j \le k \curlyvee k < j$ [Lemma 1.3, part 4].
>
> 9 $k < j$ [equivalence, from 8 and the case 6].
>
> 10 $k + 1 \le j$ [Definition 1.10, from 9].
>
> 11 $k \le k + 1$ [Lemma 1.3, part 1].
>
> 12 $k \le j$ [Lemma 1.3, part 2, with $k,$ $k + 1$ and $j$ for $j,$ $k$ and $l,$ from 11 and 10].
>
> 13 $j \le j$ [Lemma 1.3, part 1, with $j$ for $k$].
>
> 14 $j \le \mathrm{max}(j, k)$ and $k \le \mathrm{max}(j, k)$ [equality, from 7, 12 and 13].

15 $j \le \mathrm{max}(j, k)$ and $k \le \mathrm{max}(j, k)$ [by $\curlyvee$ elimination on 1, which ends 2 and 6].

16 $\bigwedge j \bigwedge k\ j \le \mathrm{max}(j, k)$ and $\bigwedge j \bigwedge k\ k \le \mathrm{max}(j, k)$ [by $\bigwedge$ introduction, which ends the scope of $j$ and $k$]. ∎

## 1.4 Lists

This section has three parts: *The forms of lists* (§1.4.1), *Concatenation* (§1.4.2), and
*Entries* (§1.4.3).

### 1.4.1 The forms of lists

**What is used.** A list is a tuple (§1.1.6.2). In our formal language, the following is used about lists: they are formed
from $\varepsilon$ by adding entries in front, functions can be defined by recursion on a list (§1.1.8.4), and there is Induction
on lists (§1.1.10.2). Everything else about lists is proved from this, and from the facts about numbers.

**Definition 1.14 (length).** The ***length*** $|s|$ of a list is a number. It is defined by
recursion on $s$:

$$|\varepsilon| = 0 \qquad\qquad |p :: s| = |s| + 1$$

We say that $s$ is ***shorter*** than $t$ if $|s| < |t|.$

**Example.** $|1 :: (2 :: \varepsilon)|$ is $|2 :: \varepsilon| + 1,$ which is
$(|\varepsilon| + 1) + 1.$ This is $2.$

**Definition 1.15 (first entry and tail).** If $s$ is $p :: t,$ then $\mathrm{first}(s, q)$ is $p,$
and $\mathrm{tail}(s)$ is $t.$ If $s$ is empty, the values are $q$ and $\varepsilon.$ The two
functions are defined by cases:

$$\mathrm{first}(\varepsilon, q) = q \qquad\qquad \mathrm{first}(p :: s, q) = p$$

$$\mathrm{tail}(\varepsilon) = \varepsilon \qquad\qquad \mathrm{tail}(p :: s) = s$$

**Example.** $\mathrm{first}(1 :: (2 :: \varepsilon), 0)$ is $1,$ and
$\mathrm{tail}(1 :: (2 :: \varepsilon))$ is $2 :: \varepsilon.$

**Lemma 1.8 (the forms of lists, and when two lists are the same).**

1. *Every list is empty or has a first entry:* $s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t.$
2. *A list with a first entry is not empty:* $p :: s \ne \varepsilon.$
3. *Two lists are the same if and only if their first entries and their tails are:* $p :: s = q :: t \Leftrightarrow p = q \curlywedge s = t.$

*Approach.* Induction on lists, in which the induction hypothesis is not needed.

*Proof of part 1.* By Induction on lists, where $P(s)$ is:
$s = \varepsilon \curlyvee \bigvee p \bigvee t\ s = p :: t.$

1 *Base.*

2 $\varepsilon = \varepsilon$ [equality], so $P(\varepsilon)$ [by $\curlyvee$ introduction].

3 *Step.*

> 4 **Any** object $p$ and any list $s.$
>
> > 5 **Suppose** $P(s)$ (the induction hypothesis, which is not needed).
> >
> > 6 $p :: s = p :: s$ [equality], so $\bigvee p' \bigvee t\ p :: s = p' :: t$ [by $\bigvee$ introduction, twice, with $p$ for $p'$ and $s$ for $t$], so $P(p :: s)$ [by $\curlyvee$ introduction].
>
> 7 $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends 5].

8 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, which ends 4].

9 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 2 and 8]. ∎

*Approach.* The two lists would have the same length, but one length is $0,$ and the other one is not.

*Proof of part 2.* Let $p$ be any object and $s$ any list. Suppose that $p :: s = \varepsilon.$

1 $|p :: s| = |\varepsilon|$ [equality, from the supposition of the proof].

2 $|p :: s| = |s| + 1$ and $|\varepsilon| = 0$ [Definition 1.14, twice].

3 $|s| + 1 = 0$ [equality, from 1 and 2].

4 $|s| + 1 \ne 0$ [Numbers (§1.1)].

5 $\sharp$ [by $\Rightarrow$ elimination, from 4 and 3].

6 $p :: s \ne \varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

7 $\bigwedge p \bigwedge s\ p :: s \ne \varepsilon$ [by $\bigwedge$ introduction, which ends the scope of $p$ and $s$]. ∎

*Approach.* From left to right, the functions $\mathrm{first}$ and $\mathrm{tail}$ are applied to both sides. The
other direction is an equality step.

*Proof of part 3.* Let $p$ and $q$ be any objects, and $s$ and $t$ any lists.

1 *From left to right.*

> 2 **Suppose** $p :: s = q :: t.$
>
> 3 $\mathrm{first}(p :: s, p) = \mathrm{first}(q :: t, p)$ and $\mathrm{tail}(p :: s) = \mathrm{tail}(q :: t)$ [equality, from the supposition 2].
>
> 4 $\mathrm{first}(p :: s, p) = p$ and $\mathrm{first}(q :: t, p) = q$ [Definition 1.15, twice].
>
> 5 $\mathrm{tail}(p :: s) = s$ and $\mathrm{tail}(q :: t) = t$ [Definition 1.15, twice].
>
> 6 $p = q$ and $s = t$ [equality, from 3, 4 and 5].
>
> 7 $p = q \curlywedge s = t$ [by $\curlywedge$ introduction, from 6].

8 $p :: s = q :: t \Rightarrow p = q \curlywedge s = t$ [by $\Rightarrow$ introduction, which ends 2].

9 *From right to left.*

> 10 **Suppose** $p = q \curlywedge s = t.$
>
> 11 $p :: s = q :: t$ [by $\curlywedge$ elimination on the supposition 10, then equality].

12 $p = q \curlywedge s = t \Rightarrow p :: s = q :: t$ [by $\Rightarrow$ introduction, which ends 10].

13 $p :: s = q :: t \Leftrightarrow p = q \curlywedge s = t$ [by $\curlywedge$ introduction, from 8 and 12].

14 $\bigwedge p \bigwedge q \bigwedge s \bigwedge t\ (p :: s = q :: t \Leftrightarrow p = q \curlywedge s = t)$ [by $\bigwedge$ introduction, which ends the scope of $p,$ $q,$ $s$ and $t$]. ∎

This lemma is used very often. The terms for which its letters stand can always be seen from the
step itself, or from the step that the bracket cites. So brackets do not name them.

**When two lists are the same.** Equality is not defined for lists. As for all objects, it is
governed by the rules Reflexivity and Substitutivity (§1.1.10.4). Two lists are the same if and only if
they have the same entries in the same order. Parts 2 and 3 are the exact form of this. They say for
lists what T3 and C4 say for tuples:

- A list with a first entry is never the empty list.
- Two lists that have a first entry are the same if and only if their first entries are the same and
  their tails are the same.

**Example.** By part 3, $1 :: (2 :: \varepsilon) = 1 :: (3 :: \varepsilon)$ if and only if $1 = 1$
and $2 :: \varepsilon = 3 :: \varepsilon.$ By part 3 again, the second of these equations holds if
and only if $2 = 3$ and $\varepsilon = \varepsilon.$ But $2 \ne 3$ (§1.3.1). So the two lists are
different.

**Example.** Repetitions matter. By part 3, $1 :: (1 :: \varepsilon) = 1 :: \varepsilon$ if and only
if $1 = 1$ and $1 :: \varepsilon = \varepsilon.$ But $1 :: \varepsilon \ne \varepsilon$ [part 2]. So
the two lists are different.

### 1.4.2 Concatenation

**Definition 1.16 (concatenation).** The ***concatenation*** $s\ t$ of two lists is defined by
recursion on $s$:

$$\varepsilon\ t = t \qquad\qquad (p :: s)\ t = p :: (s\ t)$$

**Example.** Let $s$ be $1 :: (2 :: \varepsilon),$ and $t$ be $3 :: \varepsilon.$ Then $s\ t$ is
$1 :: (2 :: (3 :: \varepsilon)).$

**Lemma 1.9 (how concatenation behaves).**

1. *Nothing is added by the empty list:* $s\ \varepsilon = s.$
2. *The grouping does not matter:* $(s\ t)\ u = s\ (t\ u).$
3. *The lengths are added:* $|s\ t| = |s| + |t|.$
4. *Only empty lists have an empty concatenation:* $s\ t = \varepsilon \Rightarrow s = \varepsilon \curlywedge t = \varepsilon.$

*Approach.* Induction on $s,$ because concatenation is defined by recursion on its first argument.

*Proof of part 1.* By Induction on lists, where $P(s)$ is: $s\ \varepsilon = s.$

1 *Base.*

2 $\varepsilon\ \varepsilon = \varepsilon$ [Definition 1.16].

3 *Step.*

> 4 **Any** object $p$ and any list $s.$
>
> > 5 **Suppose** $s\ \varepsilon = s$ (the induction hypothesis).
> >
> > 6 $(p :: s)\ \varepsilon = p :: (s\ \varepsilon)$ [Definition 1.16].
> >
> > 7 $(p :: s)\ \varepsilon = p :: s$ [equality, from 6 and the supposition 5].
>
> 8 $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends 5].

9 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, which ends 4].

10 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 2 and 9]. ∎

*Approach.* As for part 1, induction on $s.$

*Proof of part 2.* Let $t$ and $u$ be any lists. The proof is by Induction on lists, where $P(s)$ is:
$(s\ t)\ u = s\ (t\ u).$

1 *Base.*

2 $\varepsilon\ t = t$ [Definition 1.16].

3 $\varepsilon\ (t\ u) = t\ u$ [Definition 1.16].

4 $(\varepsilon\ t)\ u = \varepsilon\ (t\ u)$ [equality, from 2 and 3].

5 *Step.*

> 6 **Any** object $p$ and any list $s.$
>
> > 7 **Suppose** $(s\ t)\ u = s\ (t\ u)$ (the induction hypothesis).
> >
> > 8 $(p :: s)\ t = p :: (s\ t)$ [Definition 1.16].
> >
> > 9 $(p :: (s\ t))\ u = p :: ((s\ t)\ u)$ [Definition 1.16].
> >
> > 10 $((p :: s)\ t)\ u = p :: (s\ (t\ u))$ [equality, from 8, 9 and the supposition 7].
> >
> > 11 $(p :: s)\ (t\ u) = p :: (s\ (t\ u))$ [Definition 1.16].
> >
> > 12 $((p :: s)\ t)\ u = (p :: s)\ (t\ u)$ [equality, from 10 and 11].
>
> 13 $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends 7].

14 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, which ends 6].

15 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 4 and 14].

16 $\bigwedge t \bigwedge u \bigwedge s\ (s\ t)\ u = s\ (t\ u)$ [by $\bigwedge$ introduction, which ends the scope of $t$ and $u$]. ∎

*Approach.* Induction on $s.$ In the step, both sides become larger by $1.$

*Proof of part 3.* Let $t$ be any list. The proof is by Induction on lists, where $P(s)$ is: $|s\ t| = |s| + |t|.$

1 *Base.*

2 $\varepsilon\ t = t$ [Definition 1.16].

3 $|\varepsilon| = 0$ [Definition 1.14].

4 $0 + |t| = |t|$ [Lemma 1.2, part 1, with $|t|$ for $k$].

5 $|\varepsilon\ t| = |\varepsilon| + |t|$ [equality, from 2, 3 and 4].

6 *Step.*

> 7 **Any** object $p$ and any list $s.$
>
> > 8 **Suppose** $|s\ t| = |s| + |t|$ (the induction hypothesis).
> >
> > 9 $(p :: s)\ t = p :: (s\ t)$ [Definition 1.16].
> >
> > 10 $|p :: (s\ t)| = |s\ t| + 1$ [Definition 1.14].
> >
> > 11 $|(p :: s)\ t| = (|s| + |t|) + 1$ [equality, from 9, 10 and the supposition 8].
> >
> > 12 $|(p :: s)\ t| = (|s| + 1) + |t|$ [sums, from 11].
> >
> > 13 $|p :: s| = |s| + 1$ [Definition 1.14].
> >
> > 14 $|(p :: s)\ t| = |p :: s| + |t|$ [equality, from 12 and 13].
>
> 15 $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends 8].

16 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, which ends 7].

17 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 5 and 16].

18 $\bigwedge t \bigwedge s\ |s\ t| = |s| + |t|$ [by $\bigwedge$ introduction, which ends the scope of $t$]. ∎

*Approach.* If $s$ had a first entry, this would also be the first entry of $s\ t,$ which is empty.

*Proof of part 4.* Let $s$ and $t$ be any lists. Suppose that $s\ t = \varepsilon.$

1 $s = \varepsilon \curlyvee \bigvee p \bigvee s'\ s = p :: s'$ [Lemma 1.8, part 1].

> 2 **Case** $s = \varepsilon.$
>
> 3 $\varepsilon\ t = t$ [Definition 1.16].
>
> 4 $t = \varepsilon$ [equality, from 3, the case 2 and the supposition of the proof].
>
> 5 $s = \varepsilon \curlywedge t = \varepsilon$ [by $\curlywedge$ introduction, from 4 and the case 2].

> 6 **Case** $\bigvee p \bigvee s'\ s = p :: s'.$
>
> > 7 **Some** $p$ and $s'$ such that $s = p :: s'.$
> >
> > 8 $(p :: s')\ t = p :: (s'\ t)$ [Definition 1.16].
> >
> > 9 $p :: (s'\ t) = \varepsilon$ [equality, from 8, the choice in 7 and the supposition of the proof].
> >
> > 10 $p :: (s'\ t) \ne \varepsilon$ [Lemma 1.8, part 2].
> >
> > 11 $\sharp$ [by $\Rightarrow$ elimination, from 10 and 9].
> >
> > 12 $s = \varepsilon \curlywedge t = \varepsilon$ [by $\sharp$ elimination, from 11].
>
> 13 $s = \varepsilon \curlywedge t = \varepsilon$ [by $\bigvee$ elimination on the case 6, twice, which ends 7. The letters $p$ and $s'$ are not free in this statement].

14 $s = \varepsilon \curlywedge t = \varepsilon$ [by $\curlyvee$ elimination on 1, which ends 2 and 6].

15 $s\ t = \varepsilon \Rightarrow s = \varepsilon \curlywedge t = \varepsilon$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

16 $\bigwedge s \bigwedge t\ (s\ t = \varepsilon \Rightarrow s = \varepsilon \curlywedge t = \varepsilon)$ [by $\bigwedge$ introduction, which ends the scope of $s$ and $t$]. ∎

**Without parentheses.** From here on, $s\ t\ u$ stands for $s\ (t\ u),$ and $s\ t\ u\ w$ for
$s\ (t\ (u\ w)),$ and so on. By part 2, the grouping can be changed. Such a change is a routine step
(§1.2.3). Its name in brackets is [grouping].

**Objects as lists.** Where a list is expected, $p$ stands for the list $p :: \varepsilon$ from here
on. So $p\ s$ is $p :: s$ [Definition 1.16]. $s\ p$ is the list $s$ with $p$ ***added at the end***.
For example, $1\ 2\ 3$ is $1 :: (2 :: (3 :: \varepsilon)).$

**Definition 1.17 (occurring in a list).** $q$ ***occurs in*** $s,$ written
$\mathrm{Occurs}(q, s),$ if $\bigvee t \bigvee u\ s = t\ q\ u.$ This says in our
formal language that $q$ is an entry of $s$ (§1.1.6.2).

**Example.** $2$ is an entry of $1\ 2\ 3,$ because this list is $t\ 2\ u,$ where $t$ is the list $1$
and $u$ is the list $3.$

**Commas.** By §1.1.6.2, the list $1\ 2\ 3$ can also be written $1, 2, 3.$ We can also write commas
between lists that are concatenated, as in $s, p, t.$ We always write commas if the entries are
themselves lists.

**Strings of symbols.** Strings of symbols are written without commas (§1.1.6.2). For example,
$\mathsf v_0\ \mathsf v_1$ is a string of symbols. But $\mathsf v_0, \mathsf v_1\ \mathsf v_2$ is a list
of strings of symbols. Its two entries are the strings $\mathsf v_0$ and $\mathsf v_1\ \mathsf v_2.$

**Lemma 1.10 (a list that is not empty can be divided before its end in exactly one way).**

1. *There is an entry at the end:* $s \ne \varepsilon \Rightarrow \bigvee t \bigvee p\ s = t\ p.$
2. *The entry at the end and the list before it are determined:* $t\ p = t'\ p' \Rightarrow t = t' \curlywedge p = p'.$

So if $s$ is not $\varepsilon,$ there is only one such $t,$ and only one such $p.$ We call $p$ the
***last entry*** of $s.$

*Approach.* Induction on $s.$ In the step, $s$ is empty, and then the new entry is also the last one, or $s$ has a
last entry by the induction hypothesis, which is also the last entry of the longer list.

*Proof of part 1.* By Induction on lists, where $P(s)$ is:
$s \ne \varepsilon \Rightarrow \bigvee t \bigvee p\ s = t\ p.$

1 *Base.*

> 2 **Suppose** $\varepsilon \ne \varepsilon.$
>
> 3 $\varepsilon = \varepsilon$ [equality].
>
> 4 $\sharp$ [by $\Rightarrow$ elimination, from the supposition 2 and 3].
>
> 5 $\bigvee t \bigvee p\ \varepsilon = t\ p$ [by $\sharp$ elimination, from 4].

6 $P(\varepsilon)$ [by $\Rightarrow$ introduction, which ends 2].

7 *Step.*

> 8 **Any** object $q$ and any list $s.$
>
> > 9 **Suppose** $P(s)$ (the induction hypothesis).
> >
> > 10 $s = \varepsilon \curlyvee \bigvee q' \bigvee u\ s = q'\ u$ [Lemma 1.8, part 1].
> >
> > > 11 **Case** $s = \varepsilon.$
> > >
> > > 12 $q\ s = q\ \varepsilon$ [equality, from the case 11].
> > >
> > > 13 $q\ \varepsilon = q$ and $\varepsilon\ q = q$ [part 1 of Lemma 1.9, and Definition 1.16].
> > >
> > > 14 $q\ s = \varepsilon\ q$ [equality, from 12 and 13].
> > >
> > > 15 $\bigvee t \bigvee p\ q\ s = t\ p$ [by $\bigvee$ introduction, twice, with $\varepsilon$ for $t$ and $q$ for $p,$ from 14].
> > >
> > > 16 $P(q\ s)$ [by $\Rightarrow$ introduction, from 15].
> >
> > > 17 **Case** $\bigvee q' \bigvee u\ s = q'\ u.$
> > >
> > > > 18 **Some** $q'$ and $u$ such that $s = q'\ u.$
> > > >
> > > > 19 $q'\ u \ne \varepsilon$ [Lemma 1.8, part 2].
> > > >
> > > > 20 $s \ne \varepsilon$ [equality, from 19 and the choice in 18].
> > > >
> > > > 21 $\bigvee t \bigvee p\ s = t\ p$ [by $\Rightarrow$ elimination, from the supposition 9 and 20].
> > > >
> > > > > 22 **Some** $t$ and $p$ such that $s = t\ p.$
> > > > >
> > > > > 23 $q\ s = q\ (t\ p)$ [equality, from the choice in 22].
> > > > >
> > > > > 24 $q\ s = (q\ t)\ p$ [grouping, from 23].
> > > > >
> > > > > 25 $\bigvee t \bigvee p\ q\ s = t\ p$ [by $\bigvee$ introduction, twice, with $q\ t$ for $t,$ from 24].
> > > > >
> > > > > 26 $P(q\ s)$ [by $\Rightarrow$ introduction, from 25].
> > > >
> > > > 27 $P(q\ s)$ [by $\bigvee$ elimination on 21, twice, which ends 22. The letters $q',$ $u,$ $t$ and $p$ are not free in this statement].
> > >
> > > 28 $P(q\ s)$ [by $\bigvee$ elimination on the case 17, twice, which ends 18. The letters $q',$ $u,$ $t$ and $p$ are not free in this statement].
> >
> > 29 $P(q\ s)$ [by $\curlyvee$ elimination on 10, which ends 11 and 17].
>
> 30 $P(s) \Rightarrow P(q\ s)$ [by $\Rightarrow$ introduction, which ends 9].

31 $\bigwedge q \bigwedge s\ (P(s) \Rightarrow P(q\ s))$ [by $\bigwedge$ introduction, which ends 8].

32 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 6 and 31]. ∎

*Approach.* Induction on $t,$ for all $t',$ $p$ and $p'$ at once. $t'$ is empty or has a first entry. If only one of $t$ and
$t'$ is empty, then Lemma 1.8, part 3, shows that $t\ p$ or $u\ p'$ is empty, where $u$ is the tail of $t'.$ By Lemma
1.9, part 4, this is impossible. If both have a first entry, it is removed from both sides.

*Proof of part 2.* By Induction on lists, where $P(t)$ is:
$\bigwedge t' \bigwedge p \bigwedge p'\ (t\ p = t'\ p' \Rightarrow t = t' \curlywedge p = p').$

1 *Base.*

> 2 **Any** list $t'$ and any objects $p$ and $p'.$
>
> > 3 **Suppose** $\varepsilon\ p = t'\ p'.$
> >
> > 4 $t' = \varepsilon \curlyvee \bigvee q \bigvee u\ t' = q\ u$ [Lemma 1.8, part 1].
> >
> > > 5 **Case** $t' = \varepsilon.$
> > >
> > > 6 $\varepsilon\ p = p :: \varepsilon$ and $\varepsilon\ p' = p' :: \varepsilon$ [Definition 1.16].
> > >
> > > 7 $p :: \varepsilon = p' :: \varepsilon$ [equality, from 6, the case 5 and the supposition 3].
> > >
> > > 8 $p = p' \curlywedge \varepsilon = \varepsilon$ [Lemma 1.8, part 3, from left to right, from 7].
> > >
> > > 9 $\varepsilon = t'$ [equality, from the case 5].
> > >
> > > 10 $\varepsilon = t' \curlywedge p = p'$ [by $\curlywedge$ elimination on 8, then $\curlywedge$ introduction, from 9].
> >
> > > 11 **Case** $\bigvee q \bigvee u\ t' = q\ u.$
> > >
> > > > 12 **Some** $q$ and $u$ such that $t' = q\ u.$
> > > >
> > > > 13 $\varepsilon\ p = p :: \varepsilon$ and $(q\ u)\ p' = q :: (u\ p')$ [Definition 1.16].
> > > >
> > > > 14 $p :: \varepsilon = q :: (u\ p')$ [equality, from 13, the choice in 12 and the supposition 3].
> > > >
> > > > 15 $p = q \curlywedge \varepsilon = u\ p'$ [Lemma 1.8, part 3, from left to right, from 14].
> > > >
> > > > 16 $u\ p' = \varepsilon$ [by $\curlywedge$ elimination on 15, then equality].
> > > >
> > > > 17 $u = \varepsilon \curlywedge p' :: \varepsilon = \varepsilon$ [Lemma 1.9, part 4, with $u$ and $p'$ for $s$ and $t,$ from 16].
> > > >
> > > > 18 $p' :: \varepsilon \ne \varepsilon$ [Lemma 1.8, part 2].
> > > >
> > > > 19 $\sharp$ [by $\curlywedge$ elimination on 17, then $\Rightarrow$ elimination, from 18].
> > > >
> > > > 20 $\varepsilon = t' \curlywedge p = p'$ [by $\sharp$ elimination, from 19].
> > >
> > > 21 $\varepsilon = t' \curlywedge p = p'$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $q$ and $u$ are not free in this statement].
> >
> > 22 $\varepsilon = t' \curlywedge p = p'$ [by $\curlyvee$ elimination on 4, which ends 5 and 11].
>
> 23 $\varepsilon\ p = t'\ p' \Rightarrow \varepsilon = t' \curlywedge p = p'$ [by $\Rightarrow$ introduction, which ends 3].

24 $P(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

25 *Step.*

> 26 **Any** object $q$ and any list $t.$
>
> > 27 **Suppose** $P(t)$ (the induction hypothesis).
> >
> > > 28 **Any** list $t'$ and any objects $p$ and $p'.$
> > >
> > > > 29 **Suppose** $(q\ t)\ p = t'\ p'.$
> > > >
> > > > 30 $t' = \varepsilon \curlyvee \bigvee q' \bigvee u\ t' = q'\ u$ [Lemma 1.8, part 1].
> > > >
> > > > > 31 **Case** $t' = \varepsilon.$
> > > > >
> > > > > 32 $\varepsilon\ p' = p' :: \varepsilon$ [Definition 1.16].
> > > > >
> > > > > 33 $(q\ t)\ p = p' :: \varepsilon$ [equality, from 32, the case 31 and the supposition 29].
> > > > >
> > > > > 34 $q :: (t\ p) = p' :: \varepsilon$ [grouping, from 33].
> > > > >
> > > > > 35 $q = p' \curlywedge t\ p = \varepsilon$ [Lemma 1.8, part 3, from left to right, from 34].
> > > > >
> > > > > 36 $t = \varepsilon \curlywedge p :: \varepsilon = \varepsilon$ [by $\curlywedge$ elimination on 35, then Lemma 1.9, part 4, with $t$ and $p$ for $s$ and $t$].
> > > > >
> > > > > 37 $p :: \varepsilon \ne \varepsilon$ [Lemma 1.8, part 2].
> > > > >
> > > > > 38 $\sharp$ [by $\curlywedge$ elimination on 36, then $\Rightarrow$ elimination, from 37].
> > > > >
> > > > > 39 $q\ t = t' \curlywedge p = p'$ [by $\sharp$ elimination, from 38].
> > > >
> > > > > 40 **Case** $\bigvee q' \bigvee u\ t' = q'\ u.$
> > > > >
> > > > > > 41 **Some** $q'$ and $u$ such that $t' = q'\ u.$
> > > > > >
> > > > > > 42 $(q\ t)\ p = (q'\ u)\ p'$ [equality, from the choice in 41 and the supposition 29].
> > > > > >
> > > > > > 43 $q :: (t\ p) = q' :: (u\ p')$ [grouping, from 42].
> > > > > >
> > > > > > 44 $q = q' \curlywedge t\ p = u\ p'$ [Lemma 1.8, part 3, from left to right, from 43].
> > > > > >
> > > > > > 45 $t = u \curlywedge p = p'$ [by $\curlywedge$ elimination on 44, then $\bigwedge$ elimination, with $u$ for $t',$ from the supposition 27].
> > > > > >
> > > > > > 46 $q\ t = t'$ [by $\curlywedge$ elimination on 44 and 45, then equality, from the choice in 41].
> > > > > >
> > > > > > 47 $q\ t = t' \curlywedge p = p'$ [by $\curlywedge$ elimination on 45, then $\curlywedge$ introduction, from 46].
> > > > >
> > > > > 48 $q\ t = t' \curlywedge p = p'$ [by $\bigvee$ elimination on the case 40, twice, which ends 41. The letters $q'$ and $u$ are not free in this statement].
> > > >
> > > > 49 $q\ t = t' \curlywedge p = p'$ [by $\curlyvee$ elimination on 30, which ends 31 and 40].
> > >
> > > 50 $(q\ t)\ p = t'\ p' \Rightarrow q\ t = t' \curlywedge p = p'$ [by $\Rightarrow$ introduction, which ends 29].
> >
> > 51 $P(q\ t)$ [by $\bigwedge$ introduction, which ends 28].
>
> 52 $P(t) \Rightarrow P(q\ t)$ [by $\Rightarrow$ introduction, which ends 27].

53 $\bigwedge q \bigwedge t\ (P(t) \Rightarrow P(q\ t))$ [by $\bigwedge$ introduction, which ends 26].

54 $\bigwedge t\ P(t)$ [Induction on lists (§1.1), from 24 and 53]. ∎

**Lemma 1.11 (induction from the end: a list may grow at its end).**

*Letters:* $P(s),$ a property of lists.

*Instance:* let $P(s)$ be $0 \le |s|.$ Then the statement is:

$$0 \le |\varepsilon| \curlywedge \bigwedge s \bigwedge p\ (0 \le |s| \Rightarrow 0 \le |s\ p|) \Rightarrow \bigwedge s\ 0 \le |s|$$

*Statement:*

$$P(\varepsilon) \curlywedge \bigwedge s \bigwedge p\ (P(s) \Rightarrow P(s\ p)) \Rightarrow \bigwedge s\ P(s)$$

*Approach.* By induction on $t,$ we prove that $P$ passes from every list $u$ to $u\ t.$ For $u,$ we then take
$\varepsilon.$

*Proof.* $Q(t)$ is $\bigwedge u\ (P(u) \Rightarrow P(u\ t)).$ Suppose that
$P(\varepsilon) \curlywedge \bigwedge s \bigwedge p\ (P(s) \Rightarrow P(s\ p)).$ The proof is by Induction on lists
for the property $Q(t).$

1 *Base.*

> 2 **Any** list $u.$
>
> > 3 **Suppose** $P(u).$
> >
> > 4 $u\ \varepsilon = u$ [Lemma 1.9, part 1, with $u$ for $s$].
> >
> > 5 $P(u\ \varepsilon)$ [equality, from 4 and the supposition 3].
>
> 6 $P(u) \Rightarrow P(u\ \varepsilon)$ [by $\Rightarrow$ introduction, which ends 3].

7 $Q(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

8 *Step.*

> 9 **Any** object $p$ and any list $t.$
>
> > 10 **Suppose** $Q(t)$ (the induction hypothesis).
> >
> > > 11 **Any** list $u.$
> > >
> > > > 12 **Suppose** $P(u).$
> > > >
> > > > 13 $P(u\ p)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $u$ for $s,$ from the supposition 12].
> > > >
> > > > 14 $P((u\ p)\ t)$ [by $\bigwedge$ elimination, with $u\ p$ for $u,$ from the supposition 10 and 13].
> > > >
> > > > 15 $P(u\ (p\ t))$ [grouping, from 14].
> > >
> > > 16 $P(u) \Rightarrow P(u\ (p\ t))$ [by $\Rightarrow$ introduction, which ends 12].
> >
> > 17 $Q(p\ t)$ [by $\bigwedge$ introduction, which ends 11].
>
> 18 $Q(t) \Rightarrow Q(p\ t)$ [by $\Rightarrow$ introduction, which ends 10].

19 $\bigwedge p \bigwedge t\ (Q(t) \Rightarrow Q(p\ t))$ [by $\bigwedge$ introduction, which ends 9].

20 $\bigwedge t\ Q(t)$ [Induction on lists (§1.1), from 7 and 19].

> 21 **Any** list $s.$
>
> 22 $P(\varepsilon\ s)$ [by $\curlywedge$ elimination on the supposition of the proof, then $\bigwedge$ elimination, with $s$ for $t$ and $\varepsilon$ for $u,$ from 20].
>
> 23 $\varepsilon\ s = s$ [Definition 1.16].
>
> 24 $P(s)$ [equality, from 22 and 23].

25 $\bigwedge s\ P(s)$ [by $\bigwedge$ introduction, which ends 21].

26 $P(\varepsilon) \curlywedge \bigwedge s \bigwedge p\ (P(s) \Rightarrow P(s\ p)) \Rightarrow \bigwedge s\ P(s)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

### 1.4.3 Entries

**The functions for comparing lists.** Let $F$ be a test for $p = q,$ for objects $p$ and $q$ of the
kind $K.$ The function $\mathrm{empty}$ is defined by cases, and the function $\mathrm{same}$ by
recursion on its first argument. Their arguments are lists of $K$:

$$\mathrm{empty}(\varepsilon) = 1 \qquad\qquad \mathrm{empty}(p :: s) = 0$$

$$\mathrm{same}(\varepsilon, t) = \mathrm{empty}(t)$$

$$\mathrm{same}(p :: s, t) = \mathrm{cond}(\mathrm{empty}(t), 0, \mathrm{cond}(F(p, \mathrm{first}(t, p)), \mathrm{same}(s, \mathrm{tail}(t)), 0))$$

**Example.** $\mathrm{same}(1\ 2, 1\ 3)$ is $\mathrm{same}(2, 3),$ because the first entries are the
same. This is $0,$ because $2$ is not $3.$

**Lemma 1.12 (lists can be compared if their entries can).**

*Letters:* $F,$ a test for $p = q,$ for objects of the kind $K.$

*Statement:* $\mathrm{same}$ is a test for $s = t,$ for lists $s$ and $t$ of $K.$

*Approach.* Induction on $s,$ for all $t$ at once. If both lists have a first entry, then $F$ compares the first
entries, and the induction hypothesis is used for the tails.

*Proof.* $R(s, t)$ is
$\mathrm{same}(s, t) = 1 \curlywedge s = t \curlyvee \mathrm{same}(s, t) = 0 \curlywedge s \ne t.$ By Induction on
lists, where $P(s)$ is: $\bigwedge t\ R(s, t).$

1 *Base.*

> 2 **Any** list $t.$
>
> 3 $t = \varepsilon \curlyvee \bigvee q \bigvee t'\ t = q\ t'$ [Lemma 1.8, part 1].
>
> > 4 **Case** $t = \varepsilon.$
> >
> > 5 $\mathrm{same}(\varepsilon, \varepsilon) = \mathrm{empty}(\varepsilon)$ and $\mathrm{empty}(\varepsilon) = 1$ [definitions of $\mathrm{same}$ and $\mathrm{empty}$].
> >
> > 6 $\mathrm{same}(\varepsilon, t) = 1$ and $\varepsilon = t$ [equality, from 5 and the case 4].
> >
> > 7 $\mathrm{same}(\varepsilon, t) = 1 \curlywedge \varepsilon = t$ [by $\curlywedge$ introduction, from 6].
> >
> > 8 $R(\varepsilon, t)$ [by $\curlyvee$ introduction, from 7].
>
> > 9 **Case** $\bigvee q \bigvee t'\ t = q\ t'.$
> >
> > > 10 **Some** $q$ and $t'$ such that $t = q\ t'.$
> > >
> > > 11 $\mathrm{same}(\varepsilon, q\ t') = \mathrm{empty}(q\ t')$ and $\mathrm{empty}(q\ t') = 0$ [definitions of $\mathrm{same}$ and $\mathrm{empty}$].
> > >
> > > 12 $q\ t' \ne \varepsilon$ [Lemma 1.8, part 2].
> > >
> > > 13 $\mathrm{same}(\varepsilon, t) = 0$ and $\varepsilon \ne t$ [equality, from 11, 12 and the choice in 10].
> > >
> > > 14 $\mathrm{same}(\varepsilon, t) = 0 \curlywedge \varepsilon \ne t$ [by $\curlywedge$ introduction, from 13].
> > >
> > > 15 $R(\varepsilon, t)$ [by $\curlyvee$ introduction, from 14].
> >
> > 16 $R(\varepsilon, t)$ [by $\bigvee$ elimination on the case 9, twice, which ends 10. The letters $q$ and $t'$ are not free in this statement].
>
> 17 $R(\varepsilon, t)$ [by $\curlyvee$ elimination on 3, which ends 4 and 9].

18 $P(\varepsilon)$ [by $\bigwedge$ introduction, which ends 2].

19 *Step.*

> 20 **Any** object $p$ and any list $s.$
>
> > 21 **Suppose** $P(s)$ (the induction hypothesis).
> >
> > > 22 **Any** list $t.$
> > >
> > > 23 $t = \varepsilon \curlyvee \bigvee q \bigvee t'\ t = q\ t'$ [Lemma 1.8, part 1].
> > >
> > > > 24 **Case** $t = \varepsilon.$
> > > >
> > > > 25 $\mathrm{empty}(\varepsilon) = 1$ [definition of $\mathrm{empty}$].
> > > >
> > > > 26 $\mathrm{same}(p\ s, \varepsilon) = \mathrm{cond}(\mathrm{empty}(\varepsilon), 0, \mathrm{cond}(F(p, \mathrm{first}(\varepsilon, p)), \mathrm{same}(s, \mathrm{tail}(\varepsilon)), 0))$ [definition of $\mathrm{same}$].
> > > >
> > > > 27 $\mathrm{cond}(1, 0, \mathrm{cond}(F(p, \mathrm{first}(\varepsilon, p)), \mathrm{same}(s, \mathrm{tail}(\varepsilon)), 0)) = 0$ [Definition 1.12].
> > > >
> > > > 28 $\mathrm{same}(p\ s, \varepsilon) = 0$ [equality, from 25, 26 and 27].
> > > >
> > > > 29 $p\ s \ne \varepsilon$ [Lemma 1.8, part 2].
> > > >
> > > > 30 $\mathrm{same}(p\ s, \varepsilon) = 0 \curlywedge p\ s \ne \varepsilon$ [by $\curlywedge$ introduction, from 28 and 29].
> > > >
> > > > 31 $R(p\ s, \varepsilon)$ [by $\curlyvee$ introduction, from 30].
> > > >
> > > > 32 $R(p\ s, t)$ [equality, from 31 and the case 24].
> > >
> > > > 33 **Case** $\bigvee q \bigvee t'\ t = q\ t'.$
> > > >
> > > > > 34 **Some** $q$ and $t'$ such that $t = q\ t'.$
> > > > >
> > > > > 35 $\mathrm{empty}(q\ t') = 0,$ $\mathrm{first}(q\ t', p) = q$ and $\mathrm{tail}(q\ t') = t'$ [definition of $\mathrm{empty},$ and Definition 1.15].
> > > > >
> > > > > 36 $\mathrm{same}(p\ s, q\ t') = \mathrm{cond}(\mathrm{empty}(q\ t'), 0, \mathrm{cond}(F(p, \mathrm{first}(q\ t', p)), \mathrm{same}(s, \mathrm{tail}(q\ t')), 0))$ [definition of $\mathrm{same}$].
> > > > >
> > > > > 37 $\mathrm{same}(p\ s, q\ t') = \mathrm{cond}(0, 0, \mathrm{cond}(F(p, q), \mathrm{same}(s, t'), 0))$ [equality, from 35 and 36].
> > > > >
> > > > > 38 $\mathrm{cond}(0, 0, \mathrm{cond}(F(p, q), \mathrm{same}(s, t'), 0)) = \mathrm{cond}(F(p, q), \mathrm{same}(s, t'), 0)$ [Definition 1.12].
> > > > >
> > > > > 39 $\mathrm{same}(p\ s, q\ t') = \mathrm{cond}(F(p, q), \mathrm{same}(s, t'), 0)$ [equality, from 37 and 38].
> > > > >
> > > > > 40 $F(p, q) = 1 \curlywedge p = q \curlyvee F(p, q) = 0 \curlywedge p \ne q$ [Definition 1.11].
> > > > >
> > > > > > 41 **Case** $F(p, q) = 1 \curlywedge p = q.$
> > > > > >
> > > > > > 42 $\mathrm{cond}(1, \mathrm{same}(s, t'), 0) = \mathrm{same}(s, t')$ [Definition 1.12].
> > > > > >
> > > > > > 43 $\mathrm{same}(p\ s, q\ t') = \mathrm{same}(s, t')$ [by $\curlywedge$ elimination on the case 41, then equality, from 39 and 42].
> > > > > >
> > > > > > 44 $R(s, t')$ [by $\bigwedge$ elimination, with $t'$ for $t,$ from the supposition 21].
> > > > > >
> > > > > > > 45 **Case** $\mathrm{same}(s, t') = 1 \curlywedge s = t'.$
> > > > > > >
> > > > > > > 46 $\mathrm{same}(p\ s, q\ t') = 1$ and $p\ s = q\ t'$ [by $\curlywedge$ elimination on the case 41 and the case 45, then equality, from 43].
> > > > > > >
> > > > > > > 47 $\mathrm{same}(p\ s, q\ t') = 1 \curlywedge p\ s = q\ t'$ [by $\curlywedge$ introduction, from 46].
> > > > > > >
> > > > > > > 48 $R(p\ s, q\ t')$ [by $\curlyvee$ introduction, from 47].
> > > > > >
> > > > > > > 49 **Case** $\mathrm{same}(s, t') = 0 \curlywedge s \ne t'.$
> > > > > > >
> > > > > > > 50 $\mathrm{same}(p\ s, q\ t') = 0$ [by $\curlywedge$ elimination on the case 49, then equality, from 43].
> > > > > > >
> > > > > > > > 51 **Suppose** $p\ s = q\ t'.$
> > > > > > > >
> > > > > > > > 52 $p = q \curlywedge s = t'$ [Lemma 1.8, part 3, from left to right, from the supposition 51].
> > > > > > > >
> > > > > > > > 53 $\sharp$ [by $\curlywedge$ elimination on the case 49 and 52, then $\Rightarrow$ elimination].
> > > > > > >
> > > > > > > 54 $p\ s \ne q\ t'$ [by $\Rightarrow$ introduction, which ends 51].
> > > > > > >
> > > > > > > 55 $\mathrm{same}(p\ s, q\ t') = 0 \curlywedge p\ s \ne q\ t'$ [by $\curlywedge$ introduction, from 50 and 54].
> > > > > > >
> > > > > > > 56 $R(p\ s, q\ t')$ [by $\curlyvee$ introduction, from 55].
> > > > > >
> > > > > > 57 $R(p\ s, q\ t')$ [by $\curlyvee$ elimination on 44, which ends 45 and 49].
> > > > >
> > > > > > 58 **Case** $F(p, q) = 0 \curlywedge p \ne q.$
> > > > > >
> > > > > > 59 $\mathrm{cond}(0, \mathrm{same}(s, t'), 0) = 0$ [Definition 1.12].
> > > > > >
> > > > > > 60 $\mathrm{same}(p\ s, q\ t') = 0$ [by $\curlywedge$ elimination on the case 58, then equality, from 39 and 59].
> > > > > >
> > > > > > > 61 **Suppose** $p\ s = q\ t'.$
> > > > > > >
> > > > > > > 62 $p = q \curlywedge s = t'$ [Lemma 1.8, part 3, from left to right, from the supposition 61].
> > > > > > >
> > > > > > > 63 $\sharp$ [by $\curlywedge$ elimination on the case 58 and 62, then $\Rightarrow$ elimination].
> > > > > >
> > > > > > 64 $p\ s \ne q\ t'$ [by $\Rightarrow$ introduction, which ends 61].
> > > > > >
> > > > > > 65 $\mathrm{same}(p\ s, q\ t') = 0 \curlywedge p\ s \ne q\ t'$ [by $\curlywedge$ introduction, from 60 and 64].
> > > > > >
> > > > > > 66 $R(p\ s, q\ t')$ [by $\curlyvee$ introduction, from 65].
> > > > >
> > > > > 67 $R(p\ s, q\ t')$ [by $\curlyvee$ elimination on 40, which ends 41 and 58].
> > > > >
> > > > > 68 $R(p\ s, t)$ [equality, from 67 and the choice in 34].
> > > >
> > > > 69 $R(p\ s, t)$ [by $\bigvee$ elimination on the case 33, twice, which ends 34. The letters $q$ and $t'$ are not free in this statement].
> > >
> > > 70 $R(p\ s, t)$ [by $\curlyvee$ elimination on 23, which ends 24 and 33].
> >
> > 71 $P(p\ s)$ [by $\bigwedge$ introduction, which ends 22].
>
> 72 $P(s) \Rightarrow P(p\ s)$ [by $\Rightarrow$ introduction, which ends 21].

73 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p\ s))$ [by $\bigwedge$ introduction, which ends 20].

74 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 18 and 73]. ∎

So it is decidable whether two objects of the same kind are the same. For numbers and symbols, this is
Lemma 1.6. From a test for a kind $K,$ Lemma 1.12 gives a test for the kind list of $K.$

**The function for finding entries.** Let $F$ be a test for $p = q,$ for objects $p$ and $q$ of the
kind $K.$ The function $\mathrm{occ}$ is defined by recursion on its second argument. Its first
argument is an object of the kind $K,$ and its second a list of $K$:

$$\mathrm{occ}(q, \varepsilon) = 0 \qquad\qquad \mathrm{occ}(q, p :: s) = \mathrm{cond}(F(p, q), 1, \mathrm{occ}(q, s))$$

**Example.** $\mathrm{occ}(2, 1\ 2)$ is $\mathrm{occ}(2, 2),$ because $1$ is not $2.$ This is $1,$
because $2$ is $2.$

**Lemma 1.13 (what the entries of a list are).**

*Letters:* $F,$ a test for $p = q,$ for objects of the kind $K.$ It is used only in part 5.

*Statement:*

1. *The empty list has no entries:* $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon).$
2. *The entries are the first one and those of the tail:* $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s).$
3. *The entries of a concatenation are those of both lists:* $\mathrm{Occurs}(q, s\ t) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, t).$
4. *The entries are the last one and those before it:* $\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee p = q.$
5. *It is decidable whether something is an entry:* $\mathrm{occ}$ is a test for $\mathrm{Occurs}(q, s).$

*Approach.* If $q$ were an entry, the empty list would be a concatenation that contains $q.$ Such a list is not empty.

*Proof of part 1.* Let $q$ be any object. Suppose that $\mathrm{Occurs}(q, \varepsilon).$

1 $\bigvee t \bigvee u\ \varepsilon = t\ q\ u$ [Definition 1.17, from the supposition of the proof].

> 2 **Some** $t$ and $u$ such that $\varepsilon = t\ q\ u.$
>
> 3 $t\ q\ u = \varepsilon$ [equality, from the choice in 2].
>
> 4 $t = \varepsilon \curlywedge q\ u = \varepsilon$ [Lemma 1.9, part 4, with $t$ and $q\ u$ for $s$ and $t,$ from 3].
>
> 5 $q\ u \ne \varepsilon$ [Lemma 1.8, part 2].
>
> 6 $\sharp$ [by $\curlywedge$ elimination on 4, then $\Rightarrow$ elimination, from 5].

7 $\sharp$ [by $\bigvee$ elimination on 1, twice, which ends 2. The letters $t$ and $u$ are not free in this statement].

8 $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 $\bigwedge q\ \sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [by $\bigwedge$ introduction, which ends the scope of $q$]. ∎

*Approach.* An entry of $p\ s$ has a list $t$ before it. If $t$ is empty, the entry is $p.$ Otherwise, it is an entry
of $s.$ The other direction names the list before the entry.

*Proof of part 2.* Let $p$ and $q$ be any objects, and $s$ any list.

1 *From left to right.*

> 2 **Suppose** $\mathrm{Occurs}(q, p\ s).$
>
> 3 $\bigvee t \bigvee u\ p\ s = t\ q\ u$ [Definition 1.17, from the supposition 2].
>
> > 4 **Some** $t$ and $u$ such that $p\ s = t\ q\ u.$
> >
> > 5 $t = \varepsilon \curlyvee \bigvee p' \bigvee t'\ t = p'\ t'$ [Lemma 1.8, part 1].
> >
> > > 6 **Case** $t = \varepsilon.$
> > >
> > > 7 $\varepsilon\ q\ u = q\ u$ [Definition 1.16].
> > >
> > > 8 $p\ s = q\ u$ [equality, from the choice in 4, 7 and the case 6].
> > >
> > > 9 $p = q \curlywedge s = u$ [Lemma 1.8, part 3, from left to right, from 8].
> > >
> > > 10 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlywedge$ elimination on 9, then $\curlyvee$ introduction].
> >
> > > 11 **Case** $\bigvee p' \bigvee t'\ t = p'\ t'.$
> > >
> > > > 12 **Some** $p'$ and $t'$ such that $t = p'\ t'.$
> > > >
> > > > 13 $p\ s = (p'\ t')\ q\ u$ [equality, from the choice in 4 and the choice in 12].
> > > >
> > > > 14 $p\ s = p'\ t'\ q\ u$ [grouping, from 13].
> > > >
> > > > 15 $p = p' \curlywedge s = t'\ q\ u$ [Lemma 1.8, part 3, from left to right, from 14].
> > > >
> > > > 16 $\mathrm{Occurs}(q, s)$ [by $\curlywedge$ elimination on 15, then Definition 1.17, with $t'$ for $t$].
> > > >
> > > > 17 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ introduction, from 16].
> > >
> > > 18 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\bigvee$ elimination on the case 11, twice, which ends 12. The letters $p'$ and $t'$ are not free in this statement].
> >
> > 19 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ elimination on 5, which ends 6 and 11].
>
> 20 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\bigvee$ elimination on 3, twice, which ends 4. The letters $t$ and $u$ are not free in this statement].

21 $\mathrm{Occurs}(q, p\ s) \Rightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\Rightarrow$ introduction, which ends 2].

22 *From right to left.*

> 23 **Suppose** $p = q \curlyvee \mathrm{Occurs}(q, s).$
>
> > 24 **Case** $p = q.$
> >
> > 25 $\varepsilon\ q\ s = q\ s$ [Definition 1.16].
> >
> > 26 $p\ s = \varepsilon\ q\ s$ [equality, from 25 and the case 24].
> >
> > 27 $\mathrm{Occurs}(q, p\ s)$ [Definition 1.17, with $\varepsilon$ for $t$ and $s$ for $u,$ from 26].
>
> > 28 **Case** $\mathrm{Occurs}(q, s).$
> >
> > 29 $\bigvee t \bigvee u\ s = t\ q\ u$ [Definition 1.17, from the case 28].
> >
> > > 30 **Some** $t$ and $u$ such that $s = t\ q\ u.$
> > >
> > > 31 $p\ s = p\ (t\ q\ u)$ [equality, from the choice in 30].
> > >
> > > 32 $p\ s = (p\ t)\ q\ u$ [grouping, from 31].
> > >
> > > 33 $\mathrm{Occurs}(q, p\ s)$ [Definition 1.17, with $p\ t$ for $t,$ from 32].
> >
> > 34 $\mathrm{Occurs}(q, p\ s)$ [by $\bigvee$ elimination on 29, twice, which ends 30. The letters $t$ and $u$ are not free in this statement].
>
> 35 $\mathrm{Occurs}(q, p\ s)$ [by $\curlyvee$ elimination on the supposition 23, which ends 24 and 28].

36 $p = q \curlyvee \mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, p\ s)$ [by $\Rightarrow$ introduction, which ends 23].

37 $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlywedge$ introduction, from 21 and 36].

38 $\bigwedge p \bigwedge q \bigwedge s\ (\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s))$ [by $\bigwedge$ introduction, which ends the scope of $p,$ $q$ and $s$]. ∎

*Approach.* Induction on $s,$ with part 2 in the step.

*Proof of part 3.* Let $q$ be any object and $t$ any list. The proof is by Induction on lists, where $P(s)$ is:
$\mathrm{Occurs}(q, s\ t) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, t).$

1 *Base.*

2 $\varepsilon\ t = t$ [Definition 1.16].

3 $\mathrm{Occurs}(q, \varepsilon\ t) \Leftrightarrow \mathrm{Occurs}(q, t)$ [equality, from 2].

4 $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [part 1].

5 $P(\varepsilon)$ [equivalence, from 3 and 4].

6 *Step.*

> 7 **Any** object $p$ and any list $s.$
>
> > 8 **Suppose** $P(s)$ (the induction hypothesis).
> >
> > 9 $(p\ s)\ t = p\ s\ t$ [grouping].
> >
> > 10 $\mathrm{Occurs}(q, p\ s\ t) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s\ t)$ [part 2, with $s\ t$ for $s$].
> >
> > 11 $\mathrm{Occurs}(q, (p\ s)\ t) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s\ t)$ [equality, from 9 and 10].
> >
> > 12 $\mathrm{Occurs}(q, (p\ s)\ t) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, t)$ [equivalence, from 11 and the supposition 8].
> >
> > 13 $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [part 2].
> >
> > 14 $P(p\ s)$ [equivalence, from 12 and 13].
>
> 15 $P(s) \Rightarrow P(p\ s)$ [by $\Rightarrow$ introduction, which ends 8].

16 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p\ s))$ [by $\bigwedge$ introduction, which ends 7].

17 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 5 and 16].

18 $\bigwedge q \bigwedge t \bigwedge s\ P(s)$ [by $\bigwedge$ introduction, which ends the scope of $q$ and $t$]. ∎

*Approach.* This is part 3 for the list $p,$ whose only entry is $p$ by parts 1 and 2.

*Proof of part 4.* Let $p$ and $q$ be any objects, and $s$ any list.

1 $\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee \mathrm{Occurs}(q, p)$ [part 3, with $p$ for $t$].

2 $\mathrm{Occurs}(q, p\ \varepsilon) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, \varepsilon)$ [part 2, with $\varepsilon$ for $s$].

3 $p\ \varepsilon = p$ [Lemma 1.9, part 1, with $p$ for $s$].

4 $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [part 1].

5 $\mathrm{Occurs}(q, p) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, \varepsilon)$ [equality, from 2 and 3].

6 $\mathrm{Occurs}(q, p) \Leftrightarrow p = q$ [equivalence, from 4 and 5].

7 $\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee p = q$ [equivalence, from 1 and 6].

8 $\bigwedge p \bigwedge q \bigwedge s\ (\mathrm{Occurs}(q, s\ p) \Leftrightarrow \mathrm{Occurs}(q, s) \curlyvee p = q)$ [by $\bigwedge$ introduction, which ends the scope of $p,$ $q$ and $s$]. ∎

*Approach.* Induction on $s.$ In the step, $F$ compares the first entry with $q,$ and part 2 says what this means for
the whole list.

*Proof of part 5.* $R(s)$ is
$\mathrm{occ}(q, s) = 1 \curlywedge \mathrm{Occurs}(q, s) \curlyvee \mathrm{occ}(q, s) = 0 \curlywedge \sim\negthinspace \mathrm{Occurs}(q, s).$
Let $q$ be any object. The proof is by Induction on lists, for the property $R(s).$

1 *Base.*

2 $\mathrm{occ}(q, \varepsilon) = 0$ [definition of $\mathrm{occ}$].

3 $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [part 1].

4 $\mathrm{occ}(q, \varepsilon) = 0 \curlywedge \sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [by $\curlywedge$ introduction, from 2 and 3].

5 $R(\varepsilon)$ [by $\curlyvee$ introduction, from 4].

6 *Step.*

> 7 **Any** object $p$ and any list $s.$
>
> > 8 **Suppose** $R(s)$ (the induction hypothesis).
> >
> > 9 $\mathrm{occ}(q, p\ s) = \mathrm{cond}(F(p, q), 1, \mathrm{occ}(q, s))$ [definition of $\mathrm{occ}$].
> >
> > 10 $F(p, q) = 1 \curlywedge p = q \curlyvee F(p, q) = 0 \curlywedge p \ne q$ [Definition 1.11].
> >
> > > 11 **Case** $F(p, q) = 1 \curlywedge p = q.$
> > >
> > > 12 $\mathrm{cond}(1, 1, \mathrm{occ}(q, s)) = 1$ [Definition 1.12].
> > >
> > > 13 $\mathrm{occ}(q, p\ s) = 1$ [by $\curlywedge$ elimination on the case 11, then equality, from 9 and 12].
> > >
> > > 14 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlywedge$ elimination on the case 11, then $\curlyvee$ introduction].
> > >
> > > 15 $\mathrm{Occurs}(q, p\ s)$ [part 2, from right to left, from 14].
> > >
> > > 16 $\mathrm{occ}(q, p\ s) = 1 \curlywedge \mathrm{Occurs}(q, p\ s)$ [by $\curlywedge$ introduction, from 13 and 15].
> > >
> > > 17 $R(p\ s)$ [by $\curlyvee$ introduction, from 16].
> >
> > > 18 **Case** $F(p, q) = 0 \curlywedge p \ne q.$
> > >
> > > 19 $\mathrm{cond}(0, 1, \mathrm{occ}(q, s)) = \mathrm{occ}(q, s)$ [Definition 1.12].
> > >
> > > 20 $\mathrm{occ}(q, p\ s) = \mathrm{occ}(q, s)$ [by $\curlywedge$ elimination on the case 18, then equality, from 9 and 19].
> > >
> > > 21 $\mathrm{Occurs}(q, p\ s) \Leftrightarrow p = q \curlyvee \mathrm{Occurs}(q, s)$ [part 2].
> > >
> > > 22 $\mathrm{Occurs}(q, p\ s) \Leftrightarrow \mathrm{Occurs}(q, s)$ [by $\curlywedge$ elimination on the case 18, then equivalence, from 21].
> > >
> > > 23 $\mathrm{occ}(q, p\ s) = 1 \curlywedge \mathrm{Occurs}(q, s) \curlyvee \mathrm{occ}(q, p\ s) = 0 \curlywedge \sim\negthinspace \mathrm{Occurs}(q, s)$ [equality, from 20 and the supposition 8].
> > >
> > > 24 $R(p\ s)$ [equivalence, from 22 and 23].
> >
> > 25 $R(p\ s)$ [by $\curlyvee$ elimination on 10, which ends 11 and 18].
>
> 26 $R(s) \Rightarrow R(p\ s)$ [by $\Rightarrow$ introduction, which ends 8].

27 $\bigwedge p \bigwedge s\ (R(s) \Rightarrow R(p\ s))$ [by $\bigwedge$ introduction, which ends 7].

28 $\bigwedge s\ R(s)$ [Induction on lists (§1.1), from 5 and 27].

29 $\bigwedge q \bigwedge s\ R(s)$ [by $\bigwedge$ introduction, which ends the scope of $q$]. ∎

## 1.5 Inductive definitions

Later chapters contain definitions such as this one:

1. $0$ is even.
2. If $k$ is even, then $k + 2$ is even.

The two conditions are called the ***clauses*** of the definition. This section says exactly what
such a definition means, and proves what may be concluded from it.

**The idea.** $4$ is even, because there is the list $0, 2, 4.$ Clause 1 allows its entry $0.$
Clause 2 allows $2,$ because $0$ stands before it, and $4,$ because $2$ stands before it. We take
the following as the meaning of the definition: a number is even if it is an entry of a list in
which every entry is allowed by a clause, because of entries that stand before it.

**Definition 1.18 (inductive definition).** An ***inductive definition*** is a property $P(p, s)$ of
objects $p$ and lists $s$ of such objects. For $P(p, s),$ we say that $p$ ***follows from*** $s,$
and write $\mathrm{Follows}(p, s).$ The property has to fulfill this condition:

$$\bigwedge p \bigwedge s \bigwedge t\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, t)) \Rightarrow \mathrm{Follows}(p, t))$$

In words: if $p$ follows from $s,$ and every entry of $s$ is an entry of $t,$ then $p$ follows from
$t.$

**Example.** The clauses for the even numbers give this inductive definition. $p$ follows from $s$
if one of the two cases in the following table holds:

| Clause | Case |
|---|---|
| $0$ is even | $p = 0$ |
| if $k$ is even, then $k + 2$ is even | $\bigvee k\ (\mathrm{Occurs}(k, s) \curlywedge p = k + 2)$ |

The condition is fulfilled. In the first case, $s$ does not matter. In the second case, $k$ is also
an entry of $t.$

All later definitions by clauses are read in this way: $p$ follows from $s$ if one of the clauses
allows $p,$ and the objects that this clause requires are entries of $s.$ The condition is fulfilled
for the same reason as in the example.

**Any inductive definition.** In the rest of this section, $\mathrm{Follows}(p, s)$ is the property
of any inductive definition. So the lemmas are schemas (§1.2.6). The sentence "Let an inductive
definition be given" stands in place of the lines *Letters* and *Statement*, and the even numbers
are the instance.

**Definition 1.19 (construction).** Let an inductive definition be given.

1. A ***construction*** is a list $w$ in which each entry follows from the entries before it. This is written $\mathrm{Constr}(w),$ and stands for $\bigwedge s \bigwedge p \bigwedge t\ (w = s\ p\ t \Rightarrow \mathrm{Follows}(p, s)).$
2. An object $p$ is ***defined inductively*** if it is an entry of a construction. This is written $\mathrm{Ind}(p),$ and stands for $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w)).$

**Example.** For the even numbers, $0, 2, 4$ is a construction. The following table shows all ways to write it
as $s\ p\ t$:

| $s$ | $p$ | $t$ | $p$ follows from $s,$ because |
|---|---|---|---|
| $\varepsilon$ | $0$ | $2, 4$ | it is $0$ |
| $0$ | $2$ | $4$ | it is $0 + 2$ |
| $0, 2$ | $4$ | $\varepsilon$ | it is $2 + 2$ |

The list $4, 2, 0$ is not a construction, because $4$ does not follow from $\varepsilon.$

**Lemma 1.14 (how constructions are obtained).** Let an inductive definition be given.

1. *Without its last entry, a construction is still one:* $\mathrm{Constr}(w\ p) \Rightarrow \mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w).$
2. *A construction can be extended by what follows from it:* $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w) \Rightarrow \mathrm{Constr}(w\ p).$
3. *Two constructions can be put together:* $\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w').$
4. *One construction contains all entries of a list of inductively defined objects:* $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w))).$
5. *The beginning of a construction is a construction:* $\mathrm{Constr}(w) \curlywedge w = s\ p\ t \Rightarrow \mathrm{Constr}(s).$

*Approach.* Each way to divide $w$ at an entry is also a way to divide $w\ p.$ The last entry $p$ follows from $w$ for
the same reason.

*Proof of part 1.* Let $w$ be any list and $p$ any object. Suppose that $\mathrm{Constr}(w\ p).$

1 $p\ \varepsilon = p$ [Lemma 1.9, part 1, with $p$ for $s$].

2 $w\ p = w\ p\ \varepsilon$ [equality, from 1].

3 $\mathrm{Follows}(p, w)$ [Definition 1.19, with $w$ for $s$ and $\varepsilon$ for $t,$ from the supposition of the proof and 2].

4 We show that $\mathrm{Constr}(w).$

> 5 **Any** lists $s$ and $t$ and any object $q.$
>
> > 6 **Suppose** $w = s\ q\ t.$
> >
> > 7 $w\ p = (s\ q\ t)\ p$ [equality, from the supposition 6].
> >
> > 8 $w\ p = s\ q\ (t\ p)$ [grouping, from 7].
> >
> > 9 $\mathrm{Follows}(q, s)$ [Definition 1.19, with $q$ for $p$ and $t\ p$ for $t,$ from the supposition of the proof and 8].
>
> 10 $w = s\ q\ t \Rightarrow \mathrm{Follows}(q, s)$ [by $\Rightarrow$ introduction, which ends 6].

11 $\bigwedge s \bigwedge q \bigwedge t\ (w = s\ q\ t \Rightarrow \mathrm{Follows}(q, s))$ [by $\bigwedge$ introduction, which ends 5].

12 $\mathrm{Constr}(w)$ [Definition 1.19, from 11].

13 $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w)$ [by $\curlywedge$ introduction, from 3 and 12].

14 $\mathrm{Constr}(w\ p) \Rightarrow \mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

15 $\bigwedge w \bigwedge p\ (\mathrm{Constr}(w\ p) \Rightarrow \mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w))$ [by $\bigwedge$ introduction, which ends the scope of $w$ and $p$]. ∎

*Approach.* Let $w\ p$ be divided at an entry. If no entry stands behind it, the entry is $p.$ Otherwise, it is an
entry of $w,$ with the same entries before it.

*Proof of part 2.* Let $w$ be any list and $p$ any object. Suppose that
$\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w).$

> 1 **Any** lists $s$ and $t$ and any object $q.$
>
> > 2 **Suppose** $w\ p = s\ q\ t.$
> >
> > 3 $t = \varepsilon \curlyvee \bigvee p' \bigvee u\ t = p'\ u$ [Lemma 1.8, part 1].
> >
> > > 4 **Case** $t = \varepsilon.$
> > >
> > > 5 $q\ \varepsilon = q$ [Lemma 1.9, part 1, with $q$ for $s$].
> > >
> > > 6 $w\ p = s\ q$ [equality, from 5, the supposition 2 and the case 4].
> > >
> > > 7 $w = s \curlywedge p = q$ [Lemma 1.10, part 2, with $w,$ $s$ and $q$ for $t,$ $t'$ and $p',$ from 6].
> > >
> > > 8 $\mathrm{Follows}(q, s)$ [by $\curlywedge$ elimination on 7 and the supposition of the proof, then equality].
> >
> > > 9 **Case** $\bigvee p' \bigvee u\ t = p'\ u.$
> > >
> > > > 10 **Some** $p'$ and $u$ such that $t = p'\ u.$
> > > >
> > > > 11 $p'\ u \ne \varepsilon$ [Lemma 1.8, part 2].
> > > >
> > > > 12 $t \ne \varepsilon$ [equality, from 11 and the choice in 10].
> > > >
> > > > 13 $\bigvee t' \bigvee q'\ t = t'\ q'$ [Lemma 1.10, part 1, with $t$ for $s,$ from 12].
> > > >
> > > > > 14 **Some** $t'$ and $q'$ such that $t = t'\ q'.$
> > > > >
> > > > > 15 $w\ p = s\ q\ (t'\ q')$ [equality, from the choice in 14 and the supposition 2].
> > > > >
> > > > > 16 $w\ p = (s\ q\ t')\ q'$ [grouping, from 15].
> > > > >
> > > > > 17 $w = s\ q\ t' \curlywedge p = q'$ [Lemma 1.10, part 2, with $w$ and $s\ q\ t'$ for $t$ and $t',$ and $q'$ for $p',$ from 16].
> > > > >
> > > > > 18 $\mathrm{Follows}(q, s)$ [by $\curlywedge$ elimination on 17 and the supposition of the proof, then Definition 1.19, with $q$ for $p$ and $t'$ for $t$].
> > > >
> > > > 19 $\mathrm{Follows}(q, s)$ [by $\bigvee$ elimination on 13, twice, which ends 14. The letters $p',$ $u,$ $t'$ and $q'$ are not free in this statement].
> > >
> > > 20 $\mathrm{Follows}(q, s)$ [by $\bigvee$ elimination on the case 9, twice, which ends 10. The letters $p',$ $u,$ $t'$ and $q'$ are not free in this statement].
> >
> > 21 $\mathrm{Follows}(q, s)$ [by $\curlyvee$ elimination on 3, which ends 4 and 9].
>
> 22 $w\ p = s\ q\ t \Rightarrow \mathrm{Follows}(q, s)$ [by $\Rightarrow$ introduction, which ends 2].

23 $\bigwedge s \bigwedge q \bigwedge t\ (w\ p = s\ q\ t \Rightarrow \mathrm{Follows}(q, s))$ [by $\bigwedge$ introduction, which ends 1].

24 $\mathrm{Constr}(w\ p)$ [Definition 1.19, from 23].

25 $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w) \Rightarrow \mathrm{Constr}(w\ p)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

26 $\bigwedge w \bigwedge p\ (\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w) \Rightarrow \mathrm{Constr}(w\ p))$ [by $\bigwedge$ introduction, which ends the scope of $w$ and $p$]. ∎

*Approach.* Induction from the end, on $w'.$ Each entry of $w'$ also follows from the longer list $w\ w',$ by the
condition in Definition 1.18. So it can be added at the end by part 2.

*Proof of part 3.*

> 1 **Any** list $w.$
>
> > 2 **Suppose** $\mathrm{Constr}(w).$ We use induction from the end (Lemma 1.11), where $Q(w')$ is $\mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w').$
> >
> > 3 *Base.*
> >
> > 4 $w\ \varepsilon = w$ [Lemma 1.9, part 1].
> >
> > 5 $\mathrm{Constr}(w\ \varepsilon)$ [equality, from 4 and the supposition 2].
> >
> > 6 $Q(\varepsilon)$ [by $\Rightarrow$ introduction, from 5].
> >
> > 7 *Step.*
> >
> > > 8 **Any** list $w'$ and any object $p.$
> > >
> > > > 9 **Suppose** $Q(w')$ (the induction hypothesis).
> > > >
> > > > > 10 **Suppose** $\mathrm{Constr}(w'\ p).$
> > > > >
> > > > > 11 $\mathrm{Constr}(w') \curlywedge \mathrm{Follows}(p, w')$ [part 1, with $w'$ for $w,$ from the supposition 10].
> > > > >
> > > > > 12 $\mathrm{Constr}(w\ w')$ [by $\curlywedge$ elimination on 11, then $\Rightarrow$ elimination, from the supposition 9].
> > > > >
> > > > > 13 We show that $\bigwedge q\ (\mathrm{Occurs}(q, w') \Rightarrow \mathrm{Occurs}(q, w\ w')).$
> > > > >
> > > > > > 14 **Any** object $q.$
> > > > > >
> > > > > > > 15 **Suppose** $\mathrm{Occurs}(q, w').$
> > > > > > >
> > > > > > > 16 $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ introduction, from the supposition 15].
> > > > > > >
> > > > > > > 17 $\mathrm{Occurs}(q, w\ w')$ [Lemma 1.13, part 3, from right to left, with $w$ and $w'$ for $s$ and $t,$ from 16].
> > > > > >
> > > > > > 18 $\mathrm{Occurs}(q, w') \Rightarrow \mathrm{Occurs}(q, w\ w')$ [by $\Rightarrow$ introduction, which ends 15].
> > > > >
> > > > > 19 $\bigwedge q\ (\mathrm{Occurs}(q, w') \Rightarrow \mathrm{Occurs}(q, w\ w'))$ [by $\bigwedge$ introduction, which ends 14].
> > > > >
> > > > > 20 $\mathrm{Follows}(p, w\ w')$ [by $\curlywedge$ elimination on 11, then condition in Definition 1.18, with $w'$ for $s$ and $w\ w'$ for $t,$ from 19].
> > > > >
> > > > > 21 $\mathrm{Constr}((w\ w')\ p)$ [part 2, with $w\ w'$ for $w,$ from 12 and 20].
> > > > >
> > > > > 22 $\mathrm{Constr}(w\ (w'\ p))$ [grouping, from 21].
> > > >
> > > > 23 $Q(w'\ p)$ [by $\Rightarrow$ introduction, which ends 10].
> > >
> > > 24 $Q(w') \Rightarrow Q(w'\ p)$ [by $\Rightarrow$ introduction, which ends 9].
> >
> > 25 $\bigwedge w' \bigwedge p\ (Q(w') \Rightarrow Q(w'\ p))$ [by $\bigwedge$ introduction, which ends 8].
> >
> > 26 $\bigwedge w'\ Q(w')$ [Lemma 1.11, from 6 and 25].
>
> 27 $\mathrm{Constr}(w) \Rightarrow \bigwedge w'\ Q(w')$ [by $\Rightarrow$ introduction, which ends 2].

28 $\bigwedge w\ (\mathrm{Constr}(w) \Rightarrow \bigwedge w'\ Q(w'))$ [by $\bigwedge$ introduction, which ends 1].

> 29 **Any** lists $w$ and $w'.$
>
> > 30 **Suppose** $\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w').$
> >
> > 31 $\mathrm{Constr}(w\ w')$ [by $\curlywedge$ elimination on the supposition 30, then $\bigwedge$ elimination, from 28].
>
> 32 $\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w')$ [by $\Rightarrow$ introduction, which ends 30].

33 $\bigwedge w \bigwedge w'\ (\mathrm{Constr}(w) \curlywedge \mathrm{Constr}(w') \Rightarrow \mathrm{Constr}(w\ w'))$ [by $\bigwedge$ introduction, which ends 29]. ∎

*Approach.* Induction on $s.$ For the new entry, there is a construction too, and part 3 puts it together with the
construction for the other entries.

*Proof of part 4.* By Induction on lists, where $R(s)$ is:
$\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w))).$

1 *Base.*

2 We show that $\mathrm{Constr}(\varepsilon).$

> 3 **Any** lists $s$ and $t$ and any object $p.$
>
> > 4 **Suppose** $\varepsilon = s\ p\ t.$
> >
> > 5 $\mathrm{Occurs}(p, \varepsilon)$ [Definition 1.17, with $p$ for $q,$ from the supposition 4].
> >
> > 6 $\sim\negthinspace \mathrm{Occurs}(p, \varepsilon)$ [Lemma 1.13, part 1, with $p$ for $q$].
> >
> > 7 $\sharp$ [by $\Rightarrow$ elimination, from 6 and 5].
> >
> > 8 $\mathrm{Follows}(p, s)$ [by $\sharp$ elimination, from 7].
>
> 9 $\varepsilon = s\ p\ t \Rightarrow \mathrm{Follows}(p, s)$ [by $\Rightarrow$ introduction, which ends 4].

10 $\bigwedge s \bigwedge p \bigwedge t\ (\varepsilon = s\ p\ t \Rightarrow \mathrm{Follows}(p, s))$ [by $\bigwedge$ introduction, which ends 3].

11 $\mathrm{Constr}(\varepsilon)$ [Definition 1.19, from 10].

12 We show that $\bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon)).$

> 13 **Any** object $q.$
>
> > 14 **Suppose** $\mathrm{Occurs}(q, \varepsilon).$
>
> 15 $\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon)$ [by $\Rightarrow$ introduction, which ends 14].

16 $\bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon))$ [by $\bigwedge$ introduction, which ends 13].

17 $\mathrm{Constr}(\varepsilon) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, \varepsilon))$ [by $\curlywedge$ introduction, from 11 and 16].

18 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\bigvee$ introduction, with $\varepsilon$ for $w,$ from 17].

19 $R(\varepsilon)$ [by $\Rightarrow$ introduction, from 18].

20 *Step.*

> 21 **Any** object $p$ and any list $s.$
>
> > 22 **Suppose** $R(s)$ (the induction hypothesis).
> >
> > > 23 **Suppose** $\bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Ind}(q)).$
> > >
> > > 24 We show that $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)).$
> > >
> > > > 25 **Any** object $q.$
> > > >
> > > > > 26 **Suppose** $\mathrm{Occurs}(q, s).$
> > > > >
> > > > > 27 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [by $\curlyvee$ introduction, from the supposition 26].
> > > > >
> > > > > 28 $\mathrm{Occurs}(q, p\ s)$ [Lemma 1.13, part 2, from right to left, from 27].
> > > > >
> > > > > 29 $\mathrm{Ind}(q)$ [by $\bigwedge$ elimination, from the supposition 23 and 28].
> > > >
> > > > 30 $\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)$ [by $\Rightarrow$ introduction, which ends 26].
> > >
> > > 31 $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))$ [by $\bigwedge$ introduction, which ends 25].
> > >
> > > 32 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\Rightarrow$ elimination, from the supposition 22 and 31].
> > >
> > > > 33 **Some** $w$ such that $\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w)).$
> > > >
> > > > 34 $p = p$ [equality], so $p = p \curlyvee \mathrm{Occurs}(p, s)$ [by $\curlyvee$ introduction], so $\mathrm{Occurs}(p, p\ s)$ [Lemma 1.13, part 2, from right to left, with $p$ for $q$].
> > > >
> > > > 35 $\mathrm{Ind}(p)$ [by $\bigwedge$ elimination, from the supposition 23 and 34].
> > > >
> > > > 36 $\bigvee w'\ (\mathrm{Constr}(w') \curlywedge \mathrm{Occurs}(p, w'))$ [Definition 1.19, from 35].
> > > >
> > > > > 37 **Some** $w'$ such that $\mathrm{Constr}(w') \curlywedge \mathrm{Occurs}(p, w').$
> > > > >
> > > > > 38 $\mathrm{Constr}(w\ w')$ [by $\curlywedge$ elimination on the choice in 33 and the choice in 37, then part 3].
> > > > >
> > > > > 39 We show that $\bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w')).$
> > > > >
> > > > > > 40 **Any** object $q.$
> > > > > >
> > > > > > > 41 **Suppose** $\mathrm{Occurs}(q, p\ s).$
> > > > > > >
> > > > > > > 42 $p = q \curlyvee \mathrm{Occurs}(q, s)$ [Lemma 1.13, part 2, from left to right, from the supposition 41].
> > > > > > >
> > > > > > > > 43 **Case** $p = q.$
> > > > > > > >
> > > > > > > > 44 $\mathrm{Occurs}(q, w')$ [by $\curlywedge$ elimination on the choice in 37, then equality, from the case 43].
> > > > > > > >
> > > > > > > > 45 $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ introduction, from 44].
> > > > > > >
> > > > > > > > 46 **Case** $\mathrm{Occurs}(q, s).$
> > > > > > > >
> > > > > > > > 47 $\mathrm{Occurs}(q, w)$ [by $\curlywedge$ elimination on the choice in 33, then $\bigwedge$ elimination, from the case 46].
> > > > > > > >
> > > > > > > > 48 $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ introduction, from 47].
> > > > > > >
> > > > > > > 49 $\mathrm{Occurs}(q, w) \curlyvee \mathrm{Occurs}(q, w')$ [by $\curlyvee$ elimination on 42, which ends 43 and 46].
> > > > > > >
> > > > > > > 50 $\mathrm{Occurs}(q, w\ w')$ [Lemma 1.13, part 3, from right to left, with $w$ and $w'$ for $s$ and $t,$ from 49].
> > > > > >
> > > > > > 51 $\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w')$ [by $\Rightarrow$ introduction, which ends 41].
> > > > >
> > > > > 52 $\bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w'))$ [by $\bigwedge$ introduction, which ends 40].
> > > > >
> > > > > 53 $\mathrm{Constr}(w\ w') \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w\ w'))$ [by $\curlywedge$ introduction, from 38 and 52].
> > > > >
> > > > > 54 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\bigvee$ introduction, with $w\ w'$ for $w,$ from 53].
> > > >
> > > > 55 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\bigvee$ elimination on 36, which ends 37. The letters $w$ and $w'$ are not free in this statement].
> > >
> > > 56 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, p\ s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\bigvee$ elimination on 32, which ends 33. The letters $w$ and $w'$ are not free in this statement].
> >
> > 57 $R(p\ s)$ [by $\Rightarrow$ introduction, which ends 23].
>
> 58 $R(s) \Rightarrow R(p\ s)$ [by $\Rightarrow$ introduction, which ends 22].

59 $\bigwedge p \bigwedge s\ (R(s) \Rightarrow R(p\ s))$ [by $\bigwedge$ introduction, which ends 21].

60 $\bigwedge s\ R(s)$ [Induction on lists (§1.1), from 19 and 59]. ∎

*Approach.* An entry of $s$ is also an entry of $w,$ with the same entries before it.

*Proof of part 5.* Let $w,$ $s$ and $t$ be any lists and $p$ any object. Suppose that
$\mathrm{Constr}(w) \curlywedge w = s\ p\ t.$

> 1 **Any** lists $s'$ and $t'$ and any object $q.$
>
> > 2 **Suppose** $s = s'\ q\ t'.$
> >
> > 3 $w = (s'\ q\ t')\ p\ t$ [by $\curlywedge$ elimination on the supposition of the proof, then equality, from the supposition 2].
> >
> > 4 $w = s'\ q\ (t'\ p\ t)$ [grouping, from 3].
> >
> > 5 $\mathrm{Follows}(q, s')$ [by $\curlywedge$ elimination on the supposition of the proof, then Definition 1.19, with $s',$ $q$ and $t'\ p\ t$ for $s,$ $p$ and $t,$ from 4].
>
> 6 $s = s'\ q\ t' \Rightarrow \mathrm{Follows}(q, s')$ [by $\Rightarrow$ introduction, which ends 2].

7 $\bigwedge s' \bigwedge q \bigwedge t'\ (s = s'\ q\ t' \Rightarrow \mathrm{Follows}(q, s'))$ [by $\bigwedge$ introduction, which ends 1].

8 $\mathrm{Constr}(s)$ [Definition 1.19, from 7].

9 $\mathrm{Constr}(w) \curlywedge w = s\ p\ t \Rightarrow \mathrm{Constr}(s)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

10 $\bigwedge w \bigwedge s \bigwedge p \bigwedge t\ (\mathrm{Constr}(w) \curlywedge w = s\ p\ t \Rightarrow \mathrm{Constr}(s))$ [by $\bigwedge$ introduction, which ends the scope of $w,$ $s,$ $t$ and $p$]. ∎

**Lemma 1.15 (what an inductive definition allows us to conclude).** Let an inductive definition be given.

1. *Closure.* $\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \mathrm{Ind}(p).$
2. *Inversion.* $\mathrm{Ind}(p) \Rightarrow \bigvee s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))).$
3. *Induction.* $P \Rightarrow \bigwedge p\ (\mathrm{Ind}(p) \Rightarrow Q(p)),$ where $Q(p)$ is any property, and $P$ is the statement $\bigwedge p \bigwedge s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q)) \Rightarrow Q(p)).$

**Example.** For the even numbers, the three parts say:

1. $0$ is even, and if $k$ is even, then $k + 2$ is even.
2. Every even number is $0,$ or $k + 2$ for some even number $k.$
3. If $Q(0),$ and if $Q(k)$ implies $Q(k + 2)$ for every even number $k,$ then $Q(k)$ for every even number $k.$

*Approach.* By Lemma 1.14, part 4, there is one construction for all entries of $s.$ It is extended by $p.$

*Proof of part 1.* Let $p$ be any object and $s$ any list. Suppose that
$\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)).$

1 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w)))$ [by $\curlywedge$ elimination on the supposition of the proof, then Lemma 1.14, part 4].

> 2 **Some** $w$ such that $\mathrm{Constr}(w) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Occurs}(q, w)).$
>
> 3 $\mathrm{Follows}(p, w)$ [by $\curlywedge$ elimination on the choice in 2 and the supposition of the proof, then condition in Definition 1.18, with $w$ for $t,$].
>
> 4 $\mathrm{Constr}(w\ p)$ [by $\curlywedge$ elimination on the choice in 2, then Lemma 1.14, part 2, from 3].
>
> 5 $p = p$ [equality], so $\mathrm{Occurs}(p, w) \curlyvee p = p$ [by $\curlyvee$ introduction], so $\mathrm{Occurs}(p, w\ p)$ [Lemma 1.13, part 4, from right to left, with $w$ for $s$ and $p$ for $q$].
>
> 6 $\mathrm{Ind}(p)$ [Definition 1.19, with the construction $w\ p,$ from 4 and 5].

7 $\mathrm{Ind}(p)$ [by $\bigvee$ elimination on 1, which ends 2. The letter $w$ is not free in this statement].

8 $\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \mathrm{Ind}(p)$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

9 $\bigwedge p \bigwedge s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)) \Rightarrow \mathrm{Ind}(p))$ [by $\bigwedge$ introduction, which ends the scope of $p$ and $s$]. ∎

*Approach.* Let $s$ be the part of a construction that stands before $p.$ It is a construction too, so each of its
entries is defined inductively.

*Proof of part 2.* $R$ is
$\bigvee s\ (\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))).$
Let $p$ be any object. Suppose that $\mathrm{Ind}(p).$

1 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w))$ [Definition 1.19, from the supposition of the proof].

> 2 **Some** $w$ such that $\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w).$
>
> 3 $\bigvee s \bigvee t\ w = s\ p\ t$ [by $\curlywedge$ elimination on the choice in 2, then Definition 1.17].
>
> > 4 **Some** $s$ and $t$ such that $w = s\ p\ t.$
> >
> > 5 $\mathrm{Follows}(p, s)$ [by $\curlywedge$ elimination on the choice in 2, then Definition 1.19, from the choice in 4].
> >
> > 6 $\mathrm{Constr}(s)$ [by $\curlywedge$ elimination on the choice in 2, then Lemma 1.14, part 5, from the choice in 4].
> >
> > 7 We show that $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)).$
> >
> > > 8 **Any** object $q.$
> > >
> > > > 9 **Suppose** $\mathrm{Occurs}(q, s).$
> > > >
> > > > 10 $\mathrm{Ind}(q)$ [Definition 1.19, with the construction $s,$ from 6 and the supposition 9].
> > >
> > > 11 $\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q)$ [by $\Rightarrow$ introduction, which ends 9].
> >
> > 12 $\bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))$ [by $\bigwedge$ introduction, which ends 8].
> >
> > 13 $\mathrm{Follows}(p, s) \curlywedge \bigwedge q\ (\mathrm{Occurs}(q, s) \Rightarrow \mathrm{Ind}(q))$ [by $\curlywedge$ introduction, from 5 and 12].
> >
> > 14 $R$ [by $\bigvee$ introduction, from 13].
>
> 15 $R$ [by $\bigvee$ elimination on 3, twice, which ends 4. The letters $w,$ $s$ and $t$ are not free in this statement].

16 $R$ [by $\bigvee$ elimination on 1, which ends 2. The letters $w,$ $s$ and $t$ are not free in this statement].

17 $\mathrm{Ind}(p) \Rightarrow R$ [by $\Rightarrow$ introduction, which ends the supposition of the proof].

18 $\bigwedge p\ (\mathrm{Ind}(p) \Rightarrow R)$ [by $\bigwedge$ introduction, which ends the scope of $p$]. ∎

*Approach.* We prove by induction from the end that all entries of a construction have the property $Q.$ The last
entry follows from the entries before it, which have the property by the induction hypothesis.

*Proof of part 3.* $R(w)$ is $\mathrm{Constr}(w) \Rightarrow \bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow Q(q)).$
Suppose that $P.$ The proof is by induction from the end (Lemma 1.11) for the property $R(w).$

1 *Base.*

> 2 **Any** object $q.$
>
> > 3 **Suppose** $\mathrm{Occurs}(q, \varepsilon).$
> >
> > 4 $\sim\negthinspace \mathrm{Occurs}(q, \varepsilon)$ [Lemma 1.13, part 1].
> >
> > 5 $\sharp$ [by $\Rightarrow$ elimination, from 4 and the supposition 3].
> >
> > 6 $Q(q)$ [by $\sharp$ elimination, from 5].
>
> 7 $\mathrm{Occurs}(q, \varepsilon) \Rightarrow Q(q)$ [by $\Rightarrow$ introduction, which ends 3].

8 $\bigwedge q\ (\mathrm{Occurs}(q, \varepsilon) \Rightarrow Q(q))$ [by $\bigwedge$ introduction, which ends 2].

9 $R(\varepsilon)$ [by $\Rightarrow$ introduction, from 8].

10 *Step.*

> 11 **Any** list $w$ and any object $p.$
>
> > 12 **Suppose** $R(w)$ (the induction hypothesis).
> >
> > > 13 **Suppose** $\mathrm{Constr}(w\ p).$
> > >
> > > 14 $\mathrm{Constr}(w) \curlywedge \mathrm{Follows}(p, w)$ [Lemma 1.14, part 1, from the supposition 13].
> > >
> > > 15 $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow Q(q))$ [by $\curlywedge$ elimination on 14, then $\Rightarrow$ elimination, from the supposition 12].
> > >
> > > 16 We show that $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q)).$
> > >
> > > > 17 **Any** object $q.$
> > > >
> > > > > 18 **Suppose** $\mathrm{Occurs}(q, w).$
> > > > >
> > > > > 19 $\mathrm{Ind}(q)$ [by $\curlywedge$ elimination on 14, then Definition 1.19, with the construction $w,$ from the supposition 18].
> > > > >
> > > > > 20 $Q(q)$ [by $\bigwedge$ elimination, from 15 and the supposition 18].
> > > > >
> > > > > 21 $\mathrm{Ind}(q) \curlywedge Q(q)$ [by $\curlywedge$ introduction, from 19 and 20].
> > > >
> > > > 22 $\mathrm{Occurs}(q, w) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q)$ [by $\Rightarrow$ introduction, which ends 18].
> > >
> > > 23 $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow \mathrm{Ind}(q) \curlywedge Q(q))$ [by $\bigwedge$ introduction, which ends 17].
> > >
> > > 24 $Q(p)$ [by $\curlywedge$ elimination on 14, then $\bigwedge$ elimination, with $w$ for $s,$ from the supposition of the proof and 23].
> > >
> > > 25 We show that $\bigwedge q\ (\mathrm{Occurs}(q, w\ p) \Rightarrow Q(q)).$
> > >
> > > > 26 **Any** object $q.$
> > > >
> > > > > 27 **Suppose** $\mathrm{Occurs}(q, w\ p).$
> > > > >
> > > > > 28 $\mathrm{Occurs}(q, w) \curlyvee p = q$ [Lemma 1.13, part 4, from left to right, with $w$ for $s,$ from the supposition 27].
> > > > >
> > > > > > 29 **Case** $\mathrm{Occurs}(q, w).$
> > > > > >
> > > > > > 30 $Q(q)$ [by $\bigwedge$ elimination, from 15 and the case 29].
> > > > >
> > > > > > 31 **Case** $p = q.$
> > > > > >
> > > > > > 32 $Q(q)$ [equality, from 24 and the case 31].
> > > > >
> > > > > 33 $Q(q)$ [by $\curlyvee$ elimination on 28, which ends 29 and 31].
> > > >
> > > > 34 $\mathrm{Occurs}(q, w\ p) \Rightarrow Q(q)$ [by $\Rightarrow$ introduction, which ends 27].
> > >
> > > 35 $\bigwedge q\ (\mathrm{Occurs}(q, w\ p) \Rightarrow Q(q))$ [by $\bigwedge$ introduction, which ends 26].
> >
> > 36 $R(w\ p)$ [by $\Rightarrow$ introduction, which ends 13].
>
> 37 $R(w) \Rightarrow R(w\ p)$ [by $\Rightarrow$ introduction, which ends 12].

38 $\bigwedge w \bigwedge p\ (R(w) \Rightarrow R(w\ p))$ [by $\bigwedge$ introduction, which ends 11].

39 $\bigwedge w\ R(w)$ [Lemma 1.11, from 9 and 38].

> 40 **Any** object $p.$
>
> > 41 **Suppose** $\mathrm{Ind}(p).$
> >
> > 42 $\bigvee w\ (\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w))$ [Definition 1.19, from the supposition 41].
> >
> > > 43 **Some** $w$ such that $\mathrm{Constr}(w) \curlywedge \mathrm{Occurs}(p, w).$
> > >
> > > 44 $\bigwedge q\ (\mathrm{Occurs}(q, w) \Rightarrow Q(q))$ [by $\curlywedge$ elimination on the choice in 43, then $\bigwedge$ elimination, from 39].
> > >
> > > 45 $Q(p)$ [by $\curlywedge$ elimination on the choice in 43, then $\bigwedge$ elimination, from 44].
> >
> > 46 $Q(p)$ [by $\bigvee$ elimination on 42, which ends 43. The letter $w$ is not free in this statement].
>
> 47 $\mathrm{Ind}(p) \Rightarrow Q(p)$ [by $\Rightarrow$ introduction, which ends 41].

48 $\bigwedge p\ (\mathrm{Ind}(p) \Rightarrow Q(p))$ [by $\bigwedge$ introduction, which ends 40].

49 $P \Rightarrow \bigwedge p\ (\mathrm{Ind}(p) \Rightarrow Q(p))$ [by $\Rightarrow$ introduction, which ends the supposition of the proof]. ∎

