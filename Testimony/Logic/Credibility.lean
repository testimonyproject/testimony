import Testimony.Logic.Warrant
import Testimony.Logic.Horn
import Testimony.Logic.Page
import Testimony.Logic.Dispute
import Testimony.Logic.Postulates

/-!
# Testimony.Logic.Credibility — whether a dissent is a credible critique

**Phase one of computed ratings** (`docs/src/computed-ratings.md`). A rating is
asserted today: a step is `disputed` when a cited source grants its grounds and
denies its conclusion. That records that someone dissents. It does not say
whether the dissent is an argument or only a disagreement, and the difference is
what a reader most needs to know.

A **dissent** is a position, stated as a package, set against a claim — a
premise, or the conclusion of a step. This module asks of it five things the
library can check, and calls it **credible under a standard** when all five
hold:

1. **It is consistent.** Its premises have a model. A position that contradicts
   itself denies everything.
2. **It denies the claim.** Its premises entail the claim's negation.
3. **It grants the step's grounds**, when the claim is a step's conclusion. Its
   premises can be held with the grounds. A dissent that denies a ground is
   about that ground, and belongs to its rating — the library's existing rule,
   made a check.
4. **It is argued, not asserted.** The denial does not follow from what the
   dissent asserts outright; it needs one of the dissent's own steps. A
   position that holds the claim's negation as a premise is saying "I disagree",
   which is a fact about it, and not a critique.
5. **Its grounds meet the standard.** Every claim it asserts outright rests on
   what the standard admits, and it asserts no bare denial.

Every check is made on the dissent's evidence **with what the texts refute struck
out**. A dissent may assert a claim about what a text reads, and the text may
read otherwise: a "young widow" called παρθένος in a verse whose Greek calls her
νύμφη. Such a claim is recorded as a `Refutation`, with the citation of the text,
and it counts only if it is a reading — Scripture, rated `consensus` — so that
what is struck is struck by the text and not by a reader's say-so. The struck
claim is taken out of the dissent's premises, with every step drawn from it,
and the five checks run on what is left. A dissent that needed the claim to deny
the step no longer denies it, and is not credible under any standard; one whose
denial stands on other evidence stays credible, and the page shows what was
struck.

## Three standards, stated, never hidden

Whether a council's or a confession's word can ground a critique is exactly
what the sola scriptura dispute is about, so the library does not decide it.
Nor does it decide whether Scripture is its own best interpreter. It names each
choice as a **standard** and computes under each:

- **evidence**: the dissent's grounds rest on Scripture or on evidence anyone
  can check (`Warrant.scripture`, `Warrant.evidence`);
- **tradition**: they may also rest on a council's, a confession's or a
  theologian's own word (`Warrant.authority`);
- **Scripture**: as the evidence standard, except against a step that rests on
  Scripture alone. There a dissent must rest on Scripture alone too: "the
  infallible rule of interpretation of Scripture is the Scripture itself"
  (Westminster Confession I.ix). A scholar's reading of other evidence does not
  bring such a step down, however competent; another text of Scripture can.

A page reports all three. A rating that differs between the first two turns on
the authority question; one that differs between the first and the third turns
on whether Scripture interprets Scripture, and the page says which.

## Meaning postulates

Two claims the atom type keeps apart can be joined by their meanings: one may
assert, in so many words, the denial of the other. Every check holds those
joins as background — the argument's meaning postulates (`HasPostulates`) — so
a dissent cannot pass as granting a ground its conclusion denies by meaning.
The background is taken from the atom type, not given by the dissent, so every
dissent in an argument has the same one, whichever side it is on, and none can
be checked without it.

## One assessment, every standard

An `Assessment` runs the checks once and records what they find under every
standard (`Findings`), with the kernel's check that the engine finds it. Whether
the dissent is credible under a standard is then read off the findings, and
`Assessment.credible_iff` says the reading is exact: credible as assessed if and
only if `Credible`. A page renders the findings as what kind of dissent it is — a
critique, a disagreement, a dissent from a ground — and, under each standard,
which of its claims the standard does not admit.

## Ratings, computed

A `RatedStep` is a step with its register: every dissent encoded against it,
and which is the strongest known. Its rating under a standard (`Computed`) is:

- **disputed**, by every dissent credible under the standard and not
  overruled;
- otherwise **the support stands**, at the confidence its citation gives it — but
  only if the strongest known dissent is encoded (the steelman rule) — and the
  rating names any credible dissent that was overruled;
- otherwise **withheld**, and weighed as `disputed`, because nothing licenses a
  higher rating.

## Dissents overruled in a dispute

A credible critique can still lose when it is weighed. A dissent is
**overruled** (`Overruled`) when its position, with what the texts refute
struck, is a party of a dispute and belongs to no admissible set of it: however
its standoffs are resolved, nothing defends it. An overruled dissent stops
counting against the step.

Folding the outcome of a dispute into a rating can argue in a circle, since
ratings decide who defeats whom. The rule avoids that with one condition: the
dispute must weigh the step the dissent is against **at its floor**, every
citation of the step's support in it rated `disputed`. So the dissent is
overruled with the step at its weakest, and the overruling owes nothing to the
rating it lets stand. Every other citation is weighed as cited.

`RatedStep.ratings` computes it under every standard at once, so one theorem
states a step's rating under each, and a reader who prefers one standard can
read the rating that standard gives.

## Hearings under a standard

A `Register` attaches the assessments to a dispute's parties and the rated steps
to its citations. The hearing under a standard (`Register.hearing`) hears every
party that is not a dissent and every dissent credible under the standard, and
weighs each rated step at its computed rating there. So the dissents heard and
the ratings weighed come from one register, under one standard, and a verdict
and a rating cannot disagree about which standard they assume.

## What is still judgement

- **The support rating**, the breadth of the evidence for the claim, is still
  cited. What is computed is only whether a dissent brings it down.
- **The register.** A rating computed from the dissents that are encoded is only
  as good as the dissents encoded, and which is the strongest known is a cited
  judgement.

Survival enters a rating only through an overruling, with the step at its
floor. A dispute outside a hearing still weighs cited ratings. The design note
describes phase two, which weighs computed ratings everywhere, and phase three,
which makes the ratings themselves arguments that can be attacked.
-/

namespace Testimony.Logic

open Horn

variable {α : Type}

/-- What a dissent's grounds may rest on. -/
inductive Standard
  /-- Scripture, and evidence anyone can check. -/
  | evidence
  /-- Also a council's, a confession's or a theologian's own word. -/
  | tradition
  /-- Scripture interprets Scripture: a dissent from a step whose grounds are all
  Scripture must itself rest on Scripture alone. Elsewhere, as the evidence
  standard. -/
  | scriptural
deriving DecidableEq, Repr

namespace Standard

/-- Every standard, in the order a page reports them. -/
def all : List Standard := [.evidence, .tradition, .scriptural]

/-- No standard is left out. -/
theorem mem_all (s : Standard) : s ∈ all := by cases s <;> decide

/-- Whether a standard admits a warrant. Neither admits the library's own bare
assertion. -/
def admits : Standard → Warrant → Bool
  | .evidence, w | .scriptural, w => w == .scripture || w == .evidence
  | .tradition, w => w != .assertion

/-- The standard's name, as a page shows it. -/
def name : Standard → String
  | .evidence => "evidence"
  | .tradition => "tradition"
  | .scriptural => "Scripture"

end Standard

/-- **A claim refuted by what a text reads**: one claim a dissent asserts, and the
citation of the text that reads otherwise. A refutation counts only if it is a
reading — its citation is Scripture, and rated `consensus`, so that what is
struck is struck by the text and not by a reader's say-so (`isReading`). -/
structure Refutation (α : Type) where
  /-- The claim the dissent asserts, which the text refutes. -/
  claim : α
  /-- What the text reads, in a phrase: "the Greek of Joel 1:8 calls her νύμφη". -/
  reads : String
  /-- The citation of the text. -/
  reading : Source

/-- Whether a refutation is a reading of a text: its citation is Scripture,
rated `consensus`. -/
def Refutation.isReading (r : Refutation α) : Bool :=
  r.reading.primary.warrant == .scripture && r.reading.confidence == .consensus

/-- **A dissent**: a position set against a claim. For a step, `grounds` are the
step's grounds, which the dissent must grant; for a premise, they are empty.
`refuted` lists the claims of the position that the texts refute. -/
structure Dissent (α : Type) where
  /-- The claim dissented from. -/
  claim : Formula α
  /-- The grounds of the step whose conclusion the claim is, if any. -/
  grounds : List (Formula α) := []
  /-- The dissenting position. -/
  position : ArgumentPackage α
  /-- Claims the position asserts that a text refutes. -/
  refuted : List (Refutation α) := []
  /-- Steps of the position that give a word a sense the word's own uses do not
  show: drawn from no use of the word, or read off a kindred word. They are filled
  in by the check that finds them (`Dissent.strikingMadeUpSenses`, in
  `Testimony.Semantics.MadeUp`),
  never by hand. -/
  madeUp : List (Formula α) := []

/-- **Whether two formulas are written the same**, by structural recursion, so
that the kernel can reduce it; the derived `DecidableEq` of `Formula` does not. -/
def Formula.same [DecidableEq α] : Formula α → Formula α → Bool
  | .atom a, .atom b => decide (a = b)
  | .falsum, .falsum => true
  | .and a b, .and c d => Formula.same a c && Formula.same b d
  | .or a b, .or c d => Formula.same a c && Formula.same b d
  | .imp a b, .imp c d => Formula.same a c && Formula.same b d
  | _, _ => false

namespace Dissent

/-- **What every check holds besides**: the argument's meaning postulates
(`HasPostulates`), which let the logic see that two claims the meanings join
cannot both hold. Taken from the atom type, not from the dissent, so it is the
same for every dissent in an argument, whichever side it is on. -/
def background [HasPostulates α] (_ : Dissent α) : List (Formula α) :=
  HasPostulates.postulates

variable [DecidableEq α] in
/-- **The claims struck**: those the position asserts that a reading of a text
refutes. A refutation that is not a reading, or names a claim the position does
not assert, strikes nothing. -/
def struck (d : Dissent α) : List α :=
  (d.refuted.filter fun r => r.isReading && d.position.assertedAtoms.contains r.claim).map
    (·.claim)

/-- **What the texts' own readings hold against a dissent**: the denial of each
claim a reading of a text refutes (`Refutation.isReading`). A position may not
escape a text by concluding what it refutes instead of asserting it: the claim
is denied whether the position asserts it or reaches it by a step. -/
def texts (d : Dissent α) : List (Formula α) :=
  (d.refuted.filter Refutation.isReading).map fun r => .imp (.atom r.claim) .falsum

variable [DecidableEq α] in
/-- **The position's premises the texts leave standing**: every struck claim
taken out, and every step drawn from one, and every step that makes up a word's
sense. A denial of a struck claim is not drawn from it, and stays. A step that
concludes a struck claim stays too: it is the position's commitment, not its
evidence, and the texts' reading weighs against it (`texts`). -/
def standing (d : Dissent α) : List (Formula α) :=
  d.position.premises.filter fun φ => !d.madeUp.any (Formula.same φ) && match φ with
    | .atom a => !d.struck.contains a
    | .imp (.atom _) .falsum => true
    | .imp b _ => !(atomsOf b).any d.struck.contains
    | _ => true

variable [DecidableEq α] in
/-- **The premises the checks weigh**: the position's premises the texts leave
standing (`standing`), with the texts' own readings held beside them (`texts`). A
dissent counts only on evidence the texts leave standing, and is held together
with what they say. -/
def premises (d : Dissent α) : List (Formula α) := d.standing ++ d.texts

variable [DecidableEq α] in
/-- The claims the position still asserts outright, once the struck are taken
out. -/
def assertedAtoms (d : Dissent α) : List α :=
  d.premises.filterMap fun
    | .atom a => some a
    | _ => none

variable [DecidableEq α] in
/-- The premises the checks weigh that are claims asserted outright: atoms and
denied atoms, not steps. -/
def asserted (d : Dissent α) : List (Formula α) :=
  d.premises.filter Page.Explanation.isLiteral

/-- Whether the position asserts a bare denial: a premise that only denies an
atom. A denial is cited nowhere — a citation rates the claim, not its denial —
so it rests on the position's say-so. -/
def assertsDenial (d : Dissent α) : Bool :=
  d.position.premises.any fun
    | .imp (.atom _) .falsum => true
    | _ => false

/-- Whether the step dissented from rests on Scripture alone: it has grounds,
and every one is a claim whose citation is Scripture. -/
def scriptureGrounded (d : Dissent α) : Bool :=
  !d.grounds.isEmpty && d.grounds.all fun
    | .atom a => (d.position.cite a).warrant == .scripture
    | _ => false

/-- The claims the position asserts whose warrant the standard does not admit:
the grounds it rests on someone's word alone, under a standard that asks for
more. Under the scriptural standard, against a step that rests on Scripture
alone, every claim not resting on Scripture. -/
def unadmitted [DecidableEq α] (std : Standard) (d : Dissent α) : List α :=
  d.assertedAtoms.filter fun a =>
    let w := (d.position.cite a).warrant
    if std == .scriptural && d.scriptureGrounded then w != .scripture else !std.admits w

/-- Whether every claim the position asserts rests on what the standard admits,
and it asserts no bare denial. -/
def meets [DecidableEq α] (std : Standard) (d : Dissent α) : Bool :=
  !d.assertsDenial && (d.unadmitted std).isEmpty

/-- **The dissent is credible under a standard**: consistent; it denies the
claim; it grants the grounds; it argues the denial by a step of its own; and its
grounds meet the standard — every check made on its premises with the claims the
texts refute struck out (`premises`). -/
structure Credible [DecidableEq α] [HasPostulates α] (std : Standard) (d : Dissent α) : Prop where
  /-- Its premises have a model. -/
  consistent : Satisfiable (d.premises ++ d.background)
  /-- It denies the claim. -/
  denies : ¬ Satisfiable (d.premises ++ d.background ++ [d.claim])
  /-- It can be held with the step's grounds. -/
  grants : Satisfiable (d.premises ++ d.background ++ d.grounds)
  /-- What it asserts outright does not already deny the claim. -/
  argued : Satisfiable (d.asserted ++ d.background ++ [d.claim])
  /-- Its grounds meet the standard. -/
  meetsStandard : d.meets std = true

end Dissent

/-- **What the checks find of a dissent**, under every standard at once. The
first five do not depend on the standard; what does is which asserted claims
the standard leaves unadmitted. -/
structure Findings (α : Type) where
  /-- Its premises have a model. -/
  consistent : Bool
  /-- It denies the claim. -/
  denies : Bool
  /-- It can be held with the step's grounds. -/
  grants : Bool
  /-- What it asserts outright does not already deny the claim. -/
  argued : Bool
  /-- It holds a bare denial as a premise. -/
  bareDenial : Bool
  /-- Under each standard, the asserted claims it does not admit. -/
  unadmitted : List (Standard × List α)
  /-- The claims struck, because a text refutes them. -/
  struck : List α := []
deriving DecidableEq, Repr

/-- What kind of dissent the checks find, before any standard is applied. -/
inductive Findings.Kind
  /-- Its premises contradict one another. -/
  | inconsistent
  /-- It does not deny the claim. -/
  | offTarget
  /-- It denies one of the step's grounds: a dissent from that ground instead. -/
  | deniesGrounds
  /-- It holds the denial, or a bare denial, as a premise: a disagreement. -/
  | asserted
  /-- It argues the denial by a step of its own: a critique. -/
  | argued
deriving DecidableEq, Repr

namespace Findings

/-- What kind of dissent it is. -/
def kind (f : Findings α) : Kind :=
  if !f.consistent then .inconsistent
  else if !f.denies then .offTarget
  else if !f.grants then .deniesGrounds
  else if !f.argued || f.bareDenial then .asserted
  else .argued

/-- The asserted claims a standard does not admit. -/
def unadmittedUnder (f : Findings α) (s : Standard) : List α :=
  (f.unadmitted.lookup s).getD []

/-- Whether the dissent is credible under a standard. -/
def credible (f : Findings α) (s : Standard) : Bool :=
  f.consistent && f.denies && f.grants && f.argued && !f.bareDenial &&
    (f.unadmittedUnder s).isEmpty

end Findings

namespace Dissent

section Decide

variable [DecidableEq α] [HasPostulates α]

/-- **The checks, run** by the engine under every standard, from hints: the
four questions of satisfiability are asked in order, each with its hint
(`Horn.hintAt`), and the dissent's premises are converted to clauses once for
the first three. `none` when a check is undecided or its hint does not check. -/
def findingsBy? (index : α → ℕ) (hints : List Hint) (d : Dissent α) :
    Option (Findings α) := do
  let base := clausesOf (d.premises ++ d.background)
  let c ← satisfiableAppend? index (hintAt hints 0) base []
  let n ← satisfiableAppend? index (hintAt hints 1) base [d.claim]
  let g ← satisfiableAppend? index (hintAt hints 2) base d.grounds
  let a ← satisfiableAppend? index (hintAt hints 3) (clausesOf (d.asserted ++ d.background))
    [d.claim]
  pure { consistent := c, denies := !n, grants := g, argued := a
       , bareDenial := d.assertsDenial
       , unadmitted := Standard.all.map fun s => (s, d.unadmitted s)
       , struck := d.struck }

/-- **The checks, run** by the engine under every standard, every question
searched: `findingsBy?` with no hints. -/
def findings? (d : Dissent α) : Option (Findings α) := findingsBy? (fun _ => 0) [] d

omit [HasPostulates α] in
private theorem unadmittedUnder_eq (d : Dissent α) (c n g a : Bool) (s : Standard) :
    Findings.unadmittedUnder
      { consistent := c, denies := !n, grants := g, argued := a, bareDenial := d.assertsDenial
      , unadmitted := Standard.all.map fun s => (s, d.unadmitted s)
      , struck := d.struck } s = d.unadmitted s := by
  cases s <;> rfl

/-- **What the engine finds credible is credible**, whatever the hints. -/
theorem credible_of_findingsBy? {index : α → ℕ} {hints : List Hint} {d : Dissent α}
    {f : Findings α} {s : Standard} (hidx : Function.Injective index ∨ hints = [])
    (hf : d.findingsBy? index hints = some f) (h : f.credible s = true) : Credible s d := by
  simp only [findingsBy?, Option.bind_eq_bind, Option.bind_eq_some_iff, Option.pure_def,
    Option.some.injEq] at hf
  obtain ⟨c, hc, n, hn, g, hg, a, ha, rfl⟩ := hf
  simp only [Findings.credible] at h
  rw [unadmittedUnder_eq] at h
  simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at h
  obtain ⟨⟨⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩, hb⟩, hu⟩ := h
  have hc := satisfiable_of_satisfiableAppend? hc
  rw [List.append_nil] at hc
  exact ⟨hc, not_satisfiable_of_satisfiableAppend? (hintAt_search hidx 1) hn,
    satisfiable_of_satisfiableAppend? hg, satisfiable_of_satisfiableAppend? ha,
    by simp [meets, hb, hu]⟩

/-- **What the engine finds credible is credible.** -/
theorem credible_of_findings {d : Dissent α} {f : Findings α} {s : Standard}
    (hf : d.findings? = some f) (h : f.credible s = true) : Credible s d :=
  credible_of_findingsBy? (.inr rfl) hf h

/-- **What the engine finds not credible is not credible**, whatever the
hints. -/
theorem not_credible_of_findingsBy? {index : α → ℕ} {hints : List Hint} {d : Dissent α}
    {f : Findings α} {s : Standard} (hidx : Function.Injective index ∨ hints = [])
    (hf : d.findingsBy? index hints = some f) (h : f.credible s = false) : ¬ Credible s d := by
  intro hC
  simp only [findingsBy?, Option.bind_eq_bind, Option.bind_eq_some_iff, Option.pure_def,
    Option.some.injEq] at hf
  obtain ⟨c, hc, n, hn, g, hg, a, ha, rfl⟩ := hf
  have hc' : c = true := by
    cases c
    · have := not_satisfiable_of_satisfiableAppend? (hintAt_search hidx 0) hc
      rw [List.append_nil] at this
      exact absurd hC.consistent this
    · rfl
  have hn' : n = false := by
    cases n
    · rfl
    · exact absurd (satisfiable_of_satisfiableAppend? hn) hC.denies
  have hg' : g = true := by
    cases g
    · exact absurd hC.grants (not_satisfiable_of_satisfiableAppend? (hintAt_search hidx 2) hg)
    · rfl
  have ha' : a = true := by
    cases a
    · exact absurd hC.argued (not_satisfiable_of_satisfiableAppend? (hintAt_search hidx 3) ha)
    · rfl
  have hm := hC.meetsStandard
  simp only [meets, Bool.and_eq_true, Bool.not_eq_true'] at hm
  subst hc' hn' hg' ha'
  simp only [Findings.credible] at h
  rw [unadmittedUnder_eq] at h
  simp [hm.1, hm.2] at h

/-- **What the engine finds not credible is not credible.** -/
theorem not_credible_of_findings {d : Dissent α} {f : Findings α} {s : Standard}
    (hf : d.findings? = some f) (h : f.credible s = false) : ¬ Credible s d :=
  not_credible_of_findingsBy? (.inr rfl) hf h

end Decide

end Dissent

/-- **A dissent, assessed** under every standard at once: who dissents, from
what, and what the checks find, with the kernel's check that they find it. One
declaration answers, for every standard, whether the dissent is a critique. -/
structure Assessment (α : Type) [DecidableEq α] [HasPostulates α] where
  /-- Who dissents, as a page names them. -/
  dissenter : String
  /-- What they dissent from, as a page names it. -/
  against : String
  /-- The dissent. -/
  dissent : Dissent α
  /-- What the checks find. -/
  findings : Findings α
  /-- The engine finds it, from hints the kernel checks, read through an index
  that tells atoms apart: whichever they are, a checked finding is sound.
  `horn_certify` (`Testimony.Logic.Certificate`) finds them; `findings?`, every
  question searched, is the case of no hints. -/
  checked : ∃ (index : α → ℕ), Function.Injective index ∧
    ∃ hints : List Hint, dissent.findingsBy? index hints = some findings

namespace Assessment

variable [DecidableEq α] [HasPostulates α]

/-- Whether the dissent is credible under a standard. -/
def credible (a : Assessment α) (s : Standard) : Bool := a.findings.credible s

/-- Whether the dissent is credible, under each standard in turn. -/
def profile (a : Assessment α) : List (Standard × Bool) :=
  Standard.all.map fun s => (s, a.credible s)

/-- **Credible as assessed means credible.** -/
theorem sound (a : Assessment α) {s : Standard} (h : a.credible s = true) :
    Dissent.Credible s a.dissent :=
  let ⟨_, hinj, _, hf⟩ := a.checked
  Dissent.credible_of_findingsBy? (.inl hinj) hf h

/-- **Not credible as assessed means not credible.** -/
theorem complete (a : Assessment α) {s : Standard} (h : a.credible s = false) :
    ¬ Dissent.Credible s a.dissent :=
  let ⟨_, hinj, _, hf⟩ := a.checked
  Dissent.not_credible_of_findingsBy? (.inl hinj) hf h

/-- **Credible as assessed, exactly.** -/
theorem credible_iff (a : Assessment α) (s : Standard) :
    Dissent.Credible s a.dissent ↔ a.credible s = true := by
  constructor
  · intro h
    cases hc : a.credible s
    · exact absurd h (a.complete hc)
    · rfl
  · exact a.sound

/-- The assessment, in words, as a page shows it. -/
def view (a : Assessment α) : Page.Assessed where
  dissenter := a.dissenter
  against := a.against
  critique := a.findings.kind == .argued
  kind := match a.findings.kind with
    | .inconsistent => "Not a critique: its premises contradict one another."
    | .offTarget =>
      if a.findings.struck.isEmpty then
        "Not a critique of this step: it does not deny what the step concludes."
      else
        "Not a critique of this step: with the claims the texts refute struck, what " ++
          "remains does not deny what the step concludes."
    | .deniesGrounds =>
      "A dissent from the step's grounds, not from the step: it denies one of them."
    | .asserted =>
      if a.findings.bareDenial then
        "A disagreement, not a critique: it holds a bare denial as a premise, " ++
          "and that is all that denies the step."
      else
        "A disagreement, not a critique: what it asserts outright already " ++
          "contradicts the step's conclusion, so no step of its own argues it."
    | .argued =>
      "A critique: it can be held with the step's grounds, and it argues its " ++
        "denial by a step of its own."
  standards := Standard.all.map fun s =>
    (s.name, a.credible s,
      (a.findings.unadmittedUnder s).map fun x => (a.dissent.position.cite x).label)
  struck := (a.dissent.refuted.filter fun r => a.findings.struck.contains r.claim).map
    fun r => ((a.dissent.position.cite r.claim).label, r.reads)

end Assessment

/-- **A step's rating, computed** under one standard. -/
inductive Computed
  /-- Disputed: these dissenters' critiques are credible under the standard. -/
  | disputedBy (dissenters : List String)
  /-- Withheld: no dissent is credible, but the strongest known dissent is not
  encoded, so nothing licenses a rating above `disputed`. -/
  | withheld
  /-- The step's support stands: every encoded dissent fails, the strongest known
  among them. -/
  | stands (c : Confidence)
  /-- The step's support stands although these dissenters' critiques are
  credible under the standard: each is overruled, its case belonging to no
  position that can be defended in a dispute that weighs the step at its floor. -/
  | overruled (dissenters : List String) (c : Confidence)
deriving DecidableEq, Repr

/-- The confidence a computed rating gives the step: a withheld rating is
`disputed`, the floor, until the steelman is encoded. -/
def Computed.confidence : Computed → Confidence
  | .stands c | .overruled _ c => c
  | _ => .disputed

/-- **A dissent, overruled in a dispute.** A credible critique can still lose
when it is weighed. This records that it did: its position, with what the texts
refute struck, is a party of a dispute, and no admissible set of that dispute
contains it — whatever way its standoffs are resolved, nothing defends it.

It is not circular, because the dispute must weigh the step the dissent is
against at its floor: every citation of the step's support in the dispute is
rated `disputed`. So the overruling owes nothing to the rating it would let
stand. The dispute weighs every other citation as it is cited. -/
structure Overruled [DecidableEq α] [HasPostulates α] (register : List (Assessment α))
    (support : Source) : Type 1 where
  /-- The dissent overruled, by its index in the register. -/
  dissent : Nat
  /-- The dispute it is overruled in, as a page names it. -/
  disputeName : String
  /-- The dispute's parties. -/
  Party : Type
  /-- The dispute. -/
  dispute : Dispute α Party
  /-- The party that is the dissent. -/
  party : Party
  /-- The party argues from the dissent's premises, with what the texts refute
  struck (`Dissent.standing`). -/
  isTheDissent :
    ∃ a, register[dissent]? = some a ∧ (dispute.node party).premises = a.dissent.standing
  /-- The dispute weighs the step at its floor: every citation of the step's
  support in it, at whatever confidence (`Source.sameCitation`), is rated
  `disputed`. -/
  atTheFloor : ∀ j, ∀ src ∈ (dispute.node j).inferences,
    support.sameCitation src → src.confidence = .disputed
  /-- No admissible set of the dispute contains the party. -/
  indefensible : ∀ S, Framework.Admissible dispute.defeats S → party ∉ S

/-- **A step, rated by its register**: the step, the citation that rates its
support, every dissent encoded against it, and which of them is the strongest
known — the steelman, without which no rating above `disputed` is licensed. -/
structure RatedStep (α : Type) [DecidableEq α] [HasPostulates α] where
  /-- The step, as a page names it. -/
  step : String
  /-- The citation for the step, whose confidence rates its support: the rating
  the step has when no credible dissent disputes it. A dispute may cite the step
  lower, at `disputed`, while some standard counts a dissent the step's support
  does not answer; the citation is the same, whatever its confidence. -/
  support : Source
  /-- Every dissent encoded against it. -/
  register : List (Assessment α)
  /-- The strongest known dissent, by its index in `register`; `none` when it is
  not encoded. -/
  strongest : Option Nat := none
  /-- The dissents overruled in a dispute, each with the dispute and the proof. -/
  overruled : List (Overruled register support) := []

namespace RatedStep

variable [DecidableEq α] [HasPostulates α]

/-- Whether the dissent at an index of the register is overruled. -/
def isOverruled (r : RatedStep α) (k : Nat) : Bool := r.overruled.any (·.dissent == k)

/-- **The rating under one standard**: disputed by every dissent credible under
it and not overruled; otherwise the support stands if the steelman is encoded,
and is withheld if not. A step whose credible dissents are all overruled stands,
and says so. -/
def rating (r : RatedStep α) (s : Standard) : Computed :=
  let credible := r.register.zipIdx.filter fun (a, _) => a.credible s
  let live := credible.filter fun (_, k) => !r.isOverruled k
  match live.map (·.1.dissenter), credible.map (·.1.dissenter) with
  | [], [] => if r.strongest.isSome then .stands r.support.confidence else .withheld
  | [], ds => if r.strongest.isSome then .overruled ds r.support.confidence else .withheld
  | ds, _ => .disputedBy ds

/-- **The ratings under every standard**, in the order a page reports them. -/
def ratings (r : RatedStep α) : List (Standard × Computed) :=
  Standard.all.map fun s => (s, r.rating s)

/-- The strongest known dissent, if encoded. -/
def steelman (r : RatedStep α) : Option (Assessment α) :=
  r.strongest.bind (r.register[·]?)

/-- The step's ratings, in words, as a page shows them. -/
def view (r : RatedStep α) : Page.Rated where
  step := r.step
  support := r.support
  register := r.register.map (·.dissenter)
  steelman := r.steelman.map (·.dissenter)
  ratings := r.ratings.map fun (s, c) =>
    (s.name, c.confidence, match c with
      | .disputedBy ds => "a credible critique: " ++ String.intercalate "; " ds
      | .withheld =>
        "no encoded dissent is credible, but the strongest known is not encoded, " ++
          "so nothing licenses a higher rating"
      | .stands _ =>
        "every encoded dissent fails a check, the strongest known among them, " ++
          "so the step's support stands"
      | .overruled ds _ =>
        "a credible critique, overruled: " ++ String.intercalate "; " ds ++
          ", in " ++ String.intercalate "; " (r.overruled.map (·.disputeName)) ++
          ", where nothing defends it, with the step weighed at its floor")

end RatedStep

/-! ### Hearings under a standard -/

namespace ArgumentPackage

/-- The package with each cited inference re-rated by `f`. Its premises and
conclusion are untouched, so it holds and delivers what it did. -/
def rerate (pkg : ArgumentPackage α) (f : Source → Source) : ArgumentPackage α :=
  { pkg with inferences := pkg.inferences.map f }

end ArgumentPackage

namespace RatedStep

variable [DecidableEq α] [HasPostulates α]

/-- **A citation, re-rated under a standard**: a citation of a rated step, at
whatever confidence it is cited (`Source.sameCitation`), carries the step's
computed rating under the standard; any other citation is unchanged. A citation
is matched by its references' keys and loci, not by its entries' contents, which
the kernel would compare a character at a time; where every entry is drawn from
the bibliography, as `Testimony.Checks.Citations` makes it, the two agree
(`Source.sameCitation_iff`). -/
def rerate (steps : List (RatedStep α)) (s : Standard) (src : Source) : Source :=
  match steps.find? (fun r => r.support.sameCitation src) with
  | some r => { src with confidence := (r.rating s).confidence }
  | none => src

end RatedStep

variable {ι : Type}

namespace Dispute

variable [HasPostulates α]

/-- The dispute with every node's inferences re-rated by `f`: the same parties,
the same premises, weighed at different ratings. -/
def rerate (D : Dispute α ι) (f : Source → Source) : Dispute α ι where
  node i := (D.node i).rerate f
  consistent i := by simpa [ArgumentPackage.rerate, ArgumentPackage.held] using D.consistent i
  sound i := D.sound i
  rated i := by simpa [ArgumentPackage.rerate] using D.rated i

end Dispute

/-- **A register for a dispute**: the assessment of each party entered as a
dissent from one of the dispute's steps, each assessing the party's own
position; and the steps those dissents are rated against. Parties with no
assessment are not dissents from a rated step. -/
structure Register [DecidableEq α] [HasPostulates α] (D : Dispute α ι) where
  /-- The assessment of each dissenting party. -/
  assessmentOf : ι → Option (Assessment α)
  /-- Each assesses the party's own position. -/
  ownPosition : ∀ i a, assessmentOf i = some a → a.dissent.position = D.node i
  /-- The steps the dissents are against, each with its register. -/
  steps : List (RatedStep α)

namespace Register

variable [DecidableEq α] [HasPostulates α] {D : Dispute α ι}

/-- Whether a party is heard under a standard: it dissents credibly, or it is
not a dissent at all. -/
def admits (R : Register D) (s : Standard) (i : ι) : Prop :=
  (R.assessmentOf i).all (·.credible s) = true

instance (R : Register D) (s : Standard) : DecidablePred (R.admits s) :=
  fun _ => inferInstanceAs (Decidable (_ = true))

/-- The dispute weighed at the standard's ratings: every rated step's support
at the step's computed rating under the standard. -/
def rerated (R : Register D) (s : Standard) : Dispute α ι :=
  D.rerate (RatedStep.rerate R.steps s)

/-- **The hearing under a standard**: the dispute among the parties it admits,
each rated step weighed at its computed rating under the standard. A dissent
that is a disagreement, or rests on what the standard does not admit, is not
heard; a step that a credible dissent disputes is weighed as `disputed`. So the
ratings the hearing weighs and the dissents it hears come from one register,
under one standard. -/
def hearing (R : Register D) (s : Standard) : Dispute α {i // R.admits s i} :=
  (R.rerated s).restrict (R.admits s)

/-- **Every dissent heard is a credible critique** under the hearing's standard. -/
theorem heard_credible (R : Register D) (s : Standard) (i : {i // R.admits s i})
    (a : Assessment α) (h : R.assessmentOf i.1 = some a) :
    Dissent.Credible s a.dissent ∧ a.dissent.position = D.node i.1 := by
  have hi := i.2
  simp only [admits, h, Option.all_some] at hi
  exact ⟨a.sound hi, R.ownPosition i.1 a h⟩

end Register

end Testimony.Logic
