# Notes on chapters 0 to 4

These notes stood at the end of the first draft of chapters 2 and 3. They were moved here and brought
up to date on 2026-12-27, when chapter 4 was added. They are not part of the book.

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

**What was checked before chapter 4 was added.** These checks were made by programs that are not part
of the repository. At that time, there were five forms of expressions. The lemmas of chapters 1 and 2
now have more cases, and the checks in Lean have not been repeated for them.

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

**What was checked with chapter 4.** These programs are not part of the repository either:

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

Tests on small cases do not replace the proofs. The proofs of Lemma 4.1 and Theorems 4.2 and 4.3 have
not been checked by Lean.
