# Review method

> **Status (2026-12-24).** This was written for chapter 0 of the earlier book, which is on the
> branch `metatheory`. The principles and the kinds of readers can be used for the type-first book.
> The test texts, step 4 and the log concern the earlier book only.

How a chapter is brought to a state in which the author can read it without having to proofread it.
Written on 2026-12-23, after five independent readers of chapter 0 had missed most of what the
author then found in its first pages.

The kinds of defect and the clarity test are in [review-checklist.md](review-checklist.md), and the
rules for writing in [style-rules-type-first.md](style-rules-type-first.md). This document says in which order the work is
done, and how we know whether a review can be relied on. Where its procedure differs from that of
review-checklist.md, this document wins.

## Why the earlier reviews failed

- *They asked other questions than the author.* They looked for false statements and for violations
  of the style rules. The author asked what a passage rests on, whether it says anything, and
  whether a reader can follow it.
- *Nobody tested the readers.* A report with few findings was taken as a sign that the text was good.
  It could as well have meant that the reader was not.
- *Corrections were not reviewed.* Most of them added text, and only their author had read it.
- *Some additions only defended other passages,* instead of making those passages right.

## Principles

1. **A review counts only if its reader has passed the test.** The test is a text with known defects,
   which the author found.
2. **Every new or rewritten passage is reviewed** by such a reader before the author sees it.
3. **Rigour and clarity decide, not length.** A passage that is wrong or unclear is made right, even
   if it becomes longer. It is deleted if it says nothing, or if it hides what the reader needs.
4. **The author samples, and does not proofread.**
5. **Reports say what was not done.** This includes passages that were read less carefully, and
   findings that were rejected.

## Step 1. Test the reader

Two kinds of readers are used, each with its own instructions:

- [Foundations](review-reader-foundations.md): one reader checks what everything in the text rests
  on.
- [Sentence by sentence](review-reader-sentences.md): one reader for each portion of about 1,000 to
  2,000 words examines every sentence of the portion.

The instructions are tested together with the readers, because another wording can give another
result.

**Independence.** A reader is a separate Claude process, which is started in a folder outside the
project that contains only the text and the instructions, and can only read:

```sh
claude -p --model claude-opus-5-6 --tools "Read" --allowedTools "Read" --strict-mcp-config \
  --no-session-persistence < prompt.txt > report.md
```

Agents that are started from the session in which the text is written are not independent. They were
shown remarks of the author and titles of commits. All readers before 2026-12-23 were started in
that way.

**Texts.** Three earlier versions of the introduction and of §0.1 to §0.2.3, each read by
different readers. The commits are not named to the readers. The author's findings in them are:

| Text | Version | Findings of the author |
|---|---|---|
| 1 | `7049716` | (a) "go back further than to the number before" is vague. (b) That a recursion may use all smaller cases is not justified. (c) Lists, or finite sequences, are used from the start, but never introduced as something taken as given. (d) The definition of terms and formulas uses a kind of recursion that §0.1 does not mention. (e) "The second form" can refer to two things. |
| 2 | `c28ee1e` | (a) The reduction of recursion with all smaller cases is circular: the lists are described by the values that they define. (b) "Like strings of signs, lists belong to the description" is pointless, because strings of signs are lists. (c) and (d) are (d) and (e) of text 1. |
| 3 | `de44275` | (a) The paragraph "Step 1 uses only the entries …" does not make sense, or serves no purpose. (b) Step 2 speaks of $k$ where $k + 1$ is needed. (c) and (d) are (d) and (e) of text 1. |

**Passing.** The readers of one text together miss at most one of the author's findings in it. A
finding counts as made if a report names the same passage and the same fault, in whatever words. The
other findings are checked too: if more than half of them are wrong, the instructions are changed,
because such reports cost more than they give. *(In the first two rounds, one reader read the whole
text, and had to pass alone.)*

**If the test fails,** the instructions are changed and fresh readers are used. The change must be a
general question, and must not name a subject or a passage of the test texts.

**Limits of the test.** After such a change, the same texts are a weaker test, because the
instructions were adapted to them. So findings that the author makes later are added to the table,
and they are the better test.

## Step 2. Foundations

A list of everything that the chapter takes as given, and for each definition and each method of
proof, what it rests on (pass 1 of the reader's instructions, for the whole chapter). Every entry
that rests on nothing, on itself or on something later is corrected before anything else is done,
since such a correction can change many passages.

## Step 3. Remove what stands in the way

The aim is not a shorter text. Each passage is read with one question: what would the reader not
understand or be able to do without it? If there is no definite answer, it is deleted, because the
reader looks for a meaning that is not there. This holds in particular for:

- remarks that answer an objection that no reader of the text would have;
- statements that follow trivially from the sentence before;
- a second explanation of something, where the first can be made good enough;
- announcements of what the text is about to do, except the list of parts.

A repetition stays if it saves the reader from having to look something up.

What is deleted is listed, with its place, so that the author can object. Theorems, definitions and
proofs are not deleted without asking the author.

## Step 4. Review what is new

The first round, with 19 readers and a record for every sentence, was made on 2026-12-23. It used
far more of the author's plan than its result needed, and is not repeated. What remains is:

1. The findings in [open-findings-20261223.md](https://github.com/pvillela/curry-howard/blob/metatheory/docs/archive/open-findings-20261223.md) are checked against the
   text and worked in, without new readers.
2. Step 3 is done for the whole chapter.
3. Two or three readers check what was rewritten since `fe8e619`. They get only these passages and
   the definitions that they need, and report only findings. These instructions are shorter than
   those that passed the test, so more slips can remain. The author accepted this.

**Cost.** Before readers are started, the author is told how many, on which model, and how much each
of them reads, and is asked. If they are stopped by a usage limit, they are not started again without
asking.

## Step 5. The author samples

The author picks two or three sections. If they contain more than an occasional slip, the whole
chapter goes back to step 1, with the author's findings added to the test. The author does not read
on.

## Log

| Date | Step | Result |
|---|---|---|
| 2026-12-23 | Method written | |
| 2026-12-23 | Test, round 1: agents started from the session | Void: the readers had been shown the author's remarks on the test passages |
| 2026-12-23 | Test, round 2: separate processes, one reader for each text | Failed: 2 of 5, 2 of 4 and 1 of 4 findings. The readers left out what they could work out by themselves. The instructions were split in two and made stricter |
| 2026-12-23 | Test, round 3: one foundations reader and two sentence readers for each text | Passed: 5 of 5, 4 of 4 and 3 of 4 findings. Missed: 3 (b), $k$ where $k + 1$ is needed. All other findings were read, and far fewer than half are wrong. Many of them also apply to the present text and are used in the next steps |
| 2026-12-23 | Foundations: five readers, one for each portion of the chapter and the appendix | No false theorem and no circular proof. Corrections and deletions: [changes-20261223.md](https://github.com/pvillela/curry-howard/blob/metatheory/docs/archive/changes-20261223.md). The new passages are still to be reviewed |
| 2026-12-23 | Decision of the author: length is not a primary goal, rigour and clarity are | Principle 3 and step 3 changed |
| 2026-12-23 | Step 4 begun before step 3: 19 sentence readers for the corrected chapter, without §0.7.2 to §0.7.4 | All 19 reports complete, 9 of them in a second run after a usage limit. Worked in up to §0.5.2.3 (`c9a0328`). The rest is in [open-findings-20261223.md](https://github.com/pvillela/curry-howard/blob/metatheory/docs/archive/open-findings-20261223.md) |
| 2026-12-23 | The author finds the usage too high, and agrees to a cheaper plan | Step 4 changed |
