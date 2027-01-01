// Checks the formulas of a chapter against the rendering rules of
// docs/archive/design.md, section 5, and prints the page's GitHub formula cost. The cost is for
// information only: GitHub's own file view stops rendering formulas at 2000, the book does not.
//
// Also checks some rules of docs/archive/review-checklist.md:
// - references to sections, theorems, lemmas and corollaries lead somewhere;
// - a term in bold italics is defined only once in the pages of a chapter;
// - before its definition, a term occurs only in an introduction, in italics and with a pointer to
//   its definition in the same sentence (style-rules-type-first.md, section 2). This needs a SUMMARY.md
//   beside the file that lists it; otherwise, the program says that it was not checked. Words in
//   ordinaryWords below are not checked. The option --words prints their early occurrences, to be judged by reading;
// - in a proof with numbered steps, a cited step exists and comes earlier, a case distinction cites
//   the last step of each case, and a chain cites no numbered step (style-rules-type-first.md, section 6);
// - in a proof with blocks, each block is ended once, by the step directly after it, and no step cites anything
//   from a block that has ended (style-rules-type-first.md, section 6.1);
// - in such a proof, the scope of each letter that is introduced before step 1, as in "Let $X$ be anything", is ended by
//   $\bigwedge$ introduction, and $\bigvee$ introduction with such a letter cites its introduction;
// - a section with parts opens with a list of them, by their full headings;
// - the label of a stipulation is not written in parentheses.
//
// Run from the project root:
//   npm install --no-save --prefix tools @mathjax/src@4.1.3 commonmark@0.31.2
//   node tools/check.mjs docs/<chapter>.md

import fs from "fs";
import * as cm from "commonmark";
import { mathjax } from "@mathjax/src/mjs/mathjax.js";
import { TeX } from "@mathjax/src/mjs/input/tex.js";
import { liteAdaptor } from "@mathjax/src/mjs/adaptors/liteAdaptor.js";
import { RegisterHTMLHandler } from "@mathjax/src/mjs/handlers/html.js";
import { STATE } from "@mathjax/src/mjs/core/MathItem.js";
import "@mathjax/src/mjs/input/tex/base/BaseConfiguration.js";
import "@mathjax/src/mjs/input/tex/ams/AmsConfiguration.js";
RegisterHTMLHandler(liteAdaptor());
const d = mathjax.document("", {
  InputJax: new TeX({
    packages: ["base", "ams"],
    formatError: (j, e) => {
      throw e;
    },
  }),
});
const t = (s) => {
  try {
    d.convert(s, { display: true, end: STATE.CONVERT });
    return "ok";
  } catch (e) {
    return "ERR " + e.message;
  }
};
const src = fs.readFileSync(process.argv[2], "utf8");
let bad = 0,
  n = 0,
  cost = 0;
const say = (i, m) => {
  bad++;
  console.log(i + ": " + m);
};
const html = new cm.HtmlRenderer()
  .render(new cm.Parser().parse(src))
  .replace(/<pre>[^]*?<\/pre>/g, "")
  .replace(/<\/?(p|li|ul|ol)>/g, "")
  .replace(/&lt;/g, "<")
  .replace(/&gt;/g, ">")
  .replace(/&quot;/g, '"')
  .replace(/&amp;/g, "&");
for (const m of html.matchAll(/<em>((?!<\/em>)[^])*?\$((?!<\/em>)[^])*<\/em>/g))
  say("em", "math in emphasis " + m[0].slice(0, 90));
const norm = (s) =>
    s
      .split("\n")
      .map((x) => x.trim())
      .join("\n"),
  H = norm(html);
const chk = (i, x) => {
  n++;
  cost += x.split("{").length;
  const r = t(x);
  if (r != "ok") say(i, r + " " + x);
  if (/\\[^A-Za-z\s]/.test(x)) say(i, "escape " + x);
  if (/[^A-Za-z0-9]_/.test(x)) say(i, "risky _ " + x);
  if (!H.includes(norm(x))) say(i, "altered by markdown " + x);
};
let code = false,
  disp = null;
src.split("\n").forEach((l, k) => {
  const i = k + 1;
  if (/^```/.test(l)) {
    code = !code;
    return;
  }
  if (code) return;
  if (/^\s+\$\$$/.test(l)) say(i, "multi-line display in list");
  if (l.trim() == "$$") {
    if (disp === null) disp = [];
    else {
      chk(i, disp.join("\n"));
      disp = null;
    }
    return;
  }
  if (disp) {
    disp.push(l);
    return;
  }
  const m = l.match(/^(\s*)\$\$(.*)\$\$$/);
  if (m) {
    if (m[1] && /\\begin/.test(l)) say(i, "begin in list");
    chk(i, m[2]);
    return;
  }
  if (l.includes("$$")) {
    say(i, "bad display " + l);
    return;
  }
  const p = l.split("$");
  if (p.length % 2 == 0) {
    say(i, "odd $ " + l);
    return;
  }
  for (let j = 1; j < p.length; j += 2) {
    chk(i, p[j]);
    const a = p[j - 1],
      b = p[j + 1];
    if (a && !/(\s|\(|\*\*)$/.test(a)) say(i, "opening after " + a.slice(-3));
    if (/^([A-Za-z0-9]|\*(?!\*)|[.,;](\s|$))/.test(b))
      say(i, "closing before " + b.slice(0, 3));
  }
});

const lineOf = (k) => src.slice(0, k).split("\n").length;
const dir = process.argv[2].replace(/[^/]*$/, "") || "./";
const all = fs
  .readdirSync(dir)
  .filter((f) => /^\d.*\.md$/.test(f))
  .map((f) => fs.readFileSync(dir + f, "utf8"))
  .join("\n");
const sections = new Set([...all.matchAll(/^#+ (\d+(?:\.(?:\d+|[A-Z]))+)/gm)].map((m) => m[1]));
for (const m of src.matchAll(/§(\d+(?:\.(?:\d+|[A-Z]))+)/g))
  if (!sections.has(m[1])) say(lineOf(m.index), "no section " + m[0]);
const results = new Set(
  [...all.matchAll(/\*\*(?:Theorem|Lemma|Corollary|Proposition) (\d+\.\d+)/g)].map((m) => m[1]),
);
for (const m of src.matchAll(/(?:Theorems?|Lemmas?|Corollary|Proposition)\s(\d+\.\d+)/g))
  if (!results.has(m[1])) say(lineOf(m.index), "no result " + m[0]);
const kinds = new Map(
  [...all.matchAll(/\*\*(Theorem|Lemma|Corollary|Proposition) (\d+\.\d+)/g)].map((m) => [m[2], m[1]]),
);
for (const m of src.matchAll(/(Theorem|Lemma|Corollary|Proposition)s?\s(\d+\.\d+)/g))
  if (kinds.has(m[2]) && kinds.get(m[2]) != m[1])
    say(lineOf(m.index), `${m[2]} is a ${kinds.get(m[2])}, not a ${m[1]}`);
if (/^\*\*(?:Remarks|Examples)\.\*\*/m.test(src)) say("label", "one label for several remarks or examples");
for (const m of src.matchAll(
  /\((?:Constant|Difference|Formation|Exhaustion|Explicit|Outside|Empty|Symbol|Constructor)\)/g,
))
  say(lineOf(m.index), "label in parentheses " + m[0]);

// The numbered steps of the proofs. A step is known by its full number, such as 2.5.1.
const checkSteps = (steps) => {
  const at = new Map(steps.map((s, k) => [s.num, k]));
  const parent = (num) => num.replace(/\.?\d+$/, "");
  steps.forEach(({ num, text, line }, k) => {
    const plain = text
      .replace(/\$[^$]*\$/g, "")
      .replace(/(?:Theorem|Lemma|Definition|Corollary)s? \d+\.\d+|§\d+(?:\.\d+)*|parts? \d+(?:(?:,| and| to|, and) \d+)*/g, "");
    const chain = plain.includes("], so ");
    for (const [bracket] of plain.matchAll(/\[[^\]]*\]/g)) {
      for (const [cited] of bracket.matchAll(/\b\d+(?:\.\d+)*\b/g))
        if (!at.has(cited)) say(line, `step ${num} cites step ${cited}, which does not exist`);
        else if (at.get(cited) >= k) say(line, `step ${num} cites the later step ${cited}`);
      const numbered = bracket.replace(/(?:suppositions?(?: of)?(?: step)?|the case|the choice in) \d+(?:\.\d+)*/g, "");
      if (chain && /\b\d+(?:\.\d+)*\b/.test(numbered))
        say(line, `the chain in step ${num} cites a numbered step ${bracket}`);
    }
  });
};
// The rules of proofs (style-rules-type-first.md, section 6): every step has a justification; every supposition,
// case, choice and announcement is ended by its rule; no step cites a step that depends on something that is
// no longer in force.
const checkForce = (steps, say) => {
  const parent = (num) => num.replace(/\.?\d+$/, "");
  const at = new Map(steps.map((s) => [s.num, s]));
  const clean = (t) => t.replace(/\$[^$]*\$/g, "$");
  const numbers = (t) => t.match(/\b\d+(?:\.\d+)*\b/g) ?? [];
  const force = new Map(); // step -> what is in force after it
  const closed = (list, last, line) => {
    const base = list == "" ? new Set() : force.get(list);
    const left = [...force.get(last)].filter((x) => !base.has(x));
    if (left.length) say(line, `the steps ending with ${last} leave in force: ${left.join(", ")}`);
  };
  let before = null;
  for (const s of steps) {
    const { num, line } = s;
    // "From above" cites the last step before this one.
    if (/\bfrom above\b/.test(s.text) && (!before || /^(?:Case|\*(?:Base|Step)\b)/.test(at.get(before).text)))
      say(line, `step ${num} says "from above", but there is no step above it that proves something`);
    const text = clean(s.text).replace(/\bfrom above\b/g, `from ${before}`);
    // Lists that have come to an end before this step.
    if (before)
      for (let n = before; parent(n) != "" && !(num + ".").startsWith(parent(n) + "."); n = parent(n))
        closed(parent(n), n, at.get(n).line);
    const k = Number(num.match(/\d+$/)[0]);
    const previous = k > 1 ? num.replace(/\d+$/, k - 1) : parent(num);
    const now = new Set(previous ? force.get(previous) : []);
    if (k > 1 && /^Case/.test(at.get(previous).text)) now.delete("case " + previous), now.delete("choice " + previous);
    const end = (what, ns) => {
      for (const n of ns) if (!now.delete(`${what} ${n}`)) say(line, `step ${num} ends the ${what} ${n}, which is not in force`);
    };
    for (const [, ns] of text.matchAll(/(?:ends|discharges) the suppositions? ([\d., and]+)/g)) end("supposition", numbers(ns));
    for (const [, ns] of text.matchAll(/(?:ends|discharges) the choices? in ([\d., and]+)/g)) end("choice", numbers(ns));
    for (const [, ns] of text.matchAll(/announced in ([\d., and]+)/g)) end("announcement", numbers(ns));
    const body = text.replace(/\[[^\]]*\]/g, "");
    const heading = /^(?:\*[^*]+\*|We show)/.test(text);
    if (/\b[Ss]uppose\b/.test(body)) now.add("supposition " + num);
    if (/^Case/.test(body)) now.add("case " + num);
    // "Take $k$ such that …" is a step of its own. "Take such a $k$" after a claim is the older form.
    if (/^Take\b|\bTake such\b/.test(body)) now.add("choice " + num);
    if (/^Let\b/.test(body)) now.add("announcement " + num);
    force.set(num, now);
    const opens = /^(?:Let|Suppose|Case|Take|Now suppose)\b/.test(text) || heading;
    const rest = body.replace(/Take such [^.]*(?:\.|$)/, "").replace(/\(the induction hypothesis[^)]*\)/, "");
    if (!opens && !text.includes("[")) say(line, `step ${num} has no justification`);
    if (!opens && /\. +[A-Z$]/.test(rest.replace(/\.\s*$/, "")) && !/This is|This says/.test(rest)) say(line, `step ${num} states more than one thing`);
    if (!opens && /\bso\b/i.test(text.replace(/\], so /g, ""))) say(line, `step ${num} contains "so" outside a chain`);
    if (!opens && /\], and /.test(text)) say(line, `step ${num} joins two statements with "and"`);
    for (const [bracket] of text.matchAll(/\[[^\]]*\]/g)) {
      const refs = bracket
        .replace(/(?:Theorem|Lemma|Definition)s? \d+\.\d+(?:(?:,| and|, and) \d+\.\d+)*|§\d+(?:\.\d+)*|parts? \d+(?:(?:,| and| to|, and) \d+)*/g, "")
        .replace(/the steps [\d.]+ to [\d.]+/g, "")
        .replace(/(?:ends|discharges) the (?:suppositions?|choices? in) [\d., and]+|announced in [\d., and]+/g, "");
      const cases = refs.match(/cases end with this statement: (.*)\]/);
      const own = cases ? refs.slice(0, cases.index) : refs;
      if (cases) for (const n of numbers(cases[1])) {
        if (!at.has(n)) say(line, `step ${num} cites ${n}, which does not exist`);
        else {
          const last = steps.filter((x) => parent(x.num) == parent(n)).at(-1);
          if (last.num != n) say(line, `step ${num} cites ${n}, but the case ends with ${last.num}`);
          if (!/^Case/.test(at.get(parent(n)).text)) say(line, `step ${num} cites ${n}, which does not end a case`);
        }
      }
      for (const n of numbers(own)) {
        if (!force.has(n) || n == num) { say(line, `step ${num} cites ${n}, which is not an earlier step`); continue; }
        // The step is available if everything on which it depends is still in force.
        const extra = [...force.get(n)].filter((x) => !now.has(x) && !/(?:ends|discharges) the/.test(text));
        const really = extra.filter((x) => !x.startsWith("announcement"));
        if (really.length) say(line, `step ${num} cites ${n}, which depends on ${really.join(", ")}`);
        const ended = [...force.get(n)].filter((x) => !now.has(x) && x.split(" ")[1] != n && /(?:ends|discharges) the/.test(text) && !text.includes(x.split(" ")[1]));
        if (ended.length) say(line, `step ${num} cites ${n}, which depends on ${ended.join(", ")}`);
      }
    }
    before = num;
  }
  for (let n = before; n; n = parent(n)) closed(parent(n), n, at.get(n).line);
};
// The letters in a text with formulas, such as X, \alpha and V_1.
const lettersIn = (text) =>
  [...text.matchAll(/\$([^$]*)\$/g)].flatMap((f) =>
    (f[1].replace(/\\(?:mathrm|text|texttt|mathsf)\{[^}]*\}/g, " ").match(/\\?[A-Za-z]+(?:_\w+)?'*/g) ?? []).filter(
      (w) => !/^\\(?:bar|hat|frown|mapsto|varepsilon|doteq|in|sim|negthinspace|curly\w+|big\w+|Rightarrow|Leftrightarrow)$/.test(w),
    ),
  );
// The letters that are introduced before step 1: "Let $X$ and $Y$ be anything, and $L$ any tuple".
const introducedIn = (intro) => {
  const f = "\\$[^$]*\\$";
  const list = `${f}(?:(?:,? and|,)? ${f})*`;
  const found = [
    ...intro.matchAll(new RegExp(`\\b[Ll]et (${list}) be any`, "g")),
    ...intro.matchAll(new RegExp(`(?:\\band|,\\$?) (${list}) any(?:thing)?\\b`, "g")),
    ...intro.matchAll(new RegExp(`be any [a-z ]+ of a [a-z ]+(${f})`, "g")),
  ];
  return [...new Set(found.flatMap((m) => lettersIn(m[1])))];
};
// Proofs with blocks (style-rules-type-first.md, section 6.1): the steps are numbered 1, 2, 3, and a block is a quote
// in Markdown. The step directly after a block, or after the last of several cases, ends it. `rows` are the lines of
// the proof with their depth. `intro` is the text before step 1.
const checkBlocks = (rows, intro) => {
  const phrases = { Suppose: "Rightarrow$ introduction", Any: "bigwedge$ introduction", Some: "bigvee$ elimination", Case: "curlyvee$ elimination" };
  const names = { supposition: "Suppose", case: "Case", choice: "Some" };
  const steps = [];
  let blocks = []; // the blocks that are open
  let gap = 0; // the smallest depth since the last step
  const report = (list) => list.forEach((b) => say(b.line, `the block ${b.num} is not ended by the step directly after it`));
  for (const { depth, text, line } of rows) {
    const m = text.match(/^(\d+) (.*)/);
    if (!m) {
      if (text) say(line, "a line in a proof is not a step");
      gap = Math.min(gap, depth);
      continue;
    }
    const num = Number(m[1]);
    const body = m[2].replace(/\$[^$]*\$/g, "$");
    const before = steps.at(-1);
    if (num != steps.length + 1) say(line, `step ${num} should have the number ${steps.length + 1}`);
    const phrase = body.match(/^\*\*(Suppose|Any|Some|Case)\*\*/)?.[1];
    // The blocks that are closed before this step. A case brings the cases directly before it with it.
    const kept = Math.min(gap, depth);
    const left = blocks.slice(kept);
    report(left.slice(1));
    let closed = left.length ? [...left[0].earlier, left[0]] : [];
    blocks = blocks.slice(0, kept);
    if (depth > kept) {
      if (depth > kept + 1 || !phrase) say(line, `step ${num} begins a block without a phrase`);
      const next = phrase == "Case" && closed.length && closed.every((b) => b.phrase == "Case");
      blocks.push({ num, phrase, line, earlier: next ? closed : [] });
      if (next) closed = [];
    } else if (phrase) say(line, `the phrase in step ${num} does not begin a block`);
    // The step that ends blocks.
    const ends = (body.match(/which ends (\d+(?:, \d+)*(?: and \d+)?)/)?.[1].match(/\d+/g) ?? []).map(Number);
    const due = closed.map((b) => b.num);
    if (due.join() != ends.join())
      say(line, `step ${num} ends ${ends.join(", ") || "no block"}, but the blocks directly before it are ${due.join(", ") || "none"}`);
    else
      for (const b of closed)
        if (!m[2].includes(phrases[b.phrase])) say(line, `step ${num} ends the block ${b.num} by another rule than ${phrases[b.phrase]}`);
    const step = { num, line, phrase, body, text: m[2], scope: blocks.map((b) => b.num) };
    steps.push(step);
    const heading = /^(?:\*[^*]+\*|We show)/.test(body);
    if (!phrase && !heading && !body.includes("[")) say(line, `step ${num} has no justification`);
    if (!phrase && /\], and /.test(body)) say(line, `step ${num} joins two statements with "and"`);
    if (/\bfrom above\b/.test(body) && (!before || before.phrase == "Case" || /^\*[^*]+\*$/.test(before.body)))
      say(line, `step ${num} says "from above", but there is no step above it that proves something`);
    for (const [bracket] of body.matchAll(/\[[^\]]*\]/g)) {
      const refs = bracket
        .replace(/(?:Theorem|Lemma|Definition)s? \d+\.\d+(?:(?:,| and|, and) \d+\.\d+)*|§\d+(?:\.\d+)*|(?:parts?|conditions?) \d+(?:(?:,| and| to|, and) \d+)*/g, "")
        .replace(/which ends \d+(?:, \d+)*(?: and \d+)?/g, "");
      const copied = refs.includes("the steps ");
      for (const c of refs.matchAll(/(?:the (supposition|case|choice)(?: in)? )?\b(\d+)\b/g)) {
        const cited = steps[c[2] - 1];
        if (!cited || cited == step) say(line, `step ${num} cites ${c[2]}, which is not an earlier step`);
        else if (!copied && !cited.scope.every((b) => step.scope.includes(b))) say(line, `step ${num} cites ${c[2]}, which stands in a block that has ended`);
        else if (c[1] && cited.phrase != names[c[1]]) say(line, `step ${num} cites the ${c[1]} ${c[2]}, which is not a ${c[1]}`);
      }
    }
    gap = depth;
  }
  report(blocks);
  // What holds for the whole proof is introduced before step 1.
  const supposed = intro.match(/(?:^|\s)Suppose that\b/g)?.length ?? 0;
  const ended = steps.filter((s) => /which ends the (?:\w+ )?supposition of the proof/.test(s.body)).length;
  if (supposed != ended) say(rows[0].line, `${supposed} suppositions before step 1, but ${ended} are ended`);
  const letters = introducedIn(intro);
  const scopes = steps.flatMap((s) => lettersIn(s.text.match(/which ends the scope of ([^\]]*)/)?.[1] ?? ""));
  for (const x of letters) if (!scopes.includes(x)) say(rows[0].line, `the letter ${x} is introduced before step 1, but its scope is not ended`);
  for (const x of scopes) if (!letters.includes(x)) say(rows[0].line, `the scope of ${x} is ended, but ${x} is not introduced before step 1`);
  for (const s of steps) {
    const rule = s.text.match(/\$\\bigvee\$ introduction([^\]]*)/)?.[1] ?? "";
    const used = [...rule.matchAll(/(?:with|and) (\$[^$]*\$) for /g)].flatMap((m) => lettersIn(m[1]));
    const missing = used.filter((x) => letters.includes(x) && !lettersIn(rule.split("the introduction of")[1] ?? "").includes(x));
    if (missing.length) say(s.line, `step ${s.num} uses ${missing.join(", ")} for $\\bigvee$ introduction, but does not cite its introduction`);
  }
};
let proof = null,
  open = [],
  rows = [],
  intro = "";
src.split("\n").forEach((l, k) => {
  if (/^\*(?:Schema proof|Proof)/.test(l)) (proof = []), (open = []), (rows = []), (intro = "");
  if (!proof) return;
  const quote = l.match(/^(?:> ?)*/)[0];
  const row = { depth: quote.split(">").length - 1, text: l.slice(quote.length), line: k + 1 };
  if (rows.length || (!proof.length && /^\d+ \S/.test(row.text))) rows.push(row);
  else intro += l + " ";
  if (rows.length) {
    if (l.includes("∎")) checkBlocks(rows, intro), (proof = null);
    return;
  }
  const m = l.match(/^( *)\d+\. (.*)/);
  if (m) {
    while (open.length && open.at(-1).indent > m[1].length) open.pop();
    if (open.length && open.at(-1).indent == m[1].length) open.at(-1).n++;
    else open.push({ indent: m[1].length, n: 1 });
    proof.push({ num: open.map((o) => o.n).join("."), text: m[2], line: k + 1 });
  } else if (proof.length && /^ +\S/.test(l)) proof.at(-1).text += " " + l.trim();
  if (l.includes("∎")) checkSteps(proof), checkForce(proof, say), (proof = null);
});
// Terms defined on the other pages of the chapter, which are the files with the same number.
const file = process.argv[2].slice(dir == "./" ? 0 : dir.length);
const chapter = file.match(/^\d+/)?.[0];
const elsewhere = new Map();
for (const f of fs.readdirSync(dir))
  if (chapter && f != file && f.endsWith(".md") && f.match(/^\d+/)?.[0] == chapter)
    for (const m of fs.readFileSync(dir + f, "utf8").matchAll(/\*\*\*([^*]+)\*\*\*/g))
      elsewhere.set(m[1].replace(/\s+/g, " ").toLowerCase(), f);
// Uses of a term before its definition, in the pages of the chapter in the order of SUMMARY.md.
const ordinaryWords = new Set(
  "element,value,condition,name,given,term,true,domain,earlier,holds for,belong,free,bound,depth,true for,recursion on,statement,proof,proved,proved from,rule,table,right side,at most,choice,smaller,clause,argument,object,match,fit,stands in,free in,implication,conjunction,negation,absurdity,simple,matche,plain,added at the end".split(
    ",",
  ),
);
const singular = (w) =>
  w.endsWith("ies") ? w.slice(0, -3) + "y" : w.endsWith("sses") ? w.slice(0, -2) : w.replace(/([^s])s$/, "$1");
const bare = (w) => w.replace(/s\b/g, "");
const checkOrder = () => {
  const skipped = "NOT CHECKED: terms used before their definition. ";
  if (!fs.existsSync(dir + "SUMMARY.md")) return console.log(skipped + "There is no SUMMARY.md beside the file.");
  const pages = [...fs.readFileSync(dir + "SUMMARY.md", "utf8").matchAll(/\((\d+-[^)]*\.md)\)/g)]
    .map((m) => m[1])
    .filter((f) => f.match(/^\d+/)[0] == chapter);
  if (!pages.includes(file)) return console.log(skipped + "SUMMARY.md does not list the file.");
  // A block begins at a heading, or at a paragraph that begins with a bold label.
  const blocks = [];
  for (const f of pages)
    fs.readFileSync(dir + f, "utf8")
      .split("\n")
      .forEach((l, k) => {
        const level = l.match(/^(#+) /)?.[1].length ?? 0;
        if (level || /^\*\*(?!\*)/.test(l) || !k) blocks.push({ f, level, head: l, lines: [] });
        blocks.at(-1).lines.push({ l: level ? "" : l.replace(/^\*\*(?!\*).*?\*\*(?!\*)/, ""), n: k + 1 });
      });
  // The names of sections in a list of parts are not mentions of the terms that they contain.
  for (const b of blocks)
    for (let k = 0; k < b.lines.length; k++)
      if (/^(?:This|The) (?:section|subsection|appendix) has \w+ parts:/.test(b.lines[k].l))
        for (; k < b.lines.length && b.lines[k].l.trim(); k++) b.lines[k].l = "";
      else if (b.f == pages[0]) b.lines[k].l = b.lines[k].l.replace(/^- \*[A-Z][^*]*\* (?=\(§)/, "- ");
  // An introduction is the text of a heading that is followed by a part or by a labeled block.
  blocks.forEach((b, k) => {
    const next = blocks[k + 1];
    b.intro = b.level > 0 && !!next && next.f == b.f && (!next.level || next.level > b.level);
    if (b.f == pages[0]) b.intro = true;
    b.text = b.lines.map((x) => x.l).join("\n");
  });
  // The place of each definition: its block, its position there, its section and its label, if any.
  const terms = new Map();
  let section = "";
  blocks.forEach((b, k) => {
    section = b.head.match(/^#+ (\d+(?:\.(?:\d+|[A-Z]))+)/)?.[1] ?? section;
    for (const m of b.text.matchAll(/\*\*\*([^*]+)\*\*\*/g)) {
      const w = singular(m[1].replace(/\s+/g, " ").toLowerCase());
      const label = b.head.match(/^\*\*(Definition \d+\.\d+)/)?.[1];
      if (!terms.has(w)) terms.set(w, { at: k, pos: m.index, section, label });
    }
  });
  // The name of a rule, such as "Inductive type", is not a mention of the terms that it contains. The names
  // are the first cells of the tables with the heading "Rule". They are recognized in these cells and in italics.
  const ruleNames = [...src.matchAll(/^\| Rule \|.*\n\|[-|]+\n((?:\|.*\n)+)/gm)].flatMap((m) =>
    [...m[1].matchAll(/^\| ([^|]+) \|/gm)].map((x) => x[1]),
  );
  const inRuleName = (text, at) =>
    ruleNames.some((r) =>
      [`| ${r} |`, `*${r}*`].some((x) => {
        const from = text.lastIndexOf(x, at);
        return from >= 0 && at < from + x.length;
      }),
    );
  // With --words, all early occurrences of the ordinary words are printed, to be judged by reading.
  const words = process.argv.includes("--words");
  for (const [w, { at, pos, section, label }] of terms) {
    if (ordinaryWords.has(w) != words) continue;
    const forms = [w, w.endsWith("y") ? w.slice(0, -1) + "ies" : w + "s", w + "es"]
      .map((x) => x.replace(/[^\w ]/g, "\\$&").replace(/ /g, "\\s+"))
      .join("|");
    const longer = [...terms.keys()].filter((x) => x != w && x.includes(w));
    // In chapter 1, words such as "statement" have a simple meaning first, and an exact one later. So once a word has
    // been mentioned in italics with a pointer to its definition, it may be used.
    let pointed = false;
    blocks.slice(0, at + 1).forEach((b, k) => {
      if (b.f != file) return;
      for (const m of b.text.matchAll(new RegExp(`(?<![\\w-])(?:${forms})(?![\\w-])`, "gi"))) {
        if (k == at && m.index >= pos) break;
        // A part of a longer term, such as "assignment" in "truth assignment", is not checked here.
        const near = b.text.slice(Math.max(0, m.index - 30), m.index + 40).replace(/\s+/g, " ").toLowerCase();
        if (longer.some((x) => bare(near).includes(bare(x)))) continue;
        if (inRuleName(b.text, m.index)) continue;
        // A string of marks or of signs is not a string by itself, which is a string of symbols.
        if (w == "string" && /^strings?\s+of\b/i.test(b.text.slice(m.index))) continue;
        // "Set theory" is the name of another theory, and "to set out" has nothing to do with sets.
        if (w == "set" && /^set\s+(theory|out|in)\b/i.test(b.text.slice(m.index))) continue;
        // "Proof" as a label is not a mention of the term.
        if (w == "proof" && /^\*?Proofs?( of |\.\*)/.test(b.text.slice(m.index - 1).replace(/^[^*]/, ""))) continue;
        if (pointed) continue;
        const line = b.lines[b.text.slice(0, m.index).split("\n").length - 1].n;
        const italic = b.text[m.index - 1] == "*" && b.text[m.index + m[0].length] == "*";
        const rest = b.text.slice(m.index).split(/(?<!Lemma|Theorem)[.:]\s+(?=[A-Z*])|\n\s*\n/)[0];
        if (words) {
          console.log(`${line}: "${w}": ${near.trim()}`);
          continue;
        }
        const leads = [...rest.matchAll(/§([\d.A-Z]*\w)/g)].some((p) => `${section}.`.startsWith(`${p[1]}.`));
        if (italic && /§|Definition/.test(rest) && (label ? rest.includes(label) : leads)) pointed = true;
        if (!b.intro) say(line, `"${m[0]}" is used before its definition`);
        else if (!italic || !/§|Definition/.test(rest))
          say(line, `"${m[0]}" is mentioned without italics or pointer`);
        else if (label ? !rest.includes(label) : !leads)
          say(line, `"${m[0]}" has no pointer to its definition in ${label ?? "§" + section}`);
      }
    });
  }
};
checkOrder();
// A section with parts opens with a list of them, by their full headings (style-rules-type-first.md, 1.2).
const headings = [...src.matchAll(/^(#+) (\d+(?:\.(?:\d+|[A-Z]))+) (.*)$/gm)];
const counts = "zero one two three four five six seven eight nine ten eleven twelve thirteen".split(" ");
headings.forEach((h, k) => {
  const parts = [];
  for (const g of headings.slice(k + 1)) {
    if (g[1].length <= h[1].length) break;
    if (g[1].length == h[1].length + 1) parts.push(`*${g[3]}* (§${g[2]})`);
  }
  if (!parts.length) return;
  const list = parts.slice(0, -1).join(", ") + (parts.length > 2 ? ", and " : " and ") + parts.at(-1);
  const what = h[1].length == 2 ? "section" : "subsection";
  const opens = src.slice(h.index + h[0].length).trimStart().replace(/\s+/g, " ");
  if (!opens.startsWith(`This ${what} has ${counts[parts.length]} parts: ${list}.`))
    say(lineOf(h.index), `§${h[2]} does not open with the list of its parts`);
});
src.split("\n").forEach((line, i) => {
  if (!line.startsWith("|") && /[.:;,)$] (?:-|\d\.) [A-Z*$]/.test(line))
    say(i + 1, "a list item begins in the middle of a line");
});
const defined = new Map();
for (const m of src.matchAll(/\*\*\*([^*]+)\*\*\*/g)) {
  const w = m[1].replace(/\s+/g, " ").toLowerCase();
  if (elsewhere.has(w)) say(lineOf(m.index), `"${w}" is also defined in ${elsewhere.get(w)}`);
  if (defined.has(w)) say(lineOf(m.index), `"${w}" is already defined in line ${defined.get(w)}`);
  else defined.set(w, lineOf(m.index));
}
console.log(`${n} formulas, ${bad} problems, GitHub cost ${cost} (file view stops at 2000)`);
