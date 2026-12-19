// Checks the formulas of a chapter against the rendering rules of
// docs/archive/design.md, section 5, and prints the page's GitHub formula cost. The cost is for
// information only: GitHub's own file view stops rendering formulas at 2000, the book does not.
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
console.log(`${n} formulas, ${bad} problems, GitHub cost ${cost} (file view stops at 2000)`);
