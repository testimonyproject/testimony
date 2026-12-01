---
name: adding-a-fallacy-check
description: Use when the Testimony library should flag a fallacy or rhetorical tactic it does not yet check — false dilemma, cherry-picking, misquotation, anachronism, an appeal to numbers, authority alone, an argument from consequences, loaded wording, motive or special pleading — or when an existing check should reach further. Covers finding real instances by hand first (with the rhetoric-auditor agent), writing them as cases the check must catch and pass over, building the check over moves and lines, running it over every argument, entering it in the catalogue, and reporting what it flags whichever side it lands on.
---

# Adding a fallacy check

A charge of fallacy is cheap in a debate and expensive to make honestly. The library's checks
earn their place by finding a fault exactly where it is and staying silent where it is not.
The catalogue in `docs/src/fallacies.md` lists what is built and what is not; the checks are in
`Testimony/Semantics/Fallacy.lean` (move by move) and `Testimony/Semantics/Finding.lean` (what
a finding is and whether it is fatal), run over every line by `Testimony/Checks/Fallacies.lean`,
with their cases in `Testimony/Checks/FallacyCases.lean`. Read the module docstrings first.
`building-a-core-feature` is the general procedure; this skill is its form for a check.

## 1 — Find real instances before writing anything

Run the `rhetoric-auditor` agent over one argument, sola fide first, asking for the tactic by
name. It returns candidate instances, quoted, each with the line or docstring it sits on, and a
near miss for each. Read every one yourself against its source: an instance is real only if the
move, read as its holder made it, commits the fault. Keep at least one real instance and one
near miss. A tactic with no real instance in any argument waits; write it in the catalogue as
"not yet", with the question it would ask.

Instances on every side count the same. If the tactic is found only in one tradition's lines,
look again at the other's before building: a check designed from one side's faults will be
tuned to them.

## 2 — State the question the check asks

One sentence, as the catalogue's middle column: "does a move read a text by a sense first written
after it?" Then say what data answers it, from what the library already holds:

- a move's premises and conclusion as meanings (`Line.asMove?`, `Move`);
- the record of what each voice holds and how it reads a word (`recordOf`);
- dates of works and turns (`BibEntry.dated`, bundles), for anachronism;
- citations and ratings (`Source`), for authority alone and appeals to numbers;
- the corpus and aligned translations, for misquotation.

If the data is not there, the check needs a feature first (often a grammar construction:
`growing-the-grammar`). File that, and stop.

## 3 — Write the cases, then the check

In `FallacyCases.lean`, as theorems decided by the kernel:

- the real instance the check must catch;
- the near miss it must pass over (write this one first);
- the variants that pin the edges: a premise that answers the charge, a scope that is only part
  of a verse, a reading on one side only.

Then write the check in `Fallacy.lean` as a function of a `Move` (and the record or dates it
needs), returning what it found, not a Boolean: the word, the readings, the lines, so a page
can say what was found. Add its finding to `Finding.lean` and decide, with the person, whether
it is **fatal** (a fault the text shows, which computes a step `refuted`) or a **condition** (a
debt the page must state). Most are conditions; `docs/src/computed-ratings.md` says which
faults compute a refutation, and that list changes only with the person's say.

## 4 — Run it over every argument

Add it to the report in `Testimony/Checks/Fallacies.lean` and to the module docstring's list.
Rebuild `arguments/` and read each argument's pinned report in `Checks/<Argument>.lean`. Every
new finding is read by hand against its line before the pin is moved: a finding that is wrong is
a bug in the check, fixed in the check and pinned as a near miss.

Report the findings whichever side they land on. A check that charges the argument's own
conclusion is working.

## 5 — Put it on the page and in the catalogue

- `docs/src/fallacies.md`: the catalogue row ("built"), and a section worked through on its
  cases, for both readers: the fault in plain words, the classic example, the near miss, and
  what the library found.
- Where a finding is declared beside a step (a declared finding, `Testimony.Semantics.Finding`),
  the chapter's prose says it in
  words, with the reader it charges and the reason.
- `standing-rules`: the discipline the check enforces, marked *Enforced*.

## Checklist

- [ ] Real instances found by hand (with `rhetoric-auditor`), on every side; a near miss.
- [ ] The question in one sentence; the data that answers it already in the library.
- [ ] Near miss, instance and edges pinned in `FallacyCases.lean`.
- [ ] Check returns what it found; finding fatal or condition, agreed with the person.
- [ ] Run over every argument; each new finding read by hand; pins moved with reasons.
- [ ] Catalogue row and section; chapter prose; `standing-rules`.
