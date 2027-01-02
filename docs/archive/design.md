# Design: a rigorous exposition of the Curry–Howard correspondence, built on one type theory

What the book contains, how it is built, and how the work is done. Rewritten on 2026-12-24 for the
type-first book, after the author accepted the decisions in §8 of
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md). The proposal gives
the reasons. Where the two differ on the plan of the book, this document wins.

The design of the earlier book, which was settled in an interview on 2026-12-11, is on the branch
`metatheory`. §10 says what changed.

Three marks are used:

- **Decided**: the author has decided this.
- **Kept**: this was decided for the earlier book, between 2026-12-11 and 2026-12-22, and still fits.
- **Proposed**: the author has not decided this yet. Points marked in this way need no decision before
  the work goes on.

## 1. Goal

*Kept.* A rigorous, formal exposition of the Curry–Howard correspondence with no hand-waving. Type
theory is constructed and explained, not assumed. The reader learns Lean 4 in parallel.

*Decided 2026-12-24.* The book describes one type theory, $\mathbf T,$ starting from written signs.
Chapters 1 to 4 describe $\mathbf T,$ and from chapter 5 on, the book works inside it. Logics,
λ-calculi and set theory are then studied in $\mathbf T.$ $\mathbf T$ is chosen as a part of the theory of Lean, so that Lean can check the later
chapters.

**The reader** is described in the introduction of
[style-rules-type-first.md](style-rules-type-first.md). The reader has studied mathematics beyond a
first college level, need not know logic or type theory, and wants a rigorous foundation.

## 2. Foundation

### 2.1 Three levels

*Decided.* Chapter 0 explains them to the reader.

| Level | What it is | What may be used there |
|---|---|---|
| The Description | English, restricted to exact forms of statements | what §1.1 of the book takes as given |
| $\mathbf T$ | the theory in which the book works | the rules of $\mathbf T$ |
| Systems studied in $\mathbf T$ | logics, λ-calculi, set theory | the rules of the system |

ZFC is not assumed on any level.

### 2.2 The Description

*Decided.* It is finitary: it speaks only about numbers, signs and tuples, and not about sets. What
is taken as given is stated in §1.1.1, once and completely:

- numbers, signs and tuples, with induction on numbers and on tuples;
- the rules of intuitionistic logic.

Lists are tuples of a certain form. Recursion is proved, and so the three forms of function definitions are justified (since
2027-01-01).

Everything else is defined or proved from this. The strength is that of Heyting arithmetic.

### 2.3 The theory $\mathbf T$

*Decided*, except where marked:

- *Functions*: dependent function types. Arrows are the special case.
- *Universes*: $\mathsf U_0, \mathsf U_1, \dots,$ where each is an element of the next.
- *Inductive types and families*, by a general form of definition, and not by a fixed list of types.
  Each comes with its constructors and one recursor, which serves for recursion and induction. The
  form allows families with parameters and indices, one type at a time. In the arguments of a
  constructor, the new type occurs only as the type of the argument, or as the type of the values of
  a function. This is a part of what Lean allows. The exact form is in chapter 4 of the book.
- *Equality by computation* is a judgment. It is derived step by step, by rules that a proof names.
- *Bound variables* have names. Expressions that differ only in these names are equal by
  computation.
- *Names* may be given to expressions.
- *Left out*: Lean's `Prop`, proof irrelevance, quotients, the axioms of classical logic, and a rule
  that would make pattern matching available as in Lean. Chapter 23 discusses them.
- *Strength.* $\mathbf T$ may be much stronger than arithmetic, as long as it is built from signs.

*Decided 2026-12-27.* The rules are introduced in two stages. Chapter 3 gives the rules for functions
and universes in full, and does not begin with functions without dependence. Chapter 4 gives the
rules for inductive types, first for two examples and then in the general form. After chapter 4, the
rules do not change: a later chapter that needs a type writes down an expression.

That the elements of an inductive type are freely generated is not its definition. It is proved in
chapter 4, from the outside for the elements that are written with constructors, and in $\mathbf T$
for all elements of the numbers and of the formulas.

### 2.4 What is proved about $\mathbf T,$ and what is cited

| Claim | Treatment |
|---|---|
| Unique reading, and substitution gives expressions | proved in the Description |
| Whether a list of judgments is a derivation can be checked by comparing signs | stated in §0.1.1 of the book, and shown with an example in chapter 3; not proved so far |
| Consistency, normalization, and decidability of equality by computation | cited, with an exact statement of what was proved for which theory |
| Why the Description cannot be expected to prove consistency | explained in §0.6 of the book, and in chapter 10 |

### 2.5 Strength notes

*Kept in a new form.* Each major theorem of part II has a note. It says which universes the proof
uses, and whether Heyting arithmetic would be enough, if this is known. A claim about strength is
proved or cited.

## 3. Scope

| Subject | Treatment | Chapter |
|---|---|---|
| The type theory $\mathbf T$ | Full description; theorems about it as in §2.4 | 1–10 |
| A small logic ↔ part of $\mathbf T,$ proved from the outside | Full | 7 |
| Intuitionistic propositional logic with →, ∧, ∨, ⊤, ⊥ ↔ λ→ with ×, +, 1, 0, proved in $\mathbf T$ | Full | 11–14 |
| Intuitionistic logic (→, ∧, ⊤) ↔ free cartesian closed category (Lambek) | Full (§3.4) | 16 |
| Second-order propositional logic ↔ System F | Definitions and correspondence theorem; strong normalization stated and cited | 17 |
| Many-sorted first-order intuitionistic logic ↔ λP with Σ, +, ⊥ | Full | 18 |
| Type inference (formal) | Full (§3.2) | 19 |
| Type inference in Rust and Lean 4 | Descriptive, not formal (§3.3) | 20 |
| Classical logic ↔ control operators (λμ, callcc) | Rigorous survey | 21 |
| Hilbert-style axioms ↔ S/K combinators | Rigorous survey | 22 |
| `Prop`, proof irrelevance, impredicativity, quotients, choice | Rigorous survey | 23 |
| ZFC as a system studied in $\mathbf T$ | Full for the parts listed in §3.5, otherwise survey | 24 |
| General category theory, developed in $\mathbf T$ | Full for the parts listed in §3.6, otherwise survey | 25 |

### 3.1 Theorems fully proved for the core system

*Kept.* Substitution lemma; weakening; uniqueness of types; subject reduction; progress;
Church–Rosser by parallel reduction (Tait and Martin-Löf); strong normalization; weak normalization;
consistency and the subformula property.

For λP: substitution, conversion, Church–Rosser, subject reduction, strong normalization by erasure
into λ→ (Harper, Honsell and Plotkin), and the correspondence with first-order logic.

**Normalization and consistency** (chapter 15) are proved in this order:

1. *Consistency, directly.* Each formula is mapped to a type of $\mathbf T,$ and each derivation to
   an element of it. This is the proof of §2.3 of the proposal.
2. *Strong normalization by the method of Joachimski and Matthes*, with an inductive description of
   the normalizing terms.
3. *Strong normalization by Tait's method.* In $\mathbf T,$ reducibility can be defined by recursion
   on types, with a universe. So this is one proof for all types.

For System F, strong normalization is stated and cited. That $\mathbf T$ cannot prove it is
expected, and has to be checked before the chapter says so.

### 3.2 Type inference (chapter 19)

*Kept.*

- Curry-style λ→, and its relation to Church style: erasure, with a theorem in each direction. Type
  inference finds the proposition that a proof proves. Proof search finds a term for a given type.
- First-order unification (Robinson): termination, soundness and most general unifiers, all proved.
- Principal types for λ→ (Hindley), by constraints and unification, proved.
- Hindley–Milner polymorphism and Algorithm W: soundness and completeness stated, soundness proved.
- Undecidability of type inference for System F (Wells 1999): stated and cited.
- Bidirectional type checking: soundness proved.
- *New:* how a computer finds the steps that show that two expressions of $\mathbf T$ are equal by
  computation. That this always works is cited (§2.4).

### 3.3 Type inference in practice (chapter 20)

*Kept.* Marked **descriptive, not formal**. Every claim about a real implementation cites
documentation or papers. Each mechanism is related to the formal chapter that it extends.

- **Rust:** local inference in the style of Hindley and Milner, without generalization at `let`;
  trait resolution as proof search with Horn clauses; lifetime inference as solving region
  constraints.
- **Lean 4:** bidirectional elaboration; metavariables; undecidability of higher-order unification
  (Huet) and decidability of the pattern fragment (Miller); instance search as proof search; tactics
  as interactive construction of a term for a proposition.

### 3.4 The free cartesian closed category (chapter 16)

*Kept.* The free cartesian closed category on the atoms is a formal system with the judgments
$f : A \to B$ and $f = g : A \to B.$ It corresponds to λ→ with × and 1 up to βη-equality: there are
translations in both directions, which preserve derivable equality, and are inverse to each other up
to it. Full proofs, in $\mathbf T.$ This completes the Curry–Howard–Lambek correspondence.
βη-equality for →, × and 1 is defined in chapter 13 for this purpose.

### 3.5 Set theory (chapter 24)

ZFC is studied in $\mathbf T,$ like λ→. The book does not come to rest on it.

Full proofs (*kept*, adapted to $\mathbf T$):

1. **The system.** The first-order logic of chapter 18 with `=` and `∈`. Separation, Replacement and
   ∈-induction are axiom schemas, one axiom for each formula. In $\mathbf T,$ "for every formula" is
   part of a single theorem.
2. **Choice implies excluded middle** (Diaconescu). The logic is intuitionistic, and Foundation is
   stated as ∈-induction, because its usual form already implies excluded middle. Adding Choice
   gives full ZFC. Compare Lean's `Classical.em`.
3. **Definitions.** Defined relation and function symbols can be eliminated, and adding them is
   conservative. This justifies ordinary mathematical prose as shorthand for derivations.
4. **Basic development.** Pairs, functions, ω, recursion on ω. Strings of signs coded as sets, with
   recursion and induction for them derived in ZFC.
5. **Ordinals** and transfinite recursion.

*New, decided with the proposal:* sets as trees in $\mathbf T,$ which gives a model of a constructive
set theory (Aczel).

Survey, with citations: cardinals; relative consistency and independence as statements about
derivations, with constructible sets and forcing described as translations of formulas, and no
forcing proofs; ZFC proofs as terms over constants for the axioms, and why these constants block
computation; the strength of ZFC compared with $\mathbf T$ and with Lean.

**Limits**, stated at the start of the chapter: that $\mathbf T$ proves neither the consistency of
ZFC nor the existence of a model is expected from Gödel's second incompleteness theorem and the
known results on strength. The chapter says exactly what is cited for this.

### 3.6 Category theory (chapter 25)

*Decided with the proposal.* It is developed in $\mathbf T,$ and no longer in ZFC. The arrows between
two objects come with an equality of their own, because $\mathbf T$ does not prove that functions
with equal values are equal.

- Full proofs: categories, functors, natural transformations, the Yoneda lemma, adjunctions, and the
  interpretation of λ→ in any cartesian closed category.
- Survey: Lawvere's axioms for the category of sets; categories in Lean.

## 4. Rigour

- *Decided.* **Proofs** follow §6 of the style rules. In the Description, every step names its rule.
  Proofs inside $\mathbf T$ follow §4.1.
- *Decided.* **No implicit assumptions.** What a proof uses is given in §1.1, is a rule of
  $\mathbf T,$ or has been proved. What is cited is marked as cited, and nothing that is proved
  later rests on it, unless the text says so.
- *Kept.* **Binding.** Named variables, for $\mathbf T$ as well as for the systems studied.
  Capture-avoiding substitution is formally defined, with the needed lemmas proved. The variable
  convention of Barendregt is introduced only after a lemma that justifies it. De Bruijn indices are
  in appendix B.
- *Kept.* **Typing.** Church style throughout part II, so that the correspondence is a bijection
  between derivations and typed terms, and is proved as one. Terms and derivations are defined
  independently of each other. Curry style appears in chapter 19.
- *Kept.* **Logic.** Natural deduction with sequents is primary. The tree style is shown once and
  proved equivalent. The sequent calculus LJ and cut elimination are in appendix A.
- *Kept.* **Proofs by cases on the form** are written out in every case for the core system. A case
  may be given by exchanging named symbols in another one, if this really gives the proof. Later
  systems may list only the new cases.
- *Kept.* **Motivation.** The interpretation of Brouwer, Heyting and Kolmogorov is required
  motivation, now in chapter 7. The index has a historical note of one page, with primary
  references. No philosophy beyond that.

**The correspondence before it is a theorem in** $\mathbf T.$ *Decided.* Chapter 7 first describes a
small logic from signs, and proves from the outside that its derivations correspond to elements of
types of $\mathbf T.$ Then it adopts the definition: a proposition is a type, and a proof is an
element of it. Chapter 14 proves the correspondence inside $\mathbf T.$

### 4.1 Proofs inside $\mathbf T$

*Decided 2026-12-24.* A theorem of $\mathbf T$ is a type, and a proof of it is a term with a
derivation. From chapter 5 on, the text gives such a proof in English, in numbered steps:

- **Phrases.** A fixed table in the book says which English phrase stands for which part of a term.
  For example, "Suppose $A,$ and call the proof $x$" stands for $\lambda x : A.$ A new phrase is
  added to the table before it is used.
- **What is written.** Every step that builds a part of the term is written, and names its rule or
  lemma. Every step that uses equality by computation is written too.
- **What is left out.** Only the steps of these two kinds may be left out:
  1. those showing that an expression is a type, if they use neither the rule Conversion nor a rule
     whose conclusion is an equation;
  2. those showing that a context is in order, if the steps for the types declared in it fulfil the
     same condition.

  Any further kind is added to this list in the book before it is left out.
- **Universes.** Where the text defines a type, it says in which universe the type is.
- **Lean.** The full term stands in the section "In Lean 4", where Lean checks its type.

*Why there is a condition.* It is not always obvious that an expression is a type. Let
$\mathsf{Vec}\ A\ n$ be the type of the lists of $n$ elements of $A.$ An equation between an element
of $\mathsf{Vec}\ A\ (n + 1)$ and one of $\mathsf{Vec}\ A\ (\mathsf{succ}\ n)$ is a type only
because $n + 1$ is equal to $\mathsf{succ}\ n$ by computation. And the equation
$(u \mathbin{+\negthinspace+} v) \mathbin{+\negthinspace+} w = u \mathbin{+\negthinspace+} (v \mathbin{+\negthinspace+} w)$
is not a type for such lists, although it looks right: the lengths $(n + m) + k$ and $n + (m + k)$
are not equal by computation. Under the condition, the types fit together sign for sign.

## 5. Notation and rendering

How the text is written (structure, order, sentences, proofs) is governed by
[style-rules-type-first.md](style-rules-type-first.md), which takes precedence over this section
where they differ. The rendering rules below are constraints that those rules respect.

- Targets: the site built with mdBook, Typora (LaTeX enabled) and GitHub. Use the MathJax subset that
  all of them render: `$…$`, `$$…$$`, `\dfrac`, `array`.
- On the published site, the formulas are MathML, which the browser draws without MathJax.
  `tools/render-math.mjs` makes it with Temml, after mdBook has built the pages, and the build fails if
  Temml does not know a command. The reason is memory: with MathJax, Safari on the iPhone gave up on
  chapter 1. So each chapter can stay one page. A local `mdbook build` alone still uses MathJax
  (`theme/head.hbs`). The font is Latin Modern Math, in `theme/math/`. *(Added 2027-01-02.)*
- Statements of the Description are written with $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$
  $\Leftrightarrow,$ $\bigwedge,$ $\bigvee,$ $\sim$ and $\sharp,$ as in the earlier book. The signs
  $\wedge,$ $\vee,$ $\to,$ $\forall$ and $\exists$ belong to the logics that are studied.
  *(Decided 2026-12-24.)*
- Rules of $\mathbf T$ and of the Description are set out in tables, with a name for each rule. For
  the systems of part II, inference rules may also be written as
  `$$\dfrac{\text{premises}}{\text{conclusion}}\ (\textsf{rule})$$`, and derivation trees as nested
  `\dfrac`. No `bussproofs`: GitHub does not load it.
- GitHub runs Markdown over the formulas before MathJax sees them, so the
  following rules apply. *(Added 2026-12-12, after testing against GitHub's
  renderer; `\textsc` was specified originally, but GitHub's converter
  lacks it.)*
  - No backslash followed by punctuation, because GitHub drops the backslash.
    Use `\ ` for `\,` and `\;`, `\negthinspace` for `\!`, `\lbrace` and
    `\rbrace` for `\{` and `\}`, and `\cr` for `\\`.
  - No `_` directly after `}`, `)` or other punctuation, because it can be read
    as emphasis. Write `\mathcal R_{x}`, `\underbrace{…}\limits_{k}` and
    `\mathop{\textsf{r}}\nolimits_{n}`. Use `\ast` for `*`.
  - An opening `$` follows only a space, `(`, `**` or the start of a line, never
    `"`. Inline formulas do not span lines and do not occur inside `*…*`.
  - Inside a list item, a display formula is on one line, `$$…$$`, with a blank
    line before and after. It contains no `\begin…\end`, which GitHub does not
    render there; put an `array` outside the list.
  - A full stop, comma or semicolon after an inline formula goes inside it, as
    in `$x.$`. GitHub makes each formula a separate box, and a browser may
    otherwise start a new line between the box and the punctuation.
  - GitHub stops rendering formulas once a page's total cost passes 2,000, where
    a formula costs one plus its number of `{`. This no longer constrains the
    chapters: they are published with mdBook on GitHub Pages, which has no such
    limit. GitHub's own view of a longer file is incomplete. *(Changed
    2026-12-19; before, each file had to stay below 1,900.)*
- The blocks of proofs (style-rules-type-first.md §6.1) are Markdown quotes. `theme/steps.css` gives them
  a vertical line on the left and the normal text color, in mdBook and in Typora. mdBook alone would draw
  lines above and below, and Typora would print the text in grey. In Typora, the file has to be copied into
  the themes folder, as its header says. GitHub ignores it, so the text of the blocks stays grey there.
  mdBook comes first, and Typora second. *(Added 2027-01-01.)*
- `tools/check.mjs` checks a chapter against these rules and prints its cost.
  Run it after every change to a formula, from the project root:
  `node tools/check.mjs docs/<chapter>.md`. Its header gives the one-time
  install command.
- The index carries a notation table; each symbol is introduced before use.
- A term is set in bold italics, `***term***`, at the place where it is defined, and nowhere else
  (style-rules-type-first.md §1.3). Plain italics are for emphasis, labels such as *Proof*, and
  mentions before the definition, which only an introduction may make (§2 there).
- Code font is for Lean and for file names only. In formulas, typewriter type is used only for
  `\texttt{+1}`, the notation for the next number (§1.1.1 of the book).

## 6. Pedagogy

- *Kept.* Worked examples in every chapter. In part II, each proof is shown side by side with its
  term, and each normalization step with its reduction step.
- *Kept.* Exercises at the end of each chapter; solutions in appendix C.
- *Kept, extended.* From chapter 4 on, each chapter ends with a separate section **"In Lean 4"**, which
  quotes its Lean module. The text contains the proofs. Lean checks them, but does not replace them.
  *Decided:* the Lean version of a theorem stands only in this section, and not next to the theorem.

## 7. Layout

### 7.1 Documents (`docs/`)

The chapter plan is that of §4 of the proposal, except that inductive types come directly after
functions (decided on 2026-12-27). The names of the files that do not exist yet are *proposed*.

**Part I. The type theory**

| File | Content |
|---|---|
| `index.md` | Roadmap, dependencies, notation table, historical note, references |
| `00-theories-and-metatheory.md` | Theories; object language and metalanguage; the three levels; where the Description begins |
| `01-numbers-signs-and-lists.md` | What is taken as given; how proofs are written; numbers, lists, inductive definitions |
| `02-expressions.md` | Symbols, expressions, unique reading, free and bound variables, substitution |
| `03-judgments-and-derivations.md` | Contexts, rules for functions and universes, equality by computation, checking a derivation |
| `04-inductive-types.md` | The numbers and the formulas; the general form; the rules; elements built with constructors; families and equality; free generation, proved from the outside and in $\mathbf T$ |
| `05-data-and-recursion.md` | Truth values, pairs, sums, lists, functions on numbers; how recursion is used |
| `06-dependent-types.md` | Families of types, dependent pairs, induction as recursion with dependent types |
| `07-propositions-as-types.md` | Motivation; the correspondence for a small logic; the logical signs as types; what is not provable |
| `08-proofs-in-english.md` | How a written proof stands for a term, and how it looks in Lean |
| `09-equality.md` | How proofs of equality are used; deciding equality; what cannot be proved about functions |
| `10-what-the-theory-is.md` | Consistency, strength, normalization, limits of the Description; with citations |

**Part II. Logics and λ-calculi**

| File | Content |
|---|---|
| `11-natural-deduction.md` | Intuitionistic propositional logic; equivalence with tree style; detours |
| `12-untyped-lambda-calculus.md` | Syntax, substitution, the variable convention justified, β, Church–Rosser |
| `13-simply-typed-lambda-calculus.md` | Church-style λ→ with ×, +, 1, 0; βη-equality; substitution, weakening, uniqueness of types, subject reduction, progress |
| `14-the-correspondence.md` | Bijection theorem; normalization ↔ reduction; worked examples |
| `15-normalization-and-consistency.md` | §3.1 above; subformula property |
| `16-cartesian-closed-categories.md` | §3.4 above |
| `17-system-f.md` | Second-order propositional logic ↔ System F |
| `18-dependent-types-as-an-object.md` | First-order logic and λP, defined in $\mathbf T$ and compared |
| `19-type-inference.md` | §3.2 above |
| `20-type-inference-in-practice.md` | §3.3 above |

**Part III. Beyond the theory**

| File | Content |
|---|---|
| `21-classical-logic.md` | λμ and callcc (survey); classical reasoning compared with that of the book |
| `22-hilbert-systems-and-combinators.md` | Hilbert systems ↔ S/K; bracket abstraction (survey) |
| `23-from-the-theory-to-lean.md` | `Prop`, proof irrelevance, quotients, choice, and what each of them adds (survey) |
| `24-set-theory.md` | §3.5 above |
| `25-category-theory.md` | §3.6 above; inductive types as initial algebras of functors |
| `appendix-a-sequent-calculus.md` | LJ and cut elimination |
| `appendix-b-de-bruijn-indices.md` | The alternative to named variables |
| `appendix-c-solutions.md` | Exercise solutions |

Each chapter depends only on earlier ones.

**State.** Chapters 0 to 4 are written. The author has not yet accepted
them as a whole. §1.1 and the layout of all proofs are new since 2027-01-01. What was checked is in
[notes-on-chapters-0-to-4-20261227.md](notes-on-chapters-0-to-4-20261227.md).

### 7.2 Lean (`lean/`)

- *Kept.* A Lake project with `lean/lean-toolchain` (`leanprover/lean4:v4.35.0`) and
  `lean/lakefile.lean`. Core Lean 4 only, no Mathlib. `lake build` checks every module, so nothing
  quoted in a chapter is unchecked.
- *Decided with the proposal.* From chapter 4 on, each definition and theorem of $\mathbf T$ has a counterpart in
  `lean/CurryHoward/ChNN.lean`. It is written with recursors, and with types of its own in place of
  those in Lean that belong to `Prop`, above all equality.
- *Decided with the proposal.* The script `lean/audit/CheckBook.lean` checks for each theorem that it uses no axioms, and that
  nothing on which it depends belongs to `Prop`. The script does not show that Lean uses only the
  equalities by computation that $\mathbf T$ has (§5 of the proposal). The chapters name this limit.
- *Proposed.* `lean/audit/` also holds Lean proofs for the Description: `Chapters1And2.lean` for the
  lemmas of chapters 1 and 2, with numbers, signs and lists defined anew, and `Chapter4.lean` for
  §4.5, with all 30 rules of $\mathbf T.$ No chapter quotes them, and `lake build` does not cover them.

### 7.3 Dev container

*Kept.* `.devcontainer/` is adapted from that of a Lean tutorial. It keeps the mount of `~/.elan`,
`ELAN_HOME`, the `PATH` line in `setup.sh`, the extension `leanprover.lean4` and the
`workspaceMount`. `devcontainer.env` contains secrets and is not tracked by git.

## 8. Process

*Proposed*, following how the first chapters have been written:

1. The author reviews chapters 0 to 4. Each remark leads to a correction there and in similar
   passages, to a rule in the style rules if it is general, and to a new run of the checks.
2. The other chapters are written one at a time, in order. Each one is checked by the programs, and
   by reading it against the style rules and [review-checklist.md](review-checklist.md). Then the
   work stops until the author has reviewed it.
3. Independent readers, as in [review-method.md](review-method.md), are used only after the author
   has agreed to their number and cost.

Commits go on the branch `aicode`, when the author asks for them. The author merges and pushes. The
site is built from `main`.

## 9. Decided points, and what is out of scope

**Decided on 2026-12-24:** the order of the rules for functions (§2.3), the direction for the general
form of inductive definitions (§2.3), proofs inside $\mathbf T$ (§4.1), and the place of the Lean
versions (§6).

**Decided on 2026-12-27:** inductive types come in chapter 4, directly after functions, and the rules
of $\mathbf T$ are complete after it. Free generation is a theorem, and not the definition of an
inductive type. The chapters stand directly in `docs/`.

**Waiting for the author's review:** the exact general form, in chapter 4. The signs and forms of
expressions that it needs are already in chapters 1 and 2.
[proposal-inductive-definitions-20261224.md](proposal-inductive-definitions-20261224.md) is replaced
by this chapter.

**Possible later addition.** Free generation in $\mathbf T$ for all inductive types at once, as a
theorem of the Description. The author may want it later (remark of 2026-12-27). At present, only
induction is general. That different constructors have different values, and that constructors are
injective, is proved for the numbers and the formulas. §4.8.2 of the book explains what is missing:

- functions such as $\mathsf F$ and $\mathsf{pred},$ calculated from any constructor list;
- lemmas about all derivations, for example that $A$ stands for a type whenever
  $\Gamma \vdash a : A$ is derivable;
- a form of injectivity for arguments whose types depend on earlier arguments;
- the same for families. Definition 4.5 and Theorems 4.4 and 4.5 are about single types.

Until then, a chapter that needs one of these facts for another type proves it for this type.

**Out of scope.** *Kept, adapted.* Proofs of normalization and consistency for $\mathbf T;$ theorems
about Lean's own theory; strong normalization of System F; an exact account of higher-order
unification; Mathlib; the philosophy of intuitionism beyond what chapter 7 needs; proofs about
cardinals, constructible sets and forcing.

## 10. What changed from the design of the earlier book

| Earlier | Now |
|---|---|
| The base is a metatheory $\mathbf M$ about strings, extended by definitions | One type theory $\mathbf T,$ described from signs (§2) |
| Theorems about all inductive definitions or all predicates are schemas | Those about all predicates in a universe are single theorems. Those about all inductive definitions stay schemas. |
| Metatheory of strength Heyting arithmetic, proved consistent with the help of sets | The Description has this strength. $\mathbf T$ is much stronger, and its consistency is cited. |
| Martin-Löf type theory: definitions only, in chapter 9 | It is the theory of the book |
| Cartesian closed categories before normalization | After it (chapter 16) |
| Category theory in ZFC | In $\mathbf T$ (chapter 25) |
| Appendix C on a classical metatheory | Part of chapter 21. The solutions are now appendix C. |
| Lean sections are illustrations | From chapter 4 on, Lean checks every definition and theorem of $\mathbf T$ |
| Chapters written one after the other without stopping | One at a time, with a review after each (*proposed*) |
| Italics for *and*, *or*, *if … then* wherever a statement is shown | Left out: the chapters do not use them, because its statements are English sentences (*proposed*) |
