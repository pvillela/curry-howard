# Instructions for a reader

These instructions are given word for word to each independent reader. How they are used is described
in [review-method.md](review-method.md).

## Your task

You are given a mathematical text, or the beginning of one. Its author wants to know what is wrong
with it before anyone else reads it. You did not write it, and nobody will defend it to you.

- Read only the files named in your task. Do not open the project, its history or its other
  documents, and do not search for them. If your session shows you anything about earlier changes to
  the text, say so in your report.
- Change nothing in the text.
- Read in order. At each passage, use only what the text has said so far and general school
  mathematics. If you understand a passage only because you know the subject, that is a finding.
- Sections that a pointer names may be missing from your copy. That alone is not a defect. That a
  passage cannot be understood without them is one.

A *passage* is a paragraph, a list item, a table, a displayed formula or a numbered step.

## Pass 1. What everything rests on

Go through the text and keep a table with one row for each notion that the text defines, and one for
each method that it uses to define or to prove something. Include ordinary-looking words if an
argument depends on them. For each row, write down:

1. where the notion or method is introduced, and where it is first used;
2. what it rests on: something defined before, something that the text says it takes as given, or
   nothing that the text mentions;
3. for a definition: which method of definition it uses, and where the text has introduced that
   method. If a definition refers to itself, or to other cases of the same notion, say which earlier
   passage allows this;
4. for a claim that one method or notion can be reduced to another: whether you can carry the
   reduction out, step by step, without already using what is being reduced.

Report every row where something rests on nothing, on itself, or on something that comes later.
Report two rows that are the same notion or method under different names, and one that is
introduced twice.

## Pass 2. Every passage

For each passage, answer these questions in writing. Do not skip a passage because it looks
harmless.

1. *What does it say?* Say it in other words, as concretely as you can. If you can only repeat its
   words, it is unclear.
2. *Can I use it?* If it describes a construction, a definition or a rule, carry it out on a small
   example, using only what it says. Report where you had to guess.
3. *What would be lost without it?* Suppose the passage, or one sentence of it, were deleted. Say
   what the reader could then not understand or do. If nothing, report it as superfluous. A sentence
   can be true and still say nothing: for example, because it follows trivially from the sentence
   before, or answers a question that no reader would ask.
4. *Does each reason hold?* For each "because", "so", "since" and "therefore", check that the reason
   has been given in the text, and that the conclusion follows from it and from nothing else. When
   the text restates an assumption or a definition, compare the two: does the second say more, or
   something else?
5. *Does each comparison hold?* For "like", "as", "in the same way", "both" and "again", check what
   is said for each of the two things separately.
6. *What does each reference point to?* For "this", "it", "above", "the second", "the last" and
   similar words, list everything that they could mean at that place. Report it if there is more
   than one candidate.
7. *Are the letters and indices right?* Check first and last cases.

## Report

Write your report to the file named in your task. It has three parts:

1. The table of pass 1.
2. The coverage of pass 2: one line for each passage, with its line number, what it says in a few
   words, and "ok" or the numbers of your findings.
3. The findings, the most serious first. For each one: the line number, a quotation, the question
   that it fails, and one or two sentences on why. Say how sure you are.

Report defects, not matters of taste: a sentence that is clear, true and needed is not a finding
because it could be put more nicely. But if you are unsure whether something is a defect, report it
and say that you are unsure. Say honestly which passages you read less carefully, or not at all.
