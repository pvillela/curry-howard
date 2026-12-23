# Review method

How a chapter is brought to a state in which the author can read it without having to proofread it.
Written on 2026-12-23, after five independent readers of chapter 0 had missed most of what the
author then found in its first pages.

The kinds of defect and the clarity test are in [review-checklist.md](review-checklist.md), and the
rules for writing in [style-rules.md](style-rules.md). This document says in which order the work is
done, and how we know whether a review can be relied on. Where its procedure differs from that of
review-checklist.md, this document wins.

## Why the earlier reviews failed

- *They asked other questions than the author.* They looked for false statements and for violations
  of the style rules. The author asked what a passage rests on, whether it says anything, and
  whether a reader can follow it.
- *Nobody tested the readers.* A report with few findings was taken as a sign that the text was good.
  It could as well have meant that the reader was not.
- *Corrections were not reviewed.* Most of them added text, and only their author had read it.
- *The text grew.* It went from about 27,000 to 35,600 words, counted with formulas, while it was
  being reviewed. Some of the additions only defended other passages.

## Principles

1. **A review counts only if its reader has passed the test.** The test is a text with known defects,
   which the author found.
2. **Every new or rewritten passage is reviewed** by such a reader before the author sees it.
3. **Delete before explaining.** If a passage is unclear, the first question is whether it is needed.
4. **The author samples, and does not proofread.**
5. **Reports say what was not done.** This includes passages that were read less carefully, and
   findings that were rejected.

## Step 1. Test the reader

A reader is a fresh agent that gets [review-reader.md](review-reader.md) and a text, and nothing
else about the project. The instructions are tested together with the reader, because another
wording can give another result.

**Texts.** Three earlier versions of the introduction and of §0.1 to §0.2.3, each read by a
different reader. The commits are not named to the readers. The author's findings in them are:

| Text | Version | Findings of the author |
|---|---|---|
| 1 | `7049716` | (a) "go back further than to the number before" is vague. (b) That a recursion may use all smaller cases is not justified. (c) Lists, or finite sequences, are used from the start, but never introduced as something taken as given. (d) The definition of terms and formulas uses a kind of recursion that §0.1 does not mention. (e) "The second form" can refer to two things. |
| 2 | `c28ee1e` | (a) The reduction of recursion with all smaller cases is circular: the lists are described by the values that they define. (b) "Like strings of signs, lists belong to the description" is pointless, because strings of signs are lists. (c) and (d) are (d) and (e) of text 1. |
| 3 | `de44275` | (a) The paragraph "Step 1 uses only the entries …" does not make sense, or serves no purpose. (b) Step 2 speaks of $k$ where $k + 1$ is needed. (c) and (d) are (d) and (e) of text 1. |

**Passing.** Each reader misses at most one of the author's findings in its text. A finding counts
as made if the report names the same passage and the same fault, in whatever words. The other
findings of each report are checked too: if more than half of them are wrong, the instructions are
changed, because such reports cost more than they give.

**If the test fails,** the instructions are changed and fresh readers are used. The change must be a
general question, and must not name a subject or a passage of the test texts.

**Limits of the test.** After such a change, the same texts are a weaker test, because the
instructions were adapted to them. So findings that the author makes later are added to the table,
and they are the better test. The session of a reader can also show it titles of recent commits,
which it is asked to report.

## Step 2. Foundations

A list of everything that the chapter takes as given, and for each definition and each method of
proof, what it rests on (pass 1 of the reader's instructions, for the whole chapter). Every entry
that rests on nothing, on itself or on something later is corrected before anything else is done,
since such a correction can change many passages.

## Step 3. Cut

Each passage is read with one question: what would the reader not understand or be able to do without
it? If there is no definite answer, it is deleted. This holds in particular for:

- remarks that answer an objection that no reader of the text would have;
- statements that follow trivially from the sentence before;
- a second explanation of something, where the first can be made good enough;
- announcements of what the text is about to do, except the list of parts.

What is deleted is listed, with its place, so that the author can object. Theorems, definitions and
proofs are not deleted without asking the author.

## Step 4. Review what is new

Readers that pass the test read the whole chapter, in portions small enough to be read carefully,
each with everything before it. Each finding is checked against the text. Confirmed findings are
fixed, and the rewritten passages are read again by a fresh reader. This goes on until a reader
finds nothing that has to be fixed in them.

## Step 5. The author samples

The author picks two or three sections. If they contain more than an occasional slip, the whole
chapter goes back to step 1, with the author's findings added to the test. The author does not read
on.

## Log

| Date | Step | Result |
|---|---|---|
| 2026-12-23 | Method written | |
