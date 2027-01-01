# Style rules for the type-first book

How the chapters are written in the book of
[proposal-type-theory-first-20261223.md](proposal-type-theory-first-20261223.md), which builds one
type theory $\mathbf T$ from signs and works inside it. Started on 2026-12-23, during the author's
review of the first chapters, which are in `docs/` since 2026-12-27. The rules are extended as the
review goes on (§9). A number such as §1.1.4 or Lemma 2.1 that is followed by "of the book" belongs
to a chapter. §9 calls the first drafts of the chapters "the trial". It also names the draft of section 1.1 and the proposal to
prove recursion, which became §1.1 of the book on 2027-01-01. Their labels and section numbers are not those of the book.

- *Origin.* Many rules come from style-rules.md, which was written for the earlier book, based on a
  metatheory $\mathbf M,$ and is on the branch `metatheory`. They are repeated here, so that this
  document can be used alone. On 2026-12-24, the two documents were compared rule by rule, because
  several rules that still apply had been left out. §11 says what became of each part.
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
| `####` | sub-subsection | `#### 1.1.8.4 Definition by recursion` |

- Every block on one subject that is longer than about two paragraphs gets a numbered
  sub-subsection. Then the structure can be seen, and the block can be cited. A labeled block (§1.3)
  with its proof counts as such a block.
- A bold run-in heading (`**Signs.**`) is used only for an item of a single paragraph. A list, table
  or display that belongs to the paragraph counts as part of it.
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
- **Labels of facts.** Facts that are labeled with a letter and a number, such as C1, are numbered from
  1, in the order of the text. Every fact with a proof has such a label. If a fact is inserted, the
  later ones are renumbered. A fact does not get the number 0 in order to avoid this.
- **Headlines.** The label of a *given* or a fact contains a headline in parentheses, which says very briefly what is
  claimed, such as: **T5 (a tuple determines its first component and its rest).** A headline that only names the subject,
  such as "when two tuples are the same", is not enough. The following points also apply:
  - Standard names, such as *induction* and *recursion*, are kept. If a claim is added, it follows after a colon.
  - If the parts of a fact claim different things, the label may name what they have in common. Then each part begins with a headline of its own, in italics.
  - A headline can be less exact than the statement, but not wrong. It is never cited, and no step relies on it.
- An example that is only part of a paragraph begins with "For example", and has no label.
- A notion that proofs rely on gets a numbered definition block. A term that one sentence defines
  fully may be defined in that sentence.
- **Every technical word has a definition,** also one that seems familiar, such as *entry*,
  *argument* or *value*. Words of general mathematics that do not belong to the subject, such as
  "pair", are presupposed.
- A definition says what the thing consists of. "It is a name" is not a definition, because it leaves
  open what the name belongs to. The word "name" is used only together with what is named, such as the
  name of a rule.
- A term is set in bold italics once, at its definition, which must be complete. It is not set in
  bold italics in a preview or in an example.
- A notation that is a word, such as $\mathrm{Simple}(W),$ is introduced in a paragraph with a bold run-in heading,
  such as **Simple things.** If there is a word for it in the text, such as *simple*, this word is defined there, in
  bold italics.
- Notation that keeps its meaning in a whole section, such as letters for fixed mappings, is introduced in a paragraph with
  a bold run-in heading that says where it holds, such as **Notation for the whole of §2.** Each letter is explained there,
  and exceptions, such as examples, are named. It is not introduced in passing in a sentence about something else.
- If a notation depends on something that is not written in it, such as fixed mappings, its definition says so. A claim that
  is true only because this is fixed says so too, above all a claim that there is exactly one thing of some kind.

### 1.4 Text of the earlier book

- **Existing text is reused.** Before a passage is written, the chapter `docs/00-1-first-layer.md`
  and the introduction on the branch `metatheory` are searched for a text on the same subject. If
  there is one, it is taken over, and changed only where $\mathbf T$ or a later remark of the author
  requires it.
- **A replacement is justified first.** If such a text is to be replaced or left out, the author is
  told the reason before this is done. "Written anew" is not a reason.
- **The differences are recorded** in
  [notes-on-chapters-0-to-4-20261227.md](notes-on-chapters-0-to-4-20261227.md), with their reasons.

## 2. Order

- **Define before use.** No claim, argument, example or table uses a term, sign, letter or notation
  before the place that introduces it. A reference to a later place does not excuse this.
- **After a definition,** no sentence says as something new what the definition already contains, or suggests that the
  term also applies elsewhere. Words such as *too* and *also* are checked for this.
- **Mentions.** Only an introduction may name a later term, to say what is coming. An introduction
  opens a chapter, a section or a subsection, and stands before its first part or labeled block. It
  sets the term in plain italics, gives a pointer to its definition in the same sentence, and says
  nothing that depends on what the term means. The name of a rule, such as *Inductive type*, is not
  a mention of the term. Everywhere else, the text is arranged so that the definition comes first.
- **Ordinary words.** A word that is defined as a term later, such as "follows from", is not used
  before in the technical sense. After its definition, it is used only in this sense.
- **Results.** A lemma may be cited from a later place, but only to justify a claim, and never to
  explain what the claim means.
- **Move material, rather than refer forward.** If an example, a remark or an argument needs
  something that comes later, it moves to where this is available.
- **Nothing is mentioned as known.** "The rules follow in chapter 3" is wrong if the reader has not
  been told that there are rules, and what they are for. First say what the thing is, with a small
  example that uses only known words. Then say where it is treated.
- **An announced result has a purpose.** If the text says that something will be proved later, it also says what this is
  needed for, and how it belongs to what has just been said.
- **Definitions, then examples.** The examples follow directly after the definition. Nothing before
  the definition uses the term, except as a mention.
- **Notation before the notations that rely on it.**
- **Letters.** The text says what a letter stands for before it uses the letter. This also holds for
  sections that say what is taken as given.
- **One standard for letters.** The table in §1.1.1.3 of the book contains the schematic letters of
  the whole book, also of chapter 0. A chapter uses only these letters, and only for the things in
  their rows. If a chapter needs another letter, or uses a letter only for some of the things in its
  row, this is first added in §1.1.1.3. If a better letter is found, it is changed in the whole
  book. $T$ is not used, because it looks like the name $\mathbf T$ of the theory.
- **Given and defined.** A notation for something given does not look like a notation that is defined
  later. For example, the number after $k$ is written $k\texttt{+1}$ until sums are defined, and it is
  shown that the sum $k + 1$ is the same number. Only then is $k + 1$ written for both.
- **Numbers are formulas.** A number that the text speaks about is set as a formula, also in running
  text and in tables: "$0$ is a number", "with $1$ for $k$". Otherwise, the same number looks
  different beside a formula. Plain digits are used for the numbers of chapters, lemmas, parts, steps
  and clauses, and for counting things in ordinary text, such as "the 16 defining equations".
- **One notation for several kinds.** If the same notation is used for things of several kinds, such
  as $\varepsilon$ for the empty lists of all kinds, the text says so where it introduces it.
- **What is given.** Everything that the Description takes as given stands in §1.1 of the book, and
  §1.1.1.1 shows it together. §1.1.10.2 shows what is given as statements of the formal language. Before something is added there, check whether
  it can be proved from the rest. If something is given although it could be proved, the text says
  so, and why. If things are built up step by step, the text says with what every such construction
  begins, and an example shows what is not allowed.
- **The particular case first.** A general form of definition is introduced by a particular example
  with its values worked out. Then its parts are described one at a time, each with an example.
- **Build-up.** A section that leads to a definition begins with the examples, shows with them what is
  needed, and then states the definition. Remarks that this does not need come after the definition.
- **Results after what they use.** A proof that cites the rules of $\mathbf T$ stands after these rules.

## 3. Sentences

### 3.1 Layout

- One idea per sentence. No sentence both introduces a notion and draws a conclusion from it.
- No run-on paragraphs.
- Content with several parts is laid out as bullets, numbered steps or a table. A list of more than
  three items is not written as running prose, except for the list of parts that opens a section.
- Rules, forms or cases that all have the same parts are given as a table with one column for each part,
  and not as nested bullets. The notation of the table is introduced before the table. A column that is
  empty in most rows is left out. A condition that only a few rules have stands beside their premises.
- Each row of a table can be understood without the other rows. Its first cell says in full what the
  row is about. It does not refer to the row above ("this statement"), and it is not a fragment that
  leaves open what is meant ("given by"). In a table that compares things, a question is often the
  clearest first cell. What does not fit into a cell is explained below the table.
- In a list that explains phrases, the phrase is separated from its explanation by a long dash: "*Suppose
  that* $P$ — adds $P$ to $S.$" Each phrase has its own item. The author types `--` for the dash.
- A comparison says the same kind of thing about both sides. For example, what one theory can state is
  compared with what the other can state, and not with what can be proved about the other. What is
  true of both sides is not presented as a difference.

### 3.2 Definite wording

- **One reading.** A sentence that can be read in two ways is rewritten, also if one reading is
  absurd. For example, "the rules do not distinguish capital letters from small ones" can mean that
  $a$ and $A$ are the same letter. Say instead: "The letters $a$ and $A$ are
  different. Each may stand for any expression."
- **Clear pronouns.** A word such as "it" or "this" is used only if there is one thing that it can
  refer to. Otherwise, the noun is repeated.
- **Pointing forward.** What has not been shown yet is called "the following table", "the following list" or
  "the table below", and not "the table", "it", "this" or "these". These words point only back, to what has been
  mentioned or shown. "Here is" is allowed: "Here is an example."
- **After a heading or a table.** A paragraph or list item does not begin with "it", "they", "this" or
  "these" if the word refers to something in a bold heading, a table or an earlier paragraph.
- **Lists name their entries.** The text says what a list is a list of: "a list of judgments", and not
  "a list that follows the rules".
- **The same words for the same thing.** If something has been explained as a function between types,
  its arguments and values are called elements of these types. The text does not change to another
  way of speaking and leave the connection to the reader.
- **The exact word.** A word is used in its ordinary meaning. "To distinguish" means to tell things
  apart. A proof that treats two cases is *based on two alternatives*.
- **Standard terms.** If there is a standard term, such as *intuitionistic logic*, *law of excluded
  middle* or *decidable*, the text uses it. It defines the term in a sentence or two, and does not
  paraphrase it instead. The definition stands where the subject is first treated, and not only where
  the text comes back to it.
- **No new names for known things.** What a mathematician calls a function is called a function. If
  the notion is narrower than usual, the text says in which way, and does not choose another word.
- **Dots.** A definition, a rule or a proof uses dots only if the text has defined precisely what they
  stand for. A few examples of what is written are not such a definition. Without one, dots only
  illustrate something that is stated exactly elsewhere, such as the unending list
  $\mathsf v_0, \mathsf v_1, \dots.$
- **Fixed choices, not freedom.** Where a choice is arbitrary, the text fixes one. It does not write
  "in any order".
- **Concrete contrast.** Where two similar notions must be kept apart, the text gives one example of
  each, side by side.
- **No condensed general forms.** A scheme such as
  $f(k + 1, a) = h(k, a, f(k, e_1(k, a)), \dots, f(k, e_m(k, a)))$ is not used to describe what is
  allowed. The text says in words or in a table what may stand in each place. A letter does not
  stand for a list $a_1, \dots, a_n$ of an unspecified number of things, and a word such as "each"
  is not explained by letters for unnamed functions.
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

- Every remark says why it is there: what the reader can do or understand after it. A remark whose
  point cannot be stated is deleted.
- A remark about a lemma stands next to the lemma.
- A sentence is deleted if the reader understands and can do just as much without it. This holds in
  particular for answers to objections that no reader would have.
- A definition that says which strings of symbols are of a certain kind is not followed by an argument
  that it is well-defined, if this is obvious.
- Where an operation is defined by recursion on expressions, the text names the method (Lemma 2.3 of
  the book). It gives a reason only for what is not obvious, such as the use of an expression
  that is not a part of the given one.

**No form that is too general.** A definition or a fact is not stated more generally than it is used. If each use needs
only one half of a general form, each half gets its own definition or fact, and the easier half comes first. An example
shows everything that is new in its part.

### 3.4 Wording of definitions

- **The standard notion first.** Before a definition is written, the text of the usual definition in
  mathematics is looked for. A description of our own, such as "every element is built with the
  constructors", is not used in its place.
- **Test before writing.** A definition is tested with examples that should satisfy it and with
  examples that should not. "Every element is a value of a constructor" fails this test: the even
  numbers from 0 on, together with all odd integers, satisfy it with the function that adds 2.
- **The exact statement.** A definition states the equation or the condition itself. It does not say
  what a calculation "may use". Words that replace a formula are checked against it: "the value of $R$
  for each value of $h$" is not the function $R \circ h.$
- **One unit.** A definition is one paragraph, with a list if necessary. The defined term is in its
  first sentence. Examples and explanations come after it, with their own labels.
- **What is given comes first.** All things on which the definition depends are introduced before the
  sentence that uses them, each with its type.
- **Different kinds, different items.** Elements and functions are not treated in one item of a list.
- **Whose arguments.** If several functions are spoken about, the text says each time which one the
  word "argument" or "value" belongs to. If there is a notation for the value, such as $D(W, Y),$ it is used instead
  of a description in words, so that all arguments are visible.
- **Letters.** $f,$ $g$ and $h$ stand for functions, and not for elements that are not functions.
- **One sense for each term.** A defined term is not also used for things that only play a similar part. A
  property of a thing together with something else, such as a list, is defined as a relation between the two.
- **Finitary definitions.** What the Description or a rule of $\mathbf T$ rests on is defined by strings of
  signs, lists, numbers and derivations. A condition "for every type" or "for every function", read as
  a statement about a totality of types or functions, is not such a definition. It may be given as an
  explanation of what is meant, and is then called one.
- **An explanation does not replace the definition.** If the usual condition is not finitary, a finitary
  one is stated in its place, and it is proved how the two are connected. A definition that only names
  the rule by which something is written, such as "an expression that this rule allows", does not say
  what the thing is.

## 4. What is spoken about

The book speaks about things on several levels. The text always shows which one is meant.

### 4.1 Signs and what they stand for

- An *expression* is a string of symbols. It *stands for* something: a type, or an element of a type.
- Definitions, rules and proofs about expressions speak only of the strings of symbols. What an
  expression stands for is explained separately, and is never used in them as a reason.
- "The type $A$" is short for "the type for which the expression $A$ stands". The text says this
  once.
- Letters for expressions, such as $a$ and $A,$ belong to the Description. The variables of
  $\mathbf T,$ such as $\mathsf v_0,$ are symbols of $\mathbf T.$

### 4.2 The theory and what is studied in it

| Level | Examples | How it is spoken about |
|---|---|---|
| The Description | signs, expressions, judgments, derivations | in English, with what chapter 1 takes as given |
| $\mathbf T$ | types, elements, functions | by derivations, and later by proofs that stand for them |
| Theories studied in $\mathbf T$ | first-order logic, λ-calculi, ZFC | as elements of types of $\mathbf T$ |

- A result says on which level it is proved: "from the outside", or "in $\mathbf T$".
- A theory that is studied in $\mathbf T$ is not thereby accepted. The text does not say that its
  axioms are true.

- **Chapter 0** explains the levels, and defines the words for them: *theory*, *object language*,
  *metalanguage*, *metatheory*, *Description* and *schematic letter*. Later chapters use these words
  in this sense, and do not explain them again.
- Chapter 0 uses words such as *statement*, *function* and *proof* in their ordinary mathematical
  meaning, and says so at the beginning. A technical term of a later chapter, such as *judgment*, is
  only mentioned there, in italics and with a pointer. No later definition, rule or proof rests on
  chapter 0.
- A word that is used on several levels, such as *function* or *equal*, is in the table of §0.4.3 of
  the book.
- The first level is called "the Description", with a capital D. The word "description" with a small
  letter has its ordinary meaning.
- **Ordinary words with a special meaning.** If an ordinary word also has a special meaning in the book, it is
  defined, and its print shows which meaning is meant. For example, *given* is printed in italics where it means:
  accepted without a definition or a proof. Headings, and text that is in italics anyway, are not changed. For the
  ordinary meaning, another word is used, such as "stated" or "explained".

### 4.3 The means of the Description

- What the Description itself uses, such as terms, equations, function definitions and statements,
  is defined as exactly as the expressions and rules of $\mathbf T$: by a table of all forms, with
  the conditions under which each form is allowed.
- Each form in such a table is written out, such as $F(L),$ and not described in words. If the number
  of its parts is not fixed, these parts are built up one at a time by a definition of their own. For
  example, the arguments of a function form a tuple (Definition 1.1 of the book).
- The definitions stand in the order in which they build on each other: terms, equations, function
  definitions, statements, rules of logic.
- A phrase in English that stands for such a form is introduced together with the form.
- An explanation in words may accompany such a definition, but never replaces it.
- If §1.1.1 of the book explains something in words, and a lemma gives it an exact form, the text
  after the lemma says so. An example is part 3 of Lemma 1.8, on when two lists are the same.

### 4.4 The marks of logic in the Description

- Statements of the Description are written with the marks of §1.1.1.2 and Definition 1.4 of the book:
  $\curlywedge,$ $\curlyvee,$ $\Rightarrow,$ $\Leftrightarrow,$ $\bigwedge,$ $\bigvee,$ $\sim,$
  $\sharp,$ $=$ and $\ne.$ This holds for lemmas, for the steps of proofs, and for every condition or
  property that a proof uses.
- **Equality.** In §1.1 of the book, *is the same as* is written $\doteq,$ and $X \mathrel{\sim\doteq} Y$ stands for
  $\sim\negthinspace (X \doteq Y).$ The marks $=$ and $\ne$ belong to the statements of the formal language, and are used
  from §1.2 on.
- **Sign, mark and symbol.** *Sign* is the general word. A *mark* is a sign of the notation of the Description. A
  *symbol* is a sign of $\mathbf T,$ or of another system that the text speaks about.
- **Words** are used in explanations, and in the phrases of proofs, such as "**Suppose**" and
  "**Some** $k$ such that" (§1.1.2.2 of the book). If a definition or lemma is hard to read in marks, an
  explanation in words follows it.
- The marks $\wedge,$ $\vee,$ $\to,$ $\forall,$ $\exists$ and $\neg$ are not used for the
  Description. They belong to the logics that are studied later, and $\to$ also to $\mathbf T.$ In
  the same way, $\vdash$ and $\equiv$ belong to $\mathbf T.$
- **Turnstile.** That $P$ has been proved from the suppositions $S$ is written $S \Vdash P,$ with the mark
  $\Vdash$ of the Description. The word *context* is used only for the contexts of $\mathbf T.$
- **One reading.** Parentheses are omitted only as §1.1.9.3 of the book allows. So every statement
  can be read in only one way. A phrase such as "for some $k,$ $Q$ and $P$" does not show how far "for
  some" reaches.
- **Abbreviations of statements** begin with a capital letter, such as $\mathrm{Occurs}(q, s),$ and
  are defined by a statement written with marks. Functions begin with a small letter, such as
  $\mathrm{occ}(q, s).$
- **Parentheses of** $\mathbf T$ are written $\ulcorner$ and $\urcorner$ where they could be taken for
  our own.
- $\bigwedge$ or $\bigvee$ before a letter for variables or expressions is an abbreviation, which §2.3
  of the book defines.
- **Letters that carry a condition.** If the letter after $\bigwedge$ or $\bigvee$ stands only for some things, such as
  $L$ for tuples, the condition is not written in the statement. The convention has its own label, shows the form
  written out, and is recalled at the beginning of the section that uses it.

## 5. Examples

- **Examples are concrete.** An example names particular things, such as the numbers 4, 6 and 8.
  "Suppose that something has a certain property" is not an example, but another general statement.
- **The example shows that the definition applies.** It goes through the definition, and not only
  names the result. For an expression, it builds the expression from its parts, and names the form
  used in each step. If there are more than about three steps, they are given as a table in which
  each row uses only the rows above it.
- **All cases.** If a definition has several forms, the examples together use all of them,
  preferably in one example.
- **From simple to general.** If the simplest example does not show all that a definition covers, further
  examples add one feature at a time. For inductive types, these are the numbers, the formulas (an
  ordinary argument and two recursive ones) and the trees (a function as a recursive argument).
- **Counterexamples.** An example of something that does not fall under the definition says why each
  form or condition fails.
- An example that belongs to a definition with several conditions shows, where possible, that one
  condition can hold and another fail.

## 6. Proofs

These rules hold for every proof of the Description, as in chapters 1, 2 and 4. The book
explains them to the reader in §1.1.2 and §1.2. Rigour, precision and clarity come before brevity: a step is
not left out because it is long or easy.

### 6.1 Form

**Delimiting.** Every proof begins with an italic label and ends with ∎. The labels are *Proof.* and
*Proof of part 3.* Each part of a lemma has its own proof. Between the label and the first step
stand only abbreviations, such as that $Q$ stands for a certain statement, the kind of
induction, and what holds for the whole proof.

**The approach.** Directly before each proof stands a paragraph with the label *Approach.* In one to three sentences, it
names the method, such as induction on $k,$ and the decisive idea.

- It does not retell the steps, and it is not a part of the proof: no step relies on it, and it is never cited. It can name facts in parentheses, such as (N4), where the idea depends on them.
- A routine proof gets one short sentence. If a proof works like an earlier one, the approach says so, and says what is new: "As for R3. A step now uses at most two triples."
- If the parts of a fact are proved in one proof, they have one approach. Otherwise, each proof has its own.

**The end of a fact.** The steps are ordinary paragraphs, so the fact after a proof could be taken for another step. If
a fact or a text follows the last proof of a fact, a horizontal line (`---`) stands between them. There is no line before
a heading, and none between the proofs of the parts of one fact.

**Steps.** The steps are numbered 1, 2, 3 and so on, through the whole proof. The number has no dot, and each step is a
paragraph of its own. Each step states one statement and gives its justification in brackets. Several statements joined by
the word *and* stand for one step for each of them, with the same justification. A step that begins a block
has no justification. Neither has a title, such as *Base*, or a line "We show that …", which says what the steps
after it prove.

**Blocks.** A supposition, a case, a chosen letter and a general letter each begin a block, with one of the phrases
**Suppose** $P,$ **Case** $P,$ **Some** $Z$ such that $P(Z),$ and **Any** $X.$ The phrase is printed in bold type. In
Markdown, a block is a quote, so it has a vertical line on the left. Two blocks that follow each other are separated by a
line without the innermost `>`.

- The step directly after a block ends it, by the rule that belongs to the phrase, and says: which ends 2. One step ends all the cases of a distinction together.
- Each block has one phrase, and is ended once. No other step cites a step of a block that has ended.
- The step that ends a block uses the last step of the block, and does not cite it. For $\bigvee$ elimination, the bracket names the statement with $\bigvee$ too.

**What holds for the whole proof.** A letter or a supposition that is needed up to the last steps is introduced before
step 1, with *Let* and *Suppose that*. It does not begin a block. The step that ends it says: which ends the scope of
$X,$ or: which ends the supposition of the proof. A letter is introduced before the abbreviations that use it.

**Examples of proofs.** In the section on how proofs are written, the steps of the examples are written with the marks of
logic. Where a rule concerns words, such as *is not*, the example is given with marks first, and then it is said what
changes with the words. The examples also introduce their letters.

**Every letter is introduced.** A step uses only letters that have been introduced, and it depends on them. If a letter has
been introduced before step 1, then no line shows this dependence. So if $\bigvee$ introduction uses a thing that is written
with such a letter, the bracket says: from above and the introduction of $X.$

**Justifications.** A justification is one of these:

- a rule of logic (§1.1.1.2 and §1.1.10.4 of the book), by its name;
- a given statement, in §1.1 by its label, such as N2, and later as the first column of the table in §1.1.10.2 of the book says, and not by a
  number, which could be taken for the number of a step:
  [Induction on lists (§1.1), from 5 and 16];
- a definition or a lemma;
- an earlier step, a supposition in force or the case, by its number;
- a routine step, by its name.

Each bracket names the rule of that one step, not of several. The only exceptions are the four in
§1.1.2.5 of the book, and routine steps (§1.2.3 of the book). A new exception is made only if the author
agrees. A rule that is applied several times in a row stands in one step, and the bracket says how
often.

**From above.** Every bracket shows which steps are used, except that a step that ends a block does not cite the last
step of the block. If the only step that is cited is the one directly above, the bracket says "from
above". If several steps are cited, all of them are cited by their numbers. The formal proofs of
§1.1.10 of the book use only numbers.

"This can be seen from the strings of symbols" is not a justification.

**Terms.** A lemma that is used with other letters says which: [Lemma 1.9, part 3, with $t\ u$ for
$t$]. The same holds for a definition, a supposition and an earlier step.

**Conjunctions.** If a step uses a part of a conjunction, its bracket cites the step with this
conjunction, names $\curlywedge$ elimination, and then names one other rule:
[by $\curlywedge$ elimination on 2, then equality, from 3]. Two facts that are used separately are two
steps, and are not joined first. A cited fact that is an equivalence gets its direction, *from left to
right* or *from right to left*. This does not concern definitions. If the parts of a fact are cited separately, the fact
states them as separate claims, joined by the word *and*, as in Lemma 1.7 of the book.

**Routine steps.** They are described in §1.2.3 of the book, and two of them after Lemmas 1.2 and
1.9: *equality*, *sums*, *grouping*, *equivalence*, and the use of a statement with
$\bigwedge$ or $\Rightarrow.$ The bracket names the routine step. A condition of a lemma is a
numbered step, a supposition or a case, and is cited. A new kind of routine step is described in the
book before it is used.

**Chains.** Several steps may share one line: $P$ [rule], so $Q$ [rule], so $R$ [rule]. This is
allowed under these conditions:

- each step, after the first, uses the step just before it;
- apart from that, a step uses only what is given, definitions, lemmas and the statements in force,
  and never another numbered step;
- no step of the chain begins or ends a supposition, a case or a choice.

**Phrases.** The phrases of a proof are those of §1.2.2 of the book, where it is said for which
rules of logic they stand. A new phrase is added to that table before it is used.

**Formulas.** A formula does not stand directly after `[`. A justification that would begin with one
begins with "by".

### 6.2 Letters

- Every letter in a proof is introduced in it, by **Any**, by **Some**, or before the first step, by "let" or as an abbreviation
  before the first step. This also holds for the free letters of the lemma. A letter that is
  introduced in a case does not keep its meaning after that case.
- The steps that use a letter stand in the block that begins with it.
- What is proved for is named: "Let $c$ be an expression", and not "the whole expression".
- $\bigvee r'\ P(r')$ is followed by a step "**Some** $r'$ such that $P(r')$" before $r'$ is used.

### 6.3 Strings of symbols

- **No descriptions of how a string is made up.** A sentence such as "It consists of some whole
  direct parts, some symbols, and possibly a beginning of one more part" is not a step of a proof.
  Neither is "write $s$ as a list of pieces $p_1, \dots, p_n$", if it is not said what the pieces
  are and why there are such pieces.
- **Two strings at a time.** A statement about strings of symbols is proved for a concatenation of two
  strings, and then applied to each form, written out. The model is Lemma 2.1 of the book.
- **Definitions are used.** If a notion has a definition, a proof about it goes back to this
  definition or to a lemma about it. It does not use another description of the same notion.
- **Only defined operations.** A proof uses an operation on strings of symbols only if it is given in
  §1.1 or defined, as concatenation is in §1.4.2. These are neither: taking the first $k$ symbols,
  removing symbols, "what follows the first four symbols", "what stands between $a$ and the last symbol",
  and replacing a symbol at a certain place.
- **No positions.** Instead of saying where something stands in a string of symbols, write the string
  as a concatenation, and compare two such ways of writing it. The means are part 3 of Lemma 1.8
  and part 1 of Lemma 2.2.
- **Recursion instead of replacement.** An operation that changes an expression, such as renaming,
  is defined by recursion on expressions (Lemma 2.3), with one clause for each form. "Replace every
  free occurrence" may explain the definition, but does not take its place.

### 6.4 Steps

- **Order.** A step stands directly before the steps that use it, as far as possible. A step that
  uses nothing from the steps between it and its reason is moved up. The parts of a proof that do
  not depend on each other are kept apart.
- **Nothing between the lines.** If a conclusion takes two thoughts, there are two steps. "For any
  other one, it has more than one symbol, and so begins with a parenthesis" hides three.
- **Before the cases,** a step states the alternatives with $\curlyvee$ and says why there are no others: a
  lemma, or the forms of a definition. Then come the cases, one block for each.
- **Repetition.** "The steps are those of case 4, with $\Pi$ for $\lambda$" is allowed if exchanging
  the named symbols and letters really gives the other proof. "In the same way", without saying what
  is exchanged, is not.
- **One rule, several times.** It may be written in one step, if the step lists the objects to which
  the rule is applied, in their order, as in step 31 of the proof of part 4 of Lemma 2.1 of the book.
- **Everything that is opened is ended.** The step that ends a block names the rule and the block. Where the text speaks
  about what this does to a supposition, it says *discharges*, which is the standard term of natural deduction. The
  table at the end of this section shows the wording.
- **Several forms at once.** If a step covers several forms of a statement, such as conjunctions, disjunctions and
  implications, the form is written with a letter $\varphi$ for the mark, as in C40 of the book. Otherwise,
  each form is a case. A step that uses the form of $P$ cites the choice or the case that says which form it is.
- **One phrase in each step.** **Any**, **Suppose**, **Case** and **Some** never stand in the same step, and
  none of them stands in a step that makes a claim. Each of them begins a block of its own. A choice from a supposition
  or a case adds a second statement to what is supposed, and this statement is written out: "**Some** $V$ such that
  $P(V)$", and not "Take such a $V$".
- **Defects of one kind.** If a remark shows a defect, all forms of the same defect are looked for, and not only the
  form in the remark.
- **After the end,** no step cites a step that depended on what has been ended.
- **Cases.** Each case ends with the statement that is to be proved, written out. If a letter was
  chosen in the case, the choice is ended in the case too, and the step that ends the cases cites
  this last step.
- **Conditions of the theorem.** If the conditions of a theorem are numbered, a proof cites them in
  words, such as "the second supposition of the theorem". Numbers in a bracket are the numbers of
  steps.
- **Free letters.** A lemma with free letters is meant for all objects. So its proof ends with
  $\bigwedge$ introduction for these letters, or with the step that applies the induction.
  The convention that a *given* or a fact may leave out *for every* is stated before it is first used, in a section of its
  own (§1.1.1.4). It is a convention about statements, and not about schematic letters.
- **Induction.** The proof has a part *Base* and a part *Step*, each with a title, or one part
  for each form of expressions. The property is stated in full before the first step or in it. Its form fits the
  steps: if they prove "for every $\sigma,$ if $P,$ then $Q$", it does not say "if $P,$ then for every $\sigma,$ $Q$".
  *Step* ends with $\bigwedge k\ (P(k) \Rightarrow P(k + 1)).$ The last step names Induction or the
  lemma that is used. If a proof says "by N2, where $H(k)$ is …", then N2 itself is stated with $H(k).$
  The step that applies the induction does nothing else, and cites one step for each condition. So the case of $0$ or
  $\varepsilon$ is a step of its own, even if it is only a part of a supposition.
- **Difference.** That $X$ is not $Y$ is not concluded by *equality* from a property that only one of them has, or from
  $Y$ not being $X.$ C5 of the book is cited, with the property.
- **Negations.** $X \mathrel{\sim\doteq} Y$ stands for an implication: if $X \doteq Y,$ then $\sharp.$ The same holds for every
  $\sim\negthinspace P.$ So the rules for $\Rightarrow$ are used for them by their names, and the bracket says nothing more.
- **A *given* and its use.** That something is not a number because it is a tuple takes three steps: it is a tuple; if
  it is a tuple, then it is not a number [G1]; it is not a number [by $\Rightarrow$ elimination].
- **Every component is a term.** What a definition says about the parts of something is not cited for each
  component of a tuple as if it were one step. It is proved once by induction on the tuple, as a fact, and
  this fact is cited.
- **Contradiction.** A statement $P$ is proved by a contradiction from $\sim\negthinspace P$ only if $P$ is
  decidable. The step says why it is.

How a step ends what was opened:

| Opened by | Ended by |
|---|---|
| **Suppose** $P$ | [by $\Rightarrow$ introduction, which ends 2] |
| **Any** number $k$ | [by $\bigwedge$ introduction, which ends 1] |
| **Some** $k$ such that $P(k)$ | [by $\bigvee$ elimination on 3, which ends 4. The letter $k$ is not free in this statement] |
| **Case** $P$ | [by $\curlyvee$ elimination on 5, which ends 6 and 9] |
| Suppose that $P,$ before step 1 | [by $\Rightarrow$ introduction, which ends the supposition of the proof] |
| Let $k$ be any number, before step 1 | [by $\bigwedge$ introduction, which ends the scope of $k$] |

### 6.5 What needs a proof

- A definition contains no claims. "The result is again an expression" is a lemma, with a proof.
- **On faith or proved.** What is taken as given is stated in §1.1, once and completely, and nowhere
  else. Every other claim is defined or proved from it. "As known from school" is not allowed. If a
  proof needs something that is neither given nor proved, it is proved first.
- **Functions, statements and decidability** have exact meanings (§1.1 and Definition 1.11 of the
  book). A function of the Description is not introduced by "an instruction" or "we can find", but
  by equations, in one of the forms of Definition 1.3, or by Lemma 2.3. Induction is used only for a
  statement in the sense of Definition 1.4.
- **As little as possible is given.** What follows from the other items is a lemma. A notion that is
  a special case of another one gets no assumptions of its own: strings of symbols, contexts,
  judgments and derivations are all lists.
- A test on examples by a program does not replace a proof.

### 6.6 Model

The proofs of Lemmas 1.10, 1.12 and 2.1 of the book are the models. A small one is part 3 of Lemma
1.9:

**Lemma.** $|s\ t| = |s| + |t|.$

*Proof.*

Let $t$ be any list. We use Induction on lists, where $P(s)$ is $|s\ t| = |s| + |t|.$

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
> > 12 $|(p :: s)\ t| = (|s| + 1) + |t|$ [sums, from above].
> >
> > 13 $|p :: s| = |s| + 1$ [Definition 1.14].
> >
> > 14 $|(p :: s)\ t| = |p :: s| + |t|$ [equality, from 12 and 13].
>
> 15 $P(s) \Rightarrow P(p :: s)$ [by $\Rightarrow$ introduction, which ends 8].

16 $\bigwedge p \bigwedge s\ (P(s) \Rightarrow P(p :: s))$ [by $\bigwedge$ introduction, which ends 7].

17 $\bigwedge s\ P(s)$ [Induction on lists (§1.1), from 5 and 16].

18 $\bigwedge t \bigwedge s\ |s\ t| = |s| + |t|$ [by $\bigwedge$ introduction, which ends the scope of $t$]. ∎

### 6.7 General lemmas

A lemma about any property, any function or any equations is a *schema* (Definition 1.7 of the book).
It is presented in this order (§1.2.6 of the book):

1. *Letters:* what its letters stand for;
2. *Instance:* one small instance, unless an example before the lemma already shows one;
3. *Statement:* the general statement;
4. the proof.

The first three are omitted if the lemma is a schema only because its objects and lists can be of any
kind $K,$ such as Lemma 1.8 of the book.

A condition on what the letters stand for, such as "if $F$ does not occur in $Z$", is settled before
the lemma is used. It is kept apart from a case of the proof, such as $j \le k.$

### 6.8 Definitions of functions

The definition of a function of the Description has these parts:

1. *Purpose.* One sentence says what the value is, and of which kinds the arguments and the value are, unless this is clear from the equations.
2. *Equations.* They are written as a display, or as a table with one row for each case. The text
   says which argument is the case argument or the recursion argument. If the definition has none of
   the three forms of §1.1.8, the text names the lemma that allows it.
3. *Example.* A value is calculated.

### 6.9 Inductive definitions

An inductive definition is given by its clauses, as a list or a table. Then come the examples, and
then what is proved about it.

**Inductive types of** $\mathbf T.$ An inductive type is defined as an expression with a derivation.
That its elements are freely generated is proved, and is not part of the definition. The text says
whether such a proof is about elements written with constructors (in the Description), or about all
elements (in $\mathbf T$).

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

The chapters stand directly in `docs/`, and `docs/archive/` holds working documents only.

`tools/check.mjs` treats a file as a chapter only if its name begins with a digit. A document with
another name is checked by means of a copy, for example `1-trial.md`. Otherwise
it reports every section and lemma as missing.

A term that is used before its definition is reported only if the folder of the copy contains a
`SUMMARY.md` that lists the copy. If there is none, the program says so, and the check has to be
repeated. Each report is either corrected, or found by reading to be harmless.

The program knows only the terms that are set in bold italics. It does not find letters, notations
or technical words without a definition. So for each section, these are listed by reading, each with
the place that introduces it.

For each proof, the program reports a step without a justification, a supposition, case, choice or
general letter that is not ended by its rule, and a step that cites something no longer in force. For proofs with blocks,
it reports each block that is not ended by the step directly after it. It also reports a
chain that cites a numbered step. It does not check that a step really follows by the rule that it
names.

So for a new or changed proof, every citation is compared with the text of the cited lemma,
definition or rule. Every premise and condition of a rule of $\mathbf T$ must be an earlier step or a
supposition of the theorem.

The program finds only faults of form. So a new or rewritten section is also read once from
beginning to end against §2 and §3 and the clarity test of review-checklist.md, before it is given
to the author. This holds above all if the content was changed for the sake of rigour.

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
| §1.1.2, "Operations", with $a$ for $a_1, \dots, a_n,$ and recursion described with $g,$ $h$ and $e_1, \dots, e_m$ | A magical version of a function under another name; notation not defined; letters not introduced; nobody can understand this | §2, §3.2, §8 |
| "Entry", "argument" and "follows from", in the rewritten chapter 1 | Used before they are defined, as in the version before | §1.3, §2, §8, §11 |
| "Equations", used in §1.1.2 without a definition; the forms of function definitions, described only in prose; the logic, named without its rules | Much less formal than the function definitions of the earlier book | §4.3, §6.8 |
| Strings of signs and lists, introduced separately | Why are strings not lists? | §6.5 |
| Proofs that did not name the rules of logic, and did not end suppositions, cases and choices | The rules differ from the original ones. Rigour, precision and clarity come before brevity | §6.1, §6.4, §6.6, §8 |
| Chapters 1 to 3, without an introduction to theories, languages and metatheory; "the description" used without being explained | Preliminaries of the earlier book were lost. A version that suits $\mathbf T$ is needed | §4.2 |
| Statements, rules of logic and proofs, written with the words "and", "or", "if", "for every" and "for some" | Why words, and not the logical signs of the earlier book? With words, it was not fixed how statements are grouped. | §4.4 |
| "This statement" and "Given by", as the first cells of rows in the table of §0.1.3 | Not understood | §3.1 |
| The formula of set theory that says that $a$ is not an element of $A,$ compared with the fact that a judgment cannot be concluded in $\mathbf T$ | Compares apples and oranges: one is a statement of a theory, the other a statement about a theory | §3.1 |
| "It takes proofs of statements of certain forms to a proof of a statement of a certain form", about a rule as a function | "It" has two possible references, and "proofs of statements" is not connected with the elements of types, which functions map | §3.2 |
| "The description", as the name of the first level, written like the ordinary word | Cannot be told apart from the ordinary English word | §4.2 |
| "It is a list that follows the rules of the logic"; "It is a rule for a type, or is proved with such a rule"; "Some of these words", after a heading | List of what? The other two do not make sense, or have nothing to refer to. The same kinds of defects were then corrected in all of chapters 0 to 3. | §3.2 |
| "Elements that are built with different constructors are different", in the proposal on inductive definitions | A type with only one element seems to satisfy this. The sentence was meant to say that no single element is a value of two constructors. | §3.2 (one reading) |
| "No number gets two values, because the numbers are all different", in the same proposal | Says nothing, because things are always different from each other. What was meant is that no number is reached in two ways. | §3.3 |
| The definition of inductive types in the same proposal: described with "built with", "closed parts" and "obtained in one way", and then by what a calculation "may use" | Vague and convoluted. The things that were used were not introduced first, elements and functions were mixed in one item, "argument" had two possible readings, and $f$ stood for an element. | §3.4 |
| The same definition, in its accepted wording: "for every type $P,$ every recursive definition is satisfied by exactly one function" | Not finitary: it speaks about all types and all functions. It became an explanation, and the definition is now given by expressions and derivations. | §3.4 |
| "Constructor", used both for what the definition of a type introduces, and for any elements and functions in a list, such as the function that adds 2 | A type can be inductive with a list of functions that are not its constructors. Being inductive is a property of a type together with a list. | §3.4 |
| "An inductive type of $\mathbf T$ is an expression that can be derived by the rule *Inductive type*", after an explanation that was marked as not finitary | The document says what an inductive type is meant to be, but contains no finitary definition of it. The author's draft defined it by finite lists in which each element is a value of a constructor for earlier elements. The definition is now stated by three statements that are proved in $\mathbf T.$ | §3.4 |
| §1 of the same proposal, which put the definition, the lists and the examples before the notation, with the numbers as the main example | Detracts from the build-up. The numbers do not show some of the ideas. | §2, §5 |
| "A list for $M$ consists of finitely many entries in a certain order", in the same proposal | *List* is a primitive word of the book, and got a second meaning. | §1.3, §3.2 |
| "Judgment", used in the same proposal before its definition | Used before it is defined. | §2 |
| The same proposal as a whole, a design note that was also written like a chapter | Nobody could see why it exists. New theory now goes into a chapter, at the place where the build-up needs it. | §2 |
| Inductive types only in chapter 9 | They are bread and butter, and cannot be left for a late chapter. | §2 |
| The definition of an inductive type by free generation, in the proposal | The rules of a type do not say that it is freely generated. This has to be proved. | §6.9 |
| New chapters in `docs/archive/`, with "trial" in their names | Chapters stand directly in `docs/`, and are not called a trial. | §8 |
| Chapter 1 as a whole, whose conventions on lists, signs, numbers and schematic letters were written anew | The wheel was reinvented, and good text was replaced by inferior text. | §1.4, §2 (letters), §6.7 |
| Chapter 4, in which $P$ and $R$ stood for expressions, and not for statements | The letters are renamed, unless there is a compelling reason to deviate. The choice of the letters is free, but one standard is established at the beginning and followed throughout. | §2 (one standard for letters) |
| "From supposition 4 and 1", in the proof of Theorem 4.3, where 4 is a judgment in the theorem and 1 a step | Found by the program. The conditions of a theorem and the steps of its proof have the same numbers. | §6.4 (conditions of the theorem) |
| Step 4.3 of the proof of Theorem 4.3, which used the rules *Renaming in types* and *Conversion* | Found when all citations of chapter 4 were compared with their sources. The premise that the type is an element of a universe was not among the suppositions. | §8 (comparing citations) |
| The facts about lists that §1.1 took as given | Lists are a primitive concept and need a rigorous treatment: axioms that are taken as given, and theorems that are proved from them. What can be proved is not given. | §2 (what is given) |
| "Two lists are the same if they have the same entries in the same order, with the same repetitions", in §1.1.1.1 | True, but a more formal version should follow from what is given. Equality stays a part of the logic, and the exact form is proved as a lemma. | §4.3 |
| "$k + 1$ is a number", in §1.1.1.3, before sums are defined | Why $+ 1,$ and not something like *succ*? A postfix notation in another font, which matches addition when it is defined, avoids the confusion. | §2 (given and defined) |
| "There is the empty list. We write $\varepsilon$ for it", for each kind $K$ | It was not said that $\varepsilon$ is used for the empty lists of all kinds. | §2 (one notation for several kinds) |
| "We write 1 for $0\texttt{+1},$ 2 for $1\texttt{+1}$", with the first 1 as plain text | The first 1 looks different from the second one. | §2 (numbers are formulas) |
| "There are no other lists of such objects", in §1.1.1.3 | It is not said that every list is built up from $\varepsilon.$ One could think that a list can begin with $2$ alone, and that $4$ is then added in front. | §2 (what is given) |
| "$F,$ followed by one term for each argument of $F,$ in parentheses and separated by commas", in Definition 1.1 | Imprecise, while numbers and lists are treated with precision. It was not said which term stands for which argument, and the term was not written out. | §4.3 |
| $F(X_1, \dots, X_n),$ in the first correction of this passage | $\dots$ is undefined, so this is not much better. A fixed number of arguments is not acceptable either. What is missing are tuples, whose components can have different kinds. Dots are acceptable in principle, if they are defined precisely. | §3.2 (dots), §4.3 |
| "A function symbol $F$ is a name", and "listed under one of six names", in §1.1 | It is not clear what a "name" is meant to be. It is used as a special notion from early on. | §1.3 (definitions) |
| "Signature", in a proposal, for the kinds of the arguments only | The signature of a function includes the kind of its value. | §3.2 (standard terms) |
| The rules of logic in §1.1.1.2 of the draft of section 1.1, given as nested bullets in words, with *intuitionistic* and *natural deduction* only in §1.1.8.7 | It has to be said here that the logic is intuitionistic, what this means, and that the rules are those of natural deduction. The marks of logic, the shorthand $\sim,$ and introduction and elimination rules have to be explained. The rules fit in a table. | §3.1 (tables), §3.2 (standard terms) |
| The table of these rules, with a column *Condition* that was empty in most rows, and with phrases such as "the supposition ends" | The column squeezes the others. The notion of suppositions dances around contexts and the turnstile, which can be introduced before statements are formalized. | §3.1 (tables), §4.4 (turnstile) |
| The words "is given", as the premise of the rule *Given* in the table of the rules of logic | Our *givens* have a special meaning, so the word is distinguished in print. | §4.2 (ordinary words with a special meaning) |
| The sentence: That $Q$ is proved *from the supposition* $P$ means that $P$ may be used in the proof of $Q$ | Does not make sense: what may be used does not say what has been proved. | §3.4 (the exact statement) |
| The explanation of $\sharp$ as the statement that $0$ is $1,$ in the table of the marks of logic | Absurdity stands for untruth in general, and not for one particular untrue statement. The earlier book had said this correctly. | §1.4, §3.2 (exact scope) |
| "A rule *ends* a supposition", in the draft of section 1.1 | The normal term is *discharges*. | §3.2 (standard terms), §6.4 |
| The example for rules that end a supposition: $P$ is a supposition in the premise, "but need not be one in the conclusion" | Not helpful. It took the place of a definition of *ends*. | §1.3 (definitions), §3.3 |
| "So statements of these two forms need no rules of their own", after two abbreviations | States the obvious. | §3.3 |
| The sentences: $H(X)$ says that something holds for $X.$ The proofs are the same whatever this is. | Does not make sense. It was not clear what "this" is, and not said that $H(X)$ is a statement. | §2 (letters), §3.2 (clear pronouns) |
| The sentence: We then say that $Z$ is not *free in* this statement. It stood at the end of a row that had already described this in other words | Too late. A term is introduced before the place that needs it, and is then used. | §2 (define before use) |
| The phrase: Let $X$ be anything. It was explained by the words "can be anything" | It has to be said that this means: any number, sign or tuple. | §3.2 (exact scope) |
| "The following phrases are used in all proofs of the book" | Not true. The phrases can be used in any proof, and the table says what they mean. | §3.2 (claims about the whole book) |
| "The table contains phrases", before the table | It should be "The following table". Such words are not used for what comes later. | §3.2 (pointing forward) |
| The list of phrases in §1.1.2.3 of the draft of section 1.1, with items such as: *Suppose that* $P$ adds $P$ to $S$ | The phrase has to be separated from the rest of the text. | §3.1 (lists of phrases) |
| "The step in the column *How it ends*" | The column does not contain steps, but describes their effects. | §3.2 (the exact word) |
| "Substitutivity is used, also from right to left" | Not understood. It was not said what is put for what, and not shown why this is allowed. | §3.2 (one reading), §6.5 |
| "Statements are joined by *and*, or parts of such a statement are used", about the bracket [conjunctions] | The "or" does not make sense. The two rules that are meant were not named. | §3.2 (one reading) |
| The bracket [conjunctions], for $\curlywedge$ introduction and $\curlywedge$ elimination in one step | The two rules must not be mixed under one name. A step that uses only a part of a conjunction cites the conjunction and the elimination rule. Both can stand in one bracket with the other rule. | §6.1 (conjunctions) |
| "A bracket can name several rules, in the order in which they are used" | This allows everything. The combinations that are allowed must be listed one by one, also those for $\bigwedge$ elimination for numbers. | §6.1 (justifications) |
| Two tables of allowed combinations, some rows for numbers and some in general, with brackets that stand for up to six rules | Not understood, and too much. They were taken out again. | §3.1, §6.1 |
| Examples in the draft of the four exceptions that cite "step 1" and "step 2" without showing them, and speak only of numbers | An example shows all its steps. What holds for numbers, signs and tuples is said for all three. | §5 |
| [by $\bigwedge$ introduction, announced in 1] | The bracket does not show the role of step 2, which proves the statement. | §6.1 (from above) |
| [by $\bigwedge$ introduction, from 2, announced in 1] | The previous step should be cited concisely, without its number. | §6.1 (from above) |
| "How the proofs are written" as one long part of *First consequences*, without parts of its own | Too flat. It is a subsection of its own, before its first use, with parts, and with an introduction that says why it is needed and what replaces it. | §1.1 |
| The introduction of a table at the end of a paragraph about something else, and a text on another subject between the table and the paragraph that explains it | A table has its own introduction, and what explains it follows directly. | §3.1 |
| The suppositions of a step "can be seen from the phrases" | This implies that every step depends on a phrase. The case in which there are none is mentioned too. | §3.2 (claims are checked) |
| A step with a phrase "needs no justification" | Only the phrase needs none. The step can also claim something, as before "Take such a", and this needs one. Later, the phrase got a step of its own (§6.4). | §6.1 (steps) |
| "A step with the statement $P$ stands for" a sequent, although steps can also contain phrases or several claims | A sentence about all steps has to be true for every kind of step. | §3.2 (claims are checked) |
| A list of what a bracket can name, followed by a paragraph with the exceptions | What belongs to the list is an item of the list. | §3.1 |
| "The same holds for *givens* and definitions", after two sentences about facts | It is not clear what "the same" means, and one of the two did not hold for them. The text says what holds, and for what. | §3.2 |
| "For a definition, no direction is given", in the part *Citing facts* | It answers a question that nobody asked, and definitions are not facts. If the paragraphs of a passage begin with a subject in bold, each subject has its own paragraph, and nothing stands under the wrong one. | §3.1 |
| "The two simple steps [equality] and [equivalence]", before they are described | A term that is explained only later is marked as such: "which are described below", or with the number of the section. | §3.2 (pointing forward) |
| $X$ is not $Y$ [equality], in the draft of section 1.1, where $X$ is a tuple and $Y$ is not | Found when §1.1.3 was compared with its own rules. *Equality* only puts $Y$ for $X$ if $X$ is $Y.$ The difference needs a contradiction, which C8 now contains. | §6.4 (difference) |
| "The first pair is the one in $\tau,$ or there is none in both", in C14 of the same draft | Found in the same way. The sentence hides cases, and the definition had no value for some tuples. It is now a function with a value in every case, and the steps are equations. | §6.4 (nothing between the lines), §6.8 |
| N2, that $k\texttt{+1}$ is never $0,$ as a *given* | Found in the same way. It can be proved from recursion and G1, and is now C2. | §6.5 (as little as possible is given) |
| "$Z$ is a term [Definition 1.1]", for any component $Z$ of $L$ in $F :: L,$ in the same draft | Found when the proofs from §1.1.4 on were read critically. The definition speaks of *fits*, which is defined by recursion. So this needs an induction, which is now in C21, part 3. | §6.4 (every component is a term) |
| "Conditions built with *and*, *or*, *if* and *not* can be determined", as a remark | Found in the same way. It is a claim, and is now proved as C15. | §6.5 (on faith or proved) |
| $\sharp$ [by $\Rightarrow$ elimination, from 7 and 9], in the proof of C2, where step 7 says in one chain that $\varepsilon$ is a tuple and so not a number | "I can't see where ⇒ was introduced to be eliminated." The implication was hidden in *not*, and its origin in a short form. The same was true of the step that concludes a negation. | §6.4 (negations, a *given* and its use) |
| C8, part 2, has no *for every*, but its proof ends with $\bigwedge$ introduction. | "Have you stated somewhere the convention for omitting quantifiers in English assertions?" It was stated only for the formal language. | §6.4 (free letters) |
| *Definitional* in every step that uses a negation. | It was meant only for *is not* and *different from*, and only for the step that hides the implication. | §6.4 (negations) |
| "The omitted quantifiers stand before the whole statement, and not only before a part of it." | Vague, and could lead to ill-formed formulas. A convention for a short form shows the full form in an example, with its parentheses. An attempt to cover every case was "over the top": a convention is stated in one sentence, and only for the simple case. | §6.4 (free letters) |
| "By N2, where $H(k)$ is …", in the proof of C1, while N2 said "something holds for $k$" | "C1 refers to $H(k)$ in N2, but N2 has no $H(k)$." N2 and T2 are now stated with $H.$ | §6.4 (induction) |
| $\bigwedge L\ H(L),$ in C4 of the same draft | "The quantifier on $L$ doesn't constrain $L$ to be a tuple." It does by a convention, but this stood at the end of a paragraph on something else, and was not recalled where it is used. | §4.4 (letters that carry a condition) |
| $\bigwedge L\ H(L)$ [by $\curlywedge$ elimination on the supposition 1, then T2, from 2.6 and 3.6], in the proof of C4 | "Too compressed." One of the conditions of T2 was hidden in the first rule of the bracket. | §6.4 (induction) |
| "Let $Y$ be anything and $M$ any tuple, and suppose that $H(M),$" as step 2.1 of the proof of C5 | Confusing: step 2.3 discharged the supposition 2.1, and step 2.4 used 2.1 again, for the letters. | §6.4 (one phrase in each step) |
| "Suppose that $\bigvee V\ (P(X, V) \curlywedge Q(V)).$ Take such a $V,$" as step 3.1 of the proof of R1, in the proposal to prove recursion | "Step 3.5 discharges 3.1, so how can 3.1 be discharged again in step 6?" "We had a similar issue before." The step made two suppositions, and only the letters had been separated after the first remark. 102 steps were split. | §6.4 (one phrase in each step, defects of one kind) |
| Proofs as nested lists, in which only cases were indented | "The scope of suppositions is not clearly visible and a double discharge of the same supposition could go unnoticed." Three layouts were tried (trial-proof-layout-20261231.md), and the one with vertical lines and simple numbers was chosen. | §6.1 (blocks, steps) |
| *Let* $X$ *be anything* and *Take* $V$ *such that*, in the same proofs | "It is hard to see, when a variable is introduced, whether that variable is a special case or a general case." | §6.1 (blocks: **Any** and **Some**) |
| The first letter of a proof as a block of its own, in the plan for the new layout | Then every number would begin with 1, "which doesn't help much". | §6.1 (what holds for the whole proof) |
| The proof of R2, which used $X$ in $\bigvee$ introduction without having introduced it | "What is missing to me is the proper introduction of $X$ and that step 14 depends on $X.$" The same gap was in the rules: $S$ contained only suppositions, and not the letters. | §6.1 (every letter is introduced), and §1.1.1.2 of the draft |
| "If $X$ is a sign, then $0$ is a number", and other steps in words, as examples in §1.1.2.3 to §1.1.2.5 of the draft | "The examples are using words instead of logical marks." | §6.1 (examples of proofs) |
| "$\mathrm{Simple}(W)$ stands for: …", as the first words of a section of the proposal to prove recursion | "Simple" should be highlighted somehow when it is defined. | §1.3 (notations that are words) |
| "This statement is functional", in the proposal to prove recursion | *Functional* should be in italics. It is an ordinary word with a special meaning, like *given*. | §4.2 (ordinary words with a special meaning) |
| "It is simple", after the definition of *simple* in the same proposal | *Simple* should be in italics, for the same reason. | §4.2 (ordinary words with a special meaning) |
| "$A(W, Y)$ is the value for a simple $W$", in the same proposal | It does not say which mapping is meant. "The value of $D$ for a simple $W$" is not enough either, because $D$ has two arguments: the value is written $D(W, Y).$ | §3.4 (arguments and values) |
| R0 to R12, in the proposal to prove recursion, and a fact with a proof but no label before R0 | "Why did you start numbering from 0, while all other consequences are numbered starting from 1?" The 0 had no meaning. They are now R1 to R14. | §1.3 (labels of facts) |
| One form of recursion for numbers, signs and tuples together, in the proposal to prove recursion, with an example that had no mapping $C$ | "Do we need the general recursive form for anything?" It was used only for its two halves, and is now split into recursion on numbers and recursion on tuples. | §3.3 (no form that is too general) |
| R6, directly after the last step of the proof of R5, in the same proposal | It is hard to separate visually from that step. | §6.1 (the end of a fact) |
| "N5 (the number before)", and other labels in the same proposal that only name a subject | Each *given* and each consequence should have a headline that says very succinctly what the statement says. | §1.3 (headlines) |
| The proofs in the same proposal, which began without saying how they work | Each proof should have a very brief description of its approach or strategy. | §6.1 (the approach) |
| "We suppose that the mappings $A_0,$ $B$ and $b$ have already been defined", in the running text of the same proposal | Notation that is used throughout a section should be highlighted as such. | §1.3 (notation for a whole section) |
| "It is proved in §2.4 that for every number $k$ and every $Y,$ there is exactly one $V$ with $\mathrm{Val_N}(k, Y, V).$ This $V$ will be $D(k, Y)$", directly after the definition of $\mathrm{Val_N}$ in the same proposal | It sounds odd, because context is missing: the text did not say that $D$ is to be the mapping of $\mathrm{Val_N},$ and that this needs exactly one value. | §2 (an announced result has a purpose) |
| The same claim in its next version: "$\mathrm{Val_N}(k, Y, V)$ is *functional*: for every number $k$ and every $Y,$ there is exactly one such $V$" | "Is not true." It holds only for fixed mappings $A_0,$ $b$ and $B,$ on which $\mathrm{Val_N}$ depends. Neither the claim nor the notation showed this. | §1.3 (what is not written in a notation) |
| "The metalanguage has marks too", in §0.2 of the book, directly after marks were defined as the signs of the metalanguage | It does not make sense, because marks are only in the metalanguage. | §2 (after a definition) |

## 10. Decisions for the later chapters

Decided on 2026-12-24:

- *Proofs inside* $\mathbf T,$ and what they may leave out: design.md §4.1. In chapter 3, only full
  derivations are used.
- *Lean.* The Lean version of a definition or proof stands only in the section "In Lean 4" at the end
  of the chapter.

## 11. What became of the rules of the earlier book

The sections in the first column are those of style-rules.md on the branch `metatheory`.

| Earlier rules | Here |
|---|---|
| §1.1 Headings, §1.2 Roadmap, §1.3 Labeled blocks | §1. Restored on 2026-12-24: long blocks get a number; every technical word has a definition; a definition is complete. |
| §2 Order | §2. Restored: what counts as an introduction; ordinary words; results; moving material. |
| §3.1 Layout, §3.2 Saying why | §3.1, §3.3, §6.1. Restored: no notion and conclusion in one sentence; the purpose of remarks. |
| §3.3 Precise wording | §3.2. Restored: dots, fixed choices, concrete contrast. The rules on strings inside $\mathbf M$ and on typefaces are left out. The logical signs are restored in §4.4. |
| §4 Meaning and proof | §4.1, in another form: what an expression stands for is never used as a reason. |
| §5 Proofs | §6. Restored in full on 2026-12-24: labels, one rule for each bracket, routine steps, chains, the steps that end suppositions, cases and choices, and *Base* and *Step*. New are §6.3 and §6.5. The exception for proofs of the Description, which could give their justifications in words, is not taken over. |
| §6 Schemas | §6.7. The definition of a schema and the text on schema proofs were restored in the book on 2026-12-27 (now §1.1.9.9 and §1.2.6 of the book). |
| §7 Function definitions | §6.8, restored in another form. |
| §8 Inductive definitions | §6.9, restored in another form. |
| §9 Decisions | §1.1 (counters). The decisions on the pages of chapter 0 are left out. |
