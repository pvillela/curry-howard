# Chapter 0. Theories and metatheory

This chapter says what a *theory* is (§0.1.1). The book builds one of them, called $\mathbf T,$ and
uses it to study others. The chapter also says how three things are related: $\mathbf T,$ the text
that describes $\mathbf T,$ and the systems that are later studied with the help of $\mathbf T.$ It
has six sections:

- *Theories* (§0.1);
- *Object language and metalanguage* (§0.2);
- *The three levels of this book* (§0.3);
- *Keeping the levels apart* (§0.4);
- *Where the description begins* (§0.5);
- *What is not proved about* $\mathbf T$ (§0.6).

This chapter prepares the reader. No definition, rule or proof of a later chapter rests on it. It
uses words such as *number*, *statement*, *function* and *proof* in their ordinary mathematical
meaning. Chapter 1 gives them an exact meaning for the text that describes $\mathbf T.$ Chapters 2
and 3 say exactly what is written in $\mathbf T,$ and what is proved there.

## 0.1 Theories

This section has three parts: *What a theory consists of* (§0.1.1), *Theories with axioms* (§0.1.2),
and *Theories of types* (§0.1.3).

### 0.1.1 What a theory consists of

A ***formal language*** has certain written signs, and exact rules that say which finite lists of
these signs belong to the language. Whether a list of signs belongs to it depends only on how it is
written, and not on what it means.

A ***theory*** consists of two things:

- a formal language, in which the *statements of the theory* are written;
- ***rules of inference***. Each of them says that a statement of a certain form may be concluded
  from other statements of certain forms. Some rules need no other statements. With them, a proof
  can begin.

A ***proof in a theory*** is a finite list of statements of the theory. Each of them is concluded by
a rule from statements that stand before it. A statement is a ***theorem*** of the theory if it is
the last one in such a list.

So whether a given list is a proof in a theory can be checked by comparing signs. No understanding
of the statements is needed, and a computer can do it. This is the reason for studying theories in
this form.

### 0.1.2 Theories with axioms

Many theories are given in the following way. Their statements are called *formulas*. They are built
with signs for "and", "or", "if", "not", "for every" and "there is". The rules of inference are of
two kinds:

- *Rules of logic.* They say how formulas that contain these signs are used and proved. The same
  rules serve many theories.
- *Axioms.* These are formulas that may be written down in a proof without any others before them.
  They say what the theory assumes about its subject.

**Example.** Peano arithmetic is a theory about natural numbers. One of its axioms says that 0 is
not of the form $n + 1.$ Zermelo–Fraenkel set theory is a theory about sets. One of its axioms says
that two sets with the same elements are equal. Both have the same rules of logic. They differ in
their axioms, and in the signs for what they are about.

### 0.1.3 Theories of types

$\mathbf T$ is a theory in the sense of §0.1.1, but it is not given by logic and axioms. It speaks
about ***types*** and their ***elements***. Its statements are called *judgments* (Definition 3.2).
Most of them say that something is an element of a certain type, or that two elements of a type are
equal. For example, there can be a type of the natural numbers, whose elements are the numbers, and
a type of the functions from numbers to numbers. A theory whose statements say which things are
elements of which types is called a ***type theory***.

The table compares it with set theory:

| Question | Set theory | $\mathbf T$ |
|---|---|---|
| What are the statements of the theory called? | formulas | judgments |
| What does the theory speak about? | sets | types and their elements |
| What is its simplest kind of statement? | that $a$ is an element of the set $A$ | that $a$ is an element of the type $A$ |
| Can the statement that $a$ is an element of $A$ be a part of a longer statement, for example of one that says: if $a$ is an element of $A,$ then $a$ is an element of $B$? | Yes. Longer formulas are built from shorter ones with the signs of logic. | No. $\mathbf T$ has no signs that join judgments or negate them. |
| What has to be written down to say exactly which theory it is? | its language, the rules of logic, and the axioms about sets | its language and its rules of inference; there are no axioms |
| What is a function? | a set of a certain kind | an element of a type of functions; its values are calculated by the rules |
| Is logic part of the theory from the beginning? | Yes. The axioms about sets are written with the signs of logic. | No. |

- *Negation.* Set theory has a formula that says that $a$ is an element of $A,$ and another one that
  says that $a$ is not an element of $A.$ $\mathbf T$ has a judgment that says that $a$ is an element
  of $A,$ but none that says that it is not.
- *Rules.* Set theory has few rules of inference, and what it says about sets is in its axioms. In
  $\mathbf T,$ the rules do this work. For example, the rules for functions say when there is a type
  of functions, how its elements are written, how a function is applied, and which value it then
  has. There are also a few rules that concern all types.

**Where the logic comes from.** If $\mathbf T$ has no formulas, it is not clear how it can express
and prove, for example, that every number has a certain property. The answer is the main subject of
this book. It is called the ***Curry–Howard correspondence***:

| In logic | In $\mathbf T$ |
|---|---|
| a proposition | a type |
| a proof of the proposition | an element of this type |

**Example.** Let the propositions $p$ and $q$ be understood as the types $A$ and $B.$ Then the
proposition "if $p,$ then $q$" is understood as the type of the functions from $A$ to $B.$ An element
of this type is a function that takes each proof of $p$ to a proof of $q.$

**Propositions and judgments.** Under the correspondence, a proposition is a type, and not a judgment.
The judgment that $a$ is an element of the type $A$ then says that $a$ is a proof of the proposition
$A.$ So the judgments remain the only statements of $\mathbf T.$

A later chapter introduces the correspondence. Until then, $\mathbf T$ is a theory about types and
elements, and nothing more.

## 0.2 Object language and metalanguage

To describe a theory, we need a language in which we speak about it. So two languages are involved:

- The ***object language*** is the language that is spoken about. Here, this is the formal language
  of the theory.
- The ***metalanguage*** is the language in which we speak about it. Here, this is English with some
  mathematical notation.

**Example.** Consider a theory of arithmetic. Its formal language has, among others, the signs $1,$
$2,$ $+$ and $=.$

- *A statement in the object language* is the formula $1 + 1 = 2.$ It is about numbers: it says that
  the sum of 1 and 1 is 2.
- *Two statements in the metalanguage* are the English sentences "The formula $1 + 1 = 2$ consists of
  five signs" and "The formula $1 + 1 = 2$ is a theorem of this theory". They are about the formula,
  and not about numbers.

**Equal and the same.** In the example, $1 + 1$ and $2$ are different lists of signs: one has three
signs, and the other has one. But they stand for the same number. These two facts are stated in
different languages:

- That $1 + 1$ and $2$ are *different lists of signs* is said in the metalanguage.
- That the numbers they stand for are *equal* is said in the object language, by the formula
  $1 + 1 = 2.$

**Metatheory.** To speak about a theory is one thing, and to prove something about it is another.
For this, we need to say what we take as given, and how we reason. The metalanguage together with
these means of proof is called a ***metatheory*** of the theory that is studied. A fact about a
theory that is proved in a metatheory is called a ***metatheorem***. An example is: every
expression of $\mathbf T$ can be read in only one way (Lemma 2.2).

**These are roles.** "Object" and "meta" do not name two kinds of theories. The same theory can be
studied in one place, and used to study others in another place. This happens to $\mathbf T$ in this
book.

## 0.3 The three levels of this book

This section has three parts: *The levels* (§0.3.1), *Why there is a level in the middle* (§0.3.2),
and *How a system is introduced* (§0.3.3).

### 0.3.1 The levels

| Level | What it is about | How something is proved there |
|---|---|---|
| 1. The ***description*** | numbers, signs and lists of signs | in English, from what chapter 1 takes as given |
| 2. $\mathbf T$ | types and their elements | by the rules of $\mathbf T$ |
| 3. The ***systems studied in*** $\mathbf T$ | whatever the system is meant to speak about | by the rules of the system |

On the third level are, for example, logics, other type systems, and set theory.

**How** $\mathbf T$ **and the systems are described.** $\mathbf T$ is described on the first level,
in English. The systems are described on the second level, in $\mathbf T.$ The table says what the
statements, proofs and rules of $\mathbf T$ are in the description, and what the statements, proofs
and rules of a system are in $\mathbf T$:

| Part of a theory | For $\mathbf T,$ expressed in the description | For a system, expressed in $\mathbf T$ |
|---|---|---|
| A statement | is a judgment, which is a list of signs. | is an element of a type, the type of the statements of the system. |
| A proof of a statement | is a list of judgments. Each of them is concluded by a rule from judgments before it, and the last one is the statement. | is an element of another type, the type of the proofs of this statement. There is one such type for each statement. |
| A rule | is a statement of the description. It has the form: if judgments of certain forms are theorems of $\mathbf T,$ then a judgment of a certain form is a theorem of $\mathbf T.$ | is a function between types of proofs. Its arguments are proofs of the statements from which the rule concludes. Its value is a proof of the statement that is concluded. |

There is no level above the description. Chapter 1 states in English what the description takes as
given, and which rules of logic it uses.

**Example (two rules).** The first example is a rule of $\mathbf T,$ and shows how it is stated in the
description. The second is a rule of a logic, and shows how it is expressed in $\mathbf T.$

- *A rule of* $\mathbf T$ *is a statement in the description.* The rule for applying a function is this
  statement: for all expressions $f,$ $a,$ $A$ and $B,$ if $f : A \to B$ and $a : A$ are
  theorems of $\mathbf T,$ then $f\ a : B$ is a theorem of $\mathbf T.$ Here, $a : A$ is the judgment
  that $a$ is an element of the type $A,$ $A \to B$ is the type of the functions from $A$ to $B,$ and
  $f\ a$ is the value of $f$ for $a.$
- *A rule of a logic is a function in* $\mathbf T.$ Take the rule that $q$ may be concluded from
  $p \to q$ and $p,$ where $p \to q$ is read as: if $p,$ then $q.$ The formulas $p,$ $q$ and $p \to q$
  are elements of the type of the formulas of the logic. For all formulas $p$ and $q,$ this
  function has two arguments: an element of the type of the proofs of $p \to q,$ and an element of
  the type of the proofs of $p.$ Its value is an element of the type of the proofs of $q.$

**Comparison with the correspondence.** In §0.1.3, a proposition is itself understood as a type, and
the elements of this type are its proofs. For a statement of a system, there are two things: the
statement, which is an element of a type, and the type of the proofs of the statement.

So $\mathbf T$ has two roles:

- For the description, $\mathbf T$ is the theory that is studied. The description is its metatheory.
- For the systems on the third level, $\mathbf T$ is the metatheory. Facts about these systems are
  proved in $\mathbf T,$ and not in the description.

**Example.** Take a logic with a formula $p \to p,$ which is read as: if $p,$ then $p.$ That this
formula has a proof in the logic appears on all three levels:

1. In the logic, there is a proof of $p \to p.$ This proof is a list of formulas (§0.1.1). Each of them
   is concluded by a rule of the logic from formulas before it, and the last one is $p \to p.$
2. In $\mathbf T,$ there is a type whose elements are the proofs of $p \to p$ in the logic. The
   proof on the third level is written as an expression $d$ of $\mathbf T,$ and it is shown by the
   rules of $\mathbf T$ that $d$ is an element of this type.
3. In the description, it is checked that the rules of $\mathbf T$ have been used correctly. For
   this, $d$ is only a string of signs.

**Inside and outside.** That something is proved *in* $\mathbf T$ means that there is a proof by the
rules of $\mathbf T.$ That something is proved *about* $\mathbf T,$ or *from the outside*, means
that it is proved in the description. In chapters 1 to 3, all lemmas are proved in the description.

### 0.3.2 Why there is a level in the middle

The logics and type systems of later chapters could also be studied directly in the description,
since their formulas and proofs are lists of signs too. There are three reasons for using
$\mathbf T$ instead:

- *It can say more.* In the description, "for every" can only refer to numbers, signs and lists, and
  not to properties or functions of them. A language that is limited in this way is called
  ***first-order***. A lemma about every property of numbers is not a single statement there, but a
  pattern, with one lemma for each property (§1.2.6). In $\mathbf T,$ functions are elements of
  types, and with the correspondence of §0.1.3, so are properties. So $\mathbf T$ can state and
  prove something about every property of numbers at once, as long as the property belongs to a
  given *universe* (§2.1).
- *Its proofs can be checked by a computer.* $\mathbf T$ is meant to be a part of the theory of the
  proof assistant Lean. So Lean can check what later chapters prove.
- *It is itself a subject of this book.* The correspondence between propositions and types is not
  only studied in $\mathbf T,$ but also used there.

The description remains necessary, because $\mathbf T$ has to be described before it can be used.
But it is needed only for this, and for the facts about $\mathbf T$ on which its use rests.

### 0.3.3 How a system is introduced

The word *definition* means different things on the first two levels:

| Definition | What it introduces | Where it is explained |
|---|---|---|
| in the description | a word, a notation, a function on numbers, signs and lists, or a property of them | §1.1.3, §1.1.4 and §1.5 |
| of a name in $\mathbf T$ | a short name for a longer expression. The name can always be replaced by the expression. | §2.5 |
| of a type in $\mathbf T$ | a type, by saying how its elements are formed | in the chapters after chapter 3 |

A system on the third level is introduced by definitions of the last two kinds. Its formulas become
the elements of one type. Its rules say how the elements of other types are formed: the types of its
proofs.

**The system's axioms are not axioms of** $\mathbf T.$ The rules of $\mathbf T$ are introduced in
stages, over several chapters. After that, they do not change. If a system has axioms, they are part
of what is defined, and nothing is thereby assumed about their truth. For example, when set theory
is studied in $\mathbf T,$ then $\mathbf T$ can prove that a certain formula follows from the axioms
of set theory. It does not follow that $\mathbf T$ proves what this formula says.

## 0.4 Keeping the levels apart

This section has three parts: *Expressions and what they stand for* (§0.4.1), *Schematic letters and
variables* (§0.4.2), and *Words that are used on several levels* (§0.4.3).

### 0.4.1 Expressions and what they stand for

What $\mathbf T$ speaks about is written with strings of signs, which are called *expressions*
(Definition 2.1). An expression ***stands for*** a type or an element of a type. The text says what
each form of expressions stands for, and how each rule is meant. This helps to understand the rules,
but it is never a reason in a proof. A step in a proof in $\mathbf T$ is correct if it follows by a
rule. A step in the description is correct if it follows from what chapter 1 takes as given.

It would be tedious to write "the type for which the expression $A$ stands" every time. So we also
say "the type $A$". Which of the two is meant can be seen from what is said:

| Sentence | Speaks about |
|---|---|
| $A$ has eight signs. | the expression |
| $A$ has no elements. | the type for which it stands |

### 0.4.2 Schematic letters and variables

Two kinds of letters look alike, but belong to different levels:

- A ***schematic letter***, such as $a$ or $k,$ belongs to the description. It stands for any
  number, any expression, or any other thing of a kind that the text names. It is not a sign of
  $\mathbf T.$ Schematic letters are also known as *metavariables*.
- A *variable* of $\mathbf T$ (§2.2) is one of the signs of $\mathbf T.$ It occurs in expressions,
  and stands for any element of a type.

A rule or a form that is written with schematic letters is a pattern. For each choice of what the
letters stand for, there is one particular case of it.

**Example.** For a logic, we may say: if $A$ and $B$ are formulas, then $(A \to B)$ is a formula.
Here, $A$ and $B$ are schematic letters, and the arrow and the parentheses are signs of the logic.
If $A$ stands for the formula $p,$ and $B$ for the formula $(q \to p),$ then the particular case is:
$(p \to (q \to p))$ is a formula. No letter $A$ occurs in it.

### 0.4.3 Words that are used on several levels

The same words are used on different levels for things that are similar, but not the same. The text
says which level is meant, unless this is clear.

| Word | In the description | In $\mathbf T$ |
|---|---|---|
| function | It is given by equations. Its arguments and values are numbers, signs and lists (§1.1.3). It is not itself a thing about which something can be said for every function. | It is an element of a type (§2.1). It can be the argument or the value of another function. |
| equal | Two lists of signs are equal if they are the same list. This is written $a = b,$ or: $a$ is $b.$ | That two expressions stand for equal elements is concluded by the rules of $\mathbf T.$ It is written $a \equiv b$ (§3.1). The expressions can be different lists of signs. |
| and, or, if, for every, for some | In exact statements, they are written $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee$ (§1.1.4). | They are types, which are defined in a later chapter. |
| number | It is taken as given (§1.1.1). | It is an element of a type of numbers, which is defined in a later chapter. |
| rule | The rules of logic are used to prove statements about lists of signs (§1.1.5.2). | The rules of $\mathbf T$ are used to conclude which expressions stand for elements of which types (§3.2). |
| proof | It is written in English, and stands for a list in the sense of Definition 1.6. | It is a *derivation* (Definition 3.3). |
| induction | It is taken as given for numbers (§1.1.5.1), and proved for lists. | It is a rule for a type, or is proved with such a rule, in later chapters. |

The systems on the third level add their own functions, equations and proofs. Their signs belong to
the system, also if they look like signs of $\mathbf T.$

## 0.5 Where the description begins

This section has three parts: *Why something must be taken as given* (§0.5.1), *Why we begin with
signs* (§0.5.2), and *What is taken as given* (§0.5.3).

### 0.5.1 Why something must be taken as given

A theory is described in some language, and with the help of some notions. If these are to be
described exactly too, this needs a further language and further notions. This cannot go on forever.
So every description of a theory begins with something that is not itself described, but understood
and used. The only question is what this is.

Set theory is no way out. Its formulas and proofs are lists of written signs. To say what the axioms
of set theory are, we already need to know what a list of signs is. Set theory can later build
copies of its own formulas from sets. But stating the theory needed the originals.

The same is true of $\mathbf T.$ Its expressions and rules must be given before anything can be
proved in it. So $\mathbf T$ cannot be used to describe $\mathbf T$ in the first place.

### 0.5.2 Why we begin with signs

Lists of signs are needed in any case, as we have just seen. And they are enough. To describe
$\mathbf T,$ and to check a proof in it, we have to do only the following:

- recognize signs, and see whether two of them are the same;
- form lists, and compare them entry by entry;
- count;
- calculate step by step, following exact instructions.

A way of reasoning is called ***finitary*** if it speaks only of things that can be written down
completely, such as numbers and lists, and never of an infinite collection as a finished whole. We
can then say something about every number, because it is said about whichever number is given. The
description is finitary in this sense: it does not speak about sets, neither finite nor infinite
ones.

**Remark.** The word is often used in a narrower sense, which goes back to Hilbert. It then also
limits the statements for which induction may be used. Tait has argued that finitary reasoning in
this sense goes no further than a theory called primitive recursive arithmetic. The description
allows induction for more statements, because they may contain "for every" and "for some". So it is
not finitary in Tait's sense.

### 0.5.3 What is taken as given

Chapter 1 says exactly what the description takes as given: numbers, signs, lists, functions that
are defined by certain kinds of equations, the rules of logic, and induction. Everything else that
the description uses is defined or proved from this.

- *The description is written in English, but it is exact.* §1.1 lists the forms of its statements
  and the rules for its proofs. So the description could itself be written as a theory in the sense
  of §0.1.1. This would not help to begin, because that theory would have to be described too. Here,
  we do not study it, but use it.
- *Its logic is intuitionistic.* It does not assume that every statement is true or not true
  (§1.1.5.4). No rule of $\mathbf T$ assumes this either.

## 0.6 What is not proved about $\mathbf T$

**The description does not justify the rules.** It says what the rules of $\mathbf T$ are. It can
prove facts about how expressions and proofs are written. But it does not prove that the rules are
right, that is, that they fit what the expressions are meant to stand for. The explanations of the
rules are meant to make this plausible.

**Consistency.** A theory is ***consistent*** if no contradiction can be proved in it. $\mathbf T$
has no formulas, so this has to be said in another way: there is a type that is meant to have no
elements, and $\mathbf T$ is consistent if it cannot be proved that some expression is an element of
this type. Here, only judgments without declared variables count (Definition 3.1). If a variable is
declared as an element of this type, then it is one by assumption, and this is no contradiction.
§3.2.2 gives such a type, and names a rule that looks harmless, but would destroy consistency.

We do not prove that $\mathbf T$ is consistent, and there is a reason to expect that the description
cannot prove it:

1. With the types of later chapters, among them a type of numbers, $\mathbf T$ is meant to contain
   everything that the description uses. So it can be expected that whatever is proved in the
   description can also be proved in $\mathbf T,$ after a translation.
2. If the description proved that $\mathbf T$ is consistent, then $\mathbf T$ would prove its own
   consistency.
3. By Gödel's second incompleteness theorem, a consistent theory of this kind does not prove its own
   consistency.

If this expectation is right, a proof that $\mathbf T$ is consistent needs stronger means than those
with which $\mathbf T$ is described. This is not a special weakness of $\mathbf T.$ For set theory,
the same argument shows that the description cannot prove its consistency either.

## Sources

- Kurt Gödel, "Über formal unentscheidbare Sätze der Principia Mathematica und verwandter Systeme
  I", *Monatshefte für Mathematik und Physik* 38 (1931), 173–198. The second incompleteness theorem
  is Theorem XI there. It is used in §0.6.
- David Hilbert, "Über das Unendliche", *Mathematische Annalen* 95 (1926), 161–190. It is a source
  for the finitary point of view of §0.5.2.
- William W. Tait, "Finitism", *The Journal of Philosophy* 78 (1981), 524–546. It is the source of
  the remark in §0.5.2. Tait's thesis is disputed.
