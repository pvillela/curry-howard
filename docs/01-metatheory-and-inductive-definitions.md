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
about (§1.3) and the principles we reason with (§1.4). It then develops three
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
restricted as described in §1.4.

Consider the sentence "the formula $p_0 \to p_0$ is derivable". The string
$p_0 \to p_0$ belongs to the object language. The sentence as a whole, which
asserts something about that formula, belongs to the metalanguage. Here the
object language is *mentioned*: it is talked about, not used to make an
assertion.

**Metavariables.** Letters such as $A,$ $B,$ $C$ (ranging over formulas),
$m,$ $n,$ $k$ (ranging over natural numbers) and $\Gamma,$ $\Delta$ (ranging
over contexts) are ***metavariables***. They belong to the metalanguage and stand
for arbitrary objects of the stated kind. They are never symbols of an object
language. So "for every formula $A,$ $A \to A$ is derivable" is a single
metalanguage statement about infinitely many object-language formulas.

**Connectives at two levels.** Object languages in this text have their own
connectives: $\to,$ and later $\wedge,$ $\vee,$ $\top,$ $\bot,$ $\neg,$
$\forall,$ $\exists.$ Negation is not a primitive connective: Chapter 2
defines $\neg A$ as an abbreviation for $A \to \bot.$ To keep the two levels
apart, metalanguage reasoning uses words ("and", "or", "not", "for all",
"there exists") or the symbols $\Rightarrow$ (implies) and $\Leftrightarrow$
(if and only if). Metalanguage "not" is likewise defined rather than
primitive (§1.4, P1). The object-level $\to$ never means "implies" in the
metalanguage, and the object-level $\neg$ never means "not".

**Identity.** For objects $s$ and $t$ of the same kind, $s \equiv t$ means
that $s$ and $t$ are *the same object*: the same string of symbols (§1.3). We write
$s \not\equiv t$ for "not $s \equiv t$". The symbol $:=$ marks a definition: its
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
  sense explained in §1.4.
- (b) **Its reasoning principles** are exactly P1–P3 of §1.4, together with
  rule induction, which §1.8 derives from them.
- (c) **Its notions** are the primitive ones of (a) and (b) together with
  notions explicitly defined in this text.
- (d) **Departures from (b)** are flagged where they occur, with the marker
  **(classical)** for any classical step and a strength note for any step
  needing more than (b).

A proof in this text is correct if it uses nothing outside (a)–(c) without the
flag of (d). That criterion is what replaces the background set theory of a
conventional text.

## 1.3 The objects: symbols, strings and expressions

**Why not sets.** A conventional text would say "let $\mathit{Form}$ be the
least set of strings closed under the following clauses" and rely on
Zermelo–Fraenkel set theory with choice (ZFC) for the existence of that set.
That would place a powerful formal theory in the background of a work whose
purpose is to build formal systems from nothing, and the theory's own
consistency is not provable by elementary means. We do without it. We keep
the strings and drop the sets.

There is one basic notion, *string over an alphabet* (Definition 1.1), and it
is used twice, with two separate alphabets. Strings of *class symbols* serve as
signatures (Definition 1.2). Strings of *constructor symbols* serve as
expressions (Definition 1.4). An inductive definition (Definition 1.3) links the
two by giving each constructor symbol a signature.

### Symbols and strings

**Definition 1.1 (symbols and strings).** A ***symbol*** is a mark that can be
recognized and told apart from every other symbol. A ***string*** is a finite
sequence of symbols written one after another. The ***empty string***, which has no
symbols, is written $\varepsilon.$ The ***concatenation*** of strings $v$ and $w,$
written $v\ w,$ is $v$ followed by $w.$ A single symbol also counts as a string.
An ***alphabet*** is a finite list of distinct symbols. A ***string over*** an alphabet
is a string in which every symbol belongs to that alphabet.

Symbols and strings are the primitive notions of the metatheory: Definition 1.1
explains them but does not reduce them to anything simpler. What we assume about
them is exactly this:

- **(S1)** Concatenation is associative, and
  $\varepsilon\ w \equiv w \equiv w\ \varepsilon.$
- **(S2)** If $a$ and $b$ are symbols and $a\ v \equiv b\ w,$ then $a$ and $b$
  are the same symbol and $v \equiv w.$
- **(S3)** Every string is either $\varepsilon$ or of the form $a\ v,$ where $a$
  is a symbol and $v$ is a string. No string is both.
- **(S4)** Any two symbols $a$ and $b$ are either the same or different:
  $a \equiv b$ or $a \not\equiv b.$

By S1, a concatenation of several strings can be written without brackets. By
S2 and S3, a nonempty string splits in exactly one way into its first symbol and
the rest.

### An example: numerals

Usually only some of the strings over an alphabet are of interest, and we need a
way to say which. Take the two symbols $\mathsf{0}$ and $\mathsf{S},$ and call
a string a ***numeral*** if it can be formed by these two rules:

- $\mathsf{0}$ is a numeral.
- If $n$ is a numeral, then $\mathsf{S}\ n$ is a numeral.

So $\mathsf{0},$ $\mathsf{S}\ \mathsf{0}$ and
$\mathsf{S}\ \mathsf{S}\ \mathsf{0}$ are numerals, but $\mathsf{S}$ and
$\mathsf{0}\ \mathsf{S}$ are not. Three pieces of information fix these rules:

1. a symbol naming the kind of string being described; let it be
   $\mathbb{N},$ for "numeral";
2. the symbols that can start such a string ($\mathsf{0}$ and $\mathsf{S}$);
3. for each of those symbols, what kind of string results (a numeral, in both
   cases) and what must follow the symbol (nothing after $\mathsf{0},$ one
   numeral after $\mathsf{S}$).

Item 3 can itself be written as a string over the alphabet consisting of the one
symbol $\mathbb{N}.$ Write the kind of the result first, and then the kinds of
whatever must follow. For $\mathsf{0}$ this gives the string $\mathbb{N},$ and
for $\mathsf{S}$ it gives the string $\mathbb{N}\ \mathbb{N}.$ Such strings are
called signatures.

### Signatures

**Definition 1.2 (signatures).** Let an alphabet be given, whose symbols we call
***class symbols***. Each class symbol will name a kind of expression, called a
*class* (Definition 1.5). A ***signature*** over this alphabet is any nonempty string over
it. Its first symbol is called the ***result class***, and the symbols after the
first, in order, are called the ***argument classes***. The ***arity*** of a signature
is the number of its argument classes, which may be zero.

So a signature is a string $s\ s_1 \cdots s_k$ of class symbols. We display it in
the customary way, as

$$s_1 \times \dots \times s_k \to s,$$

or as just $s$ when there are no argument classes. The marks $\times$ and $\to$
belong to this display only. They are not symbols of the signature, and they do
not presuppose products, functions or sets.

Definition 1.2 needs no rules for generating signatures: every nonempty string of
class symbols is one. By S2 and S3, a signature determines its result class and its
argument classes.

### Inductive definitions

**Definition 1.3 (inductive definition).** An ***inductive definition*** consists of

1. an alphabet of new class symbols, the ***classes being defined***;
2. an alphabet of new ***constructor symbols***, or ***constructors*** for short; and
3. for each constructor, one signature over the alphabet of all class symbols
   introduced so far, in this and earlier inductive definitions. Its result
   class must be one of the classes being defined.

Here *new* means that the symbol is not a class symbol or a constructor symbol
of any earlier inductive definition. The class symbols and the constructor
symbols of one definition must also be different from each other. So every
constructor belongs to exactly one inductive definition and has exactly one
signature.

We write $c : s_1 \times \dots \times s_k \to s$ to say that the constructor $c$
is given the signature displayed on the right. The ***arity*** of $c$ is the arity of
its signature. A ***constant*** is a constructor of arity $0.$

*Example.* The inductive definition of numerals has the class alphabet
$\mathbb{N}$ and the constructor alphabet $\mathsf{0}, \mathsf{S},$ with these
signatures:

| Constructor | Signature, as a string | Displayed as |
|---|---|---|
| $\mathsf{0}$ | $\mathbb{N}$ | $\mathsf{0} : \mathbb{N}$ |
| $\mathsf{S}$ | $\mathbb{N}\ \mathbb{N}$ | $\mathsf{S} : \mathbb{N} \to \mathbb{N}$ |

The first says that $\mathsf{0}$ results in a numeral and is followed by nothing,
so $\mathsf{0}$ is a constant. The second says that $\mathsf{S}$ results in a
numeral and must be followed by one numeral.

**Why alphabets are finite.** By Definition 1.1, an inductive definition has
only finitely many constructors. This keeps definitions and proofs finite:
structural recursion (P2) needs one clause per constructor, and structural
induction (P3) one case per constructor. It also avoids a circularity. An
infinite alphabet would have to be specified by some indexing, normally by the
natural numbers, but here the natural numbers are themselves strings over an
alphabet.

Little is lost, because an infinite family of symbols can be *encoded* by one
constructor with a numeral as argument. Definition 1.8 obtains infinitely many
atoms $p_0, p_1, p_2, \dots$ in this way: officially, $p_2$ is not a symbol but
the string $p\ \mathsf{S}\ \mathsf{S}\ \mathsf{0}.$ What cannot be obtained is an
uncountable family, such as one constant for each real number. This text has no
use for one. The restriction applies to each inductive definition separately:
later definitions may always introduce new symbols.

### Expressions

Signatures are strings of class symbols. Expressions are strings of constructor
symbols. Unlike signatures, not every such string is acceptable: the signatures
determine which ones are.

**Definition 1.4 (expressions).** Let an inductive definition be given. Its
***expressions*** are the strings of constructor symbols that can be formed by
finitely many applications of the following ***formation rule***:

> If $c : s_1 \times \dots \times s_k \to s$ is a constructor, and
> $t_1, \dots, t_k$ are already-formed expressions of classes
> $s_1, \dots, s_k$ respectively, then the string $c\ t_1 \cdots t_k$ is an
> expression of class $s.$

When $s_i$ is a class from an earlier inductive definition, its expressions are
those of that earlier definition. So an expression may contain constructors of
earlier definitions as well as those of the present one.

Forming an expression starts with constants, or with constructors whose
arguments all come from earlier classes, because these need no previously formed
expressions of the classes being defined. For example,
$\mathsf{S}\ \mathsf{S}\ \mathsf{0}$ is formed in three steps: $\mathsf{0},$
then $\mathsf{S}\ \mathsf{0},$ then $\mathsf{S}\ \mathsf{S}\ \mathsf{0}.$

**Definition 1.5 (syntactic classes).** Let $s$ be a class symbol. The expressions
of class $s$ form a ***syntactic class***, or ***class*** for short, which is
named by $s.$ An expression $t$ of class $s$ is also called an
***object of class*** $s.$

The word "form" does not assume that the expressions of class $s$ have been
collected into a completed whole. To say that $t$ belongs to the class $s$ means
only that $t$ is an expression of class $s,$ in the sense of Definition 1.4. In
logic, classes used in this way are often called ***sorts***, which is the
origin of the term "many-sorted" in §1.4.

**Every expression has exactly one class.** By the formation rule, the class of
an expression is the result class of its first symbol. By S2 a string has only
one first symbol, and that symbol has only one
signature, so the class can be read off the expression itself.

**Classes are closed.** The inductive definition that introduces a class gives
all of its constructors, once and for all. No later definition can add one,
because by Definition 1.3 the result class of a constructor must be one of the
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

**Definition 1.6 (parts of an expression).** Let $c\ t_1 \cdots t_k$ be an
expression formed from the constructor $c$ and the expressions
$t_1, \dots, t_k.$ Its ***root*** is $c,$ the leftmost symbol. Its ***immediate
subexpressions*** are $t_1, \dots, t_k.$

We usually write $c(t_1, \dots, t_k)$ for the string $c\ t_1 \cdots t_k.$ The
parentheses and commas are notation for the reader. They are not symbols of
the string.

Definition 1.6 speaks of *the* immediate subexpressions, so it needs the string
to determine them. Property F3 below says that it does.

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

These are not further assumptions. F1 restates the formation rule: the last
application of the rule gives $c$ and $t_1, \dots, t_k.$ F2 and F3 are proved
in §1.4 (Theorem 1.12), once the induction principle P3 is available.

**Why fixed arities matter.** F3 says that a string without any brackets
determines where each argument ends. This depends on every constructor having
one fixed arity. Suppose $a$ were a constant and a symbol $f$ could take either
one or two arguments. Then the string $f\ f\ a\ a$ could be read both as
$f(f(a), a)$ and as $f(f(a, a)).$

**Parsing.** F1–F3 say that the root and the immediate subexpressions of an
expression are unique. They can also be found mechanically. The root is the
first symbol, and its arity $k$ says how many subexpressions follow it. To find
where a subexpression ends, read symbols from left to right, keeping a counter
of how many expressions are still needed:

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

The method is an aid to the reader, and nothing in the formal development depends
on it. Why the counter stops in the right place is explained after Theorem 1.12.

### Trees and notation

**Expressions as trees.** By F1–F3, an expression determines its root and its
immediate subexpressions, which determine theirs in turn. So an expression can
be pictured as a finite tree, with each constructor drawn above its arguments.
When we call an expression, and in particular a derivation (§1.7), a ***tree***, we
mean this picture. Trees are not a second kind of object.

**Grammars.** We usually write an inductive definition as a BNF grammar. For
example, the definition of $\mathbb{N}$ is written

$$n ::= \mathsf{0} \mid \mathsf{S}\ n.$$

The letter $n$ on the left is a metavariable for expressions of the class being
defined. Each alternative on the right is one constructor, and the
metavariables in it show its argument classes. So this grammar has the two
constructors $\mathsf{0} : \mathbb{N}$ and
$\mathsf{S} : \mathbb{N} \to \mathbb{N}.$

**Readable notation.** Grammars and later formulas use infix symbols, subscripts
and parentheses, because long strings in prefix form are hard to read. All of
this is notation for the official strings of Definition 1.4, and the conventions
on parentheses say which string is meant.

### The running examples

**Definition 1.7 (natural numbers).** The class $\mathbb{N}$ of ***natural
numbers*** is given by

$$n ::= \mathsf{0} \mid \mathsf{S}\ n,$$

that is, by a constant $\mathsf{0} : \mathbb{N}$ and a constructor
$\mathsf{S} : \mathbb{N} \to \mathbb{N}$ (***successor***). These are the numerals of
the example above, now given their official name. We use the usual digits as
abbreviations: $1 := \mathsf{S}\ \mathsf{0},$ $2 := \mathsf{S}\ (\mathsf{S}\ \mathsf{0}),$
$3 := \mathsf{S}\ 2,$ $4 := \mathsf{S}\ 3,$ and so on.

Note what Definition 1.7 does and does not say. It does not assert that a
completed infinite collection of natural numbers exists. It says what a
natural number is (an expression built from $\mathsf{0}$ and $\mathsf{S}$), and it
licenses statements of the form "for every natural number $n,$ …" to be
proved by the principles of §1.4.

**Definition 1.8 (implicational formulas).** The class $\mathit{Form}$ of
***implicational formulas*** is given by

$$A ::= p_n \mid A \to A \qquad (n \in \mathbb{N}).$$

There are two constructors. The first, $p : \mathbb{N} \to \mathit{Form},$
makes the ***atom*** $p_n$ from a natural number $n;$ this is how a class can have
infinitely many atoms with only finitely many constructors. The second,
$\to : \mathit{Form} \times \mathit{Form} \to \mathit{Form},$ makes the
***implication*** $A \to B$ from formulas $A$ and $B.$ Here the note $n \in \mathbb{N}$
says only that $n$ is an object of class $\mathbb{N};$ it does not refer to
set membership. Implication associates to the right, so $A \to B \to C$ is
notation for $A \to (B \to C),$ and outermost parentheses are omitted.

Officially, $p_n$ is the string $p\ n$ and $A \to B$ is the string
${\to}\ A\ B.$ For example, $(p_0 \to p_1) \to p_0$ is the string

$${\to}\ {\to}\ p\ \mathsf{0}\ p\ \mathsf{S}\ \mathsf{0}\ p\ \mathsf{0},$$

whereas $p_0 \to (p_1 \to p_0)$ is the different string

$${\to}\ p\ \mathsf{0}\ {\to}\ p\ \mathsf{S}\ \mathsf{0}\ p\ \mathsf{0}.$$

Chapter 2 extends $\mathit{Form}$ with further connectives, in the sense
explained after Definition 1.5: it defines a new class, which takes the place of
this one and keeps its name. Here
$\mathit{Form}$ serves as a running example.

**Definition 1.9 (contexts).** The class $\mathit{Ctx}$ of ***contexts*** is given
by

$$\Gamma ::= \cdot \mid \Gamma, A \qquad (A \in \mathit{Form}).$$

The constant $\cdot$ is the ***empty context***. The constructor
$(-,-) : \mathit{Ctx} \times \mathit{Form} \to \mathit{Ctx}$ extends a context
on the right by a formula. A context is thus a finite list of formulas, built
from the right end. We write $\cdot, A, B$ for $(\cdot, A), B,$ and we omit the
leading $\cdot$ when the context is nonempty, writing $A, B.$

## 1.4 The reasoning principles

The metalanguage uses exactly the following principles. Each later proof is
an application of them.

### P1. Intuitionistic many-sorted first-order logic with identity

The ***statements*** of the metalanguage are built from atomic statements using
"and", "or", "implies" ($\Rightarrow$), "absurdity" and the quantifiers "for
all $x$ of class $s$" and "there exists $x$ of class $s$". The atomic
statements are identities $s \equiv t$ and statements formed with predicates
that the text defines explicitly. The sorts are symbols, strings and the
syntactic classes of §1.3.
"Not $\varphi$" abbreviates "if $\varphi,$ then absurdity".

The rules of inference are the introduction and elimination rules of
intuitionistic natural deduction for these connectives and quantifiers.
Chapter 2 states the propositional rules formally for an object language.
In the metalanguage we use them informally, as ordinary mathematical
reasoning. For identity we use reflexivity ($t \equiv t$) and substitutivity
(if $s \equiv t$ and $\varphi(s),$ then $\varphi(t)$).

What P1 *omits* matters as much as what it includes.

- The law of excluded middle ($\varphi$ or not $\varphi$) is **not** a
  principle. Neither is double-negation elimination (from "not not $\varphi$",
  conclude $\varphi$).
- Proving "not $\varphi$" by assuming $\varphi$ and deriving absurdity is
  allowed: it is the introduction rule for implication. Proving $\varphi$ by
  assuming "not $\varphi$" and deriving absurdity is **not** allowed in
  general: it is double-negation elimination.
- To introduce "there exists $x$ such that $\varphi(x)$", we must exhibit an object
  $t$ and a proof of $\varphi(t).$ To introduce a disjunction, $\varphi$ or $\psi,$
  we must say which disjunct holds and prove it. Such statements can also be
  reached by elimination rules or by induction. The proof is then still a method
  that yields an object, or a disjunct, for any given values of the variables.

Any step that uses a principle omitted here is marked **(classical)**. This
chapter contains none.

**Definition 1.10 (decidable predicate).** A predicate $\varphi$ on a class $s$
is ***decidable*** if we have proved "for all $x$ of class $s$: $\varphi(x)$ or
not $\varphi(x)$". A predicate on several arguments is decidable if the
corresponding statement with all its arguments universally quantified has been
proved.

For a decidable predicate, case analysis on whether $\varphi(x)$ holds is
legitimate under P1: it is elimination of a disjunction that has been proved,
not an appeal to excluded middle. Theorem 1.18 proves that identity on
$\mathbb{N}$ is decidable.

### P2. Definition by structural recursion

Let $s$ be a class given by an inductive definition. A function $f$ from $s$
to a class $r$ may be defined by giving, for each constructor
$c : s_1 \times \dots \times s_k \to s,$ exactly one ***clause***

$$f(c(x_1,\dots,x_k)) := e,$$

in which $e$ is metalanguage notation for an object of class $r.$ The right-hand
side $e$ may use the variables $x_1,\dots,x_k,$ functions defined earlier, and $f$
itself, but $f$ only applied to those $x_i$ whose class is $s.$ Extra
parameters are allowed: $f(y, c(x_1,\dots,x_k)) := e,$ with recursive calls
$f(y', x_i)$ for any $y'.$ When several classes are defined together, several
functions may be defined together in the same way, each recursive call being
on an immediate subexpression.

P2 asserts that such a definition introduces a function $f$ that is defined on
every object of class $s,$ and that each clause holds as an identity: for all
$x_1,\dots,x_k,$ $f(c(x_1,\dots,x_k)) \equiv e.$

In the metatheory a function is a *rule of computation* given by such clauses,
not a set of ordered pairs. Exactly one clause applies to a given object, by
F1 and F2, and the values of its variables are determined, by F3. So
computing $f$ on an object is the mechanical process of matching a clause and
recursing on immediate subexpressions. That process terminates because each
step descends to a strictly shorter string. (The proofs of F2 and F3 below use
P3 but not P2, so this explanation is not circular.)

**Clauses with a case distinction.** If $\psi$ is a decidable predicate, the
right-hand side of a clause may have the form "if $\psi$ holds, then $e_1,$ and
otherwise $e_2$". Since the disjunction, $\psi$ or not $\psi,$ has been proved, and $\psi$ and
"not $\psi$" cannot both hold, this describes exactly one object. The proof of
the disjunction is constructive, so it also provides the method for deciding
which of the two it is. The predicate $\psi$ may mention the values of the
recursive calls that P2 allows.

**Predicates defined by recursion.** P2 introduces functions, not predicates.
To define a predicate by recursion, we define a function into the class
$\mathit{Bool}$ of ***truth values***, given by the two constants

$$b ::= \mathsf{tt} \mid \mathsf{ff}.$$

A function $f$ from $s$ to $\mathit{Bool}$ determines a predicate
on $s,$ namely $f(x) \equiv \mathsf{tt}.$ This predicate is always decidable: by F1,
$f(x)$ is $\mathsf{tt}$ or $\mathsf{ff},$ and in the second case
$f(x) \not\equiv \mathsf{tt}$ by F2. Definition 1.20 uses this method to define
well-formed derivations.

So P2 does not allow a predicate to be defined by recursion through clauses that
are arbitrary statements, for example with a quantifier ranging over an infinite
class in front of a recursive call. That restriction is deliberate. Unrestricted
recursion of that kind would go beyond the strength of the metatheory stated at
the end of this section. Chapter 6 meets a proof that needs it.

### P3. Proof by structural induction

Let $s$ be a class given by an inductive definition, and let $\varphi(x)$ be
any statement of the metalanguage with a free variable $x$ of class $s.$ If,
for every constructor $c : s_1 \times \dots \times s_k \to s,$ we prove

$$\text{for all } x_1, \dots, x_k:\ \ \bigl(\varphi(x_i)\text{ for every } i \text{ with } s_i = s\bigr) \Rightarrow \varphi(c(x_1,\dots,x_k)),$$

then we may conclude "for all $x$ of class $s,$ $\varphi(x)$". The assumptions
$\varphi(x_i)$ are the ***induction hypotheses***. The case for a constant
($k = 0$) has no induction hypotheses and is a ***base case***. For classes
defined together, P3 is applied to one statement per class, simultaneously.

P3 is a ***schema***: one principle for each statement $\varphi.$ It is not a
single principle that quantifies over all properties. The metalanguage cannot
quantify over properties or sets at all. Chapter 6 shows that this limitation
matters.

Exhaustion (F1) is the special case of P3 in which no induction hypothesis is
used. *Proof by cases* on the constructor of an object is therefore an
instance of P3.

### Schematic definitions and theorems

Strings and expressions are the only objects of the metatheory. Inductive
definitions, classes, functions and statements are not objects, so the
metalanguage has no statement that begins "for every inductive definition".

When this text says that a definition or a theorem holds for every inductive
definition, for every class or, from §1.7 on, for every rule set, it is therefore
giving a schema, just as P3 is a schema. The schema produces one statement, with
one proof, for each inductive definition that has actually been written down.
Two consequences should be kept in mind.

- In every instance of a schema, quantities such as the number $k$ of arguments
  of a constructor are definite, and the notation $c\ t_1 \cdots t_k$
  abbreviates something that can be written out in full. So a phrase such as "after $k$ steps" refers
  to a proof of definite length, not to an induction on $k.$
- A proof that takes the classes "in the order in which they are defined" gives
  one proof for the first class, then one for the second, and so on. This is
  not an induction inside the metalanguage either.

A schema may be used only for definitions that are written down once and for all.
It does not allow a statement in which the inductive definition itself varies
with a quantified object. Definition 1.30 is arranged so as to avoid this.

### Free generation, proved

We can now prove F2 and F3. The key is that an expression can be split off the
front of a string in at most one way.

**Lemma 1.11 (unique splitting).** Let $t$ and $u$ be expressions of the same
class and let $w$ and $v$ be strings. If $t\ w \equiv u\ v,$ then $t \equiv u$
and $w \equiv v.$

*Proof.* We take the classes in the order in which they are defined, so we may
assume the lemma for all classes defined earlier. For the class $s$ we use
structural induction on $t$ (P3), with

$$\varphi(t) := \text{for all } u \text{ of class } s \text{ and all strings } w, v:\ t\ w \equiv u\ v \Rightarrow (t \equiv u \text{ and } w \equiv v).$$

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

**Theorem 1.12 (free generation).** F2 and F3 hold for every inductive
definition.

*Proof.*

- *F2.* If $c\ t_1 \cdots t_k \equiv d\ u_1 \cdots u_l,$ then $c$ and $d$ are
  the same symbol by S2. So if $c$ and $d$ are different, the two expressions
  are not identical.
- *F3.* Let $t := c\ t_1 \cdots t_k$ and $u := c\ u_1 \cdots u_k,$ and suppose
  $t \equiv u.$ By S2, $t_1 \cdots t_k \equiv u_1 \cdots u_k.$ By S1 we may
  append $\varepsilon$ to both sides, and then apply Lemma 1.11 to
  $t_1, \dots, t_k$ in turn, as in its proof. This gives $t_i \equiv u_i$ for
  each $i.$ ∎

> **Strength note (Theorem 1.12).** Constructive. The proof uses only S1, S2, F1
> and P3.

**Why the parsing method works.** This explanation is informal: it speaks of
positions in a string and of a counter that runs along a string, and P2 and P3
provide recursion and induction only for expressions. The parsing method of §1.3
reads an expression $t$ at the front of a string, starting with the counter at 1.
We must show that the counter reaches 0 for the first time exactly when the last
symbol of $t$ has been read. We argue more generally, for every expression $t$ and every natural
number $n,$ that if the counter is $n + 1$ when the reading of $t$ starts, then

- (i) it is at least $n + 1$ whenever a symbol of $t$ is about to be read, and
- (ii) it is $n$ when the last symbol of $t$ has been read.

The case $n = 0$ is the claim.

*Argument.* As in Lemma 1.11, we take the classes in the order in which they are
defined and use structural induction on $t$ (P3), for all $n$ at once. Let
$t \equiv c\ t_1 \cdots t_k.$ The statement holds for each $t_i,$ by the
induction hypothesis or because the class of $t_i$ was defined earlier. The
counter is $n + 1$ when $c$ is about to be read, as (i) requires. Reading $c$
subtracts 1 and adds $k,$ which leaves $n + k.$

- If $k = 0,$ then $c$ is the last symbol of $t$ and the counter is $n,$ as (ii)
  requires.
- If $k > 0,$ the counter is $n + k$ when the reading of $t_1$ starts. By (ii)
  for $t_1,$ with $n + k - 1$ in place of $n,$ it is $n + k - 1$ when $t_1$ has
  been read. Continuing in this way, each $t_i$ lowers the counter by exactly 1,
  so it is $n + k - i + 1$ when the reading of $t_i$ starts, and $n$ when $t_k$
  has been read. That is (ii). By (i) for $t_i,$ the counter is at least
  $n + k - i + 1$ whenever a symbol of $t_i$ is about to be read. Since
  $i \le k,$ this is at least $n + 1,$ which gives (i).

### P4. Rule induction (derived)

Rule induction, the induction principle for inductively defined judgments, is
used constantly from Chapter 2 on. It is not an extra principle: Theorem 1.24
derives it from P3.

### Strength of the metatheory

***Heyting arithmetic*** (HA) is the first-order theory with the constants and
functions $0,$ $S,$ addition and multiplication, the defining equations of the
last two, the axioms $S\ x \neq 0$ and $S\ x = S\ y \Rightarrow x = y,$ and the
induction schema for every formula, all over intuitionistic logic. It is Peano
arithmetic without excluded middle.

The metatheory just described can be carried out inside HA. Strings can be
coded as natural numbers (***Gödel numbering***), so that each class becomes a
primitive recursive predicate on codes and each constructor becomes a
primitive recursive function. Under this coding, S1–S4 become provable
facts about the coding functions, P2 becomes course-of-values recursion, which
defines a primitive recursive function whenever the clauses are primitive
recursive and the parameters do not change. In general, HA proves by induction
that the computation described by the clauses ends with exactly one value, for all
values of the parameters, so the function can be added as a defined one.
Finally, P3 becomes course-of-values induction, which HA proves for every
formula. P1 is the logic of HA.

This is the sense in which the metatheory has "roughly the strength of
Heyting arithmetic". We do not carry out the coding: it is long and routine,
and nothing in the text depends on its details. Whenever a later theorem needs
more than this, its strength note says so. In this chapter every proof is
constructive and uses only P1–P3 and S1–S4, whether or not it has a strength
note.

## 1.5 Definition by structural recursion

**Definition 1.13 (addition).** Addition on $\mathbb{N}$ is defined by
recursion on the second argument, with the first as a parameter:

$$m + \mathsf{0} := m, \qquad m + \mathsf{S}\ n := \mathsf{S}\ (m + n).$$

In particular $m + 1 \equiv m + \mathsf{S}\ \mathsf{0} \equiv \mathsf{S}\ (m + \mathsf{0}) \equiv \mathsf{S}\ m$
for every $m,$ by the two clauses in turn.

**Definition 1.14 (counting atoms and implications).** The functions
$\mathrm{atoms}, \mathrm{arrows} : \mathit{Form} \to \mathbb{N}$ count the
occurrences of atoms and of $\to$ in a formula:

$$
\begin{array}{ll}
\mathrm{atoms}(p_n) := 1, & \mathrm{atoms}(A \to B) := \mathrm{atoms}(A) + \mathrm{atoms}(B),\cr
\mathrm{arrows}(p_n) := \mathsf{0}, & \mathrm{arrows}(A \to B) := \mathrm{arrows}(A) + \mathrm{arrows}(B) + 1.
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
 & \equiv & 2 + 1 \ \equiv\  3 & \text{since } m + 1 \equiv \mathsf{S}\ m \text{ (Definition 1.13)}.
\end{array}
$$

Similarly $\mathrm{arrows}(A) \equiv 2.$

**Definition 1.15 (concatenation and length of contexts).** Concatenation
$\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta$ is defined by recursion on $\Delta,$ and length
by recursion on the context:

$$
\begin{array}{ll}
\Gamma \mathbin{+\negthinspace\negthinspace+} \cdot := \Gamma, & \Gamma \mathbin{+\negthinspace\negthinspace+} (\Delta, B) := (\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta), B,\cr
\mathrm{length}(\cdot) := \mathsf{0}, & \mathrm{length}(\Gamma, A) := \mathsf{S}\ \mathrm{length}(\Gamma).
\end{array}
$$

Each of these definitions has exactly one clause per constructor, and each
recursive call is on an immediate subexpression, as P2 requires.

## 1.6 Proof by structural induction

Every proof in this section writes out each case of P3 in full.

**Lemma 1.16.** For all $m, n \in \mathbb{N}$: $\mathsf{S}\ m + n \equiv \mathsf{S}\ (m + n).$

*Proof.* Fix $m.$ We prove the statement by structural induction on $n$
(P3 on $\mathbb{N},$ with $\varphi(n) := \mathsf{S}\ m + n \equiv \mathsf{S}\ (m + n)$).

- *Case* $n \equiv \mathsf{0}.$ By the first clause of Definition 1.13 used
  twice, $\mathsf{S}\ m + \mathsf{0} \equiv \mathsf{S}\ m \equiv \mathsf{S}\ (m + \mathsf{0}).$
- *Case* $n \equiv \mathsf{S}\ n',$ with the induction hypothesis
  $\mathsf{S}\ m + n' \equiv \mathsf{S}\ (m + n').$ Then

  $$\mathsf{S}\ m + \mathsf{S}\ n' \equiv \mathsf{S}\ (\mathsf{S}\ m + n') \equiv \mathsf{S}\ (\mathsf{S}\ (m + n')) \equiv \mathsf{S}\ (m + \mathsf{S}\ n'),$$

  by the second clause of Definition 1.13, then the induction hypothesis
  (substitutivity), then the second clause again, read right to left. ∎

**Theorem 1.17.** For every $A \in \mathit{Form}$: $\mathrm{atoms}(A) \equiv \mathrm{arrows}(A) + 1.$

*Proof.* By structural induction on $A$ (P3 on $\mathit{Form}$). Recall that
$x + 1 \equiv \mathsf{S}\ x$ for every $x$ (Definition 1.13).

- *Case* $A \equiv p_n.$ $\mathrm{atoms}(p_n) \equiv 1 \equiv \mathsf{S}\ \mathsf{0} \equiv \mathsf{0} + 1 \equiv \mathrm{arrows}(p_n) + 1.$
- *Case* $A \equiv B \to C,$ with induction hypotheses
  $\mathrm{atoms}(B) \equiv \mathrm{arrows}(B) + 1$ and
  $\mathrm{atoms}(C) \equiv \mathrm{arrows}(C) + 1.$ Write $b := \mathrm{arrows}(B)$
  and $c := \mathrm{arrows}(C).$ Then

$$
\begin{array}{rcll}
\mathrm{atoms}(B \to C) & \equiv & \mathrm{atoms}(B) + \mathrm{atoms}(C) & \text{Definition 1.14}\cr
 & \equiv & (b + 1) + (c + 1) & \text{induction hypotheses}\cr
 & \equiv & \mathsf{S}\ b + \mathsf{S}\ c & x + 1 \equiv \mathsf{S}\ x \text{, twice}\cr
 & \equiv & \mathsf{S}\ (\mathsf{S}\ b + c) & \text{Definition 1.13, second clause}\cr
 & \equiv & \mathsf{S}\ (\mathsf{S}\ (b + c)) & \text{Lemma 1.16}\cr
 & \equiv & \mathsf{S}\ ((b + c) + 1) & x + 1 \equiv \mathsf{S}\ x\cr
 & \equiv & \mathrm{arrows}(B \to C) + 1 & \text{Definition 1.14, then } x + 1 \equiv \mathsf{S}\ x. \quad ∎
\end{array}
$$

**Theorem 1.18 (decidability of identity on $\mathbb{N}$).** For all
$m, n \in \mathbb{N}$: $m \equiv n$ or $m \not\equiv n.$

*Proof.* By structural induction on $m,$ with
$\varphi(m) := \text{for all } n,\ (m \equiv n \text{ or } m \not\equiv n).$
Inside each case we argue by cases on $n$ (F1).

- *Case* $m \equiv \mathsf{0}.$
  - If $n \equiv \mathsf{0},$ then $m \equiv n$ by reflexivity.
  - If $n \equiv \mathsf{S}\ n',$ then $m \not\equiv n$ by F2.
- *Case* $m \equiv \mathsf{S}\ m',$ with the induction hypothesis: for all $n,$
  $m' \equiv n$ or $m' \not\equiv n.$
  - If $n \equiv \mathsf{0},$ then $m \not\equiv n$ by F2.
  - If $n \equiv \mathsf{S}\ n',$ apply the induction hypothesis to $n'.$
    If $m' \equiv n',$ then $\mathsf{S}\ m' \equiv \mathsf{S}\ n'$ by
    substitutivity. If $m' \not\equiv n',$ suppose
    $\mathsf{S}\ m' \equiv \mathsf{S}\ n';$ then $m' \equiv n'$ by F3,
    which is absurd, so $\mathsf{S}\ m' \not\equiv \mathsf{S}\ n'.$ ∎

> **Strength note (Theorem 1.18).** Constructive. The induction statement
> $\varphi(m)$ contains a universal quantifier, so the proof uses P3 for a
> statement that is not quantifier-free. The proof is also an algorithm: it
> compares two numerals by stripping $\mathsf{S}$ from both until one of them
> is $\mathsf{0}.$

**Identity on every class.** The same method shows that identity is decidable on
every class given by an inductive definition. Take the classes in the order in
which they are defined, and assume the result for all earlier classes. For the
class $s,$ use structural induction on $t,$ with
$\varphi(t) := \text{for all } u \text{ of class } s,\ (t \equiv u \text{ or } t \not\equiv u);$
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

## 1.7 Judgments, rules and derivations

Formal systems are presented by *rules* for deriving *judgments*. A
***judgment*** is an assertion of a formal system, such as "the number $n$ is even",
"the formula $A$ occurs in $\Gamma$" or, from Chapter 2 on, $\Gamma \vdash A.$ Judgments
are objects of the metatheory like any others: $n\ \mathsf{even}$ is notation
for the expression $\mathsf{even}(n),$ whose root is the constructor
$\mathsf{even} : \mathbb{N} \to \mathit{Judg}.$ A ***judgment form*** is such a constructor, displayed with
metavariables, for example $n\ \mathsf{even}.$

Each formal system has its own class $\mathit{Judg},$ whose constructors are the
judgment forms of that system. So although we always write $\mathit{Judg},$ a new
judgment form in a later system does not add a constructor to an earlier class.

A rule such as "if $n$ is even, then $\mathsf{S}\ (\mathsf{S}\ n)$ is even" speaks
about infinitely many judgments at once. It does so by means of metavariables.

**Definition 1.19 (judgment patterns).** Let $x_1, \dots, x_m$ be metavariables,
each ranging over a stated class. A ***judgment pattern*** $P$ in these
metavariables is metalanguage notation for an object of class $\mathit{Judg},$
written with the metavariables, constructors and functions already defined. If
$a_1, \dots, a_m$ are objects of the classes over which $x_1, \dots, x_m$ range,
then $P(a_1, \dots, a_m)$ is the judgment that $P$ denotes when each $x_i$ has the
value $a_i.$

For example, $\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}$ is a judgment pattern in
the metavariable $n.$ When $n$ has the value $2,$ it denotes the judgment
$4\ \mathsf{even}.$ The simplest patterns are judgment forms applied to
metavariables, such as $n\ \mathsf{even}.$

**Definition 1.20 (rules, derivations, derivability).**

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
3. A ***rule set*** $\mathcal{R}$ over $\mathit{Judg}$ is a finite list of rules
   over $\mathit{Judg}$ with distinct names.
4. The class $\mathop{\mathit{Der}}\nolimits_{\mathcal{R}}$ of ***pre-derivations*** over
   $\mathcal{R}$ is given by an inductive definition with one constructor per
   rule. For a rule $\rho$ as in item 1, the constructor is

   $$\rho : s_1 \times \dots \times s_m \times \underbrace{\mathop{\mathit{Der}}\nolimits_{\mathcal{R}} \times \dots \times \mathop{\mathit{Der}}\nolimits_{\mathcal{R}}}\limits_{k} \to \mathop{\mathit{Der}}\nolimits_{\mathcal{R}}.$$

   A pre-derivation is thus $\rho(a_1, \dots, a_m, D_1, \dots, D_k)$: a rule
   name, values for the metavariables, and one pre-derivation per premise. We
   abbreviate it to $r(D_1, \dots, D_k),$ where $r$ stands for $\rho$ together
   with the values $a_1, \dots, a_m.$ We write $J_i$ for
   $P_i(a_1, \dots, a_m)$ and $J$ for $P(a_1, \dots, a_m),$ and call them the
   premises and the conclusion of $r.$

   Two rule sets may have a rule in common, but their classes of pre-derivations
   are different, and so are the constructors. Officially, then, the constructor
   for $\rho$ is a symbol that belongs to $\mathcal{R}$ alone. We write it as
   $\rho$ because the rule set is always clear from the context.

   Two functions are defined by recursion on pre-derivations. The first gives the
   conclusion: $\mathrm{concl}(r(D_1, \dots, D_k)) := J.$ The second,
   $\mathrm{wf} : \mathop{\mathit{Der}}\nolimits_{\mathcal{R}} \to \mathit{Bool},$
   checks that the parts fit together:
   $\mathrm{wf}(r(D_1, \dots, D_k)) := \mathsf{tt}$ if
   - the values in $r$ satisfy the side condition of $\rho,$ if it has one (so
     that $r$ is an instance of $\rho$), and
   - $\mathrm{wf}(D_i) \equiv \mathsf{tt}$ and $\mathrm{concl}(D_i) \equiv J_i$
     for each $i,$

   and $\mathrm{wf}(r(D_1, \dots, D_k)) := \mathsf{ff}$ otherwise. This is a case
   distinction as P2 allows: side conditions are decidable by item 1, identity is
   decidable on every class (§1.6), and a conjunction of finitely many decidable
   conditions is decidable. A pre-derivation $D$ is ***well formed*** if
   $\mathrm{wf}(D) \equiv \mathsf{tt}.$
5. A ***derivation*** over $\mathcal{R}$ is a well-formed pre-derivation. It is
   a ***derivation of*** $J$ if its conclusion is $J.$
6. A judgment $J$ is ***derivable*** in $\mathcal{R},$ written
   $\vdash_{\mathcal{R}} J$ or, in words, "the judgment $J$ holds", if there exists a
   derivation of $J$ over $\mathcal{R}.$

We display a derivation $r(D_1, \dots, D_k)$ as a tree of nested fractions:
the displayed derivations $D_1, \dots, D_k$ sit side by side above the line,
the conclusion of $r$ below it, and the name of $r$ to the right.

Three remarks on Definition 1.20.

- Pre-derivations are expressions, so §1.5 and §1.6 apply to them. In
  particular, structural induction on pre-derivations is an instance of P3.
- By P1, a proof that $J$ is derivable gives a method for constructing a
  derivation of $J.$ Derivability is never established by a non-constructive
  existence argument.
- Being well formed is decidable, because $\mathrm{wf}$ takes values in
  $\mathit{Bool}.$ So checking whether a proposed derivation is correct is a
  mechanical task: compute $\mathrm{wf}.$

**Definition 1.21 (even numbers).** The rule set $\mathcal R_{\mathrm{ev}}$
for the judgment form $n\ \mathsf{even}$ ($n \in \mathbb{N}$) consists of

$$\dfrac{}{\mathsf{0}\ \mathsf{even}}\ (\textsf{ev-z}) \qquad\qquad \dfrac{n\ \mathsf{even}}{\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}}\ (\textsf{ev-ss})$$

**Example 1.22 (a derivation).** Since $4 \equiv \mathsf{S}\ (\mathsf{S}\ 2)$
and $2 \equiv \mathsf{S}\ (\mathsf{S}\ \mathsf{0}),$ the following is a
derivation of $4\ \mathsf{even}$ over $\mathcal R_{\mathrm{ev}}$:

$$\dfrac{\dfrac{\dfrac{}{\mathsf{0}\ \mathsf{even}}\ (\textsf{ev-z})}{2\ \mathsf{even}}\ (\textsf{ev-ss})}{4\ \mathsf{even}}\ (\textsf{ev-ss})$$

In the notation of Definition 1.20 it is
$\mathop{\textsf{ev-ss}}\nolimits_{n:=2}(\mathop{\textsf{ev-ss}}\nolimits_{n:=\mathsf{0}}(\textsf{ev-z}())),$ where
the subscript records the value given to the metavariable. Officially, it is the
string

$$\textsf{ev-ss}\ \ \mathsf{S}\ \mathsf{S}\ \mathsf{0}\ \ \textsf{ev-ss}\ \ \mathsf{0}\ \ \textsf{ev-z}.$$

It is well formed:
the inner instance has premise $\mathsf{0}\ \mathsf{even},$ which is the
conclusion of $\textsf{ev-z}(),$ and the outer instance has premise
$2\ \mathsf{even},$ which is the conclusion of the inner one.

**Definition 1.23 (membership in a context).** The rule set
$\mathcal R_{\in}$ for the judgment form $A \in \Gamma$ ($A \in \mathit{Form},$
$\Gamma \in \mathit{Ctx}$) consists of

$$\dfrac{}{A \in \Gamma, A}\ (\textsf{here}) \qquad\qquad \dfrac{A \in \Gamma}{A \in \Gamma, B}\ (\textsf{there})$$

The symbol $\in$ here is a judgment form, not set membership. It is the same
symbol used informally in statements such as $n \in \mathbb{N},$ to state the class of an
object, and the two uses never collide: in a judgment, the right-hand side
is always a context. A derivation of $A \in \Gamma$ consists of one use of
$\textsf{here}$ at the top, followed by some number $i$ of uses of
$\textsf{there}$ below it. It
locates an occurrence of $A$ in $\Gamma$ at position $i,$ counting from the
right and starting at $\mathsf{0}.$ Appendix B returns to this observation.

**Inductive definitions of relations.** A relation such as "the number $n$ is even" is
***inductively defined*** by a rule set when it holds of exactly the derivable
judgments. A conventional text would instead define it as "the least set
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
  Theorem 1.24.

## 1.8 Rule induction and inversion

**Theorem 1.24 (rule induction).** Let $\mathcal{R}$ be a rule set and
$\varphi(J)$ a statement of the metalanguage about judgments. Suppose that for
every instance of every rule of $\mathcal{R},$ with premises
$J_1, \dots, J_k$ and conclusion $J$:

$$\varphi(J_1) \text{ and } \dots \text{ and } \varphi(J_k)\ \Rightarrow\ \varphi(J).$$

Then $\varphi(J)$ holds for every judgment $J$ derivable in $\mathcal{R}.$

*Proof.* We prove by structural induction on pre-derivations $D$ (P3) that

$$\psi(D) := \text{if } D \text{ is well formed, then } \varphi(\mathrm{concl}(D)).$$

There is one case per rule, and all cases have the same form. Let
$D \equiv r(D_1, \dots, D_k),$ where $r$ has premises $J_1, \dots, J_k$ and
conclusion $J,$ and assume the induction hypotheses $\psi(D_1), \dots, \psi(D_k).$ Suppose $D$ is well formed. By the
definition of well-formedness, $r$ is an instance of its rule, each $D_i$ is
well formed, and $\mathrm{concl}(D_i) \equiv J_i.$ By $\psi(D_i),$ $\varphi(\mathrm{concl}(D_i))$
holds, hence $\varphi(J_i)$ by substitutivity, for each $i.$ The hypothesis of
the theorem then gives $\varphi(J),$ and $J \equiv \mathrm{concl}(D).$ This
proves $\psi(D).$

Now let $J$ be derivable. By Definition 1.20 there is a derivation $D$ with
$\mathrm{concl}(D) \equiv J.$ It is well formed, so $\psi(D)$ gives
$\varphi(\mathrm{concl}(D)),$ that is, $\varphi(J).$ ∎

When $\mathcal{R}$ has rules for only one judgment form, as
$\mathcal R_{\mathrm{ev}}$ does, we specify $\varphi$ only on judgments of
that form. In practice a proof by rule induction has one case per rule of
$\mathcal{R},$ and in each case the induction hypotheses are $\varphi$ of the
premises. We also call this ***induction on the derivation***.

> **Strength note (Theorem 1.24).** Constructive, and an instance of P3. Like
> P3, rule induction is a schema with one instance per statement $\varphi.$
> The proof is uniform in $\varphi,$ but the metalanguage cannot state the
> theorem as a single proposition quantifying over all $\varphi.$ It is also a
> schema in the rule set $\mathcal{R}$ (§1.4), as are the other general
> results of §1.8 and §1.9.

**Lemma 1.25 (inversion).** If $J$ is derivable in $\mathcal{R},$ then there is
an instance of a rule of $\mathcal{R}$ whose conclusion is $J$ and each of
whose premises is derivable in $\mathcal{R}.$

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

**Theorem 1.26.** For every $n \in \mathbb{N}$: $n\ \mathsf{even}$ holds if and
only if there exists $k \in \mathbb{N}$ with $n \equiv k + k.$

*Proof.* First, an identity used in both directions: for every $k,$

$$\mathsf{S}\ k + \mathsf{S}\ k \equiv \mathsf{S}\ (\mathsf{S}\ k + k) \equiv \mathsf{S}\ (\mathsf{S}\ (k + k)) \qquad (\ast)$$

by the second clause of Definition 1.13 and then Lemma 1.16.

($\Rightarrow$) By rule induction (Theorem 1.24) over $\mathcal R_{\mathrm{ev}},$
with $\varphi(n\ \mathsf{even}) := \text{there exists } k \text{ with } n \equiv k + k.$

- *Case* $\textsf{ev-z}.$ The conclusion is $\mathsf{0}\ \mathsf{even}.$ Take
  $k := \mathsf{0}$: $\mathsf{0} + \mathsf{0} \equiv \mathsf{0}$ by
  Definition 1.13.
- *Case* $\textsf{ev-ss},$ with premise $n\ \mathsf{even}$ and conclusion
  $\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}.$ The induction hypothesis gives
  $k$ with $n \equiv k + k.$ Take $\mathsf{S}\ k$: by substitutivity and $(\ast),$
  $\mathsf{S}\ (\mathsf{S}\ n) \equiv \mathsf{S}\ (\mathsf{S}\ (k + k)) \equiv \mathsf{S}\ k + \mathsf{S}\ k.$

($\Leftarrow$) We prove that $k + k\ \mathsf{even}$ holds for all $k,$ by
structural induction on $k.$ Then, given $n \equiv k + k,$ the judgment
$n\ \mathsf{even}$ holds by substitutivity.

- *Case* $k \equiv \mathsf{0}.$ $\mathsf{0} + \mathsf{0} \equiv \mathsf{0},$ and
  $\mathsf{0}\ \mathsf{even}$ holds by $\textsf{ev-z}.$
- *Case* $k \equiv \mathsf{S}\ k',$ with the induction hypothesis that
  $k' + k'\ \mathsf{even}$ holds, witnessed by a derivation $D.$ Then
  $\mathop{\textsf{ev-ss}}\nolimits_{n := k' + k'}(D)$ is a derivation of
  $\mathsf{S}\ (\mathsf{S}\ (k' + k'))\ \mathsf{even},$ and this judgment is
  $\mathsf{S}\ k' + \mathsf{S}\ k'\ \mathsf{even}$ by $(\ast).$ ∎

> **Strength note (Theorem 1.26).** Constructive. Both directions are
> algorithms: ($\Rightarrow$) computes $k$ from a derivation (Example 1.27),
> and ($\Leftarrow$) builds a derivation from $k.$

**Example 1.27 (the algorithm inside a proof).** Read as a computation, the
($\Rightarrow$) proof of Theorem 1.26 defines a function $\mathrm{half}$ on pre-derivations, by
recursion. Applied to a derivation of $n\ \mathsf{even},$ it gives the witness
$k$:

$$\mathrm{half}(\textsf{ev-z}()) := \mathsf{0}, \qquad \mathrm{half}(\mathop{\textsf{ev-ss}}\nolimits_{n}(D)) := \mathsf{S}\ \mathrm{half}(D).$$

Applied to the derivation of Example 1.22, it yields
$\mathrm{half}(\mathop{\textsf{ev-ss}}\nolimits_{2}(\mathop{\textsf{ev-ss}}\nolimits_{\mathsf{0}}(\textsf{ev-z}()))) \equiv \mathsf{S}\ (\mathsf{S}\ \mathsf{0}) \equiv 2,$
and indeed $4 \equiv 2 + 2.$

This is a first glimpse of the subject of this text. Under P1, a proof of an
existential statement is a method for computing a witness, and a proof by
induction is a program defined by recursion. Chapter 5 makes the analogous
statement precise for object-level proofs and terms, and proves it.

**Example 1.28 (a non-derivable judgment).** The judgment $1\ \mathsf{even}$
is not derivable in $\mathcal R_{\mathrm{ev}}.$

*Proof.* Suppose it is derivable. By inversion (Lemma 1.25), some instance of a
rule of $\mathcal R_{\mathrm{ev}}$ has conclusion
$1\ \mathsf{even} \equiv \mathsf{S}\ \mathsf{0}\ \mathsf{even}.$

- If the instance is of $\textsf{ev-z},$ then
  $\mathsf{0}\ \mathsf{even} \equiv \mathsf{S}\ \mathsf{0}\ \mathsf{even},$
  so $\mathsf{0} \equiv \mathsf{S}\ \mathsf{0}$ by F3 for $\mathsf{even},$
  contradicting F2 for $\mathbb{N}.$
- If it is of $\textsf{ev-ss},$ with some numeral $n$ as the value of its
  metavariable, then
  $\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even} \equiv \mathsf{S}\ \mathsf{0}\ \mathsf{even},$
  so $\mathsf{S}\ (\mathsf{S}\ n) \equiv \mathsf{S}\ \mathsf{0}$ by F3 for
  $\mathsf{even},$ and $\mathsf{S}\ n \equiv \mathsf{0}$ by F3 for
  $\mathsf{S},$ contradicting F2 for $\mathbb{N}.$

Both cases are absurd, so $1\ \mathsf{even}$ is not derivable. ∎

This proof derives absurdity from an assumption, so it establishes a negation,
which is constructive (P1).

**Theorem 1.29.** For all $A \in \mathit{Form}$ and $\Gamma, \Delta \in \mathit{Ctx}$:
if $A \in \Gamma$ holds, then $A \in \Gamma \mathbin{+\negthinspace\negthinspace+} \Delta$ holds.

*Proof.* Fix $A$ and $\Gamma,$ and assume $A \in \Gamma$ holds. We prove that
$A \in \Gamma \mathbin{+\negthinspace\negthinspace+} \Delta$ holds for all $\Delta,$ by structural
induction on $\Delta.$

- *Case* $\Delta \equiv \cdot.$ $\Gamma \mathbin{+\negthinspace\negthinspace+} \cdot \equiv \Gamma$ by
  Definition 1.15, and $A \in \Gamma$ holds by assumption.
- *Case* $\Delta \equiv \Delta', B,$ with the induction hypothesis that
  $A \in \Gamma \mathbin{+\negthinspace\negthinspace+} \Delta'$ holds. Rule $\textsf{there}$ gives
  $A \in (\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta'), B,$ and
  $(\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta'), B \equiv \Gamma \mathbin{+\negthinspace\negthinspace+} (\Delta', B)$
  by Definition 1.15. ∎

The proof is by induction on $\Delta,$ not on the derivation of $A \in \Gamma,$
which it never inspects. Theorem 1.29 is a miniature *weakening* lemma:
enlarging a context preserves what holds in it. Weakening for typing and
provability (Chapters 2 and 4) is proved by rule induction instead, because
there the judgment's derivation must be rebuilt.

## 1.9 Derivable and admissible rules

A rule that is not in $\mathcal{R}$ may still be *valid* for $\mathcal{R}$ in
two different senses. The difference recurs throughout the text.

In the first sense, the conclusion of the rule can be derived *from* its
premises. To define this we might add the premises to $\mathcal{R}$ as axioms. But
then the rule set would vary with the premises, which §1.4 does not allow.
Instead, we define one further rule set $\mathcal{R}^{h},$ whose judgments carry a
list of hypotheses with them.

**Definition 1.30 (derivability from hypotheses).** Let $\mathcal{R}$ be a rule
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
4. The rule set $\mathcal{R}^{h}$ over $\mathit{Judg}^{h}$ has the rule

   $$\dfrac{}{H \Vdash J}\ (\textsf{hyp}) \quad \text{with the side condition that } J \text{ occurs in } H$$

   and, for each rule $\rho$ of $\mathcal{R}$ with premises $P_1, \dots, P_k$ and
   conclusion $P,$ the rule

   $$\dfrac{H \Vdash P_1 \quad \cdots \quad H \Vdash P_k}{H \Vdash P}\ (\rho^{h}),$$

   whose metavariables are $H$ and those of $\rho,$ and whose side condition is
   that of $\rho.$
5. A judgment $J$ is ***derivable from*** $J_1, \dots, J_k$ in $\mathcal{R}$ if
   $(\cdot, J_1, \dots, J_k) \Vdash J$ is derivable in $\mathcal{R}^{h}.$

In a derivation over $\mathcal{R}^{h},$ the hypotheses may thus be used as leaves.
Since $\mathcal{R}^{h}$ is a rule set like any other, rule induction and inversion
apply to it. It is written down once for each $\mathcal{R},$ and the hypotheses are
objects over which we can quantify.

**Definition 1.31 (derivable and admissible rules).** Let $\mathcal{R}$ be a
rule set over $\mathit{Judg}$ and $\rho$ a rule over $\mathit{Judg},$ not
necessarily in $\mathcal{R}.$

1. $\rho$ is ***derivable*** in $\mathcal{R}$ if, for every instance of $\rho$
   with premises $J_1, \dots, J_k$ and conclusion $J,$ the judgment $J$ is
   derivable from $J_1, \dots, J_k$ in $\mathcal{R}.$
2. $\rho$ is ***admissible*** in $\mathcal{R}$ if, for every instance of $\rho$
   with premises $J_1, \dots, J_k$ and conclusion $J$: if each $J_i$ is
   derivable in $\mathcal{R},$ then $J$ is derivable in $\mathcal{R}.$

For rule sets $\mathcal{R}$ and $\mathcal{R}'$ over the same class
$\mathit{Judg},$ write
$\mathcal{R} \subseteq \mathcal{R}'$ if every rule of $\mathcal{R}$ is a rule
of $\mathcal{R}'.$

**Lemma 1.32.**

1. *(Monotonicity.)* If $\mathcal{R} \subseteq \mathcal{R}',$ then every judgment
   derivable in $\mathcal{R}$ is derivable in $\mathcal{R}'.$
2. *(Discharging hypotheses.)* If $J$ is derivable from $J_1, \dots, J_k$ in
   $\mathcal{R}$ and each $J_i$ is derivable in $\mathcal{R},$ then $J$ is
   derivable in $\mathcal{R}.$
3. If $\rho$ is derivable in $\mathcal{R}$ and $\mathcal{R} \subseteq \mathcal{R}',$
   then $\rho$ is derivable in $\mathcal{R}'$ and admissible in $\mathcal{R}'.$
   In particular, a rule derivable in $\mathcal{R}$ is admissible in
   $\mathcal{R}.$

*Proof.*

1. By rule induction over $\mathcal{R}$ (Theorem 1.24), with
   $\varphi(J) := J$ is derivable in $\mathcal{R}'.$ Take an instance of a rule
   $\rho$ of $\mathcal{R}$ whose premises are all derivable in $\mathcal{R}'.$ The
   rule $\rho$ also belongs to $\mathcal{R}',$ so this is an instance of a rule of
   $\mathcal{R}'.$ The derivable judgments are closed under the rules (§1.7), so
   its conclusion is derivable in $\mathcal{R}'.$
2. We prove, by rule induction over $\mathcal{R}^{h},$ that every derivable
   judgment $H \Vdash J$ has the property

   $$\varphi(H \Vdash J) := \text{if every judgment that occurs in } H \text{ is derivable in } \mathcal{R}, \text{ then } J \text{ is derivable in } \mathcal{R}.$$

   - *Case* $\textsf{hyp}.$ The side condition says that $J$ occurs in $H.$ So if
     every judgment that occurs in $H$ is derivable in $\mathcal{R},$ then $J$ is.
   - *Case* $\rho^{h},$ with premises $H \Vdash J_1, \dots, H \Vdash J_k$ and
     conclusion $H \Vdash J,$ where $J_1, \dots, J_k$ and $J$ are the premises and
     the conclusion of an instance of $\rho.$ Suppose that every judgment that
     occurs in $H$ is derivable in $\mathcal{R}.$ By the induction hypotheses,
     each $J_i$ is derivable in $\mathcal{R}.$ By $\rho,$ so is $J.$

   Now let $H$ be the list $\cdot, J_1, \dots, J_k$ of the statement. By the
   clauses for $\mathrm{occ},$ a judgment that occurs in $H$ is identical to some
   $J_i,$ so it is derivable in $\mathcal{R}$ by assumption. Since $H \Vdash J$ is
   derivable in $\mathcal{R}^{h},$ the property gives that $J$ is derivable in
   $\mathcal{R}.$
3. Take an instance of $\rho$ with premises $J_1, \dots, J_k$ and
   conclusion $J.$ By hypothesis, $(\cdot, J_1, \dots, J_k) \Vdash J$ is derivable
   in $\mathcal{R}^{h}.$ Every rule of $\mathcal{R}^{h}$ is a rule of
   $\mathcal{R}'^{h},$ by item 4 of Definition 1.30, so part 1 makes this judgment
   derivable in $\mathcal{R}'^{h}.$ Hence $\rho$ is derivable in $\mathcal{R}'.$ If
   moreover each $J_i$ is derivable in $\mathcal{R}',$ part 2 makes $J$ derivable
   in $\mathcal{R}',$ so $\rho$ is admissible in $\mathcal{R}'.$ The last sentence
   is the case $\mathcal{R}' := \mathcal{R}.$ ∎

> **Strength note (Lemma 1.32).** Constructive. Parts 1 and 2 are instances of rule
> induction, and so of P3.

So a derivable rule survives every extension of the rule set. An admissible
rule need not, as the next theorem shows.

**Theorem 1.33.** In $\mathcal R_{\mathrm{ev}},$ consider the rules

$$\dfrac{n\ \mathsf{even}}{\mathsf{S}\ (\mathsf{S}\ (\mathsf{S}\ (\mathsf{S}\ n)))\ \mathsf{even}}\ (\textsf{ev-4}) \qquad\qquad \dfrac{\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}}{n\ \mathsf{even}}\ (\textsf{ev-inv})$$

1. $\textsf{ev-4}$ is derivable in $\mathcal R_{\mathrm{ev}}.$
2. $\textsf{ev-inv}$ is admissible in $\mathcal R_{\mathrm{ev}}.$
3. $\textsf{ev-inv}$ is not derivable in $\mathcal R_{\mathrm{ev}}.$

*Proof.*

1. Fix $n$ and let $H$ be the list $\cdot, n\ \mathsf{even}.$ Then

   $$\dfrac{\dfrac{\dfrac{}{H \Vdash n\ \mathsf{even}}\ (\textsf{hyp})}{H \Vdash \mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}}\ (\textsf{ev-ss}^{h})}{H \Vdash \mathsf{S}\ (\mathsf{S}\ (\mathsf{S}\ (\mathsf{S}\ n)))\ \mathsf{even}}\ (\textsf{ev-ss}^{h})$$

   is a derivation over $\mathcal R_{\mathrm{ev}}^{h}.$ So the conclusion of
   $\textsf{ev-4}$ is derivable from its premise.
2. Fix $n$ and suppose $\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}$ is derivable.
   By inversion, some instance of a rule of $\mathcal R_{\mathrm{ev}}$ with
   derivable premises has conclusion $\mathsf{S}\ (\mathsf{S}\ n)\ \mathsf{even}.$
   - It cannot be $\textsf{ev-z}$: by F3 for $\mathsf{even},$ that would need
     $\mathsf{0} \equiv \mathsf{S}\ (\mathsf{S}\ n),$ contradicting F2.
   - If it is $\textsf{ev-ss}$ with metavariable value $m,$ then
     $\mathsf{S}\ (\mathsf{S}\ m) \equiv \mathsf{S}\ (\mathsf{S}\ n)$ by F3
     for $\mathsf{even},$ so $m \equiv n$ by F3 for $\mathsf{S},$
     twice. Its premise $m\ \mathsf{even}$ is derivable, so $n\ \mathsf{even}$
     is derivable by substitutivity.
3. Let $\mathcal{R}'$ be $\mathcal R_{\mathrm{ev}}$ extended with the axiom

   $$\dfrac{}{3\ \mathsf{even}}\ (\textsf{ev-3}).$$

   Suppose $\textsf{ev-inv}$ were derivable in $\mathcal R_{\mathrm{ev}}.$ By
   Lemma 1.32(3), it would be admissible in $\mathcal{R}'.$ Its instance with
   $n := 1$ has premise $3\ \mathsf{even},$ which is derivable in $\mathcal{R}'$
   by $\textsf{ev-3},$ so $1\ \mathsf{even}$ would be derivable in
   $\mathcal{R}'.$ By inversion in $\mathcal{R}',$ some instance of a rule of
   $\mathcal{R}'$ would have conclusion $1\ \mathsf{even}.$ The cases
   $\textsf{ev-z}$ and $\textsf{ev-ss}$ are excluded exactly as in
   Example 1.28. For $\textsf{ev-3},$ F3 for $\mathsf{even}$ would give
   $3 \equiv 1,$ and then
   $\mathsf{S}\ (\mathsf{S}\ \mathsf{0}) \equiv \mathsf{0}$ by F3 for
   $\mathsf{S},$ contradicting F2. This is absurd, so
   $\textsf{ev-inv}$ is not derivable in $\mathcal R_{\mathrm{ev}}.$ ∎

> **Strength note (Theorem 1.33).** Constructive. Part 3 proves a negation by
> deriving absurdity, which P1 permits.

**Why the distinction matters.** A derivable rule is justified by derivations
from its premises, and these stay available when rules are added over the same
judgments (Lemma 1.32). An admissible rule is justified by an argument over *all*
derivations, usually by rule induction or inversion, and that argument can fail
when rules are added. Weakening, substitution into terms, and cut in the sequent
calculus (Chapters 2 and 4 and Appendix A) are admissible rather than derivable.
That is why each extension of a system must re-prove them, and why the extension
chapters list the new cases.

One caution. Definition 1.31 asks for a derivation for each instance of the rule,
and different instances may need different derivations. For example, the rule
without premises whose conclusion is $k + k\ \mathsf{even}$ is derivable in
$\mathcal R_{\mathrm{ev}},$ but its derivations grow with $k,$ and that they exist
is proved by induction on $k.$ If a system is extended by enlarging its *classes*,
and not only its rule set, there are new instances to consider, and such a rule
has to be re-proved as well.

## 1.10 Summary

- The metalanguage is informal but precisely delimited: its objects are strings
  of symbols and the expressions given by inductive definitions, and its
  principles are P1
  (intuitionistic many-sorted logic with identity), P2 (structural recursion)
  and P3 (structural induction). Rule induction is derived. The strength is
  roughly that of Heyting arithmetic.
- Statements about all inductive definitions, or about all rule sets, are schemas:
  they give one theorem for each definition that is written down.
- Formal systems are rule sets, and a judgment holds when it has a derivation,
  a finite tree that can be checked mechanically.
- Rule induction (Theorem 1.24) and inversion (Lemma 1.25) are the two ways of
  reasoning about all derivations.
- Derivable rules survive extension of the rule set. Admissible rules need not
  (Theorem 1.33).

## Exercises

Solutions are in Appendix D.

**Exercise 1.1.** Prove that identity on $\mathit{Form}$ is decidable: for all
$A, B \in \mathit{Form},$ $A \equiv B$ or $A \not\equiv B.$ You may use
Theorem 1.18.

**Exercise 1.2.** Prove that $\mathsf{0} + n \equiv n$ and
$m + n \equiv n + m$ for all $m, n \in \mathbb{N}.$ State which induction
hypotheses each proof uses.

**Exercise 1.3.** Prove that $(k + m) + n \equiv k + (m + n),$ and then that
$\mathrm{length}(\Gamma \mathbin{+\negthinspace\negthinspace+} \Delta) \equiv \mathrm{length}(\Gamma) + \mathrm{length}(\Delta).$

**Exercise 1.4.** Define $\mathrm{size} : \mathit{Form} \to \mathbb{N},$ the
number of occurrences of atoms and of $\to$ in a formula (an atom $p_n$ counts
once, whatever $n$ is), by structural recursion. Prove that
$\mathrm{size}(A) \equiv \mathrm{atoms}(A) + \mathrm{arrows}(A).$

**Exercise 1.5.** The judgment form $m \le n$ ($m, n \in \mathbb{N}$) has the
rules

$$\dfrac{}{n \le n}\ (\textsf{le-refl}) \qquad\qquad \dfrac{m \le n}{m \le \mathsf{S}\ n}\ (\textsf{le-s})$$

1. Prove that $\mathsf{0} \le n$ holds for every $n.$
2. Prove that the rule with premises $k \le m$ and $m \le n$ and conclusion
   $k \le n$ is admissible.
3. Prove that $\mathsf{S}\ \mathsf{0} \le \mathsf{0}$ is not derivable.

**Exercise 1.6.** List every derivation of $p_0 \in p_0, p_0,$ and prove that
there are no others.

**Exercise 1.7.** Consider the rule with premise $A \in \Gamma, B$ and
conclusion $A \in \Gamma.$

1. Prove that it is not admissible in $\mathcal R_{\in}.$
2. Prove that it becomes admissible when given the side condition
   $A \not\equiv B.$ Explain why the side condition is decidable.

**Exercise 1.8.** For each use of F1, F2 and F3 in Example 1.28 and in
Theorem 1.33, say which fact is used about which constructor.

## In Lean 4

*This section illustrates the chapter; it proves nothing that the chapter
relies on.* Lean's foundation is a dependent type theory with a hierarchy of
universes, an impredicative universe `Prop` of propositions, and optional
classical axioms. It is a much stronger metatheory than the one of §1.4.
Chapter 8 surveys it.

The module `lean/CurryHoward/Ch01.lean` mirrors the chapter as follows.

- An `inductive` declaration is an inductive definition in the sense of
  Definition 1.3, except that Lean's terms are not strings: Lean takes the
  constructors as primitive. It derives distinctness (F2, `N.noConfusion`) and
  injectivity (F3, `N.succ.inj`) automatically from the recursion principle of
  the type, not from a splitting lemma like Lemma 1.11.
- Functions defined by pattern matching with recursive calls on immediate
  subterms are structural recursion (P2), and the `induction` tactic is
  structural induction (P3).
- The judgment $n\ \mathsf{even}$ becomes `Even : Nat → Prop`, with one
  constructor per rule. A proof of `Even n` records only *that* the judgment
  holds. Lean's `Nat` is defined by the same two constructors as
  Definition 1.7, and `n + 2` reduces to `Nat.succ (Nat.succ n)`. The module
  uses `Nat` from `Form` onward so that the `omega` tactic can discharge
  arithmetic.
- `EvenDer : Nat → Type` has the same constructors, but lives in `Type`, so
  its elements are data. They are the derivations of Definition 1.20, and
  `EvenDer.half` is the function of Example 1.27.
- The `cases` tactic performs inversion (Lemma 1.25). In `not_even_one`, Lean
  finds that no constructor of `Even` can conclude `Even 1` and closes the
  goal, as in Example 1.28.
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

/-! ## Natural numbers (Definition 1.7) -/

inductive N where
  | zero : N
  | succ : N → N
  deriving DecidableEq, Repr

namespace N

/-- Addition by structural recursion on the second argument (Definition 1.13). -/
def add : N → N → N
  | m, zero => m
  | m, succ n => succ (add m n)

/-- Distinctness and injectivity come with every inductive type. -/
example (n : N) : zero ≠ succ n := N.noConfusion

example (m n : N) (h : succ m = succ n) : m = n := N.succ.inj h

/-- Lemma 1.16. -/
theorem succ_add (m n : N) : add (succ m) n = succ (add m n) := by
  induction n with
  | zero => rfl
  | succ n ih => show succ (add (succ m) n) = succ (succ (add m n)); rw [ih]

end N

/-! ## Implicational formulas (Definition 1.8) -/

inductive Form where
  | atom : Nat → Form
  | imp : Form → Form → Form
  deriving DecidableEq, Repr

namespace Form

/-- Number of atom occurrences (Definition 1.14). -/
def atoms : Form → Nat
  | atom _ => 1
  | imp a b => atoms a + atoms b

/-- Number of implication occurrences (Definition 1.14). -/
def arrows : Form → Nat
  | atom _ => 0
  | imp a b => arrows a + arrows b + 1

/-- Theorem 1.17, by structural induction. -/
theorem atoms_eq_arrows_succ (a : Form) : atoms a = arrows a + 1 := by
  induction a with
  | atom _ => rfl
  | imp a b iha ihb => simp only [atoms, arrows, iha, ihb]; omega

end Form

/-! ## The judgment `n even` (Definition 1.21)

Lean's `Prop` records only *that* a judgment holds. -/

inductive Even : Nat → Prop where
  | zero : Even 0
  | ss {n : Nat} : Even n → Even (n + 2)

/-- Theorem 1.26, left to right, by rule induction. -/
theorem Even.double {n : Nat} (h : Even n) : ∃ k, n = k + k := by
  induction h with
  | zero => exact ⟨0, rfl⟩
  | ss _ ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 1, by omega⟩

/-- Theorem 1.26, right to left, by structural induction on `k`. -/
theorem even_double (k : Nat) : Even (k + k) := by
  induction k with
  | zero => exact Even.zero
  | succ k ih =>
    have h : k + 1 + (k + 1) = k + k + 2 := by omega
    rw [h]
    exact Even.ss ih

/-- Example 1.28: inversion shows that `1 even` has no derivation. -/
theorem not_even_one : ¬ Even 1 := by
  intro h
  cases h

/-- Theorem 1.33(1): the rule from `n even` to `n + 4 even` is derivable. The type
alone says only that the rule is admissible. That it is derivable shows in the
proof, which applies constructors to `h` and does not inspect it. -/
theorem Even.four {n : Nat} (h : Even n) : Even (n + 4) :=
  Even.ss (Even.ss h)

/-- Theorem 1.33(2): the rule from `n + 2 even` to `n even` is admissible. -/
theorem Even.inv {n : Nat} (h : Even (n + 2)) : Even n := by
  cases h with
  | ss h' => exact h'

/-! ## Derivations as objects (Definition 1.20)

In `Type` rather than `Prop`, a derivation is data that can be inspected. -/

inductive EvenDer : Nat → Type where
  | zero : EvenDer 0
  | ss {n : Nat} : EvenDer n → EvenDer (n + 2)

/-- The number of rule instances in a derivation. -/
def EvenDer.size : {n : Nat} → EvenDer n → Nat
  | _, .zero => 1
  | _, .ss d => d.size + 1

/-- The derivation of `4 even` from Example 1.22. -/
def fourEven : EvenDer 4 := .ss (.ss .zero)

example : fourEven.size = 3 := rfl

/-- The algorithm inside the proof of Theorem 1.26 (Example 1.27): a
derivation of `n even` yields the `k` with `n = k + k`. -/
def EvenDer.half : {n : Nat} → EvenDer n → Nat
  | _, .zero => 0
  | _, .ss d => d.half + 1

example : fourEven.half = 2 := rfl

/-! ## Contexts and membership (Definitions 1.9 and 1.23) -/

inductive Ctx where
  | empty : Ctx
  | snoc : Ctx → Form → Ctx

namespace Ctx

/-- Concatenation, by recursion on the second argument (Definition 1.15). -/
def append : Ctx → Ctx → Ctx
  | g, empty => g
  | g, snoc d b => snoc (append g d) b

end Ctx

inductive Mem : Form → Ctx → Prop where
  | here {g : Ctx} {a : Form} : Mem a (Ctx.snoc g a)
  | there {g : Ctx} {a b : Form} : Mem a g → Mem a (Ctx.snoc g b)

/-- Theorem 1.29, by structural induction on `d`. -/
theorem Mem.append_right {a : Form} {g : Ctx} (h : Mem a g) :
    ∀ d : Ctx, Mem a (Ctx.append g d) := by
  intro d
  induction d with
  | empty => exact h
  | snoc d _ ih => exact Mem.there ih

end CurryHoward.Ch01
```
