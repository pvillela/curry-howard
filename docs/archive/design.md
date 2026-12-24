# Design: A Rigorous Exposition of the Curry–Howard Correspondence

> **Status (2026-12-24).** This describes the earlier plan, in which the base is a metatheory. Its
> files are on the branches `metatheory` and `typed-metatheory`. The book now follows
> [proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md). Of this
> document, only the rendering rules of §5 are known to apply unchanged. The rest has not been
> revised yet.

Decisions settled in a design interview on 2026-12-11, refining
[Prompt-20261211.md](Prompt-20261211.md). The chapters, and any later revision
of them, are checked against this document.

## 1. Goal

A rigorous, formal exposition of the Curry–Howard correspondence with no
hand-waving. Type theory is constructed and explained, not assumed. The reader
is learning Lean 4 in parallel.

## 2. Assumed background and metatheory

### 2.1 Assumed of the reader

Familiarity with: BNF grammars; functions and relations as informal notions;
proof by induction on ℕ; the idea of a formal language; the *syntax* of
first-order logic, used only as notation in the metalanguage. Every proof
system and every type system is built from scratch.

### 2.2 The metatheory (chapter 1)

ZFC is **not** assumed: it would place a powerful formal theory in the
background of a work whose point is to build formal systems from nothing.
Instead the metatheory is made explicit and first-class:

1. **Object language vs metalanguage.** The distinction is stated explicitly.
   The regress must stop at an informal but precisely delimited metalanguage;
   the text says so and says exactly where it stops.
2. **Objects.** The primitive objects are strings over symbols. The
   expressions of an inductive definition (terms, types, contexts,
   derivations) are strings in prefix form, `c t₁ … tₖ`, where each constructor
   symbol `c` has a fixed signature and constants have arity 0. A signature is
   itself a string, built from symbols of a second kind, the class symbols.
   Distinctness and injectivity of constructors are proved by a unique-splitting
   lemma, not assumed. "Tree" names a way of picturing an expression. No sets in the ZFC
   sense. *(Amended 2026-12-11 in the chapter 1 review; originally, finite
   trees were primitive.)*
3. **Reasoning principles, listed exhaustively.** Intuitionistic first-order
   logic over a single kind of object, strings; simple assumptions about strings
   and about each inductive definition; definition by structural recursion; and
   induction on the natural numbers, from which structural induction and rule
   induction are derived. The exact list is in
   [metalanguage-spec.md](https://github.com/pvillela/curry-howard/blob/metatheory/docs/archive/metalanguage-spec.md), with its sources, and chapter 1
   must agree with it. Any classical step is flagged. Strength:
   roughly Heyting arithmetic. Inductive definitions and rule sets are not
   objects, so theorems about all of them are schemas. No statement may contain
   an inductive definition that varies with a quantified object. *(Added
   2026-12-13 after an audit of chapter 1.)*
4. **Strength notes.** Each major theorem carries a note stating what it
   actually requires of the metatheory, and whether its proof is
   constructive.
5. **Normalization.** For λ→ and λP the primary strong normalization proof is
   Joachimski–Matthes (inductive characterization of SN terms, nested
   structural induction, formalizable in arithmetic). Tait's reducibility
   method is given second, with an exact account of why, done naively, it is a
   per-type schema and what stronger metatheory makes it uniform. For System F,
   reducibility candidates require impredicative second-order comprehension;
   SN for F implies the consistency of second-order arithmetic, so by Gödel's
   second incompleteness theorem no weaker metatheory proves it. Stated and
   cited, not proved.
6. **Addendum (appendix C).** How the exposition would differ under a
   classical metatheory (roughly Peano arithmetic).

The Lean sections note that Lean's own foundation is a further, much stronger
metatheory.

## 3. Scope

| Logic ↔ type system | Treatment |
|---|---|
| Implicational intuitionistic propositional logic ↔ λ→ | Full |
| Adding ∧, ∨, ⊤, ⊥ ↔ ×, +, 1, 0 | Full |
| Many-sorted first-order intuitionistic logic ↔ λP with Σ, +, ⊥ | Full |
| Martin-Löf type theory (Π, Σ, +, 0, 1, Id, ℕ, universes) | Definitions only, no metatheory |
| Calculus of Inductive Constructions; Lean's `Prop`, proof irrelevance, impredicativity | Rigorous survey |
| Second-order propositional logic ↔ System F | Chapter: definitions and correspondence theorem; SN stated and cited |
| Classical logic ↔ control operators (λμ, callcc) | Rigorous survey |
| Intuitionistic logic (→, ∧, ⊤) ↔ free cartesian closed category (Lambek) | Full (§3.5) |
| Hilbert-style axioms ↔ S/K combinators | Rigorous survey |
| Type inference (formal) | Full |
| Type inference in Rust and Lean 4 | Descriptive, not formal |
| ZFC as a formal system over the metatheory | Full for the parts listed in §3.4, otherwise survey |
| General category theory, developed in ZFC | Full for the parts listed in §3.6, otherwise survey |

### 3.1 Metatheorems fully proved for the core system

Substitution lemma; weakening; uniqueness of types; subject reduction;
progress; Church–Rosser via Tait–Martin-Löf parallel reduction; strong
normalization (Joachimski–Matthes, then Tait); weak normalization;
consistency and the subformula property as corollaries.

For λP: substitution, conversion, Church–Rosser, subject reduction, strong
normalization by erasure into λ→ (Harper–Honsell–Plotkin), and the
correspondence with first-order logic.

### 3.2 Type inference (chapter 10), full rigor

- Curry-style λ→; its relation to Church style (erasure, a theorem in each
  direction). Type inference reconstructs the proposition a proof proves; its
  dual, proof search, finds a term for a given type.
- First-order unification (Robinson): termination, soundness, most-general
  unifier, all proved.
- Principal types for λ→ (Hindley), via constraint generation and
  unification, proved.
- Hindley–Milner `let`-polymorphism and Algorithm W: soundness and
  completeness stated, soundness proved.
- Undecidability of inference for System F (Wells 1999): stated and cited.
- Bidirectional type checking: soundness proved.

### 3.3 Type inference in practice (chapter 11)

Marked **descriptive, not formal**. Every claim about a real implementation
cites documentation or papers rather than being asserted. Each mechanism is
mapped onto the formal chapter it extends.

- **Rust:** HM-style local inference without `let`-generalization; trait
  resolution as Horn-clause proof search; lifetime inference as region
  constraint solving.
- **Lean 4:** bidirectional elaboration; metavariables; undecidability of
  higher-order unification (Huet) and decidability of the pattern fragment
  (Miller); instance search as proof search; tactics as interactive
  construction of a term for a proposition.

### 3.4 Set theory (chapter 14)

*(Added 2026-12-13.)* ZFC is an object of study, like λ→. The metatheory does
not come to rest on it. Two limits are stated at the start of the chapter:

- The metatheory can neither exhibit a model of ZFC nor prove ZFC consistent
  (Gödel's second incompleteness theorem, if ZFC is consistent). "Constructing a
  set" in ZFC means deriving that exactly one set has a given property.
- Formulas of ZFC are objects of the metatheory. So "for every formula φ, ZFC
  derives …" is a single metatheorem, although it is a schema from the point of
  view of ZFC.

Full proofs:

1. **The system.** First-order logic (chapter 9) with `=` and `∈`. Separation,
   Replacement and ∈-induction are rules without premises that have a
   metavariable ranging over formulas, so ZFC is a finite rule set in the sense
   of chapter 1.
2. **Choice implies excluded middle** (Diaconescu). The base logic is
   intuitionistic, and Foundation is stated as ∈-induction, because its usual
   form already implies excluded middle. Adding Choice gives full ZFC. Compare
   Lean's `Classical.em`.
3. **Definitions.** Defined relation and function symbols can be eliminated, and
   adding them is conservative. This justifies ordinary mathematical prose as
   shorthand for derivations.
4. **Basic development.** Pairs, functions, ω, recursion on ω. Strings coded as
   sets, with P2 and P3 of chapter 1 derived in ZFC for the coded expressions.
5. **Ordinals** and transfinite recursion.

Survey, with citations:

- Cardinals.
- Independence, as a translation of derivations: relative consistency is a
  statement about strings, provable in the metatheory. Constructible sets and
  forcing are described as translations of formulas, defined by recursion on
  the formula. No forcing proofs.
- The link to Curry–Howard: ZFC proofs as terms over axiom constants, and why
  those constants block computation; Aczel's interpretation of sets as trees in
  type theory; the strength of ZFC compared with Lean.

### 3.5 The free cartesian closed category (chapter 6)

*(Added 2026-12-13; replaces the survey of cartesian closed categories that was
planned together with classical logic.)*

The free cartesian closed category on the atoms is a formal system with
judgments `f : A → B` and `f = g : A → B`. It corresponds to λ→ with × and 1 up
to βη-equality: there are translations in both directions, which preserve
derivable equality and are inverse to each other up to it. Full proofs, directly
over the metatheory. The chapter completes the Curry–Howard–Lambek
correspondence. It depends only on chapters 1–5 and uses no set theory.

βη-equality for →, × and 1 is defined in chapter 4 for this purpose. The
metatheorems of §3.1 remain about the reduction relation stated there, without η.

### 3.6 General category theory (chapter 15)

*(Added 2026-12-13.)* The metatheory cannot quantify over arbitrary categories,
so general category theory is developed as theorems of ZFC. The chapter depends on
chapter 14, except for its ordinals and surveys, and on chapter 6.

1. **In ZFC, full proofs.** Small categories, functors, natural transformations,
   the Yoneda lemma, adjunctions, and the interpretation of λ→ in any small
   cartesian closed category. Large categories, such as the category of sets, are
   given by formulas. Theorems about all of them are single metatheorems that
   quantify over formulas.
2. **Survey, with citations.** Lawvere's axioms for the category of sets;
   categories in type theory, as in Lean.

## 4. Rigor policy

- **Binding.** Named variables; α-equivalence and capture-avoiding
  substitution formally defined, with the needed lemmas proved. The Barendregt
  variable convention is introduced only after a stated lemma that justifies
  it. De Bruijn indices in appendix B.
- **Typing.** Church style throughout, so the correspondence is a genuine
  bijection between derivations and typed terms, proved as one. Curry style
  appears in chapter 10.
- **Logic side.** Sequent-style natural deduction (Γ ⊢ A) is primary; tree
  style shown once and proved equivalent. Sequent calculus LJ and cut
  elimination in appendix A.
- **Inductive proofs.** Every case written out for the core system. "Similar"
  is allowed only for exact mirror cases (inl/inr, fst/snd), and the mirror is
  named explicitly each time. Extension chapters may list only the new cases.
- **Motivation.** The BHK interpretation is required motivation in chapter 2.
  A one-page historical note in the index, with primary references. No
  philosophy beyond that.

## 5. Notation and rendering

How the text is written (structure, order, sentences, proofs) is governed by
[style-rules-type-first.md](style-rules-type-first.md), which takes precedence over this section where they differ. The
rendering rules below are constraints that those rules respect. *(Added 2026-12-21.)*

- Targets: Typora (LaTeX enabled) and GitHub. Use the MathJax subset both
  render: `$…$`, `$$…$$`, `\dfrac`, `array`.
- Inference rules: `$$\dfrac{\text{premises}}{\text{conclusion}}\ (\textsf{rule})$$`.
  Derivation trees are nested `\dfrac`. No `bussproofs`: GitHub does not load
  it. Exception: the rules of logic of the meta-level theories (§0.3.1) are set
  out in a table, with the columns Rule, Premises and Conclusion, because there
  are many of them and proofs refer to them by name. *(Exception added
  2026-12-22.)*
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
- `tools/check.mjs` checks a chapter against these rules and prints its cost.
  Run it after every change to a formula, from the project root:
  `node tools/check.mjs docs/<chapter>.md`. Its header gives the one-time
  install command.
- The index carries a notation table; each symbol is introduced before use.
- A term is set in bold italics, `***term***`, at the place where it is defined
  (inside its definition block, style-rules-type-first.md §1.3) and nowhere else. Plain
  italics are for emphasis, labels such as *Proof*, and mentions before the
  definition, which only an overview may make (style-rules-type-first.md §2).
- Metalanguage connectives and quantifiers (*and*, *or*, *if … then*, *not*, *for
  all*, *there exists … such that*, *absurdity*) are in italics wherever the text
  shows a statement: displayed, quoted, or given as the meaning of a name such as
  $\varphi$. In a formula, use `\textit{…}`. In all other sentences they are plain.
  Code font is for Lean only. *(Added 2026-12-13 in the chapter 1 review.)*

## 6. Pedagogy

- Worked examples in every chapter: each proof shown side by side with its
  term, and each normalization step with its reduction step.
- Exercises at the end of each chapter; solutions in appendix D.
- Each chapter ends with a clearly separated **"In Lean 4"** section quoting
  its Lean module verbatim. Illustration, not proof.

## 7. Layout

### 7.1 Documents (`docs/`)

| File | Content |
|---|---|
| `00-index.md` | Roadmap, dependency graph, notation table, historical note, references |
| `00-metatheory.md` | Introduction to chapter 0, the metatheory. Its parts are in `00-1-first-layer.md` and `00-2-second-layer.md`, and its appendix in `00a-two-layers.md` *(added 2026-12-22)* |
| `01-metatheory-and-inductive-definitions.md` | Object vs metalanguage, reasoning principles, inductive definitions, structural and rule induction, judgments, derivations |
| `02-intuitionistic-natural-deduction.md` | BHK; sequent-style ND for →∧∨⊤⊥; equivalence with tree style; detours |
| `03-untyped-lambda-calculus.md` | Syntax, α, substitution, Barendregt convention justified, β, Church–Rosser |
| `04-simply-typed-lambda-calculus.md` | Church-style λ→ with ×, +, 1, 0; βη-equality; substitution, weakening, uniqueness of types, subject reduction, progress |
| `05-the-correspondence.md` | Bijection theorem; normalization ↔ reduction; worked examples |
| `06-cartesian-closed-categories.md` | Free CCC ↔ λ→ with ×, 1 up to βη (Curry–Howard–Lambek) |
| `07-normalization.md` | SN (Joachimski–Matthes, Tait); consistency; subformula property; strength notes |
| `08-system-f.md` | Second-order propositional logic ↔ F; SN cited; Gödel note |
| `09-dependent-types.md` | λP full; MLTT definitions; CIC and Lean survey |
| `10-type-inference.md` | Curry style, unification, principal types, HM and W, bidirectional typing, undecidability for F |
| `11-type-inference-in-practice.md` | Rust and Lean 4, descriptive, cited |
| `12-classical-logic.md` | λμ and callcc (survey) |
| `13-hilbert-systems-and-combinators.md` | Hilbert ↔ S/K; bracket abstraction (survey) |
| `14-set-theory.md` | ZFC as a formal system; choice implies excluded middle; definitions; ω, coded strings, ordinals; cardinals and independence (survey) |
| `15-category-theory.md` | General category theory in ZFC; categories as a foundation (survey) |
| `appendix-a-sequent-calculus.md` | LJ and cut elimination |
| `appendix-b-de-bruijn-indices.md` | The fully formal alternative to named variables |
| `appendix-c-classical-metatheory.md` | How a classical metatheory would differ |
| `appendix-d-solutions.md` | Exercise solutions |

Ordering principle: each chapter depends only on earlier ones.

### 7.2 Lean (`lean/`)

A Lake project: `lean/lean-toolchain` (`leanprover/lean4:v4.35.0`),
`lean/lakefile.lean`, and `lean/CurryHoward/ChNN.lean`, one module per
chapter. Core Lean 4 only, no Mathlib. `lake build` checks every module, so
nothing quoted in a chapter is unchecked. `lean/.lake/` is gitignored.

`lean/audit/` holds machine checks of the text's own metatheory, which no chapter
quotes and `lake build` does not cover. `Audit.lean` checks the string core of
chapter 1, `Rules.lean` checks §1.7–1.9, and `Spec.lean` is a model of
`metalanguage-spec.md`. Run each from `lean/`, for example with
`lake env lean audit/Spec.lean`, whenever the definitions it models change.

### 7.3 Dev container

`.devcontainer/` is adapted from the Lean tutorial's devcontainer, keeping
only the host-elan pieces: the same-path `~/.elan` mount, `ELAN_HOME`, the
PATH line in `setup.sh`, the `leanprover.lean4` extension and the same-path
`workspaceMount`. It drops Charon, the Rust nightly and Aeneas, the Mathlib
cache mount and `MATHLIB_CACHE_DIR`, and the `bootstrap.sh` call. The base
image and the Rust and Node features are unchanged, so Docker's layer cache is
shared. `devcontainer.env` (secrets) stays gitignored.

## 8. Process

1. Write this document.
2. Adapt `.devcontainer/`; the user reviews the diff. **Commit.**
3. The user rebuilds the container.
4. Write chapter 01 and the Lean skeleton. **Commit**, then stop for review;
   review changes go in a follow-up commit.
5. Write the remaining chapters in order, without stopping, **committing after
   each chapter** (appendices after chapter 15). All chapters are written by
   one author for consistent notation; after each, a separate reviewer
   subagent checks the proofs case by case for gaps and hand-waving, and its
   findings are fixed before moving on.

Commits go on branch `aicode`. Message form:
`docs: chapter 04 — simply typed λ-calculus`.

## 9. Out of scope

Full metatheory of MLTT, CIC and System F; the unification algorithm for
higher-order patterns (described, not specified); Mathlib; philosophy of
intuitionism beyond BHK; proofs about cardinals, constructible sets and forcing.
