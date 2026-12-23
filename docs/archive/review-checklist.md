# Review checklist

How the chapters are reviewed, and when a review ends. The rules come from corrections made while
chapter 0 was reviewed. They add to the conventions in [design.md](design.md), section 5, and to
the rules in [style-rules.md](style-rules.md). Where a rule here conflicts with style-rules.md,
style-rules.md wins. *(Added 2026-12-21.)*

## What blocks a chapter

Only these six kinds of defect have to be fixed before a chapter is done:

1. **Unclear.** A reader who reads the chapter in order, and uses only what the text has said so
   far, does not know what a passage says, or cannot tell which of two things it says, or takes it
   to say something that is not meant.
2. **False.** The claim is wrong, or contradicts another one in the chapter or in an earlier one.
3. **Gap.** A step of an argument or proof is missing, and a reader cannot supply it easily.
4. **Too early.** A term or notation is used before it is defined, or a result is used without a
   reference to the place where it is proved. An overview may mention a later term only as
   style-rules.md §2 allows. *(Changed 2026-12-21: a reference no longer excuses the forward use
   of a term or notation.)*
5. **Style.** The text breaks a rule of style-rules.md, for example a run-on paragraph, a proof
   without numbered and justified steps, or a block without the structure that §1 of those rules
   requires. *(Added 2026-12-21.)*
6. **Superfluous.** Without the passage, a reader would understand and be able to do just as much.
   *(Added 2026-12-23.)*

*Unclear* comes first, because only a definite claim can be true or false. A reader who supplies a
meaning from knowledge of the subject, and finds that true, has not checked the passage.

Wording does not block if the claim is clear, the passage breaks no rule of style-rules.md, and it
could merely be put more nicely. It is changed only together with something else.

## The clarity test

It is applied to each paragraph, list item, table and displayed formula, in order. The reader uses
only what the text has said so far, and a general knowledge of mathematics that the text itself
presupposes, but not knowledge of its subject. The reader writes down:

1. what the passage claims, in other words than those of the passage;
2. why it stands there: what the reader can do or understand after it, and not before;
3. what each expression means that carries the claim, and where the text says so. Ordinary words
   such as "contains", "gives", "determines", "is built from" and "in the same way" are included.

The passage is unclear if one of these cannot be written down, or needs something from outside the
text.

The passage is also unclear if it can be read in two ways, and the text around it does not show
which one is meant. For example, "we can tell whether a string belongs to the class" can mean that
there is a procedure for finding out, or only that the string belongs to the class or does not. If
nothing nearby settles this, report it, and write down both readings.

But do not report a passage only because one of its words can have several meanings, if the text
around it shows which one is meant. For example: "The language of a theory is close to this: its
alphabet is its signs, and its terms and formulas are the strings of signs that its rules form." The
word "close" alone does not say much, but the rest of the sentence says in what way the two are
close. So the passage is clear.

- A comparison says what two things have in common. It does not have to say how they differ, unless
  a reader would otherwise believe something wrong.
- A remark about another theory may be short, and does not have to explain that theory. What it says
  must be correct.

Only a passage that is clear is then checked for the other defects.

## Rules

**Scope of statements**

- A statement that holds for all meta-level theories names them all: "$\mathbf M$ and its
  extensions", or "the meta-level theories". $\mathbf M$ alone means the base theory only.
- "Every", "only", "never" and "nowhere else" are checked against the whole chapter.

**Reasons**

- Each "because", "so" and "therefore" gives a reason that the reader can check at that point.
- A comparison ("in the same way", "like", "just as") is used only if it really holds. It says what
  is compared with what.

**Order**

- The reader is told why something is needed before its details.
- An example comes directly after the definition or general form that it illustrates. A preview
  before it uses the terms defined there only as mentions (style-rules.md §2). *(Changed
  2026-12-21: before, an example could come first.)*
- An argument stands where the reader already knows the things that it is about.

**Sentences**

- "It", "this", "these" and "them" have one possible referent, and it is close by.
- A pattern is shown with letters or an example, not only described in words.
- Nothing is announced as being left unsaid, and then said.

**Letters and terms**

- Each letter is used as the table of schematic letters says, or its use is stated where it occurs.
- A term has one meaning. For example, *marks* are signs of the languages of the meta-level
  theories, and *symbols* are the signs of which strings consist.

## Procedure

*(Since 2026-12-23, [review-method.md](review-method.md) describes the procedure as a whole, and wins
where the two differ. In particular, only readers that have passed its test count in step 3, and there
is no limit of two rounds.)*

1. `node tools/check.mjs docs/<chapter>.md` reports no problems.
2. Every technical word that the chapter uses is listed, and for each one the place of its definition
   is noted. The list is made from the text, and not from the words in bold italics, because these
   do not show which definitions are missing. *(Added 2026-12-22: "axiom" had no definition.)*
3. Readers who did not write the text, and do not know its history, read the chapter from beginning
   to end. They apply the clarity test first. They report defects of the six kinds, each with a
   quotation, and change nothing. They also report what they could supply only from their own
   knowledge.
4. Each report is checked against the text before anything is changed. Rejected reports are noted,
   with the reason.
5. Fixes are small. Each one changes only what its defect requires. A fix may restructure a passage
   when its defect is of kind 5 (style), or when the author has approved the restructuring, as for
   the proposals in defects-20261220.md. After each round, the difference
   from the last accepted version is read once, to see that nothing settled has been undone.
6. There are at most two rounds. If the second still finds blocking defects, the list goes to the
   author, who decides how to proceed.

A section that the author has accepted is changed only to fix a specific defect, and the change is
shown separately. Questions of substance, such as a new rule of logic, are decided by the author.

## Accepted sections

None yet.
