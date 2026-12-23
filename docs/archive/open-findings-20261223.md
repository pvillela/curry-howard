# Open findings of the sentence readers, 2026-12-23

These are the findings of 11 independent readers that are not worked into the text yet. The records
that the readers wrote for each sentence are left out.

- P1 is `00-1-first-layer.md`, P2 is `00-2-second-layer.md`.
- **Line numbers refer to commit `fe8e619`.** Use `git show fe8e619:docs/00-1-first-layer.md`, and
  search for the quoted words in the present text.
- **The findings are not checked.** Each must be compared with the text before anything is changed.
  Some are wrong, or concern matters that are already corrected.
- The text up to P1 §0.5.2.3 was corrected in `c9a0328`. So the findings on §0.5.2.3 are done. The
  names used there now apply everywhere: "direct parts", "form", "proofs inside" and "proofs
  outside", "a constructor for P", "the class of P".
- Remove a portion from this file when it is worked in. Delete the file when it is empty.

| Portion | Covers | State |
|---|---|---|
| 09 | P1 §0.5.2.3 to §0.5.3.4 | open |
| 10 | P1 §0.5.3.5 to §0.5.3.9 | open |
| 11 | P1 §0.6 (beginning) to §0.6.1.5 | open |
| 12 | P1 §0.6.1.6 to §0.6.2.3 | open |
| 13 | P1 §0.6.2.4 to §0.7.1 | open |
| 14 | P1 §0.7.5 | open |
| 15 | P1 §0.8 | open |
| 16 | P2, beginning to §0.9.4 | open |
| 17 | P2 §0.9.5 to §0.10 | open |
| 18 | P2 §0.11 | open |
| 19 | Appendix 0.A | open |

## Portion 09: P1 §0.5.2.3 to §0.5.3.4

**F1. Line 1074, "The other arguments of a new function mark are variables … called *parameters*"; line 1086.** Parameters are defined as the arguments other than the recursion argument, and line 1072 says that only two of the three forms have one, without naming them. For form (a), the reader must work out that there is no recursion argument and that all $h$ arguments are parameters. *Very sure.*

**F2. Lines 1073, 1074, 1100, 1109, 1139, "argument".** At 189, arguments are strings. At 1074 and 1100 they are variables. At 1109 and 1139, "the recursion argument of each occurrence" is a term in the last place. The central restriction on recursive calls rests on the third sense, which is never explained. *Very sure.*

**F3. Lines 1076 and 1079, "A parameter $y$ …", "the formulas $R(y),$ one for each parameter $y : R$".** The parameters are $y_1, \dots, y_h$. By lines 230–231, $y$ is a different variable from all of them. Something like $y_j : R_j$ is needed, and an example of $\delta$ would help. *Very sure.*

**F4. Line 1134, "For each constructor $c : Q_1 \times \dots \times Q_k \to P_i,$ the term $e_c$ gives the value of $f_i(…)$".** The index $i$ is not bound, and by 1127 only some $P_i$ have a function mark. Taken literally, terms are also required where no $f_i$ exists. The table at 1146 states the case correctly. *Very sure.*

**F5. Line 1081, "$\delta$ is left out of the stipulations".** It is not said what disappears with it. In Explicit it is also $\Rightarrow$, in Constructor $\curlywedge$, and in $\sim\delta \Rightarrow \dots$ the whole stipulation. For the last case the sentence is wrong as it stands, and it is corrected only at 1095 and 1121. *Very sure.*

**F6. Lines 1087, 1103 and 1134, "gives the value of".** All three are stated without conditions, but hold only if $\delta$ is true, in (b) only if $z$ is a symbol, and in (c) only if each $Q_j(x_j)$ holds. At 1103, $z$ is not introduced at all. *Sure. The tables correct it.*

**F7. Lines 1010–1011, "Induction on natural numbers … does not have to be assumed".** The text now has two kinds of natural numbers, and for those of §0.1.1 induction *is* taken as given. Here the strings are meant, which is not said. The principle is not stated either, and only someone who knows Peano's axioms sees why the question arises. *Sure.*

**F8. Lines 994–997, "a different term", "the two terms are equal", "is a natural number too", "instead of".** Within two sentences the terms are different and equal, and what is meant is that they denote the same string. "too" announces a further natural number, but it is the same string. The convention is stated for this one term, though it is used for all. *Sure.*

**F9. Lines 1038–1039, "A definition of $\mathsf{Form}$ that is added to $\mathbf M$ directly would have to introduce $\mathsf N$ as well."** This is false as stated: a definition with $\mathsf p : \mathsf{Sym} \to \mathsf{Form}$ would not need $\mathsf N$. It is true only for a definition with the same constructors and signatures. The sentence is also not needed. *Sure.*

**F10. Line 1111, "A term that begins with $f$ is called a *recursive call*" (also 1142).** By this, $f(\vec y, \epsilon)$ and $f(\vec y, z\ x)$ on the left sides are recursive calls too, and they violate the condition. Only terms inside $e_1$ or $e_c$ are meant. *Sure.*

**F11. Line 1077, "A parameter without a class mark may be any string."** The contrast suggests that a parameter with a class mark may not be any string. But the function also has a value there, namely $\epsilon$ (1082, 1093). *Sure.*

**F12. Lines 1004–1008, "Formation puts each of them into the class. Exhaustion keeps every other string out …".**
- For Formation, the induction on $k$ is not mentioned.
- For Exhaustion, the statement to be proved and the last step ($\mathsf S\ x_1$ is then also such a string) are missing, and "which" has three candidates.
- The proof of Theorem 0.26 does not proceed "in this way". It uses one "if and only if" and a recursion on the length, without strings described beforehand.

*Sure of the gaps, fairly sure of the comparison.*

**F13. Line 1022, "These object-level formulas are strings, unlike the formulas of $\mathbf M$ and its extensions."** The formulas of $\mathbf M$ are strings too, of marks. The sentence is right only by the convention that "string" alone means a string of symbols, which was stated in the introduction. *Sure.*

**F14. Line 1082, "In each form, the value is $\epsilon$ if $\delta$ is not true."** There is no reason for this striking choice, and no pointer to §0.5.3.8. For form (c) it is incomplete, because the value is also $\epsilon$ if the recursion argument is outside its class. *Sure.*

**F15. §0.5.3.1 to §0.5.3.4: no example and no pointer to one.** The parts on addition and length are examples of (c) and (b), but this is not said here. For form (a), I found no example anywhere in the three files that I read, and no word about what it is good for. The same holds for a definition with several class marks, although (c) is stated for them. *Sure, except for the appendix, which I did not read.*

**F16. Lines 1093, 1119 and 1147, label "Outside".** In §0.1.3, *Outside* means reasoning about the theories, and line 1068 uses "from the outside" in this sense. The label means "outside the classes". *Sure of the clash, moderate weight.*

**F17. Line 973, "The first definition is inductive."** It is not said in which order this is the first, and Definitions 0.1 to 0.5 have come before. *Sure.*

**F18. Lines 979 and 1024, $D_{\mathsf N}$ and $D_{\mathsf{Form}}$.** The names are used without being introduced. By lines 220 and 227, $D$ with an index is a schematic letter for any definition, while here it names one particular definition. *Sure.*

**F19. §0.5.2.4: the example shows no formula.** Not one string such as $\mathsf{imp}\ (\mathsf p\ \mathsf 0)\ (\mathsf p\ \mathsf 0)$ is written out. The promised "logic" has no rules, although a logic consists of formulas and rules (introduction, 44). "a statement that this logic does not analyze further" is only a picture. *Sure.*

**F20. Superfluous sentences.**
- 989 and 1052–1054 repeat the tables.
- 1032 repeats §0.2.2.
- 1035–1039 are mostly unnecessary.
- 1131 repeats 1100.
- The first two sentences of 1149–1150 follow from §0.2.5 and 1081.

*Fairly sure.*

**F21. Lines 1128 and 1137, "its own parameters $\vec y$".** $h_i$ and $\delta_i$ have an index, but $\vec y$ does not, although it is a different list for each $f_i$. The clause "where $\vec y$ are the parameters of $f_i$" has to repair this. *Sure.*

**F22. Lines 1126–1127, "made for the class marks $P_1, \dots, P_r$" and then "for some of the class marks".** The first sentence says all, the second some. The chosen class marks get no name, which leads to F4. *Sure.*

**F23. Lines 1064–1065, "which values the functions have that these marks denote".** The relative clause is separated from "functions" and is first read with "values". *Sure, small weight.*

**F24. Lines 1066–1068, "the counterpart … of the recursion".** §0.1.2 has three kinds of recursion. Which one is meant, and in what the likeness consists, is left to the reader. *Fairly sure.*

**F25. Line 1002, "Putting one more $\mathsf S$ in front leads from $k$ to $k + 1.$"** $\mathsf S$ is put in front of a string, but $k$ is a number, and the text has just separated the two. *Sure, small weight.*

**F26. Line 1139, third condition of form (c).** "in $e_c$" is missing, and there is no reason for the condition, in particular not for "$Q_j$ is $P_l$". Form (b) gives a reason at 1112. *Sure of the omission, small weight.*

**F27. Coarse pointers.** Line 975 should point to §0.1.1 and §0.1.3, 999 to §0.1.1, and 1004 to §0.5.1. *Sure, small weight.*

**F28. Lines 1121–1122: whether all arguments are covered is said only without class marks.** For definitions with class marks, and for form (c), the question is left open. Since the logic is intuitionistic, "$\delta$ or $\sim\delta$" is not a matter of course. *Fairly sure.*

**F29. Lines 987 and 1050, "built as one of the two Formation stipulations says".** The Formation stipulations say that certain strings belong to the class. They do not say how strings are built. *Moderately sure, small weight.*

**F30. Line 1078, "Like $:$ in signatures".** The closest relative, $\bigwedge x : P\ \varphi$ (401), is not mentioned, although $:$ also means "in the class of" there. *Moderately sure, small weight.*

**F31. Order at 984.** That the row is $\mathsf 0 \not\equiv \mathsf S$ depends on the order of the constructors, which is never stated as an order. *Sure, very small weight.*

**F32. Line 977, "we call them simply natural numbers".** "them" can also refer to the numbers of §0.1, which were named last. *Sure, small weight.*

**F33. Line 1015, "are to be built in two ways".** This can be read as if each formula were built in two ways. *Fairly sure, small weight.*

**F34. Lines 1111–1113.** "For example" follows the naming of "recursive call" but illustrates the condition of 1109. And 1112 does not say what the condition is good for, namely that the stipulations determine the values. *Sure, small weight.*

**No errors in the formulas.** I compared every row of the two stipulation tables (983–987, 1046–1050) with the general table of §0.5.2.2, checked the parentheses against §0.2.4.2, and checked the example at 1111–1112. They are all correct. The section list at 1058–1062 and the theorem numbers cited in the portion are also right.

## Portion 10: P1 §0.5.3.5 to §0.5.3.9

**F1. Lines 1249–1259: "The value $\epsilon$ does not show whether a string belongs to a class." … "So to say that a string is in a class … never $f(t) \not\equiv \epsilon$".**
- The heading does not say whether the string is the argument or the value. The first bullet is about the value, the second and third about the argument. So the first bullet is no reason for the third.
- For a function meant only for $P,$ the text's own stipulations point the other way. By Outside, $\sim\negthinspace P(t)$ gives $f(t) \equiv \epsilon.$ So $f(t) \not\equiv \epsilon$ gives $\sim\sim\negthinspace P(t),$ and for $\mathsf N,$ by Lemma 0.18, even $\mathsf N(t).$
- Only the half about $f(t) \equiv \epsilon$ is supported, by the second bullet.
- Certain that the bullets speak of different things. Very sure of the logical point.

**F2. Lines 1251–1252: "One could expect that $\mathsf S\ t$ is a natural number whenever it is not $\epsilon.$"**
- "It" can be $\mathsf S\ t$ or $t.$ If it is $\mathsf S\ t,$ the condition is empty: by S3, $\mathsf S\ t$ is never $\epsilon.$ The expectation is then that $\mathsf S\ t$ is always a natural number, and the text does not say why anyone would expect that.
- Certain of the mathematics, and sure that a reader stops here.

**F3. Lines 1235, 1253, 1255 and 1271: "is passed on", "does not pass $\epsilon$ on".**
- The phrase is a picture and is never explained, though the reason at 1271 rests on it.
- It stands as the heading of a paragraph that does not speak of it. The matching statement is in the next paragraph, under "What follows for functions."
- As a general statement it is false. $\mathsf{len}(\epsilon) \equiv \mathsf 0$ (1207) is a counterexample one page earlier, and the text names only $\ast$ and $\mathsf{cond}$ as exceptions.
- What is missing is that $\epsilon$ must stand in a position that has a class. Certain.

**F4. Lines 1162, 1168, 1176, 1177, and 1194, 1198: the letters $n$ and $x$ change their roles.**
- For $+,$ $n$ is "the recursion argument" at 1168, and the whole argument at 1162 and 1177. In the Constructor for $\mathsf S$ (1176) it is the shorter string, which was $n'$ at 1162.
- For $\mathsf{len},$ $x$ is the argument at 1194, and the rest at 1198 and 1208.
- Form (c) uses two letters, $x$ and $x_1.$ That both become $n$ is not said. Certain.

**F5. Withdrawn as a separate finding.** The misplaced headings at 1235 and 1239 are covered by F3.

**F6. Lines 1155, 1207 and 1208: "the value is their sum", "The empty string has length $\mathsf 0$", "increases the length by one".**
- The text insists that natural numbers as strings differ from counting numbers (976), and defines sums and lengths only for the latter (§0.1.1). Here the two are mixed.
- Line 1194 shows the correct wording, "the string that represents the length". Certain, of medium weight.

**F7. Line 1155: "The function mark $+$".**
- The sign $+$ already belongs to the description, as in $k + 1$ (line 22 and often). It now also becomes a mark. §0.2.2 explains how to tell letters from marks, but nothing covers this case, and there is no warning. Certain.

**F8. Lines 1266 and 1273: $\bigwedge n : \mathsf N\ \ \mathsf 0 + n \equiv n,$ and "the formula is proved by induction on $n$ (Theorem 0.17, parts 1 and 4)".**
- The first is presented as a theorem without proof or pointer.
- In the second, the pointer looks like the place of the proof, but names only two tools. What part 4 is needed for is not said.
- I found neither proof in Part I. Certain for Part I. I did not read all of Part II or the appendix.

**F9. Lines 1219–1220: "The stipulations leave only one possible meaning for $+$ and for $\mathsf{len}$ … The value of $\mathsf{len}(x)$ is the string that represents the length of $x.$"**
- The first sentence repeats 879–881 for two examples, without the conditions given there. The second repeats 1194 almost word for word.
- If the second is meant as a conclusion, its proof is missing, and so is the same claim for $+.$ Certain.

**F10. Lines 1165–1166 and 1232–1233: "The variables range over all strings, so … It is then $\epsilon.$"**
- The same thought appears twice in nearly the same words, and is also in 1082 and 1177. "Must" at 1165 lacks its reason, that one definite function is wanted. Certain.

**F11. Lines 1256–1257: "The value $\epsilon$ can occur for arguments inside the class. Nothing prevents a function from having the value $\epsilon$ for some of them."**
- The second sentence only repeats the first, and there is no example. This is the only bullet that supports the conclusion at 1258, so an example is most needed here.
- "The class" is not the class of the bullet above. Certain.

**F12. Lines 1263, 1268 and 1278: what is true for all strings, and which values are meant.**
- "Unless it is true for all strings" and "This is not true for all strings" refer grammatically to theorems with the restriction, and these are true for all strings. Meant is the equation without the restriction.
- "To which class the values of the function belong" overlooks that the values given by Outside are $\epsilon,$ which is in no class. Sure.

**F13. Lines 1165, 1177, 1232 and 1272: "if one of the arguments is not a natural number", but formally $\sim\negthinspace(\mathsf N(m) \curlywedge \mathsf N(n)).$**
- Intuitionistically, "one of them is not" is a disjunction, and stronger than "not both". They agree here only through Lemma 0.18. The text stresses its intuitionistic logic but does not mention this. Certain of the fact, of low to medium weight.

**F14. Line 1244: "The string $\mathsf S$ is not a natural number."**
- The paragraph interrupts the section without saying what it is for. The use comes at 1254 and 1268. The supposition of the proof is also not stated. Sure.

**F15. Lines 1254 and 1269: "This is not $\epsilon,$ and it is not a natural number, as just shown", "and $\epsilon$ is not $\mathsf S$".**
- That $\mathsf S$ is not $\epsilon$ has not been shown. "As just shown" covers only the second half. Certain, of low weight. In the same way, "So" at 1253 gives as a consequence what is Theorem 0.7.

**F16. Lines 1179–1187 and 1210–1217: the two examples.**
- Neither says what is computed, and neither states what the result represents. Line 1179 is not a sentence. The colon at 1210 announces something other than what follows.
- The column "Stipulation used" contains an axiom and a theorem. The explanation of the rows says "by the stipulation named and Substitutivity", which fits neither the first step nor the last. Certain, of low to medium weight.

**F17. Line 1189: "The result is the extension $\mathbf M(D_{\mathsf N}, D_+).$"**
- It follows a computation, so "the result" is first read as the result of the example. Both sentences of the paragraph follow from 1171. Sure.

**F18. Line 1157: "as in §0.2.4, where $+$ stands between concatenation and $\equiv$".**
- "Where" points to §0.2.4, whose list does not contain $+.$ "Stands between" does not say that strength is meant. Sure.

**F19. Lines 1161–1163: "if $n$ is $\mathsf 0,$ the value is $m$".**
- The condition that $m$ is a natural number is missing, so the bullet conflicts with 1166. Certain, of low weight.

**F20. Lines 1167 and 1200: "*Form.*"**
- Neither definition names the terms $e_c,$ $e_0$ and $e_1$ of its form, or says that the condition on recursive calls holds. These are the first examples of forms (b) and (c), where the reader most needs this. Sure.

**F21. Smaller points.**
- 1279–1282: the formula shown is not the one of Theorem 0.17, part 4. Certain.
- 1275: the pointer to Lemma 0.18 does not name part 3. Certain.
- 1236: "these class marks" follows a sentence that names only classes, and it is not said that these are all the class marks. Sure.
- 1240: "the argument" of a function that may have several. Sure.
- 1255: the sentence on $\mathsf{cond}$ has no reason, no example and no use here. Sure.
- 1258: $f$ is not introduced, and the pairs must be matched by the reader. Sure.
- 1203: why $\mathsf{len}$ is added after $D_+,$ which it does not use, is not said. Sure, of low weight.
- 1227: an extension does not begin with definitions; its list does. Sure, of low weight.
- 1155 and 1194: both sentences on arity are superfluous. Sure, of low weight.
- 1194: the pointer to §0.5.2.3 stands after "length", but explains "represents". Sure, of low weight.

## Portion 11: P1 §0.6 (beginning) to §0.6.1.5

#### Serious: the rules given are wrong or contradict each other

**F1. Lines 1329–1330: "The assumption ends when $\curlyvee$ elimination closes the cases."**
The closing step comes after all the cases. Taken literally, the assumption of the first case is still in force in the second, against the rule at line 599. It must end with its own case. *Very sure.*

**F2. Line 1364: "The step that ends a case, or one of these, names the rule that the table of §0.6.1.2 gives for it."**
By 1370–1372, the last step of a case is the formula to be proved, with any justification, and a later step cites $\curlyvee$ elimination. Line 1527 does exactly that, with [equality]. The table also has two rows about cases, 1318 and 1319. *Very sure.*

**F3. Lines 1386–1387: "never another numbered step".**
The example just below uses "the supposition 3.1", which is a numbered step (1347 speaks of "a step that only supposes something"). The reader has to work out that numbered assumptions are excepted. *Sure of the conflict; the intention can be guessed.*

**F4. Lines 1348 and 1353: "A justification is one of these"; "Each bracket names the rule of one step."**
Almost every bracket combines kinds, for example a rule and step numbers. A bare step number would be allowed by the first sentence, but names no rule. A label such as S3 is not a rule either. *Very sure.*

**F5. Line 1319: "This is absurd. So this case does not occur."**
$\sharp$ elimination concludes a formula, and the phrase does not say which. Line 1370 requires each case to end with the formula to be proved, so a case that ends with this phrase breaks the rule. The rule is also not limited to cases, and "this" has several candidates. *Sure.*

**F6. Lines 1327–1328 and 1352: "The supposition ends when $\Rightarrow$ introduction is used."**
With several suppositions in force, the text does not say that the latest one ends. It never says that steps proved under an ended assumption may no longer be cited, while 1352 allows "the numbers of earlier steps" without limit. The reader must derive this from 1324–1325. *Very sure.*

**F7. Line 1320: "SI, with the statement to be proved as $\varphi$".**
The statement to be proved is $\bigwedge x\ \varphi$, and $\varphi$ is what follows the quantifier. Taken literally, with the quantifier included, $x$ is not free in the formula put into SI, and the induction gives nothing. *Sure.*

**F8. Line 1302: "Every statement about strings stands for a formula".**
This is false as written. The description also makes statements about strings, for example line 1000 on the string with $k$ symbols $\mathsf S$. Only statements in theorems and proofs of the theories are meant. The commonest phrase, "$x$ is $t$", is not in the table. *Sure.*

**F9. Line 1309: "The steps of a proof stand for applications of the rules of §0.3, as the table shows."**
The table shows five of seventeen rules, and SI, which is an axiom schema and not a rule. Steps such as "Suppose" apply no rule. That the other rules are simply named in brackets has to be guessed. *Very sure.*

**F10. Lines 1332–1333 and 1374–1375: "so we take a variable for which this is so".**
- $\bigvee$ elimination has two conditions on $x$, and each passage gives only one.
- The text does not say how to take another variable when $\bigvee x\ \varphi$ has an unsuitable $x$. That is renaming (§0.6.1.5), and there is no pointer.
- "Take such an $x$" is about a string, "take a variable" about a sign.

*Sure.*

**F11. Lines 1366–1369 and 1376–1377: how a proof ends.**
"So its proof ends with the closure" is followed by permission to end with another order of quantifiers, which is then not the closure. "The two formulas" has only one formula before it. Line 1376 says that a proof by induction ends with the induction step, but Lemma 0.5 ends one step later, with the closure. *Very sure.*

#### Medium: the reader has to work something out

**F12. Lines 1346–1347, 1463 and 1467: "Suppose $\bigvee x\ \varphi.$ There is an $x$ such that $\varphi.$ Take such an $x.$"**
"Take" is missing from the steps that need no justification, and the text does not say where the bracket for "There is…" goes. Step 3.1 supposes, restates and takes. Line 1465 then says that $x$ is not free "in the supposition 3.1", although 3.1 also contains $\varphi$. *Sure.*

**F13. Line 1329: "one of the two formulas joined by $\curlyvee$".**
The formula with $\curlyvee$ is not named. Exhaustion can have three or more alternatives, and the text does not say how three cases relate to a rule for two. *Sure.*

**F14. Lines 1361–1363: "A supposition, 'let $x$ be any string' or 'take such a $y$' at the beginning…"**
The list can be read as "a supposition, for example…". "Level" is not explained. It is not said whether the step that ends a later opening stands inside or outside its sub-list. *Fairly sure.*

**F15. Lines 1334–1335: "'the case' refers to either of them".**
The text allows a reference with two meanings and leaves the choice to the reader each time. *Sure.*

**F16. Line 1370: "the formula to be proved".**
This fits the theorem and the goal of the $\curlyvee$ elimination. In §0.6.1.7 the cases end with $x \not\equiv \epsilon$, which is not the theorem. *Sure.*

**F17. Lines 1373–1374 and 1388: "take" is treated incompletely.**
- "The last step of the sub-list" does not exist if $x$ was taken at the beginning of a proof.
- The rule for the bracket does not ask for the formula with $\bigvee$, although 1371 asks for the one with $\curlyvee$. So 1465 cites only 3.2.
- The conditions for chains do not mention "take".

*Fairly sure.*

**F18. Lines 1416–1422: statement of Lemma 0.5.**
By 1366 the theorem is the closure, but the statement calls the formula with free variables a theorem. The $\bigwedge$ elimination at 1421 needs the closure. "The same holds with other letters…" adds nothing, because the letters already stand for any variables. *Sure.*

**F19. Lines 1322–1323: "It is a variable that is free in some of the formulas of the proof."**
This says that a variable is a variable, is false of variables that are only bound, and leads to no conclusion. How "take such an $x$" fits with "does not stand for a particular string" stays open. *Sure.*

**F20. Line 1336: "the proof will end with $\bigwedge$ introduction for $x$".**
This is not so when "let" stands in a sub-list, for example in the step of an induction. Only that part ends so. *Sure.*

**F21. Line 1339: "'A symbol $x$' means a variable $x$ for which $\mathsf{Sym}(x)$ is in force."**
It is not said how the assumption comes into force, for example by "let $x$ be a symbol". In a statement such as "for every symbol $x$", nothing is in force. *Fairly sure.*

**F22. Lines 1355–1356: "A justification that would begin with a formula…"**
In the example, $\Rightarrow$ is a mark and not a formula (§0.2.1.1). The sentence describes a habit of printing that no reader needs. *Very sure.*

**F23. Lines 1424–1435: two levels in the proof of Lemma 0.5.**
Steps inside the theory (2.2 to 2.4) and steps of the description (2.1 and 3) stand in one list in the same form. Step 2.1 breaks the rule of 1346. The induction hypothesis is used like an assumption in force, but is not one. "No assumption is left" suggests that there had been some. *Sure of the facts, less sure of the harm.*

**F24. Lines 1309–1311: "the assumption that $\varphi$ is true for $x$ is the induction hypothesis".**
The letters $\varphi$ and $x$ have not been introduced here; they come from SI. The sentence stands between the announcement of the table and the table. *Sure.*

**F25. Lines 1391–1400 and 1433: numbers in chains.**
The steps written out are numbered 1 to 3, although the supposition they use is 3.1. In that proof they would be 3.2 to 3.4. It is also never said that the number of a chain means its last step, which 1433 needs ("from 2.2"). *Sure.*

**F26. Lines 1289–1291: "of an extension of $\mathbf M$".**
By Definition 0.4 this includes $\mathbf M$, but elsewhere the text writes "$\mathbf M$ and each of its extensions". Proofs of the description, such as those of Lemmas 0.5 and 0.6, are not covered, although they use the same layout. *Fairly sure.*

**F27. Lines 1404–1406: "rests on S1a and Lemma 0.5, which may be used several times".**
S1a is the case $k = 3$ of the lemma, so these are not two separate supports. The lemma allows one kind of change. That every change of grouping can be reached, also inside a longer term, is not shown. "Which" can mean one or both. *Fairly sure.*

**F28. Lines 1451–1452: "The supposition is not ended".**
Then supposition 1.1 would still be in force in parts 2 to 4. The parts must be separate proofs, and the text does not say so. *Fairly sure.*

**F29. Lines 1471–1473: the remark.**
Lemma 0.6 is about one assumption, and the remark about any point of a proof. The step between them (Weakening and $\Rightarrow$) is missing. Only one direction is mentioned. *Fairly sure.*

#### Light

**F30. Line 1357: "An axiom or stipulation … says which".**
The bracket says it, not the axiom. Theorems are missing here, but included at 1491. *Sure.*

**F31. Repetitions.** *Very sure for all.*
- 1343 repeats 320–321 almost word for word.
- 1303–1304 repeats the table and line 355.
- 1304–1305 repeats line 784.
- 1382, "Each step of a chain still has its own bracket", is shown by the pattern before it.
- 1390, "A chain is only a shorter way of writing steps", repeats 1381.
- 1447 repeats 1439.

**F32. Line 1431: [Substitutivity, with the induction hypothesis].**
Only the second of two equal terms is exchanged. The reader has to find this alone, whereas Lemma 0.3 names the formula $\varphi$ used. *Sure.*

**F33. Coarse pointers.**
- "§0.2.3" (1302) means §0.2.3.3.
- "§0.1.2" (1311) and "§0.1" (1424) mean §0.1.2.1.
- "§0.4" (1366) means §0.4.1.1.

*Very sure.*

**F34. Lines 1315–1318: uneven rows.**
Only the row for $\curlyvee$ shows the conclusion. The others stop before it. The row says "In the first case", while 1329 and the proofs say "Case $\varphi$". *Sure.*

**What I found correct.** I checked every step of the proofs of Lemmas 0.5 and 0.6, and the example at 1394–1400, against the rules in §0.3.1. I found no mathematical error in them.

## Portion 12: P1 §0.6.1.6 to §0.6.2.3

**F1. Line 1477, "proofs in English usually do not show them".** The definition does not fit the list. Using an axiom, regrouping and equality are shown, with their own brackets, in 1523, 1527, 1529, 1653 and 1672. Only assumptions and conjunctions are normally omitted. "Routine" is therefore undefined: omitted, abbreviated or labelled? *Very sure.*

**F2. Lines 1493 and 1501, "The bracket cites it".** The example [S3, with ε for x and for u] does not cite the premise Sym(ε), and Sym(ε) is not in force. So the example breaks the rule that it illustrates. It is taken from a chain, where the step before is used without being cited, but this is not said. *Very sure.*

**F3. Lines 1670 and 1685, "Step j, a template".** The numbered step 2 is called "Step j", so for j = 1 it is "step 1", and numbered step 1 is another step. Line 1685 has both in one sentence. "Template" is not explained. *Very sure.*

**F4. Lines 1636, 1658, 1565 and 1578: what is "the instance"?** The formula without quantifiers is called "Instance for k = 3", and then its closure "is the instance". In both, x₁ to y₃ are not replaced, although by 378 every letter is. The text does not say whether variable letters in a genuine schema are fixed or schematic. §0.6.1.9 ends without a closure, although its instance has v₀ free. *Very sure.*

**F5. Lines 1685 and 1693, "nothing to regroup".** By 1614 and 1685, the filled-in schema proof for k = 3 has a step for j = 2, part 1. The proof for k = 3 has none. So the two proofs differ, and "Otherwise" in 1628 suggests this too. The text never says that they differ. *Sure.*

**F6. Line 1615, "such as Lemma 0.6".** Line 698 says that the proofs of Lemmas 0.1 to 0.6 belong to the description, and that what they prove is not a theorem of a theory. Here Lemma 0.6 is a schema with a schema proof, which gives proofs in the extension. Its statement is about provability, and so is not a schema in the sense of Definition 0.1. *Sure.*

**F7. Lines 1591, 1595 and 1607: axioms and theorems, "genuine".** S1a contains only letters for variables and is a schema. A theorem with only such letters is not. No reason is given for the difference. "Genuine" is said to distinguish from the first case, which is not a schema at all. *Sure.*

**F8. Lines 1622 and 1627, "Each genuine schema is presented in this order".** Lemma 0.5 has the letter k, which changes the number of steps, but no proof of an instance. In what I read further on, Theorems 0.12, 0.13 and 0.14 have no letters line and no instance in this form. *Very sure.*

**F9. Line 1616, "Because it contains letters".** The proof in §0.6.1.7 contains the letters x and x₁, and is a proof in the extension. The reason would exclude it too. Only letters that are not for variables are meant. *Sure.*

**F10. Line 1613, "written with the same schematic letters … filling in the letters".** The schema proof in 1664 also uses j, which is not a letter of the schema. Turning it into a proof means repeating a block, not only replacing letters. The definition points to no explanation; one follows only in 1685 and §0.6.2.4. *Sure.*

**F11. Lines 1486–1490, "stands for φ ⋏ ψ, and also for each of φ and ψ".** One step now states three formulas, against 1346. The parts are "in force", although 1324 uses this for the assumptions in Γ. What Γ contains after "φ and ψ" is supposed remains open. Comma lists, as in 1651, are not covered. *Sure.*

**F12. Lines 1504 and 1653, "by Lemma 0.5".** The lemma gives an equation between two groupings of one concatenation. Step 2 passes from one equation to another, which also needs rules for equality. Neither the list nor the bracket says so. Line 1405 also names S1a, line 1504 does not. *Sure.*

**F13. Line 1495, "For a theorem, it is the last step of its proof".** "It" can be the rule or the closure. By 1368, the last step of a proof may have the quantifiers in another order than the closure, so the statement is not always right. That the whole proof of the theorem becomes part of the formal proof is not said. *Sure.*

**F14. Lines 1492 and 1502, "several steps", "no premises".** [Constant], used in 1523 and 1529, stands for one formal step. And a stipulation such as 0 ≢ S is an implication by 399 and has a premise by 368, so the rule in 1502 does not leave out ⇒ elimination for it. *Sure of the first, fairly sure of the second.*

**F15. Line 1480, "The bracket then names it as well".** In 1654, three premises are joined by conjunction introduction inside the S2 step, and the bracket does not name this. Line 1488 allows it, line 1480 does not. Line 1353 says that a bracket names the rule of one step. *Sure.*

**F16. Lines 1535 and 1555, "the meaning of ≢", "this is what ∼φ means".** Line 357 says that a proof never uses meanings. What is used here is an abbreviation. In 1555, "this" refers to a procedure, while ∼φ stands for the formula φ ⇒ ♯; the actual reason is ⇒ introduction. *Sure.*

**F17. Line 1539, "What needs a justification".** By 1346, nearly every step needs one. The section is about two arguments that need φ ⋎ ∼φ or ∼∼φ ⇒ φ. The title announces something else. *Sure.*

**F18. Line 1596, "the first letter for v₀".** First in the formula, in the closure or in the alphabet? The example has only one letter and does not decide it. *Sure.*

**F19. Lines 1525, 1526, 1532 and 1533: citations.** "From 3.2" cites a chain of three formulas, and that the last one is meant is not said. Steps 3.5, 6 and 7 do not cite the step they use, while the same rules in 670–679 do. *Sure; small weight.*

**F20. Lines 1667–1670, "equation j is …".** The naming stands inside the step that makes the suppositions, and can be read as a claim that all k equations hold. That equation j for j > 1 comes from step j − 1, and equation k from step k − 1, is not said directly. *Fairly sure.*

**F21. Line 1483, "What has been proved may still be used".** This is wrong for results under a supposition or case that has ended. The limit lies only in the word "further". *Fairly sure.*

**F22. Line 1507, "We write t₁ ≡ t₂ ≡ t₃".** An abbreviation stands in a list of steps, not in §0.2.4. It covers three terms only, and the portion does not use it. *Sure; small weight.*

**F23. Line 1541, "The logic is intuitionistic."** Line 44 defines "a logic" as an object-level system. Here the rules of §0.3 are meant. *Sure; small weight.*

**F24. Line 1551, "the second case contradicts ∼∼φ".** The step from absurdity to φ by ♯ elimination is missing. "φ is true" stands where "φ is in force" is meant. *Sure; small weight.*

**F25. Lines 1552 and 1560: the link to §0.6.1.9.** One has to put ∼ψ for φ to see that the example is the announced case. "Reduced to one" may suggest both directions, and only one is proved. *Fairly sure.*

**F26. Line 1605, "also contain".** This suggests letters for variables besides the others. §0.6.1.9 has none. What variable letters mean in such a schema is not said (see F4). *Fairly sure; small weight.*

**F27. Line 1529, "with the case".** By 1334, "the case" can be the ⋁ formula or the formula taken. Needed is only the part x ≡ S x₁. *Sure; small weight.*

**F28. Superfluous sentences.** 1504 and 1509 (apart from the labels) repeat 1404–1407. 1537 repeats two definitions. 1600–1604 repeat Lemma 0.6. 1619 repeats 1587. 1624–1626 repeat 641–643. 1646 answers a question that the text does not raise. 1693 repeats 1662. The chain in 1523 repeats 1394. *Sure for most; 1646 is a matter of judgment.*

**F29. Line 1497, "one of the variables that are still bound".** The sentence describes a case that the example does not have. I had to construct one, u for x in S3. "Still bound" also fits the inner variables of an axiom. *Sure.*

**F30. Line 1513: the claim.** It does not say in which theory it is proved; D_N appears only in step 2. The text does not say what the example is to show. It is an "example" here and a "theorem" in 1598. *Sure; small weight.*

**F31. Line 1644, "if two strings … are the same, then they have the same symbols".** By 11 and 17 this is what "the same" means, so the claim sounds empty. The point is that the equation of two concatenations gives equations between the variables. *Fairly sure.*

**F32. Line 1530, "The variable x₁ is not free in this formula".** The rule also requires that x₁ is not free in the other assumptions, here N(x). The proof of Lemma 0.6 checks both, this one checks one. *Sure; small weight.*

**F33. Line 1606, "What these letters stand for can change the number …".** The sentence separates "Some theorems" from "Such a theorem", so "such" has two readings. It is the reason for schema proofs, and belongs in §0.6.2.2. *Fairly sure.*

**F34. Lines 1572–1574, "from the suppositions 2 and ψ".** Two suppositions share one number, so one is cited by number and the other by its formula. *Sure; small weight.*

**F35. Line 1660: the remark.** It does not say that x₁ x₂ is not a symbol, which is the reason why S2 does not fit. *Fairly sure; small weight.*

**No mathematical error:** I checked the steps of all four proofs in the portion. With the additions named above, each step follows, and the claims in 1646 and 1678 are right.

## Portion 13: P1 §0.6.2.4 to §0.7.1

**F1. Line 1733, "That filling in the letters always gives a proof is a statement about formulas and proofs …"; 1735, "no theorem that says it, such as one that begins with '*for every* $k$'".** Two questions are mixed. The heading asks why the schema is not one theorem. The text explains why the correctness of the schema proof is not a theorem. The example "for every $k$" belongs to the first question, and "it" to the second. *Sure.*

**F2. Line 1757, "Schemas for formulas, such as Theorem 0.12, are there also proved for formulas with the new marks".** The example is wrong. Theorem 0.12 is already stated for any extension and all its formulas, so nothing has to be added. The remark is needed for Theorem 0.17, part 1, which makes it itself (2134–2137). "Schemas for formulas" and "there" also have to be worked out, and it is the schema proofs that are the same, not the proofs. *Sure; uses later text.*

**F3. Line 1723, "a rule applies by the shape of its formulas (§0.3.1), and a step written with letters shows that shape".** This fails for rules with side conditions, such as "$x$ not free in $\Gamma$" or the condition on $z$ in SI. Letters do not show these. The second bullet does not help, because it speaks only of facts proved by induction. In Lemma 0.6, for example, the fact comes from a condition on the letter $z.$ How a template "step $j$" is checked for all $j$ at once is also missing. *Sure.*

**F4. Line 1720, "checked once, and not instance by instance, because there are infinitely many instances".** This is a reason why checking every instance is impossible, not why one check is enough. It is also not always true: Lemma 0.11 has only the letter $P,$ and a given extension has finitely many class marks. *Sure of the first point; fairly sure of the second, which uses later text.*

**F5. Lines 1738–1741, the two reasons.** The conclusion of the first (the variables do not range over formulas or proofs) is not stated. The second says only that $k$ is not a variable. A reader who knows $\mathsf N$ from §0.5.2.3 will ask why one cannot write $\bigwedge n : \mathsf N$ instead. The answer, that the number of variables in the formula would have to vary, is only hinted at. Schemas with letters for formulas or class marks are not treated. *Sure.*

**F6. Line 1706, "there is a constructor $c$ such that" becomes "one case for each constructor ($\curlyvee$ elimination)".** Line 1317 assigned "There is an $x$ such that" to $\bigvee$ elimination. That $c$ ranges over marks, so that the phrase stands for a finite disjunction, is not said. The elimination belongs to using the statement, not to the statement. With one constructor there is no $\curlyvee.$ *Sure.*

**F7. Line 1753, "Those of §0.7.2 are schemas …, and are theorems of that extension".** This clashes with the heading in 1731, "a genuine schema is not a single theorem". The instances are the theorems. Corollary 0.15 is in §0.7.2, but by 694 it is not a theorem of a theory. *Sure.*

**F8. Line 1801, "To compare $z\ x$ and $u\ v$ …, it is enough to be able to compare $x$ and $v$".** "Compare" is a picture. The reader must take from the formula that it means proving "the same or not the same". The text has the word "decidable" (1545) and does not use it. *Sure.*

**F9. Line 1710, "Two kinds of 'if'"; 1716, "such as 'if $x \equiv y$'".** There is a third kind: "if $\varphi,$ then $\psi$" for $\Rightarrow$ (351). Case distinctions are written "Case $\varphi$" in this text, not with "if". "Case" is used for both kinds (1708, 1715), exactly where they are to be separated. $x$ and $y$ are also "letters", so the name of the first kind does not separate it either. *Sure.*

**F10. Line 1758, "what an extension can define and prove: the truth of object-level formulas".** This reads as if the extension proves object-level formulas true. In fact it defines truth and proves how $\mathsf{imp}$ behaves. *Sure.*

**F11. Line 1756, "used once for each of these, all these theorems are …".** "Each of these" means the added definitions, but theorems and extensions also fit, and "these" changes its meaning within the sentence. *Sure.*

**F12. Line 1740, "The letter $k$ in the example".** Which example? It is §0.6.2.3, two sections back, and $k$ also occurs in several nearer places. *Sure.*

**F13. Line 1707, "$k - 1$ steps, one after the other".** In the only schema proof so far, each $j$ gives two numbered steps. The phrase also fits row 2 ("for each constructor"), which has a different right side. *Sure.*

**F14. Line 1734, "the extension in which the theorem is proved".** No theorem has been mentioned, and the heading denies that the schema is one. *Sure.*

**F15. Line 1743, "There is an indirect way".** It is not said to what, nor in which theory the facts about the codes are stated. It also weakens "the extension has no theorem that says it", which should say "directly". *Sure.*

**F16. Line 1714, "once $k$ is chosen, $k$ is 1 or it is not".** In an intuitionistic text this is not a reason by itself. The reason is that we can find out which holds (133–134). *Fairly sure.*

**F17. Lines 1716–1717, "It concerns strings, which the variables stand for. It is a step of the proof".** Line 1322 says that a variable does not stand for a particular string in a proof. A case distinction is several steps, not one. "The proof" may be the schema proof or the instance's. *Fairly sure.*

**F18. Line 1699, "turns each step of a schema proof into definite steps".** The table lists notations, phrases and conditions, not steps, and some steps disappear. *Sure; minor.*

**F19. Lines 1704–1705.** "For the chosen numbers" is not enough to get a string of marks (465–466), and lists with commas are not covered. "A description" and "part" are vague, and "description" already has a fixed meaning. *Sure; minor to medium.*

**F20. Repetitions.** Line 1708 and lines 1712–1715 say the same with the same examples. Lines 1725–1726 repeat 625–626. Line 1704 repeats 464–465. Line 1707 repeats 1685–1686. *Sure.*

**F21. Purposes missing in §0.7.1.** It is not said why $x\ \epsilon \equiv x$ needs a proof when S1b is an axiom. Nor is it said that Lemma 0.9 is the main step of Theorem 0.10, or that "the same or not" is not automatic here (§0.6.1.8). *Sure; medium.*

**F22. Line 1745, "It is mentioned in the last remark of §0.11, and in the appendix (§0.A.4)".** This is superfluous, and incomplete, since §0.A.1 mentions coding too. *Sure; minor; uses later text.*

**F23. The three inductions are not presented alike.** None checks that $z$ is not free in $\varphi.$ Theorem 0.7 (1774, 1778) and the base of Theorem 0.10 (1837) do not say that they prove $\varphi[\epsilon/x]$ or $\varphi[z\ x/x].$ "No assumption is left" appears in 1826, but not in 1779, 1796 or 1859. *Sure; minor to medium.*

**F24. Small inaccuracies.**
- 1724: "shape" is a new word for "form".
- 1734: "§0.1" should be §0.1.3.
- 1739: proofs are lists of entries $\Gamma \vdash \varphi,$ not simply "lists formed from" strings of marks.

*Sure; minor.*

**F25. Lines 1777, 1815, 1821, 1843, 1852, for example "with $z,$ $u,$ $x$ and $v$ for $x,$ $y,$ $u$ and $v$".** The same letters occur on both sides in different roles. The reader must see that the second list belongs to the axiom, and that all replacements are made at once. *Sure; medium burden.*

**F26. Lines 1810 and 1818, "the supposition 1".** Step 1 supposes three formulas, and only the third is meant. Line 1825 calls the same step "the suppositions 1". *Sure; minor.*

**F27. Unexplained choices in the inductions.**
- 1793: the hypothesis "is not needed", so why induction?
- 1834: why does $\varphi$ contain $\bigwedge y$? Because the hypothesis is needed for $v,$ as only 1854 shows.
- 1848–1854: $y$ is bound in the hypothesis and free in the steps.

*Sure; medium.*

**F28. Line 1794, "twice, with $z$ for $u$ and $x$ for $v$".** The inner quantifier $\bigvee v$ is introduced first, so the order is reversed. *Sure; very minor.*

**F29. Line 1854, "[Lemma 0.9]".** No terms are given, although 1491 says that the bracket names them. The letters happen to be the same. *Sure; very minor.*

## Portion 14: P1 §0.7.5

**F1. Lines 2325–2326: "The values for strings v that are not truth assignments are not used."**
Theorem 0.20 (2419) is stated and proved for every string v, so it does use them. The text never says that the theorem also covers strings that are not truth assignments, or that `tr(v, x) ≡ S` then no longer means "true under v" (2412). It also never says that the extension has no class mark for truth assignments. *Sure.*

**F2. Lines 2333–2334: "the value is the symbol of v at position k, and 0 if there is none, by induction on k"**
For a fixed v the induction fails, because the step uses the value for tl(v). The statement must be proved for all v at once, and this is not said. Two facts are also missing: position k of tl(v) is position k + 1 of v, and tl(ε) is ε. *Sure.*

**F3. Line 2396: "Ca, with S for x, y and v, and tr(v, p S 0) for u"**
In this one phrase, v is both the fourth variable of Ca, replaced by S, and the assignment S 0. Read literally, it is confusing or wrong. Writing S 0 out, as at 2354, would avoid it. *Sure.*

**F4. Lines 2367–2371 (also 2382–2383): "Follow the way in which x is built" / "imp x y … if x is true" / "if x is not an object-level formula"**
x is first the whole formula, then its first part, then the whole again, within five lines. The same happens at 2289 and 2295 with "the first symbol of x" and "z x". *Sure.*

**F5. Lines 2411–2414: "They say nothing about the meaning of an object-level formula x itself" / "the definitions give a meaning to object-level formulas"**
The two sentences contradict each other on the surface. The reader must work out two senses of "meaning", and "In this sense" explains only the second. *Sure that it stops the reader. The intended meaning is recoverable.*

**F6. Lines 2401–2404: "has the truth value cond(0, S, S, S). This is S by Cb"**
The third and fourth arguments are both S, so the value would be S in either case. The example does not show the interesting clause, that an implication with a false first part is true whatever the second part is. An example with both parts false would. *Sure.*

**F7. Lines 2292–2294: "We let hd(ε) be 0, so that positions past the end of a truth assignment count as false, and tl(ε) be ε"**
The effect needs both choices, but the reason is attached only to the first, and tl(ε) = ε gets none. It also depends on `at`, which has not been introduced. And formulas are false, not positions. *Sure.*

**F8. Line 2417: "In the extension above"**
Three expressions fit: "The extension used" (2261), the full list (2407) and "the extension" (2412). Only the one at 2407 contains `tr`. It has no name, and it stands in another subsection. *Sure. Easy to resolve.*

**F9. Line 2328: "the value is the first symbol of v, that is, hd(v)"**
For v = ε there is no first symbol, as 2292 says, but hd(v) is 0. "That is" is wrong in exactly the case for which hd(ε) was chosen. *Sure.*

**F10. Lines 2273–2275: "is the truth value of the atomic formula p n" / "then p n is false"**
The definition does not say "under v", so truth looks like a property of the formula alone. The later phrases "gives to" (2324) and "under" (2349, 2360, 2365) are never introduced. *Sure.*

**F11. Lines 2277 and 2354–2358: "Let v be S 0" / "at(S 0, S 0)" / "at(0, 0)"**
The example assignment is also the string for the number 1. In `at(S 0, S 0)` and `at(0, 0)` the two arguments look alike but have different roles, and the result 0 is a third use. An assignment that is not a natural number, such as S S, would be easier to follow. *Sure that it is a burden.*

**F12. Lines 2336–2338 and 2372–2374: "The condition on recursive calls holds: the only one …"**
For `at`, one of the three conditions of §0.5.3.4 is checked and the other two are not mentioned. It is not said that the parameter may change from v to tl(v), which is what a reader will ask. For `tr`, which has two recursive calls inside `cond`, nothing is checked at all. "The only one" can also be read as "the only condition". *Sure of the inconsistency.*

**F13. Line 2365: "tr(v, x) is the truth value of the object-level formula x"**
Up to here only atomic formulas have a truth value, so the sentence speaks of something not yet introduced. The text also never says or shows that tr(v, x) is always S or 0 when v is a truth assignment and x an object-level formula. *Fairly sure.*

**F14. Lines 2287–2290: "Helpers" / "Purpose."**
It is not said what `hd` and `tl` help with. The reader learns this only in §0.7.5.3. The names `hd`, `tl`, `at` and `tr` are not explained, and I recognized "head" and "tail" only from knowing the subject. *Sure. Low to medium weight.*

**F15. Lines 2263–2264: "it compares the new constants with all earlier ones"**
By 948, ε is excluded, and the new constants are also compared with each other. The sentence speaks of "a definition", but only inductive definitions have Difference. *Sure. Low weight.*

**F16. Line 2400: "its premise p 0 is true, and its conclusion p S 0 is false"**
"Premise" and "conclusion" were defined for formulas with ⇒ and for rules. For `imp`, §0.5.2.4 says only "the first" and "the second". *Sure. Low weight.*

**F17. Line 2434: "Suppose tr(v, x) ≡ S."**
This supposition repeats the case that is already in force, and 4.3.2 does not use it. The Remark at 2461 explains the similar steps of case 5 but not this one, which comes first. *Sure. Low weight.*

**F18. Lines 2461–2463: "a formula that is already true" / "when ψ is true anyway"**
What is meant is "already proved under the assumptions in force". The text itself insists that proofs do not use truth (356–358). *Sure. Low weight.*

**F19. Lines 2259, 2415 and 2417–2419: "behaves as" / "means"**
The same claim is made twice in different words. Neither place says that the "if …, then …" is the ⇒ of the meta-level. The theorem has no version in words, unlike Theorems 0.8 and 0.10. *Fairly sure.*

**F20. Line 2373: "The second case uses cond: its value is its third argument"**
"Its value" can be the value of the case or of `cond`. *Sure. Low weight.*

**F21. Lines 2352 and 2389: "Stipulation used"**
The column also contains an axiom (Ca), a theorem, a regrouping and an example. *Sure. Low weight.*

**F22. Lines 2283–2285: "Here p S 0 is p n with S 0 for n"**
Putting S 0 for n gives p (S 0), which the text elsewhere (994–995) carefully distinguishes from p S 0. "Is" should be "denotes the same string as". The explanation also comes after its first use at 2280. *Sure. Low weight.*

**F23. Line 2334: "This is what Definition 0.9 says."**
Definition 0.9 does not mention `at`, says "false" and not "0", and concerns only truth assignments. The match has to be made by the reader. *Sure. Low weight.*

**F24. Superfluous sentences**
- 2257–2258 repeats the introduction.
- 2411 repeats §0.5.1.
- The example at 2315–2320 is never cited, and both its values are computed again at 2356 and 2395.

*Fairly sure.*

**F25. Lines 2261 and 2406: "We start from the arithmetical extension" / "All these definitions together"**
Addition and length are not used in this section, and no reason is given for including them. "These" fits the four new definitions and all eight. *Sure. Low weight.*

**F26. Lines 2427 and 2459**
The proof does not begin with "Let v, x and y be any strings", although it ends with ⋀ introduction for them. Most earlier proofs announce this. *Sure of the fact. Very low weight.*

**F27. Line 2431: "with tr(v, x), S, tr(v, y) and S for x, y, u and v"**
As in F3, x, y and v are variables of Ca and of the theorem in one bracket. Here the ordered list makes it readable. *Sure. Low weight.*

**F28. Line 2327: "Step along v while counting n down"**
This is a picture. What is done is that one symbol is removed from v and one S from n. The items that follow make it exact. *Sure. Very low weight.*

**F29. Lines 2303, 2310, 2343 and 2379**
The stipulation tables here have no column "Meaning", unlike those of D_N, D_Form, D_+ and D_len, and this is not mentioned. *Sure of the fact. Very low weight.*

**No mathematical error found** in the stipulations, the computed examples or the proof of Theorem 0.20. The one gap in an argument is F2, and the one false statement about the text itself is F1.

## Portion 15: P1 §0.8

**F1. Line 2574: "they now also need $\mathsf N(t),$ which holds by step 1."** This is a gap in the proof.
- Step 1 needs $\mathsf N(y)$ for each variable $y$ of $t.$ Line 2571 adds these only for variables free in the premises or the conclusion.
- If $n$ is not free in $\varphi,$ the variables of $t$ need not be free in either. Example: from $\vdash \bigwedge \mathsf v_0\ \mathsf 0 \equiv \mathsf 0$ to $\vdash \mathsf 0 \equiv \mathsf 0$ with $\mathsf v_1$ for $\mathsf v_0.$ Then $\mathsf N(\mathsf v_1)$ is not available.
- The same happens for $\bigvee$ introduction. It is easy to repair, for example by using $\mathsf 0$ in place of $t,$ but the text does not do so.
- *Sure.*

**F2. Lines 2571 and 2573: "So both rules allow us to use the assumption $\mathsf N(n)$ that has been added for $n.$"** The central step is not given.
- Both rules require that $n$ not be free in the assumptions, and $\mathsf N(n)$ contains $n$ free. The text never mentions this condition, nor that $\mathsf N(n)$ must first be ended or split off.
- Taken literally, line 2571 adds $\mathsf N(n)$ to the first premise of $\bigvee$ elimination as well, and then the rule cannot be applied.
- If $n$ is not free in the formula, no $\mathsf N(n)$ "has been added".
- *Sure.*

**F3. Line 2570: "We show this by induction on the length of $\varphi.$"** The induction is announced and not carried out.
- Only the choice of $z$ at the outermost quantifier is discussed.
- Missing are: the added $\mathsf N(w)$ of inner quantifiers, the fact that translation keeps the free variables, the replacement of $y$ by $z$ in the translated part, and the use of the induction hypothesis.
- The claim itself is true. I checked these points.
- *Sure.*

**F4. Lines 2563–2576: the letters change their meaning.**
- $\varphi$ is the fixed conclusion (2563), any formula (2570), the formula in the induction axiom (2572), and an already translated part under a quantifier (2573). $\psi$ and $\Delta$ are fixed at first and then must vary with each premise.
- In line 2569, $t$ is the whole term and then a part of it.
- *Sure.*

**F5. Line 2572: "The translation of induction for $\varphi$ is part 1 of Theorem 0.17 for the translation of $\varphi.$"** This needs step 2 for $\varphi[\mathsf 0/n]$ and $\varphi[\mathsf S\ n/n].$ Step 2 is cited for other rules but not here, so a reader will conclude that it is not needed. *Sure.*

**F6. Line 2574: "These rules put a term $t$ for $n.$"** This is false for $\bigvee$ introduction, which leads from $\varphi[t/n]$ to $\bigvee n\ \varphi.$ *Sure.*

**F7. Line 2576: "This leaves an assumption $\mathsf N(x)$ too many …"**
- The step is part of the induction step, because the induction hypothesis needs exactly the list $\Delta.$ It is numbered 4, as if it came after the induction.
- "For each variable" is also wrong for the variable of a quantifier rule in 3.2, whose assumption is already used up.
- *Sure about the place, fairly sure about the second point.*

**F8. Line 2576: "gives $\mathsf N(\mathsf 0) \Rightarrow \psi$"** The two facts that make this right are missing: $x$ is not free in the remaining assumptions, and not free in $\psi.$ *Sure, light.*

**F9. Lines 2471, 2479, 2542: two kinds of natural numbers.**
- HA speaks of the numbers of §0.1.1, and the extension speaks of strings that represent them (§0.5.2.3).
- §0.8 uses "numbers" for both and never states the connection. Read literally, line 2542 suggests that the numbers of HA are among the strings.
- *Sure.*

**F10. Lines 2474–2475 and 2580: "We expect that the meta-level theories prove nothing more about numbers."**
- The sentence occurs twice.
- It is wider than the precise version after the colon, because extensions also have formulas on numbers that are not translations of HA formulas, for example with $\mathsf{len}.$ No ground for the expectation is given at the first place.
- *Sure.*

**F11. Lines 2582–2584: "represent each string by a number"** "Represent" is a defined word for the opposite direction (§0.5.2.3). The plan also does not say why it would give the result. *Sure.*

**F12. Line 2538: "The result is called the *extension with multiplication*."** The sentence follows a computation whose result is $\mathsf S\ \mathsf 0.$ The theory is meant. It is also not written out as $\mathbf M(D_{\mathsf N}, D_+, D_{\mathsf{len}}, D_\cdot).$ *Sure.*

**F13. Line 2474: "once the theorem is written in the language of the extension"** By line 2482, every HA formula already is a formula of the extension. What is needed is to restrict the quantifiers. "An extension" also leaves open which one. *Sure.*

**F14. Lines 2486 and 2510: notation used before its definition.** $(s \cdot t)$ is used in §0.8.1 and defined in §0.8.2, while §0.8.2 takes the rule for parentheses from §0.8.1. *Sure.*

**F15. Line 2492: "Its rules of logic are those of §0.3, without Stipulation."** The rule Axiom of §0.3 refers to the axioms of §0.4, which are not axioms of HA. The text should say that Axiom now means the axioms below, and that the letters range over terms and formulas of HA. *Sure, light.*

**F16. Lines 2499–2500: "and" between two formulas.** By §0.2.3.3, "and" is the reading of $\curlywedge.$ It is open whether each row is one axiom or two. The column "In words" has no words for these rows, nor for induction. *Sure, light.*

**F17. Lines 2511–2514: the Idea list.** For $n$ equal to $\mathsf 0$ and $m$ not a natural number, the first bullet gives $\mathsf 0$ and the third gives $\epsilon.$ The third bullet is also not a "way in which $n$ is built". *Sure.*

**F18. Lines 2471–2472: "the usual first-order intuitionistic theory of the natural numbers"** A reader without knowledge of the subject learns neither why HA is a good measure nor what is gained by the comparison. *Fairly sure.*

**F19. Smaller points.**
- **2481:** The part after the colon is no reason for "not a meta-level theory". *Sure.*
- **2482:** "So" draws a conclusion about an extension that has not been introduced. *Sure.*
- **2491:** $\sharp$ is not "formed from equations". *Sure.*
- **2488:** The grouping of $t_1 \cdot t_2 \cdot t_3$ is missing, and "stronger than $+$" has no example. *Sure.*
- **2514 and 2525:** The "or" of the list and the $\sim(\dots \curlywedge \dots)$ of the table are not the same formula. *Sure.*
- **2533–2534:** "Constructor" is given without "of $D_\cdot$", while the next rows say "of $D_+$". *Sure.*
- **2558:** It is not said that $n + \mathsf 0 \equiv n$ is its own translation. *Sure.*
- **2559–2560:** Outside is not said to be that of $D_+,$ and $\mathsf S \not\equiv \epsilon$ has no reason. *Sure.*
- **2561:** A remark in Part I rests on a corollary of Part II that needs the second layer. *Sure that it does, less sure that it is a defect.*
- **2569:** "Formation for $\mathsf N$" is not a label of §0.5.2.3, and the induction hypothesis is not mentioned for $\mathsf S\ t,$ sums and products. *Sure.*
- **2570:** The translation does not "only" add formulas $\mathsf N(y).$ It also adds $\Rightarrow$ or $\curlywedge$ and parentheses. *Sure.*
- **2572:** "The table" is not named, and several tables lie in between. *Sure.*
- **2575:** The rules meant are not listed, and the reordering of assumptions for $\Rightarrow$ introduction and $\curlyvee$ elimination is not mentioned. *Sure, light.*
- **2508–2509:** The arity of $\cdot$ is stated a second time. *Sure, light.*

## Portion 16: P2, beginning to §0.9.4

**F1. "Given" has two incompatible meanings (l. 40–42, 114–116).**
- "An element or a set is ***given*** if it has been introduced …, because a principle provides it" against "Some sets are given, such as $\mathbb N$ … Every other set is formed from sets that we already have."
- By the definition, formed sets are given as well. In l. 114 "given" means the opposite of "formed". Two lines later, "a given set $A$" has the first meaning again. "Take as given" (l. 15, 65, 81, 139) is a third use.
- *Certain.*

**F2. The definition of a function on strings does not say that its values are strings (l. 150–151).**
- "A function on strings with $k$ arguments is a function whose domain is …"
- By this wording, a function from strings to $\lbrace 0,1 \rbrace$ or to sets qualifies. Definition 0.10 relies on this place for what a function mark denotes, and there the value must be a string (§0.2.1.2).
- *Certain.*

**F3. "Argument" changes its meaning within two sentences (l. 150–152).**
- "with $k$ arguments … For $k$ equal to 2, its arguments are ordered pairs."
- A function with two arguments has strings as arguments in the first sentence, and pairs in the second.
- *Certain.*

**F4. The reason that the first layer is enough does not hold as stated (l. 39–47).**
- "So the first layer is enough to say what the conditions are."
- The language contains names for given elements and given sets, and what is given depends on §0.9.1, §0.9.3 and the principles. So which strings are conditions depends on the second layer. One can repair this by treating names as mere signs of two kinds, but the text does not do so.
- *Fairly sure.*

**F5. Unique reading does not hold "for the same reasons" (l. 52–53).**
- "For the same reasons as formulas, conditions can be read in only one way."
- Lemma 0.1 uses that the first mark shows the form, and that a formula beginning with a term has the only form $s \equiv t$. Here four forms begin with a term: $s = t$, $s \in S$, $s \le t$ and $t(s) = u$. The second sign decides between them, and $=$ occurs in two of them. The claim is true if names are single signs, but the reason is a different one.
- *Certain about the reason.*

**F6. The explanation of how Russell's paradox is avoided covers only $\in$ (l. 120–122).**
- "the conditions above cannot say of a variable $v$ that it is not an element of itself"
- The table allows $t(s) = u$ with the same variable for $t$ and $s$, so $\lnot\, v(v) = 1$ is a condition. Principle 6 has just replaced subsets by functions to $\lbrace 0,1 \rbrace$, so this is the same self-reference in the form for functions. Only the first safeguard, that there is no set of everything, protects here. The reader is led to believe that there are two.
- *Certain that the condition is allowed. Fairly sure that the text should mention it.*

**F7. The assumptions are not where the text says they are (l. 15, 65, 139).**
- "takes the following as given, together with the principles of §0.9.3"
- Further assumptions follow in §0.9.2 ("We take as given what the table says") and in §0.9.4 ("We take it as given that strings and sequences correspond … and that there is a function"). The chapter promises to say "exactly what may be used".
- *Certain.*

**F8. "The set of marks" is not one set (l. 98, 114, 137).**
- "the marks of any given extension" form a set, so there is one set for each extension. The next sentence and two later places speak of "the set of marks" without saying whose.
- *Certain. It does no harm for the function in l. 98.*

**F9. "There is always another symbol" is not a statement about a set (l. 97–98).**
- Another than which? In §0.1.1 the sentence concerned what "has been used". For a fixed set one needs: for any finitely many symbols, there is a symbol different from all of them. I had to supply this. Corollary 0.27 depends on it.
- *Certain.*

**F10. The correspondence of strings and sequences is described too loosely (l. 133–141).**
- Only the way from a string to a sequence is described. The identification "a string is its sequence" also needs that every sequence in $A^\ast$ comes from exactly one string.
- "a function that gives the concatenation of any two of them" does not say whether "them" means strings or sequences, or whether there is one function for symbols and another for marks. It also names no domain. A function must have one, and pairs are defined only afterwards (l. 145).
- "what is clear about strings of signs from the way in which they are written" has no definite extent, yet the proof of Theorem 0.26 cites it.
- *Sure.*

**F11. A step is missing in the derivation of separation for conditions (l. 94–96).**
- "Principle 1, applied to the condition …, gives a function $P$"
- Principle 1 requires that, for each $a$, exactly one $b$ fits. This holds because $\varphi$ is either true or false for $a$, so it is exactly here that classical reasoning is used. The text says nothing about it.
- *Certain.*

**F12. Assumptions and consequences are mixed under "We also take as given" (l. 81–110).**
- Items 3, 6 and 7 contain derived statements. In item 3, two different statements have the same number: one for functions $P$, and one for conditions. "Principle 3" in l. 109 and l. 147 means the second, derived one.
- *Certain.*

**F13. "It has 0, the function $\mathit{succ}$ …, and the order $\le$" (l. 29–30).**
- A set has elements. Here "has" stands for an element, a function on the set, and a relation. What kind of thing $\le$ is remains open. It is neither a set nor a function, and it returns only as a sign of conditions.
- Sums and differences, which §0.1.1 also provides, are not mentioned. The reader cannot tell whether they are available here.
- *Sure.*

**F14. The purpose of the three facts about numbers is not stated (l. 30–34).**
- §0.1.1 already allows the order "as known from school". The reader asks why just these facts are listed, and whether they are assumptions, reminders, or all that may be used.
- *Sure.*

**F15. It is not said whether a set can be an element, and "element" is used without a set (l. 28, 40, 66, 119, 145).**
- The text says that a function may be an element of a set, but is silent about sets. Russell's paradox and "a set of all subsets" presuppose an answer.
- "An element or a set is given", "stand for elements" and "of elements $a$ and $b$" do not say elements of what.
- *Certain that it is not said.*

**F16. The table confuses terms with what they stand for (l. 57–62).**
- "$s$ and $t$ are the same": $s$ and $t$ are terms, that is, signs. Two different names can stand for the same thing. §0.2.3.3 was careful here ("denote the same string") and introduced a convention for speaking loosely. There is none for conditions. $S$ is likewise a name in l. 50 and a set in the table.
- *Certain.*

**F17. What a name is remains open (l. 47, 95, 110).**
- No example is given. The reader has to work out that "$1$", "$k$" and "$\mathit{succ}$" are used as names. It is not said whether a name is a single sign, which matters for unique reading.
- *Certain.*

**F18. The colon in l. 65–67 announces something other than what follows.**
- "We take as given what the table says: once the free variables … stand for elements, the condition is true or false."
- The table gives meanings. That every condition is true or false is a separate and strong assumption. It appears again, as if new, in l. 71.
- *Certain.*

**F19. The remark about signs that are not marks is incomplete (l. 64).**
- "The signs of the last two rows, such as $\land$ and $\forall$, are not marks." This suggests that $=$, $\in$ and $\le$ are marks, and they are not.
- §0.2.3.3 reserved $\wedge$, $\to$ and $\forall$ for the formulas of object-level systems. That these signs now have a third home is not mentioned.
- *Certain.*

**F20. The opening sentence does not say which formulas, and is too narrow (l. 9).**
- "to say what formulas mean (§0.10), and to reason about this (§0.11)"
- The introduction insists that the meaning of object-level formulas is a separate question. §0.11 also proves consistency, which concerns provability.
- *Sure.*

**F21. The letters $A$ and $S$ (l. 11, 20, 50, 126, 131, 137, 146, 154).**
- In l. 126, $A$ is used without introduction, although l. 11 promises one. Within §0.9.4, $A$ is in turn any set, the set of symbols, the set of marks, any set again, and the set of symbols again. $S$ is a set in l. 20 and a name in l. 50.
- *Certain.*

**F22. Signs are used a second time without a warning (l. 107, 147).**
- $\times$ was introduced for signatures as a sign of the description, and now forms a set of pairs. $\ast$ is a mark of $\mathbf M$, and now appears in $A^\ast$. L. 10 warns about letters, not about signs.
- *Certain. Low weight.*

**F23. The condition for $A \times B$ is missing (l. 146–147).**
- "(principle 3)" requires a condition. It has to say that the first entry is in $A$, that the second is in $B$, and that there is no third. The last part is easy to overlook. L. 110 gives its condition, and this place does not.
- *Certain.*

**F24. The remark about subsets has no visible use (l. 104–106).**
- "So where we would need a set of all subsets of $A$, we use $\lbrace 0,1 \rbrace^A$."
- I found no later place in this file that says it uses this. The "So" is supported by the sentence after it, not by the one before.
- *Fairly sure. I did not read the appendix.*

**F25. Things are used before they are explained (l. 139, 151, 154).**
- The concatenation function needs pairs, which come in l. 145. "The set of all strings" is used in l. 151 and identified in l. 154.
- *Certain. Low weight.*

**F26. "those of the first" (l. 135–136).**
- Entries belong to sequences, but "the first" refers to a string, which has symbols.
- *Certain. Low weight.*

**F27. The principles speak of sets in different ways (l. 83–107).**
- "given sets" in item 1, "a set" in items 2 and 3, "For all sets" in items 5 and 6, "For every set" in item 7. Since "given" is a defined word, the reader looks for a difference. I found none.
- *Sure.*

**F28. The same clause appears twice (l. 116, 120–121).**
- "no principle gives a set of all sets" occurs word for word in both paragraphs of §0.9.3.2.
- *Certain.*

**F29. Superfluous sentences (l. 19, 28, 70, 152, 155–157).**
- L. 19 answers a question that only §0.9.6 raises.
- L. 28 is covered by principle 6.
- L. 70 (first sentence) can be read from the table.
- L. 151–152 (last sentence) follows from l. 145.
- The last two sentences of l. 155–157 repeat the introduction and §0.2.1.
- *Fairly sure.*

**F30. Pointers that miss or are too coarse (l. 29, 72, 87, 99, 157).**
- "intuitionistic (§0.3)": §0.3 contains the rules, but I did not find the word or the explanation there. They are in the introduction, §0.4.2 and §0.6.1.8.
- §0.1 should be §0.1.1, §0.4 should be §0.4.2, §0.2.6 should be §0.2.6.2, and §0.2.1 should be §0.2.1.2.
- *Sure about §0.3. The others have low weight.*

**F31. "Form" has several senses (l. 29, 35, 97, 115, 147, 155).**
- "form a set" and "is formed by the numbers" mean "are exactly the elements of". "Formed from sets" means "constructed from". Neither is explained.
- *Sure. Low weight.*

**F32. The ways of being given overlap (l. 40–42).**
- "because §0.9.1 or §0.9.3 names it, because a principle provides it": §0.9.3 consists of the principles. "Names" is also a technical word five lines later.
- *Certain. Low weight.*

**F33. "for all numbers $k$" (l. 107–108).**
- "the functions from $\lbrace 1, \dots, k \rbrace$ to $A$, for all numbers $k$" is meant as "for some $k$, whichever it is". The quantifier comes after its use.
- *Sure. Low weight.*

**F34. The empty sequence (l. 128–129).**
- That there is a function with empty domain, that there is only one, and that it is the same for every $A$ are not explained. All follow from the text (principle 1 and l. 26), but this case is unfamiliar to a school reader.
- *Fairly sure. Low weight.*

## Portion 17: P2 §0.9.5 to §0.10

**F1. Lines 352–359 and 280–282: the assignments are missing from the recursion for truth.**
"$H(k, G)$ gives to the formulas with $k + 1$ logical marks what the table says, with the truth of their parts taken from $G$".
E, G and H are described as giving values to *formulas*, not to pairs of a formula and an assignment. For ⋀x φ, the table needs the truth of φ under all ρ[a/x]. This is the only new point compared with terms, and it is left out. Definition 0.12 also fixes one ρ before the recursion starts. *Very sure.*

**F2. Line 329: it is not shown that H is a function.**
"let $H(k, G)$ be the following function in $X$".
Lemma 0.23 requires a function H from ℕ × X to X. The proofs of Lemmas 0.22 and 0.23 justify nearly every such function by comprehension, but here nothing is said. Line 350 ("these conditions") does not cover it either. *Very sure that it is missing. It can be repaired.*

**F3. Lines 343–344: wrong with the text's own meaning of "part".**
"a term and its parts, ordered by length, form such a sequence".
In §0.2.3, the parts of f(t₁, …, t_k) are t₁, …, t_k. For ∗(∗(x, y), z), the sequence would then lack x and y, which the entry ∗(x, y) needs. Parts of parts must be included. *Very sure.*

**F4. Lines 347–348: "In the same way" does not say how.**
"there are a function that gives $\varphi[t/x]$ to $\varphi,$ $t$ and $x,$ and a set of all proofs".
The way above produces a subset, not a function. No condition is described, and nothing says what the function and the set are needed for. *Sure.*

**F5. Lines 363–370: "fixed" and "left open" contradict each other.**
"an ***intended interpretation***, which is fixed in three steps" and "Which symbols these are is left open".
There is one intended interpretation for each choice of symbols, not one for each theory. Why this is harmless is said only in line 593, and there is no pointer to it. *Sure.*

**F6. Lines 328 and 378: the mark ε is used for the empty string.**
"the function in $X$ all of whose values are $\epsilon$".
The interpretation here is arbitrary, so ε may denote any string. "The empty string" is meant. In line 378 the interpretation is the intended one, so the harm is smaller. *Sure.*

**F7. Lines 225–226: this does not agree with §0.9.1.**
"the natural numbers are given by recursion".
Lines 29–34 take the numbers of §0.1 as given, with 0, *succ*, ≤ and several laws. Recursion is a separate principle about them. *Fairly sure.*

**F8. Line 221: "a light version" is only a picture.**
"The second layer is a light version of the elementary theory of the category of sets".
The following bullets name a different basic notion (membership) and a different main principle (comprehension). That is a relative of ETCS, not a lighter version. "Category" is not explained. *Sure that it is unclear.*

**F9. Lines 301–311: the pair most easily confused is missing, and the count is wrong.**
"**Two kinds of truth.**"
The text has "true under ρ", where ρ is an *assignment*, and "true under v", where v is a *truth assignment*. The paragraph contrasts only "in an interpretation" with "under a truth assignment". It then adds a third use, which separates the first sentence from the bullets that explain it. *Sure.*

**F10. Lines 252–260: it is not said what kind of object an interpretation or an assignment is.**
"says what each mark of its vocabulary denotes" and "gives a string $\rho(x)$ to each variable".
Theorem 0.26 counts interpretations ("exactly one"), so it must be clear when two are the same. That assignments are functions comes only in line 336. It is also not said that ε, ∗ and Sym may denote something other than §0.2.1.2 states. The reader must infer this from line 307. *Fairly sure.*

**F11. Lines 194–198: the title and purpose of Lemma 0.23 are not explained.**
"recursion with the number of the step".
"The step" has no antecedent. No sentence says that, unlike in principle 2, the rule may also use k, or that §0.10.4 needs this. *Sure.*

**F12. Lines 190–192: the instruction is inexact and stops half-way.**
"we use the function $P$ that principles 1 and 3 of §0.9.3.1 give for it".
Principle 1 alone gives P, and principle 3 only shows the condition to use. It is not said what then has to be proved: φ for 0, and φ for k + 1 from φ for k. *Sure.*

**F13. Lines 313–317: the purpose of §0.10.4 is not stated, and k has no antecedent.**
"The number $k$ is often the length of a string".
The section shows that Definitions 0.11 and 0.12 really define something, but never says so. No k has been introduced, and "often" is vague. By the introduction, "a string" by itself consists of symbols, while the next use is the length of a term. *Sure.*

**F14. Lines 322–323: a general claim is shown in one case.**
"A definition by recursion may use the values for all smaller numbers. We show this for the values of terms."
The construction given is special to terms. §0.11 then relies on "as for the values of terms". *Fairly sure.*

**F15. Lines 224–229: there are two descriptions of subsets in ETCS.**
"subsets correspond to functions into a two-element set" and "subsets are described by one-to-one functions".
The first is listed as shared and the second as a difference, and both are about ETCS. How they fit together is not said. *Sure.*

**F16. Lines 230–232: unexplained terms and a wide pointer.**
"only particular functions".
Which functions is learned only in §0.A.6.3, but the pointer is to all of §0.A.6. "The axiom of choice" is not explained. *Sure.*

**F17. Lines 281–282: a change of measure without a reason, and an incomplete sentence.**
"by recursion on the number of logical marks" and "Again, Lemma 0.1 is used:".
Terms used the length, and it is not said why formulas do not. What the lemma is used for is also not said. *Sure. Minor.*

**F18. Line 288: the table cell does not fit its column.**
"($\sharp$ is never true)".
The column asks for a condition, but the cell contains a remark. *Sure. Minor.*

**F19. Lines 341–343: the reason is incomplete.**
"because the vocabulary of an extension has only finitely many constants and function marks".
One also needs the function that gives the variables, the concatenation function, and the set of finite sequences. *Fairly sure.*

**F20. Lines 366–367 and 380–382: a missing link, and use before proof.**
"By Theorem 0.26, the axioms and defining stipulations of $T$ are true in it".
The theorem speaks of its own interpretation. That this is the intended one is not said, and the sentence about cond is only an unexplained hint. The result also rests on two results that come later. *Fairly sure.*

**F21. Lines 371–373: uniqueness is stated mark by mark.**
"There is exactly one such class for each of these class marks".
The stipulations of one mark mention others, so existence and uniqueness hold for all of them together. *Fairly sure.*

**F22. Lines 376–378: a claim without a reason.**
"takes the strings that represent $k$ and $l$ … to the string that represents $k + l$".
This needs an induction on l, which the text neither gives nor mentions. "If one of its arguments" should be "if at least one". *Sure. Minor.*

**F23. Lines 384–385: a claim without content, then a repetition.**
"The interpretation explains why we choose the axioms that we do".
How it explains this is not said. That the axioms are true in it does not explain why these true formulas were chosen. The rest repeats §0.2.3.3. *Fairly sure.*

**F24. Lines 262–263: superfluous.**
"The letter $\rho$ … belongs to this description".
This follows from §0.1.3, and it is not said of val or ρ[a/x]. *Sure. Minor.*

**F25. Line 340: wrong kind of string.**
"whose last entry is the given string".
A string of *marks* is meant, and none has been given. *Sure. Minor.*

**F26. Lines 164–168: the contrast is only half made.**
The paragraph starts with recursion and induction, but then speaks only of induction. That recursion on ℕ is a principle of its own is not recalled. *Sure. Minor.*

**F27. Lines 178–180 and 203–205: small gaps in the proofs.**
In Lemma 0.22, it is not said that A contains k + 1, which comprehension needs at that point, nor that A and 0 serve as X and E. In Lemma 0.23, "they are long" is doubtful, since the first condition takes about two lines. *Fairly sure. Minor.*

**F28. Lines 234–238: inexact references.**
"The two accounts are:".
Only Leinster's paper was called an account, and three publications follow. "The author" means Lawvere. *Sure. Minor.*

**F29. Lines 298–299: asserted, not shown.**
"This does not make all these formulas theorems".
That some φ ⋎ ∼φ is not a theorem is shown nowhere. The word "intuitionistic" only makes it plausible. *Fairly sure. Minor.*

**F30. Line 346: a step is left out.**
"in the same way".
A construction sequence for formulas also needs the set of terms, for s ≡ t and P(t). *Sure. Minor.*

**F31. Lines 161–162 and 246–248: lists of contents.**
They only repeat headings that follow. *Sure of the fact. Whether it matters is a question of style.*

**F32. Line 336: the set of variables is not justified.**
It follows from principles 3 and 4, but this is not said. *Sure. Minor.*

**F33. Lines 215–216: existence is not justified.**
"the function that takes each $k$ to $(k, F'(k))$".
Function comprehension is cited for every other function in this proof, but not here. *Sure. Minor.*

**What I checked and found in order.** The arguments of Lemmas 0.22 and 0.23 are correct apart from the small gaps named. Lemma 0.22 does not secretly use induction. The construction in lines 328–331 works once F2 is repaired.

## Portion 18: P2 §0.11

I found no false theorem. The first eight findings are places where a definition does not fit, a reason is missing, or a reading fails.

**F1. Line 444:** "they lead from true formulas only to true formulas."
- This does not describe the rules. They lead from entries $\Gamma \vdash \varphi$ to entries, not from formulas to formulas.
- Assumption leads from nothing to $\varphi \vdash \varphi,$ where $\varphi$ may be false. $\Rightarrow$ introduction may start from a false $\psi.$ "True" is also left without an assignment or an interpretation. Only the lemma says what is meant.
- *Very sure.*

**F2. Lines 410–411:** "The value of a term and the truth of a formula depend only on what the assignment gives to their free variables."
- This is a separate fact, with its own two inductions, hidden inside the proof of Lemma 0.24 and without a number.
- Later proofs need it at lines 462–463, 468–470, 502 and 505, and never cite it. It should be a part of the lemma, or a lemma of its own.
- *Very sure.*

**F3. Lines 486–487 and 529–530:** "for each of them, exactly one class or function makes them true"; "There is only one such class for each $P_i$".
- The class marks of one definition, and the function marks of one structural recursion, depend on each other. The condition is satisfied by all the classes together, so "one such class" for a single $P_i$ is not defined.
- What is proved is that there is exactly one choice for all of them together. The remark at 589–591 repeats the wording.
- *Sure.*

**F4. Lines 510–513:** "So what the earlier marks denote exists and is determined, and the earlier stipulations are true."
- The step from the smaller theory to the larger one is not explained. An interpretation of the larger theory must be restricted to the earlier marks, and the truth of an earlier formula must not depend on the new marks. Neither is said.
- §0.9.2 lets conditions quantify only over given sets. It is not said over which set of extensions or interpretations this induction runs.
- *Sure of the first part. The second part is a minor point.*

**F5. Lines 526–529 and 582–585:** "by recursion on the length of $a,$ as for the values of terms in §0.10.4".
- Existence of the classes and functions is the core of the theorem, and rests on an analogy. The set $X,$ the start $E$ and the step $H$ are not named.
- Length 0 is never mentioned: only "from length at most $k$ to $k + 1$" is described.
- The letter $k$ is a length here, but the number of arguments in $c\ a_1 \cdots a_k$ a few lines before.
- *Very sure of the letter and of length 0. Sure of the rest.*

**F6. Lines 471–473:** "both $\varphi[s/x]$ and $\varphi[t/x]$ are true under $\rho$ if and only if $\varphi$ is true under $\rho[a/x]$".
- This can be read as "the two together are true exactly if …", and then Substitutivity does not follow. "Each of the two is true … if and only if" is needed.
- The conclusion, that $\varphi[t/x]$ is true, is missing.
- *Very sure.*

**F7. Conclusions are missing.**
- Lines 420 and 423–424: the equivalence is not drawn.
- Lines 432 and 440: "so $\varphi$ is true under $\rho'$" is missing. At 440, "for every $b$" has been lost too.
- Line 463: "so $\bigwedge x\ \varphi$ is true under $\rho$" is missing.
- Lines 466–467: the premise and the result for $\bigvee x\ \varphi$ are missing.
- Line 586: the proof ends with one kind of definition, and never says that the interpretation of the theorem exists and is unique.
- *Very sure. Each is easy to supply, but there are many.*

**F8. Lines 593–595:** "Which formulas are true does not depend on the choice of the symbols"; "Another choice only exchanges some symbols for others in all strings."
- For truth under a given assignment the claim is false: $\mathsf v_0 \equiv \mathsf 0$ depends on the choice. Truth *in the interpretation* must be meant.
- The reason is a picture. The exchange must be one-to-one on all symbols, and it must be shown to respect all functions and classes. No proof is given, and the text does not say that it is omitted.
- *Very sure.*

**F9. Lines 460–473:** the letters $\varphi, \chi, s, t, x$ silently change from the lemma's letters to those of the rule table.
- In the lemma, $\varphi$ is the formula of the conclusion. In "$\bigwedge$ introduction … So $\varphi$ is true", it is the formula of the premise. The reader has to keep the table of §0.3.1.1 open.
- *Sure.*

**F10. Lines 534–537:** the definition of "applies" and the plan.
- A stipulation applies *for a choice* of $z, x$ or of $x_1, \dots, x_k.$ The definition does not mention the choice, but "applies in exactly one way" (567) needs it.
- "Form" means the shape of arguments at line 534, and the kind of definition at line 535.
- "Exactly one such function" (536) has nothing that "such" refers to.
- *Sure.*

**F11. Lines 556–558:** "for all the functions that the new function marks denote together. Either $a$ belongs to the class of $P_i$ or it does not."
- "Together" stands with the wrong verb. The index $i$ is not introduced.
- The announced distinction is not the one that follows: the three cases start with $\delta_i,$ and the first two overlap. The second sentence can be deleted.
- *Sure.*

**F12. Lines 507–508 and 580–581:** existence of the functions.
- For $\mathsf{cond},$ only the values are given. That there is a function with these values is never said.
- For explicit definitions, "exactly one function … by function comprehension" claims too much: the principle gives existence, and uniqueness comes from §0.9.1. The formal condition that the principle needs is not mentioned, although Lemma 0.23 does mention it in the same situation.
- *Sure.*

**F13. Line 485:** "It remains to show that…"
- This is the first sentence of the proof, and nothing has been shown. The reader has to find out that the first two conditions of the theorem already fix $\epsilon, \ast, \mathsf{Sym}$ and the constants.
- "The other function marks except $\ast$" and the double "them" make the sentence harder.
- *Sure.*

**F14. Lines 494–496:** "whatever these marks denote".
- The marks meant were named a paragraph earlier, and quantifiers have been discussed since.
- The reason for S1 to S4 is incomplete: they hold whatever these marks denote because they do not contain them.
- *Sure.*

**F15. Lines 419 and 421:** "$\varphi$ is $s \equiv t'$ or $P(s).$ This follows from part 1."
- Grammatically, "this" is that $\varphi$ has this form. The claim of part 2 for such $\varphi$ is meant.
- *Sure, low weight.*

**F16. Lines 416–427:** the case distinction.
- "We distinguish the forms of $\varphi$", but the fourth case, "$x$ is not free in $\varphi$", is not a form, and overlaps the others.
- "There remains the case that $\varphi$ is $\bigwedge y\ \psi$" leaves out $\bigvee.$ The instruction for $\bigvee$ comes before the text that it changes, and does not say that $\bigwedge$ must be replaced too.
- *Sure.*

**F17. Lines 397–399:** "it speaks of every instance of their schemas".
- This is superfluous, because the axioms and stipulations are defined as all closures of instances (§0.4.3, §0.5.1).
- It is also inexact: the axioms are the closures, not the instances.
- *Sure.*

**F18. Lines 588–591:** the first remark repeats Theorem 0.26, and what §0.5.1 and §0.10.5 have already said.
- *Sure that it repeats. Its deletion is a matter of judgement.*

**F19. Lines 539–540, 543–544 and 572–573:** the assignment for the terms $e, e_0, e_1, e_c.$
- That the other arguments are given to $\vec y$ is said only for recursion on strings. The value of $e$ in form (a) and of $e_c$ in form (c) needs it too.
- *Sure, low weight.*

**F20. Lines 446, 477, 601–602 and 604:** is $\mathbf M$ one of its own extensions?
- Definition 0.4 says yes. "$\mathbf M,$ nor of any extension" and "possibly $\mathbf M$ itself" suggest no. Lemma 0.25 and Theorem 0.26 say nothing.
- *Sure, low weight.*

**F21. Lines 609–612:** the last remark.
- "It can also be stated" refers to the corollary, which is about all extensions. "Its own consistency" is about one.
- Gödel's theorem is used without being stated, and the pointer §0.A.9 leads only to the source. A reader who does not know the subject cannot see why it applies.
- *Sure.*

**F22. Lines 532–533:** "whether $\delta$ or $\delta_i$ is true".
- This can be read as "whether one of them is true". They belong to different forms.
- "Given parameters" means strings for the parameters, which are variables.
- *Sure, low weight.*

**F23. Line 604:** "Choose a different symbol for each of its constants".
- Different from what? Meant is: different symbols for different constants.
- *Sure, low weight.*

**F24. Lines 392–399:** the introduction.
- "Theorems" means the statements of this section at line 392, and theorems of a theory at line 397.
- The first two sentences and the first bullet repeat §0.3.3. The second bullet is a notation, and does not belong under them.
- *Sure, low weight.*

**F25. Lines 403–405:** the lemma does not say of which theory the interpretation is, nor from which language $s,$ $t$ and $\varphi$ are taken.
- *Sure, low weight.*

**F26. Line 453:** "each rule of §0.3".
- §0.3.2 contains derived rules, which are not meant and not checked. The pointer should be to §0.3.1.
- *Sure, low weight.*

**F27. Lines 387, 475 and 477:** "Interpretation" names the subsection and the theorem.
- It does not tell them apart from §0.10, and does not say what the theorem states, which is that exactly one interpretation exists.
- *Fairly sure, low weight.*

**F28. Lines 487–488:** the convention for $c$ is already in §0.2.3.3.
- *Fairly sure, low weight.*

**F29. Lines 414 and 455:** "Part 1 follows from the table for terms"; "this is clear".
- The first also needs the definition of $s[t/x].$ The second gives no reason, where half a sentence would do.
- *Sure, low weight.*

**F30. Line 586:** "by the induction above".
- Four inductions stand above in this proof. The two at lines 542 and 556 are meant.
- *Sure, low weight.*

## Portion 19: Appendix 0.A

### Errors and gaps in the argument

**F1. Line 90: "Such an extension proves the theorems of Heyting arithmetic, translated as in §0.8.3 (Theorem 0.21)."** Theorem 0.21 is stated only for formulas without free variables, and the remark after it shows that it fails for others. The use made of it here concerns primitive recursive arithmetic, "whose formulas have no quantifiers", so its general statements have free variables. The step through closures is missing. *Very sure.*

**F2. Line 90: "So the first layer does not prove the consistency of the extension either."** The preceding sentence says "if the thesis is right", and the thesis "has been disputed". The conclusion drops the condition and is stated as a fact. *Very sure.*

**F3. Lines 63–64: "Checking a proof would need numbers, finite sets and functions, and not only the comparison of signs."** Lines 29–34 say that checking proofs already needs counting, lists and step-by-step instructions, and §0.2.3.2 counts parentheses. So numbers are no extra cost, and "only the comparison of signs" is false of the present design. "The bottom would be heavier" is also only a picture. *Very sure.*

**F4. Line 34: "new symbols when they are needed."** The tasks named (writing formulas, checking proofs, extending M) need new *marks*. "Symbol" is the defined word for the signs of the strings that the theories speak about. §0.1.1 says "marks or symbols". *Very sure.*

**F5. Lines 87–88: "It proves fewer facts about numbers than Heyting arithmetic (§0.8.1)."** Step 3 needs that everything proved there is also provable in Heyting arithmetic. "Fewer" does not say that. The claim has no source, and §0.8.1 does not mention the comparison. "It" also has several candidates. *Very sure.*

**F6. Lines 88–89: "This is a thesis about an informal notion, and not a theorem."** By position, "this" is the comparison with Heyting arithmetic. Tait's claim, two sentences back, is meant. The reader may take the wrong statement for the disputed one. *Very sure.*

**F7. Line 98: "subsets, by functions into {0,1} (separation, principle 3 …)", against lines 108–109: "subsets and unions can be described by their elements (principles 3 and 5 …)".** Subsets are described by functions in one place and by elements in the other, each time to justify a choice, and with the same principle cited. *Very sure that this confuses; fairly sure that it can be reconciled.*

**F8. Lines 94–96: "The main principles of the second layer are about functions … So we take functions as given."** The principles are the author's choice and are about functions because functions were taken as given. The reason is circular. The only real reason is in l. 102–103. *Sure.*

**F9. Lines 189–190: "lets function comprehension turn each condition into a function into {0,1}, and so into a subset."** The subset comes from separation, which is not named. "Each condition" is too wide, since principle 3 allows no free variable other than v. "And so into a subset" can be read as a function into a subset. *Very sure.*

**F10. Lines 188–189: "With classical reasoning, each condition is true or false."** §0.9.2 takes it as given that conditions are true or false, and says that classical reasoning may *use* this. Here the order is reversed. *Fairly sure.*

**F11. Line 48: "Why strings are not functions", and line 51: "We do not do this."** §0.9.4 says "From here on, a string is its sequence", which is a function. The limit to the first layer comes only at l. 67. The title also says "strings", which by the introduction means strings of symbols, while the section is about strings of signs. *Very sure.*

**F12. Line 39: "do not presuppose sets or functions", also lines 48–70 and 94.** §0.2.1.2 calls a function "a description that says, for given strings, … which string results", and Part I uses functions in this sense. A definition by recursion is much like such a description. The appendix means functions *as objects*, but never says so. *Sure.*

**F13. Lines 82–83: "does not prove its own consistency", and line 90: "by coding (§0.6.2.5)".** The extension speaks about strings, so its consistency is a statement in it only after coding. This is needed in step 1 and appears only in step 3. §0.6.2.5 codes as strings, whereas primitive recursive arithmetic and Heyting arithmetic need coding as numbers. Also, "defined" leaves open whether + and · must be defined as in the chapter. *Sure.*

**F14. Lines 133–134: "Take particular functions as given, instead of function comprehension, and prove each instance of function comprehension."** This is offered as a way to avoid informal conditions. But the instances still need a formal language of conditions, as l. 169 shows ("By recursion on how a condition is built"). How it avoids the problems without the first way is not said. *Fairly sure.*

**F15. Lines 156–159: "The conditions with ∨, → and ∃ can be expressed by the others. For example, … the test for membership …"** The example does not illustrate the sentence before it, but the one before that. "The others" has two candidates. That the claim relies on classical reasoning is not said. *Very sure.*

**F16. Line 160: "the functions 'and' and 'not' on {0,1}".** "And" has two arguments, so its domain is the set of pairs, not {0,1}. *Very sure.*

**F17. Lines 182–183: "This is shorter than taking induction as given and proving recursion, and recursion is what definitions use."** "This" refers by position to the sentence about §0.1.2, but by meaning to the one before. "Shorter" is not supported. The second half is no clear reason, and "definitions" may mean those of §0.5 or of §0.10. *Very sure of the reference; fairly sure of the rest.*

**F18. Lines 55–59: "A further layer … would not help".** The second option ("particular functions taken as given") is not circular, only costlier, so it does not show what the bullet claims. For the first option, what is wrong with "informal" is explained only in §0.A.6.1, without a pointer. "Underneath" and the reach of "finite" are unclear. *Sure.*

**F19. Lines 76–78: "To define this for all formulas at once, we use infinite totalities".** "At once" points to a contrast that is not explained, and "totality" is not introduced. "Its subsets, which the class marks denote (§0.2.1)" sounds as if every subset were denoted. §0.2.1 calls classes properties; §0.9.4 calls them subsets. That totalities are used does not show that they are needed. *Sure.*

### Undefined or incomplete statements

**F20. Lines 169–172: "a function from the product of these sets", "∀v ∈ S by currying followed by all(S)".** "Product" is not defined, and §0.9.4 has only A × B. One, three or no free variables are not treated. Reordering variables, and bringing two conditions to the same variables, are left out. *Sure.*

**F21. Lines 150–152: "identities and composition; constant functions; pairing, and the entries of pairs".** None is explained, and no domains are given. "Pairing" has two readings: of elements, or of functions. Only a reader who knows the subject can use the list. *Very sure.*

**F22. Lines 130–131: "Separation in ZF … [is a schema] in the same sense".** This is not explained, and it collides with the chapter's own separation, which is a single principle about functions P. *Sure.*

**F23. Line 14: "is described in some language, and about some objects".** The grammar fails. Whose language and which objects are meant is open, and "these" in the next sentence inherits this. *Very sure.*

**F24. Line 39: "do not presuppose sets or functions either".** Nothing before it was said not to presuppose sets or functions. The two bullets never draw the conclusion. *Very sure.*

**F25. Line 37: "This view goes back to Hilbert (§0.A.9)."** No view was named, and there are several candidates. §0.A.9 gives a title, but not what Hilbert held. *Very sure.*

**F26. Lines 61–62: "before the first formula with dots could be written".** §0.2.5 says that a notation with dots stands for a string of signs once the numbers are chosen, and that formulas contain no letter such as k. "Notation with dots" is meant. *Sure; low weight.*

**F27. Lines 17–18: "build copies of its formulas from sets, for example by coding them as numbers".** The reader must know that numbers are sets in ZF. "Coding" is used differently from §0.6.2.5. *Sure.*

**F28. Lines 122–123, Berry's paradox.** The contradiction is not spelled out. The phrase names one number, but is meant to show a problem with conditions in function comprehension. The reader must build the condition. *Sure.*

**F29. Lines 162–163: "its value is 1 only for the function with constant value 1".** "Only" does not say that the value is 1 there. Line 158 correctly says "exactly". *Sure.*

**F30. Lines 147–148: "the following list of functions may not be complete", against line 167: "Each instance … would be proved in two steps", and line 135: "a few kinds of functions only".** The claim is firm although its basis is said to be uncertain. The list has at least nine kinds, some for each set. *Sure.*

**F31. Line 35: "Every description of a theory needs signs anyway, as ZF shows".** One example does not show a claim about all descriptions. *Sure; low weight.*

**F32. Lines 27–29: "Writing formulas … refer only to how formulas are written."** This is almost empty for the first activity. The following sentence with "Even" is a case of the same statement. *Sure; low weight.*

**F33. Line 64: "its associativity".** The chapter never uses this word; it speaks of "the grouping of concatenations". *Very sure; low weight.*

**F34. Lines 3–4: "the choices made in each: the first layer in §0.1, the second in §0.9."** After the colon one expects the choices, not places. *Sure; low weight.*

**F35. Line 138: "as a theory like M".** The respect in which it is like M is not said. M is intuitionistic and about strings; the second layer is classical and about sets. *Fairly sure.*

**F36. Lines 106–108.** These repeat §0.9.6, l. 227–229. "Inverse images" is not explained. "Sets have elements" is not a difference from ETCS. *Sure.*

### Superfluous or minor

**F37. Lines 142–143: "their formalization is not circular".** No circle is raised here. The point is already in §0.9.2 and l. 68–70, and it stands after the third way although it concerns the first. *Sure.*

**F38. Lines 14–19.** Claim and example repeat the introduction, l. 66–70. New are only the reason in l. 14–15 and the remark about copies. *Sure.*

**F39. Line 67: "principle 7 of §0.9.3".** Elsewhere the pointer is §0.9.3.1. Finite sequences are introduced in §0.9.4, not in principle 7. *Very sure; low weight.*

**F40. Lines 43–44: "the next variable x_j".** The index j and its first value 2 are not given. "Next" could mean next in the list v₀, v₁, …. *Sure; low weight.*

**F41. Lines 102–103: "put a construction between the principles and what they are about".** This is a picture. The reader must work out that the principles would then speak of sets of pairs. *Fairly sure.*

**F42. Line 16: "The formulas of … (ZF) are written signs".** By the text's own definition, formulas are strings of signs. *Sure; low weight.*

**F43. Line 74: "two purposes".** The introduction (l. 136–141) names a further result of the second layer, that the meaning of the marks is determined. *Fairly sure.*

**F44. Line 164: "the(S) is defined for the functions … that have the value 1 for exactly one element".** How the set of these functions is obtained in the second way is not said. *Fairly sure.*

**F45. Lines 129–140.** Only the second way has labelled advantages and disadvantages. The reason for choosing the first has to be inferred from "it is longer". *Sure.*

**F46. Lines 180–181: "As in Leinster's account of ETCS".** It is unclear whether this also covers proving induction. §0.9.6 confirms only recursion. *Fairly sure.*

**F47. Lines 194–204.** The entries are not matched to the sections. "PRA" is not explained. ZF and Berry's paradox have no source. *Sure; low weight.*

**F48. Line 70: "both views are available, each where it is natural".** The views and the places are not named. *Sure; low weight.*

**F49. Lines 41–42: "it produces what the notation stands for".** An instruction produces nothing; carrying it out does. *Sure; low weight.*

**F50. Lines 25–26: "theories of strings, so it is natural …".** The strings of the theories are strings of symbols, while the description uses strings of marks. "Natural" is not a reason. *Fairly sure.*

**F51. Lines 4–5: "all other numbers to that chapter".** Taken literally, this includes "Axiom 9", "Theorem XI" and the numbers of the lists in the appendix. *Sure; very low weight.*

### Overall

- **Weakest places:** §0.A.4 steps 1–3 (F1, F2, F5, F6, F13), the third reason in §0.A.3 (F3), and §0.A.5 (F7, F8).
- **Least self-contained:** §0.A.6.3 is the part that a reader without knowledge of the subject can follow least (F14–F16, F20, F21).
- **Most easily shortened:** §0.A.1, §0.A.5, §0.A.7 and §0.A.8, which largely repeat the introduction, §0.9.2, §0.9.5 and §0.9.6.
