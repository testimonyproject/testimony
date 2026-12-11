import TestimonyArguments.Meanings.SolaFide
import TestimonyArguments.SolaFide.Results
import Testimony.Logic.Dispute
import Testimony.Logic.Because

/-!
# TestimonyArguments.SolaFide.Gospel — where Trent parts from Paul

When teachers in Galatia added circumcision to the gospel, Paul answered with a
whole letter. A different gospel is no gospel, he wrote, and whoever preaches
it is accursed (1:6–9). Then, at the heart of the letter:

> "If righteousness were through the law, then Christ died for no purpose"
> (Galatians 2:21).

Whoever would be justified by the law has been "alienated from Christ" (5:2–4). The
gospel itself is the one Paul received and handed on, that "Christ died for our
sins" (1 Corinthians 15:3).

Fifteen centuries later the Council of Trent defined justification this way:

> "not remission of sins merely, but also the sanctification and renewal of the
> inward man" (Session VI, ch. 7).

Where exactly do Trent and Paul part?

### What Trent can accept

Trent can accept every text above. It can also accept that Paul's verb "justify"
(δικαιόω) is a courtroom word, a verdict: scholars across the traditions read it
so, the standard lexicon of New Testament Greek (BDAG), Morris, Moo, Irons,
Wright, and the Catholic scholar Fitzmyer among them (`dikaioIsForensic`, rated
`wellSupported`). The *Joint Declaration on the Doctrine of Justification*
(1999), signed by the Catholic Church, confesses that God "no longer imputes to
them their sin" (§22), without a word on the sense of the verb.

### What Trent denies

Trent denies one step, which the Westminster Confession states (XI.1): that a
verdict given on the ground of Christ's finished work leaves no room for the
renewal worked in us to be part of justification. Trent denies it because
justification is itself "not remission of sins merely, but also the
sanctification and renewal of the inward man" (Session VI, ch. 7). A modern
Catholic text says the same as Trent. The same paragraph of the *Joint
Declaration* holds that forgiveness and the love the Spirit brings about are
"not to be separated", and its Annex defines justification as "forgiveness of
sins and being made righteous" (Annex 2 A). Gorman reads the verdict as a word
that does what it says and changes the person.

### Where they part

The checking finds that the whole disagreement is that one step, and that what
the step contradicts in Trent is its definition, and nothing else
(`whereTrentPartsFromPaul`).

Whether the step is true is the question left standing, because the step is the
whole of the disagreement. Grant it, and Trent's definition cannot stand. Deny it, and
Paul's gospel, as written out here, does not reach Trent's definition at all.
-/

namespace TestimonyArguments.SolaFide

open Testimony

open Testimony Testimony.Logic

/-! ### The gospel line holds together -/

/-- Paul's gospel as Moo and Westminster read it: every text true, Christ's work the whole
ground, the verdict a courtroom one, and justification not the renewal of the
inward person. -/
def galatianGospelReading : Valuation Claim := fun a =>
  match a with
  | .justificationIncludesSanctification => False
  | .energoumeneIsPassive => False
  | .loveMovesFaith => False
  | .giftOfLifeIsAlsoAPayoff => False
  | _ => True

/-- **Paul's gospel, read this way, denies Trent's definition.** From Galatians
1:6–9, 2:21, 5:2–4 and 1 Corinthians 15:3, read as one claim, with "justify"
(δικαιόω) as a courtroom word: justification is not the renewal of the inward
person. Two of its steps are rated `disputed`, and Trent accepts every text. -/
@[headline]
theorem galatianGospel_establishes : Establishes galatianGospel := by
  establish [solaFideDefs]

#print axioms galatianGospel_establishes

/-- The gospel line's premises can all be true together. -/
theorem galatianGospel_is_satisfiable : Satisfiable galatianGospel.premises := by
  satisfied_by galatianGospelReading [solaFideDefs]

/-! ### What Trent can accept -/

/-- Trent's position with two things added: what the *Joint Declaration* confesses,
that God no longer counts sin against the justified (§22); and that Paul's verb
is a courtroom word, as the scholars cited on it read it. Every text of the
gospel line holds. Justification still includes renewal, faith without charity
does not suffice, and justification is not by faith alone.

Having granted that the verb is a courtroom word, this reading does not also
hold that Paul's verb means renewal: the two exclude each other
(`TestimonyArguments.Meanings.SolaFide.joins`). Of the other pairs of claims
that exclude each other, it holds the Greek text of Revelation 22:11 and Sirach
18:22, that James uses "justify" as Paul does, that ἐνεργουμένη ("working" or "made operative") in
Galatians 5:6 is middle, and that faith works through love as its means. -/
def jointDeclarationReading : Valuation Claim := fun a =>
  match a with
  | .paulsJustifyDenotesRenewal => False
  | .rev22_11BeJustifiedStill => False
  | .sir18_22BeJustifiedToDeath => False
  | .james2_24Compatible => False
  | .salvationNotByWorks => False
  | .justificationIsForensicOnly => False
  | .justificationDistinctFromSanctification => False
  | .faithIsSufficient => False
  | .justificationByFaithAlone => False
  | .energoumeneIsPassive => False
  | .loveMovesFaith => False
  | .giftOfLifeIsAlsoAPayoff => False
  | _ => True

/-- **Trent can accept every text of the gospel line.** Nothing Trent holds denies
that Christ died for our sins, that righteousness through the law would make His
death needless, or that another gospel is accursed. -/
theorem trent_grants_the_gospel_texts :
    Grants tridentineCase
      (⋀ [ p .galatians1_6_9, p .firstCorinthians15_3, p .galatians2_21
         , p .galatians5_2_4, p .romans8_33_34 ]) := by
  satisfied_by jointDeclarationReading [Grants, solaFideDefs]

/-- **Trent's case can be held together with the verdict sense of Paul's verb.**
Nothing in Trent's case denies that "justify" is a courtroom word. The meaning
of the word is not where they part. The two can be held together, though
neither Trent nor the *Joint Declaration* teaches the verdict sense: the
Declaration confesses that God no longer counts sin (§22), and leaves the sense
of the verb alone. -/
theorem trent_grants_the_forensic_sense : Grants tridentineCase (p .dikaioIsForensic) := by
  satisfied_by jointDeclarationReading [Grants, solaFideDefs]

/-! ### Where Trent parts from Paul -/

/-- **Where Trent parts from Paul.** At one step: if justification is God's verdict
on the ground of Christ's finished work, then the renewal of the inward person
is no part of it (`verdictExcludesRenewal`; Westminster XI.1).

What that step contradicts in Trent is its definition, justification "not
remission of sins merely, but also the sanctification and renewal of the inward
man" (Session VI, ch. 7), and nothing else: not Trent's account of merit, and
not its reading of works.

The contradiction needs the gospel line's starting points as well: the four
texts, the reading of them, Romans 8:33–34 and the courtroom sense of the verb.
Trent can accept every one of those (`trent_grants_the_gospel_texts`,
`trent_grants_the_forensic_sense`). It is the step that Trent denies, with the
*Joint Declaration*: forgiveness and renewal are "not to be separated". -/
def whereTrentPartsFromPaul : Because galatianGospel tridentineCase :=
  Because.ofChecks verdictExcludesRenewal
    (galatianGospelLine.premises ++ [p .romans8_33_34, p .dikaioIsForensic]) []
    (galatianGospelLine.premises ++ [p .romans8_33_34, p .dikaioIsForensic])
    [p .justificationIncludesSanctification]
    .derives galatianGospel_establishes galatianGospel_is_satisfiable
    (by simp [galatianGospel])
    (fun φ hφ => by
      simp only [galatianGospel, List.mem_append, List.mem_cons, List.not_mem_nil,
        or_false] at hφ ⊢
      tauto)
    (by simp [solaFideDefs, tridentinePremises, Line.premises])
    (by decide +kernel)
  |>.ratedBy verdictNotRenewalSource (by simp [galatianGospel, solaFideDefs])

end TestimonyArguments.SolaFide
