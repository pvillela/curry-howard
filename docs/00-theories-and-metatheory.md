# Chapter 0. Theories and metatheory

This book builds a *theory* (§0.1.1), called $\mathbf T,$ and uses $\mathbf T$ to study others. This
chapter explains what that means. It also says how three things are related: $\mathbf T,$ the text
that describes $\mathbf T,$ and the systems that are later studied with the help of $\mathbf T.$ The
chapter has six sections and an appendix:

- *Theories* (§0.1);
- *Object language and metalanguage* (§0.2);
- *The three levels of this book* (§0.3);
- *Keeping the levels apart* (§0.4);
- *Where the Description begins* (§0.5);
- *What is not proved about* $\mathbf T$ (§0.6);
- *Appendix: comparison with Lean.*

This chapter prepares the reader. No definition, rule or proof of a later chapter rests on this
chapter. The chapter uses words such as *number*, *statement*, *function* and *proof* in their
ordinary mathematical meaning. Chapter 1 gives these words an exact meaning for the text that
describes $\mathbf T.$ Chapters 2 to 4 say exactly what is written in $\mathbf T,$ and what is
proved there.

## 0.1 Theories

This section has three parts: *What a theory consists of* (§0.1.1), *Theories with axioms* (§0.1.2),
and *Theories of types* (§0.1.3).

### 0.1.1 What a theory consists of

A ***formal language*** has certain written signs, which are called its ***symbols***, and exact rules that say which finite lists of
these symbols belong to the language. Whether a list of symbols belongs to it depends only on how it is
written, and not on what it means.

A ***theory*** consists of two things:

- a formal language, in which the *statements of the theory* are written;
- ***rules of inference***. Each of them says that a statement of a certain form may be concluded
  from other statements of certain forms. Some rules need no other statements. With them, a proof
  can begin.

A ***proof in a theory*** is a finite list of statements of the theory. Each of them is concluded by
a rule from statements that stand before it. A statement is a ***theorem*** of the theory if it is
the last statement of a proof in the theory.

So whether a given list is a proof in a theory can be checked by comparing symbols. The check needs no
understanding of the statements, and a computer can do it. This is why the language and the rules of
a theory have to be given exactly.

### 0.1.2 Theories with axioms

The statements of many theories are called *formulas*. Formulas are built with symbols for "and",
"or", "if … then", "not", "for every" and "there is". The rules of inference of these theories are
of two kinds:

- *Rules of logic.* They say how formulas that contain the symbols for "and", "or" and so on are used
  and proved. Many theories have the same rules of logic.
- *Axioms.* These are formulas that may be written down in a proof without any other formulas before
  them. The axioms say what the theory assumes about its subject.

**Example.** Peano arithmetic is a theory about natural numbers. One of its axioms says that $0$ is
not of the form $n + 1.$ Zermelo–Fraenkel set theory is a theory about sets. One of its axioms says
that two sets with the same elements are equal. The two theories have the same rules of logic. They
differ in their axioms, and in the symbols for their subjects. For example, arithmetic has the symbol
$+,$ and set theory has the symbol $\in.$

### 0.1.3 Theories of types

$\mathbf T$ is a theory in the sense of §0.1.1, but it has neither rules of logic nor axioms in the
sense of §0.1.2. $\mathbf T$ speaks about ***types*** and their ***elements***. Its statements are
called *judgments* (Definition 3.2). Most of them say that something is an element of a certain
type, or that two elements of a type are equal. For example, there can be a type of the natural
numbers, whose elements are the numbers, and a type of the functions from numbers to numbers. A
theory whose statements say which things are elements of which types is called a ***type theory***.

The following table compares it with set theory:

| Question | Set theory | $\mathbf T$ |
|---|---|---|
| What are the statements of the theory called? | formulas | judgments |
| What does the theory speak about? | sets | types and their elements |
| What is its simplest kind of statement? | that $a$ is an element of the set $A$ | that $a$ is an element of the type $A$ |
| Can the statement that $a$ is an element of $A$ be a part of a longer statement, for example of one that says: if $a$ is an element of $A,$ then $a$ is an element of $B$? | Yes. Longer formulas are built from shorter ones with the symbols of logic. | No. $\mathbf T$ has no symbols that join judgments or negate them. |
| What has to be written down to say exactly which theory it is? | its language, the rules of logic, and the axioms about sets | its language and its rules of inference; there are no axioms |
| What is a function? | a set of a certain kind | an element of a type of functions; its values are calculated by the rules |
| Is logic part of the theory from the beginning? | Yes. The axioms about sets are written with the symbols of logic. | No. |

- *Negation.* Set theory has a formula that says that $a$ is an element of $A,$ and another one that
  says that $a$ is not an element of $A.$ $\mathbf T$ has a judgment that says that $a$ is an
  element of $A,$ but no judgment that says that $a$ is not an element of $A.$
- *Rules.* Set theory has few rules of inference. What set theory says about sets is in its axioms.
  What $\mathbf T$ says about types is in its rules. For example, the rules for functions say when
  there is a type of functions, how its elements are written, how a function is applied, and which
  value it then has. There are also a few rules that concern all types.

**Where the logic comes from.** If $\mathbf T$ has no formulas, it is not clear how it can express
and prove, for example, that every number has a certain property. The answer is the ***Curry–Howard
correspondence***, which is the main subject of this book:

| In logic | In $\mathbf T$ |
|---|---|
| a proposition | a type |
| a proof of the proposition | an element of this type |

**Example.** Let the propositions $P$ and $Q$ be understood as the types $A$ and $B.$ Then the
proposition "if $P,$ then $Q$" is understood as the type of the functions from $A$ to $B.$ An element
of this type is a function that takes each proof of $P$ to a proof of $Q.$

**Propositions and judgments.** Under the correspondence, a proposition is a type, and not a
judgment. If a proposition is understood as the type $A,$ then the judgment that $a$ is an element
of $A$ says that $a$ is a proof of the proposition. So the judgments remain the only statements of
$\mathbf T.$

A later chapter introduces the correspondence. Until then, $\mathbf T$ is a theory about types and
elements, and nothing more.

## 0.2 Object language and metalanguage

To describe a theory, we need a language in which we speak about it. So two languages are involved:

- The ***object language*** is the language that is spoken about. Here, this is the formal language
  of the theory.
- The ***metalanguage*** is the language in which we speak about it. Here, this is English with some
  mathematical notation.

**Example.** Consider a theory of arithmetic. Its formal language has, among others, the symbols $1,$
$2,$ $+$ and $=.$

- *A statement in the object language* is the formula $1 + 1 = 2.$ It is about numbers: it says that
  the sum of $1$ and $1$ is $2.$
- *Two statements in the metalanguage* are the English sentences "The formula $1 + 1 = 2$ consists of
  five symbols" and "The formula $1 + 1 = 2$ is a theorem of this theory". They are about the formula,
  and not about numbers.

**Equal and the same.** In the example, $1 + 1$ and $2$ are different lists of symbols: one has three
symbols, and the other has one. But they stand for the same number. These two facts are stated in
different languages:

- That $1 + 1$ and $2$ are *different lists of symbols* is said in the metalanguage.
- That the numbers they stand for are *equal* is said in the object language, by the formula
  $1 + 1 = 2.$

**Symbols and marks.** The signs of the object language are its *symbols* (§0.1.1). The signs of the metalanguage are called
***marks***. In the example, $+$ is a symbol of arithmetic. The metalanguage has marks too, because exact statements about a
theory are written with them. For example, $\curlywedge$ is a mark that is read "and" (§1.1.1.2). Symbols and marks can look
alike. If nothing else is said, *symbol* means a symbol of the theory $\mathbf T$ of this book.

**Metatheory.** To speak about a theory is one thing, and to prove something about it is another. To
prove something about a theory, we need to say what we take as *given*, that is, what we accept without a
definition or a proof, and how we reason. The
metalanguage together with these means of proof is called a ***metatheory*** of the theory that is
studied. A fact about a theory that is proved in a metatheory is called a ***metatheorem***. For
example, it is a metatheorem that every expression of $\mathbf T$ can be read in only one way (Lemma
2.2).

**"Object" and "meta" are roles.** The words do not name two kinds of theories. The same theory can
be studied in one place, and used to study others in another place. In this book, $\mathbf T$ has
both roles (§0.3.1).

## 0.3 The three levels of this book

This section has three parts: *The levels* (§0.3.1), *Why there is a level in the middle* (§0.3.2),
and *How a system is introduced* (§0.3.3).

### 0.3.1 The levels

| Level | What it is about | How something is proved there |
|---|---|---|
| 1. The ***Description*** | numbers, symbols and lists of symbols | in English, from what chapter 1 takes as *given* |
| 2. $\mathbf T$ | types and their elements | by the rules of $\mathbf T$ |
| 3. The ***systems studied in*** $\mathbf T$ | whatever the system is meant to speak about | by the rules of the system |

The Description is written with a capital D, to distinguish it from the ordinary word
"description".

On the third level are, for example, logics, other type systems, and set theory.

**How** $\mathbf T$ **and the systems are described.** $\mathbf T$ is described on the first level,
in English. The systems are described on the second level, in $\mathbf T.$ The following table says what the
statements, proofs and rules of $\mathbf T$ are in the Description, and what the statements, proofs
and rules of a system are in $\mathbf T$:

| Part of a theory | For $\mathbf T,$ expressed in the Description | For a system, expressed in $\mathbf T$ |
|---|---|---|
| A statement | is a judgment, which is a list of symbols. | is an element of a type, the type of the statements of the system. |
| A proof of a statement | is a list of judgments. Each of them is concluded by a rule from judgments before it, and the last one is the statement. | is an element of another type, the type of the proofs of this statement. There is one such type for each statement. |
| A rule | is a statement of the Description. It has the form: if judgments of certain forms are theorems of $\mathbf T,$ then a judgment of a certain form is a theorem of $\mathbf T.$ | is a function between types of proofs. Its arguments are proofs of the statements from which the rule concludes. Its value is a proof of the statement that is concluded. |

There is no level above the Description. Chapter 1 states in English what the Description takes as
given, and which rules of logic it uses.

**Example (two rules).** The first example is a rule of $\mathbf T,$ and shows how it is stated in the
Description. The second is a rule of a logic, and shows how it is expressed in $\mathbf T.$

- *A rule of* $\mathbf T$ *is a statement in the Description.* The rule for applying a function is this
  statement: for all expressions $f,$ $a,$ $A$ and $B,$ if $f : A \to B$ and $a : A$ are
  theorems of $\mathbf T,$ then $f\ a : B$ is a theorem of $\mathbf T.$ Here, $a : A$ is the judgment
  that $a$ is an element of the type $A,$ $A \to B$ is the type of the functions from $A$ to $B,$ and
  $f\ a$ is the value of $f$ for $a.$
- *A rule of a logic is a function in* $\mathbf T.$ Take the rule that $b$ may be concluded from
  $a \to b$ and $a,$ where $a \to b$ is read as: if $a,$ then $b.$ The formulas $a,$ $b$ and $a \to b$
  are elements of the type of the formulas of the logic. For all formulas $a$ and $b,$ this
  function has two arguments: an element of the type of the proofs of $a \to b,$ and an element of
  the type of the proofs of $a.$ Its value is an element of the type of the proofs of $b.$

**Comparison with the correspondence.** In §0.1.3, a proposition is itself understood as a type, and
the elements of this type are its proofs. For a statement of a system, there are two things: the
statement, which is an element of a type, and the type of the proofs of the statement.

**The two roles of** $\mathbf T.$ $\mathbf T$ is described on the first level, and describes the
systems on the third level:

- For the Description, $\mathbf T$ is the theory that is studied. The Description is its metatheory.
- For the systems on the third level, $\mathbf T$ is the metatheory. Facts about these systems are
  proved in $\mathbf T,$ and not in the Description.

**Example (one proof on three levels).** Take a logic, and let $a$ be one of its formulas. $a \to a$
is a formula too, and is read as: if $a,$ then $a.$ In this logic, a proof can begin with a
supposition. So each statement of the logic says which formula is proved, and from which
suppositions. Such a statement is called a *sequent* (§1.1.10.3). A formula is *proved* if there is a
proof whose last sequent says that the formula follows from the empty list of suppositions. The
following proof of $a \to a$ appears on all three levels:

1. In the logic, the proof is a list of two sequents:

   | Step | Sequent | Reason |
   |---|---|---|
   | 1 | $a$ from $a$ | A formula may be concluded from itself. |
   | 2 | $a \to a$ from the empty list | This follows from step 1. If $b$ is proved from $a,$ then $a \to b$ may be concluded without the supposition $a.$ |

2. In $\mathbf T,$ there is a type whose elements are the proofs of the formula $a \to a$ from the empty
   list. The proof of item 1 is written as an expression $d$ of $\mathbf T.$ A proof in $\mathbf T$
   shows that $d$ is an element of this type.
3. In the Description, we can check that the proof in $\mathbf T$ of item 2 follows the rules of
   $\mathbf T.$ For this check, $d$ is only a list of symbols, and the meaning of $d$ does not matter.
   The appendix to this chapter compares such a check with what Lean does.

**Inside and outside.** That something is proved *in* $\mathbf T$ means that there is a proof by the
rules of $\mathbf T.$ That something is proved *about* $\mathbf T,$ or *from the outside*, means
that it is proved in the Description. In chapters 1 to 3, all lemmas are proved in the Description.

### 0.3.2 Why there is a level in the middle

The logics and type systems of later chapters could also be studied directly in the Description,
since their formulas and proofs are lists of symbols too. There are two reasons for using
$\mathbf T$ instead:

- *More can be said in* $\mathbf T.$ In the Description, "for every" can only refer to numbers, symbols
  and lists, and not to properties or functions of numbers, symbols and lists. A language that is
  limited in this way is called ***first-order***. So a lemma about every property of numbers is not
  a single statement in the Description, but a pattern, with one lemma for each property (§1.2.6).
  In $\mathbf T,$ functions are elements of types. By the correspondence of §0.1.3, a property of
  numbers is understood as a function whose value for each number is a type. So properties, too, are
  elements of types, and one statement of $\mathbf T$ can speak about every property of numbers
  whose values are types in a given *universe* (§2.1).
- *Proofs in* $\mathbf T$ *can be checked with Lean.* $\mathbf T$ is meant to be a part of the theory
  of the proof assistant Lean. So Lean can check what later chapters prove in $\mathbf T.$

The Description remains necessary, because $\mathbf T$ has to be described before it can be used.
The Description is needed only to describe $\mathbf T,$ and to prove the facts about $\mathbf T$ on
which the use of $\mathbf T$ rests.

### 0.3.3 How a system is introduced

The word *definition* means different things on the first two levels:

| Definition | What it introduces | Where it is explained |
|---|---|---|
| a definition in the Description | a word, a notation, a function on numbers, symbols and lists, or a property of numbers, symbols and lists | §1.1.8, §1.1.9 and §1.5 |
| the definition of a name in $\mathbf T$ | a short name for a longer expression. The name can always be replaced by the expression. | §2.5 |
| the definition of a type in $\mathbf T$ | a type, by saying how its elements are formed | in chapter 4 |

A system on the third level is introduced by definitions of the last two kinds. One definition
introduces the type whose elements are the statements of the system. Another definition introduces
the types of the proofs, one for each statement. The rules of the system say how the elements of the
types of proofs are formed (§0.3.1).

**The system's axioms are not axioms of** $\mathbf T.$ The rules of $\mathbf T$ are introduced in
two stages, in chapters 3 and 4. After chapter 4, the rules do not change. If a system has
axioms, these axioms are part of the definition of the system. To define the system is not to assume
that its axioms are true. For example, when set theory is studied in $\mathbf T,$ then $\mathbf T$
can prove that a certain formula follows from the axioms of set theory. It does not follow that
$\mathbf T$ proves what this formula says.

## 0.4 Keeping the levels apart

This section has three parts: *Expressions and what they stand for* (§0.4.1), *Schematic letters and
variables* (§0.4.2), and *Words that are used on several levels* (§0.4.3).

### 0.4.1 Expressions and what they stand for

What $\mathbf T$ speaks about is written with strings of symbols, which are called *expressions*
(Definition 2.1). An expression ***stands for*** a type or an element of a type. What an expression
stands for helps the reader, but it is never a reason in a proof.

It would be tedious to write "the type for which the expression $A$ stands" every time. So we also
say "the type $A$". Whether the expression or the type is meant can be seen from what is said:

| Sentence | Speaks about |
|---|---|
| $A$ has eight symbols. | the expression |
| $A$ has no elements. | the type for which $A$ stands |

### 0.4.2 Schematic letters and variables

Two kinds of letters look alike, but belong to different levels:

- A ***schematic letter***, such as $a$ or $k,$ belongs to the Description. It stands for any
  number, any expression, or any other thing of a kind that the text names. It is not a symbol of
  $\mathbf T.$ Schematic letters are also known as *metavariables*. The table in §1.1.1.3 lists them.
- A *variable* of $\mathbf T$ (§2.2) is one of the symbols of $\mathbf T.$ It occurs in expressions,
  and stands for any element of a type.

A rule or a form that is written with schematic letters is a pattern. For each choice of what the
letters stand for, there is one particular case of it.

**Example.** For a logic, we may say: if $a$ and $b$ are formulas, then $(a \to b)$ is a formula.
Here, $a$ and $b$ are schematic letters, and the arrow and the parentheses are symbols of the logic.
Let $\mathsf p$ and $\mathsf q$ be two more symbols of the logic, each of which is a formula by
itself. If $a$ stands for the formula $\mathsf p,$ and $b$ for the formula
$(\mathsf q \to \mathsf p),$ then the particular case is:
$(\mathsf p \to (\mathsf q \to \mathsf p))$ is a formula.

### 0.4.3 Words that are used on several levels

The same words are used on different levels for things that are similar, but not the same. The text
says which level is meant, unless this is clear.

| Word | In the Description | In $\mathbf T$ |
|---|---|---|
| function | It consists of a function symbol and the equations that define it (§1.1.8). Its arguments and values are numbers, symbols and lists. A function is none of these. So it cannot be the argument or the value of a function, and no statement says something for every function. | It is an element of a type (§2.1). It can be the argument or the value of another function. |
| equal | Two objects, that is, numbers, symbols or lists, are equal if they are the same object. The statement that $p$ and $q$ are equal is written $p = q,$ and read: $p$ is $q$ (§1.1.7.7). That any two numbers, signs or tuples $X$ and $Y$ are the same is written $X \doteq Y$ (§1.1.1.1). | The judgment that $a$ and $b$ stand for equal elements of the type $A$ is written $a \equiv b : A$ (§3.1). Here, $: A$ belongs to both $a$ and $b.$ The judgment does not say that $a \equiv b$ is an element of $A.$ The expressions $a$ and $b$ can be different lists of symbols. |
| and, or, if … then, for every, for some | In exact statements, they are written $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\bigwedge$ and $\bigvee$ (§1.1.9). They form statements from statements. | They are ways to form types. Since propositions are understood as types (§0.1.3), a proposition that is formed with one of these words is a type that is formed from other types. For example, "if … then" forms the type of the functions from $A$ to $B$ from the types $A$ and $B.$ The types for the other words are explained in a later chapter. |
| number | It is taken as *given* (§1.1.1). | It is an element of a type of numbers, which is defined in chapter 4. |
| rule | The rules of logic are used to prove statements about lists of symbols (§1.1.10.4). | The rules of $\mathbf T$ are used to conclude which expressions stand for elements of which types (§3.2). |
| proof | It is a tuple of *sequents* (§1.1.10.3). A sequent consists of a statement and a tuple of other statements, the suppositions from which it is proved. Each sequent is added by a rule of logic (Definition 1.8). The text writes such a list in English (§1.2). | It is a list of judgments, called a *derivation*. Each judgment is concluded by a rule of $\mathbf T$ from judgments before it (Definition 3.3). |
| induction | It is taken as *given* for numbers and for tuples (§1.1.1.1). From this, it is proved for lists [C34]. | The type of the numbers has a rule of induction, which is one of the rules of $\mathbf T.$ The rule is used to prove that every number has a certain property. Other types, such as types of lists, have rules of induction of their own. These rules are introduced in later chapters, together with the types. |

**Systems on the third level.** Some of the words in the table have one more meaning in a system
that is studied in $\mathbf T.$ For example, a logic has its own rules and its own proofs (§0.3.1).

**Symbols that are used on several levels.** Symbols, too, can have different meanings on
different levels. For example, the arrow is used in $\mathbf T$ and in many logics:

- In $\mathbf T,$ $A \to B$ is the type of the functions from $A$ to $B.$
- In a logic, $a \to b$ is a formula, which is read as: if $a,$ then $b.$

The two arrows look the same, but they are different symbols with different meanings. The text says
which one is meant, unless this is clear.

## 0.5 Where the Description begins

This section has three parts: *Why something must be taken as given* (§0.5.1), *Why we begin with
symbols* (§0.5.2), and *What is taken as given* (§0.5.3).

### 0.5.1 Why something must be taken as given

A theory is described in some language, and with the help of some notions. If this language and
these notions are to be described exactly too, a further language and further notions are needed.
Such a chain of descriptions cannot go on forever. So every description of a theory begins with
something that is not itself described, but understood and used. The only question is what this is.

It does not help to begin with set theory. The formulas and proofs of set theory are lists of
written symbols. To say what the axioms of set theory are, we already need to know what a list of
symbols is. Later, copies of these formulas can be built from sets, inside set theory. But before set
theory can be used, its axioms must be stated, and for this we need the formulas as lists of symbols.

It does not help to begin with $\mathbf T$ either. The expressions and rules of $\mathbf T$ must be
given before anything can be proved in $\mathbf T.$ So $\mathbf T$ cannot be used to describe
$\mathbf T$ in the first place.

### 0.5.2 Why we begin with symbols

Lists of symbols are needed in any case, as §0.5.1 shows. Lists of symbols are also enough. To describe
$\mathbf T,$ and to check a proof in it, we have to do only the following:

- recognize symbols, and see whether two of them are the same;
- form tuples, that is, things in a fixed order, and compare them component by component;
- count;
- calculate step by step, following exact instructions.

A way of reasoning is called ***finitary*** if it speaks only of things that can be written down
completely, such as numbers and tuples, and never of an infinite collection as a finished whole. A
finitary statement can still be about every number. It then says something about any number that is
given, and does not speak about the collection of all numbers. The Description is finitary in this
sense: it does not speak about sets, neither finite nor infinite ones.

**Remark.** The word "finitary" is often used in a narrower sense, which goes back to Hilbert. In
the narrower sense, induction may be used only for certain statements. Tait has argued that finitary
reasoning in this sense goes no further than a theory called primitive recursive arithmetic. The
Description allows induction for more statements, namely also for statements that contain "for
every" and "for some". So the Description is not finitary in Tait's sense.

### 0.5.3 What is taken as given

Chapter 1 says exactly what the Description takes as *given*: a few simple statements about numbers, signs and tuples,
among them induction, and the rules of logic (§1.1.1). Everything else that the Description uses is defined or proved from
this. For example, a list is a special tuple, and it is proved that mappings can be defined by recursion (§1.1.4).

- *The Description is written in English, but it is exact.* The language of its exact statements consists of
  tuples. §1.1 describes it with the help of what is *given*, and lists the forms of its statements and
  the rules for its proofs. So the Description could itself be written as a theory in the sense of
  §0.1.1. But then this theory would have to be described too, and we would again need something
  that is taken as *given*. In this book, we do not study the Description, but use it.
- *The logic of the Description is intuitionistic.* The Description does not assume that every
  statement is true or not true (§1.1.1.2). No rule of $\mathbf T$ assumes this either.

## 0.6 What is not proved about $\mathbf T$

**The Description does not justify the rules.** The Description says what the rules of $\mathbf T$
are, and facts about how expressions and proofs are written can be proved in it. But the Description
does not prove that the rules are right, that is, that the rules agree with what the expressions are
meant to stand for. The explanations of the rules are only meant to make this plausible.

**Consistency.** A theory is ***consistent*** if no contradiction can be proved in it. $\mathbf T$
has no formulas, so consistency has to be explained in another way for $\mathbf T$: there is a type
that is meant to have no elements, and $\mathbf T$ is consistent if it cannot be proved that some
expression is an element of this type. Here, only judgments without declared variables count
(Definition 3.1). If a variable is declared as an element of this type, then the variable is an
element of the type by assumption, and this is no contradiction. §3.2.2 gives such a type, and names
a rule that looks harmless, but would destroy consistency.

We do not prove that $\mathbf T$ is consistent, and there is a reason to expect that the Description
cannot prove it:

1. With the types of chapter 4, among them a type of numbers, $\mathbf T$ is meant to contain
   everything that the Description uses. So it can be expected that whatever is proved in the
   Description can also be proved in $\mathbf T,$ after a translation.
2. If the Description proved that $\mathbf T$ is consistent, then $\mathbf T$ would prove its own
   consistency.
3. By Gödel's second incompleteness theorem, a consistent theory does not prove its own consistency if
   it contains enough arithmetic, and if it can be checked by a computer whether a given list is a
   proof in the theory. $\mathbf T$ is meant to be such a theory.

If this expectation is right, a proof that $\mathbf T$ is consistent needs stronger means than those
with which $\mathbf T$ is described. The need for stronger means is not a special weakness of
$\mathbf T.$ By the same argument, the Description cannot be expected to prove the consistency of
set theory either.

## Appendix: comparison with Lean

This appendix is for readers who know Lean, or want to use it. Nothing else in the book depends on
the appendix. It has four parts: *How Lean checks a proof*, *The Description and the checker*, *Can Lean
replace the Description?*, and *What it means that Lean accepts a proof*.

### How Lean checks a proof

Lean is a programming language and a proof assistant. It is based on a type theory, which we call
*Lean's theory* here. A definition or proof that is written in Lean is processed in two stages:

1. *Elaboration.* What the user writes is usually incomplete. For example, arguments that can be found
   from the context are left out. Elaboration translates the text into a complete expression of Lean's
   theory, which is called a *term*.
2. *Checking.* A small part of Lean, the ***kernel***, checks that the term follows the rules of Lean's
   theory. The kernel does not rely on elaboration being correct. If elaboration produces a wrong
   term, the kernel is meant to reject it.

Definitions by pattern matching and recursion are not part of Lean's theory. They are translated
before the kernel checks them.

### The Description and the checker

The kernel is the part of Lean that corresponds to the Description:

| Question | The Description | Lean's kernel |
|---|---|---|
| What does it fix? | which strings of symbols are expressions of $\mathbf T,$ and what the rules of $\mathbf T$ are | which terms belong to Lean's theory, and what the rules of this theory are |
| In which form does it fix this? | as definitions in English and in the notation of chapter 1 | as a program |
| What is checked? | a derivation, in which every step is written down and names its rule | a term and its type. The kernel itself finds the type of each part, and finds out by computation whether two types are equal. |
| Does the check use what an expression stands for? | no | no |
| Can facts about all expressions be proved, such as Lemma 2.2? | yes | no. The kernel checks one term at a time. |
| Why do we accept the result? | because we understand the definitions, and can repeat each step | because we trust the program |

Trust in the kernel can be supported in two ways. The kernel is small, so its program can be read.
And there are other programs that check the same terms. One of them is
*Lean4Lean*, which is itself written in Lean.

### Can Lean replace the Description?

There are four ways in which Lean could be used in place of the Description, or together with it:

- *Lean's notation for the expressions of* $\mathbf T.$ We could write `fun x : A => b` for
  $\lambda x : A.\ b.$ This would replace only the notation of chapter 2. The rules of $\mathbf T$ would
  still have to be described. Also, what is written in Lean is translated by elaboration, so it is
  often not the complete expression.
- *The Description, written in Lean.* The expressions and rules of $\mathbf T$ can be defined as types
  in Lean, and the lemmas of chapters 1 and 2 can be proved there. This is a good way to check the
  Description. But a reader of these definitions must already know what a definition in Lean means.
  So Lean has to be described first. This is the same difficulty as with set theory (§0.5.1).
  Lean's theory is also much stronger than the finitary means of the Description (§0.5.2).
- *A program that checks derivations of* $\mathbf T.$ The functions of chapters 1 and 2, such as
  substitution, can be carried out by a computer. So the Description says exactly what such a program
  has to do. The program can be written in Lean, or in any other programming language.
- *A description of Lean in place of the description of* $\mathbf T.$ A text in English could describe
  Lean: how its expressions are written, what they are meant to stand for, and which rules they
  follow. All later theories could then be defined and studied in Lean, and $\mathbf T$ would not be
  needed.

**The fourth way** is a real alternative to this book. Every proof in a later chapter would be written
in Lean, and checked by a computer. The basis would still be finitary in one respect: the kernel is a
program that calculates with finite expressions. What else is gained or lost depends on how much the
text says about Lean:

| Question | The text explains only the meaning | The text also gives the exact rules |
|---|---|---|
| How long is the text? | It can be short. Most of chapters 1 and 2 would not be needed, because Lean itself reads expressions, renames bound variables and carries out substitutions. | It is longer than the description of $\mathbf T,$ because Lean's theory contains more. |
| Where are the exact rules? | only in the program of the kernel. The reader has to trust the program from the first page. | in the text. The reader can compare what the kernel does with the rules. |
| Does the reader learn why the theory has these rules? | hardly. Lean shows that it rejects something, but often not why. | yes, if the text gives the reasons. But there are more rules to explain, and some of them are not needed for the subject of this book. |

By "why the theory has these rules", we mean questions such as these: Why is there a hierarchy of
universes, and not one type of all types? Why are contexts needed? Why must bound variables sometimes
be renamed? What does it mean that two expressions are equal by computation? Why are some definitions
of types not allowed?

In both cases, elaboration has to be explained too, because it does much without saying so. Otherwise,
it is hard to see what belongs to Lean's theory, and what is done by the program.

With the exact rules, the fourth way is close to the way of this book. The difference is that the
theory that is described is Lean's whole theory, and not the smaller theory $\mathbf T.$

**The way of this book.** $\mathbf T$ is described exactly, while it is still small enough to be
understood completely. From chapter 4 on, Lean checks the definitions and proofs in $\mathbf T.$ By then, the reader
knows what is checked, and why the rules are as they are.

**Books that use Lean from the beginning.** These books are published online, and can be read without
charge. They teach logic, mathematics or the use of Lean directly in Lean:

| Book | Subject |
|---|---|
| J. Avigad, L. de Moura, S. Kong and S. Ullrich, [*Theorem Proving in Lean 4*](https://lean-lang.org/theorem_proving_in_lean4/) | Lean's type theory, propositions as types, and proofs in Lean |
| J. Avigad, J. Hua, R. Y. Lewis and F. van Doorn, [*Logic and Proof*](https://leanprover-community.github.io/logic_and_proof/) | classical logic, with natural deduction, in ordinary notation and in Lean |
| H. Macbeth, [*The Mechanics of Proof*](https://hrmacbeth.github.io/math2001/) | how to write rigorous mathematical proofs, at the beginning of university studies |
| D. J. Velleman, [*How To Prove It with Lean*](https://djvelleman.github.io/HTPIwL/) | methods of proof. It accompanies the printed book *How To Prove It*, 3rd edition, Cambridge University Press, 2019, which does not use Lean. |
| J. Avigad and P. Massot, [*Mathematics in Lean*](https://leanprover-community.github.io/mathematics_in_lean/) | how to write mathematics in Lean, with its library Mathlib |

### What it means that Lean accepts a proof

From chapter 4 on, definitions and proofs in $\mathbf T$ are also written in Lean. That Lean accepts
them does not yet show that they are correct in $\mathbf T.$ Lean's theory contains more than
$\mathbf T$:

- It has a universe `Prop` for propositions. Any two proofs of the same proposition in `Prop` are
  equal by computation.
- It has quotient types, and it allows axioms.
- It has more equations. For example, every pair is equal by computation to the pair of its two
  parts.

So if Lean accepts a proof, this shows something about $\mathbf T$ only if the proof uses nothing that
$\mathbf T$ does not have. Whether axioms or `Prop` are used can be checked by a program. Whether one
of the additional equations is used is harder to see, because the kernel uses them without saying so.
The section "In Lean 4" of each of these chapters names the places where this matters.

## Sources

- Kurt Gödel, "Über formal unentscheidbare Sätze der Principia Mathematica und verwandter Systeme I",
  *Monatshefte für Mathematik und Physik* 38 (1931), 173–198. The second incompleteness theorem is
  Theorem XI there. It is used in §0.6.
- David Hilbert, "Über das Unendliche", *Mathematische Annalen* 95 (1926), 161–190. It is a source for
  the finitary point of view of §0.5.2.
- William W. Tait, "Finitism", *The Journal of Philosophy* 78 (1981), 524–546. It is the source of the
  remark in §0.5.2. Tait's claim, that finitary reasoning in Hilbert's sense goes exactly as far as
  primitive recursive arithmetic, is widely accepted, but not by everyone. It cannot be proved,
  because Hilbert did not define "finitary" exactly. Objections are in K.-G. Niebergall and M.
  Schirn, ["Finitism = PRA? On a thesis of W. W.
  Tait"](https://rml.tcs.uj.edu.pl/rml-39/schirn.pdf), *Reports on Mathematical Logic* 39 (2005), of
  which only a summary was read.
- *The Lean Language Reference*, sections [Elaboration and
  Compilation](https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/) and [The
  Type System](https://lean-lang.org/doc/reference/latest/The-Type-System/), read on 2026-12-26. It
  is the source for what the appendix says about elaboration, the kernel and Lean's theory.
- [*Type Checking in Lean 4*](https://ammkrn.github.io/type_checking_in_lean4/), an online book, read
  in part on 2026-12-26. It is not an official document. It is the source for how the kernel finds
  types.
- Mario Carneiro, [*Lean4Lean: Verifying a Typechecker for Lean, in
  Lean*](https://arxiv.org/abs/2403.14064). Only the abstract and a summary were read.
- For the books in the table of the appendix, only the title pages, introductions, tables of contents
  or summaries were read, on 2026-12-26.