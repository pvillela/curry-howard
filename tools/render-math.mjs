// Replaces the formulas in the pages that mdBook has built by MathML, and removes MathJax from them.
//
// MathJax needs about 2 GB of memory for the 14,000 formulas of chapter 1, and Safari on the iPhone gives
// up. MathML is drawn by the browser itself, without a program in the page, and needs far less.
//
// The chapters are not changed: they keep $…$ and $$…$$, for Typora and GitHub. Without this program, the
// book that `mdbook build` makes still works, with MathJax (theme/head.hbs).
//
// The program stops with an error, and the book is not published, if a formula cannot be converted.
//
// Run from the project root, after `mdbook build`:
//   npm install --no-save --prefix tools temml@0.14.1
//   node tools/render-math.mjs book
// npm removes packages that are not named in the command. To keep those of check.mjs, name them as well.

import fs from "fs";
import path from "path";
import { createRequire } from "module";
import { fileURLToPath } from "url";

const require = createRequire(import.meta.url);
const temml = require("temml");
const temmlFiles = path.dirname(require.resolve("temml"));
const fontFiles = path.join(path.dirname(fileURLToPath(import.meta.url)), "../theme/math");

// ---------------------------------------------------------------------------------------------------
// MathML as a tree. A node is { tag, attrs, kids } or { text }.

const parse = (s) => {
  const root = { tag: "", attrs: {}, kids: [] };
  const open = [root];
  for (const m of s.matchAll(/<\/([a-z]+)>|<([a-z]+)((?:\s+[\w-]+="[^"]*")*)\s*(\/?)>|([^<]+)/g)) {
    const top = open[open.length - 1];
    if (m[1]) {
      if (top.tag !== m[1]) throw new Error("unexpected </" + m[1] + ">");
      open.pop();
    } else if (m[2]) {
      const attrs = {};
      for (const a of m[3].matchAll(/([\w-]+)="([^"]*)"/g)) attrs[a[1]] = a[2];
      const node = { tag: m[2], attrs, kids: [] };
      top.kids.push(node);
      if (!m[4]) open.push(node);
    } else top.kids.push({ text: m[5] });
  }
  if (open.length !== 1) throw new Error("unclosed element");
  return root.kids[0];
};
const write = (n) =>
  n.text ??
  `<${n.tag}${Object.entries(n.attrs)
    .map(([k, v]) => ` ${k}="${v}"`)
    .join("")}>${n.kids.map(write).join("")}</${n.tag}>`;
const textOf = (n) => n.text ?? n.kids.map(textOf).join("");
// The number of visible characters, as a measure of the width.
const lengthOf = (nodes) =>
  nodes
    .map(textOf)
    .join("")
    .replace(/&[^;]+;/g, "x")
    .replace(/\s/g, "").length;

// ---------------------------------------------------------------------------------------------------
// Spaces. Browsers put the same space around a symbol wherever it stands. TeX leaves it out beside
// brackets and commas, as in "the marks ⇒, ⋏ and ⋎". The functions below follow the table of The
// TeXbook, chapter 18.

const binary = new Set([..."+−-±×⋅∘∗⋏⋎∧∨∩∪⌢⊕⊗"]);
const thin = 0.1667;
const spaceAround = { bin: 0.2222, rel: 0.2778 };

// The space that TeX puts after a slanted letter (the "italic correction"), from the metrics of
// Computer Modern. Browsers leave it out, so that Y and V touch what follows.
const slant = Object.fromEntries(
  (
    "B.05 C.072 D.028 E.058 F.139 H.081 I.078 J.096 K.072 M.109 N.109 O.028 P.139 S.058 T.139 U.109 " +
    "V.222 W.139 X.078 Y.222 Z.072 f.108 g.036 j.057 k.031 q.036 r.028 v.036 w.027 y.036 z.044 " +
    "β.053 γ.056 δ.038 ζ.074 η.036 θ.028 ν.064 ξ.046 π.036 σ.036 τ.113 υ.036 ψ.036 ω.036"
  )
    .split(" ")
    .map((x) => [x[0], Number(x.slice(1))]),
);
const slantOf = (n) =>
  (n?.tag === "mi" && n.attrs.mathvariant !== "normal" && slant[textOf(n)]) || 0;

const isSpace = (n) => n.tag === "mspace" || (n.tag === "mtext" && !/[^\s\u00a0]/.test(textOf(n)));

// The class of an atom in TeX: ord, op, bin, rel, open, close or punct.
const classOf = (n) => {
  if (n.tag !== "mo") return "ord";
  const { form, fence, separator, movablelimits, lspace, rspace } = n.attrs;
  const c = textOf(n);
  if (separator) return "punct";
  if (fence || "⌜⌝".includes(c)) return form === "postfix" ? "close" : "open";
  // Temml writes two zeros where the author has put the symbol in braces.
  if (parseFloat(lspace) === 0 && parseFloat(rspace) === 0) return "ord";
  if (movablelimits) return "op";
  return binary.has(c) ? "bin" : "rel";
};

const em = (x) => (x ? +x.toFixed(4) + "em" : "0em");

const setSpaces = (row, inScript) => {
  const atoms = row.filter((n) => !isSpace(n));
  const classes = atoms.map(classOf);
  atoms.forEach((n, i) => {
    n.class = classes[i];
    if (classes[i] !== "bin") return;
    // A binary symbol without something on both sides is an ordinary symbol.
    if (!["ord", "close"].includes(classes[i - 1])) classes[i] = "ord";
    else if ([undefined, "rel", "close", "punct"].includes(classes[i + 1])) classes[i] = "ord";
  });
  atoms.forEach((n, i) => {
    const extra = slantOf(atoms[i - 1]);
    if (n.tag !== "mo") return;
    const before = classes[i - 1],
      after = classes[i + 1];
    let left = 0,
      right = 0;
    if (["bin", "rel"].includes(n.class)) {
      const own = (side) =>
        n.attrs[side] === undefined ? spaceAround[n.class] : parseFloat(n.attrs[side]);
      if (classes[i] === "bin" || classes[i] === "rel") {
        if (![undefined, "open", "rel", "punct"].includes(before)) left = own("lspace");
        if (![undefined, "close", "rel", "punct"].includes(after)) right = own("rspace");
      }
      // The two halves of "::" are relations, and the space between them is 0 already.
    } else if (n.class === "op") {
      if (["ord", "op", "close"].includes(before)) left = before === "op" ? 0 : thin;
      if (["ord", "op"].includes(after)) right = thin;
    } else if (n.class === "punct") {
      if (after) right = thin;
    } else if (!extra && !"⌜⌝".includes(textOf(n))) return; // brackets have no space already
    if (inScript && n.class !== "op") left = right = 0;
    n.attrs.lspace = em(left + extra);
    if (n.class !== "ord") n.attrs.rspace = em(right);
  });
};

const scripts = new Set(["msub", "msup", "msubsup", "munder", "mover", "munderover"]);

// Dissolves the groups that Temml makes of a bracket and its contents, so that a line can end in them.
const dissolve = (kids) =>
  kids.flatMap((n) => {
    if (n.tag !== "mrow" || Object.keys(n.attrs).length) return [n];
    const inner = dissolve(n.kids);
    const first = inner[0],
      last = inner[inner.length - 1];
    const plain = (b) => b?.tag === "mo" && b.attrs.fence && b.attrs.stretchy === "false";
    return plain(first) && plain(last) && first !== last ? inner : [n];
  });

const arrange = (n, inScript = false) => {
  if (!n.kids || ["mi", "mn", "mo", "mtext"].includes(n.tag)) return;
  if (n.tag === "mrow" || n.tag === "math") n.kids = dissolve(n.kids);
  n.kids.forEach((k, i) => arrange(k, inScript || (scripts.has(n.tag) && i > 0)));
  if (!scripts.has(n.tag) && n.tag !== "mfrac" && n.tag !== "mtr") setSpaces(n.kids, inScript);
};

// ---------------------------------------------------------------------------------------------------
// Ends of lines. Safari and Chrome end no line inside <math>. So a long formula becomes several <math>
// elements with <wbr> between them, at the places where TeX could end a line. Places inside brackets
// are used only if a part is still long without them.

const long = 18;

const breakUp = (row, level = 0) => {
  if (lengthOf(row) <= long || level > 4) return [row];
  const parts = [];
  let part = [],
    depth = 0;
  row.forEach((n, i) => {
    part.push(n);
    if (n.class === "open") depth++;
    if (n.class === "close") depth--;
    const next = row.slice(i + 1).find((k) => !isSpace(k));
    if (!next || depth > level) return;
    const c = textOf(n);
    const afterSign =
      ["bin", "rel"].includes(n.class) &&
      c !== "∼" && // the negation stays with what it negates
      (c !== ":" || level > 2) &&
      part.some((k) => k !== n && !isSpace(k) && k.class !== "open") &&
      (!["bin", "rel", "close", "punct"].includes(next.class) || textOf(next) === "∼");
    const afterSpace = n.tag === "mtext" && /[\s\u00a0]$/.test(c) && next === row[i + 1];
    const afterComma = n.class === "punct" && (level > 3 || depth === 0);
    if (afterSign || afterSpace || afterComma) {
      parts.push(part);
      part = [];
    }
  });
  if (part.length) parts.push(part);
  return parts.flatMap((p) => breakUp(p, level + 1));
};

// Makes a part of every word of a text in a formula, so that a line can end between the words.
const words = (row) =>
  row.flatMap((n) => {
    if (n.tag !== "mtext") return [n];
    const parts = textOf(n).match(/[\s\u00a0]*[^\s\u00a0]+[\s\u00a0]*/g) ?? [];
    return parts.length < 2 ? [n] : parts.map((text) => ({ ...n, kids: [{ text }] }));
  });

const decode = (s) =>
  s
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&quot;/g, '"')
    .replace(/&#39;|&#x27;/g, "'")
    .replace(/&amp;/g, "&");

const convert = (tex, displayMode) => {
  const math = parse(temml.renderToString(decode(tex), { displayMode, throwOnError: true }));
  arrange(math);
  if (displayMode) return write(math);
  let row = math.kids;
  while (row.length === 1 && row[0].tag === "mrow" && !Object.keys(row[0].attrs).length)
    row = row[0].kids;
  const end = slantOf(row[row.length - 1]);
  const parts = breakUp(words(row));
  return parts
    .map((kids, i) => {
      const attrs = { ...math.attrs };
      if (end && i === parts.length - 1) attrs.style = `padding-right:${em(end)}`;
      return write({ tag: "math", attrs, kids: [{ tag: "mrow", attrs: {}, kids }] });
    })
    .join("<wbr>");
};

// ---------------------------------------------------------------------------------------------------
// Pages.

const mathjax =
  /<!-- MathJax with(?:(?!-->)[^])*-->\s*<style>(?:(?!<\/style>)[^])*<\/style>\s*<script>\s*window\.MathJax(?:(?!<\/script>)[^])*<\/script>\s*<script [^>]*mathjax[^>]*><\/script>/;

const style = (root) => `<link rel="stylesheet" href="${root}math/Temml-Latin-Modern.css">
<style>
  math.tml-display { overflow-x: auto; overflow-y: hidden; }
</style>`;

const problems = [];
let pages = 0,
  formulas = 0;

const renderPage = (file, root) => {
  const say = (m) => problems.push(`${file}: ${m}`);
  const page = fs.readFileSync(file, "utf8");
  const from = page.indexOf("<main>"),
    to = page.lastIndexOf("</main>");
  if (from < 0 || to < 0) return; // toc.html, the contents without a page
  if (!mathjax.test(page)) return say("the lines of theme/head.hbs for MathJax were not found");
  const code = [];
  const main = page
    .slice(from, to)
    .replace(/<(code|pre)\b[^]*?<\/\1>/g, (c) => `\u0001${code.push(c) - 1}\u0002`)
    .replace(/\$\$([^]*?)\$\$|\$([^$]+)\$/g, (all, display, inline) => {
      formulas++;
      const tex = display ?? inline;
      if (/<\/?[a-z]/.test(tex)) say("Markdown has changed the formula " + all);
      try {
        return convert(tex, display !== undefined);
      } catch (e) {
        say(`${e.message} in ${all}`);
        return all.replaceAll("$", "");
      }
    });
  if (main.includes("$")) say("a $ without a partner");
  const body = main.replace(/\u0001(\d+)\u0002/g, (_, i) => code[i]);
  fs.writeFileSync(
    file,
    page.slice(0, from).replace(mathjax, () => style(root)) + body + page.slice(to),
  );
  pages++;
};

const book = process.argv[2];
if (!book || !fs.existsSync(path.join(book, "index.html"))) {
  console.error("usage: node tools/render-math.mjs <folder of the built book>");
  process.exit(1);
}
for (const f of fs.readdirSync(book, { recursive: true }).sort())
  if (f.endsWith(".html"))
    renderPage(path.join(book, f), "../".repeat(f.split(path.sep).length - 1));
if (!formulas) problems.push("no formulas were found");

const target = path.join(book, "math");
fs.mkdirSync(target, { recursive: true });
for (const f of ["Temml-Latin-Modern.css", "Temml.woff2"])
  fs.copyFileSync(path.join(temmlFiles, f), path.join(target, f));
for (const f of fs.readdirSync(fontFiles))
  fs.copyFileSync(path.join(fontFiles, f), path.join(target, f));

for (const p of problems) console.error(p);
console.log(`${pages} pages, ${formulas} formulas, ${problems.length} problems`);
process.exit(problems.length ? 1 : 0);
