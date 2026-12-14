# Chapter 1. Metatheory and inductive definitions

## 1.1 What this chapter is for

Every later chapter defines a formal system (a logic or a type system) and then
proves theorems *about* it. This raises two questions that are usually left
unanswered:

1. In what language are those theorems stated, and from what principles are
   they proved?
2. What kind of thing is a formula, a term, a type or a derivation?

This chapter answers both questions once, so that the rest of the text never
has to fall back on "it is well known that". It fixes the objects we reason
about and the statements we make about them (§1.3), and the principles we reason with
(§1.4). It then develops three
tools that every later proof uses: definition by structural recursion (§1.5),
proof by structural induction (§1.6), and judgments, rules and derivations with
their induction principle (§1.7–§1.9).

Nothing in this chapter is specific to the Curry–Howard correspondence. All of
it is used throughout.

## 1.2 Object language and metalanguage

**The distinction.** An ***object language*** is a formal language under study.
Its expressions (formulas, terms, types) are the objects we study. The
***metalanguage*** is the language in which we study them. In this text the
metalanguage is English supplemented by mathematical notation, and it is
restricted as described in §1.3 and §1.4.

Consider the sentence "the formula $p_0 \to p_0$ is derivable". The string
$p_0 \to p_0$ belongs to the object language. The sentence as a whole, which
asserts something about that formula, belongs to the metalanguage. Here the
object language is *mentioned*: it is talked about, not used to make an
assertion.

**Metavariables.** Letters such as $A,$ $B,$ $C$ (ranging over formulas), $m,$ $n,$
$k$ (ranging over natural numbers) and $\Gamma,$ $\Delta$ (ranging over contexts)
are ***metavariables***. They belong to the metalanguage and stand for arbitrary
objects of the stated kind. They are never symbols of an object language. Definition
1.2 makes this exact. So "*for every* formula $A,$ $A \to A$ is derivable" is a
single metalanguage statement about infinitely many object-language formulas.

**Connectives and quantifiers at two levels.** Object languages in this text have
their own connectives: $\to,$ and later $\wedge,$ $\vee,$ $\top,$ $\bot$ and $\neg,$
and their own quantifiers, $\forall$ and $\exists.$ Negation is not a primitive
connective: Chapter 2 defines $\neg A$ as an abbreviation for $A \to \bot.$ To keep
the two levels apart, metalanguage reasoning uses words (*and*, *or*, *if … then*,
*not*, *for all*, *there exists*) or the symbols $\Rightarrow$ (*if … then*) and
$\Leftrightarrow$ (*if and only if*). Metalanguage *not* is likewise defined rather
than primitive (Definition 1.4). The object-level $\to$ never stands for the
metalanguage *if … then*, and the object-level $\neg$ never stands for the
metalanguage *not*.

**Identity.** For objects $t$ and $u,$ $t \equiv u$ means that $t$ and $u$ are
*the same object*: the same string of symbols (§1.3). We write $t \not\equiv u$
for "*not* $t \equiv u$". The symbol $:=$ marks a definition: its
left side is a new name, or a new defining clause, and its right side is what
it stands for.

**Where the regress stops.** One could try to make the metalanguage itself
formal, by presenting it as a formal theory such as Heyting arithmetic (§1.4).
That theory would then be an object language, and the theorems *about* it
would need a meta-metalanguage. The regress must stop somewhere, and it cannot
stop at a formal language, because every formal language is described in some
other language.

This text stops at an **informal but precisely delimited** metalanguage. It is
informal in that it is not itself presented as a formal system. It is
precisely delimited in four respects:

- (a) **Its objects** are exactly strings of symbols and, among them, the
  expressions given by inductive definitions (§1.3). Inductive definitions
  themselves are not objects, so a theorem about all of them is a schema, in the
  sense explained in §1.4. What can be said about the objects is exactly what can be
  expressed by the statements of Definition 1.4.
- (b) **Its reasoning principles** are exactly the following. The terms used here are
  defined in the sections indicated. The list is a summary to come back to.
  - S1–S5 of §1.3, which concern strings, and S6, which says that every string has a
    length. S6 is stated later in §1.3, after Definition 1.10, because it needs the
    natural numbers;
  - three principles that come with each inductive definition. An inductive
    definition introduces new symbols: *class symbols*, which name kinds of
    expressions, such as $\mathbb N,$ and *constructor symbols*, from which the
    expressions are built, such as $\mathsf 0$ and $\mathsf S.$ The principles are:
    - *new symbols*: the symbols it introduces differ from each other and from those
      of all earlier inductive definitions (Definition 1.6);
    - *formation*: how the expressions of each class are formed (Definition 1.7);
    - *exhaustion*: every expression is formed in that way (F1 in §1.3);
  - logic (P1), the definition of functions by recursion (P2), and induction on the
    natural numbers (P3), all in §1.4.

  All other induction principles are derived from these: string induction and
  structural induction in §1.4, and rule induction in §1.8.
- (c) **Its notions** are the primitive ones of (a) and (b) together with
  notions explicitly defined in this text.
- (d) **Departures from (b)** are flagged where they occur, with the marker
  **(classical)** for any classical step and a strength note for any step
  needing more than (b).

A proof in this text is correct if it uses nothing outside (a)–(c) without the
flag of (d). That criterion is what replaces the background set theory of a
conventional text.

## 1.3 Strings, statements and expressions

**Why not sets.** A conventional text would say "let $\mathit{Form}$ be the
least set of strings closed under the following clauses" and rely on
Zermelo–Fraenkel set theory with choice (ZFC) for the existence of that set.
That would place a powerful formal theory in the background of a work whose
purpose is to build formal systems from nothing, and the theory's own
consistency is not provable by elementary means. We do without it. We keep
the strings and drop the sets.

There is one basic notion, *string of symbols* (Definition 1.1), and two kinds of
symbols. Strings of *class symbols* serve as signatures (Definition 1.5). Strings
of *constructor symbols* serve as expressions (Definition 1.7). An inductive
definition (Definition 1.6) introduces finitely many symbols of each kind, and
links the two kinds by giving each constructor symbol a signature.

### Symbols and strings

**Definition 1.1 (symbols and strings).** A ***symbol*** is a mark that can be
recognized and told apart from every other symbol. A ***string*** is a finite
sequence of symbols written one after another. The ***empty string***, which has no
symbols, is written $\varepsilon.$ The ***concatenation*** of strings $v$ and $w,$
written $v\ w,$ is $v$ followed by $w.$ A single symbol also counts as a string.

Symbols and strings are the primitive notions of the metatheory: Definition 1.1
explains them but does not reduce them to anything simpler.

### The language of the metatheory

Everything that we assume or prove is a statement about strings. Before we state the
first assumptions, we say exactly what a statement is. This takes three steps:
variables; metaterms, which refer to strings; and statements, which say something
about the strings referred to.

**Definition 1.2 (variables).** A ***variable*** is a mark that is not a symbol, and
that can be recognized and told apart from every symbol and from every other variable.
There are as many variables as we need. A variable stands for an arbitrary string.

These are the metavariables of §1.2. We call them simply *variables* when no confusion
with the variables of an object language is possible. In this text they are letters,
such as $v,$ $n,$ $A$ and $\Gamma,$ possibly with subscripts or primes.

Symbols and variables are both marks, but they have different roles. Strings are made
of symbols, so symbols are among the things that we talk *about*. Variables are what we
write in order to talk about strings, and they never occur in a string.

**Definition 1.3 (metaterms).** The ***metaterms*** are formed by these rules:

1. Every variable, every symbol and $\varepsilon$ is a metaterm.
2. If $t$ and $u$ are metaterms, then so is $t\ u.$
3. If $f$ is the name of a function with $n$ arguments, and $t_1, \dots, t_n$ are
   metaterms, then so is $f(t_1, \dots, t_n).$

Nothing else is a metaterm. In short, with $x$ for a variable and $a$ for a symbol:

$$t ::= x \mid a \mid \varepsilon \mid t\ t \mid f(t, \dots, t).$$

Brackets show how a metaterm is built, where this would otherwise be unclear. The
functions are the length of a string, introduced by S6 below, and those that are
defined by P2 in §1.4. Other notation that we introduce, such as $m + n$ for a function
with two arguments, abbreviates a metaterm.

A metaterm refers to a string. If a string is given as the value of each variable in
it, then the metaterm has a string as its ***value***:

- the value of a symbol or of $\varepsilon$ is that symbol or $\varepsilon$ itself;
- the value of $t\ u$ is the value of $t$ followed by the value of $u;$
- the value of $f(t_1, \dots, t_n)$ is the result of applying the function $f$ to the
  values of $t_1, \dots, t_n.$

For example, $\mathsf S\ (m + n)$ is a metaterm, where $m$ and $n$ are variables and
$\mathsf S$ is a symbol. It is not itself a string. But if $m$ has the value
$\mathsf S\ \mathsf 0$ and $n$ has the value $\mathsf 0,$ then its value is the string
$\mathsf S\ \mathsf S\ \mathsf 0.$

**Definition 1.4 (statements).** The ***statements*** are formed by these rules:

1. If $t$ and $u$ are metaterms, then the following are statements, called ***atomic
   statements***:
   - the *identity* $t \equiv u,$ which says that the values of $t$ and $u$ are the
     same string;
   - the *membership statements*, which say that $t$ is a symbol or, for a class $s,$
     that $t$ is of class $s.$ Classes are explained in Definition 1.8.
2. ***Absurdity*** is a statement. It stands for a contradiction: by P1 in §1.4, every
   statement follows from it.
3. If $\varphi$ and $\psi$ are statements, then the following are statements:
   - $\varphi$ *and* $\psi;$
   - $\varphi$ *or* $\psi;$
   - *if* $\varphi,$ *then* $\psi,$ also written $\varphi \Rightarrow \psi.$

   The words *and*, *or* and *if … then* are the ***connectives***.
4. If $\varphi$ is a statement and $x$ is a variable, then the following are statements:
   - *for all* strings $x,$ $\varphi;$
   - *there exists* a string $x$ *such that* $\varphi.$

   The words *for all* and *there exists … such that* are the ***quantifiers***. They
   ***bind*** the variable $x$ in $\varphi.$

Nothing else is a statement. Three abbreviations are used throughout:

- *not* $\varphi$ means: *if* $\varphi,$ *then absurdity*;
- $t \not\equiv u$ means: *not* $t \equiv u;$
- *for every* and *every* mean *for all*.

**The language grows.** Symbols, classes and functions are introduced step by step in
the rest of the text. At each point, the metaterms and statements are those that can be
formed with the symbols, classes and functions introduced so far.

**Why these are not inductive definitions.** The rules above are of the same kind as
those that inductive definitions will use for expressions. But they are not inductive
definitions in the sense of Definition 1.6, for two reasons. First, that would be
circular: with each inductive definition we assume certain statements, and to
understand these we must already know what a statement is. Second, metaterms and
statements would then be strings, and so among the things that we talk about. They are
what we talk *with*. So Definitions 1.2–1.4 are given directly in English. This is
the place where the regress described in §1.2 stops.

**Italics in statements.** The text often shows a statement, by displaying it, by
quoting it, or by giving it as the meaning of a name such as $\varphi.$ The connectives,
the quantifiers, *not* and *absurdity* are then in italics, so that the structure of the
statement can be seen. In all other sentences they are not marked. There, a word such as
"and" may also merely join the steps of an argument.

**Quantifiers over a class.** Most statements in this text are about the objects
of one class. They use two abbreviations:

- "*for all* $x$ of class $s,$ $\varphi$" means "*for all* strings $x,$ *if* $x$ is
  of class $s,$ *then* $\varphi$";
- "*there exists* $x$ of class $s$ *such that* $\varphi$" means "*there exists* a
  string $x$ *such that* $x$ is of class $s$ *and* $\varphi$".

When the context makes the class clear, we leave it out.

**Predicates.** A ***predicate*** $\varphi(x_1, \dots, x_n)$ is a statement in which the
variables $x_1, \dots, x_n$ may occur. A predicate may be given a name, but the name is
only an abbreviation. For example, once the natural numbers are defined, we could say
that a natural number $n$ *is a successor* if there exists $m$ of class $\mathbb N$ such
that $n \equiv \mathsf S\ m.$ Then "4 is a successor" is merely a shorter way of writing
"*there exists* $m$ of class $\mathbb N$ *such that* $4 \equiv \mathsf S\ m$". A name
may be used only after it has been defined, so it cannot occur in its own definition.
Hence every statement in this text can be written out in full, by replacing names by
their definitions, until it is formed by the rules of Definition 1.4 alone.

**What cannot be said.** There are no variables for classes, constructors, functions,
statements or inductive definitions, so no statement quantifies over them. Letters such
as $s,$ $f,$ $t$ and $\varphi$ in Definitions 1.3 and 1.4 are not variables of the
metalanguage. They are placeholders, which we use to describe many metaterms, statements or definitions at
once. "Schematic definitions and theorems" in §1.4 explains what we mean when a theorem
is said to hold for all of them.

### What we assume about strings

What we assume about symbols and strings in general is exactly S1–S5 below, and S6,
which follows later. They are statements in the sense of Definition 1.4, in slightly
freer wording. For example, S2 written out in full is "*for all* strings $a,$ $b,$ $v$
and $w,$ *if* $a$ is a symbol *and* $b$ is a symbol *and* $a\ v \equiv b\ w,$ *then*
$a \equiv b$ *and* $v \equiv w$".

- **(S1)** Concatenation is associative, and
  $\varepsilon\ w \equiv w \equiv w\ \varepsilon.$
- **(S2)** If $a$ and $b$ are symbols and $a\ v \equiv b\ w,$ then $a$ and $b$
  are the same symbol and $v \equiv w.$
- **(S3)** If $a$ is a symbol, then $a\ v \not\equiv \varepsilon.$
- **(S4)** Any two symbols $a$ and $b$ are either the same or different:
  $a \equiv b$ or $a \not\equiv b.$ The same then holds for any two strings, as §1.4
  shows.
- **(S5)** Every string is either $\varepsilon$ or of the form $a\ v,$ where $a$ is
  a symbol and $v$ is a string.

The last assumption, S6, says that every string has a length. It needs the natural
numbers, so it is stated after Definition 1.10, under "Strings are finite".

By S1, a concatenation of several strings can be written without brackets. By
S3, only one of the two cases of S5 applies to a given string, and by S2, $a$ and
$v$ are determined. So a nonempty string splits in exactly one way into its first
symbol and the rest.

### An example: numerals

Usually only some of the strings built from given symbols are of interest, and we
need a way to say which. Take the two symbols $\mathsf 0$ and $\mathsf S,$ and call
a string a ***numeral*** if it can be formed by these two rules:

- $\mathsf 0$ is a numeral.
- If $n$ is a numeral, then $\mathsf S\ n$ is a numeral.

So $\mathsf 0,$ $\mathsf S\ \mathsf 0$ and
$\mathsf S\ \mathsf S\ \mathsf 0$ are numerals, but $\mathsf S$ and
$\mathsf 0\ \mathsf S$ are not. Three pieces of information fix these rules:

1. a symbol naming the kind of string being described; let it be
   $\mathbb N,$ for "numeral";
2. the symbols that can start such a string ($\mathsf 0$ and $\mathsf S$);
3. for each of those symbols, what kind of string results (a numeral, in both
   cases) and what must follow the symbol (nothing after $\mathsf 0,$ one
   numeral after $\mathsf S$).

Item 3 can itself be written as a string, built from the one symbol $\mathbb N.$
Write the kind of the result first, and then the kinds of whatever must follow. For
$\mathsf 0$ this gives the string $\mathbb N,$ and for $\mathsf S$ it gives the
string $\mathbb N\ \mathbb N.$ Such strings are called signatures.

### Signatures

**Definition 1.5 (signatures).** Some symbols are used as ***class symbols***. Each
class symbol names a kind of expression, called a *class* (Definition 1.8). A
***signature*** is any nonempty string of class symbols. Its first symbol is called
the ***result class***, and the symbols after the first, in order, are called the
***argument classes***. The ***arity*** of a signature is the number of its argument
classes, which may be zero.

So a signature is a string $s\ s_1 \cdots s_k$ of class symbols. We display it in
the customary way, as

$$s_1 \times \dots \times s_k \to s,$$

or as just $s$ when there are no argument classes. The marks $\times$ and $\to$
belong to this display only. They are not symbols of the signature, and they do
not presuppose products, functions or sets.

Definition 1.5 needs no rules for generating signatures: every nonempty string of
class symbols is one. Because a nonempty string has exactly one first symbol, a
signature determines its result class and its argument classes.

### Inductive definitions

**Definition 1.6 (inductive definition).** An ***inductive definition*** consists of

1. finitely many new class symbols, the ***classes being defined***;
2. finitely many new ***constructor symbols***, or ***constructors*** for short; and
3. for each constructor, one signature, whose class symbols have all been
   introduced in this or earlier inductive definitions. Its result class must be
   one of the classes being defined.

Here *new* means that the symbol is not a class symbol or a constructor symbol
of any earlier inductive definition. The class symbols and the constructor
symbols of one definition must also be different from each other. So every
constructor belongs to exactly one inductive definition and has exactly one
signature.

The ***new symbols*** principle states this as an assumption about strings. For each
class symbol and constructor symbol $c$ that an inductive definition introduces, we
assume that $c$ is a symbol, and that $c \not\equiv d$ for every other class symbol or
constructor symbol $d$ introduced so far.

We write $c : s_1 \times \dots \times s_k \to s$ to say that the constructor $c$
is given the signature displayed on the right. The ***arity*** of $c$ is the arity of
its signature. A ***constant*** is a constructor of arity $0.$

*Example.* The inductive definition of numerals has the class symbol $\mathbb N$ and
the constructor symbols $\mathsf 0$ and $\mathsf S,$ with these signatures:

| Constructor | Signature, as a string | Displayed as |
|---|---|---|
| $\mathsf 0$ | $\mathbb N$ | $\mathsf 0 : \mathbb N$ |
| $\mathsf S$ | $\mathbb N\ \mathbb N$ | $\mathsf S : \mathbb N \to \mathbb N$ |

The first says that $\mathsf 0$ results in a numeral and is followed by nothing,
so $\mathsf 0$ is a constant. The second says that $\mathsf S$ results in a
numeral and must be followed by one numeral.

**Why finitely many constructors.** By Definition 1.6, an inductive definition has
only finitely many constructors. This keeps definitions and proofs finite:
structural recursion (P2) needs one clause per constructor, and structural
induction (§1.4) one case per constructor. It also avoids a circularity. An
infinite collection of constructors would have to be specified by some indexing,
normally by the natural numbers, but here the natural numbers are themselves
strings built from constructors.

Little is lost, because an infinite family of symbols can be *encoded* by one
constructor with a numeral as argument. Definition 1.11 obtains infinitely many
atoms $p_0, p_1, p_2, \dots$ in this way: officially, $p_2$ is not a symbol but
the string $p\ \mathsf S\ \mathsf S\ \mathsf 0.$ What cannot be obtained is an
uncountable family, such as one constant for each real number. This text has no
use for one. The restriction applies to each inductive definition separately:
later definitions may always introduce new symbols.

### Expressions

Signatures are strings of class symbols. Expressions are strings of constructor
symbols. Unlike signatures, not every such string is acceptable: the signatures
determine which ones are.

**Definition 1.7 (expressions).** Let an inductive definition be given. Its
***expressions*** are the strings of constructor symbols that can be formed by
finitely many applications of the following ***formation rule***:

> If $c : s_1 \times \dots \times s_k \to s$ is a constructor, and
> $t_1, \dots, t_k$ are already-formed expressions of classes
> $s_1, \dots, s_k$ respectively, then the string $c\ t_1 \cdots t_k$ is an
> expression of class $s.$

When $s_i$ is a class from an earlier inductive definition, its expressions are
those of that earlier definition. So an expression may contain constructors of
earlier definitions as well as those of the present one.

Like Definition 1.1, this is an explanation. What we assume about the expressions of
a class is exactly the formation rule and F1 below.

Forming an expression starts with constants, or with constructors whose
arguments all come from earlier classes, because these need no previously formed
expressions of the classes being defined. For example,
$\mathsf S\ \mathsf S\ \mathsf 0$ is formed in three steps: $\mathsf 0,$
then $\mathsf S\ \mathsf 0,$ then $\mathsf S\ \mathsf S\ \mathsf 0.$

**Definition 1.8 (syntactic classes).** Let $s$ be a class symbol. The expressions
of class $s$ form a ***syntactic class***, or ***class*** for short, which is
named by $s.$ An expression $t$ of class $s$ is also called an
***object of class*** $s.$

The word "form" does not assume that the expressions of class $s$ have been
collected into a completed whole. To say that $t$ belongs to the class $s$ means
only that $t$ is an expression of class $s,$ in the sense of Definition 1.7.

**Classes are closed.** The inductive definition that introduces a class gives
all of its constructors, once and for all. No later definition can add one,
because by Definition 1.6 the result class of a constructor must be one of the
classes being defined, and those are new. Later definitions may still *use* the
class, as an argument class of their own constructors. This matters for the
principles of §1.4: a function defined by one clause per constructor, or a proof
with one case per constructor, would become incomplete if a constructor were
added afterwards.

When we say that a later definition ***extends*** a class $s,$ we mean that it
defines a new class $s'$ with two kinds of constructors. First, for each
constructor $c$ of $s$ there is a *counterpart* $c',$ whose signature is that of
$c$ with $s'$ in place of $s.$ Second, there are some further constructors. An
expression of class $s$ is not an expression of class $s',$ but it can be
translated into one, by replacing each constructor of $s$ in it by its
counterpart. Functions defined on $s$ and theorems proved about $s$ do not carry
over by themselves: the clauses or cases for the further constructors have to be
supplied.

Often the new class simply takes the place of the old one, which is not used
again. We then drop the primes and keep the old names and notation for the new
class, and we take the definitions that mention the old class to be made again
for the new one.

**Notation for expressions.** We usually write $c(t_1, \dots, t_k)$ for the string
$c\ t_1 \cdots t_k.$ The parentheses and commas are notation for the reader. They are
not symbols of the string.

### Free generation

Expressions have the following three properties, together called ***free
generation***.

- **(F1) Exhaustion.** Every expression of class $s$ is $c(t_1,\dots,t_k)$ for
  some constructor $c$ with result class $s$ and some expressions
  $t_1,\dots,t_k$ of the argument classes of $c.$
- **(F2) Distinctness.** If $c$ and $d$ are different constructors, then
  $c(t_1,\dots,t_k) \not\equiv d(u_1,\dots,u_l).$
- **(F3) Injectivity.** If $c(t_1,\dots,t_k) \equiv c(u_1,\dots,u_k),$ where
  $t_i$ and $u_i$ are expressions of the $i$-th argument class of $c,$ then
  $t_i \equiv u_i$ for each $i.$

F1 is assumed with each inductive definition. It says that every expression is formed
by a last application of the formation rule, which gives $c$ and $t_1, \dots, t_k.$

F2 and F3 are not further assumptions. F2 is immediate from S2: the two strings begin
with different symbols. F3 needs a proof. If the two strings are identical, their
symbols match one by one, but it remains to be shown that $t_1$ ends at the same place
as $u_1,$ and so on. §1.4 proves this (Theorem 1.15). The proof does not use
Definition 1.9 below, which depends on F3.

**Every expression has exactly one class.** By F1, the class of an expression is the
result class of its first symbol. By S2 a string has only one first symbol, and that
symbol has only one signature, so the class can be read off the expression itself.

By F1, every expression has the form $c(t_1, \dots, t_k).$ By F2 and F3, the string
determines $c$ and $t_1, \dots, t_k.$ So the following definition makes sense.

**Definition 1.9 (parts of an expression).** The ***root*** of an expression
$c(t_1, \dots, t_k)$ is $c,$ its leftmost symbol. Its ***immediate subexpressions***
are $t_1, \dots, t_k.$

**Why fixed arities matter.** F3 says that a string without any brackets
determines where each argument ends. This depends on every constructor having
one fixed arity. Suppose $a$ were a constant and a symbol $f$ could take either
one or two arguments. Then the string $f\ f\ a\ a$ could be read both as
$f(f(a), a)$ and as $f(f(a, a)).$

**Parsing.** The root and the immediate subexpressions of an expression can be
found mechanically. The root is the first symbol, and its arity $k$ says how many
subexpressions follow it. To find where a subexpression ends, read symbols from left
to right, keeping a counter of how many expressions are still needed:

1. Start the counter at 1.
2. For each symbol read, subtract 1 from the counter and then add the arity of
   the symbol.
3. When the counter reaches 0, the subexpression is complete.

Do this $k$ times, each time starting where the previous subexpression ended.

For example, let $a$ be a constant, $f$ a constructor of arity 1 and $g$ a
constructor of arity 2, all for a single class, and take the expression
$g\ g\ a\ f\ a\ a.$ Its root is $g,$ so there are two subexpressions to find.
Reading on from the second symbol gives:

| Symbol read | $g$ | $a$ | $f$ | $a$ |
|---|---|---|---|---|
| Counter afterwards | 2 | 1 | 1 | 0 |

So the first subexpression is $g\ a\ f\ a.$ Starting again, the remaining symbol
$a$ takes the counter from 1 to 0 at once, so the second subexpression is $a.$
The expression is therefore $g(g(a, f(a)), a).$

This method assumes that the string is known to be an expression. To test
whether an arbitrary string of constructor symbols is one, two further checks
are needed:

- Each subexpression must be of the right class. If the signature of a
  constructor $c$ has the argument classes $s_1, \dots, s_k,$ then the root of
  the $i$-th subexpression after $c$ must be a constructor whose result class is
  $s_i.$ This is checked for every occurrence of a constructor in the string.
  Constants are included, since they are constructors of arity 0: as the root of
  a subexpression, a constant must have the required result class, but it has no
  subexpressions of its own to check.
- The string must end exactly where the last subexpression of its root ends, with
  no symbols missing or left over.

Nothing in the rest of the text depends on this method. §1.6 proves that the
counter stops in the right place, as an example of recursion on strings.

### Trees and notation

**Expressions as trees.** By F1–F3, an expression determines its root and its
immediate subexpressions, which determine theirs in turn. So an expression can
be pictured as a finite tree, with each constructor drawn above its arguments.
When we call an expression, and in particular a derivation (§1.7), a ***tree***, we
mean this picture. Trees are not a second kind of object.

**Grammars.** We usually write an inductive definition as a BNF grammar. For
example, the definition of $\mathbb N$ is written

$$n ::= \mathsf 0 \mid \mathsf S\ n.$$

The letter $n$ on the left is a metavariable for expressions of the class being
defined. Each alternative on the right is one constructor, and the
metavariables in it show its argument classes. So this grammar has the two
constructors $\mathsf 0 : \mathbb N$ and
$\mathsf S : \mathbb N \to \mathbb N.$

**Readable notation.** Grammars and later formulas use infix symbols, subscripts
and parentheses, because long strings in prefix form are hard to read. All of
this is notation for the official strings of Definition 1.7, and the conventions
on parentheses say which string is meant.

### The natural numbers

**Definition 1.10 (natural numbers).** The class $\mathbb N$ of ***natural
numbers*** is given by

$$n ::= \mathsf 0 \mid \mathsf S\ n,$$

that is, by a constant $\mathsf 0 : \mathbb N$ and a constructor
$\mathsf S : \mathbb N \to \mathbb N$ (***successor***). These are the numerals of
the example above, now given their official name. We use the usual digits as
abbreviations: $1 := \mathsf S\ \mathsf 0,$ $2 := \mathsf S\ (\mathsf S\ \mathsf 0),$
$3 := \mathsf S\ 2,$ $4 := \mathsf S\ 3,$ and so on.

Note what Definition 1.10 does and does not say. It does not assert that a
completed infinite collection of natural numbers exists. It says what a
natural number is (an expression built from $\mathsf 0$ and $\mathsf S$), and it
licenses statements of the form "for every natural number $n,$ …" to be
proved by the principles of §1.4.

### Strings are finite

Definition 1.1 says that a string is a finite sequence of symbols. Now that we have the
natural numbers, we can state this as an assumption that proofs can use:

- **(S6)** Every string $v$ has a ***length*** $|v|$ of class $\mathbb N,$ such that
  $|\varepsilon| \equiv \mathsf 0,$ and $|a\ v| \equiv \mathsf S\ |v|$ for every
  symbol $a.$

In §1.4, S6 is used to derive string induction, and from it structural induction.

### Further running examples

**Definition 1.11 (implicational formulas).** The class $\mathit{Form}$ of
***implicational formulas*** is given by

$$A ::= p_n \mid A \to A \qquad (n \in \mathbb N).$$

There are two constructors. The first, $p : \mathbb N \to \mathit{Form},$
makes the ***atom*** $p_n$ from a natural number $n;$ this is how a class can have
infinitely many atoms with only finitely many constructors. The second,
$\to : \mathit{Form} \times \mathit{Form} \to \mathit{Form},$ makes the
***implication*** $A \to B$ from formulas $A$ and $B.$ Here the note $n \in \mathbb N$
says only that $n$ is an object of class $\mathbb N;$ it does not refer to
set membership. Implication associates to the right, so $A \to B \to C$ is
notation for $A \to (B \to C),$ and outermost parentheses are omitted.

Officially, $p_n$ is the string $p\ n$ and $A \to B$ is the string
${\to}\ A\ B.$ For example, $(p_0 \to p_1) \to p_0$ is the string

$${\to}\ {\to}\ p\ \mathsf 0\ p\ \mathsf S\ \mathsf 0\ p\ \mathsf 0,$$

whereas $p_0 \to (p_1 \to p_0)$ is the different string

$${\to}\ p\ \mathsf 0\ {\to}\ p\ \mathsf S\ \mathsf 0\ p\ \mathsf 0.$$

Chapter 2 extends $\mathit{Form}$ with further connectives, in the sense
explained after Definition 1.8: it defines a new class, which takes the place of
this one and keeps its name. Here
$\mathit{Form}$ serves as a running example.

**Definition 1.12 (contexts).** The class $\mathit{Ctx}$ of ***contexts*** is given
by

$$\Gamma ::= \cdot \mid \Gamma, A \qquad (A \in \mathit{Form}).$$

The constant $\cdot$ is the ***empty context***. The constructor
$(-,-) : \mathit{Ctx} \times \mathit{Form} \to \mathit{Ctx}$ extends a context
on the right by a formula. A context is thus a finite list of formulas, built
from the right end. We write $\cdot, A, B$ for $(\cdot, A), B,$ and we omit the
leading $\cdot$ when the context is nonempty, writing $A, B.$

## 1.4 The reasoning principles

Besides S1–S6 and the three principles that come with each inductive definition
(§1.2(b)), the metalanguage assumes exactly three things: logic (P1), definition of
functions by recursion (P2), and induction on the natural numbers (P3). Everything
else is derived from these assumptions.

### P1. Intuitionistic first-order logic with identity

Definition 1.4 says what the statements of the metalanguage are. P1 says how they are
proved.

**Inference.** The rules of inference are those of intuitionistic natural deduction.
For each form of statement in the table below there are rules of two kinds. An
***introduction rule*** says how to prove a statement of that form. An ***elimination
rule*** says how to use one that has been proved or assumed. Here $\varphi,$ $\psi$ and
$\chi$ are statements, and $t$ and $u$ are metaterms. Membership statements are not in
the table, because what we assume about them is stated in §1.3.

| Statement | Introduction: how to prove it | Elimination: how to use it |
|---|---|---|
| $\varphi$ *and* $\psi$ | Prove $\varphi$ and prove $\psi.$ | Conclude $\varphi$ or conclude $\psi,$ as needed. |
| $\varphi$ *or* $\psi$ | Prove $\varphi$ or prove $\psi.$ | To conclude $\chi,$ prove $\chi$ under the assumption $\varphi,$ and prove $\chi$ under the assumption $\psi.$ |
| *if* $\varphi,$ *then* $\psi$ | Prove $\psi$ under the assumption $\varphi.$ | If $\varphi$ is proved too, conclude $\psi.$ |
| *absurdity* | No rule. | Conclude any statement. |
| *for all* strings $x,$ $\varphi(x)$ | Prove $\varphi(x)$ for an arbitrary $x.$ | Conclude $\varphi(t),$ for any $t.$ |
| *there exists* a string $x$ *such that* $\varphi(x)$ | Prove $\varphi(t)$ for some $t.$ | To conclude $\chi,$ prove $\chi$ under the assumption $\varphi(x)$ for an arbitrary $x.$ Here $\chi$ must not mention $x.$ |
| $t \equiv u$ | $t \equiv t$ holds (***reflexivity***). | If $\varphi(t)$ is proved too, conclude $\varphi(u)$ (***substitutivity***). |

Three points make the table precise:

- An assumption made by a rule may be used only in the part of the proof for which
  the rule makes it.
- "For an arbitrary $x$" means that $x$ is a variable about which nothing has been
  assumed, except what the rule itself assumes.
- $\varphi(t)$ is $\varphi(x)$ with $t$ in place of $x.$ If $t$ contains a variable that
  a quantifier in $\varphi(x)$ binds, that bound variable is first renamed.

The rules for the abbreviations follow from the table:

- *Not* $\varphi,$ which means "*if* $\varphi,$ *then absurdity*".
  - To prove it, prove absurdity under the assumption $\varphi.$
  - To use it, show that some assumption $\psi$ leads to $\varphi.$ Since $\varphi$
    contradicts *not* $\varphi,$ we conclude absurdity under the assumption $\psi.$
    There are two common situations:
    - $\psi$ is one case of a proof by cases. Then this case cannot occur, and only
      the other cases remain.
    - We assumed $\psi$ in order to refute it. Then we have proved *not* $\psi,$ by
      the rule above. Example 1.31 is a proof of this kind.
- *For all* $x$ of class $s,$ $\varphi(x).$
  - To prove it, prove $\varphi(x)$ for an arbitrary $x,$ under the assumption that $x$
    is of class $s.$
  - To use it, take any $t$ of class $s,$ and conclude $\varphi(t).$
- *There exists* $x$ of class $s$ *such that* $\varphi(x).$
  - To prove it, choose some $t,$ prove that $t$ is of class $s,$ and prove
    $\varphi(t).$
  - To use it to conclude $\chi,$ prove $\chi$ for an arbitrary $x,$ under the
    assumptions that $x$ is of class $s$ and that $\varphi(x)$ holds. Here $\chi$ must
    not mention $x.$

*Example.* Let $v$ be a string with $|v| \equiv \mathsf 0.$ We show that
$v \equiv \varepsilon.$ By S5, $v \equiv \varepsilon$ or $v$ is of the form $a\ u,$ so
the elimination rule for *or* gives two cases.

- *Case* $v \equiv \varepsilon.$ There is nothing left to prove.
- *Case* $v \equiv a\ u.$ By S6, $|v| \equiv \mathsf S\ |u|,$ so
  $\mathsf S\ |u| \equiv \mathsf 0.$ But $\mathsf S\ |u| \not\equiv \mathsf 0,$ by S2,
  because $\mathsf S$ and $\mathsf 0$ are different symbols. So we conclude absurdity,
  and from absurdity we conclude $v \equiv \varepsilon.$ This case cannot occur, and
  the rules for *not* and *absurdity* are how a proof says so.

In proofs we use these rules without naming them, as in ordinary mathematical
reasoning. Later chapters state such rules formally for object languages: Chapter 2
for the connectives, and Chapter 9 for the quantifiers.

What P1 *omits* matters as much as what it includes.

- The law of excluded middle ($\varphi$ *or not* $\varphi$) is **not** a
  principle. Neither is double-negation elimination (from "*not not* $\varphi$",
  conclude $\varphi$).
- Proving "*not* $\varphi$" by assuming $\varphi$ and deriving absurdity is
  allowed: it is the introduction rule for implication. Proving $\varphi$ by
  assuming "*not* $\varphi$" and deriving absurdity is **not** allowed in
  general: it is double-negation elimination.

**What we gain.** P1 omits two principles, excluded middle and double-negation
elimination. If either one is assumed for all statements, the other can be proved,
and the logic becomes classical. Without them, a proof that uses only the principles
of this chapter contains a method:

- A proof of "*there exists* $x$ *such that* $\varphi(x)$" contains a method for
  finding such an $x.$
- A proof of $\varphi$ *or* $\psi$ contains a method for finding out which of the
  two holds.

So the statement $\varphi$ *or* $\psi$ says more here than that one of the two is true: it
says that we can find out which. For example, let $\varphi$ be "every even number greater than 2
is the sum of two primes". Nobody knows whether $\varphi$ holds. With excluded middle,
we could assert $\varphi$ *or not* $\varphi$ all the same. Here we may not: we would
first have to prove $\varphi$ or prove *not* $\varphi.$ Identity is not affected,
because we can always compare two strings symbol by symbol. We prove below, after
string induction, that any two strings are identical or not.

That proofs contain such methods is a known result about intuitionistic arithmetic. We
mention it as motivation. We do not prove it, and no later proof depends on it.

Any step that uses a principle omitted here is marked **(classical)**. This
chapter contains none.

**Definition 1.13 (decidable predicate).** A predicate $\varphi$ on a class $s$
is ***decidable*** if we have proved "*for all* $x$ of class $s$: $\varphi(x)$ *or
not* $\varphi(x)$". A predicate on several arguments is decidable if the
corresponding statement with all its arguments universally quantified has been
proved. The same definition applies to a predicate on symbols or on strings. For
example, identity of symbols is decidable by assumption: the statement required is S4
itself. Identity of strings is decidable too, but that needs a proof, which we give
after string induction.

For a decidable predicate, case analysis on whether $\varphi(x)$ holds is
legitimate under P1: it is elimination of a disjunction that has been proved,
not an appeal to excluded middle.

### P2. Definition of functions

**Recursion is not induction.** Induction proves a statement that can already be
written down. Recursion gives the meaning of a new function symbol. For example, the
clauses $m + \mathsf 0 := m$ and $m + \mathsf S\ n := \mathsf S\ (m + n)$ are not
statements to be proved: they say what $+$ means. Functions are not objects, so no
statement says "there is a function such that …", and induction cannot prove that
one exists. So the definition of functions needs a principle of its own.

A function is introduced by *clauses*, in one of two ways. For each argument, and for
the values, we state what they are: objects of a certain class, symbols, or arbitrary
strings. For example, addition takes two objects of class $\mathbb N,$ and its values
are of class $\mathbb N.$ The function $\mathrm{rest}$ of §1.6 takes an object of class
$\mathbb N$ and an arbitrary string, and its values are strings. To keep the rules
below short, we speak of the *class* of an argument or value in all these cases,
although symbols and strings are not classes in the sense of Definition 1.8.

**Explicit definition.** There is one ***clause*** $f(x_1, \dots, x_n) := e,$ in which
$e$ is a metaterm. It may contain the variables $x_1, \dots, x_n,$ but no others, and
only functions introduced earlier.

**Structural recursion.** Let $s$ be a class given by an inductive definition. A
function $f$ from $s$ to a class $r,$ possibly with a list $y$ of further
arguments, called ***parameters***, is defined by giving, for each constructor
$c : s_1 \times \dots \times s_k \to s,$ exactly one clause

$$f(y, c(x_1,\dots,x_k)) := e.$$

The right-hand side $e$ is again a metaterm. It may contain the variables
$y, x_1, \dots, x_k,$ but no others, functions introduced earlier, and *recursive
calls* $f(t, x_i),$ where $x_i$ is an immediate subexpression of class $s.$ The
parameters $t$ of a recursive call need not be $y,$ and they may themselves contain
recursive calls. For example, $f(y, \mathsf S\ x) := f(f(y, x), x)$ is allowed. When
several classes are defined together, several functions may be defined together in
the same way.

**Recursion on strings.** A function may also be defined by recursion on an
arbitrary string, with one clause for $f(y, \varepsilon)$ and one for
$f(y, a\ v),$ where $a$ is a symbol. Recursive calls are then on $v.$

**Condition on the classes.** It must have been proved that the right-hand side
$e$ is of the class stated for the values, and that the parameters of each
recursive call are of the classes stated for them. The proof may assume that the
variables are of their classes. About the value of a recursive call it may assume
only that it is of the class stated for the values.

P2 asserts that such a definition introduces a function $f$ for which each clause
holds as an identity, with $\equiv$ in place of $:=,$ for all variables of the
stated classes. By the condition above and structural induction (or string
induction, for recursion on strings), the values of $f$ are then of the stated
class. For other arguments $f$ still denotes some string, but nothing is assumed
about it.

In the metatheory a function is a *rule of computation* given by such clauses,
not a set of ordered pairs. Exactly one clause applies to a given object, by
F1 and F2, and the values of its variables are determined, by F3. (For recursion on
strings, this follows from S5, S3 and S2.) So
computing $f$ on an object is the mechanical process of matching a clause and
recursing on immediate subexpressions. That process terminates because each
recursive call is on a strictly shorter string, whatever its parameters are. (The
proof of F3 below does not use P2, so this explanation is not circular.)

**Clauses with a case distinction.** If $\psi$ is a decidable predicate, the
right-hand side of a clause may have the form "if $\psi$ holds, then $e_1,$ and
otherwise $e_2$". P2 then asserts two things: if $\psi,$ then the left-hand side is
identical to $e_1;$ and if not $\psi,$ then it is identical to $e_2.$ Since the
disjunction, $\psi$ *or not* $\psi,$ has been proved, and $\psi$ and "*not* $\psi$"
cannot both hold, this describes exactly one object. The proof of the disjunction
is constructive, so it also provides the method for deciding which of the two it
is. Everything that must be proved about $e_1,$ including the parameters of its
recursive calls, may be proved under the assumption $\psi,$ and for $e_2$ under the
assumption "*not* $\psi$". Both may again be case distinctions.

The predicate $\psi$ may contain recursive calls, under two conditions. The
disjunction must have been proved for arbitrary objects of the stated class in
place of their values. And a recursive call in $\psi$ must not contain a variable
that is bound by a quantifier in $\psi.$ So a clause uses the values of only
finitely many recursive calls.

**Predicates defined by recursion.** P2 introduces functions, not predicates.
To define a predicate by recursion, we define a function into the class
$\mathit{Bool}$ of ***truth values***, given by the two constants

$$b ::= \mathsf{tt} \mid \mathsf{ff}.$$

A function $f$ from $s$ to $\mathit{Bool}$ determines a predicate
on $s,$ namely $f(x) \equiv \mathsf{tt}.$ This predicate is always decidable: by F1,
$f(x)$ is $\mathsf{tt}$ or $\mathsf{ff},$ and in the second case
$f(x) \not\equiv \mathsf{tt}$ by F2. Definition 1.23 uses this method to define
well-formed derivations.

So P2 does not allow a predicate to be defined by recursion through clauses that
are arbitrary statements, for example with a quantifier ranging over an infinite
class in front of a recursive call. The second condition on $\psi$ above closes the
same route for case distinctions. These restrictions are deliberate. Unrestricted
recursion of that kind would go beyond the strength of the metatheory stated at
the end of this section. Chapter 7 meets a proof that needs it.

### P3. Induction on the natural numbers

Let $\varphi(n)$ be any statement of the
metalanguage about $n$ of class $\mathbb N.$ If $\varphi(\mathsf 0)$ holds, and
$\varphi(n)$ implies $\varphi(\mathsf S\ n)$ for all $n,$ then $\varphi(n)$ holds
for all $n.$

This is the only induction principle that we assume. It is a ***schema***: one
principle for each statement $\varphi.$ It is not a single principle that quantifies
over all properties. The metalanguage cannot quantify over properties or sets at
all. Chapter 7 shows that this limitation matters.

### Derived: string induction and structural induction

Two further induction principles follow from P3. The proofs use two facts about
numbers. First, $\mathsf S\ n \not\equiv \mathsf 0$: otherwise
$\mathsf S\ n \equiv \mathsf 0\ \varepsilon,$ and S2 would give
$\mathsf S \equiv \mathsf 0,$ but these are different symbols. Second, if
$\mathsf S\ m \equiv \mathsf S\ n,$ then $m \equiv n,$ by S2.

**String induction.** Let $\varphi(v)$ be a statement about strings. If
$\varphi(\varepsilon)$ holds, and $\varphi(v)$ implies $\varphi(a\ v)$ for all symbols
$a$ and all strings $v,$ then $\varphi(v)$ holds for all strings $v.$

*Proof.* We show by P3 that, for all $n,$ $\varphi(v)$ holds for all strings $v$ with
$|v| \equiv n.$ This is enough, because every string has a length (S6). By S5, $v$ is
$\varepsilon$ or of the form $a\ u.$

- *Case* $\mathsf 0.$ If $v \equiv a\ u,$ then $\mathsf S\ |u| \equiv \mathsf 0,$
  which is absurd. So $v \equiv \varepsilon,$ and $\varphi(\varepsilon)$ holds by
  assumption.
- *Case* $\mathsf S\ n.$ If $v \equiv \varepsilon,$ then
  $\mathsf 0 \equiv \mathsf S\ n,$ which is absurd. So $v \equiv a\ u$ with
  $\mathsf S\ |u| \equiv \mathsf S\ n,$ and hence $|u| \equiv n.$ The induction
  hypothesis gives $\varphi(u),$ so $\varphi(a\ u)$ holds by assumption. ∎

**Identity of strings is decidable.** For all strings $v$ and $w$: $v \equiv w$ or
$v \not\equiv w.$

*Proof.* By string induction on $v,$ with
$\varphi(v) := \textit{for all }\text{strings } w,\ (v \equiv w \textit{ or } v \not\equiv w).$
By S5, $w$ is $\varepsilon$ or of the form $b\ u.$

- *Case* $\varepsilon.$ If $w \equiv \varepsilon,$ the two are identical. If
  $w \equiv b\ u,$ they are not, by S3.
- *Case* $a\ v.$ If $w \equiv \varepsilon,$ then $a\ v \not\equiv w$ by S3. If
  $w \equiv b\ u,$ then $a \equiv b$ or $a \not\equiv b$ by S4, and $v \equiv u$ or
  $v \not\equiv u$ by the induction hypothesis. If $a \equiv b$ and $v \equiv u,$ then
  $a\ v \equiv b\ u$ by substitutivity. Otherwise $a\ v \not\equiv b\ u,$ by S2. ∎

**Structural induction.** Let $s$ be a class given by an inductive definition, and
let $\varphi(x)$ be any statement of the metalanguage about $x$ of class $s.$ If,
for every constructor $c : s_1 \times \dots \times s_k \to s,$ we prove

$$\textit{for all } x_1, \dots, x_k:\ \ \bigl(\varphi(x_i)\text{ for every } i \text{ with } s_i = s\bigr) \Rightarrow \varphi(c(x_1,\dots,x_k)),$$

then we may conclude "*for all* $x$ of class $s,$ $\varphi(x)$". The assumptions
$\varphi(x_i)$ are the ***induction hypotheses***. The case for a constant
($k = 0$) has no induction hypotheses and is a ***base case***. For classes
defined together, there is one statement per class, and all of them are proved
simultaneously. For $\mathbb N,$ structural induction is just P3.

*Proof.* Call $x$ a *segment* of a string $v$ if $v \equiv u\ x\ w$ for some strings $u$
and $w.$ We show by string induction on $v$ that $\varphi(x)$ holds for every $x$ of
class $s$ that is a segment of $v.$ This is enough, because every $x$ is a segment of
itself, with $u$ and $w$ empty.

- *Case* $\varepsilon.$ No $x$ of class $s$ is a segment of $\varepsilon.$ By F1, $x$
  begins with a constructor symbol. So $u\ x\ w$ begins with a symbol whether or not
  $u$ is empty, and it is not $\varepsilon$ by S3.
- *Case* $a\ v.$ Let $a\ v \equiv u\ x\ w.$ If $u$ is not empty, it has the form
  $b\ u'$ by S5, and S2 gives $v \equiv u'\ x\ w.$ So $x$ is a segment of $v,$ and
  $\varphi(x)$ holds by the hypothesis of the string induction. If $u$ is empty, let
  $x \equiv c\ x_1 \cdots x_k$ by F1. Then S2 gives
  $v \equiv x_1 \cdots x_k\ w.$ So each $x_i$ is a segment of $v,$ and $\varphi(x_i)$
  holds for every $i$ with $s_i = s,$ again by the hypothesis of the string
  induction. By what was proved for the constructor $c,$ $\varphi(x)$ holds.

For classes defined together, the same proof treats their statements together. ∎

*Proof by cases* on the constructor of an object needs no induction: it uses only F1.

### Schematic definitions and theorems

Strings are the only objects of the metatheory. Inductive definitions, classes,
functions and statements are not objects, so the metalanguage has no statement
that begins "for every inductive definition".

When this text says that a definition or a theorem holds for every inductive
definition, for every class or, from §1.7 on, for every rule set, it is therefore
giving a schema, just as P3 is a schema. The schema produces one statement, with
one proof, for each inductive definition that has actually been written down.
Two consequences should be kept in mind.

- In every instance of a schema, quantities such as the number $k$ of arguments
  of a constructor are definite, and the notation $c\ t_1 \cdots t_k$
  abbreviates something that can be written out in full. So a phrase such as
  "after $k$ steps" refers to a proof of definite length, not to an induction on
  $k.$
- A proof that takes the classes "in the order in which they are defined" gives
  one proof for the first class, then one for the second, and so on. This is
  not an induction inside the metalanguage either.

A schema may be used only for definitions that are written down once and for all.
It does not allow a statement in which the inductive definition itself varies
with a quantified object. Definition 1.33 is arranged so as to avoid this.

### Injectivity of constructors, proved

We can now prove F3. The key is that an expression can be split off the
front of a string in at most one way.

**Lemma 1.14 (unique splitting).** Let $t$ and $u$ be expressions of the same
class and let $w$ and $v$ be strings. If $t\ w \equiv u\ v,$ then $t \equiv u$
and $w \equiv v.$

*Proof.* We take the classes in the order in which they are defined, so we may
assume the lemma for all classes defined earlier. For the class $s$ we use
structural induction on $t,$ with

$$\varphi(t) := \textit{for all } u \text{ of class } s,\ \textit{for all }\text{strings } w, v:\ t\ w \equiv u\ v \Rightarrow (t \equiv u \textit{ and } w \equiv v).$$

For classes defined together, we prove these statements simultaneously. Let
$t \equiv c\ t_1 \cdots t_k.$ The statement of the lemma holds for each $t_i$:
by the induction hypothesis if the class of $t_i$ is being defined, and by
the assumption above if it was defined earlier.

Suppose $t\ w \equiv u\ v.$ By F1, $u \equiv d\ u_1 \cdots u_l$ for some
constructor $d$ with result class $s.$ So

$$c\ t_1 \cdots t_k\ w \equiv d\ u_1 \cdots u_l\ v.$$

By S2, $c$ and $d$ are the same symbol, and the remaining strings are
identical. Since $c$ has only one signature, $k$ and $l$ are the same, and
$t_i$ and $u_i$ have the same class for each $i.$ Hence

$$t_1\ (t_2 \cdots t_k\ w) \equiv u_1\ (u_2 \cdots u_k\ v).$$

The lemma for $t_1$ gives $t_1 \equiv u_1$ and
$t_2 \cdots t_k\ w \equiv u_2 \cdots u_k\ v.$ The lemma for $t_2,$ applied to
this second identity, gives $t_2 \equiv u_2$ and
$t_3 \cdots t_k\ w \equiv u_3 \cdots u_k\ v.$ After $k$ such steps we have
$t_i \equiv u_i$ for every $i,$ and $w \equiv v.$ By substitutivity,
$t \equiv c\ t_1 \cdots t_k \equiv c\ u_1 \cdots u_k \equiv u.$ If $k = 0,$
there are no steps: S2 already gives $w \equiv v,$ and $t \equiv c \equiv u.$ ∎

**Theorem 1.15 (injectivity of constructors).** F3 holds for every inductive
definition.

*Proof.* Let $t := c\ t_1 \cdots t_k$ and $u := c\ u_1 \cdots u_k,$ and suppose
$t \equiv u.$ By S2, $t_1 \cdots t_k \equiv u_1 \cdots u_k.$ By S1 we may append
$\varepsilon$ to both sides, and then apply Lemma 1.14 to $t_1, \dots, t_k$ in turn,
as in its proof. This gives $t_i \equiv u_i$ for each $i.$ ∎

> **Strength note (Theorem 1.15).** Constructive. The proof uses S1, S2, the
> new symbols principle (Definition 1.6), F1, and structural
> induction.

### Derived: rule induction

Rule induction, the induction principle for inductively defined judgments, is
used constantly from Chapter 2 on. It is not an extra principle: Theorem 1.27
derives it from structural induction.

### Strength of the metatheory

***Heyting arithmetic*** (HA) is the first-order theory with the constants and
functions $0,$ $S,$ addition and multiplication, the defining equations of the
last two, the axioms $S\ x \neq 0$ and $S\ x = S\ y \Rightarrow x = y,$ and the
induction schema for every formula, all over intuitionistic logic. It is Peano
arithmetic without excluded middle.

The metatheory just described can be carried out inside HA. Strings can be coded as
natural numbers (***Gödel numbering***), so that each class becomes a primitive
recursive predicate on codes and each constructor becomes a primitive recursive
function. Under this coding, S1–S6 and the principles that come with an inductive
definition become provable facts about the coding functions. Induction on the
natural numbers is an axiom schema of HA itself. For a function defined by P2, HA
proves, by induction on the last argument and for all parameters at once, that the
computation described by the clauses ends with exactly one value. So the function
can be added as a defined one. P1 is the logic of HA. Conversely, the class
$\mathbb N$ of Definition 1.10, with addition and multiplication defined by P2,
satisfies the axioms of HA.

This is the sense in which the metatheory has the strength of Heyting arithmetic.
The argument just given is a sketch. We do not carry out the coding: it is long,
and nothing in the text depends on its details. Whenever a later theorem needs
more than this, its strength note says so. In this chapter every proof is
constructive and uses only the principles listed in §1.2(b), whether or not it has
a strength note.

## 1.5 Definition by structural recursion

**Definition 1.16 (addition).** Addition on $\mathbb N$ is defined by
recursion on the second argument, with the first as a parameter:

$$m + \mathsf 0 := m, \qquad m + \mathsf S\ n := \mathsf S\ (m + n).$$

In particular $m + 1 \equiv m + \mathsf S\ \mathsf 0 \equiv \mathsf S\ (m + \mathsf 0) \equiv \mathsf S\ m$
for every $m,$ by the two clauses in turn.

**Definition 1.17 (counting atoms and implications).** The functions
$\mathrm{atoms}, \mathrm{arrows} : \mathit{Form} \to \mathbb N$ count the
occurrences of atoms and of $\to$ in a formula:

$$
\begin{array}{ll}
\mathrm{atoms}(p_n) := 1, & \mathrm{atoms}(A \to B) := \mathrm{atoms}(A) + \mathrm{atoms}(B),\cr
\mathrm{arrows}(p_n) := \mathsf 0, & \mathrm{arrows}(A \to B) := \mathrm{arrows}(A) + \mathrm{arrows}(B) + 1.
\end{array}
$$

The sum $a + b + 1$ means $(a + b) + 1;$ $+$ associates to the left.

*Worked example.* Let $A \equiv (p_0 \to p_1) \to p_0.$ Each step below applies
one clause of P2:

$$
\begin{array}{rcll}
\mathrm{atoms}(A) & \equiv & \mathrm{atoms}(p_0 \to p_1) + \mathrm{atoms}(p_0) & \text{clause for } \to\cr
 & \equiv & (\mathrm{atoms}(p_0) + \mathrm{atoms}(p_1)) + \mathrm{atoms}(p_0) & \text{clause for } \to\cr
 & \equiv & (1 + 1) + 1 & \text{clause for } p_n \text{, three times}\cr
 & \equiv & 2 + 1 \ \equiv\  3 & \text{since } m + 1 \equiv \mathsf S\ m \text{ (Definition 1.16)}.
\end{array}
$$

Similarly $\mathrm{arrows}(A) \equiv 2.$

**Definition 1.18 (concatenation and length of contexts).** Concatenation
$\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta$ is defined by recursion on $\Delta,$ and length
by recursion on the context:

$$
\begin{array}{ll}
\Gamma \mathbin{+\negthinspace\negthinspace+} \cdot := \Gamma, & \Gamma \mathbin{+\negthinspace\negthinspace+} (\Delta, B) := (\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta), B,\cr
\mathrm{length}(\cdot) := \mathsf 0, & \mathrm{length}(\Gamma, A) := \mathsf S\ \mathrm{length}(\Gamma).
\end{array}
$$

Each of these definitions has exactly one clause per constructor, and each
recursive call is on an immediate subexpression, as P2 requires.

## 1.6 Proof by structural induction

Every proof in this section writes out each case in full.

**Lemma 1.19.** For all $m, n \in \mathbb N$: $\mathsf S\ m + n \equiv \mathsf S\ (m + n).$

*Proof.* Fix $m.$ We prove the statement by structural induction on $n$
(that is, by P3, with $\varphi(n) := \mathsf S\ m + n \equiv \mathsf S\ (m + n)$).

- *Case* $n \equiv \mathsf 0.$ By the first clause of Definition 1.16 used
  twice, $\mathsf S\ m + \mathsf 0 \equiv \mathsf S\ m \equiv \mathsf S\ (m + \mathsf 0).$
- *Case* $n \equiv \mathsf S\ n',$ with the induction hypothesis
  $\mathsf S\ m + n' \equiv \mathsf S\ (m + n').$ Then

  $$\mathsf S\ m + \mathsf S\ n' \equiv \mathsf S\ (\mathsf S\ m + n') \equiv \mathsf S\ (\mathsf S\ (m + n')) \equiv \mathsf S\ (m + \mathsf S\ n'),$$

  by the second clause of Definition 1.16, then the induction hypothesis
  (substitutivity), then the second clause again, read right to left. ∎

**Theorem 1.20.** For every $A \in \mathit{Form}$: $\mathrm{atoms}(A) \equiv \mathrm{arrows}(A) + 1.$

*Proof.* By structural induction on $A.$ Recall that
$x + 1 \equiv \mathsf S\ x$ for every $x$ (Definition 1.16).

- *Case* $A \equiv p_n.$ $\mathrm{atoms}(p_n) \equiv 1 \equiv \mathsf S\ \mathsf 0 \equiv \mathsf 0 + 1 \equiv \mathrm{arrows}(p_n) + 1.$
- *Case* $A \equiv B \to C,$ with induction hypotheses
  $\mathrm{atoms}(B) \equiv \mathrm{arrows}(B) + 1$ and
  $\mathrm{atoms}(C) \equiv \mathrm{arrows}(C) + 1.$ Write $b := \mathrm{arrows}(B)$
  and $c := \mathrm{arrows}(C).$ Then

$$
\begin{array}{rcll}
\mathrm{atoms}(B \to C) & \equiv & \mathrm{atoms}(B) + \mathrm{atoms}(C) & \text{Definition 1.17}\cr
 & \equiv & (b + 1) + (c + 1) & \text{induction hypotheses}\cr
 & \equiv & \mathsf S\ b + \mathsf S\ c & x + 1 \equiv \mathsf S\ x \text{, twice}\cr
 & \equiv & \mathsf S\ (\mathsf S\ b + c) & \text{Definition 1.16, second clause}\cr
 & \equiv & \mathsf S\ (\mathsf S\ (b + c)) & \text{Lemma 1.19}\cr
 & \equiv & \mathsf S\ ((b + c) + 1) & x + 1 \equiv \mathsf S\ x\cr
 & \equiv & \mathrm{arrows}(B \to C) + 1 & \text{Definition 1.17, then } x + 1 \equiv \mathsf S\ x. \quad ∎
\end{array}
$$

The next theorem is a special case of the decidability of identity of strings (§1.4),
since numbers are strings. We prove it again as an example of structural induction on a
statement that contains a quantifier.

**Theorem 1.21 (decidability of identity on $\mathbb N$).** For all
$m, n \in \mathbb N$: $m \equiv n$ or $m \not\equiv n.$

*Proof.* By structural induction on $m,$ with
$\varphi(m) := \textit{for all } n,\ (m \equiv n \textit{ or } m \not\equiv n).$
Inside each case we argue by cases on $n$ (F1).

- *Case* $m \equiv \mathsf 0.$
  - If $n \equiv \mathsf 0,$ then $m \equiv n$ by reflexivity.
  - If $n \equiv \mathsf S\ n',$ then $m \not\equiv n$ by F2.
- *Case* $m \equiv \mathsf S\ m',$ with the induction hypothesis: *for all* $n,$
  $m' \equiv n$ *or* $m' \not\equiv n.$
  - If $n \equiv \mathsf 0,$ then $m \not\equiv n$ by F2.
  - If $n \equiv \mathsf S\ n',$ apply the induction hypothesis to $n'.$
    If $m' \equiv n',$ then $\mathsf S\ m' \equiv \mathsf S\ n'$ by
    substitutivity. If $m' \not\equiv n',$ suppose
    $\mathsf S\ m' \equiv \mathsf S\ n';$ then $m' \equiv n'$ by F3,
    which is absurd, so $\mathsf S\ m' \not\equiv \mathsf S\ n'.$ ∎

> **Strength note (Theorem 1.21).** Constructive. The induction statement
> $\varphi(m)$ contains a universal quantifier, so the proof uses P3 for a
> statement that is not quantifier-free. The proof is also an algorithm: it
> compares two numerals by stripping $\mathsf S$ from both until one of them
> is $\mathsf 0.$

**Identity on every class.** The same method works for every class given by an inductive
definition, again as an alternative to the proof for strings in §1.4. Take the classes in the order in
which they are defined, and assume the result for all earlier classes. For the
class $s,$ use structural induction on $t,$ with
$\varphi(t) := \textit{for all } u \text{ of class } s,\ (t \equiv u \textit{ or } t \not\equiv u);$
for classes defined together, prove these statements simultaneously. Let
$t \equiv c(t_1, \dots, t_k),$ and by F1 let $u \equiv d(u_1, \dots, u_l).$
By S4, $c$ and $d$ are either different
or the same.

- If $c$ and $d$ are different, then $t \not\equiv u$ by F2.
- If they are the same, then $k$ and $l$ are the same. For each $i,$
  $t_i \equiv u_i$ or $t_i \not\equiv u_i,$ by the induction hypothesis or by the
  result for earlier classes. If $t_i \equiv u_i$ for every $i,$ then
  $t \equiv u$ by substitutivity. If $t_i \not\equiv u_i$ for some $i,$ then
  $t \not\equiv u,$ because $t \equiv u$ would give $t_i \equiv u_i$ by F3. ∎

Exercise 1.1 asks for this argument to be written out for $\mathit{Form}.$

**Correctness of parsing.** The parsing method of §1.3 is an example of recursion
on strings. For a symbol $a,$ let $\mathrm{ar}(a)$ be the arity of $a$ if $a$ is one
of the constructors introduced so far, and $\mathsf 0$ otherwise. This is a case
distinction with finitely many cases, which are decidable by S4. The predecessor
is given by $\mathrm{pred}(\mathsf 0) := \mathsf 0$ and
$\mathrm{pred}(\mathsf S\ n) := n.$ Now let $\mathrm{rest}(n, v)$ be what remains of
the string $v$ when reading starts with the counter at $n$ and stops as soon as the
counter is 0:

- $\mathrm{rest}(n, \varepsilon) := \varepsilon;$
- $\mathrm{rest}(n, a\ v) := a\ v$ if $n \equiv \mathsf 0,$ and
  $\mathrm{rest}(\mathrm{pred}(n) + \mathrm{ar}(a), v)$ otherwise.

In both clauses $\mathrm{rest}(\mathsf 0, w) \equiv w,$ so this holds for every
string $w.$ We claim that, for every expression $t,$ every natural number $n$ and
every string $w,$

$$\mathrm{rest}(\mathsf S\ n, t\ w) \equiv \mathrm{rest}(n, w).$$

With $n := \mathsf 0$ this gives $\mathrm{rest}(1, t\ w) \equiv w$: if reading
starts at the front of $t$ with the counter at 1, it stops exactly at the end of
$t.$

*Proof.* As in Lemma 1.14, we take the classes in the order in which they are
defined and use structural induction on $t,$ for all $n$ and $w$ at once. Let
$t \equiv c\ t_1 \cdots t_k.$ The claim holds for each $t_i,$ by the induction
hypothesis or because the class of $t_i$ was defined earlier. By the second clause,

$$\mathrm{rest}(\mathsf S\ n, c\ t_1 \cdots t_k\ w) \equiv \mathrm{rest}(n + k, t_1 \cdots t_k\ w).$$

If $k = 0,$ the right-hand side is $\mathrm{rest}(n, w),$ as required. If $k > 0,$
then $n + k \equiv \mathsf S\ (n + (k - 1)),$ and the claim for $t_1$ turns the
right-hand side into $\mathrm{rest}(n + (k - 1), t_2 \cdots t_k\ w).$ After $k$ such
steps it is $\mathrm{rest}(n, w).$ ∎

## 1.7 Judgments, rules and derivations

Formal systems are presented by *rules* for deriving *judgments*. A
***judgment*** is an assertion of a formal system, such as "the number $n$ is even",
"the formula $A$ occurs in $\Gamma$" or, from Chapter 2 on, $\Gamma \vdash A.$ Judgments
are objects of the metatheory like any others: $n\ \mathsf{even}$ is notation
for the expression $\mathsf{even}(n),$ whose root is the constructor
$\mathsf{even} : \mathbb N \to \mathit{Judg}.$ A ***judgment form*** is such a constructor, displayed with
metavariables, for example $n\ \mathsf{even}.$

Each formal system has its own class $\mathit{Judg},$ whose constructors are the
judgment forms of that system. So although we always write $\mathit{Judg},$ a new
judgment form in a later system does not add a constructor to an earlier class.

A rule such as "if $n$ is even, then $\mathsf S\ (\mathsf S\ n)$ is even" speaks
about infinitely many judgments at once. It does so by means of metavariables.

**Definition 1.22 (judgment patterns).** Let $x_1, \dots, x_m$ be metavariables,
each ranging over a stated class. A ***judgment pattern*** $P$ in these
metavariables is a metaterm that contains no other variables and whose values are of
class $\mathit{Judg}.$ If
$a_1, \dots, a_m$ are objects of the classes over which $x_1, \dots, x_m$ range,
then $P(a_1, \dots, a_m)$ is the judgment that $P$ denotes when each $x_i$ has the
value $a_i.$

For example, $\mathsf S\ (\mathsf S\ n)\ \mathsf{even}$ is a judgment pattern in
the metavariable $n.$ When $n$ has the value $2,$ it denotes the judgment
$4\ \mathsf{even}.$ The simplest patterns are judgment forms applied to
metavariables, such as $n\ \mathsf{even}.$

**Definition 1.23 (rules, derivations, derivability).**

1. A ***rule*** over $\mathit{Judg}$ consists of a name, a list of metavariables
   $x_1, \dots, x_m$ with the classes $s_1, \dots, s_m$ over which they range,
   judgment patterns $P_1, \dots, P_k$ (the ***premises***) and $P$ (the
   ***conclusion***) in these metavariables, and optionally a
   ***side condition***, which is a decidable predicate on the metavariables. It
   is displayed as

   $$\dfrac{P_1 \quad \cdots \quad P_k}{P}\ (\textsf{name}).$$

   A rule with $k = 0$ is an ***axiom***.
2. An ***instance*** of a rule is given by values $a_1, \dots, a_m$ of its
   metavariables that satisfy the side condition, if there is one. The premises of
   the instance are the judgments $P_i(a_1, \dots, a_m),$ and its conclusion is
   the judgment $P(a_1, \dots, a_m).$ It is displayed in the same way as the rule.
3. A ***rule set*** $\mathcal R$ over $\mathit{Judg}$ is a finite list of rules
   over $\mathit{Judg}$ with distinct names.
4. The class $\mathop{\mathit{Der}}\nolimits_{\mathcal R}$ of ***pre-derivations*** over
   $\mathcal R$ is given by an inductive definition with one constructor per
   rule. For a rule $\rho$ as in item 1, the constructor is

   $$\rho : s_1 \times \dots \times s_m \times \underbrace{\mathop{\mathit{Der}}\nolimits_{\mathcal R} \times \dots \times \mathop{\mathit{Der}}\nolimits_{\mathcal R}}\limits_{k} \to \mathop{\mathit{Der}}\nolimits_{\mathcal R}.$$

   A pre-derivation is thus $\rho(a_1, \dots, a_m, D_1, \dots, D_k)$: a rule
   name, values for the metavariables, and one pre-derivation per premise. We
   abbreviate it to $r(D_1, \dots, D_k),$ where $r$ stands for $\rho$ together
   with the values $a_1, \dots, a_m.$ We write $J_i$ for
   $P_i(a_1, \dots, a_m)$ and $J$ for $P(a_1, \dots, a_m),$ and call them the
   premises and the conclusion of $r.$

   Two rule sets may have a rule in common, but their classes of pre-derivations
   are different, and so are the constructors. Officially, then, the constructor
   for $\rho$ is a symbol that belongs to $\mathcal R$ alone. We write it as
   $\rho$ because the rule set is always clear from the context.

   Two functions are defined by recursion on pre-derivations. The first gives the
   conclusion: $\mathrm{concl}(r(D_1, \dots, D_k)) := J.$ The second,
   $\mathrm{wf} : \mathop{\mathit{Der}}\nolimits_{\mathcal R} \to \mathit{Bool},$
   checks that the parts fit together:
   $\mathrm{wf}(r(D_1, \dots, D_k)) := \mathsf{tt}$ if
   - the values in $r$ satisfy the side condition of $\rho,$ if it has one (so
     that $r$ is an instance of $\rho$), and
   - $\mathrm{wf}(D_i) \equiv \mathsf{tt}$ and $\mathrm{concl}(D_i) \equiv J_i$
     for each $i,$

   and $\mathrm{wf}(r(D_1, \dots, D_k)) := \mathsf{ff}$ otherwise. This is a case
   distinction as P2 allows: side conditions are decidable by item 1, identity of
   strings is decidable (§1.4), and a conjunction of finitely many decidable
   conditions is decidable. A pre-derivation $D$ is ***well formed*** if
   $\mathrm{wf}(D) \equiv \mathsf{tt}.$
5. A ***derivation*** over $\mathcal R$ is a well-formed pre-derivation. It is
   a ***derivation of*** $J$ if its conclusion is $J.$
6. A judgment $J$ is ***derivable*** in $\mathcal R,$ written
   $\vdash_{\mathcal R} J$ or, in words, "the judgment $J$ holds", if there exists a
   derivation of $J$ over $\mathcal R.$

We display a derivation $r(D_1, \dots, D_k)$ as a tree of nested fractions:
the displayed derivations $D_1, \dots, D_k$ sit side by side above the line,
the conclusion of $r$ below it, and the name of $r$ to the right.

Three remarks on Definition 1.23.

- Pre-derivations are expressions, so §1.5 and §1.6 apply to them. In
  particular, we may use structural induction on pre-derivations.
- By P1, a proof that $J$ is derivable gives a method for constructing a
  derivation of $J.$ Derivability is never established by a non-constructive
  existence argument.
- Being well formed is decidable, because $\mathrm{wf}$ takes values in
  $\mathit{Bool}.$ So checking whether a proposed derivation is correct is a
  mechanical task: compute $\mathrm{wf}.$

**Definition 1.24 (even numbers).** The rule set $\mathcal R_{\mathrm{ev}}$
for the judgment form $n\ \mathsf{even}$ ($n \in \mathbb N$) consists of

$$\dfrac{}{\mathsf 0\ \mathsf{even}}\ (\textsf{ev-z}) \qquad\qquad \dfrac{n\ \mathsf{even}}{\mathsf S\ (\mathsf S\ n)\ \mathsf{even}}\ (\textsf{ev-ss})$$

**Example 1.25 (a derivation).** Since $4 \equiv \mathsf S\ (\mathsf S\ 2)$
and $2 \equiv \mathsf S\ (\mathsf S\ \mathsf 0),$ the following is a
derivation of $4\ \mathsf{even}$ over $\mathcal R_{\mathrm{ev}}$:

$$\dfrac{\dfrac{\dfrac{}{\mathsf 0\ \mathsf{even}}\ (\textsf{ev-z})}{2\ \mathsf{even}}\ (\textsf{ev-ss})}{4\ \mathsf{even}}\ (\textsf{ev-ss})$$

In the notation of Definition 1.23 it is
$\mathop{\textsf{ev-ss}}\nolimits_{n:=2}(\mathop{\textsf{ev-ss}}\nolimits_{n:=\mathsf 0}(\textsf{ev-z}())),$ where
the subscript records the value given to the metavariable. Officially, it is the
string

$$\textsf{ev-ss}\ \ \mathsf S\ \mathsf S\ \mathsf 0\ \ \textsf{ev-ss}\ \ \mathsf 0\ \ \textsf{ev-z}.$$

It is well formed:
the inner instance has premise $\mathsf 0\ \mathsf{even},$ which is the
conclusion of $\textsf{ev-z}(),$ and the outer instance has premise
$2\ \mathsf{even},$ which is the conclusion of the inner one.

**Definition 1.26 (membership in a context).** The rule set
$\mathcal R_{\in}$ for the judgment form $A \in \Gamma$ ($A \in \mathit{Form},$
$\Gamma \in \mathit{Ctx}$) consists of

$$\dfrac{}{A \in \Gamma, A}\ (\textsf{here}) \qquad\qquad \dfrac{A \in \Gamma}{A \in \Gamma, B}\ (\textsf{there})$$

The symbol $\in$ here is a judgment form, not set membership. It is the same
symbol used informally in statements such as $n \in \mathbb N,$ to state the class of an
object, and the two uses never collide: in a judgment, the right-hand side
is always a context. A derivation of $A \in \Gamma$ consists of one use of
$\textsf{here}$ at the top, followed by some number $i$ of uses of
$\textsf{there}$ below it. It
locates an occurrence of $A$ in $\Gamma$ at position $i,$ counting from the
right and starting at $\mathsf 0.$ Appendix B returns to this observation.

**Inductive definitions of relations.** A relation such as "the number $n$ is even" is
***inductively defined*** by a rule set: we define it to hold exactly when the
corresponding judgment is derivable. A conventional text would instead define it as "the least set
closed under the rules", that is, the intersection of all sets closed under
the rules. That definition quantifies over all sets, including the one being
defined, so it is ***impredicative***, and our metatheory has no sets to quantify
over. The derivability definition avoids this. It still has the two
properties that the "least closed set" definition is meant to capture:

- The derivable judgments are ***closed under the rules***. Given derivations
  $D_1, \dots, D_k$ of the premises of an instance $r,$ the tree
  $r(D_1, \dots, D_k)$ is a derivation of its conclusion.
- They are *contained in every property closed under the rules*, for every
  property expressible in the metalanguage. That is rule induction,
  Theorem 1.27.

## 1.8 Rule induction and inversion

**Theorem 1.27 (rule induction).** Let $\mathcal R$ be a rule set and
$\varphi(J)$ a statement of the metalanguage about judgments. Suppose that for
every instance of every rule of $\mathcal R,$ with premises
$J_1, \dots, J_k$ and conclusion $J$:

$$\varphi(J_1) \textit{ and } \dots \textit{ and } \varphi(J_k)\ \Rightarrow\ \varphi(J).$$

Then $\varphi(J)$ holds for every judgment $J$ derivable in $\mathcal R.$

*Proof.* We prove by structural induction on pre-derivations $D$ that

$$\psi(D) := \textit{if } D \text{ is well formed, }\textit{then } \varphi(\mathrm{concl}(D)).$$

There is one case per rule, and all cases have the same form. Let
$D \equiv r(D_1, \dots, D_k),$ where $r$ has premises $J_1, \dots, J_k$ and
conclusion $J,$ and assume the induction hypotheses
$\psi(D_1), \dots, \psi(D_k).$ Suppose $D$ is well formed. By the definition of
well-formedness, $r$ is an instance of its rule, each $D_i$ is well formed, and
$\mathrm{concl}(D_i) \equiv J_i.$ By $\psi(D_i),$ $\varphi(\mathrm{concl}(D_i))$
holds, hence $\varphi(J_i)$ by substitutivity, for each $i.$ The hypothesis of
the theorem then gives $\varphi(J),$ and $J \equiv \mathrm{concl}(D).$ This
proves $\psi(D).$

Now let $J$ be derivable. By Definition 1.23 there is a derivation $D$ with
$\mathrm{concl}(D) \equiv J.$ It is well formed, so $\psi(D)$ gives
$\varphi(\mathrm{concl}(D)),$ that is, $\varphi(J).$ ∎

When $\mathcal R$ has rules for only one judgment form, as
$\mathcal R_{\mathrm{ev}}$ does, we specify $\varphi$ only on judgments of
that form. In practice a proof by rule induction has one case per rule of
$\mathcal R,$ and in each case the induction hypotheses are $\varphi$ of the
premises. We also call this ***induction on the derivation***.

> **Strength note (Theorem 1.27).** Constructive, and an instance of structural
> induction. Like P3, rule induction is a schema with one instance per statement
> $\varphi.$ The proof is uniform in $\varphi,$ but the metalanguage cannot state
> the theorem as a single proposition quantifying over all $\varphi.$ It is also a
> schema in the rule set $\mathcal R$ (§1.4), as are the other general results of
> §1.8 and §1.9.

**Lemma 1.28 (inversion).** If $J$ is derivable in $\mathcal R,$ then there is
an instance of a rule of $\mathcal R$ whose conclusion is $J$ and each of
whose premises is derivable in $\mathcal R.$

*Proof.* Let $D$ be a derivation of $J.$ By F1, $D \equiv r(D_1, \dots, D_k)$
for some rule name with values $r,$ and $r$ is an instance of that rule because
$D$ is well formed. Since $\mathrm{concl}(D) \equiv J,$ the conclusion of
$r$ is $J.$ Since $D$ is well formed, each $D_i$ is a derivation of the $i$-th
premise of $r.$ ∎

Inversion is the simplest way to prove non-derivability: to show that $J$ is not
derivable, it is enough to show that every rule instance with conclusion $J$ has a premise
that is not derivable. In particular, this is so when no rule instance has
conclusion $J$ at all. When inversion does not suffice, one can use rule
induction: find a property that all derivable judgments have and $J$ lacks.

**Theorem 1.29.** For every $n \in \mathbb N$: $n\ \mathsf{even}$ holds if and
only if there exists $k \in \mathbb N$ with $n \equiv k + k.$

*Proof.* First, an identity used in both directions: for every $k,$

$$\mathsf S\ k + \mathsf S\ k \equiv \mathsf S\ (\mathsf S\ k + k) \equiv \mathsf S\ (\mathsf S\ (k + k)) \qquad (\ast)$$

by the second clause of Definition 1.16 and then Lemma 1.19.

($\Rightarrow$) By rule induction (Theorem 1.27) over $\mathcal R_{\mathrm{ev}},$
with $\varphi(n\ \mathsf{even}) := \textit{there exists } k \textit{ such that } n \equiv k + k.$

- *Case* $\textsf{ev-z}.$ The conclusion is $\mathsf 0\ \mathsf{even}.$ Take
  $k := \mathsf 0$: $\mathsf 0 + \mathsf 0 \equiv \mathsf 0$ by
  Definition 1.16.
- *Case* $\textsf{ev-ss},$ with premise $n\ \mathsf{even}$ and conclusion
  $\mathsf S\ (\mathsf S\ n)\ \mathsf{even}.$ The induction hypothesis gives
  $k$ with $n \equiv k + k.$ Take $\mathsf S\ k$: by substitutivity and $(\ast),$
  $\mathsf S\ (\mathsf S\ n) \equiv \mathsf S\ (\mathsf S\ (k + k)) \equiv \mathsf S\ k + \mathsf S\ k.$

($\Leftarrow$) We prove that $k + k\ \mathsf{even}$ holds for all $k,$ by
structural induction on $k.$ Then, given $n \equiv k + k,$ the judgment
$n\ \mathsf{even}$ holds by substitutivity.

- *Case* $k \equiv \mathsf 0.$ $\mathsf 0 + \mathsf 0 \equiv \mathsf 0,$ and
  $\mathsf 0\ \mathsf{even}$ holds by $\textsf{ev-z}.$
- *Case* $k \equiv \mathsf S\ k',$ with the induction hypothesis that
  $k' + k'\ \mathsf{even}$ holds, witnessed by a derivation $D.$ Then
  $\mathop{\textsf{ev-ss}}\nolimits_{n := k' + k'}(D)$ is a derivation of
  $\mathsf S\ (\mathsf S\ (k' + k'))\ \mathsf{even},$ and this judgment is
  $\mathsf S\ k' + \mathsf S\ k'\ \mathsf{even}$ by $(\ast).$ ∎

> **Strength note (Theorem 1.29).** Constructive. Both directions are
> algorithms: ($\Rightarrow$) computes $k$ from a derivation (Example 1.30),
> and ($\Leftarrow$) builds a derivation from $k.$

**Example 1.30 (the algorithm inside a proof).** Read as a computation, the
($\Rightarrow$) proof of Theorem 1.29 defines a function $\mathrm{half}$ on pre-derivations, by
recursion. Applied to a derivation of $n\ \mathsf{even},$ it gives the witness
$k$:

$$\mathrm{half}(\textsf{ev-z}()) := \mathsf 0, \qquad \mathrm{half}(\mathop{\textsf{ev-ss}}\nolimits_{n}(D)) := \mathsf S\ \mathrm{half}(D).$$

Applied to the derivation of Example 1.25, it yields
$\mathrm{half}(\mathop{\textsf{ev-ss}}\nolimits_{2}(\mathop{\textsf{ev-ss}}\nolimits_{\mathsf 0}(\textsf{ev-z}()))) \equiv \mathsf S\ (\mathsf S\ \mathsf 0) \equiv 2,$
and indeed $4 \equiv 2 + 2.$

This is a first glimpse of the subject of this text. Under P1, a proof of an
existential statement is a method for computing a witness, and a proof by
induction is a program defined by recursion. Chapter 5 makes the analogous
statement precise for object-level proofs and terms, and proves it.

**Example 1.31 (a non-derivable judgment).** The judgment $1\ \mathsf{even}$
is not derivable in $\mathcal R_{\mathrm{ev}}.$

*Proof.* Suppose it is derivable. By inversion (Lemma 1.28), some instance of a
rule of $\mathcal R_{\mathrm{ev}}$ has conclusion
$1\ \mathsf{even} \equiv \mathsf S\ \mathsf 0\ \mathsf{even}.$

- If the instance is of $\textsf{ev-z},$ then
  $\mathsf 0\ \mathsf{even} \equiv \mathsf S\ \mathsf 0\ \mathsf{even},$
  so $\mathsf 0 \equiv \mathsf S\ \mathsf 0$ by F3 for $\mathsf{even},$
  contradicting F2 for $\mathbb N.$
- If it is of $\textsf{ev-ss},$ with some numeral $n$ as the value of its
  metavariable, then
  $\mathsf S\ (\mathsf S\ n)\ \mathsf{even} \equiv \mathsf S\ \mathsf 0\ \mathsf{even},$
  so $\mathsf S\ (\mathsf S\ n) \equiv \mathsf S\ \mathsf 0$ by F3 for
  $\mathsf{even},$ and $\mathsf S\ n \equiv \mathsf 0$ by F3 for
  $\mathsf S,$ contradicting F2 for $\mathbb N.$

Both cases are absurd, so $1\ \mathsf{even}$ is not derivable. ∎

This proof derives absurdity from an assumption, so it establishes a negation,
which is constructive (P1).

**Theorem 1.32.** For all $A \in \mathit{Form}$ and $\Gamma, \Delta \in \mathit{Ctx}$:
if $A \in \Gamma$ holds, then $A \in \Gamma \mathbin{+\negthinspace\negthinspace+} \Delta$ holds.

*Proof.* Fix $A$ and $\Gamma,$ and assume $A \in \Gamma$ holds. We prove that
$A \in \Gamma \mathbin{+\negthinspace\negthinspace+} \Delta$ holds for all $\Delta,$ by structural
induction on $\Delta.$

- *Case* $\Delta \equiv \cdot.$ $\Gamma \mathbin{+\negthinspace\negthinspace+} \cdot \equiv \Gamma$ by
  Definition 1.18, and $A \in \Gamma$ holds by assumption.
- *Case* $\Delta \equiv \Delta', B,$ with the induction hypothesis that
  $A \in \Gamma \mathbin{+\negthinspace\negthinspace+} \Delta'$ holds. Rule $\textsf{there}$ gives
  $A \in (\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta'), B,$ and
  $(\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta'), B \equiv \Gamma \mathbin{+\negthinspace\negthinspace+} (\Delta', B)$
  by Definition 1.18. ∎

The proof is by induction on $\Delta,$ not on the derivation of $A \in \Gamma,$
which it never inspects. Theorem 1.32 is a miniature *weakening* lemma:
enlarging a context preserves what holds in it. Weakening for typing and
provability (Chapters 2 and 4) is proved by rule induction instead, because
there the judgment's derivation must be rebuilt.

## 1.9 Derivable and admissible rules

A rule that is not in $\mathcal R$ may still be *valid* for $\mathcal R$ in
two different senses. The difference recurs throughout the text.

In the first sense, the conclusion of the rule can be derived *from* its
premises. To define this we might add the premises to $\mathcal R$ as axioms. But
then the rule set would vary with the premises, which §1.4 does not allow.
Instead, we define one further rule set $\mathcal R^{h},$ whose judgments carry a
list of hypotheses with them.

**Definition 1.33 (derivability from hypotheses).** Let $\mathcal R$ be a rule
set over $\mathit{Judg}.$

1. The class $\mathit{Judgs}$ of *lists of judgments* is given by
   $H ::= \cdot \mid H, J,$ where $J$ is of class $\mathit{Judg}.$ We write these
   lists like contexts, but their constructors are officially new symbols.
2. The function
   $\mathrm{occ} : \mathit{Judg} \times \mathit{Judgs} \to \mathit{Bool}$ is
   defined by recursion on the list. We put
   $\mathrm{occ}(J, \cdot) := \mathsf{ff}.$ We put
   $\mathrm{occ}(J, (H, K)) := \mathsf{tt}$ if $J \equiv K$ or
   $\mathrm{occ}(J, H) \equiv \mathsf{tt},$ and $\mathsf{ff}$ otherwise. The
   judgment $J$ ***occurs in*** $H$ if $\mathrm{occ}(J, H) \equiv \mathsf{tt}.$
3. The class $\mathit{Judg}^{h}$ has the single constructor
   $\Vdash : \mathit{Judgs} \times \mathit{Judg} \to \mathit{Judg}^{h}.$ We read
   $H \Vdash J$ as "from the hypotheses $H$ follows $J$". The classes
   $\mathit{Judgs}$ and $\mathit{Judg}^{h}$ depend only on $\mathit{Judg}.$ They are
   introduced once, and all rule sets over $\mathit{Judg}$ share them.
4. The rule set $\mathcal R^{h}$ over $\mathit{Judg}^{h}$ has the rule

   $$\dfrac{}{H \Vdash J}\ (\textsf{hyp}) \quad \text{with the side condition that } J \text{ occurs in } H$$

   and, for each rule $\rho$ of $\mathcal R$ with premises $P_1, \dots, P_k$ and
   conclusion $P,$ the rule

   $$\dfrac{H \Vdash P_1 \quad \cdots \quad H \Vdash P_k}{H \Vdash P}\ (\rho^{h}),$$

   whose metavariables are $H$ and those of $\rho,$ and whose side condition is
   that of $\rho.$
5. A judgment $J$ is ***derivable from*** $J_1, \dots, J_k$ in $\mathcal R$ if
   $(\cdot, J_1, \dots, J_k) \Vdash J$ is derivable in $\mathcal R^{h}.$

In a derivation over $\mathcal R^{h},$ the hypotheses may thus be used as leaves.
Since $\mathcal R^{h}$ is a rule set like any other, rule induction and inversion
apply to it. It is written down once for each $\mathcal R,$ and the hypotheses are
objects over which we can quantify.

**Definition 1.34 (derivable and admissible rules).** Let $\mathcal R$ be a
rule set over $\mathit{Judg}$ and $\rho$ a rule over $\mathit{Judg},$ not
necessarily in $\mathcal R.$

1. $\rho$ is ***derivable*** in $\mathcal R$ if, for every instance of $\rho$
   with premises $J_1, \dots, J_k$ and conclusion $J,$ the judgment $J$ is
   derivable from $J_1, \dots, J_k$ in $\mathcal R.$
2. $\rho$ is ***admissible*** in $\mathcal R$ if, for every instance of $\rho$
   with premises $J_1, \dots, J_k$ and conclusion $J$: if each $J_i$ is
   derivable in $\mathcal R,$ then $J$ is derivable in $\mathcal R.$

For rule sets $\mathcal R$ and $\mathcal R'$ over the same class
$\mathit{Judg},$ write
$\mathcal R \subseteq \mathcal R'$ if every rule of $\mathcal R$ is a rule
of $\mathcal R'.$

**Lemma 1.35.**

1. *(Monotonicity.)* If $\mathcal R \subseteq \mathcal R',$ then every judgment
   derivable in $\mathcal R$ is derivable in $\mathcal R'.$
2. *(Discharging hypotheses.)* If $J$ is derivable from $J_1, \dots, J_k$ in
   $\mathcal R$ and each $J_i$ is derivable in $\mathcal R,$ then $J$ is
   derivable in $\mathcal R.$
3. If $\rho$ is derivable in $\mathcal R$ and $\mathcal R \subseteq \mathcal R',$
   then $\rho$ is derivable in $\mathcal R'$ and admissible in $\mathcal R'.$
   In particular, a rule derivable in $\mathcal R$ is admissible in
   $\mathcal R.$

*Proof.*

1. By rule induction over $\mathcal R$ (Theorem 1.27), with
   $\varphi(J) := J$ is derivable in $\mathcal R'.$ Take an instance of a rule
   $\rho$ of $\mathcal R$ whose premises are all derivable in $\mathcal R'.$ The
   rule $\rho$ also belongs to $\mathcal R',$ so this is an instance of a rule of
   $\mathcal R'.$ The derivable judgments are closed under the rules (§1.7), so
   its conclusion is derivable in $\mathcal R'.$
2. We prove, by rule induction over $\mathcal R^{h},$ that every derivable
   judgment $H \Vdash J$ has the property

   $$\varphi(H \Vdash J) := \textit{if every }\text{judgment that occurs in } H \text{ is derivable in } \mathcal R, \textit{ then } J \text{ is derivable in } \mathcal R.$$

   - *Case* $\textsf{hyp}.$ The side condition says that $J$ occurs in $H.$ So if
     every judgment that occurs in $H$ is derivable in $\mathcal R,$ then $J$ is.
   - *Case* $\rho^{h},$ with premises $H \Vdash J_1, \dots, H \Vdash J_k$ and
     conclusion $H \Vdash J,$ where $J_1, \dots, J_k$ and $J$ are the premises and
     the conclusion of an instance of $\rho.$ Suppose that every judgment that
     occurs in $H$ is derivable in $\mathcal R.$ By the induction hypotheses,
     each $J_i$ is derivable in $\mathcal R.$ By $\rho,$ so is $J.$

   Now let $H$ be the list $\cdot, J_1, \dots, J_k$ of the statement. By the
   clauses for $\mathrm{occ},$ a judgment that occurs in $H$ is identical to some
   $J_i,$ so it is derivable in $\mathcal R$ by assumption. Since $H \Vdash J$ is
   derivable in $\mathcal R^{h},$ the property gives that $J$ is derivable in
   $\mathcal R.$
3. Take an instance of $\rho$ with premises $J_1, \dots, J_k$ and
   conclusion $J.$ By hypothesis, $(\cdot, J_1, \dots, J_k) \Vdash J$ is derivable
   in $\mathcal R^{h}.$ Every rule of $\mathcal R^{h}$ is a rule of
   $\mathcal R'^{h},$ by item 4 of Definition 1.33, so part 1 makes this judgment
   derivable in $\mathcal R'^{h}.$ Hence $\rho$ is derivable in $\mathcal R'.$ If
   moreover each $J_i$ is derivable in $\mathcal R',$ part 2 makes $J$ derivable
   in $\mathcal R',$ so $\rho$ is admissible in $\mathcal R'.$ The last sentence
   is the case $\mathcal R' := \mathcal R.$ ∎

> **Strength note (Lemma 1.35).** Constructive. Parts 1 and 2 are instances of rule
> induction.

So a derivable rule survives every extension of the rule set. An admissible
rule need not, as the next theorem shows.

**Theorem 1.36.** In $\mathcal R_{\mathrm{ev}},$ consider the rules

$$\dfrac{n\ \mathsf{even}}{\mathsf S\ (\mathsf S\ (\mathsf S\ (\mathsf S\ n)))\ \mathsf{even}}\ (\textsf{ev-4}) \qquad\qquad \dfrac{\mathsf S\ (\mathsf S\ n)\ \mathsf{even}}{n\ \mathsf{even}}\ (\textsf{ev-inv})$$

1. $\textsf{ev-4}$ is derivable in $\mathcal R_{\mathrm{ev}}.$
2. $\textsf{ev-inv}$ is admissible in $\mathcal R_{\mathrm{ev}}.$
3. $\textsf{ev-inv}$ is not derivable in $\mathcal R_{\mathrm{ev}}.$

*Proof.*

1. Fix $n$ and let $H$ be the list $\cdot, n\ \mathsf{even}.$ Then

   $$\dfrac{\dfrac{\dfrac{}{H \Vdash n\ \mathsf{even}}\ (\textsf{hyp})}{H \Vdash \mathsf S\ (\mathsf S\ n)\ \mathsf{even}}\ (\textsf{ev-ss}^{h})}{H \Vdash \mathsf S\ (\mathsf S\ (\mathsf S\ (\mathsf S\ n)))\ \mathsf{even}}\ (\textsf{ev-ss}^{h})$$

   is a derivation over $\mathcal R_{\mathrm{ev}}^{h}.$ So the conclusion of
   $\textsf{ev-4}$ is derivable from its premise.
2. Fix $n$ and suppose $\mathsf S\ (\mathsf S\ n)\ \mathsf{even}$ is derivable.
   By inversion, some instance of a rule of $\mathcal R_{\mathrm{ev}}$ with
   derivable premises has conclusion $\mathsf S\ (\mathsf S\ n)\ \mathsf{even}.$
   - It cannot be $\textsf{ev-z}$: by F3 for $\mathsf{even},$ that would need
     $\mathsf 0 \equiv \mathsf S\ (\mathsf S\ n),$ contradicting F2.
   - If it is $\textsf{ev-ss}$ with metavariable value $m,$ then
     $\mathsf S\ (\mathsf S\ m) \equiv \mathsf S\ (\mathsf S\ n)$ by F3
     for $\mathsf{even},$ so $m \equiv n$ by F3 for $\mathsf S,$
     twice. Its premise $m\ \mathsf{even}$ is derivable, so $n\ \mathsf{even}$
     is derivable by substitutivity.
3. Let $\mathcal R'$ be $\mathcal R_{\mathrm{ev}}$ extended with the axiom

   $$\dfrac{}{3\ \mathsf{even}}\ (\textsf{ev-3}).$$

   Suppose $\textsf{ev-inv}$ were derivable in $\mathcal R_{\mathrm{ev}}.$ By
   Lemma 1.35(3), it would be admissible in $\mathcal R'.$ Its instance with
   $n := 1$ has premise $3\ \mathsf{even},$ which is derivable in $\mathcal R'$
   by $\textsf{ev-3},$ so $1\ \mathsf{even}$ would be derivable in
   $\mathcal R'.$ By inversion in $\mathcal R',$ some instance of a rule of
   $\mathcal R'$ would have conclusion $1\ \mathsf{even}.$ The cases
   $\textsf{ev-z}$ and $\textsf{ev-ss}$ are excluded exactly as in
   Example 1.31. For $\textsf{ev-3},$ F3 for $\mathsf{even}$ would give
   $3 \equiv 1,$ and then
   $\mathsf S\ (\mathsf S\ \mathsf 0) \equiv \mathsf 0$ by F3 for
   $\mathsf S,$ contradicting F2. This is absurd, so
   $\textsf{ev-inv}$ is not derivable in $\mathcal R_{\mathrm{ev}}.$ ∎

> **Strength note (Theorem 1.36).** Constructive. Part 3 proves a negation by
> deriving absurdity, which P1 permits.

**Why the distinction matters.** A derivable rule is justified by derivations
from its premises, and these stay available when rules are added over the same
judgments (Lemma 1.35). An admissible rule is justified by an argument over *all*
derivations, usually by rule induction or inversion, and that argument can fail
when rules are added. Weakening, substitution into terms, and cut in the sequent
calculus (Chapters 2 and 4 and Appendix A) are admissible rather than derivable.
That is why each extension of a system must re-prove them, and why the extension
chapters list the new cases.

One caution. Definition 1.34 asks for a derivation for each instance of the rule,
and different instances may need different derivations. For example, the rule
without premises whose conclusion is $k + k\ \mathsf{even}$ is derivable in
$\mathcal R_{\mathrm{ev}},$ but its derivations grow with $k,$ and that they exist
is proved by induction on $k.$ If a system is extended by enlarging its *classes*,
and not only its rule set, there are new instances to consider, and such a rule
has to be re-proved as well.

## 1.10 Summary

- The metalanguage is informal but precisely delimited. Its objects are strings of
  symbols, and among them the expressions given by inductive definitions. Its
  statements are those of Definition 1.4. Its principles are S1–S6 for strings, the three principles that come with each
  inductive definition, P1 (intuitionistic first-order logic with identity), P2
  (definition of functions) and P3 (induction on the natural numbers). String
  induction, structural induction and rule induction are derived. The strength is that of
  Heyting arithmetic.
- Statements about all inductive definitions, or about all rule sets, are schemas:
  they give one theorem for each definition that is written down.
- Formal systems are rule sets, and a judgment holds when it has a derivation,
  a finite tree that can be checked mechanically.
- Rule induction (Theorem 1.27) and inversion (Lemma 1.28) are the two ways of
  reasoning about all derivations.
- Derivable rules survive extension of the rule set. Admissible rules need not
  (Theorem 1.36).

## Sources

The ingredients of this chapter are standard, but their combination is not taken
from a single source.

- S. Feferman, "Finitary inductively presented logics", in *Logic Colloquium '88*,
  North-Holland, 1989, pp. 191–220. It presents a formal theory, FS₀, with the
  same purpose as our metalanguage. Its atomic statements are also identities and
  membership statements, and its inductively generated classes also satisfy a
  formation and an induction principle. The main differences are these. Its objects
  are binary trees, its logic is classical, and it has variables for classes and
  functions. Its functions are defined by primitive recursion only. It assumes
  induction for every inductively generated class, where we derive it from induction
  on the natural numbers. And its induction is restricted to classes, which makes it
  weaker: it has the strength of primitive recursive arithmetic.
- J. Corcoran, W. Frank and M. Maloney, "String theory", *Journal of Symbolic
  Logic* 39 (1974), pp. 625–637. It compares axiom systems for strings that go
  back to Tarski and Hermes.
- R. Harper, *Practical Foundations for Programming Languages*, Cambridge
  University Press, Chapters 2 and 3. It treats judgments, rules, rule induction,
  and derivable and admissible rules, as in §1.7–§1.9. It defines derivable rules by
  adding the premises to the rule set as axioms, where we use Definition 1.33.

## Exercises

Solutions are in Appendix D.

**Exercise 1.1.** Prove by structural induction that identity on $\mathit{Form}$ is
decidable: for all $A, B \in \mathit{Form},$ $A \equiv B$ or $A \not\equiv B.$ You may use
Theorem 1.21.

**Exercise 1.2.** Prove that $\mathsf 0 + n \equiv n$ and
$m + n \equiv n + m$ for all $m, n \in \mathbb N.$ State which induction
hypotheses each proof uses.

**Exercise 1.3.** Prove that $(k + m) + n \equiv k + (m + n),$ and then that
$\mathrm{length}(\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta) \equiv \mathrm{length}(\Gamma) + \mathrm{length}(\Delta).$

**Exercise 1.4.** Define $\mathrm{size} : \mathit{Form} \to \mathbb N,$ the
number of occurrences of atoms and of $\to$ in a formula (an atom $p_n$ counts
once, whatever $n$ is), by structural recursion. Prove that
$\mathrm{size}(A) \equiv \mathrm{atoms}(A) + \mathrm{arrows}(A).$

**Exercise 1.5.** The judgment form $m \le n$ ($m, n \in \mathbb N$) has the
rules

$$\dfrac{}{n \le n}\ (\textsf{le-refl}) \qquad\qquad \dfrac{m \le n}{m \le \mathsf S\ n}\ (\textsf{le-s})$$

1. Prove that $\mathsf 0 \le n$ holds for every $n.$
2. Prove that the rule with premises $k \le m$ and $m \le n$ and conclusion
   $k \le n$ is admissible.
3. Prove that $\mathsf S\ \mathsf 0 \le \mathsf 0$ is not derivable.

**Exercise 1.6.** List every derivation of $p_0 \in p_0, p_0,$ and prove that
there are no others.

**Exercise 1.7.** Consider the rule with premise $A \in \Gamma, B$ and
conclusion $A \in \Gamma.$

1. Prove that it is not admissible in $\mathcal R_{\in}.$
2. Prove that it becomes admissible when given the side condition
   $A \not\equiv B.$ Explain why the side condition is decidable.

**Exercise 1.8.** For each use of F1, F2 and F3 in Example 1.31 and in
Theorem 1.36, say which fact is used about which constructor.

## In Lean 4

*This section illustrates the chapter; it proves nothing that the chapter
relies on.* Lean's foundation is a dependent type theory with a hierarchy of
universes, an impredicative universe `Prop` of propositions, and optional
classical axioms. It is a much stronger metatheory than the one of §1.4.
Chapter 9 surveys it.

The module `lean/CurryHoward/Ch01.lean` mirrors the chapter as follows.

- An `inductive` declaration is an inductive definition in the sense of
  Definition 1.6, except that Lean's terms are not strings: Lean takes the
  constructors as primitive. It derives distinctness (F2, `N.noConfusion`) and
  injectivity (F3, `N.succ.inj`) automatically from the recursion principle of
  the type, not from a splitting lemma like Lemma 1.14.
- Functions defined by pattern matching with recursive calls on immediate
  subterms are structural recursion (P2), and the `induction` tactic is
  structural induction.
- The judgment $n\ \mathsf{even}$ becomes `Even : Nat → Prop`, with one
  constructor per rule. A proof of `Even n` records only *that* the judgment
  holds. Lean's `Nat` is defined by the same two constructors as
  Definition 1.10, and `n + 2` reduces to `Nat.succ (Nat.succ n)`. The module
  uses `Nat` from `Form` onward so that the `omega` tactic can discharge
  arithmetic.
- `EvenDer : Nat → Type` has the same constructors, but lives in `Type`, so
  its elements are data. They are the derivations of Definition 1.23, and
  `EvenDer.half` is the function of Example 1.30.
- The `cases` tactic performs inversion (Lemma 1.28). In `not_even_one`, Lean
  finds that no constructor of `Even` can conclude `Even 1` and closes the
  goal, as in Example 1.31.
- `#print axioms` reports that none of these theorems uses `Classical.choice`.
  A few depend on `propext` or `Quot.sound`, which the `simp`, `omega` and
  `cases` tactics introduce.

```lean
/-!
# Chapter 01 — Metatheory and inductive definitions

Illustrations for `docs/01-metatheory-and-inductive-definitions.md`.
Lean's own foundation is far stronger than the metatheory of the chapter,
so nothing here replaces the proofs in the text.
-/

namespace CurryHoward.Ch01

/-! ## Natural numbers (Definition 1.10) -/

inductive N where
  | zero : N
  | succ : N → N
  deriving DecidableEq, Repr

namespace N

/-- Addition by structural recursion on the second argument (Definition 1.16). -/
def add : N → N → N
  | m, zero => m
  | m, succ n => succ (add m n)

/-- Distinctness and injectivity come with every inductive type. -/
example (n : N) : zero ≠ succ n := N.noConfusion

example (m n : N) (h : succ m = succ n) : m = n := N.succ.inj h

/-- Lemma 1.19. -/
theorem succ_add (m n : N) : add (succ m) n = succ (add m n) := by
  induction n with
  | zero => rfl
  | succ n ih => show succ (add (succ m) n) = succ (succ (add m n)); rw [ih]

end N

/-! ## Implicational formulas (Definition 1.11) -/

inductive Form where
  | atom : Nat → Form
  | imp : Form → Form → Form
  deriving DecidableEq, Repr

namespace Form

/-- Number of atom occurrences (Definition 1.17). -/
def atoms : Form → Nat
  | atom _ => 1
  | imp a b => atoms a + atoms b

/-- Number of implication occurrences (Definition 1.17). -/
def arrows : Form → Nat
  | atom _ => 0
  | imp a b => arrows a + arrows b + 1

/-- Theorem 1.20, by structural induction. -/
theorem atoms_eq_arrows_succ (a : Form) : atoms a = arrows a + 1 := by
  induction a with
  | atom _ => rfl
  | imp a b iha ihb => simp only [atoms, arrows, iha, ihb]; omega

end Form

/-! ## The judgment `n even` (Definition 1.24)

Lean's `Prop` records only *that* a judgment holds. -/

inductive Even : Nat → Prop where
  | zero : Even 0
  | ss {n : Nat} : Even n → Even (n + 2)

/-- Theorem 1.29, left to right, by rule induction. -/
theorem Even.double {n : Nat} (h : Even n) : ∃ k, n = k + k := by
  induction h with
  | zero => exact ⟨0, rfl⟩
  | ss _ ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 1, by omega⟩

/-- Theorem 1.29, right to left, by structural induction on `k`. -/
theorem even_double (k : Nat) : Even (k + k) := by
  induction k with
  | zero => exact Even.zero
  | succ k ih =>
    have h : k + 1 + (k + 1) = k + k + 2 := by omega
    rw [h]
    exact Even.ss ih

/-- Example 1.31: inversion shows that `1 even` has no derivation. -/
theorem not_even_one : ¬ Even 1 := by
  intro h
  cases h

/-- Theorem 1.36(1): the rule from `n even` to `n + 4 even` is derivable. The type
alone says only that the rule is admissible. That it is derivable shows in the
proof, which applies constructors to `h` and does not inspect it. -/
theorem Even.four {n : Nat} (h : Even n) : Even (n + 4) :=
  Even.ss (Even.ss h)

/-- Theorem 1.36(2): the rule from `n + 2 even` to `n even` is admissible. -/
theorem Even.inv {n : Nat} (h : Even (n + 2)) : Even n := by
  cases h with
  | ss h' => exact h'

/-! ## Derivations as objects (Definition 1.23)

In `Type` rather than `Prop`, a derivation is data that can be inspected. -/

inductive EvenDer : Nat → Type where
  | zero : EvenDer 0
  | ss {n : Nat} : EvenDer n → EvenDer (n + 2)

/-- The number of rule instances in a derivation. -/
def EvenDer.size : {n : Nat} → EvenDer n → Nat
  | _, .zero => 1
  | _, .ss d => d.size + 1

/-- The derivation of `4 even` from Example 1.25. -/
def fourEven : EvenDer 4 := .ss (.ss .zero)

example : fourEven.size = 3 := rfl

/-- The algorithm inside the proof of Theorem 1.29 (Example 1.30): a
derivation of `n even` yields the `k` with `n = k + k`. -/
def EvenDer.half : {n : Nat} → EvenDer n → Nat
  | _, .zero => 0
  | _, .ss d => d.half + 1

example : fourEven.half = 2 := rfl

/-! ## Contexts and membership (Definitions 1.12 and 1.26) -/

inductive Ctx where
  | empty : Ctx
  | snoc : Ctx → Form → Ctx

namespace Ctx

/-- Concatenation, by recursion on the second argument (Definition 1.18). -/
def append : Ctx → Ctx → Ctx
  | g, empty => g
  | g, snoc d b => snoc (append g d) b

end Ctx

inductive Mem : Form → Ctx → Prop where
  | here {g : Ctx} {a : Form} : Mem a (Ctx.snoc g a)
  | there {g : Ctx} {a b : Form} : Mem a g → Mem a (Ctx.snoc g b)

/-- Theorem 1.32, by structural induction on `d`. -/
theorem Mem.append_right {a : Form} {g : Ctx} (h : Mem a g) :
    ∀ d : Ctx, Mem a (Ctx.append g d) := by
  intro d
  induction d with
  | empty => exact h
  | snoc d _ ih => exact Mem.there ih

end CurryHoward.Ch01
```
