# Encoding arguments

> This page assumes you are writing an encoding. If you are here to *review*
> one — which is the contribution this project most needs, and needs no Lean —
> start with [Reading the logic](./reading-the-logic.md) instead.
>
> If you are writing, the [Pedagogy](./style-guide.md#pedagogy) rule applies to
> everything below: assume a reader who knows the theology and not the logic,
> and elucidate or link rather than leaving a notion to be inferred.


## How entailment is settled

An argument is a list of premises and a conclusion, both formulas over cited
atoms. Two questions get asked of it, and they are answered by different means.

**Does the conclusion follow?** Once a package is unfolded, what is left is
almost always a *Horn* problem: facts, and inference steps from a conjunction of
literals to an atom or a conjunction of atoms. Horn entailment is decidable in
linear time (Dowling and Gallier, 1984), and backward chaining over Horn clauses
— SLD resolution, Prolog's procedure — is what `establish` runs, as Lean's
`solve_by_elim`, after currying each step with `and_imp`, splitting conjunctive
heads with `imp_and`, and currying a negated conjunction with `not_and` — the
shape of a goal that rebuts a conjunctive conclusion, which the sola fide
dispute needs. If that leaves the goal open, `establish`
fails rather than silently searching; `establish_by_search` runs Mathlib's
`tauto`, a general classical search whose cost is exponential in the number of
inference steps, for a step that genuinely cannot be Horn. No result in the
library needs it. Both produce ordinary proof terms, so the trust base is
unchanged.

`Entails` is a thin local wrapper; the relation it names is not this library's.
It is Foundation's logical consequence, `T ⊨[M] φ`, at this library's premise
lists:

```lean
def premiseSet (prems : List (Formula α)) : Set (Formula α) := {φ | φ ∈ prems}

def Entails (prems : List (Formula α)) (concl : Formula α) : Prop :=
  premiseSet prems ⊨[Valuation α] concl
```

**Why two shapes.** Consequence is about a *set* of premises — order and
repetition make no difference to it, and Foundation states it over `Set F`
accordingly. A package's premises are a *list*, because `manifest` is computed
by walking them and `Set F` is `F → Prop`, which cannot be walked. The
generated assumption manifest, the atom legend and the numbered derivation on
every argument page all depend on that walk. `premiseSet` is the one step
between the two, and `entails_iff` states the relation back in the
`∀ φ ∈ prems` form every result is written in.

Borrowing rather than restating is what makes Foundation's own results
available: monotonicity, the relation between consequence and satisfiability,
and compactness are inherited rather than re-proved. A definition of entailment
written locally could be subtly wrong, and every result in the catalogue would
inherit the error while each one still looked correct.

**Does it fail to follow?** Name a countermodel — a valuation satisfying every
premise while falsifying the conclusion:

```lean
theorem not_entails_of_countermodel
    (w : Valuation α)
    (hsat : ∀ φ ∈ prems, w ⊧ φ)
    (hfail : ¬ w ⊧ concl) : ¬ Entails prems concl
```

Checking a named valuation is linear. Searching for one is not, which is why
the library asks the author to supply it.

That turns out to be a feature rather than a chore. "A countermodel exists"
tells a reader nothing; a named valuation **is the rival's reading, written
down**. So countermodels here carry the rival's name — `nppReading`,
`tridentineReading`, `criticalReading` — and a reader can inspect what the
opposing position actually commits to.

### There is no atom budget

An earlier version decided entailment by exhaustive truth table, which cost
`2^n` and forced a twelve-atom cap on every argument. Both are gone. An
argument tracing a theme across the canon may use as many atoms as it needs.

### What was rejected, and why

**`bv_decide`**, Lean's SAT-solver tactic, is fast and unusable here. It emits
a per-theorem native axiom:

```
'bvtest' depends on axioms: [propext, Classical.choice, Quot.sound,
                             bvtest._native.bv_decide.ax_1_5]
```

That is an external solver's certificate entering the trust base. For a library
whose claim is that every assumption is declared, it is not a trade worth
making, and `axiom-audit` would reject it.

**Foundation's proof calculi** supply soundness and completeness metatheorems
for the Tait calculus, but no executable decision procedure, so they cannot
discharge a goal.

**A hand-rolled pruning search** was written and then deleted once `tauto`
proved to handle the same goals with less machinery and no new proof
obligations.

**`tauto` alone** was the recipe until the arguments outgrew it. It case-splits
on every implication in the context, so each inference step added to a case
multiplies its cost however simple the step is: splitting `SolaFide`'s closing
step in three took `reformed_establishes` to twenty times the default heartbeat
budget, and the argument was carried with two closing steps until the recipe
changed; it now has the three, and `reformed_establishes` takes about two
thousand heartbeats. On four `SolaFide` goals with no heartbeat limit, `tauto`, `simp_all`
and `aesop` each failed to finish in fifteen minutes; Mathlib's `itauto`
(Dyckhoff's G4ip, *J. Symbolic Logic* 57(3), 1992), complete for intuitionistic
logic, took six. The Horn path takes four seconds — about two thousand
heartbeats a goal where `tauto` took about four million — because it is the
procedure the goals' shape calls for. It is also
constructive where `tauto` is classical, so every `Establishes` result now rests
on `propext` and `Quot.sound` alone; `Classical.choice` remains in the trust
base only for the dispute results, which come from the Dung semantics.

### Why a faster recipe cannot have made a result wrong

Speed is not correctness, so the change of recipe was checked, not assumed.
The argument rests on how Lean is built, and each part of it was then verified
on the library itself.

**The recipe is not in the trust base.** Lean follows the LCF architecture: a
tactic does not certify anything, it constructs a proof term, and the kernel
checks that term against the theorem's statement. A tactic can fail to find a
proof; it cannot make the kernel accept a false one. What `establish` proves is
`Establishes pkg`, which unfolds to Foundation's *semantic* consequence — every
valuation satisfying the premises satisfies the conclusion — so a successful
`establish` is a kernel-checked proof of exactly that, whatever algorithm found
it. What is trusted is the kernel, the axioms each result reports, and the
statements themselves. The three checks below cover what is not already
covered by the kernel.

**Every statement is unchanged.** The change touched no argument module: in
`Testimony/Logic` it rewrote the tactic macros and two comments. To make that
mechanical rather than argued, the commit before the change (`5cb6bc0`, still
on `tauto`) and the commit after were both built, and every `Testimony`
declaration was printed with its fully elaborated type — and, for definitions,
its value — under `pp.all`, so that no notation could hide a difference. Of the
2,429 declarations that existed before, all 2,429 are identical. The only
differences are four additions: the syntax of `establish_by_search`,
`establish_unfold` and `horn_close`, and the sanity theorem
`establish_by_search_proves_cases`. So every result states what it stated
before, over the same definitions; only proof terms changed.

**The kernel re-checks every proof.** `scripts/kernel-replay.sh` runs
`leanchecker`, which replays every declaration of all 53 `Testimony` modules
through the kernel, into the environment as it stood before each module,
independently of the elaborator and of every tactic. It passes, and runs in CI
after the axiom audit. The audit
itself reports every `Establishes` result resting on `propext` and `Quot.sound`
at most — no `sorryAx`, no `Classical.choice`.

**It proves nothing the library refutes.** For every result of the form
`¬ Establishes pkg`, `establish` is run on `pkg` with its argument's unfold set,
and must fail with `horn_close`'s message. The set is the one the refutation's
own proof unfolds — `refute_with` evaluates the countermodel on every premise,
which it cannot do through a folded definition — so a failure is the entailment
failing and not a definition left folded. This was a manual check; it is now
`#check_refutations` (`Testimony.Checks.Refutations`), which finds the
refutations itself; the arguments package runs it over every argument in its
`lake build`, so CI runs it on every change.
`Tactic.lean` pins the same check on affirming the consequent, the canonical
invalid inference.

What the change does *not* claim is completeness beyond Horn: SLD resolution is
complete for Horn clauses, and `establish` fails — it does not silently succeed
or fall back — on anything else. A failure is never read as a refutation; that
is what countermodels are for.

## Rendering an argument as logic

`lake exe argtex`, run in `arguments/` as every generator below is, writes
`docs/latex/arguments.tex`: every package set the way
a logic paper would set it — a legend of numbered propositional variables with
each one's claim, classification and source, then the premises and conclusion
in ordinary notation. It writes each argument again on its own, as
`docs/latex/arguments/<slug>.tex`, so one argument can be printed and read
without the rest.

```sh
cd arguments && lake exe argtex
cd ../docs/latex && tectonic arguments.tex    # or xelatex / lualatex
cd arguments && tectonic sola-fide.tex        # one argument on its own
```

A Unicode engine is required: the claims contain Greek and Hebrew. Citations
render as live `\cite` commands against the generated `references.bib`.

Under its title a document gives a date and a version, and it ends with "How
this edition was made": the steps to make it again from the commit it names.
Both come from an `edition.def` beside the document, which
`python3 scripts/edition.py docs/latex docs/latex/arguments`, run at the root,
writes from git. Without it the document says it is an unrecorded copy.

Atoms are numbered rather than named, which is the usual convention and the
point of rendering at all. It separates an argument's *shape* from its content.
So that the reader need not turn back to the legend at every row, each variable
links to its row there, and a derivation puts its claims into the legend's
words: a premise that is a claim, which the position holds; a step, by what it
*would give* — unless that is the conclusion — whether or not the position holds
what the step needs; and the turnstile row, by the conclusion *at issue*,
whether or not the premises reach it. Inside a package's derivation, a claim met
only inside a step is left to its link, because the rows above it have said the
claims the position holds.

A step that stands on its own, as each line of reason does under its docstring,
is set the other way round: built up from its claims, so that a reader meets
each one in words before the formula joins them. Each claim the step needs gets
a row with its label, its rating and its source; then, after the "therefore"
sign (∴), what they give; then the formula, as a summary of what was just read.

```
If each of these holds,
(1)  P₂  Romans 3:28 teaches justification by faith apart from works of the law
         — well supported: Rom 3:28; Calvin, Institutes III.xi.19; Fitzmyer on Rom 3:28
(2)  P₃  Galatians 2:16 teaches that no one is justified by works of the law
         — well supported: …
  …
(5)  P₆  Paul's ‘works of the law’ means human works in general, not boundary markers
         — disputed: …
 ∴   P₂₅  Justification is by faith alone
In symbols, the step is (P₂ ∧ P₃ ∧ P₈ ∧ P₇ ∧ P₆) → P₂₅.
```

```
(17)  (P₂ ∧ P₃ ∧ P₈ ∧ P₇ ∧ P₆) → P₂₅  — would give: Justification is by faith alone
(18)  (P₁₇ ∧ P₁₈ ∧ P₁₉) → P₂₆  — would give: Faith is sufficient: whoever believes
      is saved
(19)  (P₉ ∧ P₁₀) → P₂₆  — would give: Faith is sufficient: whoever believes is saved
(20)  (P₂₀ ∧ P₂₁) → P₂₂  — would give: James 2:24 is compatible with Paul, using
      ‘justify’ in a different sense
(21)  (P₁ ∧ P₄ ∧ P₅) → P₂₇  — would give: Salvation is by grace, a gift and not
      wages owed
(22)  (P₁ ∧ P₄ ∧ P₅ ∧ P₂₂ ∧ P₂₄) → P₂₈  — would give: Salvation is not by works:
      no work is its ground
(23)  P₂₅ → P₂₆  — would give: Faith is sufficient: whoever believes is saved
(24)  (P₂₆ ∧ P₁) → P₂₉  — would give: Salvation is received through faith
  ⊢   P₂₇ ∧ P₂₈ ∧ P₂₉  — at issue: P₂₇ Salvation is by grace, a gift and not wages
      owed; P₂₈ Salvation is not by works: no work is its ground; P₂₉ Salvation
      is received through faith
```

That is sola fide as it stood with three strands; John's has since been added
(see the [sola fide page](./arguments/sola-fide.md) for the current listing).
Three strands reach the sufficiency of faith (`P₂₆`): Paul,
by way of `P₆` and `P₇` (Paul's ἔργα νόμου ("works of the law"), and πίστις Χριστοῦ ("faith in
Christ" or "faithfulness of Christ") read as faith in Christ) to justification by faith alone (17),
and from there to `P₂₆` (23); Jesus' words at Luke 7:50, by way of `P₁₈` and `P₁₉` (σῴζω ("save" or
"healed") there, and 7:47 read as love evidencing forgiveness) (18); and Peter at Acts 15, by way of
`P₁₀` (the yoke of 15:10) (19). That redundancy — the reason no strand's disputed premise
carries the argument on its own (`lexical_premises_jointly_load_bearing`) — is
visible on the page before you read a word of the legend. So is the split in
the conclusion, one step per part: (21) reaches grace (`P₂₇`) from the texts
alone; (22) reaches "not by works" (`P₂₈`) from the same texts, the answer to
James (`P₂₂`) and scripture's consistency (`P₂₄`); only (24), "through faith"
(`P₂₉`), needs a strand (`P₂₆`).

The marks are there because the words are read as sentences. Unmarked, a step's
words in a rival's package would read as the rival conceding them, and the
turnstile's words under a refuted package as the conclusion reached. Nor is the
conclusion always a position's aim: the positions an argument sets side by side
are often asked about one thesis, which a rival may deny. Whether a package
reaches its conclusion is what its results say.

## Publishing what the library claims

`lake exe statusgen` writes the roadmap's status table from the environment:
every `@[headline]` declaration, with its statement as Lean states it and the
first sentence of its docstring, grouped by argument in source order.

```sh
lake exe statusgen           # rewrite the generated blocks in roadmap.md and maturity.md
lake exe statusgen --check   # CI: fail if a committed block is stale
```

It also writes the table on [how far each argument is checked](./maturity.md):
for every argument, how many claims have analysed meanings, how many lines of
reason the fallacy checks read and what they found, and how many joins the
shared ontology finds. The counts are made at build time by
`derive_maturity_table` (`Testimony.Checks.Maturity`), with the functions the
checks themselves use, so the page cannot say a check reaches further than it
does.

Nothing selects the rows. `@[headline]` already marks the results the library
claims rather than the lemmas supporting them, so the table is the tag's
contents; an argument whose results change moves the table, and one whose
namespace is new fails the build until it is given a heading in `sections`.
The prose around the block is written by hand, because *why* an argument is
worth making does not follow from its statements — and rule L9 checks that the
names that prose cites still exist.

## Publishing the argument itself

`lake exe argdoc` writes one page per argument under `docs/src/arguments/`, and
that page is the Lean file read back out: every module docstring in source
order, every `/-! ### … -/` section where the source puts it, and after each
docstring the declaration it introduces — a package as premises above a
turnstile, a line of reason as grounds and step, a result as Lean states it
with the axioms it rests on, a countermodel as the function it is.

```sh
lake exe argdoc            # rewrite docs/src/arguments/ and the SUMMARY block
lake exe argdoc --check    # CI: fail if a committed page is stale
```

`lake exe argtex` writes the same document for print, from the same harvest:

```sh
lake exe argtex                             # rewrite docs/latex/arguments.tex, and each argument's
cd ../docs/latex && tectonic arguments.tex  # ... and render it
```

The atoms are numbered **once for the whole argument** rather than per package,
so \\(P_{9}\\) means the same claim in the Protestant position and in the
Tridentine one and a reader can compare them. Only the setting differs between
the two: Markdown tables and MathJax on the site, `longtable` and live `\cite`
commands in the PDF. The formulas themselves are rendered once, by
`Testimony.Logic.Latex`, because what TeX wants is what MathJax reads. Both
settings give the reader what saves turning back to the legend: each variable
in a formula links to its row there, and a derivation puts its claims into the
legend's words (above), through the one function both renderers call. The
PDFs are typeset by CI and put beside the site: the book at `pdf/arguments.pdf`,
and each argument on its own at `pdf/arguments/<slug>.pdf`.

`lake exe argdoc` also writes each argument as data a program can read,
`docs/src/arguments/<slug>.json`, beside its page and from the same harvest, so
the two cannot list different things (`Testimony.Logic.Export`). Its `schema`
field names the format and its version, `testimony-argument/1`. It gives the
claims, numbered as the page numbers them, with each claim's rating, tradition
and citation; and every declaration of the page, with its kind, name and
docstring. A position gives its premises and conclusion, and a line of reason
its grounds, step and conclusion, each as a formula over the claims' numbers
(`c3 → c5`). A truth table gives every row; a table of positions gives each
position's tests, the rows some position allows, and how each pair stands with
the rows where it parts. Other kinds give their kind, name and docstring, and
their data waits on a later version. The site serves the file at
`arguments/<slug>.json`.

The practical consequence is for how you write docstrings. They are not
commentary for the next contributor; they are the page. A module docstring that
says what the dispute is *not* about, or which of two answers to an objection
the position takes, is read by whoever opens the argument on the site, and it
is the only prose about that argument anywhere — there is no hand-written page
to fall out of step with it.

## Lines of reason

An argument is not a heap of premises. It is a small number of *lines of
reason*, each resting on its own grounds, each licensed by its own inference
step, converging on a shared conclusion. `BornOfAVirgin` runs on four strands;
`SolaFide` on three.

A `Line` makes that structure a value rather than a remark in a docstring:

```lean
structure Line (α : Type) where
  name     : String
  grounds  : List (Formula α)   -- what this line contributes of its own
  step     : Formula α          -- the inference licensing what it delivers
  delivers : Formula α
```

and `caseOf lines shared closing` assembles a premise list from them — every
line's grounds, then the premises the lines hold in common, then every line's
step, then the steps that close the argument. Grounds before steps, so that the
material the case rests on comes first and the inferences that move it come
last.

This buys four things.

**Variants become differences.** "The scriptural reading minus the lexical
premise" is one line with one ground dropped, written as
`isaianicLine.onGrounds [...]`, instead of twenty premises retyped with one
missing — where a reader cannot see which one went and a slip in the other
nineteen is invisible. Every load-bearing result in the library needs such a
variant, so this is most of what the packages do.

**A line can be checked alone.** `Line.asPackage` turns one into an
`ArgumentPackage`, so `Establishes` applies to a single strand.

**A large argument survives being split.** Because the strands are values, they
can live in their own module: over about five hundred lines an argument becomes
a directory of `Atoms`, `Sources`, `Lines`, `Packages` and `Results`.

**Independent lines matter without being counted.** A case on three lines is
not three times as strong, and the library never says it is: three citations
of one premise are one premise, and a tally of allies is a popularity axis. What
independent lines change is what an opponent has to give up. `OpponentsBurden`
(`Testimony.Logic.Burden`) states it: the minimal sets of *readings* — line
steps, with every line's grounds still granted — whose rejection overturns the
case. It proves three things of the list, each decided by the engine and
checked by the kernel:

- each set overturns the case: reject its readings and the conclusion fails;
- each set is minimal: keep any one of its readings and the conclusion holds;
- there is no other way: every rejection that overturns the case contains one
  of the listed sets.

The last is what makes it a burden rather than a selection. It is checked over
every subset of the readings, which is exponential in the number of *lines* — a
handful — and never in the number of atoms.

**Name the burdens, too.** The certificate is for the logician; the reader of
the page is a theologian, who learns from "Paul's reading is not load-bearing"
stated as a result of its own, with a package they can read. So an argument
keeps its specific burdens as named variants, built with
`ArgumentPackage.rejecting` — the operation the certificate quantifies over —
and proves each from the certificate:

- `establishes_rejecting`: a named variant that leaves a reading of every set
  standing still holds (`paul_not_load_bearing`);
- `not_establishes_rejecting`, or `refute_with` and a named countermodel: a
  named variant that rejects a whole set fails
  (`works_witnesses_jointly_load_bearing`, where the countermodel is the world
  that opponent stands in);
- `rejecting_satisfiable`: every named variant has a model.

A named burden is then an instance of the computed one and cannot drift from
it, and the computed one guarantees that the named ones are not a flattering
selection. Name the readings too (`Reading.paul`), so the certificate's
statement reads as the corpora it concerns, and check each name against its
line. The page renders the sets with each reading's rating, so a reader sees at
once when overturning a case means rejecting a reading its rival itself makes.
`CanonicalWitness` is the worked example: `canonical_burden` finds exactly two
ways to overturn faith alone, and one of them runs through a reading Trent
affirms.

## Sharing scripture between arguments

Arguments overlap in the texts they read. `Testimony.Scripture` names the
passages once and collects the groups that travel together — the two infancy
narratives, the pair of Genesis verses calling Rebekah both עַלְמָה ("virgin" or "young woman") and
בְּתוּלָה ("virgin"), the Assyrian timeline of Isaiah 8–10 — as `List ScriptureCitation` bundles. A
bundle is a clique in the citation graph, and naming it means an argument cites
the evidence rather than assembling it:

```lean
| .maryConceivedAsVirgin =>
  { label := "Mary conceived Jesus while a virgin"
  , kind := .historical
  , source :=
      { primary := .scripture virginConceptionNarratives
      , tradition := .christianHistoricalGrammatical
      , confidence := .disputed } }
```

The module also holds the `Source` shapes several arguments build — `calvinHolds`,
`na28Apparatus`, `scriptureWithCalvin` — so that a premise cites a *claim* and
not a re-spelled citation.

## Writing an argument

An argument module has five parts.

**1. An atom type**, one constructor per atomic claim, each documented with
what it asserts:

```lean
inductive Claim
  /-- Romans 3:28 teaches justification by faith apart from works of the law. -/
  | romans3_28
  /-- Paul's ἔργα νόμου denotes human works in general. **The disputed
  premise.** -/
  | worksOfLawMeansWorksGenerally
  ...
deriving DecidableEq, Repr
```

**2. A total citation function.** Because it is total, an uncited atom does not
compile:

```lean
def cite : Claim → AtomMeta
  | .romans3_28 =>
    { label := "Romans 3:28 teaches justification by faith apart from works of the law"
    , kind := .textual
    , source := { primary := .scripture [{ ref := .verse ⟨.romans, 3, 28⟩ }]
                , supporting := [.work calvinInstitutes (.sectionRef "III.xi.19")]
                , tradition := .reformedProtestant
                , confidence := .wellSupported } }
  ...
```

**3. Packages — rivals first.** Writing the rival before proving anything keeps
the encoding honest; it is much easier to build a strawman after you have a
proof you like.

**4. Theorems**, tagged `@[headline]` and followed by `#print axioms`. To
establish, name the argument's unfold set:

```lean
@[headline]
theorem reformed_establishes : Establishes reformed := by
  establish [solaFideDefs]
```

To refute, name the rival's reading and check it:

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

To record that a premise set settles a question neither way — which is what a
parity reply does — name both readings:

```lean
@[headline]
theorem parity_leaves_the_canon_open :
    Independent canonUnderParity.premises (p .scriptureIsSoleInfallibleRule) := by
  leaves_open parityEstablishesNothingReading krugerParityReading
    [solaScripturaDefs]
```

`Independent prems φ` is `¬ Entails prems φ ∧ ¬ Entails prems ∼φ`, the semantic
counterpart of Foundation's proof-theoretic `Independent`. Use it in place of a
pair of `¬ Establishes` results over the same premises: one result cannot be
about two different propositions, and a pair can.

The bracketed set is only what to unfold. Each argument has one, declared in
`arguments/TestimonyArguments/Attr.lean`, and a definition joins it where it is
written —
`@[solaFideDefs] def reformed ...` — so a new definition is tagged once rather
than added to every proof that passes through it. An untagged one stays
folded, and `establish` reports the premises as not Horn. The generic half of
the recipe — `caseOf`, `Line.onGrounds`, `p`, `notP`, the list-membership
lemmas that turn `∀ φ ∈ prems` into a conjunction, and Foundation's truth
lemmas for the connectives — lives inside the tactics, in
`Testimony.Logic.Tactic`.

That is not tidiness. A hand-written proof has to name the semantics, and the
semantics used to be named by unfolding `Formula.Boolean.val`. `Formula` is an
abbreviation in `Testimony.Logic` as well as a structure in Foundation, so a
proof written inside an argument module resolved the wrong one, `simp` did
nothing, and the proof term fell back to `sorryAx` — with a successful build.

Formulas are now written in Foundation's own notation — `➝`, `⋏`, `⋎`, `∼`,
and `⋀` for the conjunction of a list — so the recipe reaches for Foundation's
own `@[simp]` truth lemmas, one per connective, rather than reconstructing them
by unfolding the definition of the semantics. Those lemmas live in Foundation's
namespaces and have no ambiguous siblings here: name one wrongly and it is an
unknown identifier, not a silent no-op. `refute_with` also takes an identifier
rather than a term, so a countermodel must be a named definition.

**5. The load-bearing results**, where there is a disputed premise. Drop the
premise from the line that contributes it:

```lean
def reformedWithoutSozo : ArgumentPackage Claim :=
  { reformed with
    name := "Reformed, minus the dominical lexical premise"
    premises :=
      caseOf [paulineLine, dominicalLine.onGrounds [p .luke7_47LoveIsEvidence], apostolicLine]
        sharedGrounds closingSteps }
```

Then ask whether the argument survives. Where an argument has **independent
strands**, as sola fide has three, no strand's disputed premise is load-bearing
alone — only their disjunction is, and that is the more interesting result.

## Disputes

Every result above is about one package. A **dispute** is about several: which
of them defeats which, and which survive together. `Testimony.Logic.Framework`
is Dung's abstract argumentation, over any relation; `Testimony.Logic.Dispute`
makes the nodes argument packages and derives the relation from entailment.
`Arguments/BornOfAVirgin/Dispute.lean` is the worked example.

**Nothing about the relation is stipulated.** One package *attacks* another when
its premises entail the negation of one of the other's premises (`UnderminesOn`),
of its conclusion (`Rebuts`), or of a claim one of its steps delivers
(`RebutsStep`). The third is a derived attack, and it is gated twice: the
denied claim must be the head of one of the attacked package's own steps, and
that package must entail it. A package answers for what it assumes, what it
concludes and what it derives on the way — not for every consequence of what
it holds, which would make every attack mutual. An attack is a *defeat* unless
the cited confidences block it: a position's strength is its weakest link — the lowest
rank among its premises, inference steps included — and an attack fails only
when what it attacks is strictly stronger. A denied atom ranks `disputed`,
because the citation rates the claim, not its denial. A step ranks at the
citation in its line's `inference` field, and `Dispute` refuses a node without
one: rate a step `disputed` when a cited source grants its grounds and denies
its conclusion. Leaving steps unrated would let the placement of a contested
move — atom or step — decide who prevails.

**What a party holds includes what its claims mean.** Every attack is decided over a
package's premises *and* its argument's meaning postulates (`ArgumentPackage.held`;
[computed ratings](computed-ratings.md#meaning-postulates)). Two claims the atom type keeps
apart, but whose meanings exclude each other, cannot be held together by either party. In
the James dispute, the Reformed harmony ("James 2:24 is compatible with Paul") and the
renewal reading ("James's δικαιόω [justify] is Paul's") defeat each other for that reason alone. The
postulates are the same for every party and are not ranked, so they cannot favour a side or
change a strength. A node must hold together with them. `establish` does not use them:
they could only add entailments, and `Testimony.Checks.Postulates` shows that no
non-entailment the library states — no `¬ Establishes`, `¬ Entails` or `Independent` result —
is undone by them.

Why confidence at all: without it, premise attacks between classical arguments
are always mutual, and Dung's semantics reduce to a consistency check (Cayrol,
1995). The consequence is that **ratings become premises** of every dispute that
uses them, and a rating change can reverse a result. Say so in the module
docstring, and say which rating decides the outcome.

Encoding a dispute has three steps.

**1. Every node is an argument.** `Dispute` requires each node's premises to be
satisfiable and to establish its conclusion — a node with contradictory premises
would attack everything. A reply written with `Line.onGrounds` keeps the
objection's conclusion and so is not a node; write the reply as its own `Line`,
with what it concludes as `delivers`.

**2. State the table, and let the engine check it.** Write down who defeats
whom as a table over the parties, give each party's strength, and prove the
dispute's relation equal to the table. Every cell is computed from the
premises and checked by the kernel — the defeats and the absences alike:

```lean
prepare_clauses isaiahDisputeClauses for isaiahDispute

theorem isaiahDispute_defeats : ∀ i j, isaiahDispute.defeats i j ↔ partyDefeats i j := by
  intro i j
  refine Horn.defeats_iff_of_prepared (partyNode_strength i) (partyNode_strength j)
    (isaiahDisputeClauses.spec i) (isaiahDisputeClauses.spec j) ?_
  cases i <;> cases j <;> horn_certify
```

`Horn.defeats?` (`Testimony.Logic.Horn`) decides each pair by asking whether
formulas can all hold together: `a` undermines `b` on `φ` exactly when `a`'s
premises and `φ` cannot, rebuts it exactly when `a`'s premises and `b`'s
conclusion cannot, and rebuts it on the step `p ➝ ψ` exactly when `b`'s premises
and `ψ`'s negation cannot, nor `a`'s premises and `ψ`. A rebuttal on a step is
weighed as a rebuttal of the conclusion is, against the attacked package's
weakest link: a claim a package derives on the way is no better protected than
the claim it derives at the end. Weighing it against the step's own rating
instead would let a well-rated inference shield a poorly-rated premise it
needs — as it once shielded both Trent's definition and Campbell's
deliverance, and with them the sola fide verdicts that rested on the gap.
It translates the premises to clauses — atoms, denied atoms,
and steps from a conjunction of literals to an atom, a conjunction or a
contradiction — and decides them by unit propagation. Each answer carries its
evidence: *satisfiable* only once a candidate model has been checked against
every clause, *unsatisfiable* only when a clause is violated by atoms every
model must have. So the procedure can fail to decide — a formula with a
disjunction has no clauses, and it answers *unknown* — but it cannot decide
wrongly, and its correctness theorems do not depend on it being complete.
`decide +kernel` runs it inside the kernel and adds no axiom, unlike the banned
`native_decide`.

The kernel need not run the search itself, and in a table it does not.
`horn_certify` (`Testimony.Logic.Certificate`) runs the same propagation at
elaboration time and hands the kernel what it found, a *certificate* for each
question: a model, which the kernel checks against every clause once, or the
clauses that fired, in order, which it replays once and checks that they end in
a violated clause. Both are read as bits: an atom is a bit of a number, at its
constructor's index, and the replay is sound because that index tells atoms
apart, which the tactic proves. Checking is far cheaper than searching, pass
after pass, to a fixed point. The certificate is not trusted: the kernel checks it, a wrong one
can only make the proof fail, and `Horn.defeats_iff_of_certified` states exactly
what `Horn.defeats_iff_of_defeats?` does. `decide +kernel` on `Horn.defeats?`
still proves any cell, searching.

Every cell asks its questions of two parties' positions as clauses, and a party
appears in a row and a column of cells. `prepare_clauses` converts each party's
position once, writes the clauses out, and proves for each party that they are
what the conversion gives (`isaiahDisputeClauses.spec`); every cell then reads
them, and `Horn.defeats_iff_of_prepared` takes the proofs, so the kernel converts
each position once per table rather than once per cell.

A position falls into parts that share no claim, and a question can only turn on
the parts whose claims it touches. `prepare_parts` writes out each party's clauses
with these *components*, found by union-find over the claims each clause
mentions, and has the kernel check once for each party that they partition the
clauses (`Horn.Parts.valid`). `Horn.defeats_iff_of_pruned` then asks each question
of the components it touches only, after one check that it shares no claim with
the rest. A component it leaves aside cannot make the answer wrong: the position
can hold on its own, which every node of a dispute proves (`Dispute.consistent`),
and models of parts that share no claim combine (`Horn.askPruned_sound`). It pays
where positions are large: sola fide's table uses it, and smaller tables, whose
questions touch most of each position, are left prepared.

Two arguments that share no claim can be heard as one dispute, and its table is
proved, not computed (`Testimony.Logic.Compose`). `Dispute.sum` takes both
arguments' parties, over both arguments' claims kept apart (`α ⊕ β`), with both
arguments' meaning postulates. `Dispute.sum_defeats` says who defeats whom in
it, for every pair at once. Within one argument it is who defeated whom before:
renaming a claim changes nothing a valuation can see, and the other argument's
postulates speak only of claims these parties never mention. Across the two
arguments, no one defeats anyone. All a party holds about the other argument's
claims is that argument's postulates. Every party of that argument holds them
too, together with each claim it rests on, derives or concludes, so they cannot
entail the negation of any of those claims. `Dispute.sumFinite` builds the
combined table from the two tables already proved, and the verdict solver reads
it as it reads any other: sola fide's 144 cells and Mark 7's 25 are not decided
again, and the 120 cells across them are not decided at all. Arguments that
share a claim, or whose meanings a postulate joins, are not covered: they are
one argument, and their dispute is computed as one.

A single defeat worth naming is one line, from the same computation:

```lean
theorem berry_defeats_critical : Defeats berryObjection criticalDenial :=
  Horn.defeats_of_certified berryObjection_strength criticalDenial_strength
    (by horn_certify)
```

Strengths are computed by `decide`, and are worth stating as results of their
own, because they are what a reader contests. They are also why the engine
takes them as arguments: a strength looks up every atom's citation, the most
expensive part of a decision, and a dispute proves each party's once.

**Say why an absence is not a counter.** A computed absence names no reason, and
the reason is often the point: the critic is not answered by Postell's step,
because a critic can date Isaiah 9 and 11 later. `Grants a φ` states that some
reading holds everything `a` holds and `φ` too; it is proved with
`satisfied_by` and a named reading, and gives `¬ UnderminesOn a b φ` when `φ`
is `b`'s premise and `¬ Rebuts a b` when it is `b`'s conclusion:

```lean
/-- The critic's world, with Isaiah 9 and 11 taken off the Assyrian timeline … -/
def laterOraclesReading : Valuation Claim := …

theorem critic_grants_postells_step_by_dating_the_oracles_later :
    Grants criticalDenial parityDefeatsNearTermExclusion := by
  satisfied_by laterOraclesReading [Grants, bornOfAVirginDefs]
```

One reading, one premise, one line: nothing depends on it, adding a premise
elsewhere cannot break it, and its docstring carries the explanation into the
generated page. Write one wherever the absence of a counter is something a
reader would ask about.

Parties that can all hold at once **stand together**, and that is still worth
stating with a named world — `replies_stand_with_the_scriptural_reading` is the
reading on which none of five positions has to give way — though the table no
longer needs it.

**What it costs.** One pair takes the kernel between a tenth and a quarter of
a second. The sola fide table, now 121 pairs, checks as one theorem within the
default heartbeat budget; at sixty-four pairs its module built in 24 seconds
where the hand-written table took 31; the born-of-a-virgin disputes, thirty-six pairs
and nine, build as fast as they did.

**If the engine answers *unknown*** — a premise it cannot write as clauses —
prove that cell by hand: a defeat from the attack and the comparison of
strengths, an absence with `not_defeats_of_models` or
`not_defeats_of_outweighed`, one named world per premise.

**3. State what survives, with its reason.** Describe the dispute once in
solver form (`Testimony.Logic.Solver`): every party listed, and the table as a
Boolean. Then declare each verdict as a `Verdict` (`Testimony.Logic.Verdict`).
It holds the verdict's claim and its **witness**, a small statement of why it
holds. A checker proved sound once against `Testimony.Logic.Framework` confirms
the witness (`Testimony.Logic.Witness`), and the result follows from
`Verdict.holds`:

```lean
def isaiahFinite : Solver.Finite isaiahDispute.defeats where
  parties := [.scriptural, .critical, .berry, .postell, .motyer, .micah]
  complete i := by cases i <;> decide
  defeats i j := decide (partyDefeats i j)
  spec i j := by rw [isaiahDispute_defeats]; simp

/-- Why the critical denial cannot be defended: Postell attacks it, and nothing
answers Postell. -/
def criticAnsweredByPostell : Verdict isaiahDispute where
  finite := isaiahFinite
  claim := .indefensible .critical [(.critical, .postell)]
  checked := by decide +kernel

theorem critical_denial_indefensible (S : Set Party)
    (hS : Admissible isaiahDispute.defeats S) : Party.critical ∉ S :=
  criticAnsweredByPostell.holds S hS
```

A wrong witness fails to check, so it cannot prove a wrong verdict. And the
page does not take the docstring's word for the reason. It renders the reason
from the witness itself, naming each defeat by the two parties' packages:

> ***Critical denial of the predictive reading of Isaiah 7:14* cannot be
> defended: no admissible position holds it.**
>
> - *Postell's parity argument against the near-term exclusion* defeats
>   *Critical denial of the predictive reading of Isaiah 7:14*, and nothing
>   defeats *Postell's parity argument against the near-term exclusion*.

Under the reasons, the page says what they rest on: how many cells of the
defeat table they state (defeats named, and the absences of defeat that
"nothing defeats *c*" quantifies over), and every party those cells involve at
its weakest link, each premise with its citation. Those are the readings to
contest to contest the verdict. Two limits, stated in the module docstring:
that the verdict holds of any table agreeing on those cells is stated but not
yet proved, and denying one reading need not overturn the verdict, which may
stand by another route.

So a docstring that drifts from its witness is visible: the generated list
beneath it says otherwise, and changing the witness changes the page, which
`argdoc --check` catches. A defeat that a `Because` on the same page explains
links to it. Each page also names the defeat table's theorem, where every
defeat mentioned is proved.

| Verdict | Witness |
|---|---|
| nothing is grounded | a defeater for every party |
| these parties are grounded | stages, each defended by the ones before |
| the grounded extension is exactly this | stages, and for each party outside an attacker left unanswered |
| no admissible set holds `b` | the attacker `b` cannot answer, and why each answer to it fails |
| every preferred extension holds `a` | `a` answers its attackers itself, and each rival cannot be defended |
| some preferred extension leaves `a` out | an admissible set holding a rival |
| this set is preferred | admissible, and everything outside conflicts with something inside |

To find a witness, ask the untrusted finder — `#eval Witness.findSkeptical F a`,
`findIndefensible`, `findDefeaters`, `findStages`, `findUnanswered` — and copy
what it returns into the file. Checking a witness is polynomial. The sceptical
witness is a sufficient condition, not a characterisation: where no witness of
that shape exists, the solver's whole-set enumeration (`skeptically_accepted`,
`preferred_eq`, `not_mem_admissible` and the rest) decides the verdict instead,
at a cost exponential in the parties — some such cost is unavoidable in the
worst case, since sceptical acceptance under the preferred semantics is
Π₂ᵖ-complete (the module docstring of `Testimony.Logic.Solver` gives the
results and their sources).

`Dispute.restrict` hears only some of the parties, and `Finite.restrict` gives
the checkers the same hearing; `Witness.Table.sub` and `Witness.listSub` write a
hearing's witnesses in the parties' own names. That is how a result says what
one party is worth: take it away and see what survives. A verdict re-checks
itself when a party is added, and a witness that no longer holds fails to
check.

**Draw the dispute.** An `ArgumentMap` (`Testimony.Logic.Map`) is the
dispute's graph as one declaration: the defeat table the solver uses, and two
tables of how parties stand together (`Testimony.Logic.Support`).

- **Support.** One party supports another when its conclusion entails a claim
  the other rests on. Only a claim counts, an atom or a denied atom, never an
  inference step. A conclusion can entail a step vacuously, by denying its
  antecedent. Or it can entail the step by concluding what the step concludes,
  which is agreement, not support. Both happen in the library's disputes.
- **Part of.** One party's case is part of another's when every premise of the
  first follows from the second's premises. The Pauline strand derives its ἔργα
  νόμου ("works of the law") premise from the critics' line, which denies covenantal nomism, instead
  of assuming it. So the critics' case is part of Paul's, and Sanders meets Paul
  on the history of Second Temple Judaism, where the literature has the dispute.

Both tables are proved like the defeat table, cell by cell, from hints the
kernel checks: `horn_certify` finds a model or a refutation for each question
`supportsBy?` or `partOfBy?` asks, and `decide +kernel` checks them.

```lean
theorem solaFideDispute_partOf : ∀ i j, solaFideDispute.partOf i j ↔ partyPartOf i j := by
  intro i j
  refine partOf_iff_of_certified ?_
  cases i <;> cases j <;> horn_certify
```

The page draws the graph, lists the parties by number, and tabulates every
edge. With the defeats, supports and parts it lists the attacks they imply. A
**supported attack** is one where *a* supports a party that defeats *c*. A
**secondary attack** is one where *a* defeats a party that supports *c*. An
**attack on a part** is one where *a* defeats a party whose case is part of
*c*'s. These are reported alongside the defeats and never added to them, so no
verdict depends on them. Each is marked by whether it is already a defeat, and
the page counts those that are not: questions the dispute leaves open.

**A derived attack that is not already a defeat is a modelling question**, not
a vote. Either the attacked case claims more than its sources do, or the attack
is real and a verdict must move — and which, the encoding cannot decide for
you. Sola fide is the worked example. When rebuttals on steps entered the
relation, the apocalyptic reading attacked Luke's case and Peter's: both were
encoded as deriving justification by faith *alone*, which Campbell denies. But
Luke 7:50 says "your faith has saved you", not "faith alone"; Acts 15 says the
gentiles are saved without the yoke. So the strands were re-encoded to deliver
what their texts say, `faithIsSufficient`, and the attack disappeared with the
over-claim — leaving the dispute between Campbell and the Reformed reading
where the literature has it, between Campbell and Paul, over the genitive.
Check the derived attacks before a dispute is merged: every rebuttal on a step
should already be a defeat, or the difference should be the point.

**Steps 2 and 3, declared as data.** Once the parties are an enumeration and
each has its package, everything in steps 2 and 3 but the three tables and the
witnesses follows by rule. `declare_dispute` and `declare_verdict`
(`Testimony.Logic.Declare`) take only what does not: the packages, the unfold
set, each table as a list of pairs, and each verdict's witness. They generate the
rest, with the same proofs written above: each party's strength, computed and
checked; its clauses, prepared once; every cell of each table, decided and
checked by the kernel; the solver form; the map; and each verdict with the
theorem it proves. A table is still a claim the kernel checks, so a wrong pair
does not build:

```lean
/-- The dispute over the procession. -/
declare_dispute processionDispute := partyNode using trinityDefs
  /-- **Who defeats whom**: one standoff, and nothing else. -/
  defeats [(.western, .eastern), (.eastern, .western)]
  /-- **Nothing supports anything.** -/
  supports []
  /-- **LST's case is part of both the others'.** -/
  partOf [(.lst, .western), (.lst, .eastern)]
  /-- The dispute drawn. -/
  map processionMap

/-- Why the West can be defended: with LST, it answers the East itself. -/
declare_verdict westernWithTheTexts for processionDispute :
    .credulous .western [.lst, .western]
  /-- **The Western position can be defended.** -/
  proves @[headline] western_defensible
```

A part-of table lists only the pairs besides each party's own, since every case
is part of itself. Each generated declaration sits where its clause is written,
so the page reads in source order. A large table can be proved a few rows at a
time (`rows 6`) and over each party's components (`pruned`), as sola fide's
seventeen-party table is.

Three more commands cover the rest. `declare_hearing H := D only [...]` (or
`except [...]`) hears some of a dispute's parties and gives the hearing its
solver form, `H.finite`. `declare_rerated R`, with one table for each standard,
weighs a register's dispute at each standard's ratings (`Testimony.Logic.Credibility`).
And `declare_verdict … using F` checks a verdict against a solver form other than
the dispute's own, such as `R.under .scriptural`.

Every dispute in `TestimonyArguments` is declared this way except one. The
hearing in `Articles/Howell2003.lean` seats every party to the sola fide dispute
inside its own, as `.sola q`, so its parties are not an enumeration. Its table is
written as a function and proved from the sola fide table, and its verdicts use
`declare_verdict`.

**4. Say why a position stands against a rival.** A verdict says *who*
survives; a reader also asks *why*. `Because P R` (`Testimony.Logic.Because`)
answers for one pair, as one checked object. It names a **crux**, one of `P`'s
premises, and proves:

- `P`'s premises have a model and establish its conclusion;
- where the crux sits: `P`'s premises are `before ++ crux :: after`;
- a **core** of `R`'s premises cannot be held with the crux, together with any
  **granted** grounds of `P` the break needs, stated rather than hidden;
- the core is minimal: drop any one of its premises and the rest hold with the
  crux, so the core is exactly where `R` breaks;
- the core and the granted grounds hold together without the crux, so the crux
  does the breaking, not the grounds;
- `R`'s premises have a model: it falls to the crux, not to itself;
- the crux's **role**. It `derives` when `P`'s conclusion does not follow without
  it, so it is part of `P`'s case. It `answers` when the conclusion follows
  anyway, so the crux is held only as `P`'s answer to `R`.

The role is proved, not chosen. The dominical case for sola fide turns out to
hold the Reformed distinction between justification and sanctification only as
its answer to Trent: its conclusion follows from its other premises. Luther's
step from Galatians is part of his case against Aquinas.

```lean
def whyLutherAnswersAquinas : Because lutherOnGalatians thomistOnJohn :=
  Because.ofChecks lutherLine.step lutherLine.grounds [] lutherLine.grounds
    [p .johannineBelievingIsFormedByCharity] .derives
    luther_answers_aquinas_from_galatians lutherOnGalatians_is_satisfiable
    (by simp [lutherOnGalatians, Line.asPackage, Line.premises])
    (fun φ hφ => by simp [lutherOnGalatians, Line.asPackage, Line.premises, hφ])
    (by simp [solaFideDefs, caseOf, Line.onGrounds])
    (by decide +kernel)
```

`Because.ofChecks` takes the engine's check as one `decide +kernel`: the break,
its minimality, the crux being needed, the rival standing and the role. It also
takes the facts the engine cannot decide. `P` holds, and its premises have a
model; both are theorems the argument already has. The split and the two
membership claims are proved by unfolding. The split has to be declared,
because equality on `Formula` does not reduce in the kernel. Declaring it is
also the honest form, since it names the occurrence of the crux that is meant.

From a `Because` follow `not_together`, that the two positions cannot be held
at once, and `undermines`, that a one-premise core with nothing granted is an
attack in the dispute's own sense.

**What it claims, and what it does not.** It is conditional on its crux: *if
the crux holds, `P` stands and `R` cannot be held, and this is the premise of
`R` that fails.* It says nothing about whether the crux is true. The rendered
explanation therefore ends with what it rests on: the crux and the granted
grounds, each with its rating and citation. When the crux is a step rather than
a claim, the step's own rating is listed too. A `Because` in an argument's
module is harvested into its page and the PDF like any other result, and its
docstring is the prose above the explanation.

**5. Answer every reading of an ambiguous claim.** A rival's premise can be read
more than one way, and the readings can meet different objections. Trent defines
justification as "the sanctification and renewal of the inward man". Read as a
claim about what Paul's word δικαιόω ("justify") means, it is a lexical claim. Read as a
claim about what God does in justifying, no lexical argument touches it. An
argument that answers only one reading has answered a rival of its own choosing.

`Dilemma R` (`Testimony.Logic.Dilemma`) makes that impossible to dodge. It names
one of `R`'s premises, the **claim**, and a list of **horns**, at least two. Each
horn carries:

- a **reading**: what the claim commits `R` to under it, who reads it that way,
  with a rating, and any grounds `R` rests the reading on. `R.readAs claim r`
  is `R` with those grounds and the step `claim ➝ r.commits` added, and the
  reading's citation among its inferences. The reading is a named difference,
  like every variant here: `R`'s own premises are untouched. Trent's reading of
  Paul's word rests on Augustine's gloss, "being justified" as "being made
  righteous", and the dilemma checks where that ground breaks too;
- a proof that the reading is **fair**: `R` read that way still has a model, so
  no horn is a strawman that falls to itself;
- its **fates**, never empty. Each fate is set against a named position `P`.
  Either the reading **falls**, carried by a `Because P (R.readAs claim r)` that
  names the crux, or it is **not reached**: `P` holds, and `P`'s premises can be
  held with `R` read that way.

A reading enters only as part of a horn, with its fates, so a dilemma cannot
list a reading and leave it unanswered (`Dilemma.answered`).

```lean
def whatTrentsDefinitionClaims : Dilemma tridentineCase where
  claim := p .justificationIncludesSanctification
  horns :=
    [ { reading := trentOnPaulsWord
      , fair := tridentineOnPaulsWord_is_satisfiable
      , fates :=
          [ .falls lexicalCase whereTrentsWordReadingFalls
          , .falls lexicalCase whereTheLatinReadingFalls ]
      , answered := by simp }
    , { reading := trentOnWhatGodDoes
      , fair := tridentineOnWhatGodDoes_is_satisfiable
      , fates :=
          [ .unreached lexicalCase lexicalCase_establishes
              lexical_case_does_not_reach_what_god_does
          , .falls galatianGospel whereTrentsGraceReadingFalls
          , .falls romansFourCase whereRomansFourMeetsWhatGodDoes ]
      , answered := by simp } ]
  claim_mem := by simp [solaFideDefs, tridentinePremises, Line.premises]
  two := by simp
```

**What it claims, and what it does not.** It does not claim that the readings
are the only ones; it is a dilemma over the readings it names, each cited. A
reader with a third reading has a third horn to add, and the certificate will
not build until that horn is answered too. Nor does it say which reading the
rival means. What it shows is what each reading costs: where it cannot be held,
against what, at which crux, rated how — and where nothing reaches it. A reading
that cannot be held against a position at a `disputed` crux has not been
refuted: whoever grants the crux rejects the reading, and whoever denies it need
not. The rendering says "cannot be held", not "refuted", for that reason. The rendering sets the
horns side by side, each with its explanations, so a reader can see when the
choice of reading is a choice of which crux to defend.

**No razor enters the solver.** The dilemma above turns on the rule of least
meaning: a word contributes the least meaning its context requires (Joos;
Silva), and one occurrence does not carry the whole doctrine (Barr's
"illegitimate totality transfer"). It is tempting to build such a principle into
the semantics as a preference. That would decide cases without ever appearing
on a page — an uncited premise inside the machinery. So the rule enters as a
premise, `leastMeaning`, cited and rated like any other, and contestable in the
same way.

## Manifests

Generated from the premises, never maintained beside them:

```lean
def ArgumentPackage.manifest           : List AtomMeta
def ArgumentPackage.scriptureOnlyAtoms : List AtomMeta
```

`manifest` is every atom the premises rest on, deduplicated and mapped through
`cite`. `scriptureOnlyAtoms` filters it to the readings taken from Scripture
with no scholarly support (`AtomMeta.readsScriptureAlone`) — the circularity
surface described in
[Scope and limits](./scope-and-limits.md#circularity-specifically). A textual
claim, one that only reports what a passage says, is not among them: citing the
passage is all its source can be. Each package's page lists these readings under
its derivation, and says nothing when there are none.

The arguments' builds go further. `#check_readers under N`
(`Testimony.Checks.Readers`) fails on any package under `N` whose
`scriptureOnlyAtoms` is not empty, on any step rated by Scripture alone, and on
any line of reason whose step carries no rating at all. A reading or a step the
library advances itself is not forbidden; it is cited as `Reference.proposal`,
with its rationale, so the page says it is the library's own.
