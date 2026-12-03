---
name: encoding-an-argument
description: Use when adding a new argument to the Testimony library, encoding a theological or exegetical claim as a machine-checkable ArgumentPackage, or adding a rival reading to an existing argument. Covers atom design, scripture bundles, lines of reason, rival packages, the establish and refute_with tactics, load-bearing-premise results, and when to split an argument into a directory.
---

# Encoding an argument

## Who reads the result

A theologian or a lay Christian, reading the generated page — not a logician
reading the Lean. Every atom label, docstring, line name and result name ends up
on that page, so write each for that reader:

- an atom's docstring says what the claim is, in a sentence someone could
  quote in a sermon or a seminar — the verse, the reader, the Greek word;
- a result's name says what it establishes (`trent_on_revelation_indefensible`,
  not `thm3`), and its docstring says exactly what it claims, its limits stated
  inside that claim rather than in an "it does not show" sentence;
- a result is worth adding only if it answers a question that reader asks. See
  "Explaining a result" below for which certificate answers which question.

If this is your first encoding, read `examples/HelloWorld.lean` first: four
claims, one line of reason, one rival and two results, the smallest complete
argument, and `docs/src/hello-world.md` explains it symbol by symbol. If the
person you are working with does not write Lean, load
`working-with-a-contributor` too; it says what to read back to them before you
start.

## What a complete line of reason has

Encode whole lines, never fragments to be finished later. A line is complete when every one of
these is in the same pull request:

1. **Each claim** has a docstring a reader could quote, a citation (`cite`) at a verified place,
   and a **meaning** in `Meanings/<Argument>.lean` (`encoding-meanings`). Every Greek or Hebrew
   word in it is in the glossary.
2. **The step** names who draws it (`inference`), or is the library's proposal with a
   rationale, and is rated by the rule: `disputed` when a cited reader grants its grounds and
   denies its conclusion, with that reader's reason quoted.
3. **Any condition the step needs**, such as a word keeping its sense between the texts it
   joins, is a premise of its own, cited and rated (`#check_conditions` fails without it).
4. **The rival** is a line too, in its holders' words, complete by the same standard.
5. **The meeting** of the two: a dispute with its verdict, and a `Because` for the defeat the
   prose explains (`encoding-a-dispute`); a dilemma if the rival's claim has two readings
   (`encoding-a-dilemma`).
6. **Its place in time**: the work each voice comes from, dated, and the line told in the order
   the voices spoke (`historical-framing`).
7. **Its page**, read after generating, for the lay reader and the theologian.

The `standing-rules` skill lists every discipline the line is reviewed against.

## Before writing any Lean

Get these from the source literature, not from memory:

1. **What is the conclusion**, stated as one sentence.
2. **Which texts** the argument appeals to, with chapter and verse.
3. **Which interpretive premises** it needs — and specifically, **which one is
   disputed**. Nearly every argument in this library has exactly one hinge.
4. **Who holds the rival position**, and what they deny. You need a real
   citation for the rival, not a characterisation.

If you cannot name the rival's source, stop and find it. A strawman rival makes
the whole encoding worthless.

## 1 — the atom type

One constructor per atomic claim, each with a docstring saying what it asserts.
There is no limit on how many: entailment is settled by backward chaining and
refuted by named countermodels, neither of which enumerates valuations. There
*is* a structural budget — see "Keep steps Horn" below.

```lean
inductive Claim
  /-- Romans 3:28 teaches justification by faith apart from works of the law. -/
  | romans3_28
  /-- Paul's ἔργα νόμου denotes human works in general, not Jewish covenant
  boundary markers. **The disputed premise.** -/
  | worksOfLawMeansWorksGenerally
  /-- Salvation is received through faith. **Third part of the conclusion**,
  the one the apocalyptic reading denies. -/
  | salvationThroughFaith
deriving DecidableEq, Repr
```

Include the atom the *rival* needs, and the atom the strongest *objection*
needs. Sola scriptura encodes its own self-refutation objection; that is the
standard, not a special case.

Name atoms as passage + claim: `romans3_28`, `timothy3_16GodBreathed`.

## 2 — the citation function

Total, so an uncited atom does not compile.

```lean
def cite : Claim → AtomMeta
  | .romans3_28 =>
    { label := "Romans 3:28 teaches justification by faith apart from works of the law"
    , kind := .textual
    , source := { primary := .scripture [{ ref := .verse ⟨.romans, 3, 28⟩ }]
                , supporting := [.work calvinInstitutes (.sectionRef "III.xi.19")]
                , tradition := .reformedProtestant
                , confidence := .wellSupported } }
```

`kind` is `textual` (what a text says), `linguistic` (what words mean),
`historical` (what happened), `theological` (what doctrine holds), or
`interpretive` (how a passage is read). Mark a disputed premise
`confidence := .disputed` — especially when it is the hinge.

Where packages disagree about an atom, give each its own `cite`, sharing a
`baseCite` for the atoms they agree on. That way each package's manifest cites
the people who actually hold its premises.

See the `adding-a-citation` skill for new bibliography entries.

## 2b — the meanings

`means` in `arguments/TestimonyArguments/Meanings/<Argument>.lean` is total over the atoms, as
`cite` is, so a new atom does not compile without a meaning. Give it a real one, not `opaque`:
the `encoding-meanings` skill says how to choose the form, grow the shared vocabulary by the
word you need, write a definition in an article when a join depends on a word's meaning, and
re-pin coverage and joins. A new argument registers its `HasMeanings` and `HasJoins` instances
in the same pull request; `#check_meanings` fails the build without them.

## 3 — the lines of reason

An argument is a small number of *lines of reason*, not a heap of premises.
Each is a `Line`: its own grounds, the single step licensing them, and what it
delivers.

```lean
def paulineLine : Line Claim :=
  { name := "Pauline strand (ἔργα νόμου)"
  , grounds := [p .worksOfLawMeansWorksGenerally]
  , step := paulineToFaithAlone
  , delivers := p .justificationByFaithAlone }
```

`grounds` are the premises the line contributes *of its own*. What several
lines rest on in common is passed separately, because it belongs to no single
strand.

Build the package with `caseOf lines shared closing`, which lays out every
line's grounds first, then the shared premises, then every line's step, then
the steps that close the argument:

```lean
def reformed : ArgumentPackage Claim :=
  { name := "Reformed (sola fide)"
  , cite := reformedCite
  , premises := caseOf [paulineLine, dominicalLine] sharedGrounds closingSteps
  , conclusion := solaFide   -- ⋀ of the three parts, so rivals can hold some
  , conclusionLabel := "salvation by grace, not by works, through faith" }
```

A single line that concludes exactly what it delivers can skip `caseOf`:
`someLine.asPackage cite "the label"`.

Write a step's docstring as the build-up a reader follows: each claim it needs,
in words with its text, in the order the step lists them, and then what they
give. The generated page sets the step the same way below the docstring. The
`literate-style` skill has the order to follow and an example.

## 3b — the packages, rivals first

Write the rival before proving anything. It is far too easy to build a
strawman once you have a proof you like.

`p c` (for `.atom c`) and `notP c` (for Foundation's `∼(.atom c)`) are generic
over the atom type and come from `Testimony.Logic.Notation` — do not redeclare
them in the argument module. Use `p`, `notP`, Foundation's connective notation
(`➝`, `⋏`, `⋎`) and `⋀ [...]` for multi-premise inference steps — never the
raw `.imp`/`.and` constructors, which the truth lemmas are not indexed under.
A rival typically shares the prooftexts and the inference steps, denying one
premise.

For a fulfilment argument, `conclusionLabel` must be
`fulfillmentLabel person criterion` so a `SatisfactionWitness` can be built.

## 4 — the theorems

Every definition a proof must unfold — the package, its lines, its steps, any
shared premise list — is tagged with the argument's unfold set where it is
written, and every proof names the set:

```lean
/-- The Reformed position: ... -/
@[solaFideDefs]
def reformed : ArgumentPackage Claim := caseOf [...] sharedGrounds closingSteps

@[headline]
theorem reformed_establishes : Establishes reformed := by
  establish [solaFideDefs]

#print axioms reformed_establishes
```

A new argument declares its set in `arguments/TestimonyArguments/Attr.lean` (Lean will not let a
module use a simp set it declares itself), adds a module of its checks,
`arguments/TestimonyArguments/Checks/<Argument>.lean` (copy another's; the build prints each report
to pin), imports it in `arguments/TestimonyArguments/Checks.lean`, and adds its title to the
catalogue in `arguments/TestimonyArguments/Tools/Catalogue.lean`, with `draft := true` while it is
open for review (its pages then say so; take the mark off when the review is done). If
`establish` fails with a definition still folded up in the hypothesis, that definition is missing
its tag — add it. The failure is loud, which is the point: nothing here can succeed vacuously.

### Keep steps Horn

`establish` proves by backward chaining (SLD resolution, via `solve_by_elim`)
over the premises read as Horn clauses, and **fails** if they are not Horn —
there is no silent fallback. That needs every inference step to be

- a **conjunction of literals** (atoms, or `notP` atoms) as antecedent, and
- an **atom, or a conjunction of atoms**, as consequent.

Everything in the library is written this way, and it is the natural shape of a
line of reason: *these grounds, therefore that*. What leaves it:

- **A disjunction** in a premise or consequent. Where two routes reach a claim,
  write two lines rather than one step with `⋎`; `caseOf` already treats lines
  as alternatives.
- **An implication inside an antecedent**, `(A ➝ B) ➝ C`. State `A ➝ B` as its
  own step instead.
- **A negated consequent** is fine in a premise (`sandersLine` delivers
  `notP`), and so is a negated conclusion — of an atom, or of a conjunction, as
  a rebuttal of `solaFide` is. A conclusion that is a disjunction is not Horn.

When `establish` fails, check the tags first: an untagged definition looks the
same as a non-Horn step. If a step genuinely cannot be Horn,
`establish_by_search` proves it with `tauto`, and the call site then says the
cost was accepted. That cost compounds: `tauto` case-splits on every
implication in the context, so each added step multiplies the work.
Splitting `SolaFide`'s closing step in three once took a proof to twenty times
the default heartbeat budget under `tauto`; on the Horn path the same split
costs about two thousand heartbeats, a hundredth of the budget. Never raise
`maxHeartbeats` to get an argument through; ask which step stopped being Horn.

Two further economies:

- **Weakening for inert premises.** A package that adds premises no step reads —
  `criticalAuthorship`, `finnish` — establishes by `entails_of_subset` from the
  package it extends. That is cheaper than re-proving, and it states *why* the
  premises are not load-bearing.
- **Leave out lines a result does not ask about.** A package asking whether one
  strand carries the argument alone (`paulineStrandOnTheCritics`) should not
  carry the other strands' steps with their grounds removed.

To refute, **name the rival's reading** and check it. The valuation is the
rival's position written down, so name it after that position:

```lean
def tridentineReading : Valuation Claim := fun a =>
  match a with
  | .salvationNotByWorks => False
  | .justificationIsForensicOnly => False
  | _ => True

@[headline]
theorem tridentine_not_establishes : ¬ Establishes tridentine := by
  refute_with tridentineReading [solaFideDefs]
```

`refute_with` takes an **identifier**, so the countermodel has to be a named
definition. An inline valuation will not typecheck, which is the style rule
made mechanical.

**Never hand-write the `simp only` recipe these tactics replace.** A
hand-written proof has to name the semantics, and naming it wrongly is silent:
`Formula` is also an abbreviation in `Testimony.Logic`, so a proof saying
`Formula.Boolean.val` resolved the wrong namespace, `simp` did nothing, and the
proof fell back to `sorryAx` — with a successful build that only
`lake exe axiom-audit` catches. The tactics name Foundation's truth lemmas
once, inside a macro quotation, where a call site cannot reach them.

`@[headline]` marks a result the library claims; rule L6 requires the
`#print axioms` line after it.

## 5 — the load-bearing result

The most valuable thing an encoding produces. Drop the premise from the line
that contributes it, with `Line.onGrounds` — never by filtering a premise out
of an existing package, and never by retyping the premise list, where a reader
cannot see which premise went.

Where an argument has independent routes to its conclusion — as sola fide
does, through Paul, through Jesus' words in Luke, and through Peter at the
Jerusalem council — no disputed premise will be load-bearing on its own. Check
each separately, then all together; the interesting result is usually that only
the *disjunction* carries the argument. Adding a strand changes which
combinations are decisive, so re-check the joint results too, and state what
the new strand changed as a result of its own.

```lean
@[solaFideDefs]
def reformedWithoutSozo : ArgumentPackage Claim :=
  { reformed with
    name := "Reformed, minus the dominical lexical premise"
    premises :=
      caseOf [paulineLine, dominicalLine.onGrounds [p .luke7_47LoveIsEvidence], apostolicLine]
        sharedGrounds closingSteps }

@[headline]
theorem sozo_not_load_bearing : Establishes reformedWithoutSozo := by
  establish [solaFideDefs]
```

## 5b — explaining a result

Proving that a position holds, or that a dispute ties, answers *whether*. A
reader asks *why*, and the library has a checked answer for each form of the
question. Reach for them before writing prose that explains by hand.

| The reader asks | Build | Module |
|---|---|---|
| Where exactly do these two part? | `Because P R` — the crux, and the core of `R` it breaks | `Logic.Because` |
| What would an opponent have to give up? | `OpponentsBurden` — the minimal sets of readings | `Logic.Burden` |
| What if the rival's claim means something else? | `Dilemma R` — every reading, each answered | `Logic.Dilemma` |
| What does the dispute decide, and why? | a `Verdict` — the claim with its checked witness | `Logic.Verdict` |
| What if only these parties were heard? | a hearing — `D.restrict` with its own verdicts | `Logic.Dispute` |
| What does the claim say in every case? | a `TruthTable` — the terms, each construction, the texts as tests, every row checked | `Logic.TruthTable` |

The sola fide argument uses all five: `whereTrentPartsFromPaul`,
`whatTrentsDefinitionClaims`, and the hearings in `SolaFide/Hearings.lean`. The
`encoding-a-dispute` skill covers disputes, verdicts, `Because` and burdens in
order; `encoding-a-dilemma` covers dilemmas; `historical-framing` covers dated
exchanges and hearings limited to a year; `extracting-a-truth-table` covers
tables.

## 6 — read the manifest

```lean
#eval reformed.manifest.map (fun m => m.label)
#eval reformed.scriptureOnlyAtoms.map (fun m => m.label)
```

If `scriptureOnlyAtoms` is non-empty, the argument grounds a reading in
Scripture with no scholarly support. (A `.textual` claim, which only reports
what a passage says, is never listed.) The build refuses it: `#check_readers`,
run in the argument's checks module, fails on every such claim and on every
line of reason whose step carries no `inference`. Each has two ways out. Cite a
reader who holds the reading or draws the step, at a verified location; or,
when the literature was searched and no one does, mark it the library's own
with `Reference.proposal` and a rationale saying what is assembled and why. Do
not attach an irrelevant commentary to get past it, and do not mark a step
proposed that a cited author in fact draws.

## 7 — the module docstring

State the dispute in prose before any code: what the argument claims, where it
is contested, and what the strongest objection is. Then let the files build the
case up from its claims, as `literate-style` describes. `BornOfAVirgin.lean` is the
model. A reader should be able to understand the disagreement without reading
the Lean.

## 7b — one file, or a directory

Start in one module. When it approaches ~500 lines, split it, keeping the root
module as imports plus the module docstring:

| File | Contents |
|---|---|
| `Atoms.lean` | the `Claim` atoms, and any recurring `Source` values |
| `Sources.lean` | `cite` |
| `Lines.lean` | the inference steps and the lines of reason |
| `Packages.lean` | the positions and the variants |
| `Results.lean` | the `@[headline]` results |

Dependencies run in that order, so there are no cycles. `BornOfAVirgin/` and
`SolaFide/` are the worked examples. Rule L5 counts packages across the whole
directory, so splitting cannot lose the rival.

Anything shared with *another* argument goes further out: passages and citation
bundles in `Testimony.Scripture`, `Person` values in `Testimony.People`. Check
`Testimony.Scripture` before writing a passage literal — the passage may
already be named, and a bundle such as `virginConceptionNarratives` or
`bethlehemBirthNarratives` may already collect the verses you want.

## 8 — verify

Run all four tiers — see the `checking-the-build` skill. Tier 3 is what catches
a `decide` that silently failed.
