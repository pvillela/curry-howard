# Style rules

How the chapters and appendices are written. The rules come from the review of chapter 0 in
[defects-20261220.md](defects-20261220.md). They apply to chapter 0, its appendix, and all later
chapters.

They add to three other documents, and do not repeat them:

- [design.md](design.md), section 5: notation and rendering (LaTeX subset, `tools/check.mjs`,
  bold italics for defined terms).
- [review-checklist.md](review-checklist.md): the kinds of blocking defect and the clarity test.
- [review-method.md](review-method.md): how a chapter is reviewed. *(Added 2026-12-23.)*

**Precedence.**

- Where an earlier rule on how the text is written or reviewed conflicts with these rules, these
  rules win. design.md §5 and review-checklist.md have been amended to agree with them, and say so.
- The rendering rules of design.md §5 are constraints, which these rules respect. For example, a
  formula never opens directly after `[` (§5.2).
- The proposals in defects-20261220.md are drafts. Where their wording breaks one of these rules
  (for example, a justification in brackets that opens with a formula), the rules win when the
  proposal is carried out.

Section 9 lists the decisions that are still open.

## 1. Structure

### 1.1 Headings

| Level | Used for | Example |
|---|---|---|
| `#` | page: a chapter, a part of a chapter, or an appendix | `# Part I. The first layer: signs and strings of signs` |
| `##` | section | `## 0.5 Definitions and extensions` |
| `###` | subsection | `### 0.5.3 Function definitions` |
| `####` | numbered sub-subsection | `#### 0.5.3.2 Form (a): explicit definition` |

- Every logically cohesive block longer than about two paragraphs gets a numbered sub-subsection.
  Then the hierarchy can be seen, and the block can be cited ("§0.5.3.2").
- A labeled block (§1.3) with its proof counts as such a block. *(Made precise 2026-12-22.)*
- A bold run-in heading (`**Lists.**`) is used only for an item of a single paragraph. A list, table
  or display that belongs to the paragraph counts as part of it. *(Made precise 2026-12-22.)*
- The introduction of a chapter has headings without numbers: `## Theories`. *(Added 2026-12-22.)*
- An appendix numbers its sections in the same way: `## 0.A.1 …`.

### 1.2 Roadmap

A section or subsection that has parts opens with a list of them, in one sentence. Each part is
named by its full heading, in italics and with a capital first letter, followed by its number: "This
section has three parts: *Lists, signs and numbers* (§0.1.1), *Recursion and induction* (§0.1.2),
and *The description* (§0.1.3)." These are names of sections, and not mentions of terms (§2). So a
term inside a name is not set in italics separately. *(Decided 2026-12-22.)* The introduction of the
chapter lists the sections of each part in the same way, as bullets, and may add what each is about.

### 1.3 Labeled blocks

- Definitions, examples, theorems, lemmas, corollaries and remarks each begin with a label in bold:
  **Definition 0.n (name).**, **Theorem 0.n (name).**, **Example.**, **Remark.** Each has its own
  label, so there is no **Remarks.** An example that is only part of a paragraph or of a list item
  begins with "For example", and has no label. *(Made precise 2026-12-22.)*
- Main definitions, those that later text relies on in detail (for example inductive definition,
  constructor, signature, schema proof), get a numbered definition block. A term that one sentence
  defines fully may instead be defined in that sentence. *(Decided 2026-12-21.)*
- Either way, a term is set in bold italics once: at its definition, which must be complete. It is
  not set in bold italics in a preview, nor in an example, unless the term belongs to what the
  example introduces and is defined there, such as "atomic formula" in §0.5.2.4. This makes the rule
  of design.md §5 ("at the place where it is defined and nowhere else") precise.
- A term may be defined for theories in general, and later made precise for the meta-level theories,
  such as "axiom". It is in bold italics at the general definition. The later passage says in plain
  text what the term amounts to there. *(Added 2026-12-22.)*
- Every technical word has such a definition, also one that seems familiar, such as "axiom". This
  concerns the words of logic, which is the subject of the chapters. Words of general mathematics,
  such as "composition", are presupposed (review-checklist.md, "The clarity test"). *(Added
  2026-12-22.)*
- Before its definition, a term appears only as a mention (§2): plain italics, with a pointer to the
  definition block ("Definition 0.6") or, for a term defined in a sentence, to its section
  ("§0.6.1.4"). After its definition, it appears in plain text.
- An example that is a whole sub-subsection has a heading that says so:
  `#### Example: formulas of a small logic`. A familiar notion that an example only illustrates,
  such as addition, is not set in bold italics.

## 2. Order

- **Define before use.** No passage relies on a mark, term, notation or label before the block
  that introduces it: no claim, argument, example or table uses it. A reference to a later place
  does not excuse such a use.
  - *Mentions.* Only an introduction may name a later term, to say what is coming. An introduction
    opens a chapter, a section or a subsection, and stands before its first part or labeled block.
    It sets the term in plain italics, gives a pointer to its definition in the same sentence, and
    says nothing that depends on what the term means. Everywhere else, the text is arranged so that
    the definition comes first. *(Made precise 2026-12-22.)*
  - *Ordinary words.* Some words, such as "value" and "condition", have their ordinary meaning until
    a later section defines them as terms. Before that, they are not used in the technical sense.
    `tools/check.mjs` lists these words, and prints their early occurrences with the option
    `--words`. In a review, each occurrence is judged by reading.
  - *Results.* A theorem or lemma may be cited from a later place, but only to justify a claim,
    never to explain what the claim means.
- **Definitions, then examples.** A definition block comes first, and its examples directly after
  it. Nothing that comes before the definition, such as a preview, uses the term defined, except as
  a mention.
- **Move material, rather than refer forward.** If an example or argument needs results that come
  later, it moves to where they are available. For example, the truth example moves to §0.7.5,
  because its proof uses Theorem 0.10 and the proof format of §0.6.
- **Notation before the notations that rely on it.** Abbreviations and the omission of parentheses
  come before any notation written with them.

## 3. Sentences and paragraphs

### 3.1 Layout

- One idea per sentence. No sentence both introduces a notion and draws a conclusion from it.
- No run-on paragraphs. Content with several parts is laid out as bullets, numbered steps or a
  table, with sub-bullets for sub-parts.
- A list of more than three items is never written as running prose. The list of parts that opens a
  section (§1.2) is an exception. *(Added 2026-12-22.)*

### 3.2 Saying why

- Every remark says why it is there: what the reader can do or understand after it. A remark whose
  point cannot be stated is deleted. (Example: "In Theorem 0.8, the two cases exclude each other",
  which nothing used.)
- If a step states its conclusion first, it says so: "We show $X$:", and then the steps.
- A remark about a theorem goes with the statement of the theorem, not into an introduction
  elsewhere.

### 3.3 Precise wording

- **Strings inside a meta-level theory.** Write the concatenation $a\ b,$ never the words *followed
  by*, as in: $a$ followed by $b.$ Concatenation groups to the left, so state each regrouping (S1a)
  where it is needed. In the first layer (§0.1), "followed by" is allowed for strings of signs:
  there, it defines concatenation.
- **Fixed choices, not freedom.** Where a choice is arbitrary, fix one, and show separately that
  another choice gives the same result. Do not write "in any order".
- **Dots.** Every notation with dots is a list such as $t_1, \dots, t_k$ (§0.2.2), an unending list
  such as $\mathsf v_0, \mathsf v_1, \dots,$ or one of the notations defined by recursion (§0.2.5),
  applied to a named list. No open-ended dots such as $\dots \curlyvee \varphi \curlyvee \dots.$ A
  list that depends on a description ("one part for each constructor") is given names and indices
  ($d_1, \dots, d_l$).
- **Typeface words.** Name the typeface exactly (sans-serif, italic), not loosely ("upright").
- **Concrete contrast.** Where two similar notions must be kept apart, give one example of each,
  side by side.

## 4. Meaning and proof

- In Part I, a claim about what a mark denotes is justified by its stipulations, not by the intended
  interpretation. Where the meaning is mentioned, say that the stipulations leave only one possible
  meaning, and cite Theorem 0.26.
- A fact that can be proved inside a meta-level theory is stated as provable, with the axioms or
  stipulations it uses, not as a fact about meaning. (Example: $\sim\negthinspace P(\epsilon)$ for
  the class marks of inductive definitions.)

## 5. Proofs

### 5.1 Delimiting

Every proof begins with an italic label and ends with ∎. The labels are *Proof.*, *Proof for*
$k = 3,$ *Proof of part 3.* and *Schema proof* (any $k$). A proof never begins with an ordinary
sentence. (A formula inside a label stays outside the italics, by design.md §5.)

### 5.2 Steps

- A proof is a numbered list of steps. Each step states one formula, in English or in symbols, and
  gives its justification in brackets. A step that only supposes something, opens a case, or begins
  with "let" has no justification. *(Exception added 2026-12-22; the model in §5.6 always had such
  steps.)*
- A proof that belongs to the description, such as that of Lemma 0.2, may give its justifications in
  words, because the rules of §0.3 do not apply to it. *(Added 2026-12-22.)*
- A justification is a rule of §0.3, a derived rule, the label of an axiom or stipulation, a theorem
  or lemma, an example that has been proved, the name of a routine step, the numbers of earlier
  steps, or an assumption in force.
- Each bracket names the rule of that one step, not of several. There are two exceptions: the
  routine steps below, and one rule that is applied several times in a row. The bracket then says
  how often, as in [by $\bigwedge$ introduction, twice].
- An axiom or stipulation used with particular terms says which: [S2, with $x_1,$ $y_1,$
  $x_2\ x_3,$ $y_2\ y_3$ for $x,$ $y,$ $u,$ $v$].
- Labels are cited one way everywhere: [Constant of $D_{\mathsf N}$], or [Constant] where the
  definition is clear.
- Routine steps may be merged into one step, but the bracket names them: [conjunctions], [equality],
  [regrouping], [renaming].
- Using an axiom, a stipulation or a theorem with particular terms is a routine step too. It
  includes $\bigwedge$ elimination for its variables, and $\Rightarrow$ elimination if it has
  premises (§0.6.1.6 of chapter 0). A premise that is a numbered step, a supposition or a case is
  cited. Only a premise $\mathsf{Sym}(t)$ that is in force need not be.
- A theorem stated with free variables is a closure. So its proof ends with the closure: by
  $\bigwedge$ introduction for these variables, or by the induction axiom.
- A justification that would begin with a formula begins with *by* instead: [by $\Rightarrow$
  introduction]. design.md §5 does not allow a formula directly after `[`.

#### Chains

Several steps may share one numbered line, as a *chain*: $X$ [rule], so $Y$ [rule], so $Z$
[rule]. A chain is allowed under these conditions:

- each step of the chain, after the first, uses the step just before it;
- apart from that, a step uses only axioms, stipulations, the assumptions in force, and lemmas,
  theorems and examples that have been proved, never another numbered step;
- no step of the chain opens or closes a sub-proof (§5.3).

Each step of a chain still has its own bracket. So a chain is only a way of writing steps, and it
can always be written out with one step per line. Chapter 0 explains chains to the reader in
§0.6.1.4, with an example of this conversion, so that later chapters can use them without
explanation. The conversion:

- each "so" starts a new numbered step;
- the step that a link used, which the chain leaves implicit ("the one before"), is cited by its
  number;
- an assumption in force that a link used is cited by name ("the case").

*Example.* Step 4.1 of the model proof (§5.6), as a chain:

> $\mathsf{Sym}(\mathsf S)$ [Constant], so $\mathsf S\ x_1 \not\equiv \epsilon$ [S3, with $\mathsf S$ for $x$ and $x_1$ for $u$], so $x \not\equiv \epsilon$ [equality, with the case].

The same, with one step per line:

> 1. $\mathsf{Sym}(\mathsf S)$ [Constant].
> 2. $\mathsf S\ x_1 \not\equiv \epsilon$ [S3, with $\mathsf S$ for $x$ and $x_1$ for $u,$ from step 1].
> 3. $x \not\equiv \epsilon$ [equality, from step 2 and the case].

### 5.3 Sub-proofs

- A case opens an indented sub-list (steps 3.1, 3.2, …). So do the parts *Base* and *Step* (§5.4).
- A supposition, "let $x$ be any string" or "take such a $y$" at the beginning of a proof or of a
  sub-list stays on the level of the steps that follow it. Several of them may stand there, one
  after another. One that comes later opens an indented sub-list of its own. *(Decided 2026-12-22.)*
- The step that ends any of these names the rule ($\Rightarrow$ introduction, $\curlyvee$
  elimination, $\bigwedge$ introduction, $\bigvee$ elimination). For $\Rightarrow$ introduction, it
  also names the supposition that it ends, and for $\bigwedge$ introduction the step that announced
  it, if there is one.
- Each case of a $\curlyvee$ elimination ends with the formula to be proved, written out. The
  closing step then cites $\curlyvee$ elimination, the disjunction on which it is used, and the last
  step of each case, and nothing else.
- Where a variable has been taken, the last step of the sub-list states the formula proved there
  again, and cites $\bigvee$ elimination. It says that the variable is not free in this formula. The
  closing step of a $\curlyvee$ elimination cites this step, not the one before it.

### 5.4 Induction

A proof by induction has a part *Base* and a part *Step*, each a numbered sub-list. It ends with the
step that applies the induction axiom or theorem. A proof that belongs to the description, such as
that of Lemma 0.2, may be arranged by the forms of formulas instead. *(Exception added 2026-12-22.)*

### 5.5 Words used in proofs

- "A symbol $x$" means a variable $x$ for which $\mathsf{Sym}(x)$ is in force.
- "Suppose $\varphi$" and "Case $\varphi$" add $\varphi$ to the assumptions in force. "Take such an
  $x$" adds the formula after "there is an $x$ such that".
- "Let $x$ be any string" adds no assumption. It announces $\bigwedge$ introduction for $x.$

### 5.6 Model

> **Example.** No natural number is the empty string:
> $\bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon).$
>
> *Proof.*
>
> 1. Let $x$ be any string, and suppose $\mathsf N(x).$ We show $x \not\equiv \epsilon.$
> 2. $x \equiv \mathsf 0,$ or there is an $x_1$ with $\mathsf N(x_1)$ and $x \equiv \mathsf S\ x_1$
>    [Exhaustion of $D_{\mathsf N},$ with $x$ for $y,$ from the supposition 1].
> 3. Case $x \equiv \mathsf 0.$ We first show $\mathsf 0 \not\equiv \epsilon.$
>    1. Suppose $\mathsf 0 \equiv \epsilon.$
>    2. $\mathsf{Sym}(\mathsf 0)$ [Constant], so $\mathsf{Sym}(\epsilon)$ [Substitutivity, with the supposition 3.1], so $\epsilon\ \epsilon \not\equiv \epsilon$ [S3, with $\epsilon$ for $x$ and for $u$].
>    3. $\epsilon\ \epsilon \equiv \epsilon$ [S1b, with $\epsilon$ for $x$].
>    4. $\sharp$ [by $\Rightarrow$ elimination, from 3.2 and 3.3].
>    5. $\mathsf 0 \not\equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition 3.1].
>    6. $x \not\equiv \epsilon$ [equality, from the case and 3.5].
> 4. Case: there is an $x_1$ with $\mathsf N(x_1)$ and $x \equiv \mathsf S\ x_1.$ Take such an $x_1.$
>    1. $\mathsf{Sym}(\mathsf S)$ [Constant], so $\mathsf S\ x_1 \not\equiv \epsilon$ [S3, with $\mathsf S$ for $x$ and $x_1$ for $u$], so $x \not\equiv \epsilon$ [equality, with the case].
>    2. $x \not\equiv \epsilon$ [by $\bigvee$ elimination, from 4.1. The variable $x_1$ is not free in this formula].
> 5. $x \not\equiv \epsilon$ [by $\curlyvee$ elimination on 2. Both cases end with this formula: 3.6 and 4.2].
> 6. $\mathsf N(x) \Rightarrow x \not\equiv \epsilon$ [by $\Rightarrow$ introduction, which ends the supposition 1].
> 7. $\bigwedge x\ (\mathsf N(x) \Rightarrow x \not\equiv \epsilon)$ [by $\bigwedge$ introduction, announced in step 1. No assumption is left, so $x$ is not free in any]. ∎

## 6. Schemas

- **Trivial schemas are single theorems.** In a theorem whose only letters range over variables,
  such as $x\ \epsilon \equiv x,$ the letters stand for fixed variables. So it is a single theorem.
  Its other instances follow by $\bigwedge$ elimination, with the new variables, and $\bigwedge$
  introduction.
- **Genuine schemas** (with letters for numbers, terms, formulas, constants or definitions) are
  presented in this order:
  1. a line *Letters:* that lists the letters and what they range over;
  2. one small instance, written in full;
  3. the general statement;
  4. the proof of the instance, if the choice of the letters changes the steps of the proof.
     Otherwise, it would only repeat the general proof with the letters filled in, and is left out.
     *(Limited 2026-12-22.)*
  5. the general proof.
- **Repeated steps.** A schema proof that repeats a step names it (*Step* $j$), states what the step
  shows before how, and ends with a part *How to read it*. That part says how to write out the proof
  for a particular choice, and shows the correspondence with the instance in a table.
- **Two kinds of "if".** A condition on the letters ("if $k$ is 1") is settled before the proof is
  written out. A case distinction about strings ("if $x \equiv y$") is a step of the proof. The text
  keeps them apart.

## 7. Function definitions

Every function definition follows one template:

1. *Purpose.* One line: what the value is. If the function mark has a notation of its own, such as
   $m + n,$ a line *Notation* follows, and the first line does not use it yet.
2. *Idea.* The recursion, in bullets, one per case.
3. *Form.* Which form of §0.5.3, the parameters, and the recursion argument.
4. *Stipulations.* The table of labeled stipulations.
5. *Example.* A computation as a table of terms, each step with the stipulation used.

## 8. Inductive definitions

An inductive definition is presented as its signatures first, then the table of stipulations that
the signatures determine (Constant, Difference, Formation, Exhaustion), then any comments on
individual rows, after the table.

## 9. Decisions

Decided on 2026-12-21:

- **Numbering.** Theorems, lemmas and corollaries share one counter per chapter. When new lemmas
  are added, everything is renumbered, and all references are updated, including those in appendix
  0.A and chapter 1.
- **Definitions** have their own counter: Definition 0.1, 0.2, …
- **Pages.** Chapter 0 is split into one mdBook page per part: `00-1-first-layer.md` and
  `00-2-second-layer.md`. The introduction is in `00-metatheory.md`. *(Done 2026-12-22.)*

- **Chains.** Several steps may share one numbered line, as a chain, under the conditions of
  §5.2. Each step keeps its own bracket.

No decisions are open.
