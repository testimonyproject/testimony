---
name: building-a-core-feature
description: Use when the Testimony library itself needs something new that every argument can use — a new kind of result, table, record, check or rendering in Testimony/, such as positions set as truth tables with an agreement matrix checked by the kernel, a grammar construction, checked rebuttals or a fallacy check — rather than one argument's encoding. Covers designing it once from the reader's question, showing it first on one argument (sola fide is the showcase), giving it a case in the library's own fixture and cases it must catch and pass over, running it over every argument with coverage, rendering it on the page and in the PDF, documenting it, and benchmarking it.
---

# Building a core feature

The library is two things: a guide a lay reader can follow, and a code library that turns a
debate into formal logic a machine can check. A core feature serves both at once. It is built
once in `Testimony/`, it reaches every argument under `arguments/` and any downstream user, and
the page shows a reader what it found in words they can follow. Sola fide is the showcase: each
new feature is shown there first, then run over everything.

Read `docs/src/code-map.md` first: it names the module that answers each question and the
files to leave closed. Load `standing-rules` with this skill.

## 1 — Start from the question a reader or a program asks

Write the question in one sentence before any design. "Which of these positions can hold
together, and at which row do they part?" "Is this reading wrong, and does the reason given
actually rule it out?" "Which other texts on the same words did this move leave out?" A feature
with no such question is not worth building (`CLAUDE.md`, "What matters").

Then write down:

- **What it computes**, as a definition over the library's existing data (packages, lines,
  meanings, disputes, tables), not over anything an argument must restate.
- **What the kernel checks.** A claim the page makes about the feature's result is a theorem,
  decided by the kernel (`decide +kernel` where the data is finite), never a string.
- **What it refuses.** A feature that cannot fail checks nothing. Name the input the build must
  reject, and say what the error message tells the encoder to fix.
- **Its limit**, in the sentence that states what it is: "the matrix says which positions can
  hold together on their tests; it does not weigh the tests' ratings, which the dispute does".

## 2 — Find where it lives, and what it reuses

Put it in the module that answers its question (`Testimony/Logic/` for logic over packages and
tables, `Testimony/Semantics/` for meanings and fallacies, `Testimony/Checks/` for a check run
over a package). Reuse before adding: `Entails`, `Independent`, `Satisfiable`, `TruthTable`,
`Dispute`, `Move`, `Shape` and the coverage machinery already exist, and a feature that restates
one of them makes two things to keep in step. Leave the engine's internals (`Horn`,
`Certificate`, `Solver`, `Witness`, `Compose`) closed unless the feature is the engine.

Give the module a docstring that is its manual: what it is for, in plain words, a worked
example, and how an argument uses it. `missingDocs` fails a declaration without one.

## 3 — Show it on sola fide first

Build the smallest version that answers the question on one real case in sola fide, before
generalising. The case is the specification: Tables A and B for positions as truth tables,
Galatians 5:6 for one statement under two names, Bellarmine on Galatians 5:6 for a checked
rebuttal. Write the case's claims as numbered sentences and confirm them with the person before
any Lean (`working-with-a-contributor`, step 2), because the feature's first result is only as
true as its case.

Report the result whichever way it goes. A feature that shows two positions agree where the
argument said they conflict has found something; the page says so.

## 4 — Give it cases it must catch and must pass over

In `Testimony/Checks/`, beside `FallacyCases.lean` and `BundleCases.lean`, pin as theorems:

- a case the feature must find, from a classic or a real one;
- a near miss it must pass over, the one a careless version would flag;
- the input the build must refuse, run through `#guard_msgs` so the refusal is pinned.

A change that moves any of these fails the build. Write the near miss first: it is what keeps a
check from becoming a debater's reflex.

## 5 — Run it over every argument

A feature that reads an argument's data runs under each package's namespace and records that it
did (`recordChecked` in `Testimony/Checks/Coverage.lean`). Add what it examines to
`Testimony/Checks/Covered.lean`, so `#check_coverage` fails until it runs everywhere. Add a case
to the library's own fixture (`Testimony/Checks/Fixture.lean`), small and complete enough that
the check has something to find in the library's own build.

In `arguments/TestimonyArguments/Checks/<Argument>.lean`, run it for each argument and pin its
report with `#guard_msgs`. A pinned report is what a reviewer reads to see what the feature
found, and a moved pin is how a later change shows it changed what was found.

## 6 — Put it on the page, in words

The page is the product. Add an `Item` constructor in `Testimony/Logic/Page.lean`, render it in
both `Testimony/Logic/Markdown.lean` and `Testimony/Logic/Latex.lean`, and teach
`Testimony/Tools/Pages.lean` to harvest it. The truth-table renderer (#421) is the pattern: one
`Item`, both renderings, CSS in `docs/theme/testimony.css`, and the first argument that uses it.

- No Lean code on the page or in the PDF. Each result reads as a sentence; identifiers go in
  brackets after the sentence that states the point.
- Every Greek or Hebrew word glossed (L13), every row or cell a reader is pointed to numbered.
- Read the generated page and the PDF, not only the docstring, and have `reader-review` read it.

## 7 — Make every result a theorem Lean checks

"Machine-checkable" here means checked by Lean's kernel, not computed by a program beside it.
Whatever the page states as a result (a standing, a verdict, a row where two sides part) is the
statement of a theorem proved by `decide +kernel` or by a proof, and the page is set from that
statement, never from a value the generator computes again. A table of positions shows the
pattern: `PositionTable.Settles` writes out every row and every pair's standing, the kernel
checks it, `settles_sound` makes each standing the fact of logic it names, and both the build
report and the page read the settled statement. The build refuses a table no theorem settles.

## 8 — Document it, and measure it

- `docs/src/` gets the feature's page or section (`logic.md`, `semantics.md`, `fallacies.md`),
  written for both readers, with the worked example; `docs/src/code-map.md` gets its row.
- `CLAUDE.md`'s layout table names the module, and the skill that uses it gets its section.
- If it computes over every party, every pair or every row, add a benchmark to
  `arguments/bench/Engine.lean` and run `scripts/bench-ab.sh origin/main`
  (`optimising-the-engine`). A pairwise check grows with the square of the number of parties.

## 9 — One feature, one pull request

The feature, its cases, its first argument and its docs go together, so nothing describes a
feature that is not there. Running it over the remaining arguments may follow in its own pull
requests; file an issue for each argument it has not yet reached, and one for every limit found
on the way.

## Checklist

- [ ] The reader's or the program's question, in one sentence; what it computes, checks,
      refuses, and its limit.
- [ ] Lives in the module that answers its question; reuses what exists; docstring is its
      manual.
- [ ] Shown first on a confirmed sola fide case; result reported whichever way it went.
- [ ] Must-catch, must-pass and must-refuse cases pinned.
- [ ] Coverage recorded; fixture case; each argument's report pinned.
- [ ] `Item` rendered in Markdown and LaTeX; page and PDF read; no Lean code shown.
- [ ] Every result the page states is a theorem's statement, checked by the kernel.
- [ ] Docs page, code map, `CLAUDE.md`; benchmark if it scales with parties, pairs or rows.
- [ ] All four gates and `scripts/generate-docs.sh` (`checking-the-build`).
