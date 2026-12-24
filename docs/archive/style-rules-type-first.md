# Style rules for the type-first book

How the chapters are written in the book of
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md), which builds one
type theory $\mathbf T$ from signs and works inside it. Started on 2026-12-23, during the author's
review of [trial-type-theory-first-20261223.md](trial-type-theory-first-20261223.md), whose chapter
1 is in [trial-type-theory-first-ch1-20261223.md](trial-type-theory-first-ch1-20261223.md). The
rules are extended as the review goes on (§9).

- *Origin.* Many rules come from style-rules.md, which was written for the earlier book, based on a
  metatheory $\mathbf M,$ and is on the branch `metatheory`. They are repeated here, so that this
  document can be used alone. The rules that concern only $\mathbf M,$ its marks, stipulations and
  schemas are left out.
- *Other documents.* The rendering rules of [design.md](design.md) §5 apply unchanged, and so do the
  clarity test and the kinds of defect in [review-checklist.md](review-checklist.md). Where they
  conflict with this document on how the text is written, this document wins.

**The reader** has studied mathematics beyond a first college level, for example abstract algebra or
topology, but need not be a professional mathematician, and need not know logic or type theory. The
reader wants a rigorous foundation. Two things follow:

- *Mathematical maturity is assumed.* The text does not explain what a proof, an induction or a
  definition by recursion is for, and does not comment on what is obvious to such a reader. It uses
  the standard terms of mathematics.
- *Knowledge of results is not a substitute for a proof.* Whatever the foundation rests on is stated
  exactly, and everything else is proved, above all in the first chapters. That the reader already
  believes a claim is not a reason to skip its proof.

Rigour and clarity are the aims. Length is not a reason to leave out a step, and not a reason to
keep a sentence that says nothing.

## 1. Structure

### 1.1 Headings and numbers

| Level | Used for | Example |
|---|---|---|
| `#` | chapter | `# Chapter 2. Expressions` |
| `##` | section | `## 2.4 Unique reading` |
| `###` | subsection | `### 3.2.1 Contexts and variables` |
| `####` | sub-subsection, for a block of more than about two paragraphs | |

- A bold run-in heading (`**Signs with a number.**`) is used only for an item of a single paragraph.
  A list, table or display that belongs to the paragraph counts as part of it.
- Definitions have one counter per chapter. Theorems, lemmas and corollaries share another one.
- When something is inserted, everything after it is renumbered, and all references are updated.

### 1.2 Roadmap

- A section or subsection that has parts opens with a list of them in one sentence, each with its
  full heading in italics and its number.
- The introduction of a chapter lists its sections as bullets, and may add what each is about.

### 1.3 Labeled blocks

- Definitions, theorems, lemmas, corollaries, examples and remarks begin with a bold label:
  **Definition 2.1 (expression).**, **Lemma 2.2 (unique reading).**, **Example.**,
  **Remark.** Each example and each remark has its own label.
- A notion that proofs rely on gets a numbered definition block. A term that one sentence defines
  fully may be defined in that sentence.
- A term is set in bold italics once, at its definition.

## 2. Order

- **Define before use.** No claim, argument, example or table uses a term, sign, letter or notation
  before the place that introduces it. A reference to a later place does not excuse this.
- **Mentions.** Only an introduction may name a later term. It sets the term in plain italics, and
  gives a pointer to its definition in the same sentence.
- **Nothing is mentioned as known.** "The rules follow in chapter 3" is wrong if the reader has not
  been told that there are rules, and what they are for. First say what the thing is, with a small
  example that uses only known words. Then say where it is treated.
- **Definitions, then examples.** The examples follow directly after the definition.
- **Notation before the notations that rely on it.**

## 3. Sentences

### 3.1 Layout

- One idea per sentence.
- Content with several parts is laid out as bullets, numbered steps or a table. A list of more than
  three items is not written as running prose, except for the list of parts that opens a section.

### 3.2 Definite wording

- **One reading.** A sentence that can be read in two ways is rewritten, also if one reading is
  absurd. For example, "the rules do not distinguish capital letters from small ones" can mean that
  $a$ and $A$ are the same letter. Say instead: "The letters $a$ and $A$ are
  different. Each may stand for any expression."
- **The exact word.** A word is used in its ordinary meaning. "To distinguish" means to tell things
  apart. A proof that treats two cases is *based on two alternatives*.
- **Standard terms.** If there is a standard term, such as *intuitionistic logic*, *law of excluded
  middle* or *decidable*, the text uses it. It defines the term in a sentence or two, and does not
  paraphrase it instead.
- **Exact scope.** Say what a sentence is about. "Letters range over the following things" seems to
  speak of all letters. Say: "The letters in the left column of this table range over the things in
  the right column."
- **Complete lists.** A list that says "these are the signs" contains all of them. If some are
  missing, the text names them, and says where they are introduced.
- **Claims about the whole book** ("the only", "never", "no rule") are checked against the plan of
  the book. "The book describes one theory" is wrong if other theories are studied later.
- **Restrictions are explained.** A sentence that restricts something, such as "only where we can
  find out which case holds", is followed by an example of what it allows and one of what it
  excludes.
- **No unproved claims in passing.** A statement about all derivations, such as "no rule leads to
  this", is a theorem. It is proved, cited, or left out.

### 3.3 Saying only what is needed

- A sentence is deleted if the reader understands and can do just as much without it. This holds in
  particular for answers to objections that no reader would have.
- A definition that says which strings of signs are of a certain kind is not followed by an argument
  that it is well-defined, if this is obvious.
- Where an operation is defined by recursion on expressions, the text names the method (Lemma 2.3 of
  the trial). It gives a reason only for what is not obvious, such as the use of an expression
  that is not a part of the given one.

## 4. What is spoken about

The book speaks about things on several levels. The text always shows which one is meant.

### 4.1 Signs and what they stand for

- An *expression* is a string of signs. It *stands for* something: a type, or an element of a type.
- Definitions, rules and proofs about expressions speak only of the strings of signs. What an
  expression stands for is explained separately, and is never used in them as a reason.
- "The type $A$" is short for "the type for which the expression $A$ stands". The text says this
  once.
- Letters for expressions, such as $a$ and $A,$ belong to the description. The variables of
  $\mathbf T,$ such as $\mathsf v_0,$ are signs of $\mathbf T.$

### 4.2 The theory and what is studied in it

| Level | Examples | How it is spoken about |
|---|---|---|
| The description | signs, expressions, judgments, derivations | in English, with what chapter 1 takes as given |
| $\mathbf T$ | types, elements, functions | by derivations, and later by proofs that stand for them |
| Theories studied in $\mathbf T$ | first-order logic, λ-calculi, ZFC | as elements of types of $\mathbf T$ |

- A result says on which level it is proved: "from the outside", or "in $\mathbf T$".
- A theory that is studied in $\mathbf T$ is not thereby accepted. The text does not say that its
  axioms are true.

## 5. Examples

- **Examples are concrete.** An example names particular things, such as the numbers 4, 6 and 8.
  "Suppose that something has a certain property" is not an example, but another general statement.
- **The example shows that the definition applies.** It goes through the definition, and not only
  names the result. For an expression, it builds the expression from its parts, and names the form
  used in each step. If there are more than about three steps, they are given as a table in which
  each row uses only the rows above it.
- **All cases.** If a definition has several forms, the examples together use all of them,
  preferably in one example.
- **Counterexamples.** An example of something that does not fall under the definition says why each
  form or condition fails.
- An example that belongs to a definition with several conditions shows, where possible, that one
  condition can hold and another fail.

## 6. Proofs about strings of signs

These are the proofs of the description, as in chapters 1 to 3.

### 6.1 Form

- A proof begins with *Proof.* and ends with ∎. It is a numbered list of steps.
- Each step makes a claim, and gives its reason in brackets. The reason is a definition, a lemma,
  the number of an earlier step, the induction hypothesis, or something that §1.1 of the trial takes
  as given. "This can be seen from the strings of signs" is not a reason.
- The items of §1.1 are cited by name, and not by a number, which could be taken for the number of a
  step: [Splitting (§1.1), from 1.2.2].
- A lemma that is used with other letters says which: [Lemma 1.9, part 3, with $t\ u$ for $t$].
- A formula does not stand directly after `[`. A reason that would begin with one begins with
  "because" or "by".
- The proof of a lemma with several parts says which part each step proves: "Part 2. Suppose that
  …".

### 6.2 Letters

- Every letter in a step is introduced in the statement, in that step, or in a step of which it is a
  sub-step. A letter that a step introduces for its own case does not keep its meaning after that
  case.
- If several steps use a letter, they are sub-steps of the one that introduces it.
- What is proved for is named: "Let $c$ be an expression", and not "the whole expression".
- "There is an $r'$ such that …" is followed by "Take such an $r'$" before $r'$ is used.

### 6.3 Strings of signs

- **No descriptions of how a string is made up.** A sentence such as "It consists of some whole
  direct parts, some signs, and possibly a beginning of one more part" is not a step of a proof.
  Neither is "write $s$ as a list of pieces $p_1, \dots, p_n$", if it is not said what the pieces
  are and why there are such pieces.
- **Two strings at a time.** A statement about strings of signs is proved for a concatenation of two
  strings, and then applied to each form, written out. The model is Lemma 2.1 of the trial.
- **Definitions are used.** If a notion has a definition, a proof about it goes back to this
  definition or to a lemma about it. It does not use another description of the same notion.
- **Only defined operations.** A proof uses an operation on strings of signs only if it is given in
  §1.1 or defined, as concatenation is in §1.4.2. These are neither: taking the first $k$ signs,
  removing signs, "what follows the first four signs", "what stands between $a$ and the last sign",
  and replacing a sign at a certain place.
- **No positions.** Instead of saying where something stands in a string of signs, write the string
  as a concatenation, and compare two such ways of writing it. The means are Splitting (§1.1) and
  Lemma 2.2, part 1.
- **Recursion instead of replacement.** An operation that changes an expression, such as renaming,
  is defined by recursion on expressions (Lemma 2.3), with one clause for each form. "Replace every
  free occurrence" may explain the definition, but does not take its place.

### 6.4 Steps

- **Order.** A step stands directly before the steps that use it, as far as possible. A step that
  uses nothing from the steps between it and its reason is moved up. The parts of a proof that do
  not depend on each other are kept apart.
- **Nothing between the lines.** If a conclusion takes two thoughts, there are two steps. "For any
  other one, it has more than one sign, and so begins with a parenthesis" hides three.
- **Cases** are listed, one sub-list for each. The step that opens them says why there are no
  others: a lemma, or the forms of a definition.
- **Repetition.** "The steps are those of case 4, with $\Pi$ for $\lambda$" is allowed if exchanging
  the named signs and letters really gives the other proof. "In the same way", without saying what
  is exchanged, is not.
- **One rule, several times.** It may be written in one step, if the step lists the objects to which
  the rule is applied, in their order, as in step 2.3 of the proof of Lemma 2.1.
- **Induction.** The proof says on what the induction is, and states the induction hypothesis in
  full. If two parts are proved together, it says so, and the hypothesis says which parts it
  contains.
- **Contradiction.** A statement $P$ is proved by a contradiction from not $P$ only if $P$ is
  decidable. The step says why it is.

### 6.5 What needs a proof

- A definition contains no claims. "The result is again an expression" is a lemma, with a proof.
- **On faith or proved.** What is taken as given is stated in §1.1, once and completely, and nowhere
  else. Every other claim is defined or proved from it. "As known from school" is not allowed. If a
  proof needs something that is neither given nor proved, it is proved first.
- **Operations, statements and decidability** have exact meanings (§1.1 and Definition 1.3 of the
  trial). An operation is not introduced by "an instruction" or "we can find", but by the ways that
  §1.1 allows, or by Lemmas 1.5, 1.6, 1.8 and 2.3. Induction is used only for a statement in the
  sense of §1.1.3.
- **As little as possible is given.** What follows from the other items is a lemma. A notion that is
  a special case of another one gets no assumptions of its own: strings of signs, contexts,
  judgments and derivations are all lists.
- A test on examples by a program does not replace a proof.

### 6.6 Model

The proofs of Lemmas 1.8, 2.1 and 2.2 in the trial are the models. A small one:

> **Lemma.** $|s\ t| = |s| + |t|.$
>
> *Proof.* We use induction on $s.$
>
> 1. $|\varepsilon\ t|$ is $|t|,$ which is $0 + |t|$ [Definition 1.5].
> 2. Suppose that $|s\ t|$ is $|s| + |t|.$ Then $|(p :: s)\ t|$ is $|s\ t| + 1$ [Definitions 1.4 and 1.5], which is $(|s| + 1) + |t|$ [induction hypothesis]. This is $|p :: s| + |t|$ [Definition 1.4]. ∎

## 7. Rules and derivations of $\mathbf T$

- The rules are given in tables with the columns Rule, Premises and Conclusion. Every rule has a
  name, and is cited by it. Comments follow the table, as bullets that begin with the name.
- A comment explains what a rule says. It does not add conditions. Whatever is needed to check a use
  of the rule stands in the table.
- A derivation is a numbered list of judgments. Each step names one rule and the steps that are its
  premises, in the order of the table: [Introduction, from 6].
- Steps of a derivation are not left out or merged, as long as the text has not introduced a way of
  shortening them.
- Every derivation is checked by a program before it is published, and so are tables of examples.
  Where Lean can express the same thing, Lean checks it too.

## 8. Rendering

`tools/check.mjs` treats a file as a chapter only if its name begins with a digit. A document with
another name, such as the trial, is checked by means of a copy, for example `1-trial.md`. Otherwise
it reports every section and lemma as missing.

## 9. Where the rules come from

The author's remarks on the trial, and the rules that follow from them. New remarks are added here,
and the rule is made general enough to cover similar passages.

| Passage of the trial, before its correction | Remark | Rules |
|---|---|---|
| "The book describes one theory" | Set theory, first-order logic and category theory are in the book too | §3.2, §4.2 |
| "The rules themselves follow in chapter 3" | What rules? | §2 |
| "The theory uses these signs", without the comma | Is the comma not a sign? | §3.2 |
| "We use $A,$ $B$ and $C$ for what is meant to stand for a type" | Are types expressions? | §4.1 |
| "do not distinguish capital letters from small ones" | Ambiguous | §3.2 |
| An argument that the definition of expressions is well-defined | Not needed | §3.3 |
| Examples of expressions that only named the parts | Show in full how the definition is satisfied | §5 |
| "Letters range over the following things" | Say which letters | §3.2 |
| "For any other one, the direct part has more than one sign" | Does not make sense | §6.4 |
| "A beginning of $s$ consists of", outside the step that introduced $s$ | $s$ is not bound to anything | §6.2 |
| A step of a proof that did not use the one before it | Order | §6.4 |
| "consists of some whole direct parts, … and possibly a beginning of one more" | Very informal | §6.3 |
| "write $s$ as a list of pieces" (proposed in the discussion) | Hand-waving | §6.3 |
| "The first $k$ signs of $s$", in the proof of Lemma 2.1 | Does not use the definition of *beginning*, and uses indexing and slicing, which are not defined | §6.1, §6.3, §6.5 |
| Facts about concatenation that were stated as given | Are they assumptions, or can they be proved? What is taken on faith, and what is proved? | §6.5 |
| "we distinguish two cases only where we can find out which of them holds" | Not understood | §3.2 |
| "a proof may distinguish two cases" | Wrong word: the proof is based on two alternatives | §3.2 |
| "Suppose that we can find out for each single number whether it has a certain property", as an example | Confusing | §5 |
| The logic of the proofs, described without its name | Terms such as *intuitionistic* and *excluded middle* may be used | §3.2 |
| "But it is not a proof", after the reason for accepting induction | Adds no value, because it is obvious | §3.3 |
| "Instructions", "statements" and "decidable", not defined exactly | No hand-waving, above all in the first chapters | the reader (introduction), §6.5 |
| Strings of signs and lists, introduced separately | Why are strings not lists? | §6.5 |

## 10. Open decisions

These are to be decided when the chapters concerned are written:

1. *Proofs inside* $\mathbf T.$ How a proof in English stands for a term, and which steps it may
   leave out (chapter 7 of the proposed book). Until then, only full derivations are used.
2. *Shorter derivations.* Which steps may be left out after chapter 3, for example those that only
   show that something is a context.
3. *Lean.* Whether the Lean version of a definition or proof stands next to it, or in a separate
   place.
