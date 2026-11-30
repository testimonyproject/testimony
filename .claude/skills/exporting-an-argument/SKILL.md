---
name: exporting-an-argument
description: Use when a Testimony argument should be readable by a program as well as a person — adding a kind of item to the JSON export, changing what a kind carries, moving the schema version, or reading an argument's `<slug>.json` downstream. Covers what the export holds, how it is written beside the page from the same harvest, how cases pin it, and what counts as a breaking change.
---

# Exporting an argument

Every argument is written three times from one harvest: the page (Markdown),
the PDF (LaTeX) and the export (JSON, `Testimony/Logic/Export.lean`).
`Testimony.Tools.Pages.render` hands the same item list to all three, so they
cannot list different things. `lake exe argdoc` writes the export beside the
page, at `docs/src/arguments/<slug>.json`, and the site serves it at
`arguments/<slug>.json`. Like the pages, it is generated and never committed.

## 1 — What the export holds

The module docstring of `Testimony.Logic.Export` is the format's manual; read it
first. In brief, version `testimony-argument/1` holds:

- `schema` and `namespace`;
- `claims`, numbered as the page numbers them, each with its `label`, `kind`
  and `source` (`rating`, `tradition`, `cites`);
- `items`, every declaration on the page in order, each with `kind`, `name` and
  `doc`. A pair's `standing` reads first to second: `wider` means the first
  allows every row the second allows, and more. A `package` and a `line` give their formulas over the claims' numbers
  (`c3 → c5`). A `table` gives every row. A `standings` item gives each
  position's tests, the rows some position allows, and each pair's `standing`
  with the rows where it parts. A `dispute` gives its parties.

Other kinds give only `kind`, `name` and `doc`. Meanings, verdicts with their
witnesses, and the remaining kinds are the next versions' work.

## 2 — Adding what a kind carries

1. Start from what a program would ask of the kind, in one sentence ("which
   positions does this dispute force?").
2. Add the fields in `Export.item`, built from the same view the renderers use
   (`TableView`, `StandingsView`, and so on), never recomputed beside them.
3. Pin them in `Testimony/Checks/ExportCases.lean` with `#guard` on the
   fixture (`Testimony.Checks.Fixture`), so a renamed field or a row numbered
   from 0 fails the build.
4. Say what the field holds in the module docstring and in
   `docs/src/logic.md` ("Publishing the argument itself").

## 3 — Changing the format without breaking its readers

Adding a field, or giving a kind data where it had none, keeps the version.
Removing or renaming a field, or changing what a value means (a row's numbering,
a standing's word), moves `schema` to the next version, in the same pull
request, with the change said in its description.

## 4 — Reading it downstream

Take sola fide: `arguments/sola-fide.json`. The item named `thiefAndBaptism`
has kind `standings`. Its `pairs` give Trent against Rome today as `wider`
(Trent allows every row Rome today allows, and more), and Trent against
Westminster as `overlapping`, with Westminster alone allowing rows 13 and 45
(`secondAlone`). A program can compare those pairs across arguments
without reading Lean or prose. What each standing means in logic is proved in
`PositionTable.standing_sound`.

## Checklist

- [ ] The program's question, in one sentence.
- [ ] Fields built in `Export.item` from the renderers' own view.
- [ ] Pinned in `ExportCases.lean`; the docstring and `logic.md` updated.
- [ ] `schema` moved if a field was removed, renamed or changed in meaning.
- [ ] `scripts/generate-docs.sh` run, and the `.json` read beside the page.
