# Notes on chapters 0 to 4

These notes stood at the end of the first draft of chapters 2 and 3. They were moved here and brought
up to date on 2026-12-27, when chapter 4 was added. They are not part of the book.

**Section numbers.** Since 2027-01-01, §1.1 has new parts (see the end of these notes). Everything before that
still uses the old numbers of §1.1. They correspond to the new ones as follows:

| Old number | Subject | New number |
|---|---|---|
| §1.1.1.1 | lists, signs and numbers | §1.1.1 and §1.1.6.2 |
| §1.1.1.2 | schematic letters | §1.1.1.3 |
| §1.1.1.3 | what is given | §1.1.1.1 |
| §1.1.2 | terms and equations | §1.1.7 |
| §1.1.3 | function definitions | §1.1.8 |
| §1.1.4 | statements | §1.1.9 |
| §1.1.5.1 | the given statements | §1.1.10.2 |
| §1.1.5.2 | the rules of logic | §1.1.1.2 and §1.1.10.4 |
| §1.1.5.3 | derived rules | §1.1.10.5 and §1.1.10.6 |
| §1.1.5.4 | the law of excluded middle | §1.1.10.7 |
| §1.1.5.5 | what is given about numbers and lists | §1.1.1.1 and §1.1.10.8 |

**What is left out.** Statements about all derivations, for example that $A$ stands for a type whenever
$\Gamma \vdash a : A$ is derivable, are not proved. They would need proofs by induction on
derivations. Consistency and canonicity are not proved either (§0.6 and §4.8).

**What is proved only for examples.** Lemma 4.1 holds for every $\mu$-expression. Definition 4.5 is
stated for single types, and not for families. Theorems 4.4 and 4.5 prove free generation in
$\mathbf T$ for the numbers and the formulas, and not for the general form.

**What became of the introduction of the earlier book.** The table shows where its parts are now:

| Earlier book | Here |
|---|---|
| Theories | §0.1. New is the comparison of theories with axioms and theories of types. |
| Object level and metatheory | §0.2 and §0.3. There are now three levels, because $\mathbf T$ is studied, and is also used to study others. |
| Extending a theory | §0.3.3. $\mathbf M$ was extended by definitions with stipulations. In $\mathbf T,$ types and names are defined instead. |
| Marks, symbols and strings | §0.4.1. The expressions of $\mathbf T$ do not speak about strings, so there are no two kinds of strings to keep apart. |
| Object-level systems as strings | §0.3.3. The formulas of a logic are now elements of a type. |
| Outside and inside; schematic letters | §0.3.1 and §0.4.2 |
| Where the Description begins; the first three parts of the appendix | §0.5 |
| The second layer: sets, interpretations, soundness and consistency | Left out. §0.6 says what is therefore not proved. |

**What became of the first layer of the earlier book.** On 2026-12-27, chapters 1 to 3 were compared
with `docs/00-1-first-layer.md` on the branch `metatheory`. The first table shows what was restored,
and what had to be changed in it:

| Earlier text | Here | Changes, and their reasons |
|---|---|---|
| §0.1.1 Lists, signs and numbers | §1.1.1.1 | Entries are added in front, as in $p :: s.$ Strings of signs are lists of signs. Sums, order, length and concatenation are defined, and what was "known from school" is proved. The signs are fixed, so no new ones are needed. |
| §0.2.2 Schematic letters | §1.1.1.2 | The ranges are those of the new book. Letters for variables may stand for the same variable, because the rules and lemmas of chapter 2 treat this case too. |
| §0.2.3.3 The readings of the logical signs | §1.1.4.1 | "Where both may be true" is restored for the disjunction. |
| §0.2.3.4 Schemas | §1.1.4.5 | Letters for objects are terms here, and not schematic over formulas. So only the other letters make a text a schema. |
| §0.2.6 Free variables and substitution | §1.1.4.3 | Substitution is defined by the form of the statement. If a bound letter has to be changed, primes are added to it. |
| §0.3.1 Comments on the rules | §1.1.5.2 | Restored: introduction and elimination, how the table is read, Weakening, and how a proof is checked. |
| §0.3.2 Derived rules for equality | §1.1.5.3 | Symmetry for $\ne$ is restored. |
| §0.4.1.2 The order of the quantifiers, and §0.6.1.5 Regrouping and renaming | §1.1.5.3 and §1.2.3 | Restored as derived rules and as a routine step. Without them, there was a gap: proofs renamed bound letters, and no rule allowed it. |
| §0.6.1.4 Chains | §1.2.4 | The example that is written out is restored. |
| §0.6.1.8 What needs a justification | §1.1.5.4 | Restored: what can be proved without the law of excluded middle. |
| §0.6.1.9 Three negations, and §0.6.2 Schemas and their proofs | §1.2.6 | Restored, without the parts on variables and extensions of $\mathbf M.$ |

The second table shows what was not taken over:

| Earlier text | Here | Reason |
|---|---|---|
| §0.1.2 Recursion and induction | §1.1.3.4, §1.1.5.1 and Lemma 2.3 | Induction and definition by recursion are stated exactly. Recursion on the length is not taken as given: Lemma 2.3 proves it for expressions. |
| §0.1.3 The description | §0.3 and §0.4 | It is already in chapter 0. |
| §0.2.1 Marks | §1.1.1.3 and §2.2 | The signs are those of $\mathbf T.$ |
| §0.2.3.1 and §0.2.3.2 Forming and recognizing terms and formulas | §2.3 and §2.4 | $\mathbf T$ has expressions. They are defined inductively, and not with $::=.$ Unique reading is proved without occurrences and depth, because positions in a string are not defined (style rules, §6.3). |
| §0.2.5 Notations with dots | None | Such notations are not used (style rules, §3.2). |
| §0.3.3 Three kinds of proof | §1.2 and §3.3 | There are two: proofs of the Description, and derivations in $\mathbf T.$ |
| §0.4 The axioms | §1.1.5.1 | They are the axioms of $\mathbf M.$ Closures became the sentence that a given statement begins with $\bigwedge$ for each free letter. |
| §0.5 Definitions and extensions | §1.1.3 and §1.5 | They describe how $\mathbf M$ is extended. |
| §0.7 and §0.8 Consequences; natural numbers | §1.3 to §1.5 | They are theorems of $\mathbf M.$ Those that are needed are proved for numbers and lists. |

**What is given about numbers and lists.** This was changed on 2026-12-28. Before, §1.1 also gave
$j + 1 = k + 1 \Rightarrow j = k,$ and three facts about lists: that $p :: s \ne \varepsilon,$ that
every list is $\varepsilon$ or $p :: s,$ and Splitting. Induction on lists was proved from Induction
on numbers, by the length. Now seven things are given: how numbers and lists are formed,
$k + 1 \ne 0,$ and induction and recursion for both. The other facts are proved in Lemmas 1.1 and
1.8. This assumes nothing stronger than before. None of the seven can be proved from the other six.
If the signs are added, $k + 1 \ne 0$ can be proved from the statements about them (§1.1.5.5).

**Equality of lists.** It is not defined, but is a part of the logic, as for all objects. A definition
by recursion on lists would give an equivalent relation, but Substitutivity would then have to be
proved for every function and every property. Instead, part 3 of Lemma 1.8 is an equivalence since
2026-12-28. Together with part 2, it says exactly when two lists are the same.

The numbers of some lemmas and definitions changed: the old Lemma 1.1 is now part 1 of Lemma 1.1,
and Lemma 1.2. Lemmas 1.2 to 1.6 are now 1.3 to 1.7. The old Lemma 1.7 (length) is no longer needed,
and the old Lemma 1.8 is now given. Definitions 1.15 and 1.16 are now 1.16 and 1.17, and the old
Definition 1.17 is now 1.15.

**The next number.** The earlier book took sums as given, and wrote $k + 1.$ Here, sums are defined.
So since 2026-12-28, the number after $k$ is written $k\texttt{+1}$ up to Definition 1.9. After it,
the text shows that this is the sum of $k$ and 1, and writes $k + 1.$ The name *succ* is not used,
because $\mathsf{succ}$ is a constructor of $\mathbf T$ in chapter 4.

**Arguments of functions.** Since 2026-12-28, the arguments of a function form a tuple (Definition
1.1), whose components can have different kinds. Tuples are only notation, and not objects. So nothing
about them is given, and there are no lists of tuples. The letter $r$ for several objects stands for a
tuple of letters (§1.1.4.4).

**Letters in chapter 4.** Chapter 4 used some letters of the table in §1.1.1.2 differently. They were
renamed on 2026-12-27. For example, $V$ and $h$ replace $P$ and $R,$ which stood for expressions. The
table now contains the letters of the whole book.

**What was checked before chapter 4 was added.** These checks were made by programs that are not part
of the repository. At that time, there were five forms of expressions. The lemmas of chapters 1 and 2
now have more cases. The checks in Lean were repeated for them (see below).

- All 26 steps of §3.3 follow by the rules that they name, from the steps that they name.
- The tables in §2.5, §2.7 and §3.4 are correct.
- Lean accepts proofs of all lemmas of chapters 1 and 2. There, numbers, signs and lists are defined
  anew, so that no other facts about them are used. For Lemma 2.3, only the case in which $F$ occurs
  once on the right side was checked. For Lemmas 2.5 and 2.6, the equations of Definitions 2.4 to
  2.6 are taken as given.
- Another program checked the form of all proofs in chapters 1 and 2. Every step has a
  justification. Every supposition, case, choice and announcement is ended by its rule. And no step
  cites a step that depends on something that is no longer in force.
- A third program read the statements of these proofs. Each of them can be read in only one way by
  the order of strength (§1.1.4.2). For most of the steps that name a rule of logic, the program
  compared the statement with the form that the rule requires. It does not check the steps that use
  equality, definitions or lemmas, or the parts of the proof of Lemma 2.3 that are written in words.
- The functions of chapter 1 were calculated for small arguments. Lemmas 2.1 and 2.4, and the table
  in the proof of Lemma 2.3, were tested for about 11500 small expressions.
- Substitution as in Definition 2.6 lets no free variable become bound. This was tested in 46272
  cases.
- Lean accepts the identity function with the type of step 8, and this type as an element of
  $\mathsf U_1.$ It also accepts the equation of step 26. Lean writes `Type` for $\mathsf U_0$ and
  `Type 1` for $\mathsf U_1.$

**What Lean checks.** These files are in the repository, in the folder `lean`:

- `audit/Chapters1And2.lean` has proofs of the lemmas of chapters 1 and 2 for all ten forms of
  expressions, with the limits for Lemmas 2.3, 2.5 and 2.6 that are named above.
- `audit/Chapter4.lean` has the 30 rules of $\mathbf T,$ and proofs of Lemma 4.1, of the three parts
  of Theorem 4.2, and of Theorem 4.3. Expressions are elements of an inductive type there, and not
  strings of signs. Lemma 2.2 justifies this. It also has a proof that the context of a derivable
  judgment declares no variable twice.
- `CurryHoward/Ch04.lean` has the definitions and proofs of §4.9.
- `audit/CheckBook.lean` checks that the definitions in `CurryHoward/Ch04.lean` use no axiom and
  nothing from `Prop`.

The two files on the Description do not show that the proofs are intuitionistic: Lean's tactics use
classical axioms in some places. And they prove the same statements, but not step by step as in the
text.

**What else was checked with chapter 4.** These programs are not part of the repository:

- `tools/check.mjs` finds no defects in the form of the proofs of chapters 1 and 2 with the new cases.
- All 172986 expressions that are built in at most two steps from six single signs were written as
  strings of signs. Different expressions gave different strings, and each string was read back
  correctly.
- The types and equations of the recursors were calculated for 15 definitions, by the functions of
  §4.3 and §4.6.2. Lean accepts all of them, in 76 tests. In Lean, the value for a recursive argument
  comes after all arguments, and here directly after its argument. The tests take account of this.
- A program that applies the rules of $\mathbf T$ read the expressions and types of §4.6.3 and §4.7
  from the text, and accepted all of them. It is a type checker written for this purpose, and it was
  not proved correct.
- The examples in §4.2.2, the cases in §4.3 and the substitutions in the derivation of §4.4 were
  calculated. Theorem 4.3 was tested for the numerals up to 6.
- Every citation in the proofs of chapters 1 to 4 was compared, by reading, with the text of the cited
  lemma, definition or rule, on 2026-12-27.

Tests on small cases do not replace the proofs.

**The new section 1.1.** On 2027-01-01, the draft of section 1.1
([draft-section-1-1-tuples.md](draft-section-1-1-tuples.md)) and the proposal to prove recursion
([proposal-recursion-proved-20261231.md](proposal-recursion-proved-20261231.md)) were put into chapter 1:

- *What is given.* Numbers, signs and tuples are primitive, with the *givens* N1 to N4, S1 to S3, T1 to T5 and G1. Lists are
  tuples of a certain form. Function symbols, terms, statements and proofs are tuples too.
- *Recursion is proved* (C13, C21, C25 and C29), and is not *given* any more. So it is proved that each function definition
  gives a function with values of the right kind (§1.1.8.6 to §1.1.8.8).
- *Notation.* *Is the same as* is written $\doteq$ in §1.1, and $=$ belongs to the formal language. The signs of
  $\mathbf T$ are called symbols.

Two places of the proposal were corrected:

- *Recursion on components.* C25 now allows another second argument for the components. Definition 1.5
  needs this, because substitution can rename a bound letter.
- *Several recursive calls.* The proposal said that only the values of functions need them. This is not true: the kind
  *list of* $K$ needs them too, for a component that is itself a tuple. So C29, part 2, holds for all numbers, signs and tuples
  as first components.

C22 is a new fact. It says what the components of $X :: L$ are.

**The proofs.** On the same day, all proofs of chapters 1, 2 and 4 got the layout of §1.1.2.2, with blocks. Each proof has
an *Approach*, each headline is a claim, and each bracket names one rule (§1.1.2.5 and §1.2.3). Lemmas 1.3, 1.4, 1.7, 2.1
and 2.5 now state separate claims in place of a conjunction. Otherwise, the lemmas, theorems and definitions from §1.3 on claim the same as before,
and their numbers have not changed.

**What was checked on 2027-01-01,** and what was not:

- `tools/check.mjs` finds no defects of form in chapters 0 to 4. Another program checked for all proofs of chapters 1, 2 and 4 that the steps are
  numbered without gaps, that each block is ended exactly once, and that no step cites a step of a block that has ended.
- The Lean files in `lean/audit` were not changed, apart from comments. They cover the lemmas of §1.3 to §1.5, chapter 2 and chapter 4. They take
  numbers, signs and lists with their recursion from Lean. So they do **not** cover the facts C1 to C47 of §1.1.
- The facts C1 to C47 were checked only by reading and by `tools/check.mjs`.
